import Std

set_option autoImplicit false

namespace BlockFIDOM80

-- Graph-semantic composition: only the local block domination obligations
-- and a candidate/noncandidate cut on every cross-block edge are needed.
def Independent {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ u v, s u → s v → ¬ adj u v

def Dominating {V : Type} (adj : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ v, s v ∨ ∃ u, s u ∧ adj u v

def Residual {V : Type} (adj : V → V → Prop) (s : V → Prop) (v : V) : Prop :=
  ¬ s v ∧ ∀ u, s u → ¬ adj u v

theorem block_completion {V B : Type} (adj : V → V → Prop) (blk : V → B)
    (cand s t : V → Prop)
    (sym : ∀ u v, adj u v → adj v u)
    (cut : ∀ u v, adj u v → blk u ≠ blk v → (cand u ↔ ¬ cand v))
    (sCand : ∀ u, s u → cand u)
    (sInd : ∀ u v, blk u = blk v → s u → s v → ¬ adj u v)
    (sDom : ∀ v, cand v → s v ∨ ∃ u, blk u = blk v ∧ s u ∧ adj u v)
    (tRes : ∀ v, t v → Residual adj s v)
    (tInd : ∀ u v, blk u = blk v → t u → t v → ¬ adj u v)
    (tDom : ∀ v, Residual adj s v → t v ∨ ∃ u, blk u = blk v ∧ t u ∧ adj u v) :
    Independent adj (fun v => s v ∨ t v) ∧ Dominating adj (fun v => s v ∨ t v) := by
  classical
  have resNC : ∀ v, Residual adj s v → ¬ cand v := by
    intro v hv hc
    rcases sDom v hc with hs | ⟨u, _, hu, huv⟩
    · exact hv.1 hs
    · exact hv.2 u hu huv
  constructor
  · intro u v hu hv huv
    rcases hu with hu | hu <;> rcases hv with hv | hv
    · by_cases hb : blk u = blk v
      · exact sInd u v hb hu hv huv
      · exact (cut u v huv hb).mp (sCand u hu) (sCand v hv)
    · exact (tRes v hv).2 u hu huv
    · exact (tRes u hu).2 v hv (sym u v huv)
    · by_cases hb : blk u = blk v
      · exact tInd u v hb hu hv huv
      · exact resNC u (tRes u hu) ((cut u v huv hb).mpr (resNC v (tRes v hv)))
  · intro v
    by_cases h : s v
    · exact Or.inl (Or.inl h)
    · by_cases hn : ∃ u, s u ∧ adj u v
      · obtain ⟨u, hu, huv⟩ := hn
        exact Or.inr ⟨u, Or.inl hu, huv⟩
      · have hr : Residual adj s v := ⟨h, fun u hu huv => hn ⟨u, hu, huv⟩⟩
        rcases tDom v hr with ht | ⟨u, _, hu, huv⟩
        · exact Or.inl (Or.inr ht)
        · exact Or.inr ⟨u, Or.inr hu, huv⟩

-- Literal induced-square geometry. Chords only improve domination.
def opp (a : Fin 4) : Fin 4 := ⟨(a.val + 2) % 4, by omega⟩

def sqAdj (a b : Fin 4) : Prop :=
  (a.val + 1) % 4 = b.val ∨ (b.val + 1) % 4 = a.val

instance (a b : Fin 4) : Decidable (sqAdj a b) := inferInstanceAs (Decidable (_ ∨ _))

def sqCand (x y : Bool) (a : Fin 4) : Bool :=
  if a.val = 0 then x else if a.val = 1 then y else if a.val = 2 then !x else !y

theorem square_opposite_involution : ∀ a : Fin 4, opp (opp a) = a ∧ opp a ≠ a := by decide
theorem square_candidate_opposite : ∀ x y : Bool, ∀ a : Fin 4,
    sqCand x y (opp a) = !(sqCand x y a) := by decide
theorem square_two_candidates : ∀ x y : Bool,
    ((List.ofFn (fun a : Fin 4 => sqCand x y a)).count true) = 2 := by decide
theorem square_candidate_clique : ∀ x y : Bool, ∀ a b : Fin 4,
    a ≠ b → sqCand x y a = true → sqCand x y b = true → sqAdj a b := by decide
theorem square_only_undominated : ∀ a v : Fin 4,
    (¬ (a = v ∨ sqAdj a v)) ↔ v = opp a := by decide
theorem square_residual_non_candidate : ∀ x y : Bool, ∀ a v : Fin 4,
    sqCand x y a = true → ¬ (a = v ∨ sqAdj a v) → sqCand x y v = false := by decide

-- Each edge of M+D changes side; alternating path endpoints of M type
-- have one more M than D edge, so have opposite candidate status.
theorem alternating_path_odd (m d : Nat) (h : m = d + 1) : (m + d) % 2 = 1 := by omega
theorem alternating_cycle_even (m d : Nat) (h : m = d) : (m + d) % 2 = 0 := by omega

def flipN (b : Bool) (n : Nat) : Bool := if n % 2 = 0 then b else !b

theorem odd_path_opposite (b : Bool) (m d : Nat) (h : m = d+1) :
    flipN b (m+d) = !b := by
  simp [flipN, alternating_path_odd m d h]

-- Exact triangle selection masses in units 1/6. The triangle chooses
-- one uniformly from its nonempty candidate set.
def bit (b : Bool) : Nat := if b then 1 else 0

def triCount (a b c : Bool) : Nat := bit a + bit b + bit c

def triWeight (a b c : Bool) : Nat := if a then 6 / triCount a b c else 0

def allBits : List Bool := [false,true]

def independentTriMass : Nat :=
  (allBits.flatMap fun a => allBits.flatMap fun b => allBits.map fun c => triWeight a b c).sum

def pairedTriMass : Nat :=
  (allBits.flatMap fun a => allBits.map fun c => triWeight a (!a) c).sum

def unpairedTriMass : Nat :=
  (allBits.flatMap fun a => allBits.map fun c => triWeight c a (!a)).sum

def conditionalIndependentMass : Nat :=
  (allBits.flatMap fun b => allBits.map fun c => triWeight true b c).sum

theorem triangle_independent_mass : independentTriMass = 14 := by decide
theorem triangle_paired_mass : pairedTriMass = 9 := by decide
theorem triangle_unpaired_mass : unpairedTriMass = 6 := by decide
theorem triangle_conditional_independent : conditionalIndependentMass = 14 ∧
    2 * conditionalIndependentMass ≥ 24 := by decide
theorem triangle_conditional_partner : ∀ c : Bool, triWeight true false c ≥ 3 := by decide
theorem triangle_conditional_other_pair : ∀ a : Bool, triWeight true a (!a) = 3 := by decide
theorem triangle_nonempty_candidate_weight : ∀ b c : Bool, triWeight true b c ≥ 2 := by decide

-- Rational inequalities after multiplying by an arbitrary common
-- denominator D of the finite experiment. No floating-point calculation.
theorem square_total_bound (D first residual : Nat)
    (hf : 4 * first ≤ D) (hr : 8 * residual ≤ D) :
    8 * (first + residual) ≤ 3 * D := by omega
theorem triangle_total_bound (D first residual : Nat)
    (hf : 24 * first ≤ 7 * D) (hr : 12 * residual ≤ D) :
    8 * (first + residual) ≤ 3 * D := by omega
theorem exceeds_target : 8 * 2 > 3 * 5 := by decide

#print axioms block_completion
#print axioms square_opposite_involution
#print axioms square_candidate_opposite
#print axioms square_two_candidates
#print axioms square_candidate_clique
#print axioms square_only_undominated
#print axioms square_residual_non_candidate
#print axioms alternating_path_odd
#print axioms alternating_cycle_even
#print axioms odd_path_opposite
#print axioms triangle_independent_mass
#print axioms triangle_paired_mass
#print axioms triangle_unpaired_mass
#print axioms triangle_conditional_independent
#print axioms triangle_conditional_partner
#print axioms triangle_conditional_other_pair
#print axioms triangle_nonempty_candidate_weight
#print axioms square_total_bound
#print axioms triangle_total_bound
#print axioms exceeds_target

end BlockFIDOM80
