import Std
namespace ConditionalRadix18

-- The exact rational gap, written in scaled integer coordinates.
theorem scaled_gap (r d x e z : Int) (hr : 0 < r) (hd : 0 < d)
    (hx : 2 < x) (hx' : x < r-2) (he : -2*d ≤ e) (he' : e ≤ 2*d) :
    x*d+e ≠ z*(r*d) := by
  have h1 := Int.mul_lt_mul_of_pos_right hx hd
  have h2 := Int.mul_lt_mul_of_pos_right hx' hd
  rw [Int.sub_mul] at h2
  have hlo : 0 < x*d+e := by omega
  have hhi : x*d+e < r*d := by omega
  have hp := Int.mul_pos hr hd
  intro h
  by_cases hz : z ≤ 0
  · have hh := Int.mul_le_mul_of_nonneg_right hz (Int.le_of_lt hp)
    simp at hh
    omega
  · have hz' : 1 ≤ z := by omega
    have hh := Int.mul_le_mul_of_nonneg_right hz' (Int.le_of_lt hp)
    simp at hh
    omega

theorem padded_digit_gap (r b d m den e z : Int)
    (hb : 0 < b) (hr : 4*b+4 < r) (hd : 0 ≤ d)
    (hd' : d ≤ r-4*b-4) (hm : -b ≤ m) (hm' : m ≤ b)
    (hden : 0 < den) (he : -2*den ≤ e) (he' : e ≤ 2*den) :
    (r-2*b-2-d-m)*den+e ≠ z*(r*den) := by
  exact scaled_gap r den (r-2*b-2-d-m) e z (by omega) hden (by omega) (by omega) he he'

theorem middle_digit_gap (r b t m den e z : Int)
    (_hr : 2*b+4 < r) (ht : 2*t = r) (_hb : 0 ≤ b)
    (hm : -b ≤ m) (hm' : m ≤ b)
    (hden : 0 < den) (he : -2*den ≤ e) (he' : e ≤ 2*den) :
    (t-m)*den+e ≠ z*(r*den) := by
  exact scaled_gap r den (t-m) e z (by omega) hden (by omega) (by omega) he he'

-- Packet identities in a common coordinate denominator.  No fixed finite
-- choice of r,a,b is tested: the assertions are universal.
theorem packet_identity (r a b : Int) :
    (r*a-a-a, 2*b-b-b) = ((r-2)*a,0) ∧
    (-r*a+a+a, -2*b+b+b) = (-(r-2)*a,0) := by
  simp only [Int.sub_mul, Int.neg_mul]
  constructor <;> congr 1 <;> omega

theorem packet_half (r a : Int) (hr : 4 ≤ r) (ha : 0 ≤ a) :
    r*a ≤ 2*((r-2)*a) := by
  have h := Int.mul_le_mul_of_nonneg_right hr ha
  rw [Int.sub_mul]
  omega

theorem leftover_half (r m : Int) (hr : 4 ≤ r) (hm : 0 ≤ m) :
    r*m ≤ 2*(r*m-2*m) := by
  have h := Int.mul_le_mul_of_nonneg_right hr hm
  omega

-- If 1/a is an integer M, one finely spaced finite paired level together
-- with integer shifts covers the entire bounded interval in that lattice.
theorem fine_grid (m k j : Int) (hm : 0 < m) (_hk : 0 ≤ k)
    (hj : -(k*m) ≤ j) (hj' : j ≤ k*m) :
    ∃ d q : Int, -k ≤ d ∧ d ≤ k ∧ 0 ≤ q ∧ q < m ∧ j = d*m+q := by
  let d := j / m
  let q := j % m
  have hq : 0 ≤ q := Int.emod_nonneg j (by omega)
  have hq' : q < m := Int.emod_lt_of_pos j hm
  have he : j = d*m+q := by
    dsimp [d,q]
    rw [Int.mul_comm]
    exact (Int.emod_add_mul_ediv j m).symm.trans (Int.add_comm _ _)
  have hdlo : -k ≤ d := by
    by_cases hn : -k ≤ d
    · exact hn
    · have h := Int.mul_le_mul_of_nonneg_right (show d ≤ -k-1 by omega) (Int.le_of_lt hm)
      rw [Int.sub_mul, Int.neg_mul, Int.one_mul] at h
      omega
  have hdhi : d ≤ k := by
    by_cases hn : d ≤ k
    · exact hn
    · have h := Int.mul_le_mul_of_nonneg_right (show k+1 ≤ d by omega) (Int.le_of_lt hm)
      rw [Int.add_mul,Int.one_mul] at h
      omega
  exact ⟨d,q,hdlo,hdhi,hq,hq',he⟩

-- Exactly k levels: k-1 coarse integer shifts and one level of mesh 1/m.
theorem bounded_grid (m k j : Int) (hm : 0 < m) (hk : 1 ≤ k)
    (hj : -(k*m) ≤ j) (hj' : j ≤ k*m) :
    ∃ d q : Int, -(k-1) ≤ d ∧ d ≤ k-1 ∧ -m ≤ q ∧ q ≤ m ∧ j = d*m+q := by
  obtain ⟨d,q,hd,hd',hq,hq',he⟩ := fine_grid m k j hm (by omega) hj hj'
  by_cases hn : d = -k
  · refine ⟨d+1,q-m,by omega,by omega,by omega,by omega,?_⟩
    rw [Int.add_mul,Int.one_mul]
    omega
  · by_cases hn' : d = k
    · have hq0 : q = 0 := by rw [hn'] at he; omega
      refine ⟨d-1,q+m,by omega,by omega,by omega,by omega,?_⟩
      rw [Int.sub_mul,Int.one_mul]
      omega
    · exact ⟨d,q,by omega,by omega,by omega,by omega,he⟩

-- Finite replacement of an interval of a selector, with bounded original
-- selected vertical displacement and arbitrarily large positive mass.
theorem replace_block (m l y old pos : Int) (hy : -l ≤ y)
    (ho : old ≤ 1) (hp : m+l+2 < pos) : m < y-old+pos := by omega

#print axioms scaled_gap
#print axioms padded_digit_gap
#print axioms middle_digit_gap
#print axioms packet_identity
#print axioms packet_half
#print axioms leftover_half
#print axioms fine_grid
#print axioms bounded_grid
#print axioms replace_block
end ConditionalRadix18
