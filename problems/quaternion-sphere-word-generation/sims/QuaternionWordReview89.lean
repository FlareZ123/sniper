import Lean

set_option warningAsError true
set_option maxHeartbeats 0

namespace QuaternionWordReview89
open Lean.Grind
variable {R : Type} [CommRing R]

structure V (R : Type) where
  x : R
  y : R
  deriving DecidableEq
structure M (R : Type) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq

def mul (A B : M R) : M R :=
  ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def ident : M R := ⟨1,0,0,1⟩
def adj (A : M R) : M R := ⟨A.d,-A.b,-A.c,A.a⟩
def det (A : M R) : R := A.a*A.d-A.b*A.c

def outer (u v : V R) : M R := ⟨u.x*v.x,u.x*v.y,u.y*v.x,u.y*v.y⟩
def perp (u : V R) : V R := ⟨-u.y,u.x⟩
def dot (u v : V R) : R := u.x*v.x+u.y*v.y
def mv (A : M R) (u : V R) : V R := ⟨A.a*u.x+A.b*u.y,A.c*u.x+A.d*u.y⟩
def rm (v : V R) (A : M R) : V R := ⟨v.x*A.a+v.y*A.c,v.x*A.b+v.y*A.d⟩
def scale (s : R) (v : V R) : V R := ⟨s*v.x,s*v.y⟩
def nz (v : V R) : Prop := v.x ≠ 0 ∨ v.y ≠ 0
def nzM (A : M R) : Prop := A.a ≠ 0 ∨ A.b ≠ 0 ∨ A.c ≠ 0 ∨ A.d ≠ 0

theorem adj_outer (u v : V R) : adj (outer u v) = outer (perp v) (perp u) := by
  cases u; cases v; simp [adj,outer,perp]; congr <;> grind

theorem left_outer (A : M R) (u v : V R) : mul A (outer u v) = outer (mv A u) v := by
  cases A; cases u; cases v; simp [mul,outer,mv]; congr <;> grind

theorem right_outer (u v : V R) (A : M R) : mul (outer u v) A = outer u (rm v A) := by
  cases A; cases u; cases v; simp [mul,outer,rm]; congr <;> grind

theorem adjacent_outer (u v w z : V R) (A : M R) :
    mul (mul (outer u v) A) (outer w z) = outer u (scale (dot v (mv A w)) z) := by
  cases A; cases u; cases v; cases w; cases z
  simp [mul,outer,scale,dot,mv]; congr <;> grind

theorem scale_comp (a b : R) (v : V R) : scale a (scale b v) = scale (a*b) v := by
  cases v; simp [scale]; congr <;> grind

/-- Boolean true selects X, false selects its adjugate. A list includes
    every variable letter and the constant immediately following it. -/
def eval (X : M R) : List (Bool × M R) → M R
  | [] => ident
  | (sign,A)::tail => mul (mul (if sign then X else adj X) A) (eval X tail)

def word (A0 X : M R) (letters : List (Bool × M R)) : M R := mul A0 (eval X letters)

/-- Arbitrary length, any coefficient matrices, not just cubic words. -/
theorem word_first_plus (A0 A : M R) (u v : V R) (tail : List (Bool × M R)) :
    ∃ row : V R, word A0 (outer u v) ((true,A)::tail) = outer (mv A0 u) row := by
  refine ⟨rm (rm v A) (eval (outer u v) tail), ?_⟩
  simp [word,eval,right_outer,left_outer]

theorem word_first_minus (A0 A : M R) (u v : V R) (tail : List (Bool × M R)) :
    ∃ row : V R, word A0 (outer u v) ((false,A)::tail) = outer (mv A0 (perp v)) row := by
  refine ⟨rm (rm (perp u) A) (eval (outer u v) tail), ?_⟩
  simp [word,eval,adj_outer,right_outer,left_outer]

/-- A rank-one chain, with each constant A linking successive outer products. -/
def chain (u v : V R) : List (M R × V R × V R) → M R
  | [] => outer u v
  | (A,w,z)::tail => mul (mul (outer u v) A) (chain w z tail)

def chainCoeff (v : V R) : List (M R × V R × V R) → R
  | [] => 1
  | (A,w,z)::tail => dot v (mv A w) * chainCoeff z tail

def chainLast (v : V R) : List (M R × V R × V R) → V R
  | [] => v
  | (_,_,z)::tail => chainLast z tail

def linksNZ (v : V R) : List (M R × V R × V R) → Prop
  | [] => True
  | (A,w,z)::tail => dot v (mv A w) ≠ 0 ∧ linksNZ z tail

/-- Arbitrarily long rank-one product is exactly the product of adjacent
    scalar contractions times its first column and last row. -/
theorem chain_factor (u v : V R) (tail : List (M R × V R × V R)) :
    chain u v tail = outer u (scale (chainCoeff v tail) (chainLast v tail)) := by
  induction tail generalizing u v with
  | nil => cases v; simp [chain,chainCoeff,chainLast,scale]; grind
  | cons h t ih =>
    obtain ⟨A,w,z⟩ := h
    simp only [chain,chainCoeff,chainLast,ih,adjacent_outer,scale_comp]

/-- This is the only integral-domain axiom needed for cone primitivity.
    In the application R is the polynomial ring in four independent
    spinor variables over C. -/
def NoZeroProduct (R : Type) [CommRing R] : Prop :=
  ∀ a b : R, a ≠ 0 → b ≠ 0 → a*b ≠ 0

