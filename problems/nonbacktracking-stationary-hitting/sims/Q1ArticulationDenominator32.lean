import Std

namespace ArticulationDenominator32

-- The exact reduced spoke/interior conductance ratio in a regular branch.
theorem fraction_bounds (b d p q : Int) (hb : 3 <= b) (hd : b < d)
    (hp : 0 < p) (hq : 0 < q)
    (he : p*((b-1)*d-b) = q*d*(b-2)) :
    p < q /\ b <= q /\ d < b*q := by
  have hdb : 0 < d := by omega
  have hb2 : 0 < b-2 := by omega
  have hden : 0 < (b-1)*d-b := by
    have h := Int.mul_pos (show 0 < b-2 by omega) hdb
    grind
  have hlt : d*(b-2) < (b-1)*d-b := by grind
  have hpq : p < q := by
    apply Int.lt_of_not_ge
    intro hn
    have hge : q <= p := by omega
    have h1 := Int.mul_le_mul_of_nonneg_right hge (show 0 <= d*(b-2) by exact Int.le_of_lt (Int.mul_pos hdb hb2))
    have h2 := Int.mul_lt_mul_of_pos_left hlt hp
    grind
  have hrel : d*(q-(b-1)*(q-p)) = p*b := by grind
  have hprod : 0 < p*b := Int.mul_pos hp (by omega)
  have hpos : 0 < q-(b-1)*(q-p) := by
    apply Int.lt_of_not_ge
    intro hn
    have hz : q-(b-1)*(q-p) <= 0 := by omega
    have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 <= d by omega) hz
    omega
  have hgap := Int.mul_le_mul_of_nonneg_left (show 1 <= q-p by omega) (show 0 <= b-1 by omega)
  have hbq : b <= q := by grind
  have hdmul := Int.mul_le_mul_of_nonneg_left (show 1 <= q-(b-1)*(q-p) by omega) (show 0 <= d by omega)
  have hpb : p*b < q*b := Int.mul_lt_mul_of_pos_right hpq (by omega)
  grind

theorem extremal_denominator (b d p q : Int) (hb : 3 <= b) (hd : b < d)
    (hp : 0 < p) (hq : 0 < q)
    (he : p*((b-1)*d-b) = q*d*(b-2)) (hqb : q <= b) :
    q=b /\ p=b-1 /\ d=b*(b-1) := by
  obtain ⟨hpq,hbq,hdb⟩ := fraction_bounds b d p q hb hd hp hq he
  have hqeq : q=b := by omega
  have hrel : d*(q-(b-1)*(q-p)) = p*b := by grind
  have hpos : 0 < q-(b-1)*(q-p) := by
    apply Int.lt_of_not_ge
    intro hn
    have hz : q-(b-1)*(q-p) <= 0 := by omega
    have hh := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 <= d by omega) hz
    have hpp := Int.mul_pos hp (show 0 < b by omega)
    omega
  have hgap : q-p = 1 := by
    by_cases hn : q-p = 1
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (show 2 <= q-p by omega) (show 0 <= b-1 by omega)
      grind
  grind

-- Internal degree sum b(t+1)-t is even when there is exactly one nonspoke.
theorem one_unexposed_even (b t E : Int)
    (he : b*(t+1)-t = 2*E) : b % 2 = 0 := by
  -- Odd b would force the entire internal degree sum odd.
  have h : b*(t+1)-t = (b-1)*t+b := by grind
  by_cases hn : b%2=0
  · exact hn
  · have hb : b%2=1 := by omega
    have hm : (b-1)%2=0 := by omega
    have h2 : (b-1)*t=2*(((b-1)/2)*t) := by
      have hh : b-1=2*((b-1)/2) := by omega
      calc
        (b-1)*t = (2*((b-1)/2))*t := by rw [← hh]
        _ = 2*(((b-1)/2)*t) := by grind
    omega

theorem enough_spokes (b t : Int) (hb : 4 <= b)
    (ht : (b-1)*(b-2)+4 <= 2*t) : b < t := by
  have h := Int.mul_nonneg (show 0 <= b-4 by omega) (show 0 <= b-1 by omega)
  grind

-- After a spoke modular congruence, the inner edge target has negative valuation.
-- The graph and valuation laws themselves are not formalized here.
theorem valuation_clash (h v e c ell : Int)
    (he : 0 < e) (hv : c <= v) (hc : 0 <= c) (hl : 0 <= ell)
    (hm : v+e <= h) : c-h < 0 /\ c-h < ell+v+e-h := by omega

-- The parity of the exact 1/(b-1)-1/m target forbids a 2-adic unit congruence.
theorem parity_spoke_impossible (b m N D : Int) (hb : b%2=0)
    (hN : N%2=1) (hD : D%2=1)
    (he : N*(b-1)*m=D*m-D*(b-1)) : False := by
  have hN' : N=2*(N/2)+1 := by omega
  have hD' : D=2*(D/2)+1 := by omega
  have hb' : b-1=2*((b-1)/2)+1 := by omega
  have hzero : (D-N*(b-1))%2=0 := by
    rw [Int.sub_emod,Int.mul_emod]
    have hbo : (b-1)%2=1 := by omega
    rw [hN,hD,hbo]
    decide
  have hone : (D*(b-1))%2=1 := by
    rw [Int.mul_emod,hD]
    have hbo : (b-1)%2=1 := by omega
    rw [hbo]
    decide
  have hEq : (D-N*(b-1))*m=D*(b-1) := by grind
  have hmod := congrArg (fun z : Int => z%2) hEq
  rw [Int.mul_emod,hzero] at hmod
  simp at hmod
  omega

end ArticulationDenominator32
#print axioms ArticulationDenominator32.fraction_bounds
#print axioms ArticulationDenominator32.extremal_denominator
#print axioms ArticulationDenominator32.one_unexposed_even
#print axioms ArticulationDenominator32.enough_spokes
#print axioms ArticulationDenominator32.valuation_clash
#print axioms ArticulationDenominator32.parity_spoke_impossible
