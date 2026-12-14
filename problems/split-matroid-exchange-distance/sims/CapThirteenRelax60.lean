import Std.Tactic

set_option warningAsError true

namespace CapThirteenRelax60

/- Abstract selected-bundle compatibility, preserving the two orientations.
   On a nonreciprocal arc, the target's type-A modification leaves the
   extra row unused. Geometric justification belongs to the manuscript. -/
inductive Side where
  | X | Y
  deriving DecidableEq

def Side.flip : Side → Side
  | .X => .Y
  | .Y => .X

@[simp] theorem flip_flip (s : Side) : s.flip.flip = s := by cases s <;> rfl
@[simp] theorem flip_ne (s : Side) : s.flip ≠ s := by cases s <;> decide
@[simp] theorem ne_flip (s : Side) : s ≠ s.flip := by cases s <;> decide

def target {α : Type} (f h : α → α) : Side → α → α
  | .X => f
  | .Y => h

def compatible {α : Type} (f h : α → α) (S A : α → Prop)
    (o : α → Side) : Prop :=
  ∀ i, S i → S (target f h (o i) i) →
    o (target f h (o i) i) ≠ o i ∨
    (A (target f h (o i) i) ∧
      target f h (o i).flip (target f h (o i) i) ≠ i)

def bonus {α : Type} (f h : α → α) (S : α → Prop) (o : α → Side) : Prop :=
  ∃ i, S i ∧ S (target f h (o i) i)

/-- If all chosen bundles are reciprocal type A and no chosen arc currently
    has a selected target, an internal directed edge can be activated by
    changing only its source, or both endpoints when the edge is reciprocal. -/
theorem activate_internal {α : Type} [DecidableEq α]
    (f h : α → α) (S A : α → Prop) (o : α → Side)
    (allA : ∀ i, S i → A i)
    (zero : ∀ i, S i → ¬ S (target f h (o i) i))
    (i j : α) (s : Side) (hi : S i) (hj : S j) (hne : i ≠ j)
    (ht : target f h s i = j) :
    ∃ o' : α → Side, compatible f h S A o' ∧ bonus f h S o' := by
  by_cases hr : target f h s.flip j = i
  · let o' := fun x => if x = i then s else if x = j then s.flip else o x
    have oi : o' i = s := by simp [o']
    have oj : o' j = s.flip := by simp [o', Ne.symm hne]
    refine ⟨o', ?_, ⟨i, hi, ?_⟩⟩
    · intro x hx hxt
      by_cases xi : x = i
      · subst x
        rw [oi, ht]
        exact Or.inl (by rw [oj]; exact flip_ne s)
      · by_cases xj : x = j
        · subst x
          rw [oj, flip_flip, hr]
          exact Or.inl (by rw [oi]; exact ne_flip s)
        · have ox : o' x = o x := by simp [o', xi, xj]
          rw [ox] at hxt
          exact False.elim (zero x hx hxt)
    · rw [oi, ht]; exact hj
  · let o' := fun x => if x = i then s else o x
    have oi : o' i = s := by simp [o']
    have oj : o' j = o j := by simp [o', Ne.symm hne]
    refine ⟨o', ?_, ⟨i, hi, ?_⟩⟩
    · intro x hx hxt
      by_cases xi : x = i
      · subst x
        rw [oi, ht]
        exact Or.inr ⟨allA j hj, hr⟩
      · have ox : o' x = o x := by simp [o', xi]
        rw [ox] at hxt
        exact False.elim (zero x hx hxt)
    · rw [oi, ht]; exact hj

/-- Actual extra-row alignment is precisely reciprocity of the bundle maps.
    `r,p` are X primary tail/partner and `j,q` the Y tail/partner.
    The noncoincidence premise excludes a common unordered partner pair. -/
