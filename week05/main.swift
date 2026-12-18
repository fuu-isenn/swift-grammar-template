// week05: 列挙型と switch
// このプログラムは、決まった選択肢から1つを選ぶ型（列挙型）と、それを switch で分ける書き方を練習します。
//
// 使い方
//   1. week05 のプロジェクト Swift_week05 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます

enum Grade {
    case good
    case pass
    case fail
}

let grade = Grade.pass
switch grade {
case .good:
    print("よくできました")
case .pass:
    print("合格です")
case .fail:
    print("再テストです")
}

enum Signal {
    case red
    case yellow
    case green
}

let signal = Signal.yellow
print(signal)

switch signal {
case .red: print("とまれ")
case .yellow: print("注意")
case .green: print("勧め")
}

enum Weather {
    case rainy
    case cloudy
    case sunny
}

let today = Weather.rainy
switch today {
case .sunny: print("晴れ")
case .cloudy: print("曇り")
case .rainy: print("雨")
}


enum Signal {
    case red,
    case blue,
    case yellow
}

switch Signal.blue {
case .red:
    print("red")
case .blue:
    print("blue")
case .yellow:
    print("yellow")
}

struct Student
{
    var name: String
    var age: Int
}

let stu = Student(name: "電子太郎", age: 22)
print("\(stu.name)\(stu.age)")

func judgeGrade(score: Int) -> Grade{
    switch score {
    case 80...100:
        return .good
    case 60..<80:
        return .pass
    default:
        return .fail
    }
}

print(judgeGrade(score: 72))

let score1 = 72
switch score1 {
case Int.min..<0: print("")
case 0...Int.max: print("")
default: break
}

// 練習
let age = 8
print(age)
switch age {
case 0...5: print("無料")
case 6...12: print("子供無料")
default: print("大人料金")
}

// 練習2
let battery = 35
print(battery)
switch battery {
case 50...100: print("十分です")
case 20...49: print("少なくなっています")
default:print("充電してください")
}

// step2
func judgeGrade(score: Int) -> Grade {
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
    default: return .fail
    }
}
print(judgeGrade(score: 72))


enum Ticket {
    case free
    case child
    case adult
}
func judgeTicket(age: Int) -> Ticket{
    switch age {
    case 0...5: return .free
    case 6...12: return .child
    default: return .adult
    }
}
print(judgeTicket(age: 30))

enum Power{
    case high
    case middle
    case low
}
func judgePower(battery: Int) -> Power {
    switch battery {
    case 50...100: return .high
    case 20...49: return .middle
    default: return .low
    }
}
print(judgePower(battery: 100))
