import Std
import Std.Tactic
set_option maxHeartbeats 2000000
set_option maxRecDepth 20000

namespace OrbitAbelian8
abbrev G := Fin 16
def addG (x y : G) : G :=
  ⟨(x.val % 8 + y.val % 8) % 8 + 8 * ((x.val / 8 + y.val / 8) % 2), by omega⟩
def dbl (x : G) : G := addG x x
def negG (x : G) : G :=
  ⟨(8 - x.val % 8) % 8 + 8 * (x.val / 8), by omega⟩

theorem add_assoc : ∀ x y z : G, addG (addG x y) z = addG x (addG y z) := by decide +kernel
theorem add_comm : ∀ x y : G, addG x y = addG y x := by decide +kernel
theorem add_zero : ∀ x : G, addG x 0 = x := by decide +kernel
theorem add_neg : ∀ x : G, addG x (negG x) = 0 := by decide +kernel

structure Sub where
  mem : G → Prop
  zero_mem : mem 0
  add_mem : ∀ x y, mem x → mem y → mem (addG x y)
  neg_mem : ∀ x, mem x → mem (negG x)

structure Aut where
  f : G → G
  inj : Function.Injective f
  surj : Function.Surjective f
  add_map : ∀ x y, f (addG x y) = addG (f x) (f y)

def Aut.id : Aut := ⟨fun x => x, fun _ _ h => h, fun y => ⟨y,rfl⟩, by intros; rfl⟩
def Aut.comp (g f : Aut) : Aut :=
  ⟨g.f ∘ f.f, fun _ _ h => f.inj (g.inj h),
    fun y => by
      obtain ⟨x,hx⟩ := g.surj y
      obtain ⟨z,hz⟩ := f.surj x
      exact ⟨z, by simp [hz,hx]⟩,
    fun x y => by simp [f.add_map,g.add_map]⟩

theorem Aut.zero_map (f : Aut) : f.f 0 = 0 := by
  have h := f.add_map 0 0
  have hd : addG (0:G) 0 = 0 := by decide
  rw [hd] at h
  have aux : ∀ x : G, x = addG x x → x = 0 := by decide +kernel
  exact aux _ h

theorem Aut.dbl_map (f : Aut) (x : G) : f.f (dbl x) = dbl (f.f x) := f.add_map x x
def InTwo (x : G) : Prop := ∃ y : G, dbl y = x
instance (x : G) : Decidable (InTwo x) := by unfold InTwo; infer_instance

theorem Aut.inTwo_iff (f : Aut) (x : G) : InTwo (f.f x) ↔ InTwo x := by
  constructor
  · intro ⟨y,hy⟩
    obtain ⟨z,hz⟩ := f.surj y
    refine ⟨z, f.inj ?_⟩
    rw [f.dbl_map, hz, hy]
  · intro ⟨y,hy⟩
    exact ⟨f.f y, by rw [←f.dbl_map,hy]⟩

noncomputable def Aut.inv (f : Aut) : Aut := by
  let g : G → G := fun y => Classical.choose (f.surj y)
  have hg (y : G) : f.f (g y) = y := Classical.choose_spec (f.surj y)
  refine ⟨g, ?_, ?_, ?_⟩
  · intro x y he
    have := congrArg f.f he
    rwa [hg,hg] at this
  · intro x
    exact ⟨f.f x, f.inj (hg _)⟩
  · intro x y
    apply f.inj
    rw [hg, f.add_map,hg,hg]

theorem Aut.inv_apply (f : Aut) (x : G) : f.inv.f (f.f x) = x := by
  exact f.inj (Classical.choose_spec (f.surj (f.f x)))

def OrbLE (H K : Sub) : Prop := ∃ f : Aut, ∀ x, H.mem x → K.mem (f.f x)
theorem orb_refl (H : Sub) : OrbLE H H := ⟨Aut.id, fun _ h => h⟩
theorem orb_trans {H K L : Sub} (h : OrbLE H K) (k : OrbLE K L) : OrbLE H L := by
  obtain ⟨f,hf⟩ := h
  obtain ⟨g,hg⟩ := k
  exact ⟨g.comp f, fun x hx => hg _ (hf _ hx)⟩

