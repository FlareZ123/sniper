import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace SixTerminal31
def oddP (s : Array Int) (u v w : Int) : Array Int :=
  #[((9 : Int) * s[1]! + (15 : Int) * s[6]! + (8 : Int) * s[7]! + (4 : Int) * s[8]! + (4 : Int) * u + (1 : Int) * v + (9 : Int) * w) % 17,
    ((9 : Int) * s[2]! + (11 : Int) * s[6]! + (10 : Int) * s[7]! + (2 : Int) * s[8]! + (12 : Int) * u + (14 : Int) * v + (13 : Int) * w) % 17,
    ((9 : Int) * s[3]! + (4 : Int) * s[6]! + (12 : Int) * s[7]! + (15 : Int) * s[8]! + (9 : Int) * u + (10 : Int) * v + (4 : Int) * w) % 17,
    ((9 : Int) * s[4]! + (12 : Int) * s[6]! + (10 : Int) * s[7]! + (16 : Int) * s[8]! + (10 : Int) * u + (14 : Int) * v + (2 : Int) * w) % 17,
    ((9 : Int) * s[5]! + (5 : Int) * s[6]! + (2 : Int) * s[7]! + (8 : Int) * s[8]! + (7 : Int) * u + (13 : Int) * v + (1 : Int) * w) % 17, u, v, w]
def validOdd (s p : Array Int) : Bool :=
  (List.range 8).all fun i =>
    let x := p[i]!
    let y := s[i+1]! - x
    0 <= x && x <= 12 && 0 <= y && y <= 12
def noOdd (s : Array Int) : Bool :=
  (List.range (min 13 (s[6]!.toNat + 1))).all fun a =>
    (List.range (min 13 (s[7]!.toNat + 1))).all fun b =>
      (List.range (min 13 (s[8]!.toNat + 1))).all fun c =>
        !validOdd s (oddP s a b c)
def rows0 : List (Array Int) := [
  #[4,2,4,6,2,3,0,0,2],
  #[2,1,0,8,10,1,0,1,0],
  #[2,3,1,1,4,7,0,2,3],
  #[1,0,8,0,8,1,1,0,4],
  #[0,1,0,2,0,7,2,0,11],
  #[0,5,2,5,5,2,2,2,0],
  #[8,0,5,3,0,0,2,2,3],
  #[0,1,6,4,1,1,3,3,4]]
theorem terminal0 : rows0.all noOdd = true := by decide
#print axioms terminal0
def rows1 : List (Array Int) := [
  #[1,18,0,1,1,0,0,0,2],
  #[1,1,17,1,1,0,0,0,2],
  #[1,1,0,18,1,0,0,0,2],
  #[1,1,0,1,18,0,0,0,2],
  #[1,1,0,1,1,17,0,0,2],
  #[6,0,4,4,0,3,0,0,6],
  #[1,1,0,1,1,0,0,0,19],
  #[1,1,0,1,1,0,0,17,2],
  #[10,2,1,2,2,1,1,1,3],
  #[4,1,7,1,3,1,1,5,0],
  #[2,3,2,3,3,2,2,2,4],
  #[0,11,0,1,2,4,3,2,0],
  #[3,1,2,2,0,9,4,2,0],
  #[1,1,0,1,1,0,17,0,2]]
theorem terminal1 : rows1.all noOdd = true := by decide
#print axioms terminal1
def rows2 : List (Array Int) := [
  #[3,3,4,7,3,3,0,0,0],
  #[4,0,0,14,1,2,0,2,0],
  #[1,4,1,2,5,7,0,2,1],
  #[0,1,8,1,9,1,1,0,2],
  #[1,0,5,1,1,6,1,3,5],
  #[7,1,5,4,1,0,2,2,1]]
theorem terminal2 : rows2.all noOdd = true := by decide
#print axioms terminal2
def rows3 : List (Array Int) := [
  #[0,9,1,4,1,3,0,1,4],
  #[0,1,3,0,9,7,1,0,2],
  #[1,0,0,0,1,12,1,3,5],
  #[7,1,0,3,1,6,2,2,1],
  #[1,1,4,9,0,3,3,1,1],
  #[3,0,2,1,0,4,5,5,3]]
theorem terminal3 : rows3.all noOdd = true := by decide
#print axioms terminal3
def rows4 : List (Array Int) := [
  #[0,10,0,4,1,2,0,0,6],
  #[1,1,5,2,2,5,2,5,0],
  #[1,2,3,9,0,2,3,0,3],
  #[5,4,0,7,2,0,4,1,0],
  #[3,1,1,1,0,3,5,4,5]]
theorem terminal4 : rows4.all noOdd = true := by decide
#print axioms terminal4
def rows5 : List (Array Int) := [
  #[0,18,1,0,0,1,0,1,2],
  #[0,1,18,0,0,1,0,1,2],
  #[0,1,1,17,0,1,0,1,2],
  #[0,1,1,0,17,1,0,1,2],
  #[0,1,1,0,0,18,0,1,2],
  #[0,1,1,0,0,1,0,1,19],
  #[0,1,1,0,0,1,0,18,2],
  #[9,2,2,1,1,2,1,2,3],
  #[3,1,8,0,2,2,1,6,0],
  #[1,3,3,2,2,3,2,3,4],
  #[5,5,0,0,4,1,3,4,1],
  #[0,1,1,0,0,1,17,1,2]]
theorem terminal5 : rows5.all noOdd = true := by decide
#print axioms terminal5
end SixTerminal31
