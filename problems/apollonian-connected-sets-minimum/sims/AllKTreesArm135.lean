import AllKTreesExchange135

/-! Concrete arm-validity layer for the uniform exchange. Every selected
positive interior position has a selected earlier neighbour within k,
or a selected root of rank at least its position. For finite subsets of
an ordered path arm this is equivalent to connectivity with the root. -/
namespace AllKTreesArm135
open AllKTreesExchange135

variable {R : Type}

def ArmValid (k : Nat) (rank : R → Nat) (S : R → Prop) (I : Nat → Prop) : Prop :=
  ∀ i, I i → 0 < i ∧
    ((∃ v, S v ∧ i ≤ rank v) ∨ (∃ a, I a ∧ a < i ∧ i ≤ a+k))

def RightValid (k m : Nat) (r : R → Nat) (c : Choice R Nat) (J : Nat → Prop) : Prop :=
  ∀ i, J i → 0 < i ∧
    ((∃ v, c.root v ∧ m+i ≤ r v) ∨
      (∃ a, c.left a ∧ m+i ≤ a+k) ∨
      (∃ b, J b ∧ b < i ∧ i ≤ b+k))

def TailWindow (k m j i : Nat) : Prop :=
  m - min m (k-j+1) < i ∧ i ≤ m

theorem image_left_subset (d : Data R Nat) (c : Choice R Nat) (i : Nat)
    (hi : (image d c).left i) : c.left i := by
  classical
  by_cases hc : meetsH d c
  · simpa [image, hc] using hi
  · have hh : (exchanged d c).left i := by simpa [image, hc] using hi
    exact hh.1

theorem image_left_earlier (d : Data R Nat) (c : Choice R Nat) (k m j i a : Nat)
    (hw : ∀ x, d.W x ↔ TailWindow k m j x)
    (hb : ∀ x, c.left x → x ≤ m)
    (hi : (image d c).left i) (ha : c.left a) (hai : a < i) :
    (image d c).left a := by
  classical
  by_cases hc : meetsH d c
  · simpa [image, hc] using ha
  · have hix : (exchanged d c).left i := by simpa [image, hc] using hi
    have hna : ¬ d.W a := by
      intro haw
      have haw' := (hw a).mp haw
      apply hix.2
      apply (hw i).mpr
      unfold TailWindow at *
      have hib := hb i hix.1
      omega
    simpa [image, hc] using (show (exchanged d c).left a from ⟨ha,hna⟩)

theorem image_meets_H (d : Data R Nat) (c : Choice R Nat) (hv : valid d c) :
    meetsH d (image d c) := by
  classical
  by_cases hc : meetsH d c
  · simpa [image, hc] using hc
  · simpa [image, hc] using H_after_exchange d c hv hc

-- The left arm remains valid after truncation and the terminal exchange.
theorem left_arm_valid (d : Data R Nat) (c : Choice R Nat) (k m j : Nat)
    (p r : R → Nat)
    (htr : ∀ v, min (p v) m = min (r v) m)
    (hw : ∀ x, d.W x ↔ TailWindow k m j x)
    (hb : ∀ x, c.left x → x ≤ m)
    (hv : ArmValid k r c.root c.left) :
    ArmValid k p (image d c).root (image d c).left := by
  intro i hi
  have hci := image_left_subset d c i hi
  rcases hv i hci with ⟨hip, hroot | ⟨a, ha, hai, hgap⟩⟩
  · rcases hroot with ⟨v,hv,hir⟩
    have hp := (truncated_attachment (p v) (r v) m i (htr v) (hb i hci)).mpr hir
    exact ⟨hip, Or.inl ⟨v,root_grows d c v hv,hp⟩⟩
  · exact ⟨hip, Or.inr ⟨a,image_left_earlier d c k m j i a hw hb hi ha hai,hai,hgap⟩⟩

