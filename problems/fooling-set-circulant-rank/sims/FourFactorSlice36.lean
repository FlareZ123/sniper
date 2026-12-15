import Lean

namespace FourFactorSlice36

-- A nonendpoint unweighted gap is enough in the central chamber.
theorem nonendpoint_payment (P Q a b alpha beta : Int)
    (ha : P <= a) (hb : 0 <= beta) (hw : beta <= alpha) (hD : P+Q-2 <= beta)
    (hs : P+Q+1 <= a+b) :
    alpha*a+beta*b+1 >= (alpha+1)*P+(beta+1)*Q-1 := by
  have h1 := Int.mul_nonneg (show 0 <= alpha-beta by omega) (show 0 <= a-P by omega)
  have h2 := Int.mul_nonneg hb (show 0 <= a+b-P-Q-1 by omega)
  grind

-- A strict expansion gap also pays the entire mean deficit.
theorem expansion_payment (P Q a b alpha beta : Int)
    (hb : 0 <= beta) (ha : a <= P) (hw : alpha <= Q*beta)
    (hD : P+Q-2 <= beta) (hs : Q*(P+1)+1 <= Q*a+b) :
    alpha*a+beta*b+1 >= (alpha+1)*P+(beta+1)*Q-1 := by
  have h1 := Int.mul_nonneg (show 0 <= Q*beta-alpha by omega) (show 0 <= P-a by omega)
  have h2 := Int.mul_nonneg hb (show 0 <= Q*a+b-Q*(P+1)-1 by omega)
  grind

-- Reversed unweighted endpoints never beat the central partition.
theorem reverse_endpoint (P Q alpha beta : Int)
    (hP : P <= Q) (hw : beta <= alpha) :
    (alpha+1)*Q+(beta+1)*P-1 >= (alpha+1)*P+(beta+1)*Q-1 := by
  have h1 := Int.mul_nonneg (show 0 <= alpha-beta by omega) (show 0 <= Q-P by omega)
  grind

-- An odd conductor orbit (with the outer orbit duplicated) pays a lost mean.
theorem conductor_payment (q u : Int) (hq : 3 <= q) (hu : 1 <= u) :
    2*((q-1)*u-1) >= q*u-1 := by
  have h1 := Int.mul_nonneg (show 0 <= q-3 by omega) (show 0 <= u by omega)
  have h2 := Int.mul_nonneg (show 0 <= q-2 by omega) (show 0 <= u-1 by omega)
  grind

-- A new higher P conductor costs enough beyond an old low projection.
theorem higher_conductor_ge5 (p u k : Int)
    (hp : 5 <= p) (hu : 1 <= u) (hk : k <= u) :
    2*((p-1)*u-k) >= p*u := by
  have h1 := Int.mul_nonneg (show 0 <= p-4 by omega) (show 0 <= u by omega)
  grind

theorem higher_conductor_3 (u k : Int) (hu : 1 <= u) (hk : k <= u) :
    4*(2*u-k) >= 3*u := by omega

-- The strict central gap is even (at least two), and pays a low cutoff.
theorem transition_gap (delta c k : Int)
    (hd : 2 <= delta) (hc : 1 <= c) (hk : k-1 <= 2*(c-1)) :
    delta*(c-1) >= k-1 := by
  have h1 := Int.mul_nonneg (show 0 <= delta-2 by omega) (show 0 <= c-1 by omega)
  grind

-- Additive grouped restriction: high-high mean product with paid cutoffs.
theorem mean_product (P Q K h E : Int)
    (hP : K <= P) (hQ : h <= Q) (hE : K+h-2 <= E) :
    (P-K+1)*(Q-h+1)+E >= P+Q-1 := by
  have h1 := Int.mul_nonneg (show 0 <= P-K by omega) (show 0 <= Q-h by omega)
  grind

-- If the lower cutoff is unchanged, the remaining high-high rectangle pays it.
theorem mean_product_low (P Q k h E : Int)
    (hk : 1 <= k) (hP : 3*k <= P) (hh : h < Q) (hE : h-1 <= E) :
    (P-k+1)*(Q-h+1)+E >= P+Q-1 := by
  have h1 := Int.mul_nonneg (show 0 <= P-k by omega) (show 0 <= Q-h-1 by omega)
  grind

-- If the Q cutoff is full, its surplus pays the unchanged low P cutoff too.
theorem mean_full_q (q u k : Int)
    (hq : 3 <= q) (hu : 1 <= u) (hk : 3*k <= q*u) :
    2*((q-1)*u-1) >= q*u+k-2 := by
  have h1 := Int.mul_nonneg (show 0 <= q-3 by omega) (show 0 <= u by omega)
  grind

-- Source-to-image loss for both outer cuts.
theorem cut_payment (P Q X Y k h W E F R : Int)
    (hw : (X-k+1)*P+(Y-h+1)*Q-1 <= W)
    (he : P*(k-1) <= E) (hf : Q*(h-1) <= F) (hr : W+E+F <= R) :
    X*P+Y*Q-1 <= R := by grind

-- The raw mixed top block excludes itself under a simple size condition.
theorem full_pair (P Q X Y F G : Int)
    (_hP : 0 <= P) (hQ : 0 <= Q) (hXY : Y <= X)
    (hX : 0 <= X) (hY : 2*(P+Q) <= Y)
    (hFG : X*Y <= 2*F*G) : X*P+Y*Q-1 <= F*G := by
  have h1 := Int.mul_nonneg hX (show 0 <= Y-2*(P+Q) by omega)
  have h2 := Int.mul_nonneg hQ (show 0 <= X-Y by omega)
  grind

end FourFactorSlice36

#print axioms FourFactorSlice36.nonendpoint_payment
#print axioms FourFactorSlice36.expansion_payment
#print axioms FourFactorSlice36.reverse_endpoint
#print axioms FourFactorSlice36.conductor_payment
#print axioms FourFactorSlice36.higher_conductor_ge5
#print axioms FourFactorSlice36.higher_conductor_3
#print axioms FourFactorSlice36.transition_gap
#print axioms FourFactorSlice36.mean_product
#print axioms FourFactorSlice36.mean_product_low
#print axioms FourFactorSlice36.mean_full_q
#print axioms FourFactorSlice36.cut_payment
#print axioms FourFactorSlice36.full_pair
