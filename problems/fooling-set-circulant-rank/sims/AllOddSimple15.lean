import Lean

namespace AllOddSimple15

-- Formal multiplicity t changes the weight of the nontrivial simple-prime
-- stratum, not the underlying function, support, or subgroup.
def weight (N M t : Int) : Int := N + (t-1)*M

theorem interpolate_up (N M E F r : Int) (hr : 5 ≤ r) (hM : E ≤ M)
    (h5 : 5*E+F-1 ≤ weight N M 5) :
    r*E+F-1 ≤ weight N M r := by
  have h := Int.mul_nonneg (show 0 ≤ r-5 by omega) (show 0 ≤ M-E by omega)
  unfold weight at *
  grind

theorem interpolate_down (N M E F r t : Int) (hr : r ≤ t) (hM : M ≤ E)
    (ht : t*E+F-1 ≤ weight N M t) :
    r*E+F-1 ≤ weight N M r := by
  have h := Int.mul_nonneg (show 0 ≤ t-r by omega) (show 0 ≤ E-M by omega)
  unfold weight at *
  grind

theorem interpolate_gap_two (N M E F r t : Int) (hr : r+2 ≤ t) (hM : M+1 ≤ E)
    (ht : t*E+F-3 ≤ weight N M t) :
    r*E+F-1 ≤ weight N M r := by
  have h := Int.mul_nonneg (show 0 ≤ t-r-2 by omega) (show 0 ≤ E-M-1 by omega)
  unfold weight at *
  grind

-- Strengthened two-axis overlap. At least one underlying odd prime is >=5;
-- interchange the two projections if necessary.
def overlap (H K A B : Int) : Int := K*A+H*B-H*K

theorem overlap_plus (H K A B : Int) (hH : 3 ≤ H) (hK : 5 ≤ K)
    (hA : 2*H ≤ 3*A) (hB : 4*K ≤ 5*B) :
    A+B+1 ≤ overlap H K A B := by
  have h1 := Int.mul_nonneg (show 0 ≤ 3*A-2*H by omega) (show 0 ≤ K-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ 5*B-4*K by omega) (show 0 ≤ H-1 by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ H-3 by omega) (show 0 ≤ K-5 by omega)
  unfold overlap
  grind

theorem overlap_symm (H K A B : Int) : overlap H K A B = overlap K H B A := by
  unfold overlap
  grind

-- One-axis budget at t=F-2, with J the largest interaction conductor.
theorem first_axis_identity (E F M J : Int) :
    (F-3)*M+(F-1)*(E+1-M)+E-J+1-((F-2)*E+F-1)
      = 2*(E-M)-(J-1) := by grind

theorem absent_common_level (E M p l : Int) (hp : 3 ≤ p) (hl : 1 ≤ l)
    (hM : (p-1)*l ≤ E-M) : p*l-1 ≤ 2*(E-M) := by
  have h := Int.mul_nonneg (show 0 ≤ p-2 by omega) (show 0 ≤ l by omega)
  grind

-- With a common positive level and a trivial level in the first source,
-- the extra cross-cover row alone covers the full J-1 deficit.
theorem common_with_zero (p q l : Int) (hp : 3 ≤ p) (hq : 3 ≤ q)
    (hlarge : 5 ≤ p ∨ 5 ≤ q) (hl : 1 ≤ l) :
    p*l-1 ≤ (q-1)*(p-2)*l := by
  have h1 : p ≤ (q-1)*(p-2) := by
    rcases hlarge with h | h
    · have h2 := Int.mul_nonneg (show 0 ≤ q-3 by omega) (show 0 ≤ p-2 by omega)
      grind
    · have h2 := Int.mul_nonneg (show 0 ≤ q-5 by omega) (show 0 ≤ p-2 by omega)
      grind
  have h2 := Int.mul_nonneg (show 0 ≤ (q-1)*(p-2)-p by omega) (show 0 ≤ l by omega)
  grind

theorem common_without_zero (p q l : Int) (hp : 3 ≤ p) (hq : 3 ≤ q)
    (hlarge : 5 ≤ p ∨ 5 ≤ q) (hl : 1 ≤ l) :
    p*l-1 ≤ 2+(q-1)*((p-2)*l-1) := by
  have h1 := common_with_zero p q 1 hp hq hlarge (by omega)
  have h2 : p ≤ (q-1)*(p-2) := by
    rcases hlarge with h | h
    · have h2 := Int.mul_nonneg (show 0 ≤ q-3 by omega) (show 0 ≤ p-2 by omega)
      grind
    · have h2 := Int.mul_nonneg (show 0 ≤ q-5 by omega) (show 0 ≤ p-2 by omega)
      grind
  have h3 := Int.mul_nonneg (show 0 ≤ (q-1)*(p-2)-p by omega) (show 0 ≤ l-1 by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ p-3 by omega) (show 0 ≤ q-2 by omega)
  grind