def aP (x : G) : Prop := x = 0 ∨ x = 8
def bP (x : G) : Prop := x = 0 ∨ x = 2 ∨ x = 4 ∨ x = 6
def cP (x : G) : Prop := x = 0 ∨ x = 10 ∨ x = 4 ∨ x = 14
def dP (x : G) : Prop := x.val % 2 = 0
def zP (x : G) : Prop := x = 0
instance (x : G) : Decidable (aP x) := by unfold aP; infer_instance
instance (x : G) : Decidable (bP x) := by unfold bP; infer_instance
instance (x : G) : Decidable (cP x) := by unfold cP; infer_instance
instance (x : G) : Decidable (dP x) := by unfold dP; infer_instance
instance (x : G) : Decidable (zP x) := by unfold zP; infer_instance

def A : Sub := ⟨aP, by decide, by decide +kernel, by decide +kernel⟩
def B : Sub := ⟨bP, by decide, by decide +kernel, by decide +kernel⟩
def C : Sub := ⟨cP, by decide, by decide +kernel, by decide +kernel⟩
def D : Sub := ⟨dP, by decide, by decide +kernel, by decide +kernel⟩
def Z : Sub := ⟨zP, by decide, by decide +kernel, by decide +kernel⟩

theorem B_le_D : OrbLE B D := ⟨Aut.id, by
  change ∀ x : G, bP x → dP x
  decide +kernel⟩
theorem C_le_D : OrbLE C D := ⟨Aut.id, by
  change ∀ x : G, cP x → dP x
  decide +kernel⟩

theorem common_lower {H K : Sub}
    (hA : OrbLE H A) (hK : OrbLE H K)
    (test : ∀ x, K.mem x → dbl x = 0 → InTwo x) : OrbLE H Z := by
  obtain ⟨f,hf⟩ := hA
  obtain ⟨g,hg⟩ := hK
  refine ⟨f, ?_⟩
  intro x hx
  have ha := hf x hx
  change aP (f.f x) at ha
  change f.f x = 0
  rcases ha with hz | h8
  · exact hz
  · exfalso
    have hd : dbl x = 0 := f.inj (by
      rw [f.dbl_map,h8,f.zero_map]
      decide)
    have hgd : dbl (g.f x) = 0 := by rw [←g.dbl_map,hd,g.zero_map]
    have ht := test _ (hg _ hx) hgd
    have ht' := (f.inTwo_iff x).2 ((g.inTwo_iff x).1 ht)
    rw [h8] at ht'
    exact (by decide : ¬ InTwo (8:G)) ht'

theorem lower_AB {H : Sub} (hA : OrbLE H A) (hB : OrbLE H B) : OrbLE H Z :=
  common_lower hA hB (by change ∀ x : G, bP x → dbl x = 0 → InTwo x; decide +kernel)
theorem lower_AC {H : Sub} (hA : OrbLE H A) (hC : OrbLE H C) : OrbLE H Z :=
  common_lower hA hC (by change ∀ x : G, cP x → dbl x = 0 → InTwo x; decide +kernel)

