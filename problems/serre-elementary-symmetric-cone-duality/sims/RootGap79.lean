import Std

namespace RootGap79

def V (l : List (Rat × Rat)) : Rat := (l.map Prod.fst).sum
def W (l : List (Rat × Rat)) : Rat := (l.map Prod.snd).sum

theorem reciprocalSum (l : List (Rat × Rat))
    (h : ∀ p ∈ l, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.2 * (1 - p.1) = p.1) :
    0 ≤ V l ∧ 0 ≤ W l ∧ W l * (1 - V l) ≤ V l := by
  induction l with
  | nil => simp [V, W]
  | cons p l ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [V, W, List.map_cons, List.sum_cons] at *
    rcases hp with ⟨hv, hw, he⟩
    rcases ht with ⟨hV, hW, hWV⟩
    have h1 := Rat.mul_nonneg hw hV
    have h2 := Rat.mul_nonneg hW hv
    grind

-- Exact denominator-cleared form of the two logarithmic-derivative
-- identities at the two rightmost critical points, normalized to 0,-1.
theorem weightedRootGap (r a b : Rat) (l : List (Rat × Rat))
    (hr : 0 < r) (ha : 0 < a) (hb : 0 < b) (hb1 : b < 1)
    (h : ∀ p ∈ l, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.2 * (1-p.1) = p.1)
    (eq0 : r*b = a*(1+b*V l))
    (eq1 : W l*(a+1)*(1-b) = r*(1-b)+(a+1)) : 2*a < r := by
  obtain ⟨hV,hW,hWV⟩ := reciprocalSum l h
  by_cases hn : 2*a < r
  · exact hn
  · exfalso
    have hnr : r ≤ 2*a := by grind
    have hnb := Rat.mul_le_mul_of_nonneg_right hnr (show 0 ≤ b by grind)
    have hBV : b*V l ≤ 2*b-1 := by
      by_cases hgood : b*V l ≤ 2*b-1
      · exact hgood
      · have hlt : 2*b < 1+b*V l := by grind
        have hm := Rat.mul_lt_mul_of_pos_left hlt ha
        grind
    have hstep : 1-b ≤ b*(1-V l) := by grind
    have hWstep := Rat.mul_le_mul_of_nonneg_left hstep hW
    have hBstep := Rat.mul_le_mul_of_nonneg_left hWV (show 0 ≤ b by grind)
    have hWb : W l*(1-b) ≤ 2*b-1 := by grind
    have hWb' : W l*(1-b) < 1 := by grind
    have hpos : 0 < a+1 := by grind
    have hmul := Rat.mul_lt_mul_of_pos_right hWb' hpos
    have hright := Rat.mul_pos hr (show 0 < 1-b by grind)
    grind
  
-- Quantile version: the intervening critical intervals contribute
-- 1+d_j each to the logarithmic derivative at the first critical point.
theorem sumSndNonneg (l : List (Rat × Rat))
    (h : ∀ p ∈ l, 0 ≤ p.2) : 0 ≤ W l := by
  induction l with
  | nil => simp [W]
  | cons p l ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [W, List.map_cons, List.sum_cons] at *
    grind

theorem weightedQuantileGap (r a : Rat) (bs l : List (Rat × Rat))
    (ha : 0 < a) (hne : bs ≠ [])
    (hbs : ∀ p ∈ bs, 0 < p.1 ∧ p.1 < 1 ∧ 0 ≤ p.2 ∧
      p.2*p.1 = 1-p.1)
    (h : ∀ p ∈ l, 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.2*(1-p.1) = p.1)
    (eq0 : r = a*((bs.length : Rat)+W bs+V l))
    (eq1 : ∀ p ∈ bs, 1 ≤ W l*(1-p.1)) :
    a*((bs.length : Rat)+1) < r := by
  obtain ⟨hV,hW,hWV⟩ := reciprocalSum l h
  cases bs with
  | nil => exact False.elim (hne rfl)
  | cons p bs =>
    obtain ⟨hb,hb1,hd,hdb⟩ := hbs p (by simp)
    have hD := sumSndNonneg bs (fun q hq => (hbs q (by simp [hq])).2.2.1)
    have hpD : p.2 ≤ W (p::bs) := by
      simp only [W, List.map_cons, List.sum_cons] at *
      grind
    have hprod := Rat.mul_nonneg hd (show 0 ≤ 1-p.1 by grind)
    have hposD : 0 < p.2 := by grind
    have hdBound : 1-p.1 ≤ p.2 := by grind
    have he := eq1 p (by simp)
    by_cases hn : a*(((p::bs).length : Rat)+1) < r
    · exact hn
    · exfalso
      have htotal : W (p::bs)+V l ≤ 1 := by
        by_cases hgood : W (p::bs)+V l ≤ 1
        · exact hgood
        · have hlt : ((p::bs).length : Rat)+1 <
            ((p::bs).length : Rat)+W (p::bs)+V l := by grind
          have hm := Rat.mul_lt_mul_of_pos_left hlt ha
          grind
      have hcomp : 1-p.1 ≤ 1-V l := by grind
      have hstep := Rat.mul_le_mul_of_nonneg_left hcomp hW
      have hv1 : V l < 1 := by grind
      grind


