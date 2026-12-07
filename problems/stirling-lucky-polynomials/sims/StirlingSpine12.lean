import Std

/-
  Agent 12: closed-excursion opportunity bound.
  The geometric hypotheses are supplied by the actual carry-spine argument:
  e is external carry, j the deleted label in original coordinates, z the
  number of zeros in the external excursion, simple is an opening at carry 1.
  A terminal competing internal edge is represented by t=1.
-/
namespace StirlingSpine12

private theorem prefix_or_first (P : Nat -> Prop) (s : Nat) :
    (∀ i < s, P i) ∨ (∃ i < s, ¬ P i ∧ ∀ a < i, P a) := by
  classical
  induction s with
  | zero => exact Or.inl (by omega)
  | succ s ih =>
    rcases ih with h | h
    · by_cases hs : P s
      · left
        intro i hi
        by_cases he : i = s
        · simpa [he] using hs
        · exact h i (by omega)
      · exact Or.inr ⟨s, by omega, hs, h⟩
    · rcases h with ⟨i, hi, hni, hp⟩
      exact Or.inr ⟨i, by omega, hni, hp⟩

-- Summing a step cost on an arbitrary contiguous interval.
private theorem telescope (e : Nat -> Nat) (c a b : Nat)
    (hab : a ≤ b) (h : ∀ i, a ≤ i -> i < b -> e (i+1) + c ≤ e i) :
    e b + c*b ≤ e a + c*a := by
  have aux : ∀ d : Nat, a+d ≤ b -> e (a+d) + c*d ≤ e a := by
    intro d
    induction d with
    | zero => simp
    | succ d ih =>
      intro hd
      have hx := ih (by omega)
      have hy := h (a+d) (by omega) (by omega)
      rw [Nat.mul_succ]
      have he : a + (d+1) = a+d+1 := by omega
      rw [he]
      omega
  have hsub := aux (b-a) (by omega)
  have he : a+(b-a) = b := by omega
  rw [he] at hsub
  have hc : c*b = c*a+c*(b-a) := by
    calc
      c*b = c*(a+(b-a)) := congrArg (fun x => c*x) he.symm
      _ = c*a+c*(b-a) := Nat.mul_add ..
  omega

/-- The arithmetic of any external-only spine, for one immutable closed block.
    `k` counts mixed opportunities; `t=1` means the block also supplies an
    internal edge at the terminal (still external-positive) state.  The bound
    is exactly floor((L+1)/2), where L is the block's maximal displacement. -/
theorem opportunity_bound
    (n L k t : Nat) (e j z : Nat -> Nat) (simple : Nat -> Prop)
    (hL : 1 ≤ L) (ht : t ≤ 1)
    (hpos : ∀ i < k, 1 ≤ e i ∧ j i ≤ n ∧ n+e i ≤ j i+L)
    (hstep : ∀ i, i+1 < k -> e (i+1)+1 ≤ e i)
    (hdouble : ∀ i, i+1 < k -> ¬ simple i -> e (i+1)+2 ≤ e i)
    (htail : t=1 -> ∀ i, i+1=k -> 2 ≤ e i)
    (htailDouble : t=1 -> ∀ i, i+1=k -> ¬ simple i -> 3 ≤ e i)
    (hdistinct : ∀ a b, a < b -> b < k -> j a ≠ j b)
    (hlength : ∀ i < k, simple i -> n+1 = j i+e i+2*z i)
    (hzeros : ∀ s < k, simple s -> ∀ i ≤ s,
      (∀ a < i, j s < j a) -> i ≤ z s) :
    2*(k+t) ≤ L+1 := by
  classical
  by_cases hk : k=0
  · omega
  have hlast : k-1 < k := by omega
  have hlastOrd : 1+t ≤ e (k-1) := by
    have hp := (hpos (k-1) hlast).1
    by_cases h : t=1
    · have := htail h (k-1) (by omega)
      omega
    · omega
  have hremaining : ∀ i < k, k+t ≤ e i+i := by
    intro i hi
    have htel := telescope e 1 i (k-1) (by omega) (by
      intro a ha hb
      exact hstep a (by omega))
    simp at htel
    omega
  rcases prefix_or_first (fun i => ¬ simple i) k with hnone | hfirst
  · have hlast2 : 1+2*t ≤ e (k-1) := by
      have hp := (hpos (k-1) hlast).1
      by_cases h : t=1
      · have := htailDouble h (k-1) (by omega) (hnone (k-1) hlast)
        omega
      · omega
    have htel := telescope e 2 0 (k-1) (by omega) (by
      intro a ha hb
      exact hdouble a (by omega) (hnone a (by omega)))
    have hp := hpos 0 (by omega)
    omega
  · rcases hfirst with ⟨s, hs, hss, hbefore⟩
    have hsimp : simple s := by exact Classical.byContradiction hss
    have hlen := hlength s hs hsimp
    have hrem := hremaining s hs
    have hp := hpos s hs
    rcases prefix_or_first (fun a => j s < j a) s with hall | hbad
    · have hz := hzeros s hs hsimp s (by omega) hall
      omega
    · rcases hbad with ⟨i, hi, hni, hprev⟩
      have hz := hzeros s hs hsimp i (by omega) hprev
      have hneq := hdistinct i s hi hs
      have hlt : j i < j s := by omega
      have htel := telescope e 2 i s (by omega) (by
        intro a ha hb
        exact hdouble a (by omega) (hbefore a hb))
      have hpi := hpos i (by omega)
      omega

