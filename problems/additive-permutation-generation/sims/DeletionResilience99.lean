import Std

namespace DeletionResilience99

-- All bounds are integer, with doubled centered starts u=2i+d.
theorem opposite_raw (r d u v : Int)
    (hr : 0 ≤ r) (hd : 0 ≤ d)
    (hu : -2*r+d ≤ u ∧ u ≤ 2*r-d)
    (hv : -2*r+d ≤ v ∧ v ≤ 2*r-d)
    (hopp : u ≥ 0 ∧ v ≤ 0 ∨ u ≤ 0 ∧ v ≥ 0) :
    -2*r ≤ u+v ∧ u+v ≤ 2*r := by omega

theorem adjacent_half_budgets (r t p m : Int)
    (hr : r ≥ 3*t+1) (hp : p ≥ r-2*t)
    (hm : m ≥ r-2*t) (hs : p+m ≥ 2*r-2*t) :
    p > t ∧ m > t ∧ (p > 2*t ∨ m > 2*t) := by omega

theorem raw_count (r d i : Int)
    (hi : -r ≤ i ∧ i ≤ r-d) (hd : 1 ≤ d ∧ d ≤ r) :
    2*r+1-d-max 0 (-i-d)-max 0 i ≥ r+1 := by
  omega

theorem bad_start_far (r t d i : Int)
    (ht : 0 ≤ t) (hr : r ≥ 3*t+1) (hd : 2 ≤ d ∧ d ≤ t+1)
    (hi : -r ≤ i ∧ i ≤ r-d)
    (hcap : 2*r+1-d-max 0 (-i-d)-max 0 i ≤ 4*t) :
    2*i+d > r ∨ 2*i+d < -r := by omega

theorem bad_edge_opposite (r u v : Int)
    (hr : 0 ≤ r)
    (hu : u > r ∨ u < -r) (hv : v > r ∨ v < -r)
    (he : -2*r ≤ u+v ∧ u+v ≤ 2*r) :
    u > r ∧ v < -r ∨ u < -r ∧ v > r := by omega

theorem split_good_count (r t d valid bad : Int)
    (ht : 0 ≤ t) (hr : r ≥ 3*t+1) (hd : 2 ≤ d ∧ d ≤ t+1)
    (hv : valid ≥ 2*r+1-d-2*t) (hb : bad ≤ t) :
    valid-bad > 2*t := by omega

theorem positive_neighbor (r t raw : Int)
    (hr : r ≥ 3*t+1) (hraw : raw ≥ r+1) : raw-3*t ≥ 2 := by omega

-- In the counterexample every retained odd coordinate is far from zero.
def oddOffset (x : Int) : Int := if x % 2 = 0 then 0 else if x > 0 then 1 else -1

theorem parity_obstruction_relations (t a b c : Int)
    (ht : 0 ≤ t)
    (ha : -2*t-1 ≤ a ∧ a ≤ 2*t+1)
    (hb : -2*t-1 ≤ b ∧ b ≤ 2*t+1)
    (hc : -2*t-1 ≤ c ∧ c ≤ 2*t+1)
    (hA : a % 2 ≠ 0 → a ≥ t+1 ∨ a ≤ -t-1)
    (hB : b % 2 ≠ 0 → b ≥ t+1 ∨ b ≤ -t-1)
    (hC : c % 2 ≠ 0 → c ≥ t+1 ∨ c ≤ -t-1)
    (hs : a+b+c=0) : oddOffset a+oddOffset b+oddOffset c=0 := by
  unfold oddOffset
  by_cases ea : a % 2 = 0 <;> by_cases eb : b % 2 = 0 <;> by_cases ec : c % 2 = 0
  all_goals by_cases pa : a > 0 <;> by_cases pb : b > 0 <;> by_cases pc : c > 0
  all_goals simp [ea,eb,ec,pa,pb,pc] <;> omega

theorem parity_nonaffine (t alpha w : Int) (ht : t ≥ 2) (he : t % 2 = 0)
    (h0 : oddOffset 0 = alpha) (h2 : oddOffset 2 = alpha+2*w)
    (h1 : oddOffset (t+1) = alpha+(t+1)*w) : False := by
  have hw : w=0 := by simp [oddOffset] at h0 h2; omega
  have ho : (t+1)%2 ≠ 0 := by omega
  have hp : t+1 > 0 := by omega
  simp [oddOffset,ho,hp,hw] at h1
  simp [oddOffset] at h0
  omega

#print axioms opposite_raw
#print axioms adjacent_half_budgets
#print axioms raw_count
#print axioms bad_start_far
#print axioms bad_edge_opposite
#print axioms split_good_count
#print axioms positive_neighbor
#print axioms parity_obstruction_relations
#print axioms parity_nonaffine

end DeletionResilience99