theorem reciprocal_row {β ρ : Type} (r p j q : β → ρ) (f h : β → β)
    (Pmem : ∀ i, j i = r (f i) ∨ j i = p (f i))
    (Qmem : ∀ i, r i = j (h i) ∨ r i = q (h i))
    (uniqueQ : ∀ i l, (j i = j l ∨ j i = q l) → i = l)
    (noncoincident : ∀ i l, ¬ (r i = q l ∧ p i = j l)) (i : β) :
    h (f i) = i ↔ j i = r (f i) := by
  constructor
  · intro hh
    rcases Pmem i with hp | hp
    · exact hp
    · rcases Qmem (f i) with hq | hq
      · rw [hh] at hq
        exact hq.symm
      · rw [hh] at hq
        exact False.elim (noncoincident (f i) i ⟨hq, hp.symm⟩)
  · intro hp
    have H := Qmem (f i)
    rw [← hp] at H
    exact (uniqueQ i (h (f i)) H).symm

def used {β ρ : Type} (r p j : β → ρ) (A : β → Prop) (i : β) (x : ρ) : Prop :=
  x = r i ∨ (¬ A i ∧ x = p i) ∨ x = j i

/-- The extra row of a chosen X modification cannot meet the primary rows of
    another chosen X modification when the relaxed directed rule holds. -/
