import Std
namespace Agent97SharpAdditive

-- A shared integer inequality used in both one-sided cases.
theorem product_difference (m t d h : Int) :
  (t+d+1)*(m+t+h)-t*(2*m+2+d) =
  (d+1-t)*m+t*(t-1)+(t+d+1)*h := by grind

-- Large corner: all summands have the same sign, so equality is rigid.
theorem one_side_rigidity (m t d h l : Int)
    (hm : 1 <= m) (ht : 1 <= t) (hd : 0 <= d)
    (hh : 0 <= h) (hl : 0 <= l)
    (hdgap : t+h+l-1 <= d)
    (hprod : (t+d+1)*(m+t+h) <= t*(2*m+2+d)) :
    t=1 ∧ d=0 ∧ h=0 ∧ l=0 := by
  have h1 := Int.mul_nonneg (show 0 <= d+1-t by omega) (show 0 <= m by omega)
  have h2 := Int.mul_nonneg (show 0 <= t by omega) (show 0 <= t-1 by omega)
  have h3 := Int.mul_nonneg (show 0 <= t+d+1 by omega) hh
  have he := product_difference m t d h
  have hsum : (d+1-t)*m=0 ∧ t*(t-1)=0 ∧ (t+d+1)*h=0 := by omega
  have ht1 : t=1 := by
    by_cases h : t=1
    · exact h
    · have hpos := Int.mul_pos (show 0 < t by omega) (show 0 < t-1 by omega)
      omega
  have hd1 : d+1-t=0 := by
    by_cases h' : d+1-t=0
    · exact h'
    · have hpos := Int.mul_pos (show 0 < d+1-t by omega) (show 0 < m by omega)
      omega
  omega

-- If the left extension rule fails then the first corner side is smaller.
theorem failed_rule_order (m t I J H f : Int)
    (ht : 1 <= t) (_hj : 0 < J) (hjm : J <= m)
    (hf : 0 <= f) (hrem : m+t+H < J*(f+1))
    (hfail : I*f <= H) : I < J := by
  by_cases he : I < J
  · exact he
  · have hmul := Int.mul_le_mul_of_nonneg_right (show J <= I by omega) hf
    have hjf : J*f <= H := by omega
    have h1 : J*(f+1)=J*f+J := by grind
    omega

-- A failed extension rule supplies strict one-sided slack.
theorem failed_rule_exclusion (m t d h : Int)
    (hm : 1 <= m) (ht : 1 <= t) (hd : 0 <= d)
    (hh : 1 <= h) (hdgap : t <= d+1) :
    t*(2*m+2+d) < (t+d+1)*(m+t+h) := by
  have h1 := Int.mul_nonneg (show 0 <= d+1-t by omega) (show 0 <= m by omega)
  have h2 := Int.mul_nonneg (show 0 <= t by omega) (show 0 <= t-1 by omega)
  have h3 := Int.mul_pos (show 0 < t+d+1 by omega) (show 0 < h by omega)
  have he := product_difference m t d h
  omega

-- In the boundary with I=m,J=m-b, even one unused unit forces the
-- opposite exceptional slack contradiction.
theorem boundary_unused (m b t h l : Int)
    (hm : 1 <= m) (hb : 0 <= b) (ht : 1 <= t)
    (hh : 0 <= h) (hl : 0 <= l) (hu : 1 <= h+l)
    (htdef : t=2+b-h-l)
    (hprod : (t+b+1)*(m+t+l) <= t*(2*m+2+b)) :
    b=0 ∧ t=1 ∧ h=1 ∧ l=0 := by
  have h1 := Int.mul_nonneg (show 0 <= b+1-t by omega) (show 0 <= m by omega)
  have h2 := Int.mul_nonneg (show 0 <= t by omega) (show 0 <= t-1 by omega)
  have h3 := Int.mul_nonneg (show 0 <= t+b+1 by omega) hl
  have he := product_difference m t b l
  have hsum : (b+1-t)*m=0 ∧ t*(t-1)=0 ∧ (t+b+1)*l=0 := by omega
  have ht1 : t=1 := by
    by_cases h : t=1
    · exact h
    · have hpos := Int.mul_pos (show 0 < t by omega) (show 0 < t-1 by omega)
      omega
  have hb1 : b+1-t=0 := by
    by_cases h' : b+1-t=0
    · exact h'
    · have hpos := Int.mul_pos (show 0 < b+1-t by omega) (show 0 < m by omega)
      omega
  have hl0 : l=0 := by
    by_cases h' : l=0
    · exact h'
    · have hpos := Int.mul_pos (show 0 < t+b+1 by omega) (show 0 < l by omega)
      omega
  omega

