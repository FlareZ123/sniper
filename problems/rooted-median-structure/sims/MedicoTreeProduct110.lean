import MedicoUnrestrictedProduct110

namespace MedicoTreeProduct110
open MedicoUnrestrictedProduct110

/-- A protected update uses the upper protector for a meet at e, and the
lower protector for a join at e. Outside e the two protectors are identical. -/
def protectedStep {I : Type} {A : I → Type} (L : (i : I) → Ops (A i))
    (e : I) (lo hi : (i : I) → A i) (r : I → Bool) (x : (i : I) → A i) :
    (i : I) → A i :=
  mix L r x (if r e then lo else hi)

theorem protected_preserve {I : Type} {A : I → Type} (L : (i : I) → Ops (A i))
    (e : I) (lo hi target x : (i : I) → A i) (r : I → Bool)
    (hlo : (L e).sup (target e) (lo e) = target e)
    (hhi : (L e).inf (target e) (hi e) = target e)
    (hx : x e = target e) : protectedStep L e lo hi r x e = target e := by
  cases h : r e <;> simp [protectedStep, mix, h, hx, hlo, hhi]

theorem step_off {I : Type} {A : I → Type} (L : (i : I) → Ops (A i))
    (e j : I) (lo hi target x : (i : I) → A i) (r : I → Bool)
    (hl : lo j = target j) (hh : hi j = target j) :
    protectedStep L e lo hi r x j =
      if r j then (L j).sup (x j) (target j) else (L j).inf (x j) (target j) := by
  cases he : r e <;> cases hj : r j <;> simp [protectedStep, mix, he, hj, hl, hh]

/-- Finite protected reset in arbitrary (possibly nondistributive) lattices.
The protected coordinate is fixed while the root-selected operations set all
other coordinates to the common off-coordinate value of the two protectors. -/
theorem protected_reset {I : Type} {A : I → Type} (L : (i : I) → Ops (A i))
    (e : I) (coords : List I) (complete : ∀ i, i ∈ coords)
    (R : (I → Bool) → Prop) (C : ((i : I) → A i) → Prop)
    (vary : ∀ i b, ∃ r, R r ∧ r i = b)
    (closed : ∀ r x y, R r → C x → C y → C (mix L r x y))
    (lo hi target x : (i : I) → A i) (hloC : C lo) (hhiC : C hi) (hxC : C x)
    (hlo : (L e).sup (target e) (lo e) = target e)
    (hhi : (L e).inf (target e) (hi e) = target e)
    (off : ∀ j, j ≠ e → lo j = target j ∧ hi j = target j)
    (hx : x e = target e) : C target := by
  classical
  have stepC : ∀ r z, R r → C z → C (protectedStep L e lo hi r z) := by
    intro r z hr hz
    unfold protectedStep
    apply closed r z _ hr hz
    split <;> assumption
  have step_keep : ∀ r z j, z j = target j →
      protectedStep L e lo hi r z j = target j := by
    intro r z j hj
    by_cases hje : j = e
    · subst j; exact protected_preserve L e lo hi target z r hlo hhi hj
    · rw [step_off L e j lo hi target z r (off j hje).1 (off j hje).2, hj]
      split <;> simp [L j |>.sup_idem, L j |>.inf_idem]
  have step_set : ∀ z j, C z → z e = target e →
      ∃ z', C z' ∧ z' j = target j ∧
        (∀ i, z i = target i → z' i = target i) := by
    intro z j hz he
    by_cases hje : j = e
    · subst j
      exact ⟨z, hz, he, fun _ h => h⟩
    obtain ⟨r, hr, hrj⟩ := vary j false
    obtain ⟨s, hs, hsj⟩ := vary j true
    let z1 := protectedStep L e lo hi r z
    let z2 := protectedStep L e lo hi s z1
    have hz1 : C z1 := stepC r z hr hz
    have hz2 : C z2 := stepC s z1 hs hz1
    refine ⟨z2, hz2, ?_, ?_⟩
    · have h1 : z1 j = (L j).inf (z j) (target j) := by
        simp [z1, step_off L e j lo hi target z r (off j hje).1 (off j hje).2, hrj]
      have h2 : z2 j = (L j).sup (z1 j) (target j) := by
        simp [z2, step_off L e j lo hi target z1 s (off j hje).1 (off j hje).2, hsj]
      rw [h2, h1, (L j).sup_comm, (L j).inf_comm, (L j).sup_inf]
    · intro i hi0
      exact step_keep s z1 i (step_keep r z i hi0)
  have iter : ∀ (cs : List I) z, C z → z e = target e →
      ∃ z', C z' ∧ (∀ j, j ∈ cs → z' j = target j) ∧
        (∀ j, z j = target j → z' j = target j) := by
    intro cs
    induction cs with
    | nil =>
      intro z hz he
      exact ⟨z,hz,by simp,fun _ h => h⟩
    | cons j cs ih =>
      intro z hz he
      obtain ⟨z1,hz1,hj,hkeep⟩ := step_set z j hz he
      obtain ⟨z2,hz2,hcs,hkeep2⟩ := ih z1 hz1 (hkeep e he)
      refine ⟨z2,hz2,?_,fun i h => hkeep2 i (hkeep i h)⟩
      intro i hi
      rcases List.mem_cons.mp hi with hij | hi
      · subst i
        exact hkeep2 j hj
      · exact hcs i hi
  obtain ⟨z,hz,hall,_⟩ := iter coords x hxC hx
  have heq : z = target := funext (fun i => hall i (complete i))
  simpa [heq] using hz

/-- Integer component objective. A nonempty subforest of a weight-two
component never beats the full component when P >= 4. -/
theorem full_component_dominates (P z r zs rs s : Int)
    (hp : 4 ≤ P) (hz : zs ≤ z) (hr : rs ≤ r) (hs : 1 ≤ s) :
    (4-P)*z+2-r ≤ (4-P)*zs+2*s-rs := by
  have hm := Int.mul_le_mul_of_nonneg_left hz (show 0 ≤ P-4 by omega)
  have he1 : (4-P)*z = -((P-4)*z) := by
    rw [← Int.neg_mul]; congr 1; omega
  have he2 : (4-P)*zs = -((P-4)*zs) := by
    rw [← Int.neg_mul]; congr 1; omega
  omega

theorem p3_nonempty_cost (z r s : Int) (hr : r ≤ z+s) (hs : 1 ≤ s) :
    1 ≤ z+2*s-r := by omega

theorem p6_full_nonpositive (P z r : Int)
    (hp : 6 ≤ P) (hz : 1 ≤ z) (hr : 0 ≤ r) : (4-P)*z+2-r ≤ 0 := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 2 ≤ P-4 by omega) (show 0 ≤ z by omega)
  have he : (4-P)*z = -((P-4)*z) := by
    rw [← Int.neg_mul]; congr 1; omega
  omega

theorem p7_full_strict (P z r : Int)
    (hp : 7 ≤ P) (hz : 1 ≤ z) (hr : 0 ≤ r) : (4-P)*z+2-r < 0 := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 3 ≤ P-4 by omega) (show 0 ≤ z by omega)
  have he : (4-P)*z = -((P-4)*z) := by
    rw [← Int.neg_mul]; congr 1; omega
  omega

/-- Paying virtual incidence cost by surplus of the actual lattice segments. -/
theorem dummy_cost_paid (P B x X L V D t : Int)
    (hp : 3 ≤ P) (hV : 0 ≤ V) (hX : 0 ≤ X) (hx : V+t ≤ x)
    (hport : D ≤ L+X+3*V) : P*B+P*t+D ≤ P*(B+x+X)+L := by
  have hm1 := Int.mul_le_mul_of_nonneg_left hx (show 0 ≤ P by omega)
  have hm2 := Int.mul_le_mul_of_nonneg_right hp hV
  have hm3 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ P by omega) hX
  simp only [Int.mul_add, Int.one_mul] at hm1 hm3 ⊢
  omega

