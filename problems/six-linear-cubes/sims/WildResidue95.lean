import Lean

/-! Literal finite residue classification for affine r,s and cubic z, together
with the uniform valuation lifting inequalities. The surrounding 3-adic
and polynomial-degree argument is in the analytic manuscript. -/
namespace WildResidue95

abbrev F := Fin 3
abbrev P := List F

def padd : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pneg (p : P) : P := p.map (fun x => 0-x)

def pmul : P → P → P
  | [], _ => []
  | a::p, q => padd (q.map (fun x => a*x)) (0::pmul p q)

def psq (p : P) : P := pmul p p

def residue (a b c d e : F) : P :=
  let rr := psq [0,a]
  let ss := psq [1,b]
  let zz := psq [0,c,d,e]
  let G := padd (padd [1] ss) (pneg rr)
  padd (pmul G (padd (padd zz ss) (pneg (pmul rr ss)))) (psq (padd rr [1]))

def supportFrom (j n : Nat) : P → Bool
  | [] => true
  | a::p => ((a == 0) || (n%3 == j)) && supportFrom j (n+1) p

def nonzeroSupport (p : P) (j : Nat) : Bool :=
  p.any (fun x => x != 0) && supportFrom j 0 p

def allowed (a b c d e : F) (j : Fin 2) : Prop :=
  a = 0 ∧ e = 0 ∧
  ((j.val = 1 ∧ b = 0 ∧ c ≠ 0 ∧ d = 0) ∨
   (j.val = 0 ∧ b = 0 ∧ c = 0 ∧ d ≠ 0) ∨
   (j.val = 0 ∧ b ≠ 0 ∧ c ≠ 0 ∧ d = 0))

instance (a b c d e : F) (j : Fin 2) : Decidable (allowed a b c d e j) := by
  unfold allowed
  infer_instance

def checkCase (a b c d e : F) (j : Fin 2) : Bool :=
  !nonzeroSupport (residue a b c d e) (j.val+1) || decide (allowed a b c d e j)

def all3 : List F := [0,1,2]
def all2 : List (Fin 2) := [0,1]

def checkAll : Bool :=
  all3.all (fun a => all3.all (fun b => all3.all (fun c =>
  all3.all (fun d => all3.all (fun e => all2.all (checkCase a b c d e))))))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem checkAll_true : checkAll = true := by decide

theorem mem_all3 (a : F) : a ∈ all3 := by
  have h : a.val = 0 ∨ a.val = 1 ∨ a.val = 2 := by
    have hb := a.isLt
    omega
  rcases h with h | h | h
  · have hh : a = 0 := Fin.ext h
    simp [all3,hh]
  · have hh : a = 1 := Fin.ext h
    simp [all3,hh]
  · have hh : a = 2 := Fin.ext h
    simp [all3,hh]

theorem mem_all2 (j : Fin 2) : j ∈ all2 := by
  have h : j.val = 0 ∨ j.val = 1 := by
    have hb := j.isLt
    omega
  rcases h with h | h
  · have hh : j = 0 := Fin.ext h
    simp [all2,hh]
  · have hh : j = 1 := Fin.ext h
    simp [all2,hh]

/-- Exhausts all 3^5 coefficient tuples and both nonzero exponent classes.
No bound on original coefficients or heights is involved in this residue check. -/
theorem affine_rs_cubic_z_classification (a b c d e : F) (j : Fin 2)
    (h : nonzeroSupport (residue a b c d e) (j.val+1) = true) :
    allowed a b c d e j := by
  have ha := List.all_eq_true.mp checkAll_true a (mem_all3 a)
  have hb := List.all_eq_true.mp ha b (mem_all3 b)
  have hc := List.all_eq_true.mp hb c (mem_all3 c)
  have hd := List.all_eq_true.mp hc d (mem_all3 d)
  have he := List.all_eq_true.mp hd e (mem_all3 e)
  have hj := List.all_eq_true.mp he j (mem_all2 j)
  unfold checkCase at hj
  rw [h] at hj
  simp at hj
  exact hj

/-- The error terms beyond the first and third powers of an increment of
valuation k/e cannot affect the output levels before the next digit. -/
def level (e k : Nat) := min (3*k) (e+k)

theorem lift_level_strict (e k : Nat) : level e k < level e (k+1) := by
  unfold level
  omega

theorem lift_level_width (e k : Nat) : level e (k+1) ≤ level e k+3 := by
  unfold level
  omega

theorem lift_quadratic_bound (e k : Nat) (hk : 1 ≤ k) :
    level e (k+1) ≤ e+2*k := by
  unfold level
  omega

theorem lift_sixth_bound (e k : Nat) (hk : 1 ≤ k) :
    level e (k+1) ≤ 6*k := by
  unfold level
  omega

theorem lift_cube_mixed_bound (e k : Nat) (hk : 1 ≤ k) :
    level e (k+1) ≤ e+3*k := by
  unfold level
  omega

open Lean.Grind
variable {R : Type} [CommRing R]

/-- Expansion used by the valuation-lifting checker; the omitted terms have
coefficients divisible by three or are the sixth power of the increment. -/
theorem sixth_increment (x d : R) :
    (x+d)^6-x^6 = 6*x^5*d + 20*x^3*d^3 +
      15*x^4*d^2 + 15*x^2*d^4 + 6*x*d^5 + d^6 := by grind

theorem scalar_increment (g z u v : R) :
    (g+u)^3+3*(g+u)*(z+v)^2-(g^3+3*g*z^2) =
      3*(g^2+z^2)*u+6*g*z*v+u^3+
      3*g*u^2+3*g*v^2+6*u*z*v+3*u*v^2 := by grind

#print axioms affine_rs_cubic_z_classification
#print axioms lift_level_strict
#print axioms lift_level_width
#print axioms lift_quadratic_bound
#print axioms lift_sixth_bound
#print axioms lift_cube_mixed_bound
#print axioms sixth_increment
#print axioms scalar_increment
end WildResidue95
