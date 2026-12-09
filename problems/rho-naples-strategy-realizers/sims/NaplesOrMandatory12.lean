import Std

namespace NaplesOrMandatory12

/-- Literal nearest backward (within allowance) or first strict forward hole. -/
def Choice (H : Nat → Prop) (a r z : Nat) : Prop :=
  H z ∧ ((z ≤ a ∧ a ≤ z + r ∧
          ∀ x, H x → x ≤ a → a ≤ x + r → x ≤ z) ∨
        (a < z ∧ (∀ x, H x → x ≤ a → x + r < a) ∧
          ∀ x, H x → a < x → z ≤ x))

/-- Full-budget nearest predecessor, otherwise smallest hole. -/
def FullChoice (H : Nat → Prop) (a z : Nat) : Prop :=
  H z ∧ ((z ≤ a ∧ ∀ x, H x → x ≤ a → x ≤ z) ∨
        (a < z ∧ (∀ x, H x → a < x) ∧ ∀ x, H x → z ≤ x))

def erase (H : Nat → Prop) (z : Nat) : Nat → Prop := fun x => H x ∧ x ≠ z

def swapHole (H : Nat → Prop) (x y : Nat) : Nat → Prop :=
  fun z => (H z ∧ z ≠ x) ∨ z = y

theorem choice_unique {H : Nat → Prop} {a r z w : Nat}
    (hz : Choice H a r z) (hw : Choice H a r w) : z = w := by
  rcases hz with ⟨hzH, hz | hz⟩ <;> rcases hw with ⟨hwH, hw | hw⟩
  · have hzw := hz.2.2 w hwH hw.1 hw.2.1
    have hwz := hw.2.2 z hzH hz.1 hz.2.1
    omega
  · have h := hw.2.1 z hzH hz.1
    omega
  · have h := hz.2.1 w hwH hw.1
    omega
  · have hzw := hz.2.2 w hwH hw.1
    have hwz := hw.2.2 z hzH hz.1
    omega

theorem lucky {H : Nat → Prop} {a r : Nat} (ha : H a) : Choice H a r a := by
  refine ⟨ha, Or.inl ⟨Nat.le_refl _, by omega, ?_⟩⟩
  intro x hx hxa _
  exact hxa

/-- A rightmost hole above the preference cannot be removed by predecessor-first
parking when another lower hole is available. -/
theorem protected_max {H : Nat → Prop} {a M z q : Nat}
    (_hM : H M) (hq : H q) (hqM : q < M) (ha : a < M)
    (hc : FullChoice H a z) : z ≠ M := by
  intro h; subst z
  rcases hc with ⟨_, hc | hc⟩
  · omega
  · have h := hc.2.2 q hq
    omega

theorem protected_max_survives {H : Nat → Prop} {a M z q : Nat}
    (hM : H M) (hq : H q) (hqM : q < M) (ha : a < M)
    (hc : FullChoice H a z) : erase H z M := by
  exact ⟨hM, Ne.symm (protected_max hM hq hqM ha hc)⟩

/-- The lower run has exactly two consecutive free endpoints surrounding a.
The threshold selects the left one; the low budget selects the right one. -/
theorem local_gate {H : Nat → Prop} {h a p r : Nat}
    (hha : h < a) (hap : a < p) (hh : H h) (hp : H p)
    (gap : ∀ z, h < z → z < p → ¬ H z) :
    Choice H a r (if a ≤ h+r then h else p) := by
  split
  next hs =>
    refine ⟨hh, Or.inl ⟨by omega, hs, ?_⟩⟩
    intro x hx hxa _
    by_cases hxh : x ≤ h
    · exact hxh
    · exact False.elim (gap x (by omega) (by omega) hx)
  next hs =>
    refine ⟨hp, Or.inr ⟨hap, ?_, ?_⟩⟩
    · intro x hx hxa
      have hxle : x ≤ h := by
        by_cases hxh : x ≤ h
        · exact hxh
        · exact False.elim (gap x (by omega) (by omega) hx)
      omega
    · intro x hx hax
      by_cases hxp : p ≤ x
      · exact hxp
      · exact False.elim (gap x (by omega) (by omega) hx)

/-- A successful earlier gate swaps h for the current marked preference a.
The next marked car is lucky, independent of its own allowance. -/
theorem repaired_gate_lucky {H : Nat → Prop} {h a r : Nat} :
    Choice (swapHole H h a) a r a := by
  apply lucky
  exact Or.inr rfl

/-- After the lucky repaired branch uses a, its new free set equals the
low branch with p deleted, h removed and p restored. -/
theorem repaired_gate_step {H : Nat → Prop} {h a p : Nat}
    (ha : ¬ H a) (hp : H p) (_hh : H h) (hha : h < a) (hap : a < p) :
    ∀ z, erase (swapHole H h a) a z ↔ swapHole (erase H p) h p z := by
  intro z
  simp only [erase, swapHole]
  constructor
  · rintro ⟨hz | hza, hne⟩
    · by_cases hzp : z = p
      · exact Or.inr hzp
      · exact Or.inl ⟨⟨hz.1, hzp⟩, hz.2⟩
    · exact False.elim (hne hza)
  · intro hz
    rcases hz with hz | hzp
    · exact ⟨Or.inl ⟨hz.1.1, hz.2⟩, fun hza => ha (hza ▸ hz.1.1)⟩
    · subst z
      exact ⟨Or.inl ⟨hp, by omega⟩, by omega⟩

/-- Final gate with h the rightmost free hole. -/
theorem final_gate_iff {H : Nat → Prop} {h a r : Nat}
    (hh : H h) (hma : h < a) (bound : ∀ x, H x → x ≤ h) :
    (∃ z, Choice H a r z) ↔ a ≤ h+r := by
  constructor
  · rintro ⟨z,hz,hb | hf⟩
    · have h := bound z hz
      omega
    · have h := bound z hz
      omega
  · intro hr
    exact ⟨h,hh,Or.inl ⟨by omega,hr,fun x hx _ _ => bound x hx⟩⟩

/-- Threshold-chain arithmetic, including the exact adjacent equality forced
by the ordinary and maximum prefix comparisons. -/
theorem forced_chain {h t u q p i : Nat}
    (hq : h+t < q) (hqp : q ≤ p) (hpu : p ≤ h+u)
    (huq : h+u ≤ q) (capacity : p ≤ h+i) :
    q = p ∧ p = h+u ∧ t < u ∧ u ≤ i := by omega

end NaplesOrMandatory12

#print axioms NaplesOrMandatory12.choice_unique
#print axioms NaplesOrMandatory12.lucky
#print axioms NaplesOrMandatory12.protected_max
#print axioms NaplesOrMandatory12.protected_max_survives
#print axioms NaplesOrMandatory12.local_gate
#print axioms NaplesOrMandatory12.repaired_gate_lucky
#print axioms NaplesOrMandatory12.repaired_gate_step
#print axioms NaplesOrMandatory12.final_gate_iff
#print axioms NaplesOrMandatory12.forced_chain
