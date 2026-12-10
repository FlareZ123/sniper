import Std

namespace TwoRowEntropy99

-- Algebraic skeleton of homogeneous entropy, evaluated over Rat with an
-- abstract f. In the analytic proof f(s)=s*log(s) on nonnegative reals.
def ent (f : Rat -> Rat) (xs : List Rat) : Rat := f xs.sum - (xs.map f).sum
def bin (f : Rat -> Rat) (a b : Rat) : Rat := f (a+b)-f a-f b

theorem entropy_cons (f : Rat -> Rat) (q : Rat) (qs : List Rat) :
    ent f (q :: qs) = ent f qs + bin f q qs.sum := by
  simp [ent, bin]
  grind

theorem bin_symm (f : Rat -> Rat) (a b : Rat) : bin f a b = bin f b a := by
  simp [bin, Rat.add_comm a b]
  grind

structure Shape (f : Rat -> Rat) : Prop where
  zero : f 0 = 0
  one : f 1 = 0
  small : forall x : Rat, 0 <= x -> x <= 1 -> f x <= 0
  large : forall x : Rat, 1 <= x -> 0 <= f x
  increasingHalf : forall a b : Rat, (1/2 : Rat) <= a -> a <= b -> b <= 1 -> f a <= f b
  bin_nonneg : forall a b : Rat, 0 <= a -> 0 <= b -> 0 <= bin f a b
  bin_mono : forall a b c d : Rat, 0 <= a -> 0 <= b -> a <= c -> b <= d -> bin f a b <= bin f c d

def trunc (f : Rat -> Rat) (s : Rat) : Rat := if s <= 1 then f s else 0
def capped (s : Rat) : Rat := if s <= 1 then s else 1

theorem prefix_step (f : Rat -> Rat) (hf : Shape f) (s q : Rat)
    (_hs : 0 <= s) (hq : 0 <= q) :
    trunc f (s+q) - trunc f s - f q <= bin f (capped s) q := by
  by_cases h : s <= 1
  · by_cases hsum : s+q <= 1
    · simp [trunc, capped, bin, h, hsum]
    · have hbig := hf.large (s+q) (by grind)
      simp [trunc, capped, bin, h, hsum]
      grind
  · have hsum : ¬ s+q <= 1 := by grind
    have hbig := hf.large (1+q) (by grind)
    simp [trunc, capped, bin, h, hsum, hf.one]
    grind

def prefixCost (f : Rat -> Rat) (s : Rat) : List Rat -> Rat
  | [] => 0
  | q :: qs => bin f (capped s) q + prefixCost f (s+q) qs

theorem prefix_bound (f : Rat -> Rat) (hf : Shape f) (xs : List Rat)
    (s : Rat) (hs : 0 <= s) (hxs : forall q, q ∈ xs -> 0 <= q) :
    trunc f (s+xs.sum) - trunc f s - (xs.map f).sum <= prefixCost f s xs := by
  induction xs generalizing s with
  | nil => simp [prefixCost, Rat.add_zero, Rat.sub_self]
  | cons q qs ih =>
    have hq := hxs q (by simp)
    have htail : forall t, t ∈ qs -> 0 <= t := by
      intro t ht; exact hxs t (by simp [ht])
    have h1 := prefix_step f hf s q hs hq
    have h2 := ih (s+q) (by grind) htail
    simp only [prefixCost, List.sum_cons, List.map_cons]
    rw [← Rat.add_assoc s q qs.sum]
    grind

-- The central maximum term pays the two residual truncated entropies.
def debt (f : Rat -> Rat) (a : Rat) : Rat := - trunc f a

theorem debt_nonneg (f : Rat -> Rat) (hf : Shape f) (a : Rat) (ha : 0 <= a) : 0 <= debt f a := by
  by_cases h : a <= 1
  · have t := hf.small a ha h
    simp [debt, trunc, h]; grind
  · simp [debt, trunc, h]

theorem mul_cover (D X Y : Rat) (hD : 0 <= D) (hx : D <= X) (hy : D <= Y) : D*D <= X*Y := by
  have hy0 : 0 <= Y := Rat.le_trans hD hy
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hy hD) (Rat.mul_le_mul_of_nonneg_right hx hy0)

