import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace QuadraticSlope25

-- The actual field calculations are over F_3, represented by Fin 3.
def signed (a : Fin 3) : Int := if a = 0 then 0 else if a = 1 then 1 else -1

theorem balancedFourNorm : forall a b c d : Fin 3,
    signed a + signed b + signed c + signed d = 0 ->
    (a != 0 || b != 0 || c != 0 || d != 0) = true ->
    a*a+b*b+c*c+d*d != 0 := by decide

theorem twoSquareAnisotropic : forall a b : Fin 3,
    a*a+b*b=0 -> a=0 /\ b=0 := by decide

theorem normProductCollapse : forall a b c : Fin 3,
    a*a+b*b+c*c=0 -> a*b*c=0 -> a=0 /\ b=0 /\ c=0 := by decide

theorem zeroSumFourCoordinates : forall a b c d : Fin 3,
    a+b+c+d=0 ->
      a*a+b*b+c*c+d*d=(a+b)*(a+b)+(a+c)*(a+c)+(b+c)*(b+c) /\
      a*b*c+a*b*d+a*c*d+b*c*d=0-(a+b)*(a+c)*(b+c) := by decide

theorem zeroSumCoordinateInjective : forall a b c d a' b' c' d' : Fin 3,
    a+b+c+d=0 -> a'+b'+c'+d'=0 ->
    a+b=a'+b' -> a+c=a'+c' -> b+c=b'+c' ->
    a=a' /\ b=b' /\ c=c' /\ d=d' := by decide

@[simp] theorem mulZero3 : forall a : Fin 3, a*0=0 := by decide
@[simp] theorem zeroMul3 : forall a : Fin 3, 0*a=0 := by decide
@[simp] theorem addZero3 : forall a : Fin 3, a+0=a := by decide
@[simp] theorem zeroAdd3 : forall a : Fin 3, 0+a=a := by decide

-- Leading-coefficient elimination: only four coefficient equations needed.
-- hN4,hP6 are [t^4] norm and [t^6] product; hN2,hP3 are [t^2]
-- norm and [t^3] product in the original quadratic triple.
theorem quadraticReductionConstant
    (p0 p1 p2 q0 q1 q2 r0 r1 r2 : Fin 3)
    (hN4 : p2*p2+q2*q2+r2*r2=0)
    (hP6 : p2*q2*r2=0)
    (hN2 : p1*p1+q1*q1+r1*r1+2*(p0*p2+q0*q2+r0*r2)=0)
    (hP3 : p1*q1*r1+p2*q1*r0+p2*q0*r1+p1*q2*r0+p0*q2*r1+p1*q0*r2+p0*q1*r2=0) :
    p1=0 /\ q1=0 /\ r1=0 /\ p2=0 /\ q2=0 /\ r2=0 := by
  obtain ⟨hp,hq,hr⟩ := normProductCollapse p2 q2 r2 hN4 hP6
  have hn : p1*p1+q1*q1+r1*r1=0 := by simpa [hp,hq,hr] using hN2
  have hh : p1*q1*r1=0 := by simpa [hp,hq,hr] using hP3
  obtain ⟨hp1,hq1,hr1⟩ := normProductCollapse p1 q1 r1 hn hh
  exact ⟨hp1,hq1,hr1,hp,hq,hr⟩

-- If the sum of three squares vanishes, either all leading coefficients
-- vanish or all three are units. Used for the cubic-degree refinement.
theorem normLeadingTrichotomy : forall a b c : Fin 3,
    a*a+b*b+c*c=0 ->
    (a=0 /\ b=0 /\ c=0) \/ (a != 0 /\ b != 0 /\ c != 0) := by decide

-- Integer coefficient identities used in the characteristic-zero argument.
def C (a : Fin 6 -> Int) : Int :=
    a 0 ^ 3 + a 1 ^ 3 + a 2 ^ 3 + a 3 ^ 3 + a 4 ^ 3 + a 5 ^ 3

def T (a b c : Fin 6 -> Int) : Int :=
    a 0*b 0*c 0 + a 1*b 1*c 1 + a 2*b 2*c 2 + a 3*b 3*c 3 + a 4*b 4*c 4 + a 5*b 5*c 5

theorem cubeTranslation (a b : Fin 6 -> Int) (h : Int) :
    C (fun i => a i - h*b i) =
      C a - 3*h*T a a b + 3*h*h*T a b b - h^3*C b := by
  simp [C,T]
  grind

theorem tangentExpansion (u k v j : Fin 6 -> Int) (h : Int) :
    T (fun i => u i+h*k i) (fun i => u i+h*k i) (fun i => v i+h*j i) =
      T u u v+h*(T u u j+2*T u k v)+h*h*(2*T u k j+T k k v)+h^3*T k k j := by
  simp [T]
  grind

theorem newtonFour (a b c d : Int) :
    a^3+b^3+c^3+d^3=(a+b+c+d)^3-3*(a+b+c+d)*(a*b+a*c+a*d+b*c+b*d+c*d)+3*(a*b*c+a*b*d+a*c*d+b*c*d) := by grind

theorem pairCube (a b : Int) : a^3+b^3=(a+b)*((a+b)^2-3*a*b) := by grind

#print axioms balancedFourNorm
#print axioms twoSquareAnisotropic
#print axioms normProductCollapse
#print axioms zeroSumFourCoordinates
#print axioms zeroSumCoordinateInjective
#print axioms quadraticReductionConstant
#print axioms normLeadingTrichotomy
#print axioms cubeTranslation
#print axioms tangentExpansion
#print axioms newtonFour
#print axioms pairCube

end QuadraticSlope25
