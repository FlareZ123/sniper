import Std.Tactic

namespace HeterogeneousMotif32

-- Two distinct linear competitors each have at least k-1 vertices outside f
-- and overlap in at most one vertex.
theorem pair_outside_budget (k a b common : Nat)
    (ha : k-1 <= a) (hb : k-1 <= b) (hc : common <= 1) :
    2*k-3 <= a+b-common := by omega

-- Backward paths from d root edges in a conflict graph of degree at most B.
theorem path_budget (B d : Nat) (p : Nat -> Nat)
    (h0 : p 0 <= d) (hs : forall r, p (r+1) <= p r * B) :
    forall r, p r <= d * B^r := by
  intro r
  induction r with
  | zero => simpa using h0
  | succ r ih =>
    calc
      p (r+1) <= p r * B := hs r
      _ <= (d * B^r) * B := Nat.mul_le_mul_right B ih
      _ = d * B^(r+1) := by rw [Nat.pow_succ, Nat.mul_assoc]

-- If a potential competitor is not accepted and there is no actual blocker,
-- a second potential competitor must exist, under the causal premise.
theorem second_competitor {E : Type} (potential accepted meetsF : E -> Prop)
    (g : E) (hg : potential g) (hm : meetsF g)
    (hno : forall h, meetsF h -> Not (accepted h))
    (hcausal : forall h, potential h -> Not (accepted h) ->
       Exists fun j => Not (j = h) ∧ potential j) :
    Exists fun j => Not (j = g) ∧ potential j := by
  exact hcausal g hg (hno g hm)

-- Integer slack for the equal linear competitor count.
theorem exact_competitors (k d : Nat) (hd : 1 <= d) :
    k*(d-1)+k = k*d := by
  have h : d-1+1=d := by omega
  rw [<- Nat.mul_succ, Nat.succ_eq_add_one, h]

#print axioms pair_outside_budget
#print axioms path_budget
#print axioms second_competitor
#print axioms exact_competitors

end HeterogeneousMotif32
