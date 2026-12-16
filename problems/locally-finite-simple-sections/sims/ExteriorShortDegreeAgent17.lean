import Std
open Lean.Grind

namespace ExteriorShortDegreeAgent17
variable {R : Type} [CommRing R]
variable {U : Type}

-- Local pure-exterior generator correction D_i = s C_i - u_i e.
def D (s : R) (C : (U → R) → U → R) (u : U → R) (e : U)
    (k : U → R) : U → R := fun x => s * C k x - k e * u x

theorem square_extract (s : R) (C : (U → R) → U → R) (u k : U → R) (e : U)
    (hs : s*s=1) (hk : k e=0)
    (lin : ∀ a b v w x, C (fun y => a*v y+b*w y) x=a*C v x+b*C w x)
    (sq : ∀ v x, C (C v) x=0) :
    ∀ x, D s C u e (D s C u e k) x = -s * C k e * u x := by
  intro x
  have h : D s C u e k = (fun y => s*C k y+0*u y) := by
    funext y
    simp only [D,hk]
    grind
  rw [h]
  simp only [D]
  rw [lin, sq]
  grind

theorem cross_extract (s : R) (C_i C_j : (U → R) → U → R)
    (u_i u_j k : U → R) (e : U) (hs : s*s=1) (hk : k e=0) (hf : C_i k e=0)
    (lin : ∀ a b v w x, C_j (fun y => a*v y+b*w y) x=a*C_j v x+b*C_j w x)
    (anti : ∀ v x, C_j (C_i v) x = - C_i (C_j v) x) :
    ∀ x, D s C_j u_j e (D s C_i u_i e k) x = - C_i (C_j k) x := by
  intro x
  have h : D s C_i u_i e k = (fun y => s*C_i k y+0*u_i y) := by
    funext y
    simp only [D,hk]
    grind
  rw [h]
  simp only [D]
  rw [lin,anti,hf]
  grind

theorem recover_contraction (s : R) (C : (U → R) → U → R) (u k : U → R)
    (e : U) (hs : s*s=1) : ∀ x, s*(D s C u e k x+k e*u x)=C k x := by
  intro x
  simp only [D]
  grind

-- Diagonal walk weights of the central polynomials in ranks two and three.
def w2 (a b c : R) : R := (a-b)*(b-c)
def w3 (a b c d : R) : R := (a-b)*(a-c)*(b-c)*(b-c)*(b-d)*(c-d)

theorem w2_cycle (a b : R) : w2 a b a = w2 b a b := by
  simp only [w2]
  grind

theorem w3_cycle (a b c : R) : w3 a b c a = w3 b c a b := by
  simp only [w3]
  grind

theorem w3_repeat (a b c : R) :
    w3 a a b c=0 ∧ w3 a b a c=0 ∧ w3 a b b c=0 ∧
    w3 a b c b=0 ∧ w3 a b c c=0 := by
  simp only [w3]
  grind

#print axioms square_extract
#print axioms cross_extract
#print axioms recover_contraction
#print axioms w2_cycle
#print axioms w3_cycle
#print axioms w3_repeat
end ExteriorShortDegreeAgent17
