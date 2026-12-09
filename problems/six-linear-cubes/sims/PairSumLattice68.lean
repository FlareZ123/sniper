import Std
namespace PairSumLattice68
set_option maxHeartbeats 0

structure V where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

def dot (a b : V) : Int := a.x*b.x+a.y*b.y+a.z*b.z
def cross (a b : V) : V := ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩
def smul (k : Int) (a : V) : V := ⟨k*a.x,k*a.y,k*a.z⟩
def add (a b : V) : V := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
def diag (c a : V) : V := ⟨c.x*a.x,c.y*a.y,c.z*a.z⟩
def q (c a : V) : Int := dot (diag c a) a
def P (c : V) : Int := c.x*c.y*c.z

theorem cross_orthogonal (u w : V) : dot u (cross u w)=0 := by
  cases u; cases w
  simp [dot,cross]
  grind

theorem weighted_cross (c a w : V) :
    q c (cross (diag c a) w) + P c*(dot a w)^2 =
      q c a*(c.y*c.z*w.x^2+c.z*c.x*w.y^2+c.x*c.y*w.z^2) := by
  cases c; cases a; cases w
  simp [q,dot,cross,diag,P,Int.pow_succ]
  grind

theorem primitive_kernel (v b e : V) (hv : dot v e=1) (hb : dot v b=0) :
    cross v (cross b e)=b := by
  cases v; cases b; cases e
  simp [dot,cross] at *
  grind

theorem parity_lift (a e w : V) (h : Int) (he : dot a e=1) :
    dot a (add w (smul (h-dot a w) e))=h := by
  cases a; cases e; cases w
  simp [dot,add,smul] at *
  grind

theorem cross_linear (v w e : V) (k : Int) :
    cross v (add w (smul k e))=add (cross v w) (smul k (cross v e)) := by
  cases v; cases w; cases e
  simp [cross,add,smul]
  grind

theorem parity_preserved (v a e w : V) (h k : Int) (hk : h-dot a w=2*k) :
    let b := cross v (add w (smul (h-dot a w) e))
    let b0 := cross v w
    b.x%2=b0.x%2 ∧ b.y%2=b0.y%2 ∧ b.z%2=b0.z%2 := by
  dsimp only
  rw [hk, cross_linear]
  simp only [add,smul]
  constructor
  · have H : 2*k*(cross v e).x=2*(k*(cross v e).x) := by grind
    rw [H]
    omega
  · constructor
    · have H : 2*k*(cross v e).y=2*(k*(cross v e).y) := by grind
      rw [H]
      omega
    · have H : 2*k*(cross v e).z=2*(k*(cross v e).z) := by grind
      rw [H]
      omega

theorem lattice_norm (c a v w : V) (g h : Int) (hv : diag c a=smul g v)
    (ha : q c a=0) (hw : dot a w=h) :
    g*g*q c (cross v w) = -P c*h*h := by
  have H := weighted_cross c a w
  rw [hv,ha,hw] at H
  cases c; cases v; cases w
  simp [q,dot,diag,cross,smul,P,Int.pow_succ] at H ⊢
  grind

theorem lattice_orthogonal (c a v w : V) (g : Int) (hg : g≠0)
    (hv : diag c a=smul g v) : dot (diag c a) (cross v w)=0 := by
  rw [hv]
  have H := cross_orthogonal v w
  cases v; cases w
  simp [dot,cross,smul] at H ⊢
  grind

theorem pair_cube (a x b d : Int) :
    4*((a*x+b)^3+(-a*x+d)^3) = (b+d)^3+3*(b+d)*(2*a*x+b-d)^2 := by
  simp [Int.pow_succ]
  grind

theorem quad_expand (c a b : V) (x : Int) :
    q c (add (smul (2*x) a) b) = 4*x*x*q c a+4*x*dot (diag c a) b+q c b := by
  cases c; cases a; cases b
  simp [q,dot,diag,add,smul]
  grind

theorem identity (a b d : V) (x N : Int)
    (ha : q (add b d) a=0)
    (hb : dot (diag (add b d) a) (add b (smul (-1) d))=0)
    (hc : (b.x+d.x)^3+(b.y+d.y)^3+(b.z+d.z)^3+
      3*q (add b d) (add b (smul (-1) d))=4*N) :
    (a.x*x+b.x)^3+(-a.x*x+d.x)^3+
    (a.y*x+b.y)^3+(-a.y*x+d.y)^3+
    (a.z*x+b.z)^3+(-a.z*x+d.z)^3=N := by
  have H := quad_expand (add b d) a (add b (smul (-1) d)) x
  rw [ha,hb] at H
  simp only [Int.mul_zero,Int.zero_add] at H
  have E : 4*((a.x*x+b.x)^3+(-a.x*x+d.x)^3+
    (a.y*x+b.y)^3+(-a.y*x+d.y)^3+
    (a.z*x+b.z)^3+(-a.z*x+d.z)^3)=
    (b.x+d.x)^3+(b.y+d.y)^3+(b.z+d.z)^3+
      3*q (add b d) (add (smul (2*x) a) (add b (smul (-1) d))) := by
    have H1 := pair_cube a.x x b.x d.x
    have H2 := pair_cube a.y x b.y d.y
    have H3 := pair_cube a.z x b.z d.z
    have E1 : q (add b d) (add (smul (2*x) a) (add b (smul (-1) d))) =
      (b.x+d.x)*(2*a.x*x+b.x-d.x)^2+
      (b.y+d.y)*(2*a.y*x+b.y-d.y)^2+
      (b.z+d.z)*(2*a.z*x+b.z-d.z)^2 := by
      cases a; cases b; cases d
      simp [q,dot,diag,add,smul,Int.pow_succ]
      grind
    rw [E1]
    simp only [Int.mul_assoc] at H1 H2 H3 ⊢
    omega
  rw [H,hc] at E
  omega

#print axioms cross_orthogonal
#print axioms weighted_cross
#print axioms primitive_kernel
#print axioms parity_lift
#print axioms cross_linear
#print axioms parity_preserved
#print axioms lattice_norm
#print axioms lattice_orthogonal
#print axioms pair_cube
#print axioms quad_expand
#print axioms identity
end PairSumLattice68
