import Std.Tactic

/-! Independent algebraic core of ERZ Conj. 4.6, Agent 109.
All coefficient and weight variables are integral. No division, floating point,
Mathlib, native_decide, or assumed sign-change conclusion. The binomial model,
Newton real-rootedness and external class bridges are established in prose. -/
namespace ERZ109

def num (a c t : Int) : Int :=
  (a-1+t)*(c-2+t)*(a+t)*(c+t) + (a-1-t)*(c-2-t)*(a-t)*(c-t)
def den (a c t : Int) : Int := (a^2-t^2)*(c^2-t^2)

def coeff2 (a c : Int) : Int :=
  (a-1)*(c-2)+(a-1)*a+(a-1)*c+(c-2)*a+(c-2)*c+a*c

theorem num_expansion (a c t : Int) :
    num a c t = 2*(a-1)*(c-2)*a*c + 2*coeff2 a c*t^2 + 2*t^4 := by
  unfold num coeff2
  grind

theorem square_mono (t u : Int) (ht : 0 ≤ t) (htu : t ≤ u) : t^2 ≤ u^2 := by
  have hu : 0 ≤ u := by omega
  have h := Int.mul_le_mul htu htu ht hu
  grind

theorem coeff2_nonneg (a c : Int) (ha : 1 ≤ a) (hc : 2 ≤ c) : 0 ≤ coeff2 a c := by
  have a0 : 0 ≤ a := by omega
  have c0 : 0 ≤ c := by omega
  have a1 : 0 ≤ a-1 := by omega
  have c2 : 0 ≤ c-2 := by omega
  have h1 := Int.mul_nonneg a1 c2
  have h2 := Int.mul_nonneg a1 a0
  have h3 := Int.mul_nonneg a1 c0
  have h4 := Int.mul_nonneg c2 a0
  have h5 := Int.mul_nonneg c2 c0
  have h6 := Int.mul_nonneg a0 c0
  unfold coeff2
  omega

theorem num_mono (a c t u : Int) (ha : 1 ≤ a) (hc : 2 ≤ c)
    (ht : 0 ≤ t) (htu : t ≤ u) : num a c t ≤ num a c u := by
  rw [num_expansion, num_expansion]
  have hs := square_mono t u ht htu
  have ht2 : 0 ≤ t^2 := Int.pow_nonneg ht
  have h4 := square_mono (t^2) (u^2) ht2 hs
  have hcoeff := coeff2_nonneg a c ha hc
  have hnon : 0 ≤ 2*coeff2 a c := by omega
  have hm := Int.mul_le_mul_of_nonneg_left hs hnon
  grind

theorem den_pos_mono (a c t u : Int) (ht : 0 ≤ t) (htu : t ≤ u)
    (hua : u < a) (huc : u < c) : 0 < den a c u ∧ den a c u ≤ den a c t := by
  have hs := square_mono t u ht htu
  have h0 : 0 ≤ u := by omega
  have ap : 0 < a-u := by omega
  have am : 0 < a+u := by omega
  have cp : 0 < c-u := by omega
  have cm : 0 < c+u := by omega
  have ha := Int.mul_pos ap am
  have hc := Int.mul_pos cp cm
  have ha' : 0 < a^2-u^2 := by grind
  have hc' : 0 < c^2-u^2 := by grind
  have hd := Int.mul_pos ha' hc'
  have h1 : a^2-u^2 ≤ a^2-t^2 := by omega
  have h2 : c^2-u^2 ≤ c^2-t^2 := by omega
  have h3 : 0 ≤ a^2-t^2 := by omega
  have h4 : 0 ≤ c^2-u^2 := by omega
  exact ⟨hd, Int.mul_le_mul h1 h2 h4 h3⟩

