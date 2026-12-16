import Std

namespace FKQ62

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

def f (e p a : Nat) : Nat := mul p a (tr e p a) ^^^ pow p a 5 ^^^ pow p a 8

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Rabin irreducibility data: each degree n is 2*e; its prime divisors are listed.
theorem rabin6 : pow 67 2 64 = 2 ∧
  pgcd 64 ((pow 67 2 8) ^^^ 2) 67 = 1 ∧
  pgcd 64 ((pow 67 2 4) ^^^ 2) 67 = 1 := by decide

theorem rabin10 : pow 1033 2 1024 = 2 ∧
  pgcd 64 ((pow 1033 2 32) ^^^ 2) 1033 = 1 ∧
  pgcd 64 ((pow 1033 2 4) ^^^ 2) 1033 = 1 := by decide

theorem rabin14 : pow 16417 2 16384 = 2 ∧
  pgcd 64 ((pow 16417 2 128) ^^^ 2) 16417 = 1 ∧
  pgcd 64 ((pow 16417 2 4) ^^^ 2) 16417 = 1 := by decide

def table6 : List Nat := [0,1,46,62,39,43,20,9,57,61,19,6,33,40,22,14,
  37,54,51,49,28,2,23,24,25,15,11,12,31,4,16,26,42,45,48,38,63,53,56,35,
  5,7,27,8,47,32,44,50,55,34,21,17,60,36,3,10,29,13,59,58,41,52,18,30]

theorem table_exact : (List.range 64).map (f 3 67) = table6 := by decide

theorem table_perm : (List.range 64).all (fun n => table6.contains n) = true := by decide

theorem collision10 : 39 < 40 ∧ 40 < 1024 ∧ f 5 1033 39 = 903 ∧ f 5 1033 40 = 903 := by decide

theorem collision14 : 10289 < 14393 ∧ 14393 < 16384 ∧ f 7 16417 10289 = 14940 ∧ f 7 16417 14393 = 14940 := by decide

-- Integer cutoff for the 15 nontrivial additive characters.
theorem weil_cutoff : 3*8+12*12 = (168 : Nat) ∧ 168 < 2^8 := by decide

#print axioms rabin6
#print axioms rabin10
#print axioms rabin14
#print axioms table_exact
#print axioms table_perm
#print axioms collision10
#print axioms collision14
#print axioms weil_cutoff
end FKQ62
