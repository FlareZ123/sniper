import Lean

/- The universal surgery's underpaid edges form a matching and have an
   endpoint of port-augmented tree degree 3. Exact rational arithmetic. -/
namespace NBUniversalMatching82

private theorem frac_le (a b c d : Rat) (hb : 0 < b) (hd : 0 < d)
    (h : a*d <= c*b) : a/b <= c/d := by
  have h1 := Rat.div_mul_cancel (a:=a) (show b ≠ 0 by grind)
  have h2 := Rat.div_mul_cancel (a:=c) (show d ≠ 0 by grind)
  apply Rat.le_of_mul_le_mul_right (c:=b*d) _ (Rat.mul_pos hb hd)
  grind

private theorem frac_lt (a b c d : Rat) (hb : 0 < b) (hd : 0 < d)
    (h : a*d < c*b) : a/b < c/d := by
  have h1 := Rat.div_mul_cancel (a:=a) (show b ≠ 0 by grind)
  have h2 := Rat.div_mul_cancel (a:=c) (show d ≠ 0 by grind)
  apply Rat.lt_of_mul_lt_mul_right (c:=b*d) _ (by grind [Rat.mul_nonneg])
  grind

-- All positive denominators, actual normalized incidence charges.
theorem charge_bound (a delta d k l : Rat) (ha : 0 <= a) (hk : 0 < k)
    (hl : 0 <= l) (hdelta : k <= delta) (hd : delta+l*a <= d) :
    a/(delta*d) <= a/(k*(k+l*a)) := by
  have hla := Rat.mul_nonneg hl ha
  have h0 := Rat.mul_nonneg (show 0<=delta-k by grind) (show 0<=d by grind)
  have h1 := Rat.mul_nonneg (show 0<=d-k-l*a by grind) (show 0<=k by grind)
  have hh : k*(k+l*a) <= delta*d := by grind
  apply frac_le _ _ _ _ (Rat.mul_pos (by grind) (by grind)) (Rat.mul_pos hk (by grind))
  exact Rat.mul_le_mul_of_nonneg_left hh ha

-- If one endpoint uses at most half its omitted incidences, its charge
-- cannot exhaust even the conservative harmonic half-reserve.
theorem half_budget_bound (a b : Rat) (ha : 0 <= a) (hb : 0 <= b) (hm : 0<a+b) :
    a/(3*(3+2*a))+b/(3*(3+b)) < (a+b)/(2*(a+b+4)) := by
  have hA := Rat.div_mul_cancel (a:=a) (show 3*(3+2*a) ≠ 0 by grind)
  have hB := Rat.div_mul_cancel (a:=b) (show 3*(3+b) ≠ 0 by grind)
  have hC := Rat.div_mul_cancel (a:=a+b) (show 2*(a+b+4) ≠ 0 by grind)
  have hp := Rat.mul_pos (Rat.mul_pos (show 0<3*(3+2*a) by grind) (show 0<3*(3+b) by grind)) (show 0<2*(a+b+4) by grind)
  have hs : 0 <= (2*b-3*a)*(2*b-3*a) := by
    by_cases h : 0<=2*b-3*a
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg (show 0<=3*a-2*b by grind) (show 0<=3*a-2*b by grind)
      grind
  have haa := Rat.mul_nonneg ha ha
  have hpol : 0 < 4*a*a-3*a*b+b*b+a+b := by grind
  have L : (a/(3*(3+2*a))+b/(3*(3+b)))*((3*(3+2*a))*(3*(3+b))) = a*(3*(3+b))+b*(3*(3+2*a)) := by grind
  have I : (a+b)*((3*(3+2*a))*(3*(3+b)))-(a*(3*(3+b))+b*(3*(3+2*a)))*(2*(a+b+4)) = 9*(4*a*a-3*a*b+b*b+a+b) := by grind
  apply Rat.lt_of_mul_lt_mul_right (c:=(3*(3+2*a))*(3*(3+b))*(2*(a+b+4))) _ (by grind)
  calc
    (a/(3*(3+2*a))+b/(3*(3+b)))*((3*(3+2*a))*(3*(3+b))*(2*(a+b+4))) = (a*(3*(3+b))+b*(3*(3+2*a)))*(2*(a+b+4)) := by grind
    _ < (a+b)*((3*(3+2*a))*(3*(3+b))) := by grind
    _ = ((a+b)/(2*(a+b+4)))*((3*(3+2*a))*(3*(3+b))*(2*(a+b+4))) := by grind