theorem central_ordered (f : Rat -> Rat) (hf : Shape f) (a b : Rat)
    (ha : 0 <= a) (hab : a <= b) (hsum : 1 <= a+b) :
    let D := debt f a + debt f b
    D*D <= bin f a 1 * bin f b 1 := by
  dsimp
  have hb : 0 <= b := Rat.le_trans ha hab
  have d0 : 0 <= debt f a + debt f b := by
    have t1 := debt_nonneg f hf a ha
    have t2 := debt_nonneg f hf b hb
    grind
  apply mul_cover _ _ _ d0
  · by_cases hB : b <= 1
    · have hA : a <= 1 := Rat.le_trans hab hB
      by_cases hhalf : a <= (1/2 : Rat)
      · have hbhalf : (1/2 : Rat) <= 1-a := by grind
        have hleft : 1-a <= b := by grind
        have ht := hf.increasingHalf (1-a) b hbhalf hleft hB
        have h0 : 0 <= 1-a := by grind
        have hm := hf.bin_mono a (1-a) a 1 ha h0 (Rat.le_refl) (by grind)
        have h1 : a+(1-a)=1 := by grind
        simp [debt, trunc, hA, hB, bin, hf.one]
        unfold bin at hm
        rw [h1,hf.one] at hm
        grind
      · have ht1 := hf.increasingHalf (1/2) a (by grind) (by grind) hA
        have ht2 := hf.increasingHalf (1/2) b (by grind) (by grind) hB
        have hm := hf.bin_mono (1/2) (1/2) a 1 (by grind) (by grind) (by grind) (by grind)
        unfold bin at hm
        have he : (1/2 : Rat)+(1/2)=1 := by grind
        rw [he,hf.one] at hm
        simp [debt, trunc, hA, hB, bin, hf.one]; grind
    · by_cases hA : a <= 1
      · have t := hf.large (a+1) (by grind)
        simp [debt, trunc, hA, hB, bin, hf.one]; grind
      · simp [debt, trunc, hA, hB, Rat.add_zero]
        exact hf.bin_nonneg a 1 ha (by grind)
  · by_cases hB : b <= 1
    · have hA : a <= 1 := Rat.le_trans hab hB
      by_cases hhalf : a <= (1/2 : Rat)
      · have hbhalf : (1/2 : Rat) <= 1-a := by grind
        have hleft : 1-a <= b := by grind
        have ht := hf.increasingHalf (1-a) b hbhalf hleft hB
        have h0 : 0 <= 1-a := by grind
        have hm := hf.bin_mono (1-a) a b 1 h0 ha hleft hA
        have h1 : (1-a)+a=1 := by grind
        unfold bin at hm
        rw [h1,hf.one] at hm
        simp [debt, trunc, hA, hB, bin, hf.one]; grind
      · have ht1 := hf.increasingHalf (1/2) a (by grind) (by grind) hA
        have ht2 := hf.increasingHalf (1/2) b (by grind) (by grind) hB
        have hm := hf.bin_mono (1/2) (1/2) b 1 (by grind) (by grind) (by grind) (by grind)
        unfold bin at hm
        have he : (1/2 : Rat)+(1/2)=1 := by grind
        rw [he,hf.one] at hm
        simp [debt, trunc, hA, hB, bin, hf.one]; grind
    · by_cases hA : a <= 1
      · have t := hf.large (a+1) (by grind)
        have hm := hf.bin_mono a 1 b 1 ha (by grind) hab (Rat.le_refl)
        simp [debt, trunc, hA, hB, bin, hf.one] at *
        grind
      · simp [debt, trunc, hA, hB, Rat.add_zero]
        exact hf.bin_nonneg b 1 hb (by grind)

 theorem central_cover (f : Rat -> Rat) (hf : Shape f) (a b : Rat)
    (ha : 0 <= a) (hb : 0 <= b) (hsum : 1 <= a+b) :
    let D := debt f a + debt f b
    D*D <= bin f a 1 * bin f b 1 := by
  by_cases h : a <= b
  · exact central_ordered f hf a b ha h hsum
  · have hba : b <= a := by grind
    have hs : 1 <= b+a := by grind
    have ht := central_ordered f hf b a hb hba hs
    dsimp at ht ⊢
    rw [Rat.add_comm (debt f a) (debt f b), Rat.mul_comm (bin f a 1) (bin f b 1)]
    exact ht

#print axioms entropy_cons
#print axioms bin_symm
#print axioms prefix_step
#print axioms prefix_bound
#print axioms debt_nonneg
#print axioms mul_cover
#print axioms central_ordered
#print axioms central_cover
end TwoRowEntropy99
