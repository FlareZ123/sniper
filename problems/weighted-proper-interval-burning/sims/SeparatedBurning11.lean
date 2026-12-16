import Std

namespace SeparatedBurning11

-- For a period G with one heavy vertex at phase zero, a tile starting
-- at p with half-length k has these literal integer arm counts.
def leftCount (G p k : Int) : Int := (p+k)/G - p/G
def rightCount (G p k : Int) : Int :=
  (p+2*k-1)/G - (p+k-1)/G

theorem left_formula (G p q j : Int)
    (hG : 0 < G) (hp : 0 ≤ p ∧ p < G) :
    leftCount G p (G*q+j) = q+(p+j)/G := by
  unfold leftCount
  rw [Int.ediv_eq_zero_of_lt hp.1 hp.2]
  rw [show p+(G*q+j)=p+j+G*q by omega]
  rw [Int.add_mul_ediv_left (p+j) q (by omega : G ≠ 0)]
  omega

theorem right_formula (G p q j : Int) (hG : 0 < G) :
    rightCount G p (G*q+j) =
      q+(p+2*j-1)/G-(p+j-1)/G := by
  unfold rightCount
  rw [show p+2*(G*q+j)-1=(p+2*j-1)+G*(q+q) by
        simp only [Int.mul_add]
        omega]
  rw [show p+(G*q+j)-1=(p+j-1)+G*q by omega]
  rw [Int.add_mul_ediv_left (p+2*j-1) (q+q) (by omega : G ≠ 0)]
  rw [Int.add_mul_ediv_left (p+j-1) q (by omega : G ≠ 0)]
  omega

theorem floor_increment (G x j : Int)
    (hG : 0 < G) (hj : 0 ≤ j ∧ j < G) :
    0 ≤ (x+j)/G-x/G ∧ (x+j)/G-x/G ≤ 1 := by
  have hxlo : (x/G)*G ≤ x := (Int.le_ediv_iff_mul_le hG).mp (by omega : x/G ≤ x/G)
  have hxhi : x < (x/G)*G+G := (Int.ediv_le_iff_le_mul hG).mp (by omega : x/G ≤ x/G)
  have h1 : x/G ≤ (x+j)/G := (Int.le_ediv_iff_mul_le hG).mpr (by omega)
  have h2 : (x+j)/G ≤ x/G+1 := (Int.ediv_le_iff_le_mul hG).mpr (by
    rw [Int.add_mul]
    simp
    omega)
  omega

theorem zero_remainder (G p q : Int)
    (hG : 0 < G) (hp : 0 ≤ p ∧ p < G) :
    leftCount G p (G*q)=q ∧ rightCount G p (G*q)=q := by
  have hl := left_formula G p q 0 hG hp
  have hr := right_formula G p q 0 hG
  simp at hl hr
  rw [Int.ediv_eq_zero_of_lt hp.1 hp.2] at hl
  omega

theorem within_period (G p q j : Int)
    (hG : 0 < G) (hp : 0 ≤ p ∧ p < G)
    (hj : 0 ≤ j ∧ j < G) :
    q ≤ leftCount G p (G*q+j) ∧ leftCount G p (G*q+j) ≤ q+1 ∧
    q ≤ rightCount G p (G*q+j) ∧ rightCount G p (G*q+j) ≤ q+1 := by
  have hl := left_formula G p q j hG hp
  have hr := right_formula G p q j hG
  have ha := floor_increment G p j hG hj
  rw [Int.ediv_eq_zero_of_lt hp.1 hp.2] at ha
  have hb := floor_increment G (p+j-1) j hG hj
  rw [show p+j-1+j=p+2*j-1 by omega] at hb
  omega

-- At the final tolerance band the two arms are both legal precisely
-- at the allowed start phases p in [0,G-2j].
theorem tight_band (G p q j : Int)
    (hG : 0 < G) (hp : 0 ≤ p ∧ p < G)
    (hj : 0 < j ∧ j < G) :
    (leftCount G p (G*q+j) ≤ q ∧ rightCount G p (G*q+j) ≤ q)
      ↔ p+2*j ≤ G := by
  rw [left_formula G p q j hG hp, right_formula G p q j hG]
  constructor
  · intro H
    have hl : (p+j)/G ≤ 0 := by omega
    have hlt : p+j<G := by
      have hh := (Int.ediv_le_iff_le_mul hG).mp hl
      simp at hh
      omega
    rw [Int.ediv_eq_zero_of_lt (by omega : 0 ≤ p+j-1) (by omega : p+j-1<G)] at H
    have hr : (p+2*j-1)/G ≤ 0 := by omega
    have hh := (Int.ediv_le_iff_le_mul hG).mp hr
    simp at hh
    omega
  · intro H
    rw [Int.ediv_eq_zero_of_lt (by omega : 0 ≤ p+j) (by omega : p+j<G)]
    rw [Int.ediv_eq_zero_of_lt (by omega : 0 ≤ p+j-1) (by omega : p+j-1<G)]
    rw [Int.ediv_eq_zero_of_lt (by omega : 0 ≤ p+2*j-1) (by omega : p+2*j-1<G)]
    omega

