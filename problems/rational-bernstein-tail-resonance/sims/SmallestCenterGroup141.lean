import TailVandermonde19

namespace SmallestCenterGroup141
open Lean.Grind TailVandermonde
variable {F : Type} [Field F]

-- The triangular extraction only needs enough width layers to kill ONE group.
theorem smallest_group_zero (gs : List (Group F)) (g0 : Group F)
    (hg0 : g0 ∈ gs)
    (hd : gs.Pairwise (fun a b => a.1 ≠ b.1))
    (hi : g0.2.Pairwise (fun a b => a.2 ≠ b.2))
    (hextract : ∀ l < g0.2.length, ∀ k < gs.length,
      (∀ h < l, ∀ g ∈ gs, moment g.2 h = 0) →
      mixedMoment gs l k = 0) :
    ∀ w ∈ g0.2, w.1 = 0 := by
  have hlevels : ∀ l < g0.2.length, ∀ g ∈ gs, moment g.2 l = 0 := by
    intro l
    induction l using Nat.strongRecOn with
    | ind l ih =>
      intro hl
      apply group_moment_zero gs l hd
      intro k hk
      apply hextract l hl k hk
      intro h hh
      exact ih h hh (Nat.lt_trans hh hl)
  apply vandermonde_zero g0.2 hi
  intro l hl
  exact hlevels l hl g0 hg0

theorem triangle_contains_small_group (m g l k : Nat)
    (hl : l < m) (hk : k < g) : 2*l+k ≤ 2*m+g-3 := by omega

theorem noncentral_budget (m g n : Nat)
    (hm : 1 ≤ m) (hg : 2 ≤ g) (hn : m*g ≤ n) :
    2*m+g-3 ≤ n-1 := by
  have h : m*g+2 = 2*m+g+(m-1)*(g-2) := by
    obtain ⟨a, rfl⟩ : ∃ a : Nat, m=a+1 := ⟨m-1, by omega⟩
    obtain ⟨b, rfl⟩ : ∃ b : Nat, g=b+2 := ⟨g-2, by omega⟩
    simp [Nat.add_mul, Nat.mul_add]
    omega
  omega

def totalAtoms (gs : List (Group F)) : Nat := (gs.map fun g => g.2.length).sum

omit [Field F] in
theorem total_atoms_lower (gs : List (Group F)) (m : Nat)
    (hmin : ∀ g ∈ gs, m ≤ g.2.length) : m*gs.length ≤ totalAtoms gs := by
  induction gs with
  | nil => simp [totalAtoms]
  | cons g gs ih =>
    have h1 := hmin g (by simp)
    have h2 := ih (fun g hg => hmin g (by simp [hg]))
    simp only [totalAtoms, List.map_cons, List.sum_cons, List.length_cons,
      Nat.mul_succ] at *
    omega

-- The premise is conditional extraction from homogeneous polynomials; not an
-- unconditional assumption that every mixed moment vanishes independently.
theorem forced_single_center (gs : List (Group F)) (g0 : Group F) (B : Nat)
    (hg0 : g0 ∈ gs) (hm : 1 ≤ g0.2.length)
    (hmin : ∀ g ∈ gs, g0.2.length ≤ g.2.length)
    (hd : gs.Pairwise (fun a b => a.1 ≠ b.1))
    (hi : g0.2.Pairwise (fun a b => a.2 ≠ b.2))
    (hnz : ∀ w ∈ g0.2, w.1 ≠ 0)
    (hcount : totalAtoms gs ≤ B+1)
    (hextract : ∀ l k, 2*l+k ≤ B →
      (∀ h < l, ∀ g ∈ gs, moment g.2 h = 0) →
      mixedMoment gs l k = 0) : gs.length ≤ 1 := by
  by_cases hg : 2 ≤ gs.length
  · exfalso
    have hbudget := noncentral_budget g0.2.length gs.length (totalAtoms gs)
      hm hg (total_atoms_lower gs g0.2.length hmin)
    have hz := smallest_group_zero gs g0 hg0 hd hi (by
      intro l hl k hk hprev
      apply hextract l k
      · have hrect := triangle_contains_small_group g0.2.length gs.length l k hl hk
        omega
      · exact hprev)
    have hnonempty : g0.2 ≠ [] := by intro h; simp [h] at hm
    obtain ⟨w, hw⟩ := List.exists_mem_of_ne_nil g0.2 hnonempty
    exact hnz w hw (hz w hw)
  · omega

#print axioms smallest_group_zero
#print axioms triangle_contains_small_group
#print axioms noncentral_budget
#print axioms total_atoms_lower
#print axioms forced_single_center
end SmallestCenterGroup141
