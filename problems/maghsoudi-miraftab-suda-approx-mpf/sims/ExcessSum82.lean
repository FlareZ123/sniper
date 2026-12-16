import Std

set_option warningAsError true

namespace ExcessSum82

/-- An excess profile with forward degree sum greater than D+2 collapses to k=1,c=s,b>=r. -/
theorem collapse (D r s k b c : Int)
    (hrs : s <= r) (hrD : r <= D)
    (hsum : D+3 <= r+s) (hk : 1 <= k) (hb : 1 <= b) (hc : 1 <= c)
    (hVR : r*(c+k-s)-k <= D)
    (hUW : b*(s-c)+k*(s-2) <= D)
    (hVW : (r-b)*c+k*(r-2) <= D)
    (hRW : r*s-b*c-k <= D) : k=1 ∧ c=s ∧ r<=b := by
  have hs3 : 3 <= s := by omega
  have hr3 : 3 <= r := by omega
  have h2r : D+3 <= 2*r := by omega
  have hk1 : k=1 := by
    by_cases h : k=1
    · exact h
    · have hk2 : 2 <= k := by omega
      by_cases hbr : b < r
      · have h1 : c <= (r-b)*c := by
          have hh := Int.mul_le_mul_of_nonneg_right (a:=1) (c:=c) (by omega : 1 <= r-b) (by omega : 0 <= c)
          simpa only [Int.one_mul] using hh
        have h2 : 2*(r-2) <= k*(r-2) := Int.mul_le_mul_of_nonneg_right hk2 (by omega)
        have hc1 : c=1 := by omega
        have hDr : D=2*r-3 := by omega
        have hk2' : k=2 := by
          by_cases he : k=2
          · exact he
          · have h3 : 3*(r-2) <= k*(r-2) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
            omega
        have hsr : s=r := by omega
        rw [hc1, Int.mul_one, hk2', hsr] at hRW
        have hpos : 0 < (r-1)*(r-2) := Int.mul_pos (by omega) (by omega)
        have hexp : (r-1)*(r-2)=r*r-3*r+2 := by
          simp only [Int.mul_sub, Int.sub_mul, Int.one_mul]
          omega
        omega
      · by_cases hcs : s <= c
        · have h1 : r*k <= r*(c+k-s) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
          have h2 : 2*(r-1) <= k*(r-1) := Int.mul_le_mul_of_nonneg_right hk2 (by omega)
          have he : k*(r-1)=r*k-k := by rw [Int.mul_sub, Int.mul_one, Int.mul_comm k r]
          omega
        · have h1 : b <= b*(s-c) := by
            have hh := Int.mul_le_mul_of_nonneg_left (a:=1) (c:=b) (by omega : 1 <= s-c) (by omega : 0 <= b)
            simpa only [Int.one_mul] using hh
          have h2 : 2*(s-2) <= k*(s-2) := Int.mul_le_mul_of_nonneg_right hk2 (by omega)
          omega
  rw [hk1] at hVR hUW hVW hRW
  have hcs : c <= s := by
    by_cases h : c <= s
    · exact h
    · have hh : r*2 <= r*(c+1-s) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
  have hc' : c=s := by
    by_cases h : c=s
    · exact h
    · by_cases hbr : r<=b
      · have hh : b <= b*(s-c) := by
          have h1 := Int.mul_le_mul_of_nonneg_left (a:=1) (c:=b) (by omega : 1 <= s-c) (by omega : 0 <= b)
          simpa only [Int.one_mul] using h1
        rw [Int.one_mul] at hUW
        omega
      · have h1 : b*c <= (r-1)*c := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
        have h2 : (r-1)*c <= (r-1)*(s-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
        have he : (r-1)*(s-1)=r*s-r-s+1 := by
          simp only [Int.mul_sub, Int.sub_mul, Int.one_mul, Int.one_mul]
          omega
        omega
  have hbr : r<=b := by
    by_cases h : r<=b
    · exact h
    · rw [hc',Int.one_mul] at hVW
      have hh : s <= (r-b)*s := by
        have h1 := Int.mul_le_mul_of_nonneg_right (a:=1) (c:=s) (by omega : 1 <= r-b) (by omega : 0 <= s)
        simpa only [Int.one_mul] using h1
      omega
  exact ⟨hk1,hc',hbr⟩

/-- A large-sum profile forces every ordinary red degree in the higher blue level above (D-1)/2. -/
theorem large_internal_degree (D r s h : Int)
    (hrs : s <= r) (hrD : r <= D) (hsum : D+3 <= r+s)
    (hwidth : (r-h)*(s+1) <= D+1) : D-1 < 2*h := by
  by_cases hh : D-1 < 2*h
  · exact hh
  · have hp : 2 <= r-h := by omega
    have hq : 2 <= s+1 := by omega
    have hnon : 0 <= (r-h-2)*(s+1-2) := Int.mul_nonneg (by omega) (by omega)
    have he : (r-h-2)*(s+1-2) = (r-h)*(s+1)-2*(r-h)-2*(s+1)+4 := by
      simp only [Int.mul_sub, Int.sub_mul]
      omega
    omega

/-- The higher blue and red levels cannot intersect under the same large-sum hypothesis. -/
theorem cross_type_impossible (D r s b : Int)
    (hrD : r <= D) (hsum : D+3 <= r+s) (hb : r<=b)
    (hwidth : (b+1)*(s+1) <= r*s+D) : False := by
  have h1 : (r+1)*(s+1) <= (b+1)*(s+1) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  have he : (r+1)*(s+1)=r*s+r+s+1 := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul]
    omega
  omega

/-- Integer AM-GM for the excessive target-edge order bound. -/
theorem order_bound (D r s n : Int)
    (hD : 0 <= D) (hr : 0 <= r) (hs : 0 <= s) (hsum : r+s <= D+2)
    (hn : n <= r*s+D+1) : 4*(n-D-1) <= (D+2)*(D+2) := by
  have h1 : 0 <= (r-s)*(r-s) := by
    by_cases h : 0 <= r-s
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have he1 : (r-s)*(r-s)=r*r+s*s-2*(r*s) := by
    simp only [Int.mul_sub, Int.sub_mul]
    rw [Int.mul_comm s r]
    omega
  have he2 : (r+s)*(r+s)=r*r+s*s+2*(r*s) := by
    simp only [Int.mul_add, Int.add_mul]
    rw [Int.mul_comm s r]
    omega
  have h2 := Int.mul_le_mul_of_nonneg_right hsum (by omega : 0 <= r+s)
  have h3 := Int.mul_le_mul_of_nonneg_left hsum (by omega : 0 <= D+2)
  omega

#print axioms collapse
#print axioms large_internal_degree
#print axioms cross_type_impossible
#print axioms order_bound

end ExcessSum82
