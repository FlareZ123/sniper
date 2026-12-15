import Std

namespace BExtensionHardness78
variable {V : Type}
abbrev Color := Fin 3
variable (Adj : V → V → Prop) (Left Right : V → Prop)
def Bipartition : Prop :=
  (∀ v, Left v ∨ Right v) ∧ (∀ v, ¬ (Left v ∧ Right v)) ∧
  (∀ u v, Adj u v → (Left u ∧ Right v) ∨ (Right u ∧ Left v))
def Independent (I : V → Prop) : Prop := ∀ u v, Adj u v → ¬ I u ∨ ¬ I v
def ValidColoring (c : V → Color) : Prop :=
  (∀ v, Left v → c v = 0 ∨ c v = 1) ∧
  (∀ v, Right v → c v = 0 ∨ c v = 2) ∧
  (∀ u v, Adj u v → c u ≠ c v)
def decode (c : V → Color) : V → Prop := fun v => c v = 0
noncomputable def encode (I : V → Prop) : V → Color := by
  classical
  exact fun v => if I v then 0 else if Left v then 1 else 2
theorem decode_independent {c : V → Color} (hc : ValidColoring Adj Left Right c) :
    Independent Adj (decode c) := by
  intro u v huv
  have hne := hc.2.2 u v huv
  by_cases hu : c u = 0
  · right
    intro hv
    exact hne (hu.trans hv.symm)
  · left
    exact hu
theorem encode_valid {I : V → Prop}
    (hb : Bipartition Adj Left Right) (hI : Independent Adj I) :
    ValidColoring Adj Left Right (encode Left I) := by
  constructor
  · intro v hv
    by_cases hI : I v <;> simp [encode, hI, hv]
  constructor
  · intro v hv
    have hnotL : ¬ Left v := by
      intro hL
      exact hb.2.1 v ⟨hL, hv⟩
    by_cases hI : I v <;> simp [encode, hI, hnotL]
  · intro u v huv
    rcases hb.2.2 u v huv with ⟨hLu,hRv⟩ | ⟨hRu,hLv⟩
    · have hnotLv : ¬ Left v := fun hL => hb.2.1 v ⟨hL, hRv⟩
      by_cases hu : I u
      · by_cases hv : I v
        · exact False.elim (hI u v huv |>.elim (fun h => h hu) (fun h => h hv))
        · simp [encode, hu, hv, hnotLv]
      · by_cases hv : I v
        · simp [encode, hu, hv, hLu]
        · simp [encode, hu, hv, hLu, hnotLv]
    · have hnotLu : ¬ Left u := fun hL => hb.2.1 u ⟨hL, hRu⟩
      by_cases hu : I u
      · by_cases hv : I v
        · exact False.elim (hI u v huv |>.elim (fun h => h hu) (fun h => h hv))
        · simp [encode, hu, hv, hLv]
      · by_cases hv : I v
        · simp [encode, hu, hv, hnotLu]
        · simp [encode, hu, hv, hnotLu, hLv]
theorem decode_encode {I : V → Prop} : decode (encode Left I) = I := by
  funext v
  apply propext
  constructor
  · intro h
    by_cases hI : I v
    · exact hI
    · by_cases hL : Left v <;> simp [decode, encode, hI, hL] at h
  · intro h
    simp [decode, encode, h]
theorem encode_decode {c : V → Color}
    (hb : Bipartition Adj Left Right)
    (hc : ValidColoring Adj Left Right c) :
    encode Left (decode c) = c := by
  classical
  funext v
  by_cases h0 : c v = 0
  · simp [encode, decode, h0]
  · by_cases hL : Left v
    · have hvals := hc.1 v hL
      rcases hvals with h | h
      · exact False.elim (h0 h)
      · simp [encode, decode, hL, h]
    · have hR : Right v := (hb.1 v).resolve_left hL
      have hvals := hc.2.1 v hR
      rcases hvals with h | h
      · exact False.elim (h0 h)
      · simp [encode, decode, hL, h]
structure Bijection (A B : Type) where
  forward : A → B
  backward : B → A
  forward_backward : ∀ a, backward (forward a) = a
  backward_forward : ∀ b, forward (backward b) = b
noncomputable def coloringBijection
    (hb : Bipartition Adj Left Right) :
    Bijection {c : V → Color // ValidColoring Adj Left Right c}
      {I : V → Prop // Independent Adj I} where
  forward c := ⟨decode c.1, decode_independent Adj Left Right c.2⟩
  backward I := ⟨encode Left I.1, encode_valid Adj Left Right hb I.2⟩
  forward_backward c := Subtype.ext (encode_decode Adj Left Right hb c.2)
  backward_forward I := Subtype.ext (decode_encode (Left := Left) (I := I.1))
end BExtensionHardness78
