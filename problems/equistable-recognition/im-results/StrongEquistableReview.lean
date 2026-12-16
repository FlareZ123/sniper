import Std
namespace EquistableReview
set_option maxHeartbeats 0
set_option maxRecDepth 8192

def stable (s : Nat → Prop) : Prop :=
  ¬ (s 0 ∧ s 1) ∧
  ¬ (s 0 ∧ s 3) ∧
  ¬ (s 0 ∧ s 4) ∧
  ¬ (s 0 ∧ s 7) ∧
  ¬ (s 0 ∧ s 18) ∧
  ¬ (s 0 ∧ s 20) ∧
  ¬ (s 1 ∧ s 4) ∧
  ¬ (s 1 ∧ s 5) ∧
  ¬ (s 1 ∧ s 11) ∧
  ¬ (s 1 ∧ s 14) ∧
  ¬ (s 1 ∧ s 19) ∧
  ¬ (s 2 ∧ s 6) ∧
  ¬ (s 2 ∧ s 11) ∧
  ¬ (s 2 ∧ s 14) ∧
  ¬ (s 2 ∧ s 18) ∧
  ¬ (s 3 ∧ s 11) ∧
  ¬ (s 3 ∧ s 15) ∧
  ¬ (s 3 ∧ s 17) ∧
  ¬ (s 3 ∧ s 19) ∧
  ¬ (s 3 ∧ s 20) ∧
  ¬ (s 4 ∧ s 6) ∧
  ¬ (s 4 ∧ s 12) ∧
  ¬ (s 5 ∧ s 7) ∧
  ¬ (s 5 ∧ s 10) ∧
  ¬ (s 5 ∧ s 11) ∧
  ¬ (s 5 ∧ s 13) ∧
  ¬ (s 5 ∧ s 16) ∧
  ¬ (s 6 ∧ s 11) ∧
  ¬ (s 6 ∧ s 12) ∧
  ¬ (s 6 ∧ s 13) ∧
  ¬ (s 6 ∧ s 17) ∧
  ¬ (s 7 ∧ s 12) ∧
  ¬ (s 7 ∧ s 13) ∧
  ¬ (s 7 ∧ s 15) ∧
  ¬ (s 7 ∧ s 18) ∧
  ¬ (s 8 ∧ s 9) ∧
  ¬ (s 8 ∧ s 15) ∧
  ¬ (s 8 ∧ s 16) ∧
  ¬ (s 8 ∧ s 17) ∧
  ¬ (s 9 ∧ s 13) ∧
  ¬ (s 9 ∧ s 15) ∧
  ¬ (s 9 ∧ s 20) ∧
  ¬ (s 10 ∧ s 12) ∧
  ¬ (s 10 ∧ s 14) ∧
  ¬ (s 10 ∧ s 16) ∧
  ¬ (s 11 ∧ s 15) ∧
  ¬ (s 12 ∧ s 14) ∧
  ¬ (s 12 ∧ s 15) ∧
  ¬ (s 13 ∧ s 17) ∧
  ¬ (s 13 ∧ s 20) ∧
  ¬ (s 14 ∧ s 18) ∧
  ¬ (s 14 ∧ s 19) ∧
  ¬ (s 16 ∧ s 17) ∧
  ¬ (s 17 ∧ s 19)

def covers (c : Nat → Prop) : Prop :=
  (c 0 ∨ c 1 ∨ c 2) ∧
  (c 0 ∨ c 3 ∨ c 4) ∧
  (c 5 ∨ c 6) ∧
  (c 1 ∨ c 7 ∨ c 8) ∧
  (c 0 ∨ c 9) ∧
  (c 3 ∨ c 10 ∨ c 11) ∧
  (c 5 ∨ c 9 ∨ c 12) ∧
  (c 2 ∨ c 10 ∨ c 13) ∧
  (c 14 ∨ c 15) ∧
  (c 14 ∨ c 16) ∧
  (c 11 ∨ c 17) ∧
  (c 3 ∨ c 5 ∨ c 7) ∧
  (c 9 ∨ c 13 ∨ c 17) ∧
  (c 10 ∨ c 12 ∨ c 16) ∧
  (c 4 ∨ c 6 ∨ c 17) ∧
  (c 7 ∨ c 13 ∨ c 14) ∧
  (c 11 ∨ c 15) ∧
  (c 8 ∨ c 12 ∨ c 15) ∧
  (c 2 ∨ c 6) ∧
  (c 4 ∨ c 8) ∧
  (c 1 ∨ c 16)

