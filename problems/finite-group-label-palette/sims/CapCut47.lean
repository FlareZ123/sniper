import Std

namespace CapCut47

/-- (number of unfixed boundary edges, number selected in a feasible
parity assignment). Only this count and parity are relevant to a group. -/
abbrev Group := Nat × Nat

def Flexible (g : Group) : Prop := ∃ k : Nat, k % 2 = g.2 % 2 ∧ k+2 ≤ g.1

theorem rigid_group_shape (g : Group) (hpos : 1 ≤ g.1)
    (hcount : g.2 ≤ g.1) (hr : ¬ Flexible g) :
    g.1 = 1 ∨ (g.1 = 2 ∧ g.2 = 1) := by
  have hn : ¬ (g.2%2+2 ≤ g.1) := fun hle => hr ⟨g.2%2, by omega, hle⟩
  omega

private theorem size_identity (gs : List Group)
    (h : ∀ g ∈ gs, g.1=1 ∨ (g.1=2 ∧ g.2=1)) :
    (gs.map Prod.fst).sum + gs.countP (fun g => g.1 == 1) = 2*gs.length := by
  induction gs with
  | nil => simp
  | cons g gs ih =>
    have ht := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    have hg := h g List.mem_cons_self
    rcases hg with h1 | ⟨h2,_⟩
    · simp [List.countP_cons,h1] <;> omega
    · simp [List.countP_cons,h2] <;> omega

private theorem sums_two_one (gs : List Group)
    (h : ∀ g ∈ gs, g.1=2 ∧ g.2=1) :
    (gs.map Prod.fst).sum = 2*gs.length ∧ (gs.map Prod.snd).sum = gs.length := by
  induction gs with
  | nil => simp
  | cons g gs ih =>
    have ht := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    have hg := h g List.mem_cons_self
    simp only [List.map_cons, List.sum_cons, List.length_cons, hg.1, hg.2]
    omega

/-- With one fixed edge at an odd vertex, the remaining group sizes are
positive and have even total; at most one group is a singleton if the
original graph is bridgeless. If every group is rigid, each has size two
and one selected edge, forcing the middle bit to equal the fixed bit. -/
theorem rigid_forces_middle (gs : List Group) (t : Nat)
    (ht : t ≤ 1) (hpos : ∀ g ∈ gs, 1 ≤ g.1)
    (hcount : ∀ g ∈ gs, g.2 ≤ g.1)
    (heven : (gs.map Prod.fst).sum % 2=0)
    (hsingle : gs.countP (fun g => g.1 == 1) ≤ 1)
    (hrigid : ∀ g ∈ gs, ¬ Flexible g) :
    (((gs.map Prod.fst).sum+1)/2+t+(gs.map Prod.snd).sum)%2 = t := by
  have hshape : ∀ g ∈ gs, g.1=1 ∨ (g.1=2 ∧ g.2=1) :=
    fun g hg => rigid_group_shape g (hpos g hg) (hcount g hg) (hrigid g hg)
  have hid := size_identity gs hshape
  have hzero : gs.countP (fun g => g.1 == 1) = 0 := by omega
  have hno := List.countP_eq_zero.mp hzero
  have htwo : ∀ g ∈ gs, g.1=2 ∧ g.2=1 := by
    intro g hg
    rcases hshape g hg with h1 | h2
    · exact False.elim (hno g hg (by simp [h1]))
    · exact h2
  have hs := sums_two_one gs htwo
  omega

/-- The nonaligned fixed bit guarantees two possible group counts,
separated by two, hence both high bits at the distinguished vertex. -/
theorem nonaligned_has_flexible_group (gs : List Group) (t : Nat)
    (ht : t ≤ 1) (hpos : ∀ g ∈ gs, 1 ≤ g.1)
    (hcount : ∀ g ∈ gs, g.2 ≤ g.1)
    (heven : (gs.map Prod.fst).sum % 2=0)
    (hsingle : gs.countP (fun g => g.1 == 1) ≤ 1)
    (hnon : (((gs.map Prod.fst).sum+1)/2+t+(gs.map Prod.snd).sum)%2 ≠ t) :
    ∃ g ∈ gs, Flexible g := by
  classical
  by_cases h : ∃ g ∈ gs, Flexible g
  · exact h
  · have hr : ∀ g ∈ gs, ¬ Flexible g := by
      intro g hg hf
      exact h ⟨g,hg,hf⟩
    exact False.elim (hnon (rigid_forces_middle gs t ht hpos hcount heven hsingle hr))

def bit (b : Bool) : Nat := if b then 1 else 0
def residue (B t i : Bool) : Fin 4 :=
  ⟨(2*bit B+3+2*bit t+bit i)%4, Nat.mod_lt _ (by decide)⟩

/-- The two cap residues contain exactly one of each middle bit. Among
any two residues differing by two, at least one lies outside the cap set. -/
theorem two_highs_one_safe : ∀ B t : Bool, ∀ A : Fin 4,
    (∀ i : Bool, A ≠ residue B t i) ∨
    (∀ i : Bool, (A+2 : Fin 4) ≠ residue B t i) := by decide

#print axioms rigid_group_shape
#print axioms rigid_forces_middle
#print axioms nonaligned_has_flexible_group
#print axioms two_highs_one_safe

end CapCut47
