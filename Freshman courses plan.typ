#import "/module-wky/module-wky.typ": *
#show: wky-style

#import "src/table generator.typ": *

// ==================================================================
// 資料區：三個 dictionary
// 每筆課程可用欄位（全部可省略）：
//   credit    學分數 (int)
//   time      上課時間，陣列 of (星期, 節次陣列)
//             例： (("三", (3, 4)), ("五", (3, 4)))
//   link      課程資訊，(professor: "教授姓名", no: 課號流水號) 或此形式的陣列
//             會自動組成 https://course.ntu.edu.tw/courses/115-1/<no> 的連結
//             顯示文字為 教授姓名(no)
//   remark    備註文字，會以粗體顯示
//   highlight 螢光筆顏色 —— 有填才會出現在課表上
//   short     課表格子裡顯示的簡稱（預設用課名全名）
//   id        內部 label 名稱，讓課表格子可以連結回清單項目
//             （highlight 有填的課建議都填一個獨一無二的 id）
//   disabled  true 代表灰字停用，清單會顯示但不會排進課表
// ==================================================================

#let FreshmanRequired = (
  "微積分甲(上)": (
    credit: 4,
    remark: "待免修",
  ),
  "普通物理學甲(上)": (
    credit: 3,
    remark: "待抵掉",
  ),
  "普通化學丙": (
    credit: 3,
    time: (("三", (3, 4)), ("五", (3, 4))),
    link: (professor: "林志民", no: 38342),
    // highlight: yellow,
    short: "普化丙",
    id: "puhuabing",
    // disabled: true,
  ),
  "普通化學實驗": (
    credit: 1,
    time: (("一", (2, 3, 4)),),
    link: (
      (professor: "陳浩銘", no: 29785),
      (professor: "林至闓", no: 45241),
    ),
    // highlight: orange.lighten(30%),
    short: "普化實",
    id: "puhuashi",
    // disabled:true
  ),
  "生物科學通論": (
    disabled: false,
    credit: 4,
    time: (("一", (3, 4)), ("五", (3, 4))),
    link: (professor: "郭柏齡", no: 41606),
    highlight: color.olive.lighten(55%),
    short: "生科通論",
  ),
  "計算機程式": (
    credit: 3,
    time: (("三", (8, 9, 10)),),
    link: (professor: "于天立", no: 13163),
    highlight: aqua,
    short: "計程",
    id: "jicheng",
  ),
  "計算機程式設計實驗": (
    credit: 2,
    time: (("二", (6, 7)),),
    link: (professor: "于天立", no: 16954),
    highlight: blue.lighten(40%),
    short: "計程實",
    id: "jichengshi",
  ),
  "交換電路與邏輯設計": (
    credit: 3,
    time: (("四", (7, 8, 9)),),
    link: (professor: "江介宏", no: 27962),
    highlight: lime,
    short: "交電",
    id: "jiaodian",
  ),
)

#let GeneralCourses = (
  // "漢語語言學": (:),
  "中國語言學史": (
    time: (("二", (2, 3, 4)),),
    link: (professor: "李存智", no: 30816),
  ),
  "語言學概論": (
    remark: "很多",
    time: (("三", (2, 3, 4)),),
  ),
  "臺灣語言與社會": (
    link: (professor: "江文瑜", no: 40224),
    time: (("四", (7, 8, 9)),),
  ),
  "科學哲學": (
    time: (("四", (2, 3, 4)),),
    remark: "通識 A4",
    link: (professor: "苑舉正", no: 47693),
    highlight: fuchsia.lighten(40%),
    short: "科學哲學",
    id: "kexuezhexue",
  ),
  "法學緒論": (
    credit: 3,
    time: (("一", (8, 9, 10)),),
    link: (professor: "林執中", no: 21724),
    remark: "限學士班一年級",
  ),
  "國民法官必備之基礎鑑識科學": (
    credit: 2,
    time: (("一", (8, 9)),),
    link: (professor: "翁德怡", no: 44050),
    remark: "通識 A5",
    highlight: maroon.lighten(60%),
    short: "國民法官",
  ),
  "社會學": (
    credit: 3,
    time: (("五", (7, 8, 9)),),
    link: (professor: "曾嬿芬", no: 26524),
    highlight: purple.lighten(40%),
  ),
)

// 大二必修先放空，之後再填
#let SophomoreRequired = (
  "電磁學一": (
    credit: 3,
    time: (("一", (2, 3, 4)),),
    link: (
      (professor: "周錫增", no: 57156),
      (professor: "林晃巖", no: 26126),
      (professor: "鄭宇翔", no: 12814),
      (professor: "林怡成", no: 52833),
      (professor: "黃奕騰", no: 54751),
    ),
    // highlight: teal.lighten(30%),
    short: "電磁",
    id: "dianci",
  ),
  "工程數學-微分方程(一)": (
    credit: 2,
    time: (("三", (3, 4)),),
    link: (
      (professor: "林清富", no: 27672),
      (professor: "黃天偉", no: 41390),
      (professor: "黃定洧", no: 23208),
      (professor: "丁建均", no: 48233),
      (professor: "王新博", no: 11403),
    ),
    highlight: red.lighten(30%),
    short: "微方",
    id: "weifang",
  ),
  "電子學(一)": (
    credit: 4,
    time: (("四", (7, 8)), ("五", (7, 8))),
    link: (
      (professor: "吳肇欣", no: 45840),
      (professor: "林宗賢", no: 38591),
      (professor: "呂良鴻", no: 46893),
      (professor: "林致廷", no: 40240),
      (professor: "張子璿", no: 29691),
    ),
    // highlight: purple.lighten(30%),
    short: "電子",
    id: "dianzi",
  ),
  "電子學實驗(一)": (
    credit: 1,
    // 原始資料沒有列出上課時間，等你確認後再補上 time
    link: (professor: "李泰成", no: 19195),
    short: "電子實",
    id: "dianzishi",
  ),
  "工程數學-線性代數": (
    credit: 3,
    time: (("五", (2, 3, 4)),),
    link: (
      (professor: "楊東霖", no: 27991),
      (professor: "蘇柏青", no: 23453),
      (professor: "鄭皓中", no: 54865),
      (professor: "連豊力", no: 48892),
      (professor: "馮世邁", no: 18482),
    ),
    // highlight: olive.lighten(30%),
    short: "線代",
    id: "xiandai",
  ),
)

#let JuniorRequired = (
  "控制系統": (
    credit: 3,
    time: (("一", (6, 7, 8)),),
    link: (professor: "連豊力", no: 59831),
  ),
  "通信原理": (
    credit: 3,
    time: (("二", (7, 8, 9)),),
    link: (professor: "林士駿", no: 18668),
  ),
  "計算機結構": (
    credit: 3,
    time: (("一", (7, 8, 9)),),
    link: (professor: "李念澤", no: 57903),
    remark: "英文授課，限本系所學生",
  ),
)

// ==================================================================
// 實際輸出
// ==================================================================

= 電機大一必修
#render-table(FreshmanRequired)
= 電機大二必修
#render-table(SophomoreRequired)
= 電機大三必修
#render-table(JuniorRequired)
= 通識/亂修
#render-table(GeneralCourses)

= 大一上課表規劃
#render-schedule-table(FreshmanRequired, GeneralCourses, SophomoreRequired, JuniorRequired)