theorem forbid0 (s : Nat → Prop) (hs : stable s)
  (hv : s 14)
  (hh : (s 0 ∨ s 1 ∨ s 4) ∧
  (s 2 ∨ s 6 ∨ s 11) ∧
  (s 3 ∨ s 17 ∨ s 19) ∧
  (s 5 ∨ s 10 ∨ s 16)) : False := by
  unfold stable at hs
  grind

theorem forbid1 (s : Nat → Prop) (hs : stable s)
  (hv : s 16)
  (hh : (s 1 ∨ s 5 ∨ s 11) ∧
  (s 6 ∨ s 13 ∨ s 17) ∧
  (s 8 ∨ s 9 ∨ s 15) ∧
  (s 10 ∨ s 12 ∨ s 14)) : False := by
  unfold stable at hs
  grind

theorem forbid2 (s : Nat → Prop) (hs : stable s)
  (hv : s 17)
  (hh : (s 1 ∨ s 14 ∨ s 19) ∧
  (s 2 ∨ s 6 ∨ s 11) ∧
  (s 4 ∨ s 6 ∨ s 12) ∧
  (s 5 ∨ s 10 ∨ s 16)) : False := by
  unfold stable at hs
  grind

theorem forbid3 (s : Nat → Prop) (hs : stable s)
  (hv : s 12)
  (hh : (s 1 ∨ s 14 ∨ s 19) ∧
  (s 5 ∨ s 10 ∨ s 16) ∧
  (s 6 ∨ s 13 ∨ s 17) ∧
  (s 8 ∨ s 9 ∨ s 15)) : False := by
  unfold stable at hs
  grind

theorem forbid4 (s : Nat → Prop) (hs : stable s)
  (hv : s 15)
  (hh : (s 2 ∨ s 6 ∨ s 11) ∧
  (s 5 ∨ s 7 ∨ s 13) ∧
  (s 8 ∨ s 16 ∨ s 17) ∧
  (s 10 ∨ s 12 ∨ s 14)) : False := by
  unfold stable at hs
  grind

theorem forbid5 (s : Nat → Prop) (hs : stable s)
  (hv : s 0)
  (hh : (s 2 ∨ s 14 ∨ s 18) ∧
  (s 3 ∨ s 11 ∨ s 15) ∧
  (s 4 ∨ s 6 ∨ s 12) ∧
  (s 9 ∨ s 13 ∨ s 20)) : False := by
  unfold stable at hs
  grind

theorem forbid6 (s : Nat → Prop) (hs : stable s)
  (hv : s 19)
  (hh : (s 0 ∨ s 1 ∨ s 4) ∧
  (s 1 ∨ s 5 ∨ s 11) ∧
  (s 2 ∨ s 14 ∨ s 18) ∧
  (s 6 ∨ s 13 ∨ s 17) ∧
  (s 7 ∨ s 12 ∨ s 15)) : False := by
  unfold stable at hs
  grind

theorem forbid7 (s : Nat → Prop) (hs : stable s)
  (hv : s 7)
  (hh : (s 0 ∨ s 1 ∨ s 4) ∧
  (s 2 ∨ s 14 ∨ s 18) ∧
  (s 3 ∨ s 11 ∨ s 15) ∧
  (s 5 ∨ s 10 ∨ s 16) ∧
  (s 6 ∨ s 13 ∨ s 17)) : False := by
  unfold stable at hs
  grind

theorem forbid8 (s : Nat → Prop) (hs : stable s)
  (hv : s 6)
  (hh : (s 0 ∨ s 1 ∨ s 4) ∧
  (s 3 ∨ s 11 ∨ s 15) ∧
  (s 8 ∨ s 16 ∨ s 17) ∧
  (s 9 ∨ s 13 ∨ s 20) ∧
  (s 10 ∨ s 12 ∨ s 14)) : False := by
  unfold stable at hs
  grind

theorem forbid9 (s : Nat → Prop) (hs : stable s)
  (hv : s 10)
  (hh : (s 0 ∨ s 3 ∨ s 20) ∧
  (s 1 ∨ s 5 ∨ s 11) ∧
  (s 2 ∨ s 14 ∨ s 18) ∧
  (s 4 ∨ s 6 ∨ s 12) ∧
  (s 5 ∨ s 7 ∨ s 13)) : False := by
  unfold stable at hs
  grind

theorem forbid10 (s : Nat → Prop) (hs : stable s)
  (hv : s 18)
  (hh : (s 0 ∨ s 3 ∨ s 20) ∧
  (s 2 ∨ s 6 ∨ s 11) ∧
  (s 5 ∨ s 7 ∨ s 13) ∧
  (s 7 ∨ s 12 ∨ s 15) ∧
  (s 8 ∨ s 16 ∨ s 17)) : False := by
  unfold stable at hs
  grind