/-- Component counts via the elementary forest vertex-edge identity. -/
theorem union_component_count (v1 e1 v2 e2 shared c1 c2 c : Int)
    (h1 : c1 = v1-e1) (h2 : c2 = v2-e2)
    (h : c = (v1+v2-shared)-(e1+e2)) : c = c1+c2-shared := by omega

theorem rank_spans_cover (w x d P : Nat)
    (hp : P ≤ 2) (_hw : w = 2 ∨ 3 ≤ w)
    (hs : if w = 2 then (x = 0 → 4 ≤ d) else
      ((x = 0 → 4 ≤ d) ∧ (x = 1 → 2 ≤ d))) :
    P*(if w = 2 then 1 else 2) ≤ P*x+d := by
  by_cases h2 : w = 2
  · simp [h2] at hs ⊢
    by_cases hx : x = 0
    · simp [hx]; have := hs hx; omega
    · have hm := Nat.mul_le_mul_left P (show 1 ≤ x by omega)
      simp at hm
      omega
  · simp [h2] at hs ⊢
    by_cases hx0 : x = 0
    · simp [hx0]; have := hs.1 hx0; omega
    by_cases hx1 : x = 1
    · simp [hx1]; have := hs.2 hx1; omega
    have hm := Nat.mul_le_mul_left P (show 2 ≤ x by omega)
    omega

#print axioms protected_reset
#print axioms full_component_dominates
#print axioms p3_nonempty_cost
#print axioms p6_full_nonpositive
#print axioms p7_full_strict
#print axioms dummy_cost_paid
#print axioms union_component_count
#print axioms rank_spans_cover
end MedicoTreeProduct110
