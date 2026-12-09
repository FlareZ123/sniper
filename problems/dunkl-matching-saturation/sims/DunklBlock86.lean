import Lean

namespace DunklBlock86

def p (a b : Int) : Int := a-b

theorem swap_one (u v a : Int) : p v a - p u a = -p u v := by
  unfold p
  grind

theorem swap_pair (u v : Int) : p v u - p u v = -2 * p u v := by
  unfold p
  grind

theorem swap_two (u v a b : Int) :
    p v a * p u b - p u a * p v b = - (p u v * p a b) := by
  unfold p
  grind

theorem omission_exchange (u v : Int) : p u v = u-v := rfl

-- Algebra behind the efficiency bounds for tight-neighborhood covers.
theorem efficiency_small_factor (a b d : Int) :
    (d+1-a)*(a+b-d)-b = (d-a)*(b-(d+1-a)) := by
  grind

theorem efficiency_monotone_a (a b x d : Int) :
    x*(a+b-d) - a*(x+b-d) = (x-a)*(b-d) := by
  grind

theorem efficiency_monotone_b (x b y d : Int) :
    y*(x+b-d) - b*(x+y-d) = (y-b)*(x-d) := by
  grind

theorem large_cut_gap (x y L d : Int) :
    x*y-L*(x+y-(2*d+1)) = (x-L)*(y-L)+L*(2*d+1-L) := by
  grind

def coverCap (d : Nat) : Nat :=
  if d = 1 then 2 else if d = 2 then 4 else if d = 3 then 6 else 10

-- Finite arithmetic certificates; exact Nat operations, no native_decide.
theorem cap_check (d : Fin 5) (c : Fin 7) :
    1 <= d.val -> 1 <= c.val -> c.val <= d.val+2 ->
    (c.val+d.val)*(c.val+d.val-1) <= 2 * coverCap d.val * c.val := by
  revert d c
  decide

theorem small_q_check (d : Fin 5) (q : Fin 16) :
    1 <= d.val -> 2*d.val+2 <= q.val -> q.val <= 3*d.val+3 ->
    2 * coverCap d.val * (q.val-(2*d.val+1)) <
      q.val * (q.val - min (d.val+1) (q.val-d.val-2)) := by
  revert d q
  decide

theorem l_check (d : Fin 5) :
    1 <= d.val -> (d.val+1)*(d.val+1)/4 <= d.val+2 := by
  revert d
  decide

end DunklBlock86

#print axioms DunklBlock86.swap_one
#print axioms DunklBlock86.swap_pair
#print axioms DunklBlock86.swap_two
#print axioms DunklBlock86.efficiency_small_factor
#print axioms DunklBlock86.efficiency_monotone_a
#print axioms DunklBlock86.efficiency_monotone_b
#print axioms DunklBlock86.large_cut_gap
#print axioms DunklBlock86.cap_check
#print axioms DunklBlock86.small_q_check
#print axioms DunklBlock86.l_check
