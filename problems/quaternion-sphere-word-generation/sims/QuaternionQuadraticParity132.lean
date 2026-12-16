import Lean

set_option warningAsError true
set_option maxHeartbeats 0

namespace QuaternionQuadraticParity132
open Lean.Grind

variable {R : Type} [CommRing R]

structure V (R : Type) where
  x : R
  y : R
  z : R
  deriving DecidableEq

def zero : V R := ⟨0,0,0⟩
def e1 : V R := ⟨1,0,0⟩
def e2 : V R := ⟨0,1,0⟩
def e3 : V R := ⟨0,0,1⟩
def add (u v : V R) : V R := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def smul (s : R) (u : V R) : V R := ⟨s*u.x,s*u.y,s*u.z⟩
def dot (u v : V R) : R := u.x*v.x+u.y*v.y+u.z*v.z
def norm (u : V R) : R := dot u u
def cross (u v : V R) : V R := ⟨u.y*v.z-u.z*v.y,u.z*v.x-u.x*v.z,u.x*v.y-u.y*v.x⟩
def det (u v w : V R) : R := dot (cross u v) w

structure M (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R
  f : R
  g : R
  h : R
  i : R
  deriving DecidableEq

def act (m : M R) (v : V R) : V R :=
  ⟨m.a*v.x+m.b*v.y+m.c*v.z,m.d*v.x+m.e*v.y+m.f*v.z,m.g*v.x+m.h*v.y+m.i*v.z⟩

def sumForm (D C : M R) (v : V R) : Prop :=
  norm (act D v) + norm (act C v) = 2*dot v (act D v)

/-- The quaternion real/imaginary splitting at a unit kernel vector. -/
def qmulImag (t : R) (v b : V R) : V R := add (smul t (add v b)) (cross v b)

theorem kernel_imag_coeff (v b c : V R)
    (h0 : dot (qmulImag 0 v b) c = 0)
    (h1 : dot (qmulImag 1 v b) c = 0) :
    dot (add v b) c = 0 ∧ det v b c = 0 := by
  cases v; cases b; cases c
  simp [qmulImag,add,smul,cross,dot,det] at *
  grind

theorem complete_square (v b c : V R)
    (h : norm b + norm c = norm v) :
    norm (add v b) + norm c = 2*dot v (add v b) := by
  cases v; cases b; cases c
  simp [norm,dot,add] at *
  grind

theorem det_replace (v b c : V R) : det v (add v b) c = det v b c := by
  cases v; cases b; cases c
  simp [det,cross,dot,add]
  grind

/-- Positivity of the Euclidean quadratic form is explicit here. -/
theorem kernel_inclusion (D C : M R) (v : V R)
    (pos : ∀ a b c : R, a*a+b*b+c*c=0 → a=0 ∧ b=0 ∧ c=0)
    (h : sumForm D C v) (hd : act D v = zero) : act C v = zero := by
  simp [sumForm,hd,norm,dot,zero] at h
  have hc := pos (act C v).x (act C v).y (act C v).z (by grind)
  cases hv : act C v
  simp [hv,zero] at *
  grind

/-- Polarization: the kernel of D is orthogonal to its range. -/
theorem kernel_perp_range (D C : M R) (u v : V R)
    (h2 : (2:R) ≠ 0)
    (hn : ∀ w, sumForm D C w)
    (hd : act D u = zero) (hc : act C u = zero)
    (cancel : ∀ a b : R, a*b=0 → a=0 ∨ b=0) : dot u (act D v) = 0 := by
  have hD : act D (add u v) = act D v := by
    cases D; cases u; cases v
    simp [act,add,zero] at *
    grind
  have hC : act C (add u v) = act C v := by
    cases C; cases u; cases v
    simp [act,add,zero] at *
    grind
  have hs := hn (add u v)
  rw [sumForm,hD,hC] at hs
  have ht := hn v
  unfold sumForm at ht
  have hsum : dot (add u v) (act D v) = dot u (act D v) + dot v (act D v) := by
    cases u; cases v; cases D
    simp [add,dot,act]
    grind
  rw [hsum] at hs
  have he : (2:R)*dot u (act D v) = 0 := by grind
  rcases cancel 2 _ he with h|h
  · contradiction
  · exact h

section Cases
-- The following lemmas are the exact algebraic contradictions in adapted
-- orthonormal coordinates. Existence of those coordinates is justified in
-- the companion proof by the real Euclidean kernel/range decomposition.

def K3 (k : R) (w : V R) : V R := ⟨-k*w.y,k*w.x,0⟩

/-- D invertible, C D^-1 skew and nonzero: align its axis with e3. -/
theorem invertible_D_impossible (m : M R) (k : R) (hk : k ≠ 0)
    (h2 : (2:R) ≠ 0)
    (cancel : ∀ a b : R, a*b=0 → a=0 ∨ b=0)
    (hdet : ∀ w, det w (K3 k w) (act m w) = 0)
    (hn : ∀ w, norm w + norm (K3 k w) = 2*dot (act m w) w) : False := by
  have h0 := hdet (⟨1,0,0⟩ : V R)
  have hp := hdet (⟨1,0,1⟩ : V R)
  have hm := hdet (⟨1,0,-1⟩ : V R)
  have h1 := hn (⟨1,0,0⟩ : V R)
  have h3 := hn (⟨0,0,1⟩ : V R)
  simp [det,cross,dot,act,K3,norm] at h0 hp hm h1 h3
  have hg : k*m.g=0 := by grind
  have hA : m.g=0 := (cancel _ _ hg).resolve_left hk
  have hp0 : k*(-m.a-m.c+m.i)=0 := by grind
  have hm0 : k*(m.a-m.c-m.i)=0 := by grind
  have hp1 := (cancel _ _ hp0).resolve_left hk
  have hm1 := (cancel _ _ hm0).resolve_left hk
  have hb : (2:R)*(m.i-m.a)=0 := by grind
  have hb1 := (cancel _ _ hb).resolve_left h2
  have hB : m.i=m.a := by grind
  have hkk : k*k=0 := by grind
  exact hk ((cancel _ _ hkk).elim id id)

/-- In rank 2, the determinant condition with the kernel direction and
    orthogonality eliminate the planar component of C D^-1. -/
theorem rank2_planar_zero (K : M R)
    (horth : ∀ x y, dot (⟨x,y,0⟩ : V R) (act K ⟨x,y,0⟩) = 0)
    (hdet : ∀ x y, det (e3 : V R) ⟨x,y,0⟩ (act K ⟨x,y,0⟩) = 0) :
    ∀ x y, act K ⟨x,y,0⟩ = ⟨0,0,K.g*x+K.h*y⟩ := by
  have h1 := horth 1 0
  have h2 := horth 0 1
  have h3 := hdet 1 0
  have h4 := hdet 0 1
  simp [e3,dot,det,cross,act] at h1 h2 h3 h4
  intro x y
  simp [act]
  grind

/-- In rank 2, after aligning the nonzero functional C D^-1 with x,
    the determinant and norm identities contradict one another. -/
theorem rank2_D_impossible (a b c d k : R) (hk : k ≠ 0)
    (h2 : (2:R) ≠ 0)
    (cancel : ∀ a b : R, a*b=0 → a=0 ∨ b=0)
    (hdet : ∀ x y : R, det (⟨a*x+b*y,c*x+d*y,0⟩ : V R) ⟨x,y,0⟩ ⟨0,0,k*x⟩ = 0)
    (hn : ∀ x y : R, norm (⟨x,y,0⟩ : V R) + norm (⟨0,0,k*x⟩ : V R) =
        2*dot (⟨a*x+b*y,c*x+d*y,0⟩ : V R) ⟨x,y,0⟩) : False := by
  have h0 := hdet 1 0
  have hp := hdet 1 1
  have hm := hdet 1 (-1)
  have h1 := hn 1 0
  have he := hn 0 1
  simp [det,cross,dot,norm] at h0 hp hm h1 he
  have hc0 : k*c=0 := by grind
  have hc : c=0 := (cancel _ _ hc0).resolve_left hk
  have hp0 : k*(a+b-d)=0 := by grind
  have hm0 : k*(-a+b+d)=0 := by grind
  have hp1 := (cancel _ _ hp0).resolve_left hk
  have hm1 := (cancel _ _ hm0).resolve_left hk
  have ha0 : (2:R)*(a-d)=0 := by grind
  have ha1 := (cancel _ _ ha0).resolve_left h2
  have ha : a=d := by grind
  have hkk : k*k=0 := by grind
  exact hk ((cancel _ _ hkk).elim id id)

/-- In rank 1, use both kernel directions in the determinant identity. -/
theorem rank1_D_zero (u : V R)
    (horth : dot (e1 : V R) u = 0)
    (hdet2 : det (e2 : V R) e1 u = 0)
    (hdet3 : det (e3 : V R) e1 u = 0) : u = zero := by
  cases u
  simp [e1,e2,e3,dot,det,cross,zero] at *
  grind

end Cases

#print axioms kernel_imag_coeff
#print axioms complete_square
#print axioms det_replace
#print axioms kernel_inclusion
#print axioms kernel_perp_range
#print axioms invertible_D_impossible
#print axioms rank2_planar_zero
#print axioms rank2_D_impossible
#print axioms rank1_D_zero

end QuaternionQuadraticParity132
