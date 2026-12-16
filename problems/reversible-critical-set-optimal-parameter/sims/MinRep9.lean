import Std

-- Exact local update and stability calculations for the reduction.
def staysOne (deg threshold selected : Nat) : Prop := deg - selected < threshold

theorem label_iff (t a p gates : Nat) (ha : a = t + 1)
    (hp : p ≤ t) (hg : gates = 0 ∨ gates = a) :
    staysOne (2*a+t) a (a+p+gates) ↔ gates = a := by
  unfold staysOne
  omega

theorem label_outside (a p gates : Nat) : a ≤ a+p+gates := by omega

theorem constraint_outside_impossible (m : Nat) (hm : 2 ≤ m) : ¬ m ≤ 1 := by omega

theorem constraint_stable_iff (m p : Nat) (_hm : 2 ≤ m) (hp : p ≤ m) :
    staysOne (m+1) m (1+p) ↔ 1 ≤ p := by
  unfold staysOne
  omega

theorem positive_leaf_forced (p : Nat) (hp : p ≤ 1) : ¬ 2 ≤ p := by omega

theorem one_threshold_stability (d c : Nat) (hc : c ≤ d) :
    staysOne d 1 c ↔ c = d := by
  unfold staysOne
  omega

theorem transfer (L B s tau R alpha : Nat)
    (hbase : B + 3*s ≤ L+1) (htau : 1 ≤ tau)
    (hcost : (L+1)*R ≤ alpha*(B+3*s+(L+1)*tau)) :
    (L+1)*R ≤ 2*alpha*((L+1)*tau) := by
  have h : L+1 ≤ (L+1)*tau := by
    simpa using Nat.mul_le_mul_left (L+1) htau
  have h' : B+3*s+(L+1)*tau ≤ 2*((L+1)*tau) := by omega
  calc
    (L+1)*R ≤ alpha*(B+3*s+(L+1)*tau) := hcost
    _ ≤ alpha*(2*((L+1)*tau)) := Nat.mul_le_mul_left _ h'
    _ = 2*alpha*((L+1)*tau) := by ac_rfl

#print axioms label_iff
#print axioms label_outside
#print axioms constraint_outside_impossible
#print axioms constraint_stable_iff
#print axioms positive_leaf_forced
#print axioms one_threshold_stability
#print axioms transfer