theorem chainCoeffNZ (hd : NoZeroProduct R) (h1 : (1:R) ≠ 0)
    (v : V R) (tail : List (M R × V R × V R)) (h : linksNZ v tail) :
    chainCoeff v tail ≠ 0 := by
  induction tail generalizing v with
  | nil => exact h1
  | cons p t ih =>
    obtain ⟨A,w,z⟩ := p
    exact hd _ _ h.1 (ih z h.2)

theorem outerNZ (hd : NoZeroProduct R) (u v : V R) (hu : nz u) (hv : nz v) : nzM (outer u v) := by
  rcases hu with hu|hu <;> rcases hv with hv|hv
  · exact Or.inl (hd _ _ hu hv)
  · exact Or.inr (Or.inl (hd _ _ hu hv))
  · exact Or.inr (Or.inr (Or.inl (hd _ _ hu hv)))
  · exact Or.inr (Or.inr (Or.inr (hd _ _ hu hv)))

theorem scaleNZ (hd : NoZeroProduct R) (a : R) (u : V R) (ha : a ≠ 0) (hu : nz u) : nz (scale a u) := by
  rcases hu with h|h
  · exact Or.inl (hd _ _ ha h)
  · exact Or.inr (hd _ _ ha h)

theorem chain_nonzero (hd : NoZeroProduct R) (h1 : (1:R) ≠ 0)
    (u v : V R) (tail : List (M R × V R × V R)) (hu : nz u)
    (hl : nz (chainLast v tail)) (h : linksNZ v tail) : nzM (chain u v tail) := by
  rw [chain_factor]
  exact outerNZ hd _ _ hu (scaleNZ hd _ _ (chainCoeffNZ hd h1 v tail h) hl)

/-- Invertible outer constant preserves nonzero first column. -/
theorem mv_injective_of_left_inverse (A B : M R) (h : mul B A = ident)
    (u : V R) (hu : nz u) : nz (mv A u) := by
  rcases A with ⟨a,b,c,d⟩; rcases B with ⟨e,f,g,j⟩; rcases u with ⟨x,y⟩
  have ha := congrArg M.a h; have hb := congrArg M.b h
  have hc := congrArg M.c h; have hd := congrArg M.d h
  simp [mul,ident] at ha hb hc hd
  simp [nz,mv] at hu ⊢
  grind

/-- Complex rank-one restriction of the cubic norm map. -/
def target (X : M R) : M R := ⟨X.a^3,X.b*X.a*X.d,X.c*X.a*X.d,X.d^3⟩

theorem no_common_left (l r s : V R) (h1 : (1:R) ≠ 0)
    (hE : outer l r = ⟨1,0,0,0⟩) (hF : outer l s = ⟨0,0,0,1⟩) : False := by
  have a := congrArg M.a hE; have b := congrArg M.c hE
  have c := congrArg M.b hF; have d := congrArg M.d hF
  simp [outer] at a b c d
  grind

/-- Complete first-letter obstruction on the complex rank-one cone for
    every nonempty word. No length bound or coefficient invertibility
    is used in this lemma. The manuscript's separate primitivity and
    homogenization argument connects sphere equality to cone equality. -/
theorem no_word_on_cone (h1 : (1:R) ≠ 0) (A0 A : M R) (sign : Bool)
    (tail : List (Bool × M R)) :
    ¬ (∀ u v : V R, word A0 (outer u v) ((sign,A)::tail) = target (outer u v)) := by
  intro h
  cases sign with
  | true =>
    obtain ⟨r,hr⟩ := word_first_plus A0 A ⟨1,1⟩ ⟨1,0⟩ tail
    obtain ⟨s,hs⟩ := word_first_plus A0 A ⟨1,1⟩ ⟨0,1⟩ tail
    rw [h] at hr hs
    have e : target (outer (⟨1,1⟩ : V R) ⟨1,0⟩) = ⟨1,0,0,0⟩ := by
      simp [target,outer]; grind
    have f : target (outer (⟨1,1⟩ : V R) ⟨0,1⟩) = ⟨0,0,0,1⟩ := by
      simp [target,outer]; grind
    rw [e] at hr; rw [f] at hs
    exact no_common_left _ _ _ h1 hr.symm hs.symm
  | false =>
    obtain ⟨r,hr⟩ := word_first_minus A0 A ⟨1,0⟩ ⟨1,1⟩ tail
    obtain ⟨s,hs⟩ := word_first_minus A0 A ⟨0,1⟩ ⟨1,1⟩ tail
    rw [h] at hr hs
    have e : target (outer (⟨1,0⟩ : V R) ⟨1,1⟩) = ⟨1,0,0,0⟩ := by
      simp [target,outer]; grind
    have f : target (outer (⟨0,1⟩ : V R) ⟨1,1⟩) = ⟨0,0,0,1⟩ := by
      simp [target,outer]; grind
    rw [e] at hr; rw [f] at hs
    exact no_common_left _ _ _ h1 hr.symm hs.symm

#print axioms adj_outer
#print axioms left_outer
#print axioms right_outer
#print axioms adjacent_outer
#print axioms scale_comp
#print axioms word_first_plus
#print axioms word_first_minus
#print axioms chain_factor
#print axioms chainCoeffNZ
#print axioms outerNZ
#print axioms scaleNZ
#print axioms chain_nonzero
#print axioms mv_injective_of_left_inverse
#print axioms no_common_left
#print axioms no_word_on_cone
end QuaternionWordReview89