-- Given the two exact cleared binomial ratios, a negative centered coefficient
-- cannot return to positive further out while both products stay positive.
theorem sign_no_return (a c t u p q P Q : Int)
    (ha : 1 ≤ a) (hc : 2 ≤ c) (ht : 0 ≤ t) (htu : t ≤ u)
    (hua : u < a) (huc : u < c) (hp : 0 < p) (hP : 0 < P)
    (eqt : q*den a c t = p*num a c t)
    (equ : Q*den a c u = P*num a c u)
    (neg : 2*p < q) : 2*P < Q := by
  obtain ⟨hdu, hdt⟩ := den_pos_mono a c t u ht htu hua huc
  have hdtp : 0 < den a c t := by omega
  have hn := num_mono a c t u ha hc ht htu
  have hlt := Int.mul_lt_mul_of_pos_right neg hdtp
  have hleft : p*(2*den a c t) < p*num a c t := by grind
  have hright := Int.lt_of_mul_lt_mul_left hleft (Int.le_of_lt hp)
  have hfin : 2*den a c u < num a c u := by omega
  have hm := Int.mul_lt_mul_of_pos_left hfin hP
  have he : (2*P)*den a c u < Q*den a c u := by grind
  exact Int.lt_of_mul_lt_mul_right he (Int.le_of_lt hdu)

