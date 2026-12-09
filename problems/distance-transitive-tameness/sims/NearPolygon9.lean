import Std
import Std.Tactic

/-! Abstract metric line-profile lemmas for the near-polygon proof.
The profile hypothesis is exactly unique nearest point plus diameter-one line.
No finite-geometry or graph axioms are added to Lean. -/
namespace NearPolygon9

structure MetricData (V : Type) where
  dist : V → V → Nat
  symm : ∀ x y, dist x y = dist y x
  triangle : ∀ x y z, dist x z ≤ dist x y + dist y z

def Profile {V : Type} (f : V → Nat) (L : V → Prop) (p : V) : Prop :=
  L p ∧ ∀ z, L z → z ≠ p → f z = f p + 1

theorem profile_from_unique {V : Type} (f : V → Nat) (L : V → Prop) (p : V)
    (hp : L p) (hnear : ∀ z, L z → z ≠ p → f p < f z)
    (hclique : ∀ z, L z → f z ≤ f p + 1) : Profile f L p := by
  refine ⟨hp, ?_⟩
  intro z hz hne
  have h1 := hnear z hz hne
  have h2 := hclique z hz
  omega

theorem profile_step {V : Type} {f : V → Nat} {L : V → Prop} {p x y : V}
    (h : Profile f L p) (hx : L x) (hy : L y) (hd : f y = f x + 1) : p = x := by
  classical
  by_cases hn : p = x
  · exact hn
  · have hxp := h.2 x hx (Ne.symm hn)
    by_cases he : y = p
    · subst y
      omega
    · have hyp := h.2 y hy he
      omega

theorem profile_equal {V : Type} {f : V → Nat} {L : V → Prop} {p x y : V}
    (h : Profile f L p) (hx : L x) (hy : L y) (hxy : x ≠ y)
    (hd : f x = f y) : p ≠ x ∧ p ≠ y ∧ f x = f p + 1 := by
  classical
  have hpx : p ≠ x := by
    intro he
    subst p
    have hyp := h.2 y hy (Ne.symm hxy)
    omega
  have hpy : p ≠ y := by
    intro he
    subst p
    have hxp := h.2 x hx hxy
    omega
  exact ⟨hpx, hpy, h.2 x hx (Ne.symm hpx)⟩

-- A decreasing line pair has geo-endpoint distance D-2 or D, never D-1.
theorem geo_line_options {V : Type} (M : MetricData V) (L : V → Prop)
    (D : Nat) (x xp y yp p : V)
    (hy : L y) (hyp : L yp) (hyne : y ≠ yp)
    (hX : Profile (M.dist x) L yp) (hP : Profile (M.dist xp) L p)
    (hx : M.dist x xp = 1) (hY : M.dist y yp = 1)
    (_hxy : M.dist x y = D) (hxyp : M.dist x yp + 1 = D)
    (hxpy : M.dist xp y + 1 = D) :
    M.dist xp yp + 2 = D ∨ M.dist xp yp = D := by
  have hlo := M.triangle x xp yp
  have hhi := M.triangle xp y yp
  have hne : M.dist xp yp + 1 ≠ D := by
    intro heq
    have hh : M.dist xp y = M.dist xp yp := by omega
    have h := profile_equal hP hy hyp hyne hh
    have hdist := hX.2 p hP.1 h.2.1
    have htri := M.triangle x xp p
    omega
  omega

