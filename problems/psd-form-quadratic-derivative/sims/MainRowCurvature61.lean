import Std
namespace MainRowCurvature61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Rare-face stationary polynomials: the four point/gradient constraints
-- force this exact linear combination of the two known annihilators.
theorem face_annihilator (e P b A c B E F : Rat)
    (he : e != 0)
    (hZ : c*e^2+2*A*(P-b)+B*e=0)
    (hV : c*P*e^2+A*(P-b)^2+B*P*e+E*e^2+F*e=0)
    (hR : 2*c*P*e+B*P+2*E*e+F=0) :
    B = -2*A*(P-b)/e-c*e ∧
    E = A*((P-b)/e)^2-c*P ∧
    F = 2*A*b*(P-b)/e+c*P*e := by grind

-- A multiplier variation in the central diagonal kills the second
-- derivative annihilator, because the balanced exposed C is finite.
theorem second_annihilator (C b t : Rat) (h : C*(b-3*t)=4) :
    C*(6*t-2*b) = -8 := by grind

-- Single-row odd constraint elimination in rationalized coordinates.
theorem eliminate (x r a b c f h d : Rat) (hx : x != 0)
    (h1 : 5*a-7*b-12*c+3*x*r*f+x*h=0)
    (h2 : a+c*(1+r)+d+f*(1+r)+h=0) :
    h=(-5*a+7*b+12*c-3*x*r*f)/x ∧ d= -a-c*(1+r)-f*(1+r)-h := by grind

-- Exact stationary point of the central-base four-dimensional quadratic.
def A : Rat := -19615362525/35205040628
def B : Rat := 10252155045/35205040628
def C : Rat := 9525860325/35205040628
def F : Rat := -3888450859275/70410081256

theorem central_stationary :
    (49982021/2408640)*A-(3203417/160576)*B-(19388503/602160)*C-(35551/75270)*F=0 ∧
    -(3203417/160576)*A+(4700563/160576)*B+(1965075/40144)*C+(44821/75270)*F=0 ∧
    -(19388503/602160)*A+(1965075/40144)*B+(204468443/2258100)*C+(37274/37635)*F=2 ∧
    -(35551/75270)*A+(44821/75270)*B+(37274/37635)*C+(189808/8467875)*F= -(8/15) := by
  decide +kernel

theorem central_min : (-4*C+(16/15)*F)/2 = -527985974895/17602520314 := by decide +kernel

theorem central_physical :
    (2*30+8+16/15+2*30*(13/15)+4*(-527985974895/17602520314) : Rat)=143509198262/132018902355 := by decide +kernel

theorem central_shift :
    -(143509198262/132018902355 : Rat)/30 = -71754599131/1980283535325 := by grind

#print axioms face_annihilator
#print axioms second_annihilator
#print axioms eliminate
#print axioms central_stationary
#print axioms central_min
#print axioms central_physical
#print axioms central_shift
end MainRowCurvature61
