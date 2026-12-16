import Std
/-! Exact q=16 literal transversal certificate for the 616-block construction.
The field is the polynomial basis modulo X^4+X+1. No native_decide. -/
namespace Affine516Witness3
abbrev F := Fin 16

def add (a b : F) : F := Fin.ofNat 16 (a.val ^^^ b.val)
def xt (a : Nat) : Nat := if a < 8 then 2*a else (2*a) ^^^ 19
def mul (a b : F) : F := Fin.ofNat 16 (
  (if b.val % 2 = 1 then a.val else 0) ^^^
  (if (b.val / 2) % 2 = 1 then xt a.val else 0) ^^^
  (if (b.val / 4) % 2 = 1 then xt (xt a.val) else 0) ^^^
  (if b.val / 8 = 1 then xt (xt (xt a.val)) else 0))
def sq (a : F) := mul a a
def inv (a : F) : F := mul (mul (sq a) (sq (sq a))) (sq (sq (sq a)))
def trace (a : F) := add (add a (sq a)) (add (sq (sq a)) (sq (sq (sq a))))
def w (i : Fin 8) : F := Fin.ofNat 16 i.val
def isW (a : F) : Bool := a.val < 8

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem add_laws : (∀ a : F, add a 0 = a ∧ add a a = 0) ∧
  (∀ a b : F, add a b = add b a) ∧
  (∀ a b c : F, add (add a b) c = add a (add b c)) := by decide

theorem mul_units : (∀ a : F, mul a 0 = 0 ∧ mul a 1 = a) ∧
    (∀ a : F, a ≠ 0 → mul a (inv a) = 1) ∧
    (∀ a b : F, mul a b = mul b a) := by decide

theorem mul_assoc : ∀ a b c : F, mul (mul a b) c = mul a (mul b c) := by decide

theorem mul_distrib : ∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c) := by decide

theorem trace_cosets : (∀ a : F, trace a = if isW a then 0 else 1) ∧
    (∀ a b : F, isW (add a b) = (isW a == isW b)) := by decide

def low (a : F) : Bool := a.val % 2 == 1
def endX (a b : F) : F := add (add a b) (add (if low a then 5 else 0) (if low b then 2 else 0))
def endY (a b : F) : F := add a (add (if low a then 2 else 0) (if low b then 5 else 0))
def transX (t a b : F) : F := add (mul (add 1 t) a) (mul t (endX a b))
def transY (t a b : F) : F := add (mul (add 1 t) b) (mul t (endY a b))
def slope (t : F) : F := match t.val with
  | 2 => 14 | 3 => 15 | 4 => 4 | 5 => 5 | 6 => 6 | 7 => 7
  | 8 => 8 | 9 => 9 | 10 => 13 | 11 => 12 | 12 => 11 | 13 => 10 | 14 => 2 | 15 => 3 | _ => 0
def ints (t : F) : List F :=
  if t.val = 2 || t.val = 3 || t.val = 14 || t.val = 15 then [0,5,11,14]
  else if t.val = 4 || t.val = 5 then [0,7,11,12]
  else if t.val = 6 || t.val = 7 then [0,3,4,7]
  else if t.val = 8 || t.val = 9 then [0,7,10,13]
  else [0,1,14,15]
def pairs : List (Fin 8 × Fin 8) := (List.finRange 8).flatMap fun a => (List.finRange 8).map fun b => (a,b)
def transSlice (t : F) : List (F × F) := pairs.map fun (a,b) => (transX t (w a) (w b),transY t (w a) (w b))
def inTarget (t x y : F) : Bool := if t.val < 2 then isW x && isW y else (ints t).contains (add y (mul (slope t) x))
def targetSlice (t : F) : List (F × F) := ((List.finRange 16).flatMap fun x => (List.finRange 16).map fun y => (x,y)).filter fun (x,y) => inTarget t x y

theorem trans_nodup : ∀ t : F, (transSlice t).Nodup := by decide

theorem trans_in_target : ∀ t : F, ∀ a b : Fin 8, inTarget t (transX t (w a) (w b)) (transY t (w a) (w b)) = true := by decide

theorem target_size : ∀ t : F, (targetSlice t).length = 64 := by decide

theorem target_nodup : ∀ t : F, (targetSlice t).Nodup := by decide

theorem trans_size : ∀ t : F, (transSlice t).length = 64 := by decide
-- Direct check at every slice coordinate of equality with the literal row target.
-- The length, inclusion, and no-duplicates checks above independently suffice.
-- A boolean check by each marked/unmarked t rather than evaluating all 5-D points.
def checkSlice (t : F) : Bool := (targetSlice t).all fun p => (transSlice t).contains p
theorem target_in_trans : ∀ t : F, checkSlice t = true := by decide

theorem counts : 64 + 14*12 = 232 ∧ 2*3*8*8 = 384 ∧ 232+384=616 ∧ 16^5 = 232*16^3+384*16^2 := by decide

#print axioms add_laws
#print axioms mul_units
#print axioms mul_assoc
#print axioms mul_distrib
#print axioms trace_cosets
#print axioms trans_nodup
#print axioms trans_in_target
#print axioms target_size
#print axioms target_nodup
#print axioms trans_size
#print axioms target_in_trans
#print axioms counts
end Affine516Witness3
