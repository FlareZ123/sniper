import Std

namespace RigidFlip148

def bit (b : Bool) : Nat := if b then 1 else 0
def mid (a b : Bool) : Bool := !(Bool.xor a b)
def evenWeight (a b : Bool) : Nat := (2 + 2 * (bit a + bit b)) % 8
def oddWeight (t x y : Bool) : Nat := (3 + 2 * (bit t + bit x + bit y)) % 8
def rootR (eta a b : Bool) : Nat := (1 + 2 * bit eta + bit a + bit b) % 4

theorem wire_step (a b c : Bool) :
    (evenWeight a b != evenWeight b c) = Bool.xor a c := by
  cases a <;> cases b <;> cases c <;> decide

theorem wire4 (a b c d e : Bool)
    (h1 : evenWeight a b != evenWeight b c)
    (h2 : evenWeight b c != evenWeight c d)
    (h3 : evenWeight c d != evenWeight d e) :
    a = e /\ mid a b != mid b c /\ mid b c != mid c d /\ mid c d != mid d e := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all [evenWeight, bit, mid, Bool.xor]

theorem rigid_pair (t x y z : Bool) :
    (oddWeight t x y != oddWeight t x z) = Bool.xor y z := by
  cases t <;> cases x <;> cases y <;> cases z <;> decide

theorem pair_count (y z : Bool) (h : Bool.xor y z = true) : bit y + bit z = 1 := by
  cases y <;> cases z <;> simp_all [Bool.xor, bit]

theorem pair_middle (t x y z : Bool) (h : Bool.xor y z = true) :
    (oddWeight t x y / 2) % 2 != (oddWeight t x z / 2) % 2 := by
  cases t <;> cases x <;> cases y <;> cases z <;> simp_all [Bool.xor, oddWeight, bit]

theorem root_middle (eta a b : Bool) : rootR eta a b % 2 = bit (mid a b) := by
  cases eta <;> cases a <;> cases b <;> decide

theorem cycle_collision (eta theta a b c : Bool) :
    (rootR eta a b == rootR theta b c) = (eta == theta && mid a b == mid b c) := by
  cases eta <;> cases theta <;> cases a <;> cases b <;> cases c <;> decide

theorem alternating_xor (a b c d : Bool) (h1 : a != b) (h2 : c != d) :
    Bool.xor a c = Bool.xor b d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [Bool.xor]

def parity : List Bool -> Bool
  | [] => false
  | x :: xs => Bool.xor x (parity xs)
def oddLen : List Bool -> Bool
  | [] => false
  | _ :: xs => !(oddLen xs)
def scan (p : Bool) : List Bool -> List Bool
  | [] => []
  | x :: xs => mid p x :: scan x xs
def endpoint (p : Bool) : List Bool -> Bool
  | [] => p
  | x :: xs => endpoint x xs

theorem parity_scan (p : Bool) (xs : List Bool) :
    parity (scan p xs) = Bool.xor (oddLen xs) (Bool.xor p (endpoint p xs)) := by
  induction xs generalizing p with
  | nil => cases p <;> decide
  | cons x xs ih =>
    simp only [scan, parity, oddLen, endpoint, ih]
    generalize oddLen xs = l
    generalize endpoint x xs = e
    cases p <;> cases x <;> cases l <;> cases e <;> decide

def solve (p : Bool) : List Bool -> List Bool
  | [] => []
  | c :: cs => let x := mid p c; x :: solve x cs

theorem scan_solve (p : Bool) (cs : List Bool) : scan p (solve p cs) = cs := by
  induction cs generalizing p with
  | nil => rfl
  | cons c cs ih =>
    simp only [solve, scan, ih]
    cases p <;> cases c <;> rfl

theorem oddLen_solve (p : Bool) (cs : List Bool) : oddLen (solve p cs) = oddLen cs := by
  induction cs generalizing p with
  | nil => rfl
  | cons c cs ih => simp only [solve, oddLen, ih]

theorem cyclic_solve (p : Bool) (cs : List Bool)
    (h1 : oddLen cs = false) (h2 : parity cs = false) :
    endpoint p (solve p cs) = p := by
  have h := parity_scan p (solve p cs)
  rw [scan_solve, oddLen_solve, h1, h2] at h
  generalize endpoint p (solve p cs) = e at h |-
  cases p <;> cases e <;> first | rfl | contradiction

theorem cyclic_even (p : Bool) (xs : List Bool) (h1 : oddLen xs = false)
    (h2 : endpoint p xs = p) : parity (scan p xs) = false := by
  rw [parity_scan, h1, h2]
  cases p <;> decide

theorem run_constant (f : Nat -> Bool) (m : Nat)
    (h : forall i, i+1 < m -> f i = f (i+1)) :
    forall i, i < m -> f i = f 0 := by
  intro i hi
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [<- h i hi, ih (by omega)]

theorem odd_two_runs (m : Nat) (a b : Bool) (hm : m % 2 = 1)
    (hp : (m * bit a + m * bit b) % 2 = 1) :
    a != b /\ m * bit a + m * bit b = m := by
  cases a <;> cases b <;> simp_all [bit] <;> omega

#print axioms wire_step
#print axioms wire4
#print axioms rigid_pair
#print axioms pair_count
#print axioms pair_middle
#print axioms root_middle
#print axioms cycle_collision
#print axioms alternating_xor
#print axioms parity_scan
#print axioms scan_solve
#print axioms oddLen_solve
#print axioms cyclic_solve
#print axioms cyclic_even
#print axioms run_constant
#print axioms odd_two_runs
end RigidFlip148