-- Both simultaneous weights are forced positive. The exact product
-- margin rules out every asymmetric, zero-unused-unit boundary.
theorem asymmetric_margin (m b : Int)
    (hb : 1 <= b) (hm : b+1 <= m) :
    let p := 2*b+3
    let q := b+3
    let A := 2*m+b+2
    let B := 2*m+2
    let x := m+b+2
    (b+3)*(A*B-p*q) < x*(p*B+q*A-2*p*q) := by
  dsimp
  have h1 := Int.mul_le_mul_of_nonneg_left hm (show 0 <= b by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hb (show 0 <= b by omega)
  have h3 : 1 <= b*b := by grind
  have h4 : 2 <= b*m := by
    have h := Int.mul_le_mul_of_nonneg_right hb (show 0 <= m by omega)
    grind
  have hpos := Int.mul_pos (show 0 < 2*m-b-1 by omega)
    (show 0 < b*b+b*m+b-3 by omega)
  grind

-- Monotonicity identity for the complementary simultaneous factor.
-- Cross multiply only positive denominators (scaled integer weights).
theorem simultaneous_monotone_identity (A B p p' q : Int) :
  (A-p)*(B-q)*(A*B-p'*q) - (A-p')*(B-q)*(A*B-p*q)
    = A*(p'-p)*(B-q)*(B-q) := by grind

-- Exact cutoffs in the symmetric boundary. The one-sided bound forces
-- integer numerator 3 and excludes m=1.
theorem symmetric_numerator (m p A : Int)
    (hm : 1 <= m) (hp : 3 <= p) (hA : A <= 2*m+2)
    (hside : p*(m+2) <= 2*A) : p=3 ∧ 2 <= m := by
  have hp4 : p<4 := by
    by_cases h : p<4
    · exact h
    · have hm2 := Int.mul_le_mul_of_nonneg_right (show 4<=p by omega) (show 0<=m+2 by omega)
      omega
  have hp3 : p=3 := by omega
  subst p
  omega

-- Exact cyclic relations: use integer representatives and a common modulus.
theorem large_residue_impossible (m g phi : Int)
    (hg : 1 < g)
    (hcorner : g ∣ m*phi+(m+1))
    (hleft : g ∣ (2*m+1)*phi-1)
    (hright : g ∣ 2*m+2-2*phi) : False := by
  obtain ⟨a,ha⟩ := hcorner
  obtain ⟨b,hb⟩ := hleft
  obtain ⟨c,hc⟩ := hright
  have hN : g ∣ (2*m*m+4*m+1) := by
    refine ⟨(2*m+1)*a-m*b, ?_⟩
    grind
  have hM : g ∣ (4*m*m+6*m) := by
    refine ⟨(2*m+1)*c+2*b, ?_⟩
    grind
  obtain ⟨n,hn⟩ := hN
  obtain ⟨z,hz⟩ := hM
  have hE : g ∣ (2*m+2) := by
    refine ⟨2*n-z, ?_⟩
    grind
  obtain ⟨e,he⟩ := hE
  have h1 : g ∣ 1 := by
    refine ⟨(m+1)*e-n, ?_⟩
    grind
  have hle := Int.le_of_dvd (show 0 < (1:Int) by omega) h1
  omega

-- If both corners have size m and both cutoffs have numerator 3, then
-- U+V=0 in the common cyclic subgroup. Thus (1,1) is an earlier corner.
theorem symmetric_residue_collapse (m g phi : Int)
    (hcorner : g ∣ m*(phi+1))
    (hleft : g ∣ (2*m+2)*phi-3)
    (hright : g ∣ 2*m+2-3*phi) : g ∣ phi+1 := by
  obtain ⟨a,ha⟩ := hcorner
  obtain ⟨b,hb⟩ := hleft
  obtain ⟨c,hc⟩ := hright
  -- First eliminate phi to get m*(2m+5) and (2m-1)*(2m+5).
  have hN : g ∣ m*(2*m+5) := by
    refine ⟨(2*m+2)*a-m*b, ?_⟩
    grind
  have hM : g ∣ (2*m-1)*(2*m+5) := by
    refine ⟨(2*m+2)*c+3*b, ?_⟩
    grind
  obtain ⟨n,hn⟩ := hN
  obtain ⟨z,hz⟩ := hM
  have hg5 : 2*m+5=g*(2*n-z) := by grind
  have h3 : 3*(phi+1)=g*((2*n-z)-c) := by grind
  have h5 : 5*(phi+1)=g*((2*n-z)*(phi+1)-2*a) := by grind
  refine ⟨2*((2*n-z)-c)-((2*n-z)*(phi+1)-2*a), ?_⟩
  grind

-- Integrality of relative orders collapses gcd(m,2m+2,3) to one.
theorem symmetric_relative_order (m P : Int) (hp : 0 < P)
    (hm : P ∣ m) (ha : P ∣ 2*m+2) (h3 : P ∣ 3) : P=1 := by
  obtain ⟨a,ha'⟩ := hm
  obtain ⟨b,hb⟩ := ha
  obtain ⟨c,hc⟩ := h3
  have hd : P ∣ 1 := by
    refine ⟨c-b+2*a, ?_⟩
    grind
  have hle := Int.le_of_dvd (show 0<(1:Int) by omega) hd
  omega

-- The nonmultiple-of-three bound is unchanged. For R=3m the extra
-- blocked ascent margin permits the sharpened threshold 4m-1.
theorem final_floor (R K : Int) (_hR : 1 <= R)
    (hnon : R%3≠0 → K <= 4*R/3)
    (hmult : R%3=0 → K <= 4*R/3-1) : K <= (4*R-1)/3 := by
  by_cases h : R%3=0
  · have h' := hmult h
    omega
  · have h' := hnon h
    have hr : R%3=1 ∨ R%3=2 := by omega
    rcases hr with h1 | h2
    · omega
    · omega

theorem pure_cutoff_multiple (m Q k : Int)
    (_hm : 1<=m) (hq : 1<=Q) (hr : 3*Q<=3*m+2)
    (hk : k <= 3*m+max 0 (Q-2)) : k <= 4*m-1 := by omega

theorem ascent_multiple (m n k : Int)
    (_hm : 1<=m) (hn : 2<=n) (hk : k+n <= (4*(3*m)+2)/3) :
    k<4*m-1 := by omega

#print axioms product_difference
#print axioms one_side_rigidity
#print axioms failed_rule_order
#print axioms failed_rule_exclusion
#print axioms boundary_unused
#print axioms asymmetric_margin
#print axioms simultaneous_monotone_identity
#print axioms symmetric_numerator
#print axioms large_residue_impossible
#print axioms symmetric_residue_collapse
#print axioms symmetric_relative_order
#print axioms final_floor
#print axioms pure_cutoff_multiple
#print axioms ascent_multiple
end Agent97SharpAdditive
