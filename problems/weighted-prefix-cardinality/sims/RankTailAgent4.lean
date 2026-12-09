import Std

namespace RankTailAgent4

-- A tail inventory: high-denomination greedy removal leaves a remainder
-- strictly below the next denomination; equality of residues bounds low removal.
theorem residueBound (actual demand modulus : Nat)
    (ha : actual < modulus)
    (hc : actual % modulus = demand % modulus) : actual ≤ demand := by
  have h := Nat.mod_le demand modulus
  rw [Nat.mod_eq_of_lt ha] at hc
  omega

-- The rank-tail dominance update, including the branch with no high survivor.
theorem massStep (oldActual oldVirtual prevActual prevVirtual removedActual
    removedVirtual totalActual newActual newVirtual : Int)
    (h₁ : oldVirtual ≤ oldActual) (h₂ : prevVirtual ≤ prevActual)
    (hv : newVirtual = oldVirtual + 2 * prevVirtual - removedVirtual)
    (hbranch : (newActual = oldActual + 2 * prevActual - removedActual ∧
      removedActual ≤ removedVirtual) ∨ (newActual = totalActual ∧ newVirtual ≤ totalActual)) :
    newVirtual ≤ newActual := by
  rcases hbranch with ⟨h, hle⟩ | ⟨h, hle⟩ <;> omega

-- Once all lower virtual inventories have vanished, total rank capacity bounds
-- the future source count.  Combining with the dominance invariant at an
-- exhausted actual rank forces this entire future count to vanish.
theorem saturation (virtual future : Int) (hfuture : 0 ≤ future)
    (hcap : future ≤ virtual) (hdom : virtual ≤ 0) :
    virtual = 0 ∧ future = 0 := by omega

-- Scalar coefficient of 1/(1-3z), and of the shifted kernel.
def geom (n t : Nat) : Int := if t ≤ n then (3 : Int) ^ (n-t) else 0

theorem geomNonneg (n t : Nat) : 0 ≤ geom n t := by
  unfold geom
  split <;> simp [Int.pow_nonneg]

theorem geomMonotone (n a b : Nat) (hab : a ≤ b) : geom n b ≤ geom n a := by
  unfold geom
  split <;> split
  · rename_i hb ha
    have he : n-a = (n-b)+(b-a) := by omega
    rw [he, Int.pow_add]
    have hp : (1 : Int) ≤ 3 ^ (b-a) := by
      induction (b-a) with
      | zero => simp
      | succ k ih => rw [Int.pow_succ]; omega
    have hn : 0 ≤ (3 : Int) ^ (n-b) := Int.pow_nonneg (by decide)
    simpa using Int.mul_le_mul_of_nonneg_left hp hn
  · omega
  · exact Int.pow_nonneg (by decide)
  · omega

-- K1 with the full-ray compensation z/(1-z), and each intermediate kernel.
-- Baseline numerator is (1-3z)+z²-z^t+z^(t+1).
theorem compensatedKernel (n t : Nat) (ht : 2 ≤ t) :
    0 ≤ (if n = 0 then 1 else 0) + geom n 2 - geom n t + geom n (t+1) := by
  have h := geomMonotone n 2 t ht
  have h' := geomNonneg n (t+1)
  split <;> omega

-- K_last: (1-z)^2/(1-3z).
theorem lastKernel (n : Nat) : 0 ≤ geom n 0 - 2*geom n 1 + geom n 2 := by
  cases n with
  | zero => decide
  | succ n =>
    cases n with
    | zero => decide
    | succ n =>
      simp only [geom, Nat.zero_le, Nat.succ_le_succ_iff, ↓reduceIte]
      have h₁ : n+1+1-0 = n+2 := by omega
      have h₂ : n+1+1-1 = n+1 := by omega
      have h₃ : n+1+1-2 = n := by omega
      -- normalize the successor numerals before rewriting powers
      change 0 ≤ (3:Int)^(n+2) - 2*(3:Int)^(n+1) + (3:Int)^n
      rw [Int.pow_succ, Int.pow_succ]
      have h := Int.pow_nonneg (n := (3:Int)) (m := n) (by decide)
      omega

-- K_extra: (1-z)/(1-3z).
theorem extraKernel (n : Nat) : 0 ≤ geom n 0 - geom n 1 := by
  have h := geomMonotone n 0 1 (by decide)
  omega

-- The pure-a rescue collision is literal, with independent arbitrary b tails.
def aRun (n : Nat) : List Bool := List.replicate n true
def bRun (n : Nat) : List Bool := List.replicate n false

theorem rescueCollision (r i j d s u v : Nat) (hs : s ≤ i) (hu : u ≤ j) :
    (bRun d ++ aRun r ++ bRun i ++ aRun 1 ++ bRun u) ++
      bRun (j-u) ++ aRun r ++ bRun v =
    bRun d ++ aRun r ++ bRun (i-s) ++
      (bRun s ++ aRun 1 ++ bRun j ++ aRun r ++ bRun v) := by
  have hi : i-s+s=i := by omega
  have hj : u+(j-u)=j := by omega
  simp only [List.append_assoc, bRun, aRun]
  rw [← List.append_assoc (List.replicate (i-s) false) (List.replicate s false), List.replicate_append_replicate, hi]
  rw [← List.append_assoc (List.replicate u false) (List.replicate (j-u) false), List.replicate_append_replicate, hj]

#print axioms residueBound
#print axioms massStep
#print axioms saturation
#print axioms geomMonotone
#print axioms compensatedKernel
#print axioms lastKernel
#print axioms extraKernel
#print axioms rescueCollision

end RankTailAgent4
