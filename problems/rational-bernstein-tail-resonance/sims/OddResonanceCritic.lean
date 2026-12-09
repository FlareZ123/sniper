import TailVandermonde19

namespace OddResonanceCritic

-- The degree triangle at odd order 2k+1 has enough columns at every
-- width-moment stage, once each active center has at least l+1 atoms.
theorem odd_rectangle (l r g n : Nat)
    (hn : n <= 2*(l+r+1)) (hg : (l+1)*g <= n) :
    g <= 2*(r+1) := by
  by_cases h : g <= 2*(r+1)
  · exact h
  · exfalso
    have h0 : 2*(r+1)+1 <= g := by omega
    have h1 := Nat.mul_le_mul_left (l+1) h0
    have h2 : (l+1)*(2*(r+1)+1) = 2*(l+r+1)+2*l*r+(l+1) := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
      have hc : l*(2*r) = (2*l)*r := by rw [← Nat.mul_assoc, Nat.mul_comm l 2]
      omega
    omega

open Lean.Grind TailVandermonde
variable {F : Type} [Field F]

def atomCount (gs : List (Group F)) : Nat :=
  (gs.map fun g => g.2.length).sum

def cleared (gs : List (Group F)) (l : Nat) : Prop :=
  ∀ g ∈ gs, ∀ h < l, moment g.2 h = 0

omit [Field F] in
theorem size_product_le (gs : List (Group F)) (l : Nat)
    (h : ∀ g ∈ gs, l <= g.2.length) : l * gs.length <= atomCount gs := by
  induction gs with
  | nil => simp [atomCount]
  | cons g gs ih =>
    have hhead := h g (by simp)
    have htail := ih (fun g hg => h g (by simp [hg]))
    simp only [atomCount, List.map_cons, List.sum_cons, List.length_cons, Nat.mul_add, Nat.mul_one] at *
    omega

theorem cleared_implies_size (gs : List (Group F)) (l : Nat)
    (hi : ∀ g ∈ gs, g.2.Pairwise (fun a b => a.2 ≠ b.2))
    (hne : ∀ g ∈ gs, g.2 ≠ [])
    (hnz : ∀ g ∈ gs, ∀ w ∈ g.2, w.1 ≠ 0)
    (hc : cleared gs l) : (l+1)*gs.length <= atomCount gs := by
  apply size_product_le
  intro g hg
  by_cases hh : l+1 <= g.2.length
  · exact hh
  · exfalso
    have hv := vandermonde_zero g.2 (hi g hg) (fun j hj => hc g hg j (by omega))
    obtain ⟨w, hw⟩ := List.exists_mem_of_ne_nil g.2 (hne g hg)
    exact hnz g hg w hw (hv w hw)

-- Exact field-level grouped theorem. The mixed-moment hypothesis is the
-- null-cone extraction from the vanished homogeneous polynomials; it only
-- assumes lower width layers have been cleared, not all mixed moments at once.
theorem odd_co_centered (gs : List (Group F)) (k : Nat)
    (hd : gs.Pairwise (fun a b => a.1 ≠ b.1))
    (hi : ∀ g ∈ gs, g.2.Pairwise (fun a b => a.2 ≠ b.2))
    (hne : ∀ g ∈ gs, g.2 ≠ [])
    (hnz : ∀ g ∈ gs, ∀ w ∈ g.2, w.1 ≠ 0)
    (hn : atomCount gs <= 2*k+2)
    (hmixed : ∀ l, l <= k -> cleared gs l -> ∀ j < gs.length,
      2*l+j <= 2*k+1 -> mixedMoment gs l j = 0) :
    gs.length <= 1 := by
  have haux : ∀ l, l <= k+1 -> cleared gs l := by
    intro l
    induction l with
    | zero => intro _ g hg j hj; omega
    | succ l ih =>
      intro hl
      have hlk : l <= k := by omega
      have hc := ih (by omega)
      have hp := cleared_implies_size gs l hi hne hnz hc
      have hn' : atomCount gs <= 2*(l+(k-l)+1) := by omega
      have hr := odd_rectangle l (k-l) gs.length (atomCount gs) hn' hp
      have hz := group_moment_zero gs l hd (fun j hj => hmixed l hlk hc j hj (by omega))
      intro g hg j hj
      by_cases he : j = l
      · subst j; exact hz g hg
      · exact hc g hg j (by omega)
  have hlast : (k+2)*gs.length <= atomCount gs := by
    simpa [Nat.add_assoc] using cleared_implies_size gs (k+1) hi hne hnz (haux (k+1) (by omega))
  by_cases hg : gs.length <= 1
  · exact hg
  · exfalso
    have hmul := Nat.mul_le_mul_left (k+2) (show 2 <= gs.length by omega)
    omega

-- Exact odd threshold: membership alone can require fewer atoms than
-- unbounded quotient. The latter is excluded through K+1 = 2k+2.
theorem odd_threshold (k n : Nat) (h : n > 2*k+2) :
    n >= 2*k+3 := by omega

#print axioms odd_rectangle
#print axioms size_product_le
#print axioms cleared_implies_size
#print axioms odd_co_centered
#print axioms odd_threshold

end OddResonanceCritic
