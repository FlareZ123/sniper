import Std

namespace Overlap66

/-- The extra multiplicities of independent coordinates on two overlapping
identification diagonals are either one triple or two doubles.  The following
arithmetic lemmas certify the moves and the pigeonhole hypotheses used in the
support-collapse proof. -/
theorem tripleTransfer (a b : Nat) (ha : 3 <= a) (hb : 1 <= b) :
    (a-3)+3 = a ∧ (a-3)+2 = a-1 ∧ (b-1)+2 = b+1 ∧
    a-1+b+1 = a+b := by omega

theorem disjointTransfer (a b : Nat) (ha : 4 <= a) (hb : 1 <= b) :
    (a-4)+3+1 = a ∧
    (a-4)+1+2 = a-1 ∧ (b-1)+2 = b+1 ∧
    a-1+b+1 = a+b := by omega

theorem doubleMove (b : Nat) (hb : 2 <= b) :
    (3-3)+1 = 1 ∧ (b-2)+2+2 = b+2 ∧
    4 <= b+2 ∧ 1+(b+2)=3+b := by omega

theorem tripleBridge : (3-2, 2+2) = (1,4) ∧ (1+1, 4-1) = (2,3) := by decide

/-- A list of counts bounded above by two has at most twice its length in mass. -/
theorem sum_le_two (xs : List Nat) (h : ∀ x ∈ xs, x <= 2) :
    xs.sum <= 2*xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons]
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    omega

theorem existsHeavyOrTriple (xs : List Nat) (h : 2*xs.length < xs.sum) :
    ∃ x ∈ xs, 3 <= x := by
  apply Classical.byContradiction
  intro hn
  have hb : ∀ x ∈ xs, x <= 2 := by
    intro x hx
    apply Classical.byContradiction
    intro hc
    exact hn ⟨x,hx,by omega⟩
  have := sum_le_two xs hb
  omega

/-- If all counts are positive, the distinguished triple is the sole repeated
label, and the others have multiplicity one, mass is support size plus two. -/
theorem soleTriple (xs : List Nat) (h : ∀ x ∈ xs, x = 1) :
    (3::xs).sum = (3::xs).length + 2 := by
  have aux : ∀ ys : List Nat, (∀ x ∈ ys, x = 1) → ys.sum = ys.length := by
    intro ys
    induction ys with
    | nil => simp
    | cons y ys ih =>
      intro hys
      have hy := hys y (by simp)
      have ht := ih (fun z hz => hys z (by simp [hz]))
      simp [hy,ht]
      omega
  simp [aux xs h]
  omega

/-- At n >= 2k+1, there is room for arbitrary singleton ordering even when
three special variables are reserved for two distinct repeated labels. -/
theorem reserveOrdinary (n k l : Nat) (hk : 2 <= k) (hn : 2*k+1 <= n)
    (hl : l+2 <= k) : l <= n-5 := by omega

theorem reservePromotion (n k l : Nat) (hk : 2 <= k) (hn : 2*k+1 <= n)
    (hl : l+1 <= k) : l-1 <= n-5 := by omega

theorem concentratedMass (n s l a : Nat) (_hs : 1 <= s) (hl : l < s)
    (hn : 2*s+1 <= n) (hm : a+2*(s-1-l)+l = n) :
    l+3 <= a := by omega

/-- After each singleton promotion the donor remains above the threshold
until the last promotion; the final concentrated count is at least three. -/
theorem promotionBudget (a l t : Nat) (ha : l+3 <= a) (ht : t < l) :
    4 <= a-t ∧ 3 <= a-(t+1) := by omega

/-- Bound obtained by applying the pattern stability bound r-1 and Frasnay's
reassembling estimate max(3,1+s0), for r=k-1 >=3. -/
theorem arityBound (k r s0 s1 n : Nat) (hr : 3 <= r) (hk : k=r+1)
    (h0 : s0 <= r-1) (h1 : s1 <= max 3 (1+s0)) (hn : 2*k+1 <= n) :
    r+s1+2 <= n := by omega

#print axioms tripleTransfer
#print axioms disjointTransfer
#print axioms doubleMove
#print axioms tripleBridge
#print axioms sum_le_two
#print axioms existsHeavyOrTriple
#print axioms soleTriple
#print axioms reserveOrdinary
#print axioms reservePromotion
#print axioms concentratedMass
#print axioms promotionBudget
#print axioms arityBound
end Overlap66
