import Lean

/-! Independent algebraic core for the unscaled exact-unit reduction and
its finite-field compactification. Fourier decomposition, graph homology,
and field/valuation arguments are proved in prose. -/
namespace DomeUnit74
open Lean.Grind

structure M2 (K : Type) where
  x : K
  z : K
  y : K
structure P5 (K : Type) where
  a : K
  b : K
  c : K
  d : K
  e : K
variable {K : Type} [CommRing K]

def det (m : M2 K) : K := m.x*m.y-m.z*m.z

def Q (p : P5 K) : K := p.a*p.e-p.b*p.d+p.c*p.c

def B (p q : P5 K) : K := p.a*q.e+q.a*p.e-p.b*q.d-q.b*p.d+2*p.c*q.c

def U (t : K) (p q : P5 K) : K := B p q-t*p.a*q.a

def finite (m : M2 K) : P5 K := ⟨1,m.x,m.z,m.y,det m⟩

def infinity (u v e : K) : P5 K := ⟨0,u*u,u*v,v*v,e⟩

def apex : P5 K := ⟨0,0,0,0,1⟩

def diff (m n : M2 K) : M2 K := ⟨m.x-n.x,m.z-n.z,m.y-n.y⟩

def form (m : M2 K) (u v : K) : K := m.x*v*v+m.y*u*u-2*m.z*u*v

def scale (s : K) (p : P5 K) : P5 K := ⟨s*p.a,s*p.b,s*p.c,s*p.d,s*p.e⟩

theorem unscaled_edge (t s r : K) (m n : M2 K) (h : det (diff m n)=t) :
    U t (scale s (finite m)) (scale r (finite n))=0 := by
  unfold U B scale finite diff det at *
  grind

theorem odd_diagonal_char_two (s r : K) (m n : M2 K) (h2 : (2:K)=0)
    (h : det (diff m n)=3) : U 1 (scale s (finite m)) (scale r (finite n))=0 := by
  apply unscaled_edge
  grind

theorem infinity_Q (u v e : K) : Q (infinity u v e)=0 := by
  unfold Q infinity
  grind

theorem boundary_pair (t u v x y e f : K) :
    U t (infinity u v e) (infinity x y f) = -((u*y-v*x)*(u*y-v*x)) := by
  unfold U B infinity
  grind

theorem finite_boundary (t : K) (m : M2 K) (u v e : K) :
    U t (finite m) (infinity u v e)=e-form m u v := by
  unfold U B finite infinity form
  grind

theorem finite_apex (t : K) (m : M2 K) : U t (finite m) apex=1 := by
  unfold U B finite apex
  grind

theorem boundary_apex (t u v e : K) : U t (infinity u v e) apex=0 := by
  unfold U B infinity apex
  grind

theorem boundary_difference (m n : M2 K) (u v : K) :
    form (diff m n) u v=form m u v-form n u v := by
  unfold form diff
  grind

theorem fixed_root_family (i a : K) (hi : i*i = -1) :
    let m : M2 K := ⟨0,i,2*i*a⟩
    det m=1 ∧ form m 0 1=0 ∧ form m 1 a=0 := by
  dsimp
  unfold det form
  grind

theorem degree_overlap (p r : Nat) (hp : 3≤p) (hr : 1≤r) (hq : 5≤p*r) :
    p*r+1 < 2*(p*r-r) := by
  have h' : 3*r ≤ p*r := Nat.mul_le_mul_right r hp
  have h : r ≤ p*r := by omega
  by_cases h1 : r=1
  · omega
  · omega

#print axioms unscaled_edge
#print axioms odd_diagonal_char_two
#print axioms infinity_Q
#print axioms boundary_pair
#print axioms finite_boundary
#print axioms finite_apex
#print axioms boundary_apex
#print axioms boundary_difference
#print axioms fixed_root_family
#print axioms degree_overlap
end DomeUnit74
