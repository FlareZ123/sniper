import Lean

/-! Logical core of the two six-vertex orientation contradictions for
    the linear presentation of the common quartic intersection. The
    derivation of the first-step and cross-cut hypotheses is analytic. -/
namespace RainbowLinear108

/-- In the same orientation, each color must have a cross triple,
    since otherwise the same vertex is forced to both sides. -/
theorem sameOrientation (e f : Bool) (b c : Prop)
    (bl : b ∨ e = true) (br : b ∨ e = false)
    (cl : c ∨ f = true) (cr : c ∨ f = false)
    (mono : b → c → False) : False := by
  have hb : b := by
    rcases bl with h | he
    · exact h
    · rcases br with h | hf
      · exact h
      · rw [he] at hf; contradiction
  have hc : c := by
    rcases cl with h | he
    · exact h
    · rcases cr with h | hf
      · exact h
      · rw [he] at hf; contradiction
  exact mono hb hc

/-- In the reverse orientation, b0,b1 denote B on bde,bdf, and
    c0,c1 denote C on those same triples. The four first-step conditions
    force the side assignments when cross triples are unavailable.
    The cross cut then forbids the required triple of the other color. -/
theorem reverseOrientation (e f : Bool) (b0 b1 c0 c1 : Prop)
    (bl : b0 ∨ e = true) (br : b1 ∨ f = false)
    (cl : c1 ∨ f = true) (cr : c0 ∨ e = false)
    (mono : (b0 ∨ b1) → (c0 ∨ c1) → False)
    (forbidB : f = true → ¬b0)
    (forbidC : e = true → ¬c1) : False := by
  classical
  by_cases hb : b0 ∨ b1
  · have hc0 : ¬c0 := fun h => mono hb (Or.inl h)
    have hc1 : ¬c1 := fun h => mono hb (Or.inr h)
    have hf : f = true := cl.resolve_left hc1
    have he : e = false := cr.resolve_left hc0
    rcases bl with h | h
    · exact forbidB hf h
    · rw [he] at h; contradiction
  · have hb0 : ¬b0 := fun h => hb (Or.inl h)
    have hb1 : ¬b1 := fun h => hb (Or.inr h)
    have he : e = true := bl.resolve_left hb0
    have hf : f = false := br.resolve_left hb1
    rcases cl with h | h
    · exact forbidC he h
    · rw [hf] at h; contradiction

#print axioms sameOrientation
#print axioms reverseOrientation
end RainbowLinear108
