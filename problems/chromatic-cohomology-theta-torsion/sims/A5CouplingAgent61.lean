import Lean
import Std

/-
Integral coupling identities for the A5 high-degree presentation.
This works in arbitrary integer relation lattices, not only over Q.
The generators Y,S can stand for arbitrary finite-support vectors in the
full graph presentation.  No torsion-freeness of the quotient is assumed.
-/
namespace A5Coupling
abbrev V (I : Type) := I → Int

def zeroV {I : Type} : V I := fun _ => 0
def addV {I : Type} (a b : V I) : V I := fun i => a i + b i
def negV {I : Type} (a : V I) : V I := fun i => -a i
def subV {I : Type} (a b : V I) : V I := fun i => a i - b i
infixl:65 " +v " => addV
infixl:65 " -v " => subV

def two {I : Type} (a : V I) : V I := a +v a
def five {I : Type} (a : V I) : V I := two a +v two a +v a
def sum3 {I : Type} (a : Fin 3 → V I) : V I := a 0 +v a 1 +v a 2

structure Lat (I : Type) where
  mem : V I → Prop
  zero_mem : mem zeroV
  add_mem : ∀ a b, mem a → mem b → mem (a +v b)
  neg_mem : ∀ a, mem a → mem (negV a)

theorem Lat.sub_mem {I : Type} (L : Lat I) (a b : V I) (ha : L.mem a) (hb : L.mem b) : L.mem (a -v b) := by
  have h : a -v b = a +v negV b := by funext i; simp [subV, addV, negV, Int.sub_eq_add_neg]
  rw [h]
  exact L.add_mem _ _ ha (L.neg_mem _ hb)

theorem Lat.two_mem {I : Type} (L : Lat I) (a : V I) (h : L.mem a) : L.mem (two a) := L.add_mem _ _ h h

theorem Lat.sum3_mem {I : Type} (L : Lat I) (a : Fin 3 → V I) (h : ∀ i, L.mem (a i)) : L.mem (sum3 a) :=
  L.add_mem _ _ (L.add_mem _ _ (h 0) (h 1)) (h 2)

def U {I : Type} (Y S : Fin 3 → V I) (i : Fin 3) : V I := Y i -v S i
-- H_i = Y_i + 2Y_j + 2Y_k + S_i, the two max patterns.
def H {I : Type} (Y S : Fin 3 → V I) (i : Fin 3) : V I := two (sum3 Y) -v Y i +v S i
def D {I : Type} (Y S : Fin 3 → V I) (i : Fin 3) : V I := U Y S i -v U Y S 0

theorem diff_certificate {I : Type} (Y S : Fin 3 → V I) (i : Fin 3) :
    D Y S i = H Y S 0 -v H Y S i := by
  funext k; simp [D,U,H,subV,addV,two]; omega

theorem five_certificate {I : Type} (Y S : Fin 3 → V I) :
    five (U Y S 0) = H Y S 0 -v two (D Y S 1) -v two (D Y S 2) -v two (sum3 S) := by
  funext k; simp [D,U,H,subV,addV,two,five,sum3]; omega

theorem converse_certificate {I : Type} (Y S : Fin 3 → V I) (i : Fin 3) :
    H Y S i = five (U Y S 0) +v two (D Y S 1) +v two (D Y S 2) +v two (sum3 S) -v D Y S i := by
  funext k; simp [D,U,H,subV,addV,two,five,sum3]; omega

-- Exactly one independent order-five triangle generator remains,
-- conditional only on the already-imposed 2*sum S = 0 relation.
theorem full_triangle_exact {I : Type} (L : Lat I) (Y S : Fin 3 → V I)
    (hS : L.mem (two (sum3 S))) :
    (∀ i, L.mem (H Y S i)) ↔ ((∀ i, L.mem (D Y S i)) ∧ L.mem (five (U Y S 0))) := by
  constructor
  · intro h
    have hD : ∀ i, L.mem (D Y S i) := by
      intro i; rw [diff_certificate]; exact L.sub_mem _ _ (h 0) (h i)
    refine ⟨hD,?_⟩
    rw [five_certificate]
    exact L.sub_mem _ _ (L.sub_mem _ _ (L.sub_mem _ _ (h 0) (L.two_mem _ (hD 1))) (L.two_mem _ (hD 2))) hS
  · rintro ⟨hD,h5⟩ i
    rw [converse_certificate]
    exact L.sub_mem _ _ (L.add_mem _ _ (L.add_mem _ _ (L.add_mem _ _ h5 (L.two_mem _ (hD 1))) (L.two_mem _ (hD 2))) hS) (hD i)

-- If any opposite edge is absent, the no-max patterns give sum Y=0
-- and Y_i=0 at each missing opposite edge. The exterior four-support
-- stars give sum S=0 and S_i=0 at those same missing edges.
-- The max relations then eliminate the entire triangle support without
-- imposing any new relation on the already-reduced four-support group.
theorem incomplete_triangle_exact {I : Type} (L : Lat I) (Y S : Fin 3 → V I)
    (missing : Fin 3 → Prop) (hS : L.mem (sum3 S)) (hSm : ∀ i, missing i → L.mem (S i)) :
    ((∀ i, missing i → L.mem (Y i)) ∧ L.mem (sum3 Y) ∧ (∀ i, L.mem (H Y S i))) ↔
    (∀ i, L.mem (U Y S i)) := by
  constructor
  · rintro ⟨_,hY,hH⟩ i
    have h : U Y S i = two (sum3 Y) -v H Y S i := by
      funext k; simp [U,H,two,addV,subV]; omega
    rw [h]
    exact L.sub_mem _ _ (L.two_mem _ hY) (hH i)
  · intro hU
    have hsum : sum3 Y = sum3 (U Y S) +v sum3 S := by
      funext k; simp [U,sum3,addV,subV]; omega
    have hY : L.mem (sum3 Y) := by
      rw [hsum]; exact L.add_mem _ _ (L.sum3_mem _ hU) hS
    refine ⟨?_,hY,?_⟩
    · intro i hm
      have h : Y i = U Y S i +v S i := by funext k; simp [U,addV,subV]
      rw [h]; exact L.add_mem _ _ (hU i) (hSm i hm)
    · intro i
      have h : H Y S i = two (sum3 Y) -v U Y S i := by
        funext k; simp [H,U,addV,subV,two]; omega
      rw [h]; exact L.sub_mem _ _ (L.two_mem _ hY) (hU i)

#print axioms full_triangle_exact
#print axioms incomplete_triangle_exact
end A5Coupling
