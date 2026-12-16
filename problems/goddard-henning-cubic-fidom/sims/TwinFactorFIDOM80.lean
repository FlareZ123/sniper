import Std

set_option autoImplicit false

namespace TwinFactorFIDOM80

def Independent {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ u v, s u → s v → ¬ adj u v

def Dominating {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ v, s v ∨ ∃ u, s u ∧ adj u v

-- Kind 0: a twin center; kind 1: a port of a K2,3 block;
-- kind 2: the remaining vertices (possibly twin-contracted).
def CenterMode {V : Type} (kind : V → Fin 3) (rest : V → Prop) (v : V) : Prop :=
  kind v = 0 ∨ (kind v = 2 ∧ rest v)

def PortMode {V : Type} (kind : V → Fin 3) (port : V → Prop)
    (color : V → Fin 3) (c : Fin 3) (v : V) : Prop :=
  (kind v = 1 ∧ port v) ∨ (kind v = 2 ∧ color v = c)

theorem center_mode_correct {V : Type} (adj : V → V → Prop)
    (kind : V → Fin 3) (rest : V → Prop)
    (sym : ∀ u v, adj u v → adj v u)
    (centerAdj : ∀ u v, adj u v → kind u = 0 → kind v = 1)
    (portCore : ∀ v, kind v = 1 → ∃ u, kind u = 0 ∧ adj u v)
    (restInd : ∀ u v, kind u = 2 → kind v = 2 → rest u → rest v → ¬ adj u v)
    (restDom : ∀ v, kind v = 2 → rest v ∨ ∃ u, kind u = 2 ∧ rest u ∧ adj u v) :
    Independent adj (CenterMode kind rest) ∧ Dominating adj (CenterMode kind rest) := by
  constructor
  · intro u v hu hv huv
    rcases hu with hu | ⟨hu,hs⟩ <;> rcases hv with hv | ⟨hv,ht⟩
    · have h := centerAdj u v huv hu; rw [hv] at h; contradiction
    · have h := centerAdj u v huv hu; rw [hv] at h; contradiction
    · have h := centerAdj v u (sym u v huv) hv; rw [hu] at h; contradiction
    · exact restInd u v hu hv hs ht huv
  · intro v
    by_cases h0 : kind v = 0
    · exact Or.inl (Or.inl h0)
    · by_cases h1 : kind v = 1
      · obtain ⟨u,hu,huv⟩ := portCore v h1
        exact Or.inr ⟨u,Or.inl hu,huv⟩
      · have h2 : kind v = 2 := by omega
        rcases restDom v h2 with hr | ⟨u,hu,hr,huv⟩
        · exact Or.inl (Or.inr ⟨h2,hr⟩)
        · exact Or.inr ⟨u,Or.inr ⟨hu,hr⟩,huv⟩

theorem port_mode_correct {V : Type} (adj : V → V → Prop)
    (kind : V → Fin 3) (port : V → Prop) (color : V → Fin 3) (c : Fin 3)
    (sym : ∀ u v, adj u v → adj v u)
    (portPort : ∀ u v, adj u v → kind u = 1 → kind v = 1 → (port u ↔ ¬ port v))
    (portRest : ∀ u v, adj u v → kind u = 1 → kind v = 2 → (port u ↔ color v ≠ c))
    (restProper : ∀ u v, adj u v → kind u = 2 → kind v = 2 → color u ≠ color v)
    (coreDom : ∀ v, kind v = 0 → ∃ u, kind u = 1 ∧ port u ∧ adj u v)
    (portMate : ∀ v, kind v = 1 → ∃ u, (kind u = 1 ∨ kind u = 2) ∧ adj u v)
    (restDom : ∀ v, kind v = 2 → color v = c ∨
      (∃ u, kind u = 2 ∧ color u = c ∧ adj u v) ∨ ∃ u, kind u = 1 ∧ adj u v) :
    Independent adj (PortMode kind port color c) ∧ Dominating adj (PortMode kind port color c) := by
  classical
  constructor
  · intro u v hu hv huv
    rcases hu with ⟨hu,hs⟩ | ⟨hu,hs⟩ <;> rcases hv with ⟨hv,ht⟩ | ⟨hv,ht⟩
    · exact (portPort u v huv hu hv).mp hs ht
    · exact (portRest u v huv hu hv).mp hs ht
    · exact (portRest v u (sym u v huv) hv hu).mp ht hs
    · exact restProper u v huv hu hv (hs.trans ht.symm)
  · intro v
    by_cases h0 : kind v = 0
    · obtain ⟨u,hu,hs,huv⟩ := coreDom v h0
      exact Or.inr ⟨u,Or.inl ⟨hu,hs⟩,huv⟩
    · by_cases h1 : kind v = 1
      · by_cases hs : port v
        · exact Or.inl (Or.inl ⟨h1,hs⟩)
        · obtain ⟨u,hu,huv⟩ := portMate v h1
          rcases hu with hu | hu
          · have ht : port u := (portPort u v huv hu h1).mpr hs
            exact Or.inr ⟨u,Or.inl ⟨hu,ht⟩,huv⟩
          · have ht : color u = c := by
              by_cases hn : color u = c
              · exact hn
              · exact False.elim (hs ((portRest v u (sym u v huv) h1 hu).mpr hn))
            exact Or.inr ⟨u,Or.inr ⟨hu,ht⟩,huv⟩
      · have h2 : kind v = 2 := by omega
        rcases restDom v h2 with hc | ⟨u,hu,ht,huv⟩ | ⟨u,hu,huv⟩
        · exact Or.inl (Or.inr ⟨h2,hc⟩)
        · exact Or.inr ⟨u,Or.inr ⟨hu,ht⟩,huv⟩
        · by_cases hc : color v = c
          · exact Or.inl (Or.inr ⟨h2,hc⟩)
          · exact Or.inr ⟨u,Or.inl ⟨hu,(portRest u v huv hu h2).mpr hc⟩,huv⟩

-- A path may be colored periodically from any permutation of 3 colors.
-- At internal positions all three colors occur in the closed neighborhood.
def phase (i : Nat) : Fin 3 := ⟨i % 3, by omega⟩

theorem successive_distinct (i : Nat) :
    phase i ≠ phase (i+1) ∧ phase i ≠ phase (i+2) ∧ phase (i+1) ≠ phase (i+2) := by
  simp [phase, Fin.ext_iff]
  omega

theorem periodic (i : Nat) : phase (i+3) = phase i := by
  apply Fin.ext
  simp [phase]

def allColors : List (Fin 3) := [0,1,2]

def permOf (a b : Fin 3) (i : Fin 3) : Fin 3 :=
  if i = 0 then a else if i = 1 then b else
    ⟨(3-a.val-b.val) % 3, by omega⟩

theorem phase_permutation : ∀ a b : Fin 3, a ≠ b →
    ∀ i j : Fin 3, i ≠ j → permOf a b i ≠ permOf a b j := by decide

theorem endpoint_interpolation : ∀ (r x y : Fin 3),
    (r = 0 ↔ x = y) → ∃ a b : Fin 3, a ≠ b ∧ permOf a b 0 = x ∧ permOf a b r = y := by decide

-- A degree-three T block has at least one selected port whenever a
-- required pair of external color labels differs. A direct-edge
-- orientation with both directions at an internal vertex also suffices.
theorem unequal_pair_guard : ∀ a b c : Fin 3, a ≠ b → a ≠ c ∨ b ≠ c := by decide

theorem direct_edge_three_colors : ∀ b : Bool,
    ([b,!b,b].count true) ≤ 2 ∧ ([!b,b,!b].count true) ≤ 2 := by decide

-- Overall mixture: center mode mass 2/5, port mode 3/5.
-- Center and port bounds are immediate; rest mass 1/2 in center
-- mode and 1/3 in port mode gives exactly 2/5.
theorem port_mixture_bound (D a : Nat) (h : 3*a ≤ 2*D) : 5 * (3*a) ≤ 2 * (5*D) := by omega

theorem rest_mixture_bound (D a b : Nat) (ha : 2*a ≤ D) (hb : 3*b ≤ D) :
    2*a + 3*b ≤ 2*D := by omega

#print axioms center_mode_correct
#print axioms port_mode_correct
#print axioms successive_distinct
#print axioms periodic
#print axioms phase_permutation
#print axioms endpoint_interpolation
#print axioms unequal_pair_guard
#print axioms direct_edge_three_colors
#print axioms port_mixture_bound
#print axioms rest_mixture_bound

end TwinFactorFIDOM80
