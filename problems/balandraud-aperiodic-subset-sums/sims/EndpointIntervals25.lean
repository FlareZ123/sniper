import Std
namespace EndpointIntervals25

-- The cyclic endpoint I, M=2N+1, R=[a,a+s-1].
-- These are scalar obligations of the analytic interval proof, not a
-- formalization of arbitrary finite sets or the additive structure theorems.
theorem near_origin (s N a b : Int)
    (hs : 5 <= s) (hN : 5*s-4 <= N)
    (ha : 2 <= a) (has : a <= s) (hb : b = a+s-1) :
    a <= s /\ 2*a <= b+1 /\ 2*b <= N /\
    2*s+2 <= 2*b /\ (2*b = 2*s+2 <-> a = 2) := by omega

theorem far_origin_fold_disjoint (s N a b : Int)
    (hs : 5 <= s) (hN : 5*s-4 <= N)
    (hb : b=a+s-1) (hL : 2*N+1-2*b <= s-1) :
    2*N+1-2*a < a := by omega

theorem crossing_fold (s N a b : Int)
    (hs : 5 <= s) (hN : 5*s-4 <= N)
    (hb : b=a+s-1) (ha : 2*a <= N) (hc : N+1 <= 2*b) :
    s <= 2*a /\ s <= 2*N+1-2*b /\ s <= N-b := by omega

theorem far_origin_strict (s : Int) (hs : 5 <= s) :
    2*s+2 < (s-1)+s+(s-1) := by omega

theorem endpoint_I_size (s N : Nat) (hs : 7 <= s)
    (hN : 2*N=(s+1)*(s+1)) : 5*s-4 <= N := by
  have h : 7*s <= s*s := Nat.mul_le_mul_right s hs
  have h2 : (s+1)*(s+1)=s*s+2*s+1 := by
    simp [Nat.mul_add, Nat.mul_comm, Nat.add_assoc]
    omega
  by_cases hs9 : 9 <= s
  · have h9 : 9*s <= s*s := Nat.mul_le_mul_right s hs9
    omega
  · have hs7 : s=7 \/ s=8 := by omega
    rcases hs7 with h7|h8 <;> subst s <;> omega

-- Odd endpoint II only needs k>=15; no 12k scale for the index-three circle.
theorem endpoint_II_quarter_arc (k : Nat) (hk : 15 <= k) :
    4*(4*k-4) < k*k+k+1 := by
  have h : 15*k <= k*k := Nat.mul_le_mul_right k hk
  omega

theorem endpoint_II_index_three (k h : Nat) (hk : 15 <= k)
    (hh : 3*h=k*k+k+1) : 4*k < h /\ 2*(k+1) < h := by
  have h : 15*k <= k*k := Nat.mul_le_mul_right k hk
  omega

theorem endpoint_II_lengths (r b k : Nat) (hb : 1 <= b)
    (hk : k=r+b) :
    2*max (2*r+1) b-1 <= 4*k-3 /\
    (2*r+1+b-1)+(2*b-1) <= 3*k-1 := by omega

theorem endpoint_II_atom_conditions (k : Nat) (hk : 15 <= k) :
    (4*k+3)+2 <= k*k+k+1 /\
    (2*k+1)+10 < k*k+k+1 /\
    2*k+1 >= 29 /\ 2*k+1 > 9 := by
  have h : 15*k <= k*k := Nat.mul_le_mul_right k hk
  omega

#print axioms near_origin
#print axioms far_origin_fold_disjoint
#print axioms crossing_fold
#print axioms far_origin_strict
#print axioms endpoint_I_size
#print axioms endpoint_II_quarter_arc
#print axioms endpoint_II_index_three
#print axioms endpoint_II_lengths
#print axioms endpoint_II_atom_conditions
end EndpointIntervals25