-- Cauchy's arithmetic--harmonic inequality for an arbitrary finite
-- list of positive reciprocal pairs, in a denominator-free form.
theorem pairCross (p q : Rat × Rat)
    (hp : 0 < p.1 ∧ 0 < p.2 ∧ p.1*p.2 = 1)
    (hq : 0 < q.1 ∧ 0 < q.2 ∧ q.1*q.2 = 1) :
    2 ≤ p.1*q.2 + p.2*q.1 := by
  obtain ⟨hp1,hp2,hp3⟩ := hp
  obtain ⟨hq1,hq2,hq3⟩ := hq
  have hsq : 0 ≤ (p.1-q.1)*(p.1-q.1) := by
    by_cases h : 0 ≤ p.1-q.1
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ q.1-p.1 := by grind
      have hm := Rat.mul_nonneg h' h'
      grind
  have hprod := Rat.mul_nonneg (show 0 ≤ p.2*q.2 by
    exact Rat.mul_nonneg (by grind) (by grind)) hsq
  have hid : p.2*q.2*((p.1-q.1)*(p.1-q.1)) =
      p.1*q.2+p.2*q.1-2 := by grind
  rw [hid] at hprod
  grind

theorem listCross (p : Rat × Rat) (l : List (Rat × Rat))
    (hp : 0 < p.1 ∧ 0 < p.2 ∧ p.1*p.2 = 1)
    (h : ∀ q ∈ l, 0 < q.1 ∧ 0 < q.2 ∧ q.1*q.2 = 1) :
    2*(l.length : Rat) ≤ p.1*W l+p.2*V l := by
  induction l with
  | nil => simp [V,W]; decide +kernel
  | cons q l ih =>
    have hq := h q (by simp)
    have hc := pairCross p q hp hq
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [V,W,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add,Rat.natCast_ofNat] at *
    grind

theorem arithmeticHarmonic (l : List (Rat × Rat))
    (h : ∀ q ∈ l, 0 < q.1 ∧ 0 < q.2 ∧ q.1*q.2 = 1) :
    (l.length : Rat)^2 ≤ V l*W l := by
  induction l with
  | nil => simp [V,W]; decide +kernel
  | cons p l ih =>
    have hp := h p (by simp)
    have htail : ∀ q ∈ l, 0 < q.1 ∧ 0 < q.2 ∧ q.1*q.2 = 1 :=
      fun q hq => h q (by simp [hq])
    have hc := listCross p l hp htail
    have ht := ih htail
    obtain ⟨_,_,he⟩ := hp
    simp only [V,W,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add,Rat.natCast_ofNat] at *
    grind

-- If the sum of reciprocal distances to the roots is r/a, the
-- root list yields the exact largest-root--mean inequality.
theorem meanRootGap (r a : Rat) (l : List (Rat × Rat))
    (ha : 0 < a) (h : ∀ q ∈ l, 0 < q.1 ∧ 0 < q.2 ∧ q.1*q.2 = 1)
    (he : a*W l = r) :
    a*(l.length : Rat)^2 ≤ r*V l := by
  have hh := arithmeticHarmonic l h
  have hm := Rat.mul_le_mul_of_nonneg_left hh (show 0 ≤ a by grind)
  grind

#print axioms reciprocalSum
#print axioms weightedRootGap
#print axioms sumSndNonneg
#print axioms weightedQuantileGap
#print axioms pairCross
#print axioms listCross
#print axioms arithmeticHarmonic
#print axioms meanRootGap
end RootGap79
