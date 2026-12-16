import Std

/-
Arithmetic cores for Agent44's excess degree-sum obstruction.
The graph transport, degree-level separation, and nonneighbor extraction
are proved analytically in the accompanying manuscript, not assumed to be
formalized by this file. No sorry or additional axioms are used.
-/
namespace ExcessDegreeSum44

-- Keep strict compilation; this file suppresses only redundant simp-argument lint.
set_option linter.unusedSimpArgs false

theorem rectangle_gap (r s b c : Int)
    (hb : 1 <= b) (hc : 1 <= c) (hbr : b < r) (hcs : c < s) :
    r+s-2 <= b*(s-c)+c*(r-b) := by
  have h1 := Int.mul_nonneg (show 0 <= b-1 by omega)
    (show 0 <= s-c-1 by omega)
  have h2 := Int.mul_nonneg (show 0 <= c-1 by omega)
    (show 0 <= r-b-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one] at h1 h2 ⊢
  rw [Int.mul_comm c b] at h2 ⊢
  omega

theorem scalar_collapse (D r s b c k : Int)
    (hr : 3 <= r) (hs : 3 <= s) (hb : 1 <= b) (hc : 1 <= c)
    (hk : 1 <= k) (hlarge : D+2 < r+s)
    (hUR : (b+k)*s-k-r*s <= D)
    (hVR : r*(c+k)-k-r*s <= D)
    (hRW : r*s-(b*c+k) <= D)
    (hWR : b*c+k-r*s <= D)
    (hUW : (b+k)*s-k-(b*c+k) <= D)
    (hVW : r*(c+k)-k-(b*c+k) <= D) :
    k=1 ∧ ((r <= b ∧ c=s) ∨ (b=r ∧ s <= c)) := by
  have k1 : k=1 := by
    by_cases h : k=1
    · exact h
    · have hk2 : 2 <= k := by omega
      by_cases hbr : r <= b
      · by_cases hcs : s <= c
        · have m1 := Int.mul_nonneg (show 0 <= b-r by omega) (show 0 <= s by omega)
          have m2 := Int.mul_nonneg (show 0 <= c-s by omega) (show 0 <= r by omega)
          have m3 := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= s-1 by omega)
          have m4 := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= r-1 by omega)
          simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
            Int.one_mul, Int.mul_one] at m1 m2 m3 m4 hUR hVR
          rw [Int.mul_comm c r, Int.mul_comm s r] at m2
          rw [Int.mul_comm k r] at m4
          omega
        · have m1 := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= s-c-1 by omega)
          have m2 := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= s-2 by omega)
          simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
            Int.one_mul, Int.mul_one] at m1 m2 hUW
          omega
      · by_cases hcs : s <= c
        · have m1 := Int.mul_nonneg (show 0 <= c by omega) (show 0 <= r-b-1 by omega)
          have m2 := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= r-2 by omega)
          simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
            Int.one_mul, Int.mul_one] at m1 m2 hVW
          rw [Int.mul_comm c r, Int.mul_comm c b] at m1
          rw [Int.mul_comm k r] at m2
          omega
        · have gap := rectangle_gap r s b c hb hc (by omega) (by omega)
          have m := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= r+s-4 by omega)
          simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
            Int.one_mul, Int.mul_one] at gap m hUW hVW
          rw [Int.mul_comm c r, Int.mul_comm c b] at gap
          rw [Int.mul_comm k r] at m
          omega
  subst k
  have br : r <= b := by
    by_cases h : r <= b
    · exact h
    · by_cases hcs : s <= c
      · have m := Int.mul_nonneg (show 0 <= c by omega) (show 0 <= r-b-1 by omega)
        simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
          Int.one_mul, Int.mul_one] at m hVW
        rw [Int.mul_comm c r, Int.mul_comm c b] at m
        omega
      · have m : b*c <= (r-1)*(s-1) := by
          exact Int.le_trans (Int.mul_le_mul_of_nonneg_right (show b <= r-1 by omega) (by omega))
            (Int.mul_le_mul_of_nonneg_left (show c <= s-1 by omega) (by omega))
        simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one] at m
        omega
  have cs : s <= c := by
    by_cases h : s <= c
    · exact h
    · have m := Int.mul_nonneg (show 0 <= b by omega) (show 0 <= s-c-1 by omega)
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
        Int.one_mul, Int.mul_one] at m hUW
      omega
  refine ⟨rfl, ?_⟩
  by_cases hbr : b=r
  · exact Or.inr ⟨hbr, cs⟩
  · by_cases hcs : c=s
    · exact Or.inl ⟨br, hcs⟩
    · have m : (r+1)*(s+1) <= b*c := by
        exact Int.le_trans (Int.mul_le_mul_of_nonneg_right (show r+1 <= b by omega) (by omega))
          (Int.mul_le_mul_of_nonneg_left (show s+1 <= c by omega) (by omega))
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one] at m
      omega

