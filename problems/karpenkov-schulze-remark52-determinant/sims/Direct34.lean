import Remark52Full
open Lean.Grind Remark52Full
set_option maxHeartbeats 2000000
set_option maxRecDepth 20000
namespace Direct34

-- A leaf bracket relative to the two hubs.
def A {R : Type} [CommRing R] (p : Nat → Nat → R) (j : Nat) : R := Bk p j 1 2
-- Coefficients in a four-term tree identity with an arbitrary reference h.
def c3 {R : Type} [CommRing R] (p : Nat → Nat → R) (h : Nat) : R :=
  -(Bk p 7 4 8 * Bk p 8 5 6 * Bk p 3 h 7)
def c4 {R : Type} [CommRing R] (p : Nat → Nat → R) (h : Nat) : R :=
  Bk p 7 3 8 * Bk p 8 5 6 * Bk p 4 h 7
def c5 {R : Type} [CommRing R] (p : Nat → Nat → R) (h : Nat) : R :=
  -(Bk p 7 3 4 * Bk p 8 6 7 * Bk p 5 h 8)
def c6 {R : Type} [CommRing R] (p : Nat → Nat → R) (h : Nat) : R :=
  Bk p 7 3 4 * Bk p 8 5 7 * Bk p 6 h 8

-- Projecting the three-vector wedge syzygy against a fourth vector.
theorem branch_relation {R : Type} [CommRing R] (p : Nat → Nat → R)
    (v a b c h : Nat) :
    -(Bk p v b c * Bk p a h v) + Bk p v a c * Bk p b h v =
      Bk p v a b * Bk p v c h := by
  unfold Bk
  grind

theorem cs_sum {R : Type} [CommRing R] (p : Nat → Nat → R) (h : Nat) :
    c3 p h + c4 p h + c5 p h + c6 p h = 0 := by
  have l := branch_relation p 7 3 4 8 h
  have r := branch_relation p 8 5 6 7 h
  unfold c3 c4 c5 c6
  calc
    _ = Bk p 8 5 6 * (-(Bk p 7 4 8 * Bk p 3 h 7) + Bk p 7 3 8 * Bk p 4 h 7) +
        Bk p 7 3 4 * (-(Bk p 8 6 7 * Bk p 5 h 8) + Bk p 8 5 7 * Bk p 6 h 8) := by grind
    _ = 0 := by
      have hs : Bk p 8 7 h = -Bk p 7 8 h := by unfold Bk; grind
      rw [l,r,hs]; grind

-- Vertical cofactor conversion, including zero hub gap.
theorem projection {R : Type} [CommRing R] (p : Nat → Nat → R) (j : Nat) :
    A p 5 * (p 2 1-p j 1) = A p j * (p 2 1-p 5 1) - (p 2 1-p 1 1) * Bk p 2 j 5 := by
  unfold A Bk
  grind

-- Pluecker identity converts the reference hub without division.
theorem plucker {R : Type} [CommRing R] (p : Nat → Nat → R) (j u : Nat) :
    Bk p j 1 u * Bk p 2 j 5 = Bk p j 2 u * Bk p 1 j 5 + A p j * Bk p j 5 u := by
  unfold A Bk
  grind

def Dpoly {R : Type} [CommRing R] (p : Nat → Nat → R) : R :=
  c3 p 1 * A p 4 * A p 5 * A p 6 * (p 2 1-p 3 1) +
  c4 p 1 * A p 3 * A p 5 * A p 6 * (p 2 1-p 4 1) +
  c5 p 1 * A p 3 * A p 4 * A p 6 * (p 2 1-p 5 1) +
  c6 p 1 * A p 3 * A p 4 * A p 5 * (p 2 1-p 6 1)

def S2 {R : Type} [CommRing R] (p : Nat → Nat → R) : R :=
  -(c3 p 1 * A p 4 * A p 6 * Bk p 2 3 5) -
  c4 p 1 * A p 3 * A p 6 * Bk p 2 4 5 -
  c6 p 1 * A p 3 * A p 4 * Bk p 2 6 5

def S1 {R : Type} [CommRing R] (p : Nat → Nat → R) : R :=
  -(c3 p 2 * A p 4 * A p 6 * Bk p 1 3 5) -
  c4 p 2 * A p 3 * A p 6 * Bk p 1 4 5 -
  c6 p 2 * A p 3 * A p 4 * Bk p 1 6 5

theorem det_as_four {R : Type} [CommRing R] (p : Nat → Nat → R) : pinnedDet p = Dpoly p := by
  rw [det_is_force]
  simp only [force, weight, Dpoly, A, c3,c4,c5,c6]
  grind

