import Std

namespace FKQ678

-- Binary-polynomial coefficient masks; recursion bounds cover the literal cases.
def pmul : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => (if b % 2 = 1 then a else 0) ^^^ pmul n (a <<< 1) (b >>> 1)

def pmod : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | n+1, a, b =>
    if a = 0 || a.log2 < b.log2 then a
    else pmod n (a ^^^ (b <<< (a.log2 - b.log2))) b

def pgcd : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | n+1, a, b => if b = 0 then a else pgcd n b (pmod 64 a b)

def mul (p a b : Nat) : Nat := pmod 64 (pmul 32 a b) p

def powAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, _ => 1
  | n+1, p, a, k =>
    if k = 0 then 1
    else mul p (if k % 2 = 1 then a else 1) (powAux n p (mul p a a) (k >>> 1))

def pow (p a k : Nat) := powAux 32 p a k

def tr : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | e+1, p, a => a ^^^ tr e p (pow p a 4)


set_option maxRecDepth 10000
set_option maxHeartbeats 0

def f67 (e p x : Nat) : Nat :=
  let t := tr e p x
  let b := tr 3 p x
  pow p b 2 ^^^ mul p (mul p t (t ^^^ x)) (1 ^^^ pow p (pow p x 3 ^^^ pow p x 15) 3)

def f68 (e p x : Nat) : Nat :=
  let t := tr e p x
  pow p x 32 ^^^ mul p (pow p t 2) (1 ^^^ pow p (x ^^^ pow p x 4) 9)

theorem rabin8 : pow 283 2 256 = 2 ∧
  pgcd 64 ((pow 283 2 16) ^^^ 2) 283 = 1 := by decide

theorem rabin10 : pow 1033 2 1024 = 2 ∧
  pgcd 64 ((pow 1033 2 32) ^^^ 2) 1033 = 1 ∧
  pgcd 64 ((pow 1033 2 4) ^^^ 2) 1033 = 1 := by decide

theorem rabin12 : pow 4105 2 4096 = 2 ∧
  pgcd 64 ((pow 4105 2 64) ^^^ 2) 4105 = 1 ∧
  pgcd 64 ((pow 4105 2 16) ^^^ 2) 4105 = 1 := by decide

theorem rabin14 : pow 16417 2 16384 = 2 ∧
  pgcd 64 ((pow 16417 2 128) ^^^ 2) 16417 = 1 ∧
  pgcd 64 ((pow 16417 2 4) ^^^ 2) 16417 = 1 := by decide

theorem rabin16 : pow 65579 2 65536 = 2 ∧
  pgcd 64 ((pow 65579 2 256) ^^^ 2) 65579 = 1 := by decide

theorem collision67_5 : 119 < 127 ∧ 127 < 1024 ∧ f67 5 1033 119 = 55 ∧ f67 5 1033 127 = 55 := by decide

theorem collision67_7 : 55 < 288 ∧ 288 < 16384 ∧ f67 7 16417 55 = 7494 ∧ f67 7 16417 288 = 7494 := by decide

theorem collision67_8 : 30 < 95 ∧ 95 < 65536 ∧ f67 8 65579 30 = 39083 ∧ f67 8 65579 95 = 39083 := by decide

theorem collision68_6 : 161 < 266 ∧ 266 < 4096 ∧ f68 6 4105 161 = 2183 ∧ f68 6 4105 266 = 2183 := by decide

theorem collision68_8 : 466 < 532 ∧ 532 < 65536 ∧ f68 8 65579 466 = 35987 ∧ f68 8 65579 532 = 35987 := by decide

theorem cutoffs : 12*44 = (528 : Nat) ∧ 528 < 2^10 ∧ 12*32 = (384 : Nat) ∧ 384 < 2^9 := by decide

#print axioms rabin8
#print axioms rabin10
#print axioms rabin12
#print axioms rabin14
#print axioms rabin16
#print axioms collision67_5
#print axioms collision67_7
#print axioms collision67_8
#print axioms collision68_6
#print axioms collision68_8
#print axioms cutoffs
end FKQ678