theorem upper_between {H : Sub}
    (hB : OrbLE B H) (hC : OrbLE C H) (hD : OrbLE H D) : OrbLE A H := by
  obtain ⟨f,hf⟩ := hB
  obtain ⟨g,hg⟩ := hC
  obtain ⟨u,hu⟩ := hD
  let b := u.f (f.f 2)
  let c := u.f (g.f 10)
  have hb : H.mem (f.f 2) := hf 2 (by change bP 2; decide)
  have hc : H.mem (g.f 10) := hg 10 (by change cP 10; decide)
  have hbd : dP b := hu _ hb
  have hcd : dP c := hu _ hc
  have hb2 : InTwo b := (u.inTwo_iff _).2 ((f.inTwo_iff _).2 (by decide))
  have hc2 : ¬ InTwo c := fun ht =>
    (by decide : ¬ InTwo (10:G)) ((g.inTwo_iff _).1 ((u.inTwo_iff _).1 ht))
  have hbne : dbl b ≠ 0 := by
    intro hz
    have hh : u.f (f.f (dbl 2)) = 0 := by rw [f.dbl_map,u.dbl_map]; exact hz
    have hh' : u.f (f.f (dbl 2)) = u.f (f.f 0) := by rw [f.zero_map,u.zero_map]; exact hh
    exact (by decide : dbl (2:G) ≠ 0) (f.inj (u.inj hh'))
  have hcne : dbl c ≠ 0 := by
    intro hz
    have hh : u.f (g.f (dbl 10)) = 0 := by rw [g.dbl_map,u.dbl_map]; exact hz
    have hh' : u.f (g.f (dbl 10)) = u.f (g.f 0) := by rw [g.zero_map,u.zero_map]; exact hh
    exact (by decide : dbl (10:G) ≠ 0) (g.inj (u.inj hh'))
  have cover : ∀ b c : G, dP b → dP c → InTwo b → ¬ InTwo c →
      dbl b ≠ 0 → dbl c ≠ 0 →
      addG b c = 8 ∨ addG (addG b (dbl b)) c = 8 := by decide +kernel
  have h8 : H.mem (u.inv.f 8) := by
    rcases cover b c hbd hcd hb2 hc2 hbne hcne with h | h
    · have hmap : u.f (addG (f.f 2) (g.f 10)) = 8 := by
        rw [u.add_map]; exact h
      rw [←hmap,u.inv_apply]
      exact H.add_mem _ _ hb hc
    · have hmap : u.f (addG (addG (f.f 2) (dbl (f.f 2))) (g.f 10)) = 8 := by
        rw [u.add_map,u.add_map,u.dbl_map]; exact h
      rw [←hmap,u.inv_apply]
      exact H.add_mem _ _ (H.add_mem _ _ hb (H.add_mem _ _ hb hb)) hc
  refine ⟨u.inv, fun x hx => ?_⟩
  change aP x at hx
  rcases hx with hx | hx
  · rw [hx,u.inv.zero_map]
    exact H.zero_mem
  · rwa [hx]

theorem not_A_le_Z : ¬ OrbLE A Z := by
  intro ⟨f,hf⟩
  have h : f.f 8 = 0 := hf 8 (by change aP 8; decide)
  have h' : f.f 8 = f.f 0 := by rw [f.zero_map]; exact h
  exact (by decide : (8:G) ≠ 0) (f.inj h')

def IsMeet (X Y M : Sub) : Prop :=
  OrbLE M X ∧ OrbLE M Y ∧ ∀ H, OrbLE H X → OrbLE H Y → OrbLE H M
def IsJoin (X Y J : Sub) : Prop :=
  OrbLE X J ∧ OrbLE Y J ∧ ∀ H, OrbLE X H → OrbLE Y H → OrbLE J H

/-- No choices of least upper and greatest lower bounds on subgroup orbits
    can satisfy the distributive inequality for C8 x C2. -/
theorem nondistributive
    (meet join : Sub → Sub → Sub)
    (hm : ∀ X Y, IsMeet X Y (meet X Y))
    (hj : ∀ X Y, IsJoin X Y (join X Y)) :
    ¬ OrbLE (meet A (join B C)) (join (meet A B) (meet A C)) := by
  intro hd
  have j := hj B C
  have hAJ : OrbLE A (join B C) :=
    upper_between j.1 j.2.1 (j.2.2 D B_le_D C_le_D)
  have left : OrbLE A (meet A (join B C)) :=
    (hm A (join B C)).2.2 A (orb_refl A) hAJ
  have zB : OrbLE (meet A B) Z := lower_AB (hm A B).1 (hm A B).2.1
  have zC : OrbLE (meet A C) Z := lower_AC (hm A C).1 (hm A C).2.1
  have right : OrbLE (join (meet A B) (meet A C)) Z :=
    (hj (meet A B) (meet A C)).2.2 Z zB zC
  exact not_A_le_Z (orb_trans left (orb_trans hd right))

#print axioms add_assoc
#print axioms add_comm
#print axioms add_zero
#print axioms add_neg
#print axioms nondistributive

theorem Aut.apply_inv (f : Aut) (x : G) : f.f (f.inv.f x) = x :=
  Classical.choose_spec (f.surj x)

def OrbSame (H K : Sub) : Prop :=
  ∃ f : Aut, ∀ x, H.mem x ↔ K.mem (f.f x)

theorem same_refl (H : Sub) : OrbSame H H := ⟨Aut.id, fun _ => Iff.rfl⟩
theorem same_symm {H K : Sub} (h : OrbSame H K) : OrbSame K H := by
  obtain ⟨f,hf⟩ := h
  refine ⟨f.inv, fun x => ?_⟩
  have hh := hf (f.inv.f x)
  rw [f.apply_inv] at hh
  exact hh.symm
theorem same_trans {H K L : Sub} (h : OrbSame H K) (k : OrbSame K L) : OrbSame H L := by
  obtain ⟨f,hf⟩ := h
  obtain ⟨g,hg⟩ := k
  exact ⟨g.comp f, fun x => (hf x).trans (hg _)⟩
theorem same_le {H K : Sub} (h : OrbSame H K) : OrbLE H K := by
  obtain ⟨f,hf⟩ := h
  exact ⟨f, fun x hx => (hf x).1 hx⟩

def orbitSetoid : Setoid Sub := ⟨OrbSame, ⟨same_refl, same_symm, same_trans⟩⟩
abbrev Q := Quotient orbitSetoid
def cls (H : Sub) : Q := Quotient.mk orbitSetoid H
def QLE (H K : Q) : Prop :=
  Quotient.liftOn₂ H K OrbLE (by
    intro A B A' B' hA hB
    change OrbSame A A' at hA
    change OrbSame B B' at hB
    apply propext
    constructor
    · intro h
      exact orb_trans (same_le (same_symm hA)) (orb_trans h (same_le hB))
    · intro h
      exact orb_trans (same_le hA) (orb_trans h (same_le (same_symm hB))))
theorem qle_cls (H K : Sub) : QLE (cls H) (cls K) ↔ OrbLE H K := Iff.rfl

theorem exists_rep (q : Q) : ∃ H : Sub, cls H = q :=
  Quotient.inductionOn q (fun H => ⟨H,rfl⟩)
noncomputable def rep (q : Q) : Sub := Classical.choose (exists_rep q)
theorem cls_rep (q : Q) : cls (rep q) = q := Classical.choose_spec (exists_rep q)

def QMeet (X Y M : Q) : Prop :=
  QLE M X ∧ QLE M Y ∧ ∀ H, QLE H X → QLE H Y → QLE H M
def QJoin (X Y J : Q) : Prop :=
  QLE X J ∧ QLE Y J ∧ ∀ H, QLE X H → QLE Y H → QLE J H

/-- Literal automorphism-orbit quotient, not just a finite subposet.
    Any lattice operations would violate distributivity. -/
theorem quotient_nondistributive
    (meet join : Q → Q → Q)
    (hm : ∀ X Y, QMeet X Y (meet X Y))
    (hj : ∀ X Y, QJoin X Y (join X Y)) :
    ¬ ∀ X Y Z : Q, meet X (join Y Z) = join (meet X Y) (meet X Z) := by
  intro hd
  let m : Sub → Sub → Sub := fun H K => rep (meet (cls H) (cls K))
  let j : Sub → Sub → Sub := fun H K => rep (join (cls H) (cls K))
  have cm (H K : Sub) : cls (m H K) = meet (cls H) (cls K) := cls_rep _
  have cj (H K : Sub) : cls (j H K) = join (cls H) (cls K) := cls_rep _
  have hm' : ∀ H K, IsMeet H K (m H K) := by
    intro H K
    have hh := hm (cls H) (cls K)
    rw [←cm H K] at hh
    refine ⟨hh.1,hh.2.1,fun L hL hK => ?_⟩
    exact hh.2.2 (cls L) hL hK
  have hj' : ∀ H K, IsJoin H K (j H K) := by
    intro H K
    have hh := hj (cls H) (cls K)
    rw [←cj H K] at hh
    refine ⟨hh.1,hh.2.1,fun L hL hK => ?_⟩
    exact hh.2.2 (cls L) hL hK
  apply nondistributive m j hm' hj'
  apply (qle_cls _ _).1
  rw [cm, cj, cj, cm, cm, hd]
  generalize join (meet (cls A) (cls B)) (meet (cls A) (cls C)) = q
  exact Quotient.inductionOn q (fun H => orb_refl H)

#print axioms quotient_nondistributive
end OrbitAbelian8
