import Std

namespace AcyclicTemperature104

abbrev Board := List Nat
abbrev Coloring := Nat → Bool
abbrev Arc := Nat → Nat → Bool

def survives (arc : Arc) (v x : Nat) : Bool := (x != v) && !(arc v x)
def move (arc : Arc) (v : Nat) (a : Board) : Board := a.filter (survives arc v)

def Inv (col : Coloring) (a b : Board) : Prop :=
  (∀ v, v ∈ a → col v = true → v ∈ b) ∧
  (∀ v, v ∈ b → col v = false → v ∈ a)

theorem mem_move {arc : Arc} {v x : Nat} {a : Board} :
    x ∈ move arc v a ↔ x ∈ a ∧ survives arc v x = true := by
  exact List.mem_filter

theorem self_deleted (arc : Arc) (v : Nat) : survives arc v v = false := by
  simp [survives]

theorem filter_shorter {p : Nat → Bool} {v : Nat} {a : Board}
    (hv : v ∈ a) (hp : p v = false) : (a.filter p).length < a.length := by
  induction a with
  | nil => simp at hv
  | cons x xs ih =>
    simp only [List.mem_cons] at hv
    rcases hv with heq | hm
    · subst x
      simp [hp]
      have h := List.length_filter_le p xs
      omega
    · have h := ih hm
      cases hpx : p x
      · simp [hpx]
        have hl := List.length_filter_le p xs
        omega
      · simp [hpx]
        exact ⟨v, hm, hp⟩

theorem move_shorter {arc : Arc} {v : Nat} {a : Board} (hv : v ∈ a) :
    (move arc v a).length < a.length :=
  filter_shorter hv (self_deleted arc v)

theorem moves_commute (arc : Arc) (v w : Nat) (a : Board) :
    move arc v (move arc w a) = move arc w (move arc v a) := by
  simp only [move, List.filter_filter]
  congr 1
  funext x
  exact Bool.and_comm _ _

theorem inv_after_paired_move {arc : Arc} {col : Coloring} {a b : Board}
    (h : Inv col a b) (v : Nat) : Inv col (move arc v a) (move arc v b) := by
  constructor
  · intro x hx hc
    obtain ⟨ha, hp⟩ := mem_move.mp hx
    exact mem_move.mpr ⟨h.1 x ha hc, hp⟩
  · intro x hx hc
    obtain ⟨hb, hp⟩ := mem_move.mp hx
    exact mem_move.mpr ⟨h.2 x hb hc, hp⟩

-- A finite certificate of a same-label second-player reply strategy in A+(-B).
-- The first argument is played with the original colors; the second is reversed.
-- Each possible Left move admits the indicated legal Right reply, then recurses.
inductive CopyWin (arc : Arc) (col : Coloring) : Board → Board → Prop where
  | step {a b : Board}
    (legalA : ∀ v, v ∈ a → col v = true → v ∈ b)
    (legalB : ∀ v, v ∈ b → col v = false → v ∈ a)
    (fromA : ∀ v, v ∈ a → col v = true → CopyWin arc col (move arc v a) (move arc v b))
    (fromB : ∀ v, v ∈ b → col v = false → CopyWin arc col (move arc v a) (move arc v b)) :
    CopyWin arc col a b

theorem copycat (arc : Arc) (col : Coloring) (a b : Board)
    (h : Inv col a b) : CopyWin arc col a b := by
  have aux : ∀ n : Nat, ∀ a b : Board, a.length + b.length = n →
      Inv col a b → CopyWin arc col a b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a b hn hh
      apply CopyWin.step hh.1 hh.2
      · intro v ha hc
        have hb := hh.1 v ha hc
        refine ih ((move arc v a).length + (move arc v b).length) ?_
          (move arc v a) (move arc v b) rfl (inv_after_paired_move hh v)
        have h1 := move_shorter (arc := arc) ha
        have h2 := move_shorter (arc := arc) hb
        omega
      · intro v hb hc
        have ha := hh.2 v hb hc
        refine ih ((move arc v a).length + (move arc v b).length) ?_
          (move arc v a) (move arc v b) rfl (inv_after_paired_move hh v)
        have h1 := move_shorter (arc := arc) ha
        have h2 := move_shorter (arc := arc) hb
        omega
  exact aux _ a b rfl h

-- The coefficient arithmetic in the b-ary root-influence comparison.
-- The corresponding ordered-game inequality is obtained by adding copies of
-- the nonnegative game D_(h-2), not by assuming game values are integers.
theorem branching_budget (b : Nat) (hb : 4 ≤ b) : b ≤ 2 * (b-2) := by omega

theorem residual_budget (b : Nat) (hb : 4 ≤ b) (prev older loss : Nat)
    (hg : (b-2)*older ≤ prev) (hl : loss ≤ b*older) : loss ≤ 2*prev := by
  calc
    loss ≤ b*older := hl
    _ ≤ (2*(b-2))*older := Nat.mul_le_mul_right older (branching_budget b hb)
    _ = 2*((b-2)*older) := by rw [Nat.mul_assoc]
    _ ≤ 2*prev := Nat.mul_le_mul_left 2 hg

theorem geometric_lower (b : Nat) (a : Nat → Nat) (h0 : 1 ≤ a 0)
    (hs : ∀ h, (b-2)*a h ≤ a (h+1)) (h : Nat) : (b-2)^h ≤ a h := by
  induction h with
  | zero => simpa using h0
  | succ h ih =>
    calc
      (b-2)^(h+1) = (b-2)*((b-2)^h) := by rw [Nat.pow_succ, Nat.mul_comm]
      _ ≤ (b-2)*a h := Nat.mul_le_mul_left _ ih
      _ ≤ a (h+1) := hs h

#print axioms mem_move
#print axioms move_shorter
#print axioms moves_commute
#print axioms inv_after_paired_move
#print axioms copycat
#print axioms branching_budget
#print axioms residual_budget
#print axioms geometric_lower

end AcyclicTemperature104
