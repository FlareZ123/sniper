import Std
open Lean.Grind
namespace SupportFin

def p (b1 b2 b3 b4 : Bool) (j i : Fin 5) : Bool :=
  match (i.val + 5 - j.val) % 5 with
  | 1 => b1
  | 2 => b2
  | 3 => b3
  | 4 => b4
  | _ => false

def out (j k i : Fin 5) : Prop := i ≠ j ∧ i ≠ k
instance (j k i : Fin 5) : Decidable (out j k i) := inferInstanceAs (Decidable (i ≠ j ∧ i ≠ k))

def badPair (b1 b2 b3 b4 : Bool) (j k : Fin 5) : Prop :=
  j ≠ k ∧
  (∃ i : Fin 5, out j k i ∧ p b1 b2 b3 b4 j i = true) ∧
  (∃ i : Fin 5, out j k i ∧ p b1 b2 b3 b4 k i = true) ∧
  ((∃ i : Fin 5, out j k i ∧ p b1 b2 b3 b4 j i ≠ p b1 b2 b3 b4 k i) ∨
    ∃ i1 i2 i3 : Fin 5,
      i1 ≠ i2 ∧ i1 ≠ i3 ∧ i2 ≠ i3 ∧
      out j k i1 ∧ out j k i2 ∧ out j k i3 ∧
      p b1 b2 b3 b4 j i1 = true ∧ p b1 b2 b3 b4 j i2 = true ∧ p b1 b2 b3 b4 j i3 = true)
instance (b1 b2 b3 b4 : Bool) (j k : Fin 5) : Decidable (badPair b1 b2 b3 b4 j k) := by unfold badPair; infer_instance

theorem every_nonzero_pattern (b1 b2 b3 b4 : Bool) :
  (b1 = true ∨ b2 = true ∨ b3 = true ∨ b4 = true) →
  ∃ j k : Fin 5, badPair b1 b2 b3 b4 j k := by
  cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> decide
#print axioms every_nonzero_pattern
variable {F : Type} [Field F]

theorem same_support {ι : Type} (a b : ι → F)
    (h : ∀ i j, i ≠ j → a i * b j + a j * b i = 0)
    (ha : ∃ i, a i ≠ 0) (hb : ∃ i, b i ≠ 0) (i : ι) :
    a i = 0 ↔ b i = 0 := by
  constructor
  · intro h0
    by_cases hn : b i = 0
    · exact hn
    · exfalso
      obtain ⟨j,hj⟩ := ha
      have hij : i ≠ j := by intro e; subst j; contradiction
      have e := h i j hij
      rw [h0, Semiring.zero_mul] at e
      have e' : a j * b i = 0 := by grind
      rcases Field.of_mul_eq_zero e' with h' | h' <;> contradiction
  · intro h0
    by_cases hn : a i = 0
    · exact hn
    · exfalso
      obtain ⟨j,hj⟩ := hb
      have hij : i ≠ j := by intro e; subst j; contradiction
      have e := h i j hij
      rw [h0, Semiring.mul_zero, Semiring.add_zero] at e
      rcases Field.of_mul_eq_zero e with h' | h' <;> contradiction

theorem no_three (a1 a2 a3 b1 b2 b3 : F)
    (h12 : a1*b2 + a2*b1 = 0)
    (h13 : a1*b3 + a3*b1 = 0)
    (h23 : a2*b3 + a3*b2 = 0)
    (ha2 : a2 ≠ 0) (ha3 : a3 ≠ 0) (hb1 : b1 ≠ 0)
    (htwo : (2 : F) ≠ 0) : False := by
  have hz : (2:F)*a2*a3*b1 = 0 := by grind
  rcases Field.of_mul_eq_zero hz with h | h <;> try contradiction
  rcases Field.of_mul_eq_zero h with h | h <;> try contradiction
  rcases Field.of_mul_eq_zero h with h | h <;> contradiction

theorem p_false : ∀ j i : Fin 5, p false false false false j i = false := by decide

theorem cyclic_field_rigidity (s : Fin 5 → Fin 5 → F)
    (b1 b2 b3 b4 : Bool)
    (hp : ∀ j i : Fin 5, j ≠ i → (s j i ≠ 0 ↔ p b1 b2 b3 b4 j i = true))
    (hc : ∀ j k i l : Fin 5, j ≠ k → out j k i → out j k l → i ≠ l →
       s j i * s k l + s j l * s k i = 0)
    (htwo : (2 : F) ≠ 0) : ∀ j i : Fin 5, j ≠ i → s j i = 0 := by
  intro j i hji
  by_cases hz : s j i = 0
  · exact hz
  · exfalso
    have hb := (hp j i hji).mp hz
    have hnonempty : b1 = true ∨ b2 = true ∨ b3 = true ∨ b4 = true := by
      cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> simp_all [p_false]
    obtain ⟨r,t,hrt,⟨ia,haout,hap⟩,⟨ib,hbout,hbp⟩,hbad⟩ :=
      every_nonzero_pattern b1 b2 b3 b4 hnonempty
    let I := { z : Fin 5 // out r t z }
    let a : I → F := fun z => s r z.val
    let b : I → F := fun z => s t z.val
    have hca : ∀ u v : I, u ≠ v → a u * b v + a v * b u = 0 := by
      intro u v huv
      apply hc r t u.val v.val hrt u.property v.property
      intro e; exact huv (Subtype.ext e)
    have ha : ∃ z : I, a z ≠ 0 := ⟨⟨ia,haout⟩, (hp r ia (Ne.symm haout.1)).mpr hap⟩
    have hb' : ∃ z : I, b z ≠ 0 := ⟨⟨ib,hbout⟩, (hp t ib (Ne.symm hbout.2)).mpr hbp⟩
    have same := same_support a b hca ha hb'
    cases hbad with
    | inl h =>
      obtain ⟨z,hout,hdiff⟩ := h
      have he := same ⟨z,hout⟩
      have hr := hp r z (Ne.symm hout.1)
      have ht := hp t z (Ne.symm hout.2)
      cases hpr : p b1 b2 b3 b4 r z <;> cases hpt : p b1 b2 b3 b4 t z <;> grind
    | inr h =>
      obtain ⟨u,v,w,huv,huw,hvw,hu,hv,hw,hpu,hpv,hpw⟩ := h
      have hau : s r u ≠ 0 := (hp r u (Ne.symm hu.1)).mpr hpu
      have hav : s r v ≠ 0 := (hp r v (Ne.symm hv.1)).mpr hpv
      have haw : s r w ≠ 0 := (hp r w (Ne.symm hw.1)).mpr hpw
      have hbu : s t u ≠ 0 := by
        intro e
        exact hau ((same ⟨u,hu⟩).mpr e)
      exact no_three (s r u) (s r v) (s r w) (s t u) (s t v) (s t w)
        (hc r t u v hrt hu hv huv) (hc r t u w hrt hu hw huw)
        (hc r t v w hrt hv hw hvw) hav haw hbu htwo

#print axioms same_support
#print axioms no_three
#print axioms cyclic_field_rigidity
end SupportFin