-- If the simple-prime stratum lies on the larger axis only, the
-- opposite-axis bound at t=E (the gap-two case) is already enough.
theorem other_axis_gap_two (E F J M : Int) (he : 3 ≤ E) (hF : F=E+2) (hJ : J ≤ F) :
    E*E+F-1 ≤ (E-1)*M+(E-1)*(F+1-M)+F-J+1 := by
  subst F
  grind

theorem switch_target (E F t : Int) (hE : 1 ≤ E) (ht : t ≤ F) :
    t*E+F-1 ≤ E*F+t-1 := by
  have h := Int.mul_nonneg (show 0 ≤ F-t by omega) (show 0 ≤ E-1 by omega)
  grind

-- Exact rectangular bound at the upper endpoint (t=F-2).
def endpoint (E F H K A B eps : Int) : Int :=
    (E-H)*(F-K)+(E-H)*(K-B)+(F-K)*(H-A)+(F-3)*(A+B+eps)

theorem endpoint_identity (E F H K A B eps : Int) :
    endpoint E F H K A B eps-((F-2)*E+F-1) =
      (F-3)*(eps-1)+overlap H K A B+2*(E-1-A)-A+(F-E-3)*B := by
  unfold endpoint overlap
  grind

theorem endpoint_mixed (E F H K A B : Int) (hg : E+2 ≤ F)
    (hA : A ≤ E-1) (hB : 0 ≤ B) (hP : A+B ≤ overlap H K A B) :
    (F-2)*E+F-1 ≤ endpoint E F H K A B 1 := by
  have h := Int.mul_nonneg (show 0 ≤ F-E-2 by omega) hB
  have he := endpoint_identity E F H K A B 1
  grind

theorem endpoint_pure_identity (E F H K A B : Int) :
    endpoint E F H K A B 0-((F-2)*E+F-1) =
      overlap H K A B-A-B+E-1-2*A+(F-E-2)*(B-1) := by
  have he := endpoint_identity E F H K A B 0
  grind

theorem endpoint_proper (E F H K A B : Int) (hg : E+2 ≤ F)
    (hE : 0 ≤ E) (hA : 3*(A+1) ≤ E) (hB : 1 ≤ B)
    (hP : A+B+1 ≤ overlap H K A B) :
    (F-2)*E+F-1 ≤ endpoint E F H K A B 0 := by
  have h := Int.mul_nonneg (show 0 ≤ F-E-2 by omega) (show 0 ≤ B-1 by omega)
  have he := endpoint_pure_identity E F H K A B
  grind

theorem endpoint_top_identity (E F K B C : Int) :
    endpoint E F E K (E-1-C) B 0-((F-2)*E+F-1) =
      (F-3)*(B-1)-(E-1)-K+(3-K)*C := by
  unfold endpoint
  grind

theorem large_k_totient (K B : Int) (h : (5 ≤ K ∧ 4*K ≤ 5*B) ∨ (9 ≤ K ∧ 2*K ≤ 3*B)) :
    2*K ≤ 5*(B-2) := by
  rcases h with h | h <;> omega

theorem endpoint_top_large (E F K B C : Int) (hE : 9 ≤ E)
    (hg : E+2 ≤ F) (hK : 5 ≤ K) (hB : 2*K ≤ 5*(B-2))
    (hC : 0 ≤ C) (hCE : 3*(C+1) ≤ E) :
    (F-2)*E+F-1 ≤ endpoint E F E K (E-1-C) B 0 := by
  have h1 := Int.mul_nonneg (show 0 ≤ F-E-2 by omega) (show 0 ≤ B-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ 5*(B-2)-2*K by omega) (show 0 ≤ E-1 by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ 6*(E-1)-5*E by omega) (show 0 ≤ K by omega)
  have h4 := Int.mul_nonneg (show 0 ≤ E-3*(C+1) by omega) (show 0 ≤ K by omega)
  have he := endpoint_top_identity E F K B C
  grind

theorem endpoint_top_small (E F C : Int) :
    endpoint E F E 3 (E-1-C) 2 0+1-((F-2)*E+F-1) = F-E-4 := by
  have he := endpoint_top_identity E F 3 2 C
  omega

#print axioms interpolate_up
#print axioms interpolate_down
#print axioms interpolate_gap_two
#print axioms overlap_plus
#print axioms overlap_symm
#print axioms first_axis_identity
#print axioms absent_common_level
#print axioms common_with_zero
#print axioms common_without_zero
#print axioms other_axis_gap_two
#print axioms switch_target
#print axioms endpoint_identity
#print axioms endpoint_mixed
#print axioms endpoint_pure_identity
#print axioms endpoint_proper
#print axioms endpoint_top_identity
#print axioms large_k_totient
#print axioms endpoint_top_large
#print axioms endpoint_top_small

end AllOddSimple15
