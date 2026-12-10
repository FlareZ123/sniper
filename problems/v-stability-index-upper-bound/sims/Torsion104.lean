import Std

namespace Torsion104

def RepLE (k a b c : Nat) : Prop :=
  exists s t p q r : Nat, s+t+p+q+r=k /\
    s+5*t+11*p<=a /\ 5*s+t+11*q<=b /\ 5*s+5*t+11*r<=c

theorem nonmember_top : Not (RepLE 13 42 42 60) := by
  rintro ⟨s,t,p,q,r,hk,ha,hb,hc⟩
  have hs : s <= 12 := by omega
  have ht : t <= 12 := by omega
  have hslack : (s+5*t+11*p=41 /\ 5*s+t+11*q=42 /\ 5*s+5*t+11*r=60) ∨
    (s+5*t+11*p=42 /\ 5*s+t+11*q=41 /\ 5*s+5*t+11*r=60) ∨
    (s+5*t+11*p=42 /\ 5*s+t+11*q=42 /\ 5*s+5*t+11*r=59) := by omega
  rcases hslack with h|h|h <;> omega

theorem aug1 : RepLE 13 43 42 60 := by
  exact ⟨7,5,1,0,0,by decide,by decide,by decide,by decide⟩
theorem aug2 : RepLE 13 42 43 60 := by
  exact ⟨5,7,0,1,0,by decide,by decide,by decide,by decide⟩
theorem aug3 : RepLE 13 42 42 61 := by
  exact ⟨5,5,1,1,1,by decide,by decide,by decide,by decide⟩
theorem pure1 : RepLE 14 53 42 60 := by
  exact ⟨2,10,0,2,0,by decide,by decide,by decide,by decide⟩
theorem pure2 : RepLE 14 42 53 60 := by
  exact ⟨10,2,2,0,0,by decide,by decide,by decide,by decide⟩
theorem pure3 : RepLE 14 42 42 71 := by
  exact ⟨7,7,0,0,0,by decide,by decide,by decide,by decide⟩
theorem mixed1 : RepLE 14 43 47 65 := by
  exact ⟨0,2,3,4,5,by decide,by decide,by decide,by decide⟩
theorem mixed2 : RepLE 14 47 43 65 := by
  exact ⟨2,0,4,3,5,by decide,by decide,by decide,by decide⟩

theorem socle_torsion : Not (RepLE 13 42 42 60) /\
    RepLE 13 43 42 60 /\ RepLE 13 42 43 60 /\ RepLE 13 42 42 61 /\
    RepLE 14 53 42 60 /\ RepLE 14 42 53 60 /\ RepLE 14 42 42 71 /\
    RepLE 14 43 47 65 /\ RepLE 14 47 43 65 :=
  ⟨nonmember_top,aug1,aug2,aug3,pure1,pure2,pure3,mixed1,mixed2⟩

-- Integral determinant and Bezout elimination for the whole family.
-- If s+m*t and m*s+t are multiples of d, so are s and t.
theorem residue_injectivity (j s t p q : Int)
    (h1 : s+(3*j+2)*t=(6*j+5)*p)
    (h2 : (3*j+2)*s+t=(6*j+5)*q) :
    (exists z : Int, s=(6*j+5)*z) /\ (exists z : Int, t=(6*j+5)*z) := by
  have hs : 3*s=(6*j+5)*(4*p-4*(3*j+2)*q+(6*j+3)*s) := by grind
  have ht : 3*t=(6*j+5)*(4*q-4*(3*j+2)*p+(6*j+3)*t) := by grind
  constructor
  · refine ⟨(2*j+2)*(4*p-4*(3*j+2)*q+(6*j+3)*s)-s, ?_⟩
    grind
  · refine ⟨(2*j+2)*(4*q-4*(3*j+2)*p+(6*j+3)*t)-t, ?_⟩
    grind

-- Proportional-row obstruction as an exact integer inequality.
theorem proportional_blocker (u v a b c : Nat)
    (hc : 0<c) (hab : c*b<=a) (huv : u=c*v) (h : a<u) : b<v := by
  by_cases hv : v<=b
  · have hm := Nat.mul_le_mul_left c hv
    omega
  · omega

#print axioms Torsion104.socle_torsion
#print axioms Torsion104.residue_injectivity
#print axioms Torsion104.proportional_blocker

end Torsion104
