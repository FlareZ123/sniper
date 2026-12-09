import Std
open Lean.Grind Std
namespace TwoOutputObstruction71
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
set_option maxHeartbeats 2000000
set_option linter.unusedSectionVars false

abbrev V (R : Type) := R × R
def dot (x y : V R) : R := x.1*y.1+x.2*y.2
def norm (x : V R) : R := dot x x
def mix (s t : R) (x y : V R) : V R := (s*x.1+t*y.1,s*x.2+t*y.2)
def det (x y : V R) : R := x.1*y.2-x.2*y.1
def sumNorm (cs : List (V R × V R)) (s t : R) : R :=
  match cs with
  | [] => 0
  | c::rest => norm (mix s t c.1 c.2) + sumNorm rest s t

theorem sq_nonneg (x : R) : 0 ≤ x*x := by
  rcases Std.le_total (a := (0:R)) (b := x) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem norm_nonneg (x : V R) : 0 ≤ norm x := by
  unfold norm dot
  have := sq_nonneg x.1
  have := sq_nonneg x.2
  grind

theorem norm_positive (x : V R) (hx : x ≠ (0,0)) : 0 < norm x := by
  rcases x with ⟨a,b⟩
  have na := sq_nonneg a
  have nb := sq_nonneg b
  simp [norm,dot]
  by_cases hp : 0 < a*a+b*b
  · exact hp
  · have aa : a*a=0 := by grind
    have bb : b*b=0 := by grind
    have za : a=0 := by grind
    have zb : b=0 := by grind
    exact False.elim (hx (by simp [za,zb]))

theorem sum_nonneg (cs : List (V R × V R)) (s t : R) : 0 ≤ sumNorm cs s t := by
  induction cs with
  | nil => simp [sumNorm] <;> grind
  | cons c cs ih =>
    have h := norm_nonneg (mix s t c.1 c.2)
    simp [sumNorm]
    grind

theorem mix10 (x y : V R) : mix 1 0 x y=x := by
  apply Prod.ext <;> simp [mix] <;> grind

theorem mix01 (x y : V R) : mix 0 1 x y=y := by
  apply Prod.ext <;> simp [mix] <;> grind

theorem perpendicular (x y : V R) (hx : x ≠ (0,0)) (h : dot x y=0) :
  ∃ k : R, y.1 = -k*x.2 ∧ y.2 = k*x.1 := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨p,q⟩
  simp [dot] at h
  by_cases ha : a=0
  · have hb : b≠0 := by intro hb; exact hx (by simp [ha,hb])
    have hbi : b*b⁻¹=1 := by grind
    refine ⟨-p*b⁻¹,?_,?_⟩ <;> simp [ha] <;> grind
  · have hai : a*a⁻¹=1 := by grind
    refine ⟨q*a⁻¹,?_,?_⟩ <;> simp <;> grind

theorem proportional (x y : V R) (hy : y ≠ (0,0)) (h : det x y=0) :
  ∃ k : R, x.1=k*y.1 ∧ x.2=k*y.2 := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  simp [det] at h
  by_cases hc : c=0
  · have hd : d≠0 := by intro hd; exact hy (by simp [hc,hd])
    have hdi : d*d⁻¹=1 := by grind
    refine ⟨b*d⁻¹,?_,?_⟩ <;> simp [hc] <;> grind
  · have hci : c*c⁻¹=1 := by grind
    refine ⟨a*c⁻¹,?_,?_⟩ <;> simp <;> grind

theorem orth_scaled (w0 w1 c0 c1 : V R)
    (hd : det w0 w1 ≠ 0)
    (h : ∀ s t : R, dot (mix s t w0 w1) (mix s t c0 c1)=0) :
    norm c0 * norm w1 = norm c1 * norm w0 := by
  have hw0 : w0 ≠ (0,0) := by
    intro h0; apply hd; simp [h0,det]; grind
  have hw1 : w1 ≠ (0,0) := by
    intro h1; apply hd; simp [h1,det]; grind
  have h0 := h 1 0
  rw [mix10,mix10] at h0
  have h1 := h 0 1
  rw [mix01,mix01] at h1
  obtain ⟨k,hka,hkb⟩ := perpendicular w0 c0 hw0 h0
  obtain ⟨l,hla,hlb⟩ := perpendicular w1 c1 hw1 h1
  have h11 := h 1 1
  simp [dot,mix] at h11
  have eq : (k-l)*det w0 w1=0 := by
    unfold det
    grind
  have hkl : k=l := by grind
  subst l
  unfold norm dot
  grind

theorem scaled_sum (w0 w1 : V R) (cs : List (V R × V R))
    (hd : det w0 w1 ≠ 0)
    (ho : ∀ c ∈ cs, ∀ s t : R, dot (mix s t w0 w1) (mix s t c.1 c.2)=0) :
    sumNorm cs 1 0 * norm w1 = sumNorm cs 0 1 * norm w0 := by
  induction cs with
  | nil => simp [sumNorm] <;> grind
  | cons c cs ih =>
    have hc := orth_scaled w0 w1 c.1 c.2 hd (ho c (by simp))
    have hh := ih (by intro a ha; exact ho a (by simp [ha]))
    simp only [sumNorm,mix10,mix01]
    grind

-- All column count, all scalar coefficients: no rank-one family
-- classification is assumed. The proof uses just the two-parameter plane
-- spanned by one weighted direction and a nonzero unweighted direction.
theorem weighted_no_two_output (delta : R) (w0 w1 : V R)
    (cs : List (V R × V R)) (hd : 0 < delta) (hw1 : w1 ≠ (0,0))
    (hn : ∀ s t : R, norm (mix s t w0 w1)=delta*s*s+sumNorm cs s t)
    (ho : ∀ c ∈ cs, ∀ s t : R, dot (mix s t w0 w1) (mix s t c.1 c.2)=0) : False := by
  have hpos := norm_positive w1 hw1
  by_cases hz : det w0 w1=0
  · obtain ⟨k,hka,hkb⟩ := proportional w0 w1 hw1 hz
    have he := hn 1 (-k)
    have hm : mix 1 (-k) w0 w1=(0,0) := by
      apply Prod.ext <;> simp [mix,hka,hkb] <;> grind
    rw [hm] at he
    simp [norm,dot] at he
    have hsum := sum_nonneg cs 1 (-k)
    grind
  · have hsum := scaled_sum w0 w1 cs hz ho
    have h0 := hn 1 0
    rw [mix10] at h0
    have h1 := hn 0 1
    rw [mix01] at h1
    have hd0 : delta*norm w1=0 := by grind
    have hp := OrderedRing.mul_pos hd hpos
    grind

#print axioms weighted_no_two_output
#print axioms orth_scaled
#print axioms scaled_sum
end TwoOutputObstruction71
