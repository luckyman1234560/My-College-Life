// ==================================================================
// 章節（表格）產生器 —— 不印章節標題，直接輸出表格
// ==================================================================

#let course-base-url = "https://course.ntu.edu.tw/courses/115-1/"

#let format-time(time) = {
  time
    .map(t => {
      let day = t.at(0)
      let periods = t.at(1)
      day + " " + periods.map(str).join(", ")
    })
    .join(" / ")
}

// link 欄位改成 (professor, no) 或其陣列，自動組成連結
// 顯示文字：教授姓名(no)，連結：https://course.ntu.edu.tw/courses/115-1/<no>
#let format-links(link-val) = {
  let entries = if type(link-val) == array { link-val } else { (link-val,) }
  entries
    .map(e => {
      let url = course-base-url + str(e.no)
      let text-label = e.professor + "(" + str(e.no) + ")"
      link(url)[#text-label]
    })
    .join([ \ ])
}

// 一門課產生的單一表格列：5 個 cell 內容的陣列
#let render-entry-row(name, info) = {
  let credit = info.at("credit", default: none)
  let time = info.at("time", default: none)
  let link-val = info.at("link", default: none)
  let remark = info.at("remark", default: none)
  let hl = info.at("highlight", default: none)
  let id = info.at("id", default: none)
  let disabled = info.at("disabled", default: false)

  let name-content = if hl != none { highlight(fill: hl)[#name] } else { [#name] }
  if id != none { name-content = [#name-content#label(id)] }

  let credit-cell = if credit != none [#credit] else []
  let time-cell = if time != none [#format-time(time)] else []
  let link-cell = if link-val != none [#format-links(link-val)] else []
  let remark-cell = if remark != none [*#remark*] else []

  if disabled {
    name-content = text(gray)[#name-content]
    credit-cell = text(gray)[#credit-cell]
    time-cell = text(gray)[#time-cell]
    link-cell = text(gray)[#link-cell]
    remark-cell = text(gray)[#remark-cell]
  }

  (name-content, credit-cell, time-cell, link-cell, remark-cell)
}

#let render-table(courses) = {
  if courses.len() > 0 {
    let cells = ()
    for (name, info) in courses.pairs() {
      for c in render-entry-row(name, info) { cells.push(c) }
    }
    table(
      columns: (auto, auto, auto, auto, 1fr),
      table.header([課程], [學分], [時間], [連結], [備註]),
      ..cells,
    )
  }
}

// ==================================================================
// 課表產生器
// 規則：一門課要出現在課表上，必須同時有 highlight 和 time，
//      而且 disabled 不是 true。
// ==================================================================

#let collect-schedule-entries(courses) = {
  let out = ()
  for (name, info) in courses.pairs() {
    let hl       = info.at("highlight", default: none)
    let time     = info.at("time", default: none)
    let disabled = info.at("disabled", default: false)
    let short    = info.at("short", default: name)
    let id       = info.at("id", default: none)
    if hl != none and time != none and not disabled {
      out.push((short: short, highlight: hl, time: time, id: id))
    }
  }
  out
}

#let days = ("一", "二", "三", "四", "五", "六", "日")

// 把課程名稱陣列組成「A、B與C」這種文字
#let format-conflict-names(names) = {
  if names.len() == 2 {
    names.at(0) + "與" + names.at(1)
  } else {
    names.slice(0, -1).join("、") + "與" + names.last()
  }
}

// 找出每個 (day, period) 有 2 門以上課程重疊的衝堂
#let find-conflicts(entries, max-period) = {
  let conflicts = ()
  for day in days {
    for p in range(1, max-period + 1) {
      let matches = ()
      for e in entries {
        for t in e.time {
          if t.at(0) == day and t.at(1).contains(p) {
            matches.push(e.short)
          }
        }
      }
      if matches.len() > 1 {
        conflicts.push((day: day, period: p, names: matches))
      }
    }
  }
  conflicts
}

#let render-schedule-table(..dicts) = context {
  let entries = ()
  for d in dicts.pos() {
    entries += collect-schedule-entries(d)
  }

  let max-period = 1
  for e in entries {
    for t in e.time {
      for p in t.at(1) {
        if p > max-period { max-period = p }
      }
    }
  }

  let cell(day, period) = {
    for e in entries {
      for t in e.time {
        if t.at(0) == day and t.at(1).contains(period) {
          let content = if e.id != none {
            link(label(e.id))[#e.short]
          } else {
            [#e.short]
          }
          return table.cell(fill: e.highlight, content)
        }
      }
    }
    []
  }

  let cells = ([時間],)
  for d in days { cells.push([#d]) }
  for p in range(1, max-period + 1) {
    cells.push([#p])
    for d in days {
      cells.push(cell(d, p))
    }
  }

  table(columns: days.len() + 1, ..cells)

  let conflicts = find-conflicts(entries, max-period)
  for c in conflicts {
    text(fill: red)[時段(#c.day, #c.period)中(#format-conflict-names(c.names))衝突]
    linebreak()
  }
}
