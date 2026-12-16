import Std
namespace ElementaryMixedReview83

def F3 (ell i v : Nat) : Int :=
  if i+v <= ell && ell < i+v+3 then 1 else 0

theorem exceptional_rank_two :
    ∀ ell : Fin 3, ∃ v : Fin 3, (v.val=0 ∨ v.val=2) ∧
      ∃ i : Fin 3, F3 (ell.val+1) i.val v.val ≠
        F3 (ell.val+1) ((i.val+1)%3) v.val := by decide

def P (p a b z : Int) := (a+(p-a)*z)*(b+(p-b)*z)

theorem adjacent (p a b z : Int) :
    P p a b z - P p (a-1) (b+1) z = (b-a+1)*(1-z)^2 := by
  unfold P
  grind

theorem wrapped (p b z : Int) :
    P p 1 b z - z*P p p (b+1) z = b*(1-z)^2 := by
  unfold P
  grind

theorem midpointTriangle (p R i j : Nat) (hR : R < p)
    (hij : i+j ≤ R) (hmod : (2*i+j)%p=R) : 2*i+j=R := by
  have hlt : 2*i+j < R+p := by omega
  by_cases h : 2*i+j < p
  · rwa [Nat.mod_eq_of_lt h] at hmod
  · have hs : p ≤ 2*i+j := by omega
    have hl : 2*i+j-p < p := by omega
    rw [Nat.mod_eq_sub_mod hs, Nat.mod_eq_of_lt hl] at hmod
    omega

theorem midpointParameter (R i j : Nat) (h : 2*i+j=R) :
    i ≤ R/2 ∧ j = R-2*i ∧ i+j ≤ R := by omega

theorem midpointParameterInv (R i : Nat) (h : i ≤ R/2) :
    2*i+(R-2*i)=R ∧ i+(R-2*i)≤R := by omega

#print axioms exceptional_rank_two
#print axioms adjacent
#print axioms wrapped
#print axioms midpointTriangle
#print axioms midpointParameter
#print axioms midpointParameterInv
end ElementaryMixedReview83