-- The least selected right position certifies that a target choice has
-- either a selected reserved root or a selected terminal left position.
theorem seam_valid (d : Data R Nat) (c : Choice R Nat) (J : Nat → Prop)
    (k m j : Nat) (r : R → Nat)
    (hroot : ∃ v, c.root v)
    (hrk : ∀ v, r v ≤ k)
    (hb : ∀ x, c.left x → x ≤ m)
    (hR : ∀ v, d.reserved v ↔ m+j ≤ r v)
    (hw : ∀ x, d.W x ↔ TailWindow k m j x)
    (hj : J j) (hmin : ∀ i, J i → j ≤ i)
    (hv : RightValid k m r c J) (hl : ArmValid k r c.root c.left) :
    1 ≤ j ∧ j ≤ k ∧ valid d c := by
  rcases hv j hj with ⟨hjp, hRj | hLj | hJj⟩
  · rcases hRj with ⟨v,hv,hvr⟩
    exact ⟨hjp, by have h := hrk v; omega, hroot,
      Or.inr ⟨v,hv,(hR v).mpr hvr⟩⟩
  · rcases hLj with ⟨a,ha,hgap⟩
    have hab := hb a ha
    have hap := (hl a ha).1
    have hjk : j ≤ k := by omega
    have hW : d.W a := (hw a).mpr ⟨seam_hits_terminal_block m k j a hap hab hjp hjk hgap,hab⟩
    exact ⟨hjp,hjk,hroot,Or.inl ⟨a,ha,hW⟩⟩
  · rcases hJj with ⟨b,hb,hbj,_⟩
    have h := hmin b hb
    omega

-- Once the first right position is attached, every later one is valid:
-- any earlier attachment across the seam can be replaced by the least
-- selected right position itself, which is closer.
theorem right_arm_valid (d : Data R Nat) (c : Choice R Nat) (J : Nat → Prop)
    (k m j : Nat) (q r : R → Nat)
    (hrk : ∀ v, r v ≤ k)
    (hb : ∀ x, c.left x → x ≤ m)
    (hH : ∀ v, d.H v ↔ j ≤ q v)
    (hj : J j) (hmin : ∀ i, J i → j ≤ i)
    (hv : RightValid k m r c J) (hd : valid d c) :
    ArmValid k q (image d c).root J := by
  intro i hi
  have hji := hmin i hi
  rcases hv i hi with ⟨hip, hri | hli | hji'⟩
  · rcases hri with ⟨v,_,hvr⟩
    by_cases h : i = j
    · rcases image_meets_H d c hd with ⟨u,hu,huH⟩
      exact ⟨hip,Or.inl ⟨u,hu,h ▸ (hH u).mp huH⟩⟩
    · have hvrk := hrk v
      exact ⟨hip,Or.inr ⟨j,hj,by omega,by omega⟩⟩
  · rcases hli with ⟨a,ha,hgap⟩
    by_cases h : i = j
    · rcases image_meets_H d c hd with ⟨u,hu,huH⟩
      exact ⟨hip,Or.inl ⟨u,hu,h ▸ (hH u).mp huH⟩⟩
    · have hab := hb a ha
      exact ⟨hip,Or.inr ⟨j,hj,by omega,by omega⟩⟩
  · exact ⟨hip,Or.inr hji'⟩

-- The concrete validity theorem for a nonempty right block. The abstract
-- exchange injection and size preservation are imported, not assumed anew.
theorem two_arm_valid (d : Data R Nat) (c : Choice R Nat) (J : Nat → Prop)
    (k m j : Nat) (p q r : R → Nat)
    (hroot : ∃ v, c.root v)
    (hrk : ∀ v, r v ≤ k)
    (htr : ∀ v, min (p v) m = min (r v) m)
    (hb : ∀ x, c.left x → x ≤ m)
    (hH : ∀ v, d.H v ↔ j ≤ q v)
    (hR : ∀ v, d.reserved v ↔ m+j ≤ r v)
    (hw : ∀ x, d.W x ↔ TailWindow k m j x)
    (hj : J j) (hmin : ∀ i, J i → j ≤ i)
    (hl : ArmValid k r c.root c.left) (hv : RightValid k m r c J) :
    ArmValid k p (image d c).root (image d c).left ∧
      ArmValid k q (image d c).root J ∧ valid d c := by
  have hd := (seam_valid d c J k m j r hroot hrk hb hR hw hj hmin hv hl).2.2
  exact ⟨left_arm_valid d c k m j p r htr hw hb hl,
    right_arm_valid d c J k m j q r hrk hb hH hj hmin hv hd, hd⟩

-- The strict surplus witness is a valid source choice: a singleton root
-- of q-rank at least 1, an empty left arm, and right position 1.
theorem strict_source_witness (k : Nat) (p q : R → Nat) (v : R)
    (hq : 1 ≤ q v) :
    ArmValid k p (singletonChoice v : Choice R Nat).root (singletonChoice v : Choice R Nat).left ∧
    ArmValid k q (singletonChoice v : Choice R Nat).root (fun j => j=1) := by
  constructor
  · intro i hi
    exact False.elim hi
  · intro i hi
    have h : i=1 := hi
    exact ⟨by omega, Or.inl ⟨v,rfl,by omega⟩⟩

#print axioms two_arm_valid
#print axioms strict_source_witness
end AllKTreesArm135
