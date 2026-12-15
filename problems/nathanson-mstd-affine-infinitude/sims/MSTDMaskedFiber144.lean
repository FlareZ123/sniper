import Std

namespace MaskedFiber144

-- A sum outside Q-Q cannot use two compatible mask memberships.
theorem mask_cover (Q Z : Int -> Prop) (hQ : forall u v, Q u -> Q v -> Z (u-v))
    (x y : Int) (hz : Not (Z (x+y))) :
    ((Not (Q x) /\ Not (Q (-x))) \/ (Not (Q y) /\ Not (Q (-y)))) \/
    ((Not (Q x) /\ Not (Q y)) \/ (Not (Q (-x)) /\ Not (Q (-y)))) := by
  have h1 : Not (Q x /\ Q (-y)) := by
    intro h
    apply hz
    have H := hQ x (-y) h.1 h.2
    rw [show x - (-y) = x+y by omega] at H
    exact H
  have h2 : Not (Q y /\ Q (-x)) := by
    intro h
    apply hz
    have H := hQ y (-x) h.1 h.2
    rw [show y - (-x) = x+y by omega] at H
    exact H
  classical
  grind

-- Positive and negative reflected layers charge precisely the uncovered XOR.
theorem pair_penalty (a b r : Prop) :
    (((r \/ a \/ b) /\ Not (r \/ a)) \/ ((r \/ a \/ b) /\ Not (r \/ b))) <->
    Not r /\ ((a /\ Not b) \/ (b /\ Not a)) := by
  classical
  grind

theorem charges_disjoint (a b r : Prop) :
    Not (((r \/ a \/ b) /\ Not (r \/ a)) /\ ((r \/ a \/ b) /\ Not (r \/ b))) := by
  grind

-- e is the asymmetric population, b the double-missing part, x,y the two single parts.
theorem mask_count (e b x y c : Int)
    (_he : 0 <= e) (hb : 0 <= b) (hx : 0 <= x) (hy : 0 <= y)
    (hxe : x <= e) (hye : y <= e)
    (hc : 2*c <= 2*e*b + x*(x+1) + y*(y+1)) :
    2*c <= (e+1)*(2*b+x+y) := by
  have hx' := Int.mul_le_mul_of_nonneg_left (show x+1 <= e+1 by omega) hx
  have hy' := Int.mul_le_mul_of_nonneg_left (show y+1 <= e+1 by omega) hy
  have hb' := Int.mul_le_mul_of_nonneg_right (show e <= e+1 by omega) (show 0 <= 2*b by omega)
  simp only [Int.mul_add, Int.add_mul, Int.mul_one, Int.one_mul, Int.mul_comm, Int.mul_left_comm] at *
  omega

-- Summing the local inequalities 2c <= (e+1)m_i yields this aggregate premise.
theorem population_bound (e l c M : Int) (he : 0 <= e) (hc : 0 < c)
    (hM : M < c) (hagg : 2*l*c <= (e+1)*M) : 2*l <= e := by
  by_cases hn : 2*l <= e
  · exact hn
  have h : e+1 <= 2*l := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right h (show 0 <= c by omega)
  have h2 := Int.mul_lt_mul_of_pos_left hM (show 0 < e+1 by omega)
  omega

-- On the critical interval, a simple factorization replaces a quadratic optimization.
theorem interval_bound (e l : Int) (h1 : 2*l <= e) (h2 : e <= 4*l-2)
    (hl : 1 <= l) : e*(e+1) <= l*(5*e-4*l) := by
  have h3 := Int.mul_le_mul_of_nonneg_right (show 2 <= 4*l-e by omega) (show 0 <= e-l by omega)
  grind

-- l singleton antipodal pairs, one further shared p-point antipodal pair.
theorem shared_budget (e l p k : Int) (hl : 1 <= l) (hp : 1 <= p)
    (he : 2*l <= e) (hk : e+2*l+2*p <= k)
    (hstrict : 2*l*(2*e-p) < e*(e+1)) : 6*l+1 <= k := by
  by_cases hn : 6*l+1 <= k
  · exact hn
  have he2 : e <= 4*l-2 := by omega
  have h1 := interval_bound e l he he2 hl
  have h2 : 5*e-4*l <= 2*(2*e-p) := by omega
  have h3 := Int.mul_le_mul_of_nonneg_left h2 (show 0 <= l by omega)
  grind

theorem book_budget (r e p k : Int) (hr : 1 <= r) (hp : 1 <= p)
    (he : 4*r <= e) (hk : e+4*r+2*p <= k)
    (hstrict : 4*r*(2*e-p) < e*(e+1)) : 12*r+1 <= k := by
  have H := shared_budget e (2*r) p k (by omega) hp (by omega) (by omega) (by
    grind)
  omega

#print axioms mask_cover
#print axioms pair_penalty
#print axioms charges_disjoint
#print axioms mask_count
#print axioms population_bound
#print axioms interval_bound
#print axioms shared_budget
#print axioms book_budget
end MaskedFiber144
