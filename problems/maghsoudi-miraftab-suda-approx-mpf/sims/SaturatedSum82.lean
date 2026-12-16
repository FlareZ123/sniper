import Std

set_option warningAsError true

namespace SaturatedSum82

/-- The single-saturation hole count leaves only one exact boundary. -/
theorem single_boundary (D b c q h Y M : Int)
    (hs : D+3 <= b+c) (hq : D < 2*q) (hq0 : 0 <= q)
    (hwidth : (b-1-h)*q <= D)
    (hy : c+1 <= Y) (hm : M <= D) (hh : h <= 2+M-Y) :
    b+c = D+3 ∧ h = b-2 ∧ Y = c+1 ∧ M = D := by
  have hlow : b-2 <= h := by
    by_cases h0 : b-2 <= h
    · exact h0
    · have h2 : 2 <= b-1-h := by omega
      have hmul : 2*q <= (b-1-h)*q := Int.mul_le_mul_of_nonneg_right h2 hq0
      omega
  omega

/-- The boundary clique forces a jump larger than the degree width. -/
theorem single_clique_impossible (D b c m q h : Int)
    (hs : b+c = D+3) (hm : b <= m) (hq : q = m+c)
    (hh : h = b-2) (hwidth : (b-1-h)*q <= D) : False := by
  have h1 : b-1-h = 1 := by omega
  rw [h1, Int.one_mul] at hwidth
  omega

/-- The two endpoint grids force balance for any large degree sum. -/
theorem double_balance (D m i j k n : Int)
    (hi : 0 <= i ∧ i <= k) (hj : 0 <= j ∧ j <= k)
    (hm : k+2 <= m)
    (hD : D <= 2*m-i-j-3)
    (hl : m*m-(i+1)*(j+1)+2 <= n)
    (hu : n <= m*(m-k-1)+D+1) : i = 0 ∧ j = 0 := by
  have hk0 : 0 <= k := by omega
  have hp : (i+1)*(j+1) = i*j+i+j+1 := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul]
    omega
  have hu' : m*(m-k-1) = m*m-m*k-m := by
    simp only [Int.mul_sub, Int.mul_one]
  have he : m*(k-1) = m*k-m := by rw [Int.mul_sub, Int.mul_one]
  have hbound : m*(k-1) <= i*j-3 := by omega
  have hij : i*j <= k*k := by
    have h1 := Int.mul_le_mul_of_nonneg_right hi.2 hj.1
    have h2 := Int.mul_le_mul_of_nonneg_left hj.2 hk0
    omega
  have hzero : k=0 := by
    by_cases h0 : k=0
    · exact h0
    · by_cases h1 : k=1
      · have hk1 : k-1=0 := by omega
        rw [hk1, Int.mul_zero] at hbound
        rw [h1, Int.one_mul] at hij
        omega
      · have h2 : 2 <= k := by omega
        have hmul : (k+2)*(k-1) <= m*(k-1) :=
          Int.mul_le_mul_of_nonneg_right hm (by omega)
        have hexp : (k+2)*(k-1)=k*k+k-2 := by
          simp only [Int.add_mul, Int.mul_sub, Int.mul_one]
          omega
        omega
  omega

/-- Pure balanced degree window, including the small m=3 endpoint. -/
theorem pure_bounds (D m n s : Int)
    (hD : D <= 2*m-3) (hlo : m*m+1 <= n)
    (hhi : n <= m*(m-1)+D+1) (hs : s=n-m*m-1) :
    3 <= m ∧ 0 <= s ∧ s <= m-3 ∧ m*m-2*m+3 <= n-1-D := by
  rw [Int.mul_sub, Int.mul_one] at hhi
  omega

/-- The forced common degree core is larger than the maximum deficit. -/
theorem core_large (D m H : Int)
    (hm : 3 <= m) (hD : D <= 2*m-3) (hH : m*m-3*m+4 <= H) : D < H := by
  have h1 : 0 <= (m-3)*(m-2) := Int.mul_nonneg (by omega) (by omega)
  have he : (m-3)*(m-2)=m*m-5*m+6 := by
    simp only [Int.mul_sub, Int.sub_mul]
    omega
  omega

/-- Exact rectangle-deficit bound contradicts s <= m-3. -/
theorem grid_impossible (m s : Int)
    (hm : 3 <= m) (hs : s <= m-3)
    (hcount : (m-1)*(m-1)*(m-1) <= m*(m-1)*(s+1)) : False := by
  have hpos : 0 < m-1 := by omega
  have hms : m*(s+1) <= m*(m-2) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have hgap : m*(m-2) < (m-1)*(m-1) := by
    simp only [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul]
    omega
  have hlt : m*(s+1) < (m-1)*(m-1) := by omega
  have hh := Int.mul_lt_mul_of_pos_right hlt hpos
  have he : m*(s+1)*(m-1)=m*(m-1)*(s+1) := by
    rw [Int.mul_assoc, Int.mul_comm (s+1) (m-1), ← Int.mul_assoc]
  omega

/-- Integer AM-GM converts a degree-sum bound to an order bound. -/
theorem order_bound (D a b c n : Int)
    (hD : 0 <= D+a) (hbc : 0 <= b+c) (hs : b+c <= D+a)
    (hn : n <= b*c+D) : 4*(n-D) <= (D+a)*(D+a) := by
  have h1 : 0 <= (b-c)*(b-c) := by
    by_cases h : 0 <= b-c
    · exact Int.mul_nonneg h h
    · have h' : b-c <= 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'
  have hsq : (b-c)*(b-c) = b*b+c*c-2*(b*c) := by
    simp only [Int.mul_sub, Int.sub_mul]
    rw [Int.mul_comm c b]
    omega
  have hsum : (b+c)*(b+c)=b*b+c*c+2*(b*c) := by
    simp only [Int.mul_add, Int.add_mul]
    rw [Int.mul_comm c b]
    omega
  have h2 := Int.mul_le_mul_of_nonneg_right hs hbc
  have h3 := Int.mul_le_mul_of_nonneg_left hs hD
  omega

#print axioms single_boundary
#print axioms single_clique_impossible
#print axioms double_balance
#print axioms pure_bounds
#print axioms core_large
#print axioms grid_impossible
#print axioms order_bound

end SaturatedSum82
