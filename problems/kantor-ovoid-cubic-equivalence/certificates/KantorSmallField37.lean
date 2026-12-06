import Lean
open Lean.Grind

namespace KantorSmallField37

variable {K : Type} [CommRing K] [IsCharP K 2]

structure V (K : Type) where
  x : K
  y : K
  z : K

structure Quad (K : Type) where
  xx : K
  yy : K
  zz : K
  xy : K
  xz : K
  yz : K

def q (c : Quad K) (u : V K) : K :=
  c.xx*u.x^2+c.yy*u.y^2+c.zz*u.z^2+c.xy*u.x*u.y+c.xz*u.x*u.z+c.yz*u.y*u.z

def b (c : Quad K) (u v : V K) : K :=
  c.xy*(u.x*v.y+u.y*v.x)+c.xz*(u.x*v.z+u.z*v.x)+c.yz*(u.y*v.z+u.z*v.y)

def line (u v : V K) (t : K) : V K := ⟨t*u.x+v.x,t*u.y+v.y,t*u.z+v.z⟩

def rad (c : Quad K) : V K := ⟨c.yz,c.xz,c.xy⟩

theorem radical (c : Quad K) (u : V K) : b c (rad c) u=0 := by
  cases c; cases u; unfold b rad; grind

theorem zeroCrossRadical (c : Quad K) (u : V K)
    (hxy : c.xy=0) (hxz : c.xz=0) (hyz : c.yz=0) :
    b c ⟨1,0,0⟩ u=0 := by
  cases c; cases u; unfold b; grind

theorem quadraticLine (c : Quad K) (p d : V K) (t : K) :
    q c (line p d t)=t^2*q c p+t*b c p d+q c d := by
  cases c; cases p; cases d; unfold q b line; grind

theorem tangentLine (c : Quad K) (p d : V K) (t : K)
    (hp : q c p=0) (hb : b c p d=0) :
    q c (line p d t)=q c d := by
  rw [quadraticLine, hp, hb]; grind

structure Cubic (K : Type) where
  xxx : K
  yyy : K
  zzz : K
  xxy : K
  xxz : K
  yyx : K
  yyz : K
  zzx : K
  zzy : K
  xyz : K

def g (c : Cubic K) (u : V K) : K :=
  c.xxx*u.x^3+c.yyy*u.y^3+c.zzz*u.z^3+
  c.xxy*u.x^2*u.y+c.xxz*u.x^2*u.z+
  c.yyx*u.y^2*u.x+c.yyz*u.y^2*u.z+
  c.zzx*u.z^2*u.x+c.zzy*u.z^2*u.y+c.xyz*u.x*u.y*u.z

set_option maxHeartbeats 6000000 in
theorem cubicFourPoint (c : Cubic K) (p d : V K) (w : K) :
    g c (line p d 0)+g c (line p d 1)+g c (line p d w)+g c (line p d (w+1)) =
      (w^2+w)*g c p := by
  cases c; cases p; cases d; unfold g line; grind

section Fields
variable {L : Type} [Field L] [IsCharP L 2]

theorem tangentObstruction (c : Quad L) (a : Cubic L) (p d : V L)
    (hp : q c p=0) (hb : b c p d=0) (hd : q c d≠0)
    (w : L) (hw0 : w≠0) (hw1 : w≠1)
    (disjoint : ∀ u : V L, q c u≠0 → g a u=0) : g a p=0 := by
  have h (t : L) : g a (line p d t)=0 := by
    apply disjoint
    rw [tangentLine c p d t hp hb]
    exact hd
  have h4 := cubicFourPoint a p d w
  rw [h 0,h 1,h w,h (w+1)] at h4
  have hplus : w+1≠0 := by grind
  have hprod : w*(w+1)≠0 := by grind
  have hw : w^2+w≠0 := by grind
  grind

end Fields

#print axioms radical
#print axioms zeroCrossRadical
#print axioms quadraticLine
#print axioms tangentLine
#print axioms cubicFourPoint
#print axioms tangentObstruction

end KantorSmallField37
