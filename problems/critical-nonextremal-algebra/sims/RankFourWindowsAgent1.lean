import Std

/-! Checked scalar and dimension core of the consecutive rank-four obstruction.
The ambient finite-dimensional tensor and matrix-space theorem are analytic. -/
open Lean.Grind
namespace RankFourWindowsAgent1

/-- The minor of a sum of two outer products is the product of the
corresponding row and column minors, in every characteristic. -/
theorem outer_sum_minor (F : Type) [Field F]
    (a b c d p q r s : F) :
    (a*p+c*r)*(b*q+d*s) - (a*q+c*s)*(b*p+d*r) =
      (a*d-b*c)*(p*s-q*r) := by grind

/-- Two independent columns permit cancellation of each scalar coefficient. -/
theorem two_column_cancel (F : Type) [Field F]
    (a b p q r s : F) (hdet : p*s-q*r ≠ 0)
    (h1 : a*p+b*r=0) (h2 : a*q+b*s=0) : a=0 /\ b=0 := by
  have ha : a*(p*s-q*r)=0 := by
    calc
      a*(p*s-q*r) = (a*p+b*r)*s-(a*q+b*s)*r := by grind
      _ = 0 := by rw [h1,h2]; grind
  have hb : b*(p*s-q*r)=0 := by
    calc
      b*(p*s-q*r) = p*(a*q+b*s)-q*(a*p+b*r) := by grind
      _ = 0 := by rw [h1,h2]; grind
  rcases Field.of_mul_eq_zero ha with ha | ha
  · rcases Field.of_mul_eq_zero hb with hb | hb
    · exact ⟨ha,hb⟩
    · contradiction
  · contradiction

/-- A nonzero coordinate of the fixed kernel tensor makes its corresponding
slice injective on the remaining tensor factor. -/
theorem line_slice_injective (F : Type) [Field F] {R : Type}
    (z : F) (hz : z ≠ 0) (x y : R -> F)
    (h : forall r, z*x r = z*y r) : x=y := by
  funext r
  have h0 : z*(x r-y r)=0 := by have := h r; grind
  rcases Field.of_mul_eq_zero h0 with h0 | h0
  · contradiction
  · grind

/-- The repeated-factor step is pointwise cancellation: if two independent
first coefficients give a tensor vanishing on a suffix-complement, both
suffix coordinates vanish there. -/
theorem repeated_factor_step (F : Type) [Field F] {R : Type}
    (p q r s : F) (hdet : p*s-q*r ≠ 0)
    (b c : R -> F) (outside : R -> Prop)
    (h1 : forall x, outside x -> b x*p+c x*r=0)
    (h2 : forall x, outside x -> b x*q+c x*s=0) :
    forall x, outside x -> b x=0 /\ c x=0 := by
  intro x hx
  exact two_column_cancel F (b x) (c x) p q r s hdet (h1 x hx) (h2 x hx)

/-- The selected first-coordinate slices separate tensors whose remaining
coordinates all lie in the same fixed kernel. -/
theorem kernel_slices_injective (F U P R S : Type)
    (K : (U -> P -> F) -> Prop) (sel : S -> U)
    (separate : forall a b, K a -> K b ->
      (forall s p, a (sel s) p=b (sel s) p) -> a=b)
    (x y : U -> P -> R -> F)
    (hx : forall r, K (fun u p => x u p r))
    (hy : forall r, K (fun u p => y u p r))
    (h : forall s p r, x (sel s) p r=y (sel s) p r) : x=y := by
  funext u p r
  have hr := separate _ _ (hx r) (hy r) (fun s p => h s p r)
  exact congrFun (congrFun hr u) p

/-- A four-subspace sum, rather than a union of four subspaces. -/
def blockSum (X : Type) (add : X -> X -> X) (U : Nat -> X -> Prop)
    (s j : Nat) (x : X) : Prop :=
  Exists fun a => Exists fun b => Exists fun c => Exists fun d =>
    U (s+j) a /\ U (s+j+1) b /\ U (s+j+2) c /\ U (s+j+3) d /\
    x=add (add (add a b) c) d

/-- Exact adjacent-marginal propagation from two saturated four-window
blocks; the offset shift is one, not a claim about a global endpoint. -/
theorem adjacent_margin (X : Type) (add : X -> X -> X)
    (U M : Nat -> X -> Prop) (j : Nat)
    (h0 : forall x, M (j+1) x <-> blockSum X add U 0 (j+1) x)
    (h1 : forall x, M j x <-> blockSum X add U 1 j x) :
    forall x, M j x <-> M (j+1) x := by
  intro x
  rw [h0 x,h1 x]
  have he : 1+j=0+(j+1) := by omega
  unfold blockSum
  rw [he]

/-- Line compression leaves only the four-dimensional equality case. -/
theorem line_budget (d t c : Nat) (hd : 4<=d) (ht : 1<=t)
    (hc : c=d*t) (hc4 : c<=4) : d=4 /\ t=1 /\ c=4 := by
  have hdt : d<=d*t := by
    simpa using Nat.mul_le_mul_left d ht
  have h4t : 4*t<=d*t := Nat.mul_le_mul_right t hd
  omega

/-- All feasible dimension profiles of the two-core compression. The
exceptional three-dimensional case is then killed by repeated factors. -/
theorem plane_budget (d m t c : Nat) (hd : 6<=d) (hm : m<=4)
    (hspan : d<=2*m) (ht : 1<=t) (hcm : m<=c) (hc : c<=4)
    (htrim : (d-m)*t<=c) :
    (m=4 /\ c=4 /\ t<=2) \/ (d=6 /\ m=3 /\ t=1) := by
  have hm3 : 3<=m := by omega
  by_cases hm4 : m=4
  · left
    have h2 : 2<=d-m := by omega
    have h2t := Nat.mul_le_mul_right t h2
    omega
  · right
    have hm' : m=3 := by omega
    have hd' : d=6 := by omega
    rw [hm',hd'] at htrim
    omega

/-- Exact cutoff seven from the stronger rank-four obstruction and the
standard penultimate lower bound in the no-fixed-end branch. -/
theorem cutoff_seven (w1 w2 w3 w4 w5 w6 : Nat)
    (h1 : 7<=w1) (h2 : 5<=w2) (h3 : 5<=w3) (h4 : 4<=w4)
    (h5 : 3<=w5) (h6 : 3<=w6) :
    28<=w1+w2+w3+w4+w5+w6+1 := by omega

/-- Exact cutoff eight after the rank-three tail induction steps. -/
theorem cutoff_eight (w1 w2 w3 w4 w5 w6 w7 : Nat)
    (h1 : 8<=w1) (h2 : 5<=w2) (h3 : 5<=w3) (h4 : 5<=w4)
    (h5 : 4<=w5) (h6 : 4<=w6) (h7 : 4<=w7) :
    36<=w1+w2+w3+w4+w5+w6+w7+1 := by omega

end RankFourWindowsAgent1
#print axioms RankFourWindowsAgent1.outer_sum_minor
#print axioms RankFourWindowsAgent1.two_column_cancel
#print axioms RankFourWindowsAgent1.line_slice_injective
#print axioms RankFourWindowsAgent1.repeated_factor_step
#print axioms RankFourWindowsAgent1.kernel_slices_injective
#print axioms RankFourWindowsAgent1.adjacent_margin
#print axioms RankFourWindowsAgent1.line_budget
#print axioms RankFourWindowsAgent1.plane_budget
#print axioms RankFourWindowsAgent1.cutoff_seven
#print axioms RankFourWindowsAgent1.cutoff_eight
