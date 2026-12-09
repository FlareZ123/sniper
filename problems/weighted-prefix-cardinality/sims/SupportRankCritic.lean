import Std

namespace SupportRankCritic

/-- The number of occupied levels at or after the first possible odd target,
    already processed through depth k. -/
def budget (m : Nat) (W : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => budget m W k + if m ≤ k+1 ∧ W (k+1) ≠ 0 then 1 else 0

theorem budget_le (m : Nat) (W : Nat → Nat) (k : Nat) :
    budget m W k ≤ k+1-m := by
  induction k with
  | zero => simp [budget]
  | succ k ih =>
    simp only [budget]
    split <;> omega

theorem power_dvd_of_le {i j : Nat} (h : i ≤ j) : 2^i ∣ 2^j := by
  refine ⟨2^(j-i), ?_⟩
  rw [← Nat.pow_add, Nat.add_sub_of_le h]

/-- An abstract trace of dyadic greedy feasibility; the state is the minimum
    available exponent, with a dummy zero state after the residual is empty.
    Index k means the transition to depth k+1. -/
def run (step : Nat → Nat → Option Nat) : Nat → Option Nat
  | 0 => some 0
  | k+1 => (run step k).bind (step k)

/-- Conditional only on the already established one-step greedy facts:
    divisibility suffices under the mass bound; the minimum rises at most one,
    does not rise at zero demand, and stays zero under even demand.
    All steps of a rank-divisible profile succeed. -/
theorem rank_feasible (m : Nat) (W : Nat → Nat)
    (step : Nat → Nat → Option Nat)
    (hstep : ∀ k L, 2^L ∣ W (k+1) → ∃ L', step k L = some L')
    (hrise : ∀ k L L', step k L = some L' → L' ≤ L+1)
    (hgap : ∀ k L L', step k L = some L' → W (k+1) = 0 → L' ≤ L)
    (heven : ∀ k L', step k 0 = some L' → 2 ∣ W (k+1) → L'=0)
    (hbefore : ∀ k, k+1 < m → 2 ∣ W (k+1))
    (hprofile : ∀ k, 2^(budget m W k) ∣ W (k+1)) :
    ∀ k, ∃ L, run step k = some L ∧ L ≤ budget m W k := by
  intro k
  induction k with
  | zero => exact ⟨0,rfl,by simp [budget]⟩
  | succ k ih =>
    obtain ⟨L, hrun, hL⟩ := ih
    have hd : 2^L ∣ W (k+1) := Nat.dvd_trans (power_dvd_of_le hL) (hprofile k)
    obtain ⟨L', hs⟩ := hstep k L hd
    refine ⟨L', ?_, ?_⟩
    · simp [run, hrun, hs]
    · by_cases hm : k+1 < m
      · have hb := budget_le m W k
        have h0 : L=0 := by omega
        subst L
        have h0' := heven k L' hs (hbefore k hm)
        omega
      · by_cases hw : W (k+1) = 0
        · have hb := hgap k L L' hs hw
          simp [budget, hw]
          omega
        · have hb := hrise k L L' hs
          simp [budget, show m ≤ k+1 by omega, hw]
          omega

/-- A literal binary profile (true = a, false = b). -/
def aCount : List Bool → Nat
  | [] => 0
  | x::xs => (if x then 1 else 0) + aCount xs

def bCount : List Bool → Nat
  | [] => 0
  | x::xs => (if x then 0 else 1) + bCount xs

theorem counts_length (w : List Bool) : aCount w + bCount w = w.length := by
  induction w with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [aCount,bCount] <;> omega

def profile (C : List (List Bool)) (k : Nat) : Nat :=
  (C.filter (fun w => w.length == k)).foldl (fun s w => s + 2^(aCount w)) 0

theorem fold_dvd (l : List (List Bool)) (d s : Nat)
    (hs : d ∣ s) (h : ∀ w ∈ l, d ∣ 2^(aCount w)) :
    d ∣ l.foldl (fun a w => a + 2^(aCount w)) s := by
  induction l generalizing s with
  | nil => exact hs
  | cons w ws ih =>
    simp only [List.foldl_cons]
    apply ih
    · exact Nat.dvd_add hs (h w (by simp))
    · intro v hv; exact h v (by simp [hv])

theorem profile_bounded_b (C : List (List Bool)) (m k : Nat)
    (hb : ∀ w ∈ C, w.length = k → bCount w ≤ m) :
    2^(k-m) ∣ profile C k := by
  unfold profile
  apply fold_dvd _ _ _ (Nat.dvd_zero _)
  intro w hw
  have hw' := List.mem_filter.mp hw
  have hl : w.length = k := by simpa using hw'.2
  have hbc := hb w hw'.1 hl
  have hc := counts_length w
  exact power_dvd_of_le (by omega)

theorem bounded_b_rank_condition (C : List (List Bool)) (m : Nat)
    (hb : ∀ w ∈ C, bCount w ≤ m) :
    ∀ k, 2^(budget m (profile C) k) ∣ profile C (k+1) := by
  intro k
  exact Nat.dvd_trans (power_dvd_of_le (budget_le m (profile C) k))
    (profile_bounded_b C m (k+1) (fun w hw _ => hb w hw))

#print axioms budget_le
#print axioms rank_feasible
#print axioms profile_bounded_b
#print axioms bounded_b_rank_condition

end SupportRankCritic
