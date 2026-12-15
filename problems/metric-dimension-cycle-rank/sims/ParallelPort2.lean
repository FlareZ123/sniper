import Std

namespace ParallelPort2

-- Directed edges with a common cluster pair have effective lengths
-- differing by at most one, by the bound at each actual source port.
theorem near_lengths (e f x y : Int) (h1 : e-1≤y) (h2 : y≤f)
    (h3 : f-1≤x) (h4 : x≤e) : e-1≤f ∧ f-1≤e := by omega

theorem same_parity_lengths (e f t s : Int)
    (h1 : e-1≤f) (h2 : f-1≤e) (h : e-2*t=f-2*s) : e=f ∧ t=s := by omega

theorem reversed_length (e f L K : Int) (h1 : 2*L-e-1≤2*K-f)
    (h2 : 2*K-f-1≤2*L-e) (h : e=f) : L=K := by omega

theorem equal_constant (a b d p : Int) (h : b≠d) :
    min a (p+b)=min a (p+d) ↔ a-min b d≤p := by
  simp only [Int.min_def]
  split <;> split <;> split <;> omega

theorem equal_slope (a b c p : Int) (h : a≠c) :
    min a (p+b)=min c (p+b) ↔ p≤min a c-b := by
  simp only [Int.min_def]
  split <;> split <;> split <;> omega

theorem strict_order (a b c d p : Int) (ha : a<c) (hb : b<d) :
    min a (p+b)<min c (p+d) := by
  simp only [Int.min_def]
  split <;> split <;> omega

theorem crossing (a b c d p : Int) (ha : a<c) (hb : d<b) :
    min a (p+b)=min c (p+d) ↔ p=a-d := by
  simp only [Int.min_def]
  split <;> split <;> omega

-- For uniform unit-length profiles the parity and coordinate scaling are
-- unnecessary: a positive offset below the scale does not alter the floor
-- of the smaller endpoint profile (integer version).
theorem floor_profile (L p a b : Int) (hL : 0<L) (hp : 0≤p) (hpL : p<L) :
    min (L*a) (p+L*b) / L = min a b := by
  by_cases hab : a≤b
  · have hm : L*a≤p+L*b := by
      have := Int.mul_le_mul_of_nonneg_left hab (by omega : 0≤L)
      omega
    rw [Int.min_eq_left hm, Int.min_eq_left hab, Int.mul_comm]
    exact Int.mul_ediv_cancel a (by omega)
  · have hb : b+1≤a := by omega
    have hl := Int.mul_le_mul_of_nonneg_left hb (by omega : 0≤L)
    rw [Int.mul_add,Int.mul_one] at hl
    have hm : p+L*b≤L*a := by omega
    rw [Int.min_eq_right hm, Int.min_eq_right (by omega : b≤a),Int.mul_comm L b]
    rw [Int.add_mul_ediv_right _ _ (by omega : L≠0)]
    have hz : p/L=0 := Int.ediv_eq_zero_of_lt hp hpL
    omega

theorem parity_interval (e lo hi : Int) :
    (∃ p : Int, lo≤p ∧ p≤hi ∧ p%2=e%2) ↔ lo+(e-lo)%2≤hi := by
  constructor
  · rintro ⟨p,hlo,hhi,hp⟩
    omega
  · intro h
    refine ⟨lo+(e-lo)%2,?_,h,?_⟩ <;> omega

#print axioms near_lengths
#print axioms same_parity_lengths
#print axioms reversed_length
#print axioms equal_constant
#print axioms equal_slope
#print axioms strict_order
#print axioms crossing
#print axioms floor_profile
#print axioms parity_interval

end ParallelPort2
