import Lean

/-!
Generic kernel elimination for the canonical mixed-cover block matrix

  [ alpha  R  B ]
  [ c      I  0 ]
  [ gamma  0  0 ].

For all block dimensions, its kernel equations at (x,y,z) are equivalent
to y = -c*x and the kernel equations of

  [ alpha - R*c  B ]
  [ gamma        0 ].

This verifies the exact algebra of the reduction. Finite-dimensional
rank-nullity, rational density, parameter lifting, and the graph-cover
argument remain paper proofs. The scalar x corresponds to ONE selected
column; no multiple-column generalization is silently assumed.
-/

namespace MixedCoverKernel34

open Lean.Grind

variable {F : Type} [CommRing F]

def dot : (n : Nat) → (Fin n → F) → (Fin n → F) → F
  | 0, _, _ => 0
  | n+1, r, v => r 0*v 0+dot n (fun i => r i.succ) (fun i => v i.succ)

theorem dot_negative_scale : ∀ (n : Nat) (r c : Fin n → F) (x : F),
    dot n r (fun j => -(c j*x)) = -(dot n r c)*x := by
  intro n
  induction n with
  | zero =>
    intro r c x
    simp only [dot]
    grind
  | succ n ih =>
    intro r c x
    have ht := ih (fun i => r i.succ) (fun i => c i.succ) x
    clear ih
    simp only [dot]
    grind

def FullKernel (p d t s : Nat)
    (alpha : Fin p → F) (R : Fin p → Fin d → F)
    (B : Fin p → Fin t → F) (c : Fin d → F) (gamma : Fin s → F)
    (x : F) (y : Fin d → F) (z : Fin t → F) : Prop :=
  (∀ i, alpha i*x+dot d (R i) y+dot t (B i) z = 0) ∧
  (∀ j, c j*x+y j = 0) ∧
  (∀ k, gamma k*x = 0)

def ReducedKernel (p d t s : Nat)
    (alpha : Fin p → F) (R : Fin p → Fin d → F)
    (B : Fin p → Fin t → F) (c : Fin d → F) (gamma : Fin s → F)
    (x : F) (z : Fin t → F) : Prop :=
  (∀ i, (alpha i-dot d (R i) c)*x+dot t (B i) z = 0) ∧
  (∀ k, gamma k*x = 0)

theorem full_kernel_iff_reduced
    (p d t s : Nat)
    (alpha : Fin p → F) (R : Fin p → Fin d → F)
    (B : Fin p → Fin t → F) (c : Fin d → F) (gamma : Fin s → F)
    (x : F) (y : Fin d → F) (z : Fin t → F) :
    FullKernel p d t s alpha R B c gamma x y z ↔
      (∀ j, y j = -(c j*x)) ∧ ReducedKernel p d t s alpha R B c gamma x z := by
  constructor
  · intro h
    obtain ⟨htop, hpivot, hbottom⟩ := h
    have hy : ∀ j, y j = -(c j*x) := by
      intro j
      have hj := hpivot j
      grind
    have hyfun : y = (fun j => -(c j*x)) := funext hy
    refine ⟨hy, ?_⟩
    constructor
    · intro i
      have hi := htop i
      have hd : dot d (R i) y = -(dot d (R i) c)*x := by
        rw [hyfun]
        exact dot_negative_scale d (R i) c x
      grind
    · exact hbottom
  · intro h
    obtain ⟨hy, htop, hbottom⟩ := h
    have hyfun : y = (fun j => -(c j*x)) := funext hy
    constructor
    · intro i
      have hi := htop i
      have hd : dot d (R i) y = -(dot d (R i) c)*x := by
        rw [hyfun]
        exact dot_negative_scale d (R i) c x
      grind
    constructor
    · intro j
      have hj := hy j
      grind
    · exact hbottom

theorem reduced_kernel_lifts
    (p d t s : Nat)
    (alpha : Fin p → F) (R : Fin p → Fin d → F)
    (B : Fin p → Fin t → F) (c : Fin d → F) (gamma : Fin s → F)
    (x : F) (z : Fin t → F)
    (h : ReducedKernel p d t s alpha R B c gamma x z) :
    FullKernel p d t s alpha R B c gamma x (fun j => -(c j*x)) z := by
  apply (full_kernel_iff_reduced p d t s alpha R B c gamma x _ z).mpr
  exact ⟨fun _ => rfl, h⟩

theorem kernel_lift_unique
    (p d t s : Nat)
    (alpha : Fin p → F) (R : Fin p → Fin d → F)
    (B : Fin p → Fin t → F) (c : Fin d → F) (gamma : Fin s → F)
    (x : F) (y y' : Fin d → F) (z : Fin t → F)
    (h : FullKernel p d t s alpha R B c gamma x y z)
    (h' : FullKernel p d t s alpha R B c gamma x y' z) : y = y' := by
  have hy := ((full_kernel_iff_reduced p d t s alpha R B c gamma x y z).mp h).1
  have hy' := ((full_kernel_iff_reduced p d t s alpha R B c gamma x y' z).mp h').1
  apply funext
  intro j
  rw [hy j, hy' j]

#print axioms dot_negative_scale
#print axioms full_kernel_iff_reduced
#print axioms reduced_kernel_lifts
#print axioms kernel_lift_unique

end MixedCoverKernel34
