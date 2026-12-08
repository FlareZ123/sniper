import Std
import Init.Grind.Ring.Field
open Lean.Grind

/-! Core of the joint-nullity total-variation theorem. The Gaussian
flag counts, finite-field compression, and probability interpretation
are analytic. The unshifted telescoping identity is credited to A53. -/
namespace SplittingTV25

def elem : List Nat → Nat → Nat
  | _, 0 => 1
  | [], _+1 => 0
  | a::w, t+1 => elem w (t+1) + a * elem w t

def sign : Nat → Int
  | 0 => 1
  | t+1 => -sign t

def alt : List Nat → Nat → Int
  | _, 0 => 1
  | w, t+1 => alt w t + sign (t+1) * (elem w (t+1) : Int)

theorem alt_one (w : List Nat) (t : Nat) :
    alt (1::w) t = sign t * (elem w t : Int) := by
  induction t with
  | zero => simp [alt, sign, elem]
  | succ t ih =>
    simp only [alt, ih, sign, elem, Nat.one_mul, Int.natCast_add, Int.mul_add,
      Int.neg_mul]
    omega

theorem sign_parity (t : Nat) : sign t = if t % 2 = 0 then 1 else -1 := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [sign, ih]
    split <;> split <;> omega

theorem alt_empty (t : Nat) : alt [] t = 1 := by
  induction t with
  | zero => rfl
  | succ t ih => simp [alt, ih, elem]

-- The residual list is empty exactly at the desired dimension vector;
-- its flag multiplicity is then one. Otherwise it starts with weight 1
-- after reordering. Multiplying by the flag count preserves the signs.
theorem shifted_lower (B : Nat) (w : List Nat) (t : Nat)
    (h : (w=[] ∧ B=1) ∨ ∃ v, w=1::v) (ht : t%2=1) :
    (B : Int)*alt w t ≤ (if w=[] then 1 else 0) := by
  rcases h with ⟨hw,hB⟩ | ⟨v,hw⟩
  · subst w; subst B; simp [alt_empty]
  · subst w
    rw [alt_one, sign_parity]
    simp [ht]
    have hb : (0 : Int)≤B := by omega
    have he : (0 : Int)≤(elem v t : Int) := by omega
    have hm := Int.mul_nonneg hb he
    grind

theorem shifted_upper (B : Nat) (w : List Nat) (t : Nat)
    (h : (w=[] ∧ B=1) ∨ ∃ v, w=1::v) (ht : t%2=0) :
    (if w=[] then 1 else 0) ≤ (B : Int)*alt w t := by
  rcases h with ⟨hw,hB⟩ | ⟨v,hw⟩
  · subst w; subst B; simp [alt_empty]
  · subst w
    rw [alt_one, sign_parity]
    simp [ht]
    exact Int.mul_nonneg (by omega) (by omega)

-- This exact exponent cancellation makes the sum over all targets
-- uniformly bounded instead of growing with the truncation level.
theorem shifted_weight_exponent (v r : Int) :
    r*(r-1)+2*v*r-(v+r)*(v+r-1)= -v*(v-1) := by grind

-- Keep the quadratic ordered-basis suppression rather than discarding it.
theorem normalization_identity (p l : Int) :
    2*p*l-(p+l)*(p+l+1)= -(p*p+l*l+p+l) := by grind

theorem retained_quadratic (p l : Int) :
    (p+l)*(p+l) ≤ 2*(p*p+l*l) := by
  have h : 0≤(p-l)*(p-l) := by
    rcases Int.le_total 0 (p-l) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have he : (p-l)*(p-l)=2*(p*p+l*l)-(p+l)*(p+l) := by grind
  omega

theorem tail_weight (v : Nat) (h : v≥2) : v*(v-1)/2 ≥ v-1 := by
  have h1 : 2*(v-1)≤v*(v-1) := Nat.mul_le_mul_right (v-1) h
  omega

theorem cutoff_division (b d : Nat) (hd : d>0) (hb : b≥3*d+1) :
    let U := (b-1)/d
    U≥3 ∧ d*U+1≤b ∧ b≤d*(U-1)+2*d := by
  dsimp
  have hr := Nat.mod_lt (b-1) hd
  have hdiv := Nat.div_add_mod (b-1) d
  have hU : 3≤(b-1)/d := by
    apply (Nat.le_div_iff_mul_le hd).2
    omega
  have hsucc : (b-1)/d = ((b-1)/d-1)+1 := by omega
  have he : d*((b-1)/d) = d*((b-1)/d-1)+d := by
    conv => lhs; rw [hsucc]
    grind
  omega

-- Two models bracketed by adjacent truncated sums. No assertion of
-- independence is assumed; the only premises are the moment errors.
theorem bracket_comparison (P Q Lp Up Lq Uq E G : Int)
    (hlp : Lp≤P) (hup : P≤Up) (hlq : Lq≤Q) (huq : Q≤Uq)
    (he1 : Lq≤Lp+E) (he2 : Up≤Uq+E) (hg : Uq≤Lq+G) :
    P≤Q+E+G ∧ Q≤P+E+G := by omega

def absInt (x : Int) : Int := if x≥0 then x else -x

theorem point_budget (P Q E : Int) (hp : P≤Q+E) (hq : Q≤P+E) :
    absInt (P-Q)≤E := by
  unfold absInt
  split <;> omega

theorem aggregate_budget {ι : Type} (L : List ι) (P Q E : ι → Int)
    (h : ∀ i ∈ L, P i≤Q i+E i ∧ Q i≤P i+E i) :
    (L.map fun i => absInt (P i-Q i)).sum ≤ (L.map E).sum := by
  induction L with
  | nil => simp
  | cons i L ih =>
    have hi := h i (by simp)
    have ht : ∀ j ∈ L, P j≤Q j+E j ∧ Q j≤P j+E j :=
      fun j hj => h j (by simp [hj])
    have hb := point_budget (P i) (Q i) (E i) hi.1 hi.2
    have htail := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

-- For tail outcomes, absolute differences are bounded by the sum of
-- their two probabilities. Integer weights suffice after common-denominator
-- scaling of the finite probability spaces.
theorem tail_budget (P Q : Int) (hp : 0≤P) (hq : 0≤Q) :
    absInt (P-Q)≤P+Q := by
  apply point_budget <;> omega

end SplittingTV25
#print axioms SplittingTV25.alt_one
#print axioms SplittingTV25.sign_parity
#print axioms SplittingTV25.alt_empty
#print axioms SplittingTV25.shifted_lower
#print axioms SplittingTV25.shifted_upper
#print axioms SplittingTV25.shifted_weight_exponent
#print axioms SplittingTV25.normalization_identity
#print axioms SplittingTV25.retained_quadratic
#print axioms SplittingTV25.tail_weight
#print axioms SplittingTV25.cutoff_division
#print axioms SplittingTV25.bracket_comparison
#print axioms SplittingTV25.point_budget
#print axioms SplittingTV25.aggregate_budget
#print axioms SplittingTV25.tail_budget
