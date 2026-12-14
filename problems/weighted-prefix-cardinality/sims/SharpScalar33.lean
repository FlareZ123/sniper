import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace SharpScalar33

-- A high type is shifted by u+s a's, and the header contributes
-- u-bv a's; the number of copies is amplified by 2^(bv+s).
theorem short_shift_weight (A u s bv : Nat) (hb : bv ≤ u)
    (ha : u+s ≤ A) :
    2^(u-bv) * (2^(bv+s) * 2^(A-u-s)) = 2^A := by
  rw [← Nat.pow_add, ← Nat.pow_add]
  congr 1
  omega

theorem shifted_score (A k u s G : Nat) (hG : 3*A=2*k+G)
    (ha : u+s ≤ A) (hk : u ≤ k) (h : 6*(u+s) ≤ G) :
    6*(A-u-s) ≥ 4*(k-u)+G := by omega

theorem shifted_length (k A u s : Nat) (ha : u+s ≤ A) (hk : A ≤ k) :
    (A-u-s)+(k-A+s)=k-u := by omega

-- A late high-score leaf forces a high score at the base of its band,
-- regardless of how its earlier prefix allocation was chosen.
theorem high_event_projection (A0 Aj K j G b : Nat)
    (hj : K ≤ j) (hb : j ≤ K+b) (ha : Aj ≤ A0+(j-K))
    (hs : 3*Aj ≥ 2*j+G) : 3*A0+b ≥ 2*K+G := by omega

-- The first crossing of a mass target overshoots by at most one coin.
theorem first_crossing (before coin target cap : Nat)
    (hbefore : before < target) (hafter : target ≤ before+coin)
    (hcoin : coin ≤ cap) : target ≤ before+coin ∧ before+coin < target+cap := by
  omega

-- Uniform per-leaf mass bound, clearing a common denominator.
theorem low_mass_count (xs : List Nat) (cap : Nat)
    (h : ∀ x ∈ xs, x ≤ cap) : xs.sum ≤ xs.length*cap := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ cap := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ cap := fun y hy => h y (by simp [hy])
    specialize ih ht
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

#print axioms short_shift_weight
#print axioms shifted_score
#print axioms shifted_length
#print axioms high_event_projection
#print axioms first_crossing
#print axioms low_mass_count
end SharpScalar33