-- Common support cannot develop holes when the two indices move inward.
theorem centered_support (lo hi r s r' s' : Int)
    (hr : lo ≤ r) (hs : s ≤ hi) (h1 : r ≤ r') (h2 : r' ≤ s')
    (h3 : s' ≤ s) : lo ≤ r' ∧ r' ≤ hi ∧ lo ≤ s' ∧ s' ≤ hi := by omega

-- The exact cross-multiplied adjacent ratio identity used in the proof.
theorem ratio_clear (a c t ar as_ lr ls rr rs : Int)
    (hlt : 2*(a-t)*lr = (c-2+t)*ar)
    (hrt : (c+t)*rr = 2*(a-1-t)*ar)
    (hlu : 2*(a+t)*ls = (c-2-t)*as_)
    (hru : (c-t)*rs = 2*(a-1+t)*as_) :
    (lr*rs+rr*ls)*den a c t = ar*as_*num a c t := by
  unfold den num
  -- First cancel the 2s without dividing; then combine the two cleared terms.
  have h1 := congrArg (fun x : Int => x*((c-t)*rs)) hlt
  have h2 := congrArg (fun x : Int => ((c-2+t)*ar)*x) hru
  have h3 : 2*((a-t)*(c-t)*(lr*rs)) = 2*((c-2+t)*(a-1+t)*(ar*as_)) := by grind
  have h4 : (a-t)*(c-t)*(lr*rs) = (c-2+t)*(a-1+t)*(ar*as_) := by omega
  have h5 := congrArg (fun x : Int => x*((c+t)*rr)) hlu
  have h6 := congrArg (fun x : Int => ((c-2-t)*as_)*x) hrt
  have h7 : 2*((a+t)*(c+t)*(rr*ls)) = 2*((c-2-t)*(a-1-t)*(ar*as_)) := by grind
  have h8 : (a+t)*(c+t)*(rr*ls) = (c-2-t)*(a-1-t)*(ar*as_) := by omega
  have h9 := congrArg (fun x : Int => x*((a+t)*(c+t))) h4
  have h10 := congrArg (fun x : Int => x*((a-t)*(c-t))) h8
  grind

-- All weights are nonnegative.  Coefficient signs are separated by weight:
-- every strictly positive coefficient has at least as large a weight as every
-- strictly negative coefficient. This is precisely the fixed-sum Cassini setup.
def negMax : List (Int × Int) → Int
  | [] => 0
  | x :: xs => if x.1 < 0 then max x.2 (negMax xs) else negMax xs

theorem negMax_nonneg (l : List (Int × Int)) : 0 ≤ negMax l := by
  induction l with
  | nil => exact Int.le_refl 0
  | cons x xs ih =>
    unfold negMax
    split <;> omega

theorem neg_le_max (l : List (Int × Int)) (x : Int × Int)
    (hx : x ∈ l) (hn : x.1 < 0) : x.2 ≤ negMax l := by
  induction l with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    unfold negMax
    rcases hx with rfl | hx
    · simp [hn]; omega
    · have h := ih hx
      split <;> omega

theorem max_le_pos (l : List (Int × Int)) (w : Int) (hw : 0 ≤ w)
    (h : ∀ x ∈ l, x.1 < 0 → x.2 ≤ w) : negMax l ≤ w := by
  induction l with
  | nil => exact hw
  | cons y ys ih =>
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    unfold negMax
    split
    · rename_i hn
      have hy := h y (by simp) hn
      omega
    · exact ht

def mass (l : List (Int × Int)) : Int := (l.map Prod.fst).sum
def weighted (l : List (Int × Int)) : Int := (l.map fun x => x.1*x.2).sum

theorem shifted_mass_nonneg (l : List (Int × Int)) (w : Int)
    (h : ∀ x ∈ l, (x.2-w)*x.1 ≥ 0) : 0 ≤ weighted l-w*mass l := by
  induction l with
  | nil => simp [weighted, mass]
  | cons x xs ih =>
    have hh := h x (by simp)
    have ht := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [weighted, mass, List.map_cons, List.sum_cons] at *
    grind

theorem weighted_sign_cross (l : List (Int × Int))
    (hw : ∀ x ∈ l, 0 ≤ x.2)
    (hsep : ∀ x ∈ l, ∀ y ∈ l, 0 < x.1 → y.1 < 0 → y.2 ≤ x.2)
    (hm : 0 ≤ mass l) : 0 ≤ weighted l := by
  let w := negMax l
  have hn : 0 ≤ w := negMax_nonneg l
  have hshift : ∀ x ∈ l, (x.2-w)*x.1 ≥ 0 := by
    intro x hx
    by_cases hp : 0 < x.1
    · have hh : w ≤ x.2 := max_le_pos l x.2 (hw x hx) (fun y hy hyneg => hsep x hx y hy hp hyneg)
      exact Int.mul_nonneg (by omega) (by omega)
    · by_cases hneg : x.1 < 0
      · have hh : x.2 ≤ w := neg_le_max l x hx hneg
        exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
      · have hh : x.1 = 0 := by omega
        simp [hh]
  have h := shifted_mass_nonneg l w hshift
  have hh := Int.mul_nonneg hn hm
  omega

-- The neighboring-product inequality for the diagonal, with all fractions
-- cleared. This theorem abstracts exactly the two reverse TP2 minors, Newton,
-- and the compensated Cassini estimate. No diagonal inequality is assumed.
theorem diagonal_strict (L R z a b c e K M : Int)
    (_hL : 0 ≤ L) (hR : 0 ≤ R) (hz : 0 < z)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (_hc : 0 ≤ c) (he : 0 ≤ e)
    (hK : 0 < K) (hM : K < M)
    (tp1 : L*z ≤ a*b) (tp2 : z*R ≤ c*e)
    (newton : M*(b*c) ≤ K*z^2)
    (cassini : K*(a*e) < M*z^2) : L*R < z^2 := by
  have hp := Int.mul_le_mul tp1 tp2 (Int.mul_nonneg (Int.le_of_lt hz) hR) (Int.mul_nonneg ha hb)
  have h1 : (L*R)*z^2 ≤ (a*e)*(b*c) := by grind
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ M by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left newton (Int.mul_nonneg ha he)
  have h4 : M*((L*R)*z^2) ≤ (K*(a*e))*z^2 := by grind
  have hz2 : 0 < z^2 := by simpa [Int.pow_succ] using Int.mul_pos hz hz
  have h5 := Int.mul_lt_mul_of_pos_right cassini hz2
  have h6 : (M*(L*R))*z^2 < (M*z^2)*z^2 := by grind
  have h7 := Int.lt_of_mul_lt_mul_right h6 (Int.le_of_lt hz2)
  exact Int.lt_of_mul_lt_mul_left h7 (by omega)

#print axioms num_expansion
#print axioms num_mono
#print axioms den_pos_mono
#print axioms sign_no_return
#print axioms centered_support
#print axioms ratio_clear
#print axioms weighted_sign_cross
#print axioms diagonal_strict
end ERZ109