theorem factor_dy {R : Type} [CommRing R] (p : Nat → Nat → R) :
    Dpoly p = (p 2 1-p 1 1)*S2 p := by
  calc
    Dpoly p = c3 p 1*A p 4*A p 6*(A p 5*(p 2 1-p 3 1)) +
        c4 p 1*A p 3*A p 6*(A p 5*(p 2 1-p 4 1)) +
        c5 p 1*A p 3*A p 4*A p 6*(p 2 1-p 5 1) +
        c6 p 1*A p 3*A p 4*(A p 5*(p 2 1-p 6 1)) := by unfold Dpoly; grind
    _ = A p 3*A p 4*A p 6*(p 2 1-p 5 1)*(c3 p 1+c4 p 1+c5 p 1+c6 p 1) +
        (p 2 1-p 1 1)*S2 p := by rw [projection p 3,projection p 4,projection p 6]; unfold S2; grind
    _ = _ := by rw [cs_sum]; grind

theorem convert3 {R : Type} [CommRing R] (p : Nat → Nat → R) :
    c3 p 1 * Bk p 2 3 5 = c3 p 2 * Bk p 1 3 5 + A p 3*c3 p 5 := by
  unfold c3
  calc
    _ = -(Bk p 7 4 8 * Bk p 8 5 6) * (Bk p 3 1 7 * Bk p 2 3 5) := by grind
    _ = _ := by rw [plucker p 3 7]; grind

theorem convert4 {R : Type} [CommRing R] (p : Nat → Nat → R) :
    c4 p 1 * Bk p 2 4 5 = c4 p 2 * Bk p 1 4 5 + A p 4*c4 p 5 := by
  unfold c4
  calc
    _ = (Bk p 7 3 8 * Bk p 8 5 6) * (Bk p 4 1 7 * Bk p 2 4 5) := by grind
    _ = _ := by rw [plucker p 4 7]; grind

theorem convert6 {R : Type} [CommRing R] (p : Nat → Nat → R) :
    c6 p 1 * Bk p 2 6 5 = c6 p 2 * Bk p 1 6 5 + A p 6*c6 p 5 := by
  unfold c6
  calc
    _ = (Bk p 7 3 4 * Bk p 8 5 7) * (Bk p 6 1 8 * Bk p 2 6 5) := by grind
    _ = _ := by rw [plucker p 6 8]; grind

theorem S2_eq_S1 {R : Type} [CommRing R] (p : Nat → Nat → R) : S2 p = S1 p := by
  have hz : c5 p 5 = 0 := by unfold c5 Bk; grind
  have hs : c3 p 5+c4 p 5+c6 p 5 = 0 := by have h := cs_sum p 5; rw [hz] at h; grind
  calc
    S2 p = -(A p 4*A p 6*(c3 p 1*Bk p 2 3 5)) -
        A p 3*A p 6*(c4 p 1*Bk p 2 4 5) - A p 3*A p 4*(c6 p 1*Bk p 2 6 5) := by unfold S2; grind
    _ = S1 p - A p 3*A p 4*A p 6*(c3 p 5+c4 p 5+c6 p 5) := by
        rw [convert3,convert4,convert6]; unfold S1; grind
    _ = S1 p := by rw [hs]; grind

theorem S1_literal {R : Type} [CommRing R] (p : Nat → Nat → R) : S1 p = S p := by
  unfold S1 S B A c3 c4 c6
  rw [bk_cycle p 3 2 7,bk_cycle p 2 7 3,bk_cycle p 4 1 2,bk_swap p 1 2 4,
      bk_cycle p 6 1 2,bk_swap p 1 2 6,bk_cycle p 7 4 8,bk_cycle p 4 8 7,
      bk_cycle p 8 5 6,bk_cycle p 5 6 8,bk_swap p 1 3 5,bk_cycle p 1 5 3,bk_cycle p 5 3 1,
      bk_swap p 4 2 7,bk_swap p 6 2 8,bk_swap p 8 5 7]
  grind

-- Stronger than the source ratio: the canonical polynomial identity is
-- valid over every commutative ring and at EVERY coordinate placement.
theorem polynomial_identity {R : Type} [CommRing R] (p : Nat → Nat → R) :
    pinnedDet p = (p 2 1 - p 1 1) * S p := by
  rw [det_as_four, factor_dy, S2_eq_S1, S1_literal]

theorem source_cross {R : Type} [Field R] (p : Nat → Nat → R) (hp : NonHypercollinear p) :
    pinnedDet p = (p 2 1-p 1 1)*B p*(1/M1 p + 1/M2 p - 1) := by
  obtain ⟨_,hn1,hn2,_,_,_⟩ := nonzero_products p hp
  rw [polynomial_identity, S_literal p hn1 hn2]
  grind

#print axioms source_cross
#print axioms branch_relation
#print axioms cs_sum
#print axioms projection
#print axioms plucker
#print axioms det_as_four
#print axioms factor_dy
#print axioms convert3
#print axioms convert4
#print axioms convert6
#print axioms S2_eq_S1
#print axioms S1_literal
#print axioms polynomial_identity
end Direct34
