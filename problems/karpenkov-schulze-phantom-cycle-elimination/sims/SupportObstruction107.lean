import Std
namespace SupportObstruction107
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option maxSynthPendingDepth 1000

abbrev F4 := Fin 4

def add4 (x y : F4) : F4 := ⟨(x.val ^^^ y.val)%4, Nat.mod_lt _ (by decide)⟩

def mul4 (x y : F4) : F4 :=
  if x = 0 ∨ y = 0 then 0 else
  if x = 1 then y else if y = 1 then x else
  if x = y then if x = 2 then 3 else 2 else 1

-- A small exact field table. The convention is 2=a,3=a+1, a^2+a+1=0.
theorem table_associative : ∀ x y z : F4, mul4 (mul4 x y) z = mul4 x (mul4 y z) := by decide

theorem table_distributive : ∀ x y z : F4, mul4 x (add4 y z) = add4 (mul4 x y) (mul4 x z) := by decide

structure V where
  x : F4
  y : F4
  z : F4
  deriving DecidableEq

def add (p q : V) : V := ⟨add4 p.x q.x,add4 p.y q.y,add4 p.z q.z⟩
def smul (a : F4) (p : V) : V := ⟨mul4 a p.x,mul4 a p.y,mul4 a p.z⟩
def zero : V := ⟨0,0,0⟩

def det (p q r : V) : F4 :=
  add4 (add4 (mul4 p.x (add4 (mul4 q.y r.z) (mul4 q.z r.y)))
              (mul4 p.y (add4 (mul4 q.x r.z) (mul4 q.z r.x))))
       (mul4 p.z (add4 (mul4 q.x r.y) (mul4 q.y r.x)))

def f (i : Fin 6) : V :=
  match i.val with
  | 0 => ⟨3,3,1⟩
  | 1 => ⟨3,1,3⟩
  | 2 => ⟨1,3,3⟩
  | 3 => ⟨1,0,0⟩
  | 4 => ⟨0,1,0⟩
  | _ => ⟨0,0,1⟩

theorem balanced : add (add (add (add (add (f 0) (f 1)) (f 2)) (f 3)) (f 4)) (f 5) = zero := by decide

theorem full_spark : ∀ i j k : Fin 6, i ≠ j → j ≠ k → i ≠ k → det (f i) (f j) (f k) ≠ 0 := by decide

-- Cramer's numerator equals its nonzero denominator in at least one
-- coordinate. Thus a right-side shared force is zero in every split.
def splitCheck (i j k s : Fin 6) : Bool :=
  if i < j ∧ j < k ∧ s ≠ i ∧ s ≠ j ∧ s ≠ k then
    (det (f s) (f j) (f k) == det (f i) (f j) (f k)) ||
    (det (f i) (f s) (f k) == det (f i) (f j) (f k)) ||
    (det (f i) (f j) (f s) == det (f i) (f j) (f k))
  else true

theorem no_singleton_split_check : ∀ i j k s : Fin 6, splitCheck i j k s = true := by decide

theorem no_singleton_split (i j k s : Fin 6) (h1 : i < j) (h2 : j < k)
    (h3 : s ≠ i) (h4 : s ≠ j) (h5 : s ≠ k) :
  det (f s) (f j) (f k) = det (f i) (f j) (f k) ∨
  det (f i) (f s) (f k) = det (f i) (f j) (f k) ∨
  det (f i) (f j) (f s) = det (f i) (f j) (f k) := by
  have h := no_singleton_split_check i j k s
  simpa [splitCheck,h1,h2,h3,h4,h5,or_assoc] using h

-- Arithmetic of the fixed-split quotient obstruction.
theorem quotient_support_bounds (n l r : Nat) (hn : 2 ≤ n) (hl : 2 ≤ l) (hr : 1 ≤ r) :
  n+1 ≤ n-1+l ∧ n+1 ≤ n+r ∧ n+1 ≤ n+l+r-1 := by omega

theorem real_good_rows (m b : Nat) (h : 2*b ≤ m+1) (hm : 2 ≤ m) :
  m/2 ≤ m-b := by omega

#print axioms table_associative
#print axioms table_distributive
#print axioms balanced
#print axioms full_spark
#print axioms no_singleton_split_check
#print axioms no_singleton_split
#print axioms quotient_support_bounds
#print axioms real_good_rows
end SupportObstruction107
