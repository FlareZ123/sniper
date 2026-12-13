import Lean

namespace TightDegreeEight88

theorem pair_identification12_6 (p t : Nat) (hp : p <= 1)
    (ht : t+2*p=9) (shape : t=1 \/ t=3 \/ t=5 \/ t=9) : p=0 /\ t=9 := by omega
theorem no_single_avoid (a : Nat) (ha : a=3 \/ a=9) : Not (a=1) := by omega
theorem no_nine_anchor_outside (upper : Nat) (h : upper=5) : upper<6 := by omega
theorem nine_anchor_inside (t upper : Nat) (htlo : 1 <= t) (hthi : t <= 4)
    (hu : upper=2+t) (hmin : 6 <= upper) : t=4 /\ upper=6 := by omega
theorem two_outside_both (a b unionCount common : Nat)
    (ha : 6 <= a) (hb : 6 <= b) (hu : unionCount <= 6)
    (hc : a+b=unionCount+common) (hmax : common <= 5) : False := by omega

-- Degree excess above six in a nonspecial family of eight active vertices.
-- a,b,c,d,e count degrees 8,9,10,11,12, respectively.
theorem eight_even_profiles (a b c d e : Nat)
    (hs : 2*a+3*b+4*c+5*d+6*e=8) (hb : b=0) (he : e=0)
    (hpar : (b+d)%2=0) :
    (a=4 /\ c=0 /\ d=0) \/ (a=2 /\ c=1 /\ d=0) \/ (a=0 /\ c=2 /\ d=0) := by omega
theorem twelve_profile (a b c d e : Nat)
    (hs : 2*a+3*b+4*c+5*d+6*e=8) (he : 1 <= e) :
    a=1 /\ b=0 /\ c=0 /\ d=0 /\ e=1 := by omega
theorem no_degree13 (a b c d e f : Nat)
    (hs : 2*a+3*b+4*c+5*d+6*e+7*f=8) : f=0 := by omega

#print axioms pair_identification12_6
#print axioms no_single_avoid
#print axioms no_nine_anchor_outside
#print axioms nine_anchor_inside
#print axioms two_outside_both
#print axioms eight_even_profiles
#print axioms twelve_profile
#print axioms no_degree13
end TightDegreeEight88
