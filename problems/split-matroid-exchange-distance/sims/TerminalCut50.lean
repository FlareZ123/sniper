import Std

/-! Small kernel-checked combinatorial lemmas for the literal cut and
terminal-saturation restrictions. The graph-to-matroid bridge is in the paper. -/
namespace TerminalCut50

def mag (x : Int) : Int := if x < 0 then -x else x

def cancel (x y : Int) : Int := if x = y ∧ x ≠ 0 then 1 else 0

theorem sign_cancel (x y : Int) (hx : -1 ≤ x ∧ x ≤ 1)
    (hy : -1 ≤ y ∧ y ≤ 1) :
    mag (x-y) = mag x + mag y - 2 * cancel x y := by
  have h1 : x = -1 ∨ x = 0 ∨ x = 1 := by omega
  have h2 : y = -1 ∨ y = 0 ∨ y = 1 := by omega
  rcases h1 with h | h | h <;> rcases h2 with k | k | k <;> subst x <;> subst y <;> decide

theorem sign_cancel_sum (xs : List (Int × Int))
    (h : ∀ p ∈ xs, -1 ≤ p.1 ∧ p.1 ≤ 1 ∧ -1 ≤ p.2 ∧ p.2 ≤ 1) :
    (xs.map (fun p => mag (p.1-p.2))).sum =
      (xs.map (fun p => mag p.1 + mag p.2)).sum -
      2 * (xs.map (fun p => cancel p.1 p.2)).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have htail : ∀ q ∈ xs, -1 ≤ q.1 ∧ q.1 ≤ 1 ∧ -1 ≤ q.2 ∧ q.2 ≤ 1 := by
      intro q hq
      exact h q (by simp [hq])
    have hs := sign_cancel p.1 p.2 ⟨hp.1,hp.2.1⟩ ⟨hp.2.2.1,hp.2.2.2⟩
    simp only [List.map_cons, List.sum_cons]
    rw [hs,ih htail]
    omega

structure Packing (α : Type) where
  bad : α → α → α → Prop
  sym12 : ∀ a b c, bad a b c → bad b a c
  sym23 : ∀ a b c, bad a b c → bad a c b
  distinct : ∀ a b c, bad a b c → a ≠ b ∧ a ≠ c ∧ b ≠ c
  pairUnique : ∀ a b c d, bad a b c → bad a b d → c = d

variable {α : Type} (P : Packing α)

theorem terminal_neighbor (v y c a f : α)
    (hterm : P.bad v y c) (hreject : P.bad v y f)
    (haf : a ≠ f) (hsecond : f = c → P.bad v y a) : False := by
  have hfc := P.pairUnique v y f c hreject hterm
  have hac := P.pairUnique v y a c (hsecond hfc) hterm
  exact haf (hac.trans hfc.symm)

theorem parallel_blocker (u z r s : α) (hrs : r ≠ s)
    (h1 : P.bad u z r) (h2 : P.bad u z s) : False :=
  hrs (P.pairUnique u z r s h1 h2)

theorem singleton_first (r s x f : α) (hxf : x ≠ f)
    (hf : P.bad r s f) : ¬ P.bad r s x := by
  intro hx
  exact hxf (P.pairUnique r s x f hx hf)

theorem second_choice (x r b c : α) (hbc : b ≠ c) :
    ¬ (P.bad x r b ∧ P.bad x r c) := by
  intro h
  exact hbc (P.pairUnique x r b c h.1 h.2)

theorem shared_terminal (x y a b : α) (h1 : P.bad x y a)
    (h2 : P.bad x y b) : a = b := P.pairUnique x y a b h1 h2

#print axioms sign_cancel
#print axioms sign_cancel_sum
#print axioms terminal_neighbor
#print axioms parallel_blocker
#print axioms singleton_first
#print axioms second_choice
#print axioms shared_terminal
end TerminalCut50
