// week04: 構造体とクラス
// このプログラムは、名前と点数のような「いくつかの値」を1つにまとめて扱う書き方を練習します。
//
// 使い方
//   1. week04 のプロジェクト Swift_week04 の main.swift を開く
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

let record = (name: "電子太郎", score: 82)
print(record.name)
print(record.score)

let record2 = (name: "電子花子", score: 55) // 元组 tuple (レジ袋のようなもの、なんでも入れられますよ)
print(record2.name)
print(record2.score)

struct Student {
    var name: String
    var score: Int
}

let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は\(taro.score)点です")

let hanako = Student(name: "電子花子", score: 55)
print("\(hanako.name)は\(hanako.score)点です")

let students = [
    Student(name: "電子花子", score: 55),
    Student(name: "山田一郎", score: 91)
]
for stu in students {
    print("\(stu.name)は\(stu.score)点です")
}

struct Subject {
    var title: String
    var hours: Int
}

let grammar = Subject(title: "Swift", hours: 120)
print(grammar.title)

struct Item {
    var name: String
    var price: Int
}

let pen = Item(name: "ペン", price: 120)
print("\(pen.name)は\(pen.price)円です")

struct Book {
    var title: String
    var author: String
    var pageSize: Double
}

let book = Book(title: "挪威的森林", author: "村上春树", pageSize: 120)
print("\(book.title)\(book.author)\(book.pageSize)")

func getName(name: String, age: Int) {
    print("\(name)-\(age)")
}

getName(name: "Anna", age: 20)

let scoreOf = [
    "山内": 91
]

func describe(name: String) -> String {
    guard let score = scoreOf[name] else {
        return "no\(name)"
    }
    return "have\(score)"
}

class Card {
    var name: String
    var score: Int
    init(name: String, score: Int) {
        self.name = name
        self.score = score
    }
}

let card = Card(name: "電子太郎", score: 82)
print("\(card.name)は\(card.score)点です")
let tempCard = card
tempCard.score = 99
print("\(card.score)+")

var jiro = Student(name: "電子太郎", score: 58)
jiro.score = 68
print(jiro.score)

class Room {
    var name: String
    var seats: Int
    init(name: String, seats: Int) {
        self.name = name
        self.seats = seats
    }
}

let room = Room(name: "301教室", seats: 40)
let sameRoom = room
sameRoom.seats = 42
print(room.seats)

class Club {
    var name: String
    var members: Int
    init(name: String, members: Int) {
        self.name = name
        self.members = members
    }
}

let club = Club(name: "軽音部", members: 12)
print("\(club.name)は\(club.members)人です")

struct People {
    var name: String
}

let p1 = People(name: "Tom")
var p2 = p1
p2.name = "Scam"
print(p1.name)

class Animal {
    var age: Int
    init(age: Int) {
        self.age = age
    }
}

let a1 = Animal(age: 1)
let a2 = a1
a2.age = 2
print(a1.age)

let arr = [
    "Tom": 12,
    "Sam": 14
]
func describ(item: String) {
    guard let age = arr[item] else {
        return print("error")
    }
    return print("\(item)is\(age)")
}

describ(item: "Tom1")


class ERoom {
    var name: String
    var seats: Int
    init(name:String, seats: Int){
        self.name = name
        self.seats = seats
    }
}

let eroom = ERoom(name: "", seats: 40)
let esameRoom = eroom
esameRoom.seats = 42
print(eroom.seats)

class EClub {
    var name: String
    var members: Int
    
    init(name: String, mumbers: Int){
        self.name = name
        self.members = mumbers
    }
    
}

let eclub = EClub(name: "音楽部", mumbers: 12)
print("\(eclub.name)は\(eclub.members)人です")