theorem forbid11 (s : Nat → Prop) (hs : stable s)
  (hv : s 14)
  (hh : (s 0 ∨ s 7 ∨ s 18) ∧
  (s 1 ∨ s 5 ∨ s 11) ∧
  (s 3 ∨ s 17 ∨ s 19) ∧
  (s 4 ∨ s 6 ∨ s 12) ∧
  (s 5 ∨ s 10 ∨ s 16)) : False := by
  unfold stable at hs
  grind

theorem forbid12 (s : Nat → Prop) (hs : stable s)
  (hv : s 15)
  (hh : (s 0 ∨ s 7 ∨ s 18) ∧
  (s 2 ∨ s 6 ∨ s 11) ∧
  (s 8 ∨ s 16 ∨ s 17) ∧
  (s 9 ∨ s 13 ∨ s 20) ∧
  (s 10 ∨ s 12 ∨ s 14)) : False := by
  unfold stable at hs
  grind

theorem forbid13 (s : Nat → Prop) (hs : stable s)
  (hv : s 10)
  (hh : (s 1 ∨ s 5 ∨ s 11) ∧
  (s 2 ∨ s 14 ∨ s 18) ∧
  (s 3 ∨ s 17 ∨ s 19) ∧
  (s 4 ∨ s 6 ∨ s 12) ∧
  (s 7 ∨ s 12 ∨ s 15)) : False := by
  unfold stable at hs
  grind

theorem forbid14 (s : Nat → Prop) (hs : stable s)
  (hv : s 6)
  (hh : (s 1 ∨ s 5 ∨ s 11) ∧
  (s 3 ∨ s 17 ∨ s 19) ∧
  (s 8 ∨ s 16 ∨ s 17) ∧
  (s 9 ∨ s 13 ∨ s 20) ∧
  (s 10 ∨ s 12 ∨ s 14)) : False := by
  unfold stable at hs
  grind

theorem forbid15 (s : Nat → Prop) (hs : stable s)
  (hv : s 1)
  (hh : (s 2 ∨ s 14 ∨ s 18) ∧
  (s 4 ∨ s 6 ∨ s 12) ∧
  (s 5 ∨ s 7 ∨ s 13) ∧
  (s 5 ∨ s 10 ∨ s 16) ∧
  (s 8 ∨ s 9 ∨ s 15)) : False := by
  unfold stable at hs
  grind

theorem forbid16 (s : Nat → Prop) (hs : stable s)
  (hv : s 5)
  (hh : (s 0 ∨ s 1 ∨ s 4) ∧
  (s 1 ∨ s 14 ∨ s 19) ∧
  (s 2 ∨ s 6 ∨ s 11) ∧
  (s 7 ∨ s 12 ∨ s 15) ∧
  (s 8 ∨ s 16 ∨ s 17) ∧
  (s 9 ∨ s 13 ∨ s 20)) : False := by
  unfold stable at hs
  grind

theorem forbid17 (s : Nat → Prop) (hs : stable s)
  (hv : s 19)
  (hh : (s 0 ∨ s 3 ∨ s 20) ∧
  (s 2 ∨ s 14 ∨ s 18) ∧
  (s 3 ∨ s 11 ∨ s 15) ∧
  (s 5 ∨ s 7 ∨ s 13) ∧
  (s 8 ∨ s 16 ∨ s 17) ∧
  (s 10 ∨ s 12 ∨ s 14)) : False := by
  unfold stable at hs
  grind

theorem forbid18 (s : Nat → Prop) (hs : stable s)
  (hv : s 0)
  (hh : (s 1 ∨ s 5 ∨ s 11) ∧
  (s 1 ∨ s 14 ∨ s 19) ∧
  (s 2 ∨ s 14 ∨ s 18) ∧
  (s 4 ∨ s 6 ∨ s 12) ∧
  (s 8 ∨ s 16 ∨ s 17) ∧
  (s 9 ∨ s 13 ∨ s 20)) : False := by
  unfold stable at hs
  grind

