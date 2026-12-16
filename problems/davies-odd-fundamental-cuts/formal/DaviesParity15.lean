import Lean

/-! Generic parity algebra and finite local gadget facts for odd fundamental cuts.
The classical eight-flow theorem and graph-theoretic gadget construction are
proved/cited in the accompanying manuscript, not assumed as Lean axioms. -/
namespace DaviesParity15

def xorSum (l : List Nat) : Nat := l.foldr (· ^^^ ·) 0

theorem xor_even_counts (l : List Nat) (h : ∀ a : Nat, l.count a % 2 = 0) : xorSum l = 0 := by
  cases hl : l with
  | nil => rfl
  | cons a t =>
    rw [hl] at h
    have hp := h a
    rw [List.count_cons] at hp
    simp at hp
    have htpos : 0 < t.count a := by omega
    have hamem : a ∈ t := List.count_pos_iff.mp htpos
    have hrem : ∀ b : Nat, (t.erase a).count b % 2 = 0 := by
      intro b
      by_cases he : b = a
      · subst b
        rw [List.count_erase_self]
        omega
      · rw [List.count_erase_of_ne he]
        have hb := h b
        rw [List.count_cons] at hb
        have hab : (a == b) = false := by simp [Ne.symm he]
        simp [hab] at hb
        exact hb
    have ih := xor_even_counts (t.erase a) hrem
    have hperm := List.perm_cons_erase hamem
    have hx : xorSum t = xorSum (a :: t.erase a) := by
      unfold xorSum
      apply hperm.foldr_eq'
      intro x _ y _ z
      rw [← Nat.xor_assoc, ← Nat.xor_assoc, Nat.xor_comm y x]
    unfold xorSum at *
    rw [List.foldr_cons, hx, List.foldr_cons, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor, ih]
termination_by l.length
decreasing_by
  rw [hl]
  simp
  have hh := List.length_erase_le (a:=a) (l:=t)
  omega

theorem nonzero_xor_odd_color (l : List Nat) (h : xorSum l ≠ 0) :
    ∃ a : Nat, a ∈ l ∧ l.count a % 2 = 1 := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  apply xor_even_counts
  intro a
  by_cases hm : a ∈ l
  · have hn1 : l.count a % 2 ≠ 1 := by
      intro h1
      exact hn ⟨a, hm, h1⟩
    omega
  · have h0 : l.count a = 0 := by
      exact Nat.eq_zero_of_not_pos (fun hp => hm (List.count_pos_iff.mp hp))
    simp [h0]

/-- The actual seven-color conclusion from one nonzero binary flow cut sum. -/
theorem seven_color_cut (l : List Nat) (hrange : ∀ a ∈ l, 1 ≤ a ∧ a ≤ 7)
    (f : Nat) (hf : f ≠ 0) (hcut : xorSum l = f) :
    ∃ a : Nat, 1 ≤ a ∧ a ≤ 7 ∧ l.count a % 2 = 1 := by
  have h : xorSum l ≠ 0 := by simpa [hcut] using hf
  obtain ⟨a,ha,ho⟩ := nonzero_xor_odd_color l h
  obtain ⟨h1,h7⟩ := hrange a ha
  exact ⟨a,h1,h7,ho⟩

-- Unit-vector color names and nonzero even parity labels for k=3.
def unit (c : Fin 3) : Nat := 2 ^ c.val
def pair (c : Fin 3) : Nat := 7 ^^^ unit c

/-- At each cubic cluster, nonzero even parity and flow conservation force three distinct labels. -/
theorem three_pairs_distinct : ∀ a b c : Fin 3,
    ((pair a ^^^ pair b) ^^^ pair c = 0) ↔ (a ≠ b ∧ b ≠ c ∧ c ≠ a) := by decide

/-- Detached ports can realize every nonzero even pair as the difference of two colors. -/
theorem detached_port : ∀ a : Fin 3, ∃ b c : Fin 3, b ≠ c ∧ unit b ^^^ unit c = pair a := by decide

/-- Two intervening buffer vertices can join arbitrary endpoint colors. -/
theorem two_buffers : ∀ a b : Fin 3, ∃ c : Fin 3, c ≠ a ∧ c ≠ b := by decide

/-- A core port with equal adjacent colors sends its nonzero link label to the star. -/
theorem core_port : ∀ a b : Fin 3, (unit a ^^^ unit a) ^^^ pair b = pair b ∧ pair b ≠ 0 := by decide

/-- Different consecutive colors at a buffer produce a nonzero tree-star label. -/
theorem buffer_nonzero : ∀ a b : Fin 3, a ≠ b → unit a ^^^ unit b ≠ 0 := by decide

end DaviesParity15
#print axioms DaviesParity15.xor_even_counts
#print axioms DaviesParity15.nonzero_xor_odd_color
#print axioms DaviesParity15.seven_color_cut
#print axioms DaviesParity15.three_pairs_distinct
#print axioms DaviesParity15.detached_port
#print axioms DaviesParity15.two_buffers
#print axioms DaviesParity15.core_port
#print axioms DaviesParity15.buffer_nonzero