theorem blue_degree_one (D r c k : Int)
    (hr : 1 <= r) (hc : 1 <= c) (hk : 1 <= k)
    (hwidth : r*(c+k)-k-r <= D) : r+1 <= D+2 := by
  have m1 := Int.mul_nonneg (show 0 <= c-1 by omega) (show 0 <= r by omega)
  have m2 := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= r-1 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.one_mul, Int.mul_one] at m1 m2 hwidth
  rw [Int.mul_comm c r] at m1
  rw [Int.mul_comm k r] at m2
  omega

theorem blue_degree_two_boundary (D r b c k : Int)
    (hD : 2 <= D) (hr : D < r) (hb : 1 <= b) (hc : 1 <= c) (hk : 1 <= k)
    (hVR : r*(c+k)-k-2*r <= D)
    (hRW : 2*r-(b*c+k) <= D)
    (hUW : (b+k)*2-k-(b*c+k) <= D)
    (hVW : r*(c+k)-k-(b*c+k) <= D) :
    r=D+1 ∧ c=2 ∧ k=1 := by
  by_cases hc2 : 2 <= c
  · have k1 : k=1 := by
      by_cases h : k=1
      · exact h
      · have m1 := Int.mul_nonneg (show 0 <= c-2 by omega) (show 0 <= r by omega)
        have m2 := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= r-1 by omega)
        simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.one_mul, Int.mul_one] at m1 m2 hVR
        rw [Int.mul_comm c r] at m1
        rw [Int.mul_comm k r] at m2
        omega
    subst k
    have c2 : c=2 := by
      by_cases h : c=2
      · exact h
      · have m := Int.mul_nonneg (show 0 <= c-3 by omega) (show 0 <= r by omega)
        simp only [Int.sub_mul, Int.mul_add, Int.one_mul, Int.mul_one] at m hVR
        rw [Int.mul_comm c r] at m
        omega
    subst c
    simp only [Int.mul_add, Int.mul_one] at hVR
    exact ⟨by omega, rfl, rfl⟩
  · have c1 : c=1 := by omega
    subst c
    have bD : b <= D := by
      simp only [Int.add_mul, Int.mul_one] at hUW
      omega
    by_cases hk1 : k=1
    · subst k
      simp only [Int.mul_one] at hRW
      omega
    · have m := Int.mul_nonneg (show 0 <= k-2 by omega) (show 0 <= r-2 by omega)
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_one] at m hVW
      rw [Int.mul_comm k r] at m
      omega

theorem level_gap (D r s L : Int)
    (hlarge : D+2 < r+s) (hL : r*(s+1)-1-D <= L) :
    (r-1)*s < L := by
  simp only [Int.mul_add, Int.sub_mul, Int.mul_one, Int.one_mul] at hL ⊢
  omega

theorem nonneighbor_contradiction (D r s b y z : Int)
    (hlarge : D+2 < r+s) (hbr : r <= b) (hy : s <= y) (hz : b <= z)
    (hmiss : y+z-1 <= D) : False := by omega

theorem order_bound (D r s n : Int)
    (hD : 0 <= D) (hr : 0 <= r) (hs : 0 <= s)
    (hSum : r+s <= D+2) (hn : n <= r*s+D+1) :
    n <= ((D+2)*(D+2))/4+D+1 := by
  have square : 4*(r*s) <= (r+s)*(r+s) := by
    by_cases h : 0 <= r-s
    · have sq := Int.mul_nonneg h h
      simp only [Int.sub_mul, Int.mul_sub] at sq
      simp only [Int.add_mul, Int.mul_add]
      rw [Int.mul_comm s r] at sq ⊢
      omega
    · have h' : 0 <= s-r := by omega
      have sq := Int.mul_nonneg h' h'
      simp only [Int.sub_mul, Int.mul_sub] at sq
      simp only [Int.add_mul, Int.mul_add]
      rw [Int.mul_comm s r] at sq ⊢
      omega
  have m1 := Int.mul_le_mul_of_nonneg_right hSum (show 0 <= r+s by omega)
  have m2 := Int.mul_le_mul_of_nonneg_left hSum (show 0 <= D+2 by omega)
  have m := Int.le_trans m1 m2
  have four : 4*(r*s) <= (D+2)*(D+2) := Int.le_trans square m
  omega

#print axioms rectangle_gap
#print axioms scalar_collapse
#print axioms blue_degree_one
#print axioms blue_degree_two_boundary
#print axioms level_gap
#print axioms nonneighbor_contradiction
#print axioms order_bound

end ExcessDegreeSum44
