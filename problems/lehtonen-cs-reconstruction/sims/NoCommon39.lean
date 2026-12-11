import Std

namespace NoCommon39

-- The visibility stock leaves enough additional opposite-unit slots.
theorem mixed_stock (k B m a b S T N : Int)
    (hk : 3 <= k) (hB : 3 <= B) (ha : 2 <= a) (hb : b <= B)
    (hm : (k-1)*(B-1) <= m) (hS : T+(m-B)*a <= S)
    (hN : m+S <= N) : (k-1)*(b-1)+B+T-1 <= N := by
  have p := Int.mul_nonneg (show 0 <= k-3 by omega) (show 0 <= B-1 by omega)
  have q := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= B-b by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one] at p q hm ⊢
  have r : 0 <= m-B := by omega
  have s := Int.mul_nonneg r (show 0 <= a-2 by omega)
  simp only [Int.sub_mul, Int.mul_sub] at s hS
  omega

-- Unequal pure cross weights, after orienting a<c.
theorem unequal_cross (k B a c m N : Int)
    (hk : 3 <= k) (ha : 2 <= a) (hac : a < c) (hc : c <= B)
    (hm : (k-1)*(B-1) <= m) (hN : m*(1+a+c) <= N) :
    (k-1)*(a*c-1)+B-1+a*B <= N := by
  have hh : 0 <= 1+a+c := by omega
  have p := Int.mul_le_mul_of_nonneg_right hm hh
  let P := B*(1+a+c)-a-c-a*c
  have q := Int.mul_nonneg (show 0 <= c by omega) (show 0 <= B-1-a by omega)
  have r := Int.mul_nonneg (show 0 <= a by omega) (show 0 <= B-2 by omega)
  have hP : 0 <= P := by
    dsimp [P]
    simp only [Int.mul_add, Int.mul_sub, Int.add_mul, Int.sub_mul, Int.one_mul, Int.mul_one] at q r ⊢
    grind
  have s := Int.mul_nonneg (show 0 <= k-3 by omega) hP
  dsimp [P] at s
  simp only [Int.mul_add, Int.mul_sub, Int.add_mul, Int.sub_mul, Int.one_mul, Int.mul_one] at *
  grind

-- Pure cross weight at most half the maximum.
theorem half_cross (k B b m W N : Int)
    (hk : 3 <= k) (hb : 2 <= b) (hB : 2*b <= B) (hW : 0 <= W)
    (hm : (k-1)*(B-1) <= m) (hN : m*(1+b)+W <= N) :
    (k-1)*(b*b-1)+B-1+b*B <= N := by
  have p := Int.mul_le_mul_of_nonneg_right hm (show 0 <= 1+b by omega)
  have q := Int.mul_nonneg (show 0 <= k-3 by omega)
      (show 0 <= (b+1)*(B-b) by exact Int.mul_nonneg (by omega) (by omega))
  have r := Int.mul_nonneg (show 0 <= b+1 by omega) (show 0 <= B-2*b by omega)
  simp only [Int.mul_add, Int.mul_sub, Int.add_mul, Int.sub_mul, Int.one_mul, Int.mul_one] at *
  grind

-- Complementary moves of size f=d-g, when f is small.
theorem small_complement (k d f C W N : Int)
    (hk : 3 <= k) (hd : 0 <= d) (hf : 2*f <= d) (hC : C <= W)
    (hN : (k-1)*d+W <= N) : (k-1)*f+C+d <= N := by
  have p := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= d-2*f by omega)
  have q := Int.mul_nonneg (show 0 <= k-3 by omega) hd
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at *
  grind

-- When g is small, the high-threshold cap is at most B+g-1.
theorem small_default (k d g B C W E N : Int)
    (hk : 3 <= k) (hd : 0 <= d) (hg : 2*g <= d)
    (hC : C <= W) (hE : B-1 <= E)
    (hN : (k-1)*d+W+(k-1)*E <= N) :
    (k-1)*(B+g-1)+C+d <= N := by
  have p := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= d-2*g by omega)
  have q := Int.mul_nonneg (show 0 <= k-3 by omega) hd
  have r := Int.mul_nonneg (show 0 <= k-1 by omega) (show 0 <= E-(B-1) by omega)
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.one_mul, Int.mul_one] at *
  grind

-- At the pure maximum boundary with a small direct generator, the large
-- complement supplies the entire reserve even after high-threshold concentration.
theorem high_reserve (k d g f C W N : Int)
    (hk : 3 <= k) (hC : 1 <= C) (hW : C <= W)
    (hf : f = d-g) (hfc : 2*C-2 <= f)
    (hN : (k-1)*d+W <= N) :
    f+C <= N-(k-1)*(C+g-1) := by
  have p := Int.mul_nonneg (show 0 <= k-3 by omega) (show 0 <= f-C+1 by omega)
  have q := congrArg (fun x : Int => (k-1)*x) hf
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.one_mul, Int.mul_one] at *
  omega

-- Extra mass from the gap e=B-b covers the high-threshold cap.
theorem gap_covers (b e B : Int) (hb : 2 <= b) (he : 1 <= e) (hB : B = b+e) :
    B-1 <= e*(b+1) ∧ b*e <= e*(b+1) := by
  have p := Int.mul_nonneg (show 0 <= e-1 by omega) (show 0 <= b by omega)
  simp only [Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.one_mul, Int.mul_one] at *
  simp only [Int.mul_comm b e] at *
  omega

#print axioms mixed_stock
#print axioms unequal_cross
#print axioms half_cross
#print axioms small_complement
#print axioms small_default
#print axioms high_reserve
#print axioms gap_covers
end NoCommon39
