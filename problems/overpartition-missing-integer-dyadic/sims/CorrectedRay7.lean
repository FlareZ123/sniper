import Std
namespace CorrectedRay7
theorem absorb (f q z0 zL : Int)
    (h : q % 2 = (z0 + zL) % 2) :
    (f + 4*q) % 8 = (f + 4*(zL-z0)) % 8 := by omega
theorem shift_mod4 (a b c d e : Int)
    (h : (c-a)%2 = 0) :
    (2*a+b-4*e+2*c-d)%4=(b-d)%4 := by omega
theorem adjacent_mod8 (a b c d e : Int)
    (h : (c-a)%4 = 0) :
    (2*a+b-4*e+2*c-d)%8=(b-d+4*(a+e))%8 := by omega
theorem cross_collapse (G H : Int)
    (h : G%4=(2*H)%4) : (2*G)%8=(4*H)%8 := by omega
theorem drift (f g b d H He : Int)
    (hf : (f+4*He)%8=0) (hg : (g+4*He)%8=0)
    (h : (f+g)%8=(b-d+4*H)%8) :
    (d-b)%8=(4*H)%8 := by omega
theorem weighted (f w a c H He : Int)
    (h : (c-a)%8=(4*H)%8)
    (hw : f=w+a-c) :
    (f+4*He)%8=0 ↔ (w-4*(H+He))%8=0 := by omega
theorem window_const (a c s H : Int)
    (h : (c-a)%8=(4*H)%8) (hs : s%4=(2*H)%4) :
    (2*s+3*(c-a))%8=0 := by omega
end CorrectedRay7
#print axioms CorrectedRay7.absorb
#print axioms CorrectedRay7.shift_mod4
#print axioms CorrectedRay7.adjacent_mod8
#print axioms CorrectedRay7.cross_collapse
#print axioms CorrectedRay7.drift
#print axioms CorrectedRay7.weighted
#print axioms CorrectedRay7.window_const
