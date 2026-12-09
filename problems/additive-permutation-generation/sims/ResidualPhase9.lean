import Std

namespace ResidualPhase9

-- A difference start i lies in [-r,r-d]. The raw compatible starts j
-- lie in the same interval and must satisfy -r <= -i-j-d <= r.
def leftLoss (d i : Int) : Int := max 0 (-i-d)
def rightLoss (i : Int) : Int := max 0 i

def commonCount (r d i k : Int) : Int :=
  2*r+1-d - max (leftLoss d i) (leftLoss d k)
    - max (rightLoss i) (rightLoss k)

theorem compatible_iff (r d i j : Int) (hd : 0 <= d) :
    (-r <= j ∧ j <= r-d ∧ -r <= -i-j-d ∧ -i-j-d <= r) ↔
    (-r+leftLoss d i <= j ∧ j <= r-d-rightLoss i) := by
  unfold leftLoss rightLoss
  omega

theorem common_interval_iff (r d i k j : Int) (hd : 0 <= d) :
    ((-r <= j ∧ j <= r-d ∧ -r <= -i-j-d ∧ -i-j-d <= r) ∧
      (-r <= j ∧ j <= r-d ∧ -r <= -k-j-d ∧ -k-j-d <= r)) ↔
    (-r+max (leftLoss d i) (leftLoss d k) <= j ∧
      j <= r-d-max (rightLoss i) (rightLoss k)) := by
  rw [compatible_iff r d i j hd, compatible_iff r d k j hd]
  omega

theorem same_negative (r d i k : Int)
    (hd : 0 <= d) (hdr : d <= r)
    (hi : -r <= i ∧ i <= r-d) (hk : -r <= k ∧ k <= r-d)
    (hsi : 2*i+d <= 0) (hsk : 2*k+d <= 0) :
    r+1 <= commonCount r d i k := by
  unfold commonCount leftLoss rightLoss
  omega

theorem same_positive (r d i k : Int)
    (hd : 0 <= d) (hdr : d <= r)
    (hi : -r <= i ∧ i <= r-d) (hk : -r <= k ∧ k <= r-d)
    (hsi : 0 <= 2*i+d) (hsk : 0 <= 2*k+d) :
    r+1 <= commonCount r d i k := by
  unfold commonCount leftLoss rightLoss
  omega

theorem opposite_close (r d i k : Int)
    (hd : 0 <= d) (hdr : d <= r)
    (hsi : 2*i+d <= 0) (hsk : 0 <= 2*k+d)
    (hgap : k-i <= r-d) :
    r+1 <= commonCount r d i k := by
  unfold commonCount leftLoss rightLoss
  omega

theorem single_neighbor_budget (r t raw missing : Int)
    (ht : 0 <= t) (h : 4*t <= r)
    (hraw : r+1 <= raw) (hm : missing <= 3*t) :
    t+1 <= raw-missing := by omega

theorem common_neighbor_budget (r t raw missing : Int)
    (h : 4*t <= r) (hraw : r+1 <= raw) (hm : missing <= 4*t) :
    1 <= raw-missing := by omega

theorem adjacent_bridge (r t i k : Int)
    (ht : 0 <= t) (hr : 1 <= r) (h : 4*t <= r)
    (hi : i <= -1) (hk : 0 <= k) (hgap : k-i <= 2*t+1) :
    r+1 <= commonCount r 1 i k := by
  unfold commonCount leftLoss rightLoss
  omega

theorem induction_range (r t d : Int)
    (hr : 1 <= r) (ht : 0 <= t) (h : 4*t <= r)
    (hd : 2 <= d ∧ d <= t+1) : d <= r := by omega

-- h is an integer lower margin; the inequalities are the scaled
-- versions of m <= n/4+eta*n/2, t <= n/8-eta*n, L <= eta*n/2.
theorem central_core_bridge (n r m t L h : Int)
    (hn : n = 2*r+1) (hh : 1 <= h)
    (hm : 4*m <= n+2*h) (ht : 8*t <= n-8*h)
    (hL : 2*L <= h) : 2*L+2*t <= r-m := by omega

theorem robust_neighbor_margin (n r t h : Int)
    (hn : n = 2*r+1) (ht : 8*t <= n-8*h) :
    4*h <= r+1-4*t := by omega

theorem many_pair_starts (n m t : Int)
    (hm : 16*m <= 5*n) (ht : 8*t <= n) :
    16*(n-m-2*t) >= 7*n := by omega

theorem many_triple_starts (n m t : Int)
    (hm : 16*m <= 5*n) (ht : 8*t <= n) :
    16*(n-m-3*t) >= 5*n := by omega

theorem adjacent_blocks_short (n m q h : Int)
    (hh : 16 <= h) (hq : 8*q < n+8) (hm : n+2*h < 4*m+4) :
    2*q-1 <= m := by omega

#print axioms compatible_iff
#print axioms common_interval_iff
#print axioms same_negative
#print axioms same_positive
#print axioms opposite_close
#print axioms single_neighbor_budget
#print axioms common_neighbor_budget
#print axioms adjacent_bridge
#print axioms induction_range
#print axioms central_core_bridge
#print axioms robust_neighbor_margin
#print axioms many_pair_starts
#print axioms many_triple_starts
#print axioms adjacent_blocks_short

end ResidualPhase9