/-- A closed block of length l charges at least its half-length in distinct
    nonzero labels. The preceding theorem thus injects the *number* of
    opportunities into the block's positive-deletion budget. -/
theorem block_charge (l k t r : Nat)
    (h : 2*(k+t) ≤ l) (hr : l ≤ 2*r) : k+t ≤ r := by omega

/-- The closed blocks are disjoint at the terminal spine state. -/
theorem sum_charge (xs : List (Nat × Nat))
    (h : ∀ a ∈ xs, a.1 ≤ a.2) :
    (xs.map Prod.fst).sum ≤ (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (by intro b hb; exact h b (by simp [hb]))
    simp only [List.map_cons, List.sum_cons]
    omega

def fact : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

private theorem sum_bound (xs : List Nat) (B : Nat)
    (h : ∀ a ∈ xs, a ≤ B) : xs.sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (by intro b hb; exact h b (by simp [hb]))
    simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

/-- All internal-only branches consume one unit of the positive defect. -/
theorem internal_factorial_step (m : Nat) (xs : List Nat)
    (hlen : xs.length ≤ m+1)
    (h : ∀ a ∈ xs, a ≤ fact m) : xs.sum ≤ fact (m+1) := by
  have hsum := sum_bound xs (fact m) h
  have hm := Nat.mul_le_mul_right (fact m) hlen
  simp only [fact]
  omega

/-- Summing all side branches of the external spine and its final e=0 tail.
    Each side branch has defect m and the original spine has defect m+1. -/
theorem spine_factorial_step (m tail : Nat) (xs : List Nat)
    (hlen : xs.length ≤ m+1)
    (h : ∀ a ∈ xs, a ≤ fact (m+1))
    (htail : tail ≤ fact (m+1)) : xs.sum+tail ≤ fact (m+2) := by
  have hsum := sum_bound xs (fact (m+1)) h
  have hm := Nat.mul_le_mul_right (fact (m+1)) hlen
  calc
    xs.sum + tail ≤ (m+1)*fact (m+1)+fact (m+1) := by omega
    _ = fact (m+2) := by
      change (m+1)*fact (m+1)+fact (m+1) = ((m+1)+1)*fact (m+1)
      simpa only [Nat.one_mul] using (Nat.add_mul (m+1) 1 (fact (m+1))).symm

#print axioms opportunity_bound
#print axioms block_charge
#print axioms sum_charge
#print axioms internal_factorial_step
#print axioms spine_factorial_step
end StirlingSpine12