theorem extra_avoids_primary {β ρ : Type} (r p j : β → ρ) (f h : β → β)
    (A : β → Prop)
    (Pmem : ∀ i, j i = r (f i) ∨ j i = p (f i))
    (Pdisj : ∀ i l, i ≠ l → ∀ x, (x = r i ∨ x = p i) →
       ¬ (x = r l ∨ x = p l))
    (recip : ∀ i, h (f i) = i ↔ j i = r (f i))
    (a b : β) (rule : f a = b → A b ∧ h b ≠ a) :
    ¬ (j a = r b ∨ (¬ A b ∧ j a = p b)) := by
  intro hit
  have hit' : j a = r b ∨ j a = p b := by
    rcases hit with z | z
    · exact Or.inl z
    · exact Or.inr z.2
  have fb : f a = b := by
    classical
    by_cases hn : f a = b
    · exact hn
    · exact False.elim ((Pdisj (f a) b hn (j a) (Pmem a)) hit')
  obtain ⟨Ab, nrec⟩ := rule fb
  rcases hit with eqr | eqp
  · have eqrf : j a = r (f a) := by rw [fb]; exact eqr
    have hh := (recip a).2 eqrf
    rw [fb] at hh
    exact nrec hh
  · exact eqp.1 Ab

/-- Pairwise row-disjointness of same-orientation modifications under the
    relaxed compatibility test. This includes mutual f-arcs (two-cycles):
    each directed rule is required separately. -/
theorem disjoint_used {β ρ : Type} (r p j : β → ρ) (f h : β → β)
    (A : β → Prop)
    (Pmem : ∀ i, j i = r (f i) ∨ j i = p (f i))
    (Pdisj : ∀ i l, i ≠ l → ∀ x, (x = r i ∨ x = p i) →
       ¬ (x = r l ∨ x = p l))
    (recip : ∀ i, h (f i) = i ↔ j i = r (f i))
    (j_inj : Function.Injective j) (a b : β) (hne : a ≠ b)
    (ab : f a = b → A b ∧ h b ≠ a)
    (ba : f b = a → A a ∧ h a ≠ b) :
    ∀ x, used r p j A a x → ¬ used r p j A b x := by
  intro x ha hb
  have ea := extra_avoids_primary r p j f h A Pmem Pdisj recip a b ab
  have eb := extra_avoids_primary r p j f h A Pmem Pdisj recip b a ba
  rcases ha with har | ⟨han, hap⟩ | haj <;>
    rcases hb with hbr | ⟨hbn, hbp⟩ | hbj
  · exact Pdisj a b hne x (Or.inl har) (Or.inl hbr)
  · exact Pdisj a b hne x (Or.inl har) (Or.inr hbp)
  · exact eb (Or.inl (hbj.symm.trans har))
  · exact Pdisj a b hne x (Or.inr hap) (Or.inl hbr)
  · exact Pdisj a b hne x (Or.inr hap) (Or.inr hbp)
  · exact eb (Or.inr ⟨han, hbj.symm.trans hap⟩)
  · exact ea (Or.inl (haj.symm.trans hbr))
  · exact ea (Or.inr ⟨hbn, haj.symm.trans hbp⟩)
  · exact hne (j_inj (haj.symm.trans hbj))

/-- Pigeonhole: a selected list and its injective image are disjoint only if
    at most half the finite universe is selected. -/
theorem no_internal_card {g : Nat} (f : Fin g → Fin g)
    (hf : Function.Injective f) (S : List (Fin g)) (hn : S.Nodup)
    (outside : ∀ i ∈ S, f i ∉ S) : 2*S.length ≤ g := by
  have hm : (S.map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    apply hn.imp
    intro a b hab heq
    exact hab (hf heq)
  have happ : (S ++ S.map f).Nodup := by
    rw [List.nodup_append]
    refine ⟨hn, hm, ?_⟩
    intro a ha b hb eq
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hb
    exact outside i hi (eq ▸ ha)
  have hh := happ.length_le_of_subset (l₂ := List.finRange g)
    (fun z _ => List.mem_finRange z)
  simp only [List.length_append, List.length_map, List.length_finRange] at hh
  omega

/-- Exact budget for the enhanced count. S is additional omissions, D counts
    chosen arcs whose target bundle is already modified in either orientation. -/
theorem route_score (k c M B D S C W : Int)
    (cost : C ≤ k-c-(M-B)-S) (disc : W ≤ 2*k-B+S)
    (omissions : S ≤ M-D) (hard : 9*C+10*W-27*k ≥ -16) :
    8*M+B+D ≤ 2*k+16-9*c := by omega

theorem k52_large (M B D : Int) (hm : 15 ≤ M) (hb : 0 ≤ B)
    (hd : 0 ≤ D) (budget : 8*M+B+D ≤ 120) :
    M = 15 ∧ B = 0 ∧ D = 0 := by omega

theorem k52_triangle_pair (del Mrem : Int) (delbound : del ≤ 5)
    (rem : 3*Mrem ≥ 42-del) : 2+Mrem ≥ 15 := by omega

theorem k52_six_pair (Mrem : Int) (strict : 12 < Mrem) :
    2+Mrem ≥ 15 := by omega

theorem k52_Blarge (B s total : Int) (hB : 8 ≤ B) (hs : s ≤ B)
    (reward : total ≥ 42-s+2*B) : total > 6*8 := by omega

theorem k52_triangle_small (B s total : Int) (hB : 2 ≤ B) (hs : s ≤ B)
    (reward : total ≥ 36-s+2*B) : total > 6*6 := by omega

theorem k52_A_density (A B BX : Int) (hB : B ≤ 6) (hBX : BX ≤ B)
    (n : 2*A+B = 42) : A > 2*BX := by omega

theorem k54_two_triangle_pairs (Mrem : Int) (h : 3*Mrem ≥ 44-10) :
    4+Mrem ≥ 16 := by omega

theorem k54_three_prisms (Mrem : Int) (h : 3*Mrem ≥ 44-18) :
    18*3+8*Mrem > 124 := by omega

theorem k54_common (B total : Int) (hb : 10 ≤ B)
    (h : total ≥ 44-2*10+2*B) : total > 40 := by omega

#print axioms activate_internal
#print axioms reciprocal_row
#print axioms extra_avoids_primary
#print axioms disjoint_used
#print axioms no_internal_card
#print axioms route_score
#print axioms k52_large
#print axioms k52_triangle_pair
#print axioms k52_six_pair
#print axioms k52_Blarge
#print axioms k52_triangle_small
#print axioms k52_A_density
#print axioms k54_two_triangle_pairs
#print axioms k54_three_prisms
#print axioms k54_common
end CapThirteenRelax60
