import Lean

/-! Literal four-by-four lift of the three-by-three correlated obstruction.
The universal implication assumes only vanishing actual indexed three-minors.
No rank equality, quotient theorem, or source assertion is assumed. -/
namespace M34Lift146
open Lean.Grind

section Ring
variable {R : Type} [CommRing R]
abbrev Mat4 (R : Type) := Fin 4 → Fin 4 → R

def det3 (M : Mat4 R) (i j k a b c : Fin 4) : R :=
  M i a*(M j b*M k c-M j c*M k b)-
  M i b*(M j a*M k c-M j c*M k a)+
  M i c*(M j a*M k b-M j b*M k a)

def RankLE2 (M : Mat4 R) : Prop := ∀ i j k a b c, det3 M i j k a b c=0

def M34 (x y z t : R) (i j : Fin 4) : R :=
  match i.val,j.val with
  | 0,0 => x | 0,1 => 1 | 0,2 => 0 | 0,3 => t
  | 1,0 => 2 | 1,1 => y | 1,2 => 1 | 1,3 => t
  | 2,0 => 1 | 2,1 => 0 | 2,2 => z | 2,3 => t
  | 3,0 => -1 | 3,1 => -1 | 3,2 => -1 | 3,3 => 1
  | _,_ => 0

def lowerSchur (M : Mat4 R) (i j : Fin 4) : R :=
  M 3 3*M i j-M i 3*M 3 j

theorem lower_schur_minor_identity (M : Mat4 R) (i k j l : Fin 4) :
    lowerSchur M i j*lowerSchur M k l-lowerSchur M i l*lowerSchur M k j =
    M 3 3*det3 M i k 3 j l 3 := by
  simp only [lowerSchur,det3]
  grind

theorem lower_schur_minors_zero (M : Mat4 R) (h : RankLE2 M) (i k j l : Fin 4) :
    lowerSchur M i j*lowerSchur M k l=lowerSchur M i l*lowerSchur M k j := by
  have hz:=h i k 3 j l 3
  have he:=lower_schur_minor_identity M i k j l
  grind

theorem cyclic_products_equal (M : Mat4 R) (h : RankLE2 M) :
    lowerSchur M 0 1*lowerSchur M 1 2*lowerSchur M 2 0=
    lowerSchur M 0 2*lowerSchur M 1 0*lowerSchur M 2 1 := by
  have h1:=lower_schur_minors_zero M h 1 2 0 2
  have h2:=lower_schur_minors_zero M h 0 2 1 2
  grind

theorem literal_rank_two_forces_quadratic (x y z t : R)
    (h : RankLE2 (M34 x y z t)) : t*t+3*t+1=0 := by
  have hc:=cyclic_products_equal (M34 x y z t) h
  simp [lowerSchur,M34] at hc
  grind

def leftA (t : R) (i : Fin 4) : R :=
  match i.val with | 0 => 1 | 1 => -t-2 | 2 => -t-1 | _ => 0

def rightA (t : R) (j : Fin 4) : R :=
  match j.val with | 0 => -1 | 1 => t+1 | 2 => t | _ => 0

def leftB (t : R) (i : Fin 4) : R := if i=3 then 1 else t

def rightB (j : Fin 4) : R := if j=3 then 1 else -1

theorem root_witness_factorization (t : R) (ht : t*t+3*t+1=0) :
    ∀ i j : Fin 4, M34 (-t-1) (-t-1) (t+1) t i j=
      leftA t i*rightA t j+leftB t i*rightB j := by
  intro i j
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
  rcases hi with rfl | rfl | rfl | rfl <;>
    rcases hj with rfl | rfl | rfl | rfl <;>
    simp [M34,leftA,rightA,leftB,rightB] <;> grind

theorem two_factor_minors_zero (M : Mat4 R) (a b c d : Fin 4 → R)
    (h : ∀ i j, M i j=a i*b j+c i*d j) : RankLE2 M := by
  intro i j k x y z
  simp only [det3,h]
  grind

theorem root_witness_minors_zero (t : R) (ht : t*t+3*t+1=0) :
    RankLE2 (M34 (-t-1) (-t-1) (t+1) t) :=
  two_factor_minors_zero _ (leftA t) (rightA t) (leftB t) rightB
    (root_witness_factorization t ht)

theorem root_witness_anchor (t : R) :
    M34 (-t-1) (-t-1) (t+1) t 0 0*M34 (-t-1) (-t-1) (t+1) t 3 3-
    M34 (-t-1) (-t-1) (t+1) t 0 3*M34 (-t-1) (-t-1) (t+1) t 3 0 = -1 := by
  simp [M34]
  grind
end Ring

theorem no_rational_quadratic_root (t : Rat) : t*t+3*t+1 ≠ 0 := by
  intro h
  have hp : (2*t+3)^2=(5 : Rat) := by grind
  have hn:=congrArg Rat.num hp
  have hv : (5 : Rat).num=5 := by decide +kernel
  rw [hv] at hn
  simp at hn
  have hn2 : (2*t+3).num*(2*t+3).num=5 := by simpa [Int.pow_succ] using hn
  have hm:=congrArg (fun z : Int => z%3) hn2
  rw [Int.mul_emod] at hm
  have hc : (2*t+3).num%3=0 ∨ (2*t+3).num%3=1 ∨ (2*t+3).num%3=2 := by omega
  rcases hc with h0 | h1 | h2 <;> simp_all

theorem no_rational_rank_two_literal (x y z t : Rat) :
    ¬ RankLE2 (M34 x y z t) := by
  intro h
  exact no_rational_quadratic_root t (literal_rank_two_forces_quadratic x y z t h)

#print axioms lower_schur_minor_identity
#print axioms lower_schur_minors_zero
#print axioms cyclic_products_equal
#print axioms literal_rank_two_forces_quadratic
#print axioms root_witness_factorization
#print axioms two_factor_minors_zero
#print axioms root_witness_minors_zero
#print axioms root_witness_anchor
#print axioms no_rational_quadratic_root
#print axioms no_rational_rank_two_literal
end M34Lift146
