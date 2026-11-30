import Std

namespace CircularSortingCertificate

set_option exponentiation.threshold 3000
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def p : Nat := 239
def g : Nat := 7
def d : Nat := 7
def a : List Nat := [199,154,167,12,108,162,21]

def build : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, t => t
  | k+1, i, x, t => build k (i+1) (x*g%p) (t + (a[i%d]! * x % p) * 2^(8*x))

def fTable : Nat := build (p-1) 0 1 0

def f (x : Nat) : Nat := (fTable >>> (8*x)) % 256

def permLoop : Nat → Nat → Nat → Bool
  | 0, _, s => s == 2^p-1
  | k+1, x, s =>
    let y := f x
    if y >= p || s.testBit y then false
    else permLoop k (x+1) (s + 2^y)

def permCheck : Bool := permLoop p 0 0

def walk (j : Nat) : Nat → Nat → Nat → Nat → Nat × Nat × Nat
  | 0, y, s, l => (y,s,l)
  | k+1, y, s, l =>
    if s.testBit y then (y,s,l)
    else walk j k ((f y+j)%p) (s+2^y) (l+1)

def shiftLoop (j : Nat) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, s, odd, even => s == 2^p-1 && odd == 1 && even%2 == 0
  | k+1, x, s, odd, even =>
    if s.testBit x then shiftLoop j k (x+1) s odd even
    else let (y,s',l) := walk j p x s 0
         if y != x || l == 0 then false
         else if l == 1 then shiftLoop j k (x+1) s' (odd+1) even
         else if l%2 == 0 then shiftLoop j k (x+1) s' odd (even+1)
         else false

def shiftCheck (j : Nat) : Bool := shiftLoop j p 0 0 0 0

def checkRange : Nat → Nat → Bool
  | 0, _ => true
  | k+1,j => shiftCheck j && checkRange k (j+1)

theorem f_perm : permCheck = true := by decide

theorem range_get {k j t : Nat} (h : checkRange k j = true) (ht : t < k) : shiftCheck (j+t) = true := by
  induction k generalizing j t with
  | zero => omega
  | succ k ih =>
    simp only [checkRange, Bool.and_eq_true] at h
    cases t with
    | zero => simpa using h.1
    | succ t =>
      have h' := ih h.2 (by omega : t < k)
      rw [show j + (t + 1) = j + 1 + t by omega]
      exact h'

theorem all_rotations : checkRange 239 0 = true := by decide

theorem each_rotation (j : Nat) (hj : j < p) : shiftCheck j = true := by
  simpa using range_get (t := j) all_rotations hj

#print axioms f_perm
#print axioms all_rotations
#print axioms each_rotation
end CircularSortingCertificate
