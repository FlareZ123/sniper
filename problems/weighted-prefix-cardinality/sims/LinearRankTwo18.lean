import Std

namespace LinearRankTwo18

/-- A descending divisor chain can pay any integral target divisible by every
    denomination, as long as total mass suffices. In the application, all
    high-rank coins divide one rank-two unit. -/
theorem exact_prefix_divisor_chain (xs : List Nat) (w : Nat)
    (hp : ∀ a ∈ xs, 0 < a)
    (hc : xs.Pairwise (fun a b => b ∣ a))
    (hd : ∀ a ∈ xs, a ∣ w)
    (hs : w ≤ xs.sum) :
    ∃ ys zs : List Nat, xs = ys ++ zs ∧ ys.sum = w := by
  induction xs generalizing w with
  | nil =>
    simp at hs
    subst w
    exact ⟨[], [], rfl, rfl⟩
  | cons a xs ih =>
    by_cases hw : w = 0
    · subst w
      exact ⟨[], a :: xs, rfl, rfl⟩
    · have ha : 0 < a := hp a (by simp)
      have had : a ∣ w := hd a (by simp)
      have hle : a ≤ w := Nat.le_of_dvd (Nat.pos_of_ne_zero hw) had
      have hpair := List.pairwise_cons.mp hc
      have htaild : ∀ b ∈ xs, b ∣ (w-a) := by
        intro b hb
        exact Nat.dvd_sub (hd b (by simp [hb])) (hpair.1 b hb)
      have htails : w-a ≤ xs.sum := by
        simp at hs
        omega
      obtain ⟨ys,zs,hcat,hsm⟩ := ih (w-a)
        (fun b hb => hp b (by simp [hb])) hpair.2 htaild htails
      refine ⟨a :: ys,zs,?_,?_⟩
      · simp [hcat]
      · simp [hsm]
        omega

/-- Minimal low-denomination mass in quarter-units. The remaining high-rank
    target is integral; if any low mass is spent, fewer than two whole
    quarter-units can remain among the high-rank coins. -/
def lowSpend (w u : Nat) : Nat := 2 * ((w-u+1)/2)

theorem low_spend_feasible (w u a z : Nat)
    (hz : z ≤ 1) (ht : w ≤ u + 2*a + 4*z)
    (hpar : w % 2 = 0 ∨ 1 ≤ u) :
    lowSpend w u ≤ 2*a+4*z ∧ lowSpend w u ≤ w ∧
      w-lowSpend w u ≤ u ∧
      (0 < lowSpend w u → u-(w-lowSpend w u) ≤ 1) := by
  unfold lowSpend
  omega

theorem low_spend_minimal (w u t : Nat)
    (ht : t % 2 = 0) (hw : t ≤ w) (hu : w-t ≤ u) :
    lowSpend w u ≤ t := by
  unfold lowSpend
  omega

/-- Spend the pure coin first when at least four units of low-rank weight
    are required. The exact low stock has all even sums if a rank-one coin
    accompanies the pure coin. -/
def pureSpend (z t : Nat) : Nat := if 1 ≤ z ∧ 4 ≤ t then 1 else 0
def oneSpend (z t : Nat) : Nat := (t-4*pureSpend z t)/2

theorem low_coin_selection (a z t : Nat)
    (hz : z ≤ 1) (ht : t % 2 = 0) (hcap : t ≤ 2*a+4*z)
    (ha : z = 1 → 1 ≤ a) :
    pureSpend z t ≤ z ∧ oneSpend z t ≤ a ∧
      4*pureSpend z t+2*oneSpend z t=t := by
  unfold oneSpend pureSpend
  split <;> omega

/-- Expansion of a surviving pure axis creates a fresh rank-one coin.
    Starting with at least one rank-one free root, the specified priority
    keeps one whenever the pure axis survives the payment. -/
theorem axis_invariant (a t : Nat) (ha : 1 ≤ a)
    (ht : t % 2 = 0) (_hcap : t ≤ 2*(a+1)+4) :
    pureSpend 1 t = 0 → 1 ≤ a+1-oneSpend 1 t := by
  unfold oneSpend pureSpend
  split <;> omega

/-- Signed reference clipping: the number of clipped rank-one requests
    is bounded by the current negative signed defect. -/
def clip (a d : Nat) : Nat := d-(a+1)

theorem reference_clip (a d v : Nat) (h err : Int)
    (he : (a : Int) = h + err) (herr : 0 ≤ err) :
    (clip a d : Int) ≤ max 0 (v - (h+1-d)) ∧
      ((a+1-(d-clip a d) : Nat) : Int) =
        h+1-d+err+clip a d := by
  unfold clip
  omega

/-- Integer-envelope version of the scalar residual invariant. The reference
    may grow by at most two quarter-units per step. If low stock is spent,
    actual high-rank stock is below two units; otherwise low stock does
    not decrease. `D` is a nondecreasing discrepancy envelope, and `r`
    covers a reserve cut in this step. -/
theorem low_stock_step (refPrev refNow lowPrev lowNow totalNow D oldD s r : Int)
    (hs : 0 ≤ s) (hD : oldD ≤ D)
    (hprev : refPrev-lowPrev ≤ oldD+2*s+2)
    (hbase : refNow ≤ refPrev+2)
    (hscalar : refNow-totalNow ≤ D)
    (_hr : 0 ≤ r)
    (hstep : totalNow-lowNow ≤ 2+r ∨ lowPrev-r ≤ lowNow) :
    refNow-lowNow ≤ D+2*(s+1)+2+r := by
  omega

/-- If the scalar discrepancy is bounded in both directions, the low-stock
    deficit bound gives the corresponding high-stock mass envelope. -/
theorem high_stock_bound (refMass lowMass totalMass D s : Int)
    (hscalar : totalMass-refMass ≤ D)
    (hlow : refMass-lowMass ≤ D+2*s+2) :
    totalMass-lowMass ≤ 2*D+2*s+2 := by omega

/-- A discounted-birth recurrence. If births are bounded by A*(3/2)^s,
    then the full binary descendant count has a uniform O(A*2^s) bound.
    This exact scaled geometric bound avoids real-number formalization. -/
def geometricMix : Nat → Nat
  | 0 => 1
  | n+1 => 4 * geometricMix n + 3^(n+1)

theorem geometricMix_identity (n : Nat) :
    geometricMix n + 3^(n+1) = 4^(n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [geometricMix, Nat.pow_succ]
    -- geometricMix (n+1) + 3^(n+2) = 4*(geometricMix n + 3^(n+1))
    omega

/-- Exact rational pressure and norm constants used in the analytic proof,
    with denominators cleared. -/
theorem gap_constant : (544195584 : Nat) ≤ 2^30 := by decide
theorem norm_constant : (30233088000 : Nat) ≤ 2^35 := by decide

#print axioms exact_prefix_divisor_chain
#print axioms low_spend_feasible
#print axioms low_spend_minimal
#print axioms low_coin_selection
#print axioms axis_invariant
#print axioms reference_clip
#print axioms low_stock_step
#print axioms high_stock_bound
#print axioms geometricMix_identity
#print axioms gap_constant
#print axioms norm_constant

end LinearRankTwo18