-- Good decreasing line pair: unique middle witness on opposite line.
theorem good_middle_witness {V : Type} (M : MetricData V) (L R : V → Prop)
    (D : Nat) (x xp y yp z p q : V)
    (hx : L x) (hxp : L xp) (hz : L z) (hzx : z ≠ x) (hzxp : z ≠ xp)
    (hy : R y) (hyp : R yp) (hyne : y ≠ yp)
    (hyprof : Profile (M.dist y) L xp)
    (hypprof : Profile (M.dist yp) L q)
    (hzprof : Profile (M.dist z) R p)
    (_hxy : M.dist y x = D) (hyxp : M.dist y xp + 1 = D)
    (hypx : M.dist yp x + 1 = D) (hypxp : M.dist yp xp = D) :
    R p ∧ p ≠ y ∧ p ≠ yp ∧ M.dist z p + 1 = D ∧
      (∀ w, R w → w ≠ p → M.dist z w = D) := by
  have hstep : M.dist yp xp = M.dist yp x + 1 := by omega
  have hq := profile_step hypprof hx hxp hstep
  subst q
  have hz1 := hyprof.2 z hz hzxp
  have hz2 := hypprof.2 z hz hzx
  have hs1 := M.symm z y
  have hs2 := M.symm z yp
  have heq : M.dist z y = M.dist z yp := by omega
  have h := profile_equal hzprof hy hyp hyne heq
  refine ⟨hzprof.1,h.1,h.2.1,?_,?_⟩
  · omega
  · intro w hw hwp
    have h1 := hzprof.2 w hw hwp
    omega

-- Bad decreasing line pair: no middle witness; all other points at D.
theorem bad_middle_no_witness {V : Type} (M : MetricData V) (R : V → Prop)
    (D : Nat) (xp y yp z p : V)
    (hy : R y) (hyp : R yp) (hP : Profile (M.dist z) R p)
    (hzxp : M.dist z xp = 1) (hypY : M.dist yp y = 1)
    (hzY : M.dist z y = D) (hxyp : M.dist xp yp + 2 = D) :
    M.dist z yp + 1 = D ∧ ∀ w, R w → w ≠ yp → M.dist z w = D := by
  have h1 := M.triangle z xp yp
  have h2 := M.triangle z yp y
  have he : M.dist z yp + 1 = D := by omega
  have hstep : M.dist z y = M.dist z yp + 1 := by omega
  have hp := profile_step hP hyp hy hstep
  subst p
  exact ⟨he, fun w hw hne => (hP.2 w hw hne).trans he⟩

-- Mixed plus/middle pairs cannot be at D on a decreasing line.
theorem no_mixed_witness {V : Type} {f : V → Nat} {R : V → Prop}
    {p y yp : V} (D : Nat) (h : Profile f R p)
    (hy : R y) (hyp : R yp) (hdy : f y = D + 1) (hdyp : f yp = D) :
    ∀ w, R w → w ≠ yp → f w = D+1 := by
  have hstep : f y = f yp + 1 := by omega
  have hp := profile_step h hyp hy hstep
  subst p
  intro w hw hne
  have hh := h.2 w hw hne
  omega

-- If no plus distance-D witness on an increasing right line, all others D+2.
theorem no_plus_witness_implies_far {V : Type} {f : V → Nat} {R : V → Prop}
    {p y : V} (D : Nat) (h : Profile f R p)
    (hy : R y) (hdy : f y = D+1)
    (hno : ∀ w, R w → w ≠ y → f w ≠ D) :
    ∀ w, R w → w ≠ y → f w = D+2 := by
  classical
  have hp : p = y := by
    by_cases hn : p = y
    · exact hn
    · have h1 := h.2 y hy (Ne.symm hn)
      have h2 := hno p h.1 hn
      omega
  subst p
  intro w hw hne
  have hh := h.2 w hw hne
  omega

-- All-distance numerator simplifies when both witness graphs are full.
theorem full_savings (v g m p : Int) (h : v = g+m+p) :
    2*(g-p)+m+2*p = v+g-p := by omega

theorem dual_polar_numerator (Q d : Int) :
    2*d+(Q-1)*d = (Q+1)*d := by
  have h1 : (Q-1)*d = Q*d-d := by simp [Int.sub_mul]
  have h2 : (Q+1)*d = Q*d+d := by simp [Int.add_mul]
  omega

#print axioms profile_from_unique
#print axioms profile_step
#print axioms profile_equal
#print axioms geo_line_options
#print axioms good_middle_witness
#print axioms bad_middle_no_witness
#print axioms no_mixed_witness
#print axioms no_plus_witness_implies_far
#print axioms full_savings
#print axioms dual_polar_numerator
end NearPolygon9