theorem full_phase_classification (G p q j t : Int)
    (hG : 0 < G) (hp : 0 ≤ p ∧ p < G)
    (hj : 0 ≤ j ∧ j < G) :
    (leftCount G p (G*q+j) ≤ t ∧ rightCount G p (G*q+j) ≤ t)
      ↔ q<t ∨ (q=t ∧ (j=0 ∨ p+2*j ≤ G)) := by
  have hb := within_period G p q j hG hp hj
  by_cases hlt : q<t
  · simp [hlt]
    omega
  · by_cases heq : q=t
    · subst t
      by_cases hj0 : j=0
      · subst j
        have h := zero_remainder G p q hG hp
        simp [h]
      · have ht := tight_band G p q j hG hp (by omega)
        simp [hj0,ht]
    · have hgt : t<q := by omega
      simp [hlt,heq]
      omega

theorem upper_pair (h j jp : Int)
    (_hh : 2 ≤ h) (hj : 1 ≤ j ∧ j ≤ h-2)
    (hp : j+jp=h-1) :
    1 ≤ 2*h-2*j ∧
    0 ≤ 2*j+2 ∧ 2*j+2 < 2*h ∧
    2*j+2 ≤ 2*h-2*jp ∧
    1+(2*j+1)+(2*jp+1)=1+2*h := by omega

theorem top_pair (h : Int) (_hh : 2 ≤ h) :
    1 ≤ 2*h-2*(h-1) ∧ 1+(2*(h-1)+1)=2*h ∧
    0 ≤ 2*h-2*h ∧ (2*h+1)-2*h=1 := by omega

-- The two departure arms contain every internal vertex; the center
-- appears in both. This literal list lemma justifies the count test.
theorem internal_count_le (l r : List Bool) (c : Bool) (t : Nat)
    (hl : (l++[c]).count true ≤ t)
    (hr : (c::r).count true ≤ t) :
    (l++c::r).count true ≤ 2*t := by
  cases c <;> simp [List.count_append] at hl hr ⊢ <;> omega

theorem prefix_exhaustion (P0 x T t internal : Nat)
    (hx : x ≤ P0) (ht : t ≤ T) (hi : internal ≤ 2*t)
    (hBefore : x<P0 → 2*T+1 ≤ internal) :
    x=P0 := by omega

theorem guard_exact (K k T t internal : Nat)
    (hmin : K ≤ k) (ht : t ≤ T)
    (hlo : 2*T ≤ internal) (hhi : internal ≤ 2*t)
    (hextra : K<k → 2*T+1 ≤ internal) :
    k=K ∧ t=T := by omega

theorem guard_length (G h T : Int) (hG : G=2*h) :
    2*(G*T+h+1)+1=G*(2*T+1)+3 := by
  have hh : G*(2*T)=2*(G*T) := by
    rw [Int.mul_comm 2 T, ← Int.mul_assoc, Int.mul_comm (G*T) 2]
  rw [Int.mul_add G (2*T) 1, hh, Int.mul_one]
  omega

-- A cut between distinct consecutive vertices can exempt at most one
-- marker when their separation is at least two.
theorem separator_balance (T tl tr l r el er : Nat)
    (htl : tl ≤ T) (htr : tr ≤ T)
    (hl : l ≤ tl) (hr : r ≤ tr)
    (he : el+er ≤ 1)
    (hs : l+r+el+er=2*T+1) :
    tl=T ∧ tr=T ∧ l=T ∧ r=T ∧ el+er=1 := by omega

theorem separation_min_slot (Tg g h k : Nat)
    (hg : 2 ≤ g) (hh : h=2*Tg+g+5)
    (hk : h<k) :
    2*Tg+3<k := by omega

theorem promise_slack (M h excess : Nat) (hM : h*excess ≤ M) :
    2*(h*excess) ≤ 2*M+1 := by omega

end SeparatedBurning11

#print axioms SeparatedBurning11.left_formula
#print axioms SeparatedBurning11.right_formula
#print axioms SeparatedBurning11.floor_increment
#print axioms SeparatedBurning11.zero_remainder
#print axioms SeparatedBurning11.within_period
#print axioms SeparatedBurning11.tight_band
#print axioms SeparatedBurning11.full_phase_classification
#print axioms SeparatedBurning11.upper_pair
#print axioms SeparatedBurning11.top_pair
#print axioms SeparatedBurning11.internal_count_le
#print axioms SeparatedBurning11.prefix_exhaustion
#print axioms SeparatedBurning11.guard_exact
#print axioms SeparatedBurning11.guard_length
#print axioms SeparatedBurning11.separator_balance
#print axioms SeparatedBurning11.separation_min_slot
#print axioms SeparatedBurning11.promise_slack
