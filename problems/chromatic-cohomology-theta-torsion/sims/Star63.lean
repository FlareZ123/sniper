import Std

namespace Star63
open Lean.Grind
variable {R : Type} [CommRing R]

-- Low-degree-first coefficients; trailing zeroes are harmless.
def ev (x : R) : List R → R
  | [] => 0
  | c::cs => c+x*ev x cs

def quot (a : R) : List R → List R
  | [] => []
  | _::cs => ev a cs :: quot a cs

-- Synthetic division works without any regularity of x-a.
theorem factor (p : List R) (a x : R) :
    ev x p-ev a p=(x-a)*ev x (quot a p) := by
  induction p with
  | nil => simp [ev,quot]; grind
  | cons c cs ih =>
    simp only [ev,quot]
    grind

theorem symmetric (p : List R) (a x : R) :
    ev x (quot a p)=ev a (quot x p) := by
  induction p with
  | nil => rfl
  | cons c cs ih =>
    simp only [quot,ev]
    have h := factor cs a x
    grind

theorem commute (p : List R) (a b : R) :
    quot b (quot a p)=quot a (quot b p) := by
  induction p with
  | nil => rfl
  | cons c cs ih =>
    simp only [quot]
    rw [ih, symmetric cs a b]

def d1 (p : List R) (a x : R) := ev x (quot a p)
def d2 (p : List R) (a b x : R) := ev x (quot b (quot a p))
def d3 (p : List R) (a b c x : R) := ev x (quot c (quot b (quot a p)))

theorem first_difference (p : List R) (a b x : R) :
    d1 p b x-d1 p a x=(b-a)*d2 p a b x := by
  unfold d1 d2
  rw [symmetric p b x, symmetric p a x]
  rw [factor (quot x p) a b, commute p x a]
  rw [symmetric (quot a p) x b]

theorem second_difference (p : List R) (a b c x : R) :
    d2 p a c x-d2 p a b x=(c-b)*d3 p a b c x := by
  exact first_difference (quot a p) b c x

theorem stable (p : List R) (a b x : R)
    (ha : ev a p=0) (hb : ev b p=0) (hx : d1 p a x=0) :
    x*((b-a)*d2 p a b x)=b*((b-a)*d2 p a b x) := by
  have h1 := factor p a b
  have h2 := factor (quot a p) b x
  unfold d1 at hx
  unfold d2
  grind

theorem stable_second (p : List R) (a b c x : R)
    (ha : ev a p=0) (hc : ev c p=0) (hx : d1 p a x=0) :
    x*((c-a)*(d2 p a b x+(c-b)*d3 p a b c x))=
      c*((c-a)*(d2 p a b x+(c-b)*d3 p a b c x)) := by
  have h := stable p a c x ha hc hx
  have h2 := second_difference p a b c x
  grind

def bitVal (t : R) (b : Bool) : R := if b then t else 0


-- Explicit solution for every binary terminal assignment. Use Boolean
-- comparisons, so the construction works over rings even when t=0.
def binaryY (t : R) (a b c : Bool) : R :=
  if a=b then bitVal t a-bitVal t c else 0

theorem binary_row1 (t : R) (a b c : Bool) :
    (bitVal t b-bitVal t a)*binaryY t a b c=0 := by
  cases a <;> cases b <;> cases c <;> simp [bitVal,binaryY] <;> grind

theorem binary_row2 (t : R) (a b c : Bool) :
    (bitVal t c-bitVal t a)*(binaryY t a b c+bitVal t c-bitVal t b)=0 := by
  cases a <;> cases b <;> cases c <;> simp [bitVal,binaryY] <;> grind

-- At the one-hot assignment pure powers evaluate to the standard basis.
theorem pure_cube_eval (i j : Nat) :
    (bitVal (1 : Int) (decide (i=j)))^3 = if i=j then 1 else 0 := by
  by_cases h : i=j <;> simp [bitVal,h]

theorem affine_grade (m t q h e : Int) :
    (m-3)*t+3+(m-2)*(q+h*e) =
      (m-2)*(t+q+h*e)+3-t := by grind

theorem size_bound (K B c : Int) (hc : c ≤ K) (hb : B ≤ K+c) :
    81*K+27*B ≤ 135*K := by omega

#print axioms factor
#print axioms symmetric
#print axioms commute
#print axioms first_difference
#print axioms second_difference
#print axioms stable
#print axioms stable_second
#print axioms binary_row1
#print axioms binary_row2
#print axioms pure_cube_eval
#print axioms affine_grade
#print axioms size_bound
end Star63