theorem covers_forces (c : Nat → Prop) (hc : covers c) :
  (c 0 ∧ c 5 ∧ c 8 ∧ c 11) ∨
  (c 3 ∧ c 12 ∧ c 14 ∧ c 17) ∨
  (c 4 ∧ c 5 ∧ c 9 ∧ c 11) ∨
  (c 4 ∧ c 11 ∧ c 12 ∧ c 14) ∨
  (c 5 ∧ c 10 ∧ c 15 ∧ c 17) ∨
  (c 6 ∧ c 7 ∧ c 9 ∧ c 16) ∨
  (c 0 ∧ c 3 ∧ c 6 ∧ c 12 ∧ c 13) ∨
  (c 0 ∧ c 6 ∧ c 7 ∧ c 11 ∧ c 12) ∨
  (c 0 ∧ c 7 ∧ c 15 ∧ c 16 ∧ c 17) ∨
  (c 1 ∧ c 3 ∧ c 6 ∧ c 9 ∧ c 10) ∨
  (c 1 ∧ c 5 ∧ c 10 ∧ c 13 ∧ c 15) ∨
  (c 2 ∧ c 3 ∧ c 8 ∧ c 9 ∧ c 11) ∨
  (c 2 ∧ c 5 ∧ c 15 ∧ c 16 ∧ c 17) ∨
  (c 3 ∧ c 6 ∧ c 8 ∧ c 9 ∧ c 13) ∨
  (c 3 ∧ c 8 ∧ c 15 ∧ c 16 ∧ c 17) ∨
  (c 6 ∧ c 9 ∧ c 10 ∧ c 11 ∧ c 14) ∨
  (c 0 ∧ c 4 ∧ c 5 ∧ c 13 ∧ c 15 ∧ c 16) ∨
  (c 1 ∧ c 6 ∧ c 7 ∧ c 10 ∧ c 15 ∧ c 17) ∨
  (c 3 ∧ c 4 ∧ c 6 ∧ c 9 ∧ c 15 ∧ c 16) := by
  unfold covers at hc
  grind (splits := 10000)

def transversal (c s : Nat → Prop) : Prop :=
  (c 0 → (s 0 ∨ s 1 ∨ s 4)) ∧
  (c 1 → (s 0 ∨ s 3 ∨ s 20)) ∧
  (c 2 → (s 0 ∨ s 7 ∨ s 18)) ∧
  (c 3 → (s 1 ∨ s 5 ∨ s 11)) ∧
  (c 4 → (s 1 ∨ s 14 ∨ s 19)) ∧
  (c 5 → (s 2 ∨ s 6 ∨ s 11)) ∧
  (c 6 → (s 2 ∨ s 14 ∨ s 18)) ∧
  (c 7 → (s 3 ∨ s 11 ∨ s 15)) ∧
  (c 8 → (s 3 ∨ s 17 ∨ s 19)) ∧
  (c 9 → (s 4 ∨ s 6 ∨ s 12)) ∧
  (c 10 → (s 5 ∨ s 7 ∨ s 13)) ∧
  (c 11 → (s 5 ∨ s 10 ∨ s 16)) ∧
  (c 12 → (s 6 ∨ s 13 ∨ s 17)) ∧
  (c 13 → (s 7 ∨ s 12 ∨ s 15)) ∧
  (c 14 → (s 8 ∨ s 9 ∨ s 15)) ∧
  (c 15 → (s 8 ∨ s 16 ∨ s 17)) ∧
  (c 16 → (s 9 ∨ s 13 ∨ s 20)) ∧
  (c 17 → (s 10 ∨ s 12 ∨ s 14))

theorem nonnormal : ¬ ∃ c : Nat → Prop, covers c ∧
    ∀ v : Nat, v < 21 → ∃ s : Nat → Prop, stable s ∧ s v ∧ transversal c s := by
  rintro ⟨c, hc, h⟩
  rcases covers_forces c hc with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18
  · obtain ⟨s, hs, hv, ht⟩ := h 14 (by decide)
    apply forbid0 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 16 (by decide)
    apply forbid1 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 17 (by decide)
    apply forbid2 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 12 (by decide)
    apply forbid3 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 15 (by decide)
    apply forbid4 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 0 (by decide)
    apply forbid5 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 19 (by decide)
    apply forbid6 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 7 (by decide)
    apply forbid7 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 6 (by decide)
    apply forbid8 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 10 (by decide)
    apply forbid9 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 18 (by decide)
    apply forbid10 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 14 (by decide)
    apply forbid11 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 15 (by decide)
    apply forbid12 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 10 (by decide)
    apply forbid13 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 6 (by decide)
    apply forbid14 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 1 (by decide)
    apply forbid15 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 5 (by decide)
    apply forbid16 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 19 (by decide)
    apply forbid17 s hs hv
    unfold transversal at ht
    grind
  · obtain ⟨s, hs, hv, ht⟩ := h 0 (by decide)
    apply forbid18 s hs hv
    unfold transversal at ht
    grind

#print axioms nonnormal
end EquistableReview
