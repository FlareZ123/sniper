import Std
namespace BeattyZeroSupport118

-- A nonnegative numerical-semigroup representation follows from the
-- standard modular choice of a, once the conductor bound is reached.
theorem semigroup_conductor (p q n a k : Int)
    (hp : 0 < p) (hq : 0 < q) (_ha : 0 <= a) (haq : a <= q-1)
    (hn : (p-1)*(q-1) <= n) (he : n-a*p=q*k) : 0 <= k := by
  have h := Int.mul_le_mul_of_nonneg_right haq (show 0 <= p by omega)
  by_cases hk : 0 <= k
  · exact hk
  · have hk' : k <= -1 := by omega
    have h' := Int.mul_le_mul_of_nonneg_left hk' (show 0 <= q by omega)
    grind

-- The two sign-product / constant witnesses give a uniform cutoff.
theorem sign_product_box (u h : Rat) (hu : 0 <= u) (hh : 0 <= h) :
    let c := 1/2-u-h
    c <= 1/2+u-h ∧ 1/2+u-h <= 1-c ∧
    c <= 1/2+u+h ∧ 1/2+u+h <= 1-c := by
  dsimp
  grind

theorem sign_product_bound (u h : Rat) :
    1/4-h/2 <= max u (1/2-u-h) := by
  rw [Rat.max_def]
  split <;> grind

-- Complementary integer-grid distances at a peak of the odd-pair law.
theorem two_linear_peak (a b s : Rat) :
    min (a-s) (s+b) <= (a+b)/2 := by
  rw [Rat.min_def]
  split <;> grind

theorem two_linear_peak_attain (a b : Rat) :
    min (a-(a-b)/2) ((a-b)/2+b) = (a+b)/2 := by
  have h1 : a-(a-b)/2 = (a+b)/2 := by grind
  have h2 : (a-b)/2+b = (a+b)/2 := by grind
  rw [h1,h2,Rat.min_def]
  split <;> grind

-- Write T0=(p+q-1)/(2pq), delta=(q-p+1)/(2q).
theorem peak_identity (p q T delta : Rat) (hq : 0 < q)
    (hT : 2*p*q*T=p+q-1) (hd : 2*q*delta=q-p+1) : p*T+delta=1 := by
  have he : (2*q)*(p*T+delta) = (2*q)*1 := by grind
  have hq' : 2*q ≠ 0 := by grind
  grind

theorem peak_round_identity (p q T delta : Rat) (_hp : 0 < p)
    (hT : 2*p*q*T=p+q-1) (hd : 2*q*delta=q-p+1) :
    p*(q*T)=q*delta+(p-1) := by grind

-- At a zero-residue peak the complementary adjacent cell is just as far.
theorem opposite_grid (p q T delta : Rat)
    (h : p*T+delta=1) : q*(p*T)=q*(1-delta) := by grind

-- A gap of at least one-half of an inverse pq from all other peaks.
theorem other_peak_gap (a b bmax gap : Rat) (h : b+2*gap <= bmax) :
    (a+b)/2 <= (a+bmax)/2-gap := by grind

-- Uniform bound for all odd two-prime supports, attained in the lower-bound
-- arithmetic at p=3,q=5. This is the cross-multiplied 4/15 inequality.
theorem odd_pair_floor (p q : Int) (hp : 3 <= p) (hq : 5 <= q) :
    8*p*q <= 15*(p-1)*(q-1) := by
  have hm := Int.mul_nonneg (show 0 <= p-3 by omega) (show 0 <= q-5 by omega)
  grind

-- The radical-divisible universal bound is 1/6 at smallest odd prime 3.
theorem radical_floor (p : Int) (hp : 3 <= p) : 4*p <= 6*(p-1) := by omega

-- Density thresholds for {2,3} are exact rational scalar values.
theorem density_cutoffs : (1:Rat)/4 = 1/4 ∧ (5:Rat)/24 = 5/24 ∧
    (1:Rat)/6 = 1/6 ∧ (24:Rat)/5 < 6 ∧ (4:Rat)<24/5 := by grind

#print axioms semigroup_conductor
#print axioms sign_product_box
#print axioms sign_product_bound
#print axioms two_linear_peak
#print axioms two_linear_peak_attain
#print axioms peak_identity
#print axioms peak_round_identity
#print axioms opposite_grid
#print axioms other_peak_gap
#print axioms odd_pair_floor
#print axioms radical_floor
#print axioms density_cutoffs
end BeattyZeroSupport118
