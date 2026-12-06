import Lean

/-! Independent audit of the literal arXiv:2502.02219v1 equation (14)
    and repaired normalized factorization. The sign of Y^2 Z in f2 is
    positive in (14) and negative in the actual normalized Kantor map. -/
namespace KantorOddCritic
open Lean.Grind
variable {K : Type} [Field K]

private theorem mulNZ {a b : K} (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by
  intro h
  rcases Field.of_mul_eq_zero h with h | h
  · exact ha h
  · exact hb h

private theorem n8 (h2 : (2:K) ≠ 0) : (8:K) ≠ 0 := by
  have h : (8:K) = 2*2*2 := by grind
  rw [h]; exact mulNZ (mulNZ h2 h2) h2

private theorem n9 (h3 : (3:K) ≠ 0) : (9:K) ≠ 0 := by
  have h : (9:K) = 3*3 := by grind
  rw [h]; exact mulNZ h3 h3

private theorem n27 (h3 : (3:K) ≠ 0) : (27:K) ≠ 0 := by
  have h : (27:K) = 3*3*3 := by grind
  rw [h]; exact mulNZ (mulNZ h3 h3) h3

@[ext] structure V3 (K : Type) where
  x : K
  y : K
  z : K

def z3 : V3 K := ⟨0,0,0⟩
def add (u v : V3 K) : V3 K := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def sub (u v : V3 K) : V3 K := ⟨u.x-v.x,u.y-v.y,u.z-v.z⟩
def dot (u v : V3 K) : K := u.x*v.x+u.y*v.y+u.z*v.z

def delta (f : V3 K → V3 K) (u d : V3 K) : K := dot d (sub (f (add u d)) (f u))

-- Literal arXiv v1 equation (14), in dual coordinate order f3,f2,f1.
-- j is the printed a_{1,0,0}, which appears in f3 but not in f1.
def literal14 (e C D a b j : K) (u : V3 K) : V3 K :=
  ⟨-2*u.y^2-2/3*u.z^2-u.x-(2*C+b)*u.y-(2*D+j)*u.z,
   -4/3*u.y^3-4*e/9*u.z^3-4/9*u.y*u.z^2+4*e/3*u.y^2*u.z-2*C*u.y^2
     -(4*e/3*D-2/3*C)*u.z^2-4*e/3*u.x*u.z+4*e/3*C*u.y*u.z+b*u.x-C^2*u.y-(2*C*D+a)*u.z,
   -4/27*u.z^3+4*e/3*u.y^3-4/9*u.y^2*u.z+4*e/9*u.y*u.z^2+(4*e/3*C-2*D)*u.y^2
     -2/3*D*u.z^2+4*e/3*u.x*u.y+4*e/3*D*u.y*u.z+a*u.y-D^2*u.z⟩

theorem literal_pair_identity (h3 : (3:K) ≠ 0) (e C D a b j U V z : K) (he : e^2=1) :
  delta (literal14 e C D a b j) ⟨0,0,z⟩ ⟨U,V,0⟩ =
  -(U+2*e/3*V*z+V*(V+C))^2+8*e/3*V^2*(V+C)*z-V^4/3 := by
  have h9 := n9 h3
  have h27 := n27 h3
  simp only [delta,literal14,dot,sub,add]
  grind

theorem literal_preprint_nonovoid (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0)
    (e C D a b j : K) (he : e^2 = 1) :
    ∃ (u d : V3 K), d ≠ z3 ∧ delta (literal14 e C D a b j) u d = 0 := by
  have h1 : (1:K) ≠ 0 := Ne.symm Field.zero_ne_one
  have hne : ∃ V : K, V ≠ 0 ∧ V+C ≠ 0 := by
    by_cases hc : 1+C = 0
    · refine ⟨2,h2,?_⟩; grind
    · exact ⟨1,h1,hc⟩
  obtain ⟨V,hV,hVC⟩ := hne
  have he0 : e ≠ 0 := by grind
  have h8 := n8 h2
  have hden := mulNZ (mulNZ h8 he0) hVC
  let z := V^2/(8*e*(V+C))
  let U := -(2*e/3*V*z+V*(V+C))
  refine ⟨⟨0,0,z⟩,⟨U,V,0⟩,?_,?_⟩
  · intro h; exact hV (congrArg V3.y h)
  · rw [literal_pair_identity h3 e C D a b j U V z he]
    dsimp [U,z]
    grind

-- The actual odd Kantor formulas of source section 3.3.
def canonical (u : V3 K) : V3 K :=
  ⟨-3*u.x-3*u.y^2-9*u.z^2,
   -u.y^3-3*u.y*u.z^2+6*u.x*u.z+3*u.y^2*u.z+9*u.z^3,
   -6*u.x*u.y-3*u.y^3-9*u.z^3-9*u.z^2*u.y-3*u.y^2*u.z⟩

-- A = diag(1/2,1,-e/3), lambda = 4/3; N_e(u)=lambda A^T F(Au).
def baseA (e : K) (u : V3 K) : V3 K := ⟨u.x/2,u.y,-e*u.z/3⟩
def dualA (e : K) (v : V3 K) : V3 K := ⟨2/3*v.x,4/3*v.y,-4*e/9*v.z⟩
def normal (e : K) (u : V3 K) : V3 K :=
  ⟨-u.x-2*u.y^2-2/3*u.z^2,
   -4/3*u.y^3-4*e/9*u.z^3-4/9*u.y*u.z^2-4*e/3*u.y^2*u.z-4*e/3*u.x*u.z,
   -4/27*u.z^3+4*e/3*u.y^3-4/9*u.y^2*u.z+4*e/9*u.y*u.z^2+4*e/3*u.x*u.y⟩

theorem normalized_from_canonical (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0)
  (e : K) (he : e^2=1) (u : V3 K) : normal e u = dualA e (canonical (baseA e u)) := by
  have h9 := n9 h3
  have h27 := n27 h3
  ext <;> simp only [normal,dualA,canonical,baseA] <;> grind

def qform (d : V3 K) : K := d.y^2+d.z^2/3
def lin (e C D : K) (u d : V3 K) : K :=
  d.x+(2*u.y+2*e/3*u.z+C)*d.y+(-2*e/3*u.y+2/3*u.z+D)*d.z+qform d

theorem normalized_difference (h3 : (3:K) ≠ 0) (e : K) (he : e^2=1) (u d : V3 K) :
  delta (normal e) u d = -(lin e 0 0 u d)^2-(qform d)^2/3 := by
  have h9 := n9 h3
  have h27 := n27 h3
  simp only [delta,normal,lin,qform,dot,sub,add]
  grind

-- The translation absorbs the two affine constants in the normalized kernel.
def hshift (e C D : K) : V3 K := ⟨0,3/8*(C-e*D),3/8*(e*C+3*D)⟩
def skew (A B E : K) (u : V3 K) : V3 K := ⟨-A*u.y-B*u.z,A*u.x-E*u.z,B*u.x+E*u.y⟩
def translated (e C D : K) (u : V3 K) : V3 K := sub (normal e (add u (hshift e C D))) (normal e (hshift e C D))
def repair (e C D A B E : K) (u : V3 K) : V3 K := add (translated e C D u) (skew A B E u)

theorem shifted_lin (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0) (e C D : K) (he : e^2=1) (u d : V3 K) :
  lin e 0 0 (add u (hshift e C D)) d = lin e C D u d := by
  have h8 := n8 h2
  simp only [lin,hshift,add]
  grind

theorem repaired_difference (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0)
  (e C D A B E : K) (he : e^2=1) (u d : V3 K) :
  delta (repair e C D A B E) u d = -(lin e C D u d)^2-(qform d)^2/3 := by
  have ht : delta (repair e C D A B E) u d = delta (normal e) (add u (hshift e C D)) d := by
    simp only [delta,repair,translated,skew,add,sub,dot]
    grind
  rw [ht,normalized_difference h3 e he,shifted_lin h2 h3 e C D he]

-- The normalized pair-difference kernel determines any map up to a constant
-- and a skew linear map. No polynomial or degree assumption.
def e1 : V3 K := ⟨1,0,0⟩
def e2 : V3 K := ⟨0,1,0⟩
def e3 : V3 K := ⟨0,0,1⟩

theorem delta_rigidity (f g : V3 K → V3 K)
    (h : ∀ u d, delta f u d = delta g u d) :
    ∃ (k : V3 K) (A B E : K), ∀ u, g u = add (add (f u) k) (skew A B E u) := by
  let k := sub (g z3) (f z3)
  let w := fun u => sub (sub (g u) (f u)) k
  have hw : w z3 = z3 := by ext <;> simp only [w,k,sub,z3] <;> grind
  have hwD : ∀ u d, dot d (sub (w (add u d)) (w u)) = 0 := by
    intro u d
    have h' := h u d
    simp only [delta,dot,sub] at h'
    simp only [w,k,sub,dot]
    grind
  have hwDiag : ∀ u, dot u (w u) = 0 := by
    intro u
    have hz : add z3 u = u := by ext <;> simp only [add,z3] <;> grind
    have h' := hwD z3 u
    rw [hz,hw] at h'
    simp only [dot,sub,z3] at h' ⊢
    grind
  have hwCross : ∀ u v, dot u (w v) + dot v (w u) = 0 := by
    intro u v
    have hv : add v (sub u v) = u := by ext <;> simp only [add,sub] <;> grind
    have h' := hwD v (sub u v)
    rw [hv] at h'
    have h1 := hwDiag u
    have h2 := hwDiag v
    simp only [dot,sub] at h' h1 h2 ⊢
    grind
  have h11 := hwDiag e1
  have h22 := hwDiag e2
  have h33 := hwDiag e3
  have h12 := hwCross e1 e2
  have h13 := hwCross e1 e3
  have h23 := hwCross e2 e3
  simp only [dot,e1,e2,e3] at h11 h22 h33 h12 h13 h23
  refine ⟨k,(w e1).y,(w e1).z,(w e2).z,?_⟩
  intro u
  have h1u := hwCross u e1
  have h2u := hwCross u e2
  have h3u := hwCross u e3
  -- Preserve the opaque values w(e_i) before unfolding coordinate expressions.
  have wEq : w u = skew (w e1).y (w e1).z (w e2).z u := by
    ext <;> simp only [skew] <;> simp only [dot,e1,e2,e3] at h1u h2u h3u ⊢ <;> grind
  have heq : g u = add (add (f u) k) (w u) := by
    ext <;> simp only [add,w,sub] <;> grind
  exact heq.trans (congrArg (add (add (f u) k)) wEq)

theorem normalized_kernel_classification (h2 : (2:K) ≠ 0) (h3 : (3:K) ≠ 0)
    (e C D : K) (he : e^2=1) (g : V3 K → V3 K)
    (hg : ∀ u d, delta g u d = -(lin e C D u d)^2-(qform d)^2/3) :
    ∃ (k : V3 K) (A B E : K), ∀ u, g u = add (add (translated e C D u) k) (skew A B E u) := by
  have hh : ∀ u d, delta (translated e C D) u d = delta g u d := by
    intro u d
    rw [hg]
    have h := repaired_difference h2 h3 e C D 0 0 0 he u d
    have hz : ∀ v, repair e C D 0 0 0 v = translated e C D v := by
      intro v; ext <;> simp only [repair,add,skew] <;> grind
    have hh' : repair e C D 0 0 0 = translated e C D := funext hz
    rwa [hh'] at h
  exact delta_rigidity _ _ hh

#print axioms literal_preprint_nonovoid
#print axioms normalized_from_canonical
#print axioms normalized_difference
#print axioms repaired_difference
#print axioms delta_rigidity
#print axioms normalized_kernel_classification
end KantorOddCritic