-- Both endpoints of tree degree >=4 cannot exhaust the half-reserve.
theorem both_four_bound (a b : Rat) (ha : 0 <= a) (hb : 0 <= b) (hm : 0<a+b) :
    a/(4*(4+a))+b/(4*(4+b)) < (a+b)/(2*(a+b+4)) := by
  have hA := Rat.div_mul_cancel (a:=a) (show 4*(4+a) ≠ 0 by grind)
  have hB := Rat.div_mul_cancel (a:=b) (show 4*(4+b) ≠ 0 by grind)
  have hC := Rat.div_mul_cancel (a:=a+b) (show 2*(a+b+4) ≠ 0 by grind)
  have hp := Rat.mul_pos (Rat.mul_pos (show 0<4*(4+a) by grind) (show 0<4*(4+b) by grind)) (show 0<2*(a+b+4) by grind)
  have hs : 0 <= (a-b)*(a-b) := by
    by_cases h : 0<=a-b
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg (show 0<=b-a by grind) (show 0<=b-a by grind)
      grind
  have hpol : 0 < a*a+b*b+4*a+4*b := by
    have ha2 := Rat.mul_nonneg ha ha
    have hb2 := Rat.mul_nonneg hb hb
    grind
  have L : (a/(4*(4+a))+b/(4*(4+b)))*((4*(4+a))*(4*(4+b))) = a*(4*(4+b))+b*(4*(4+a)) := by grind
  have I : (a+b)*((4*(4+a))*(4*(4+b)))-(a*(4*(4+b))+b*(4*(4+a)))*(2*(a+b+4)) = 32*(a*a+b*b+4*a+4*b) := by grind
  apply Rat.lt_of_mul_lt_mul_right (c:=(4*(4+a))*(4*(4+b))*(2*(a+b+4))) _ (by grind)
  calc
    (a/(4*(4+a))+b/(4*(4+b)))*((4*(4+a))*(4*(4+b))*(2*(a+b+4))) = (a*(4*(4+b))+b*(4*(4+a)))*(2*(a+b+4)) := by grind
    _ < (a+b)*((4*(4+a))*(4*(4+b))) := by grind
    _ = ((a+b)/(2*(a+b+4)))*((4*(4+a))*(4*(4+b))*(2*(a+b+4))) := by grind

-- The exact underpayment hypothesis, with delta,d as rational degrees.
theorem underpaid_majority (a b delta eps d dp c z : Rat)
    (ha : 0<=a) (hb : 0<=b) (hm : 0<a+b) (hdelta : 3<=delta) (heps : 3<=eps)
    (hd : delta+a<=d) (hdp : eps+b<=dp)
    (hc : (a+b)/(a+b+4)<c) (hc0 : 0<c) (hz : 0<=z)
    (hD : c*(1/2+z)<=a/(delta*d)+b/(eps*dp)) :
    d-delta<2*a /\ dp-eps<2*b := by
  have h0 := Rat.mul_nonneg (show 0<=c by grind) hz
  have h1 := Rat.div_mul_cancel (a:=a+b) (show a+b+4≠0 by grind)
  have h2 := Rat.div_mul_cancel (a:=a+b) (show 2*(a+b+4)≠0 by grind)
  have h3 : (a+b)/(a+b+4)=2*((a+b)/(2*(a+b+4))) := by grind
  constructor
  · by_cases hn : d-delta<2*a
    · exact hn
    · exfalso
      have h4 := charge_bound a delta d 3 2 ha (by grind) (by grind) hdelta (by grind)
      have h5 := charge_bound b eps dp 3 1 hb (by grind) (by grind) heps (by grind)
      have h6 := half_budget_bound a b ha hb hm
      grind
  · by_cases hn : dp-eps<2*b
    · exact hn
    · exfalso
      have h4 := charge_bound b eps dp 3 2 hb (by grind) (by grind) heps (by grind)
      have h5 := charge_bound a delta d 3 1 ha (by grind) (by grind) hdelta (by grind)
      have h6 := half_budget_bound b a hb ha (by grind)
      have h7 : (b+a)/(2*(b+a+4))=(a+b)/(2*(a+b+4)) := by grind
      grind

-- At least one endpoint has degree <4 (hence =3 for integer degrees).
theorem underpaid_one_three (a b delta eps d dp c z : Rat)
    (ha : 0<=a) (hb : 0<=b) (hm : 0<a+b)
    (hd : delta+a<=d) (hdp : eps+b<=dp)
    (hc : (a+b)/(a+b+4)<c) (hc0 : 0<c) (hz : 0<=z)
    (hD : c*(1/2+z)<=a/(delta*d)+b/(eps*dp)) :
    delta<4 \/ eps<4 := by
  have h0 := Rat.mul_nonneg (show 0<=c by grind) hz
  have h1 := Rat.div_mul_cancel (a:=a+b) (show a+b+4≠0 by grind)
  have h2 := Rat.div_mul_cancel (a:=a+b) (show 2*(a+b+4)≠0 by grind)
  have h3 : (a+b)/(a+b+4)=2*((a+b)/(2*(a+b+4))) := by grind
  by_cases hn : delta<4
  · exact Or.inl hn
  · by_cases hn2 : eps<4
    · exact Or.inr hn2
    · exfalso
      have h4 := charge_bound a delta d 4 1 ha (by grind) (by grind) (by grind) (by grind)
      have h5 := charge_bound b eps dp 4 1 hb (by grind) (by grind) (by grind) (by grind)
      have h6 := both_four_bound a b ha hb hm
      grind

-- Two distinct contracted edges would exceed the available omission budget.
theorem matching_budget (a b O : Nat) (h : a+b<=O) (ha : O<2*a) (hb : O<2*b) : False := by omega

-- Contraction of an edge with a cubic endpoint and at least one omitted
-- incidence at the other endpoint does not exceed that endpoint's original degree.
theorem merged_degree (delta d a : Nat) (ha : 1<=a) (hd : delta+a<=d) :
    3+delta-2<=d := by omega

#print axioms charge_bound
#print axioms half_budget_bound
#print axioms both_four_bound
#print axioms underpaid_majority
#print axioms underpaid_one_three
#print axioms matching_budget
#print axioms merged_degree
end NBUniversalMatching82
