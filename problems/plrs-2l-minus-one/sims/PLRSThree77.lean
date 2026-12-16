import Std

-- A shifted quotient with displacement k and a cyclic carry is bounded by one.
theorem nonpositive_displacement (x k a w : Int) (ha : 0 < a)
    (hk : k <= 0) (hw : w <= 1) : x/a - (x-k)/a + w <= 1 := by
  have p := Int.ediv_le_ediv ha (show x <= x-k by omega)
  omega

theorem small_displacement (x k a : Int) (ha : 0 < a) (hk : k < a) :
    x/a - (x-k)/a <= 1 := by
  have p := Int.ediv_le_ediv ha (show x-a <= x-k by omega)
  have he : x-a = (-1)*a+x := by omega
  rw [he, Int.mul_add_ediv_right (-1) x (Int.ne_of_gt ha)] at p
  omega

-- S=2A+C-1 with a positive C coefficient cannot use two A's.
theorem positive_c_forces_small_a (A C h k : Int)
    (hA : 0 < A) (hC : 0 < C) (_hh : 0 <= h) (hk : 0 < k)
    (he : A*h+C*k=2*A+C-1) : h <= 1 := by
  by_cases hn : h <= 1
  · exact hn
  · have h2 : 2 <= h := by omega
    have h1 : 1 <= k := by omega
    have p := Int.mul_le_mul_of_nonneg_left h2 (Int.le_of_lt hA)
    have q := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hC)
    rw [Int.mul_comm A 2] at p
    rw [Int.mul_one] at q
    omega

-- If the A-side positive C coefficient has h=1, C>=5 and B>=4,
-- the B-side canonical representation cannot have nonnegative C coefficient.
theorem incompatible_positive_c (B C h k : Int)
    (hB : 4 <= B) (hC : 5 <= C) (hh : 2*h=C+1)
    (hk : 0 <= k) (he : B*h+C*k=2*B+C-3) : False := by
  have p := Int.mul_nonneg (show 0 <= C by omega) hk
  have e : 0 <= (C-3)*(B-2) := Int.mul_nonneg (by omega) (by omega)
  have s : 0 < (C-3)*(B-2) := Int.mul_pos (by omega) (by omega)
  have e1 : 2*(B*h) = B*(2*h) := by
    rw [Int.mul_comm 2, Int.mul_assoc, Int.mul_comm h 2]
  rw [hh, Int.mul_add, Int.mul_one] at e1
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at s
  rw [Int.mul_comm C B] at s
  omega

-- The single-band first crossing necessarily lies after S+1.
theorem crossing_after_shift (A C : Int) (ha : 3 <= A) (hc : 3 <= C) :
    2*A+C < A*(A+C) := by
  have q := Int.mul_le_mul_of_nonneg_right (show 3 <= A by omega) (show 0 <= C by omega)
  have r := Int.mul_le_mul_of_nonneg_left ha (show 0 <= A by omega)
  rw [Int.mul_add] at *
  rw [Int.mul_comm A 3] at r
  omega

#print axioms nonpositive_displacement
#print axioms small_displacement
#print axioms positive_c_forces_small_a
#print axioms incompatible_positive_c
#print axioms crossing_after_shift
