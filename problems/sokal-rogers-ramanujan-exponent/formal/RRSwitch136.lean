import Std
namespace RRSwitch136
set_option maxHeartbeats 10000000
-- Homogenized polynomial evaluation: b=B/D and r=R/E.
def p5 (B D R E : Int) : Int :=
  (3*E+R)*B^3 + (54*E+18*R)*B^2*D + (81*E+107*R)*B*D^2 + (210*R-90*E)*D^3
def h (B D R E : Int) : Int :=
  (R^3+35*R^2*E-161*R*E^2-195*E^3)*B^2 +
  (13*R^3+423*R^2*E-157*R*E^2-343*E^3)*B*D +
  (42*R^3+798*R^2*E+422*R*E^2+338*E^3)*D^2
def p7 (B D R E : Int) : Int :=
  (R^3+7*R^2*E+15*R*E^2+9*E^3)*B^6 +
  (51*R^3+357*R^2*E+765*R*E^2+459*E^3)*B^5*D +
  (1075*R^3+6685*R^2*E+12765*R*E^2+7155*E^3)*B^4*D^2 +
  (11985*R^3+62055*R^2*E+92415*R*E^2+42345*E^3)*B^3*D^3 +
  (74524*R^3+310828*R^2*E+314820*R*E^2+78516*E^3)*B^2*D^4 +
  (245004*R^3+819588*R^2*E+496500*R*E^2+2556*E^3)*B*D^5 +
  (332640*R^3+917280*R^2*E+272160*R*E^2-70560*E^3)*D^6
def quotient (B D R E : Int) : Int :=
  (R+E)*((R+3*E)*B^3+(33*R+99*E)*B^2*D+(374*R+522*E)*B*D^2+(1512*R+2136*E)*D^3)
theorem division_identity (B D R E : Int) :
  p7 B D R E = p5 B D R E * quotient B D R E + 360 * h B D R E * D^4 := by
  unfold p7 p5 quotient h
  grind
-- The exact endpoint signs locate the unique switch. r(.785)=1849/127449;
-- r(.787)=45369/3193369. The b brackets have denominator one million.
theorem b_upper_785 : p5 709448 1000000 1849 127449 > 0 := by decide
theorem h_positive_785 : h 709448 1000000 1849 127449 > 0 := by decide
theorem b_lower_787 : p5 709987 1000000 45369 3193369 < 0 := by decide
theorem h_negative_787 : h 709987 1000000 45369 3193369 < 0 := by decide
-- A one-micro-unit bracket for the transition in q.
theorem b_upper_785376 : p5 709549276 1000000000 (214624^2) (1785376^2) > 0 := by decide
theorem h_positive_785376 : h 709549276 1000000000 (214624^2) (1785376^2) > 0 := by decide
theorem b_lower_785377 : p5 709549546 1000000000 (214623^2) (1785377^2) < 0 := by decide
theorem h_negative_785377 : h 709549546 1000000000 (214623^2) (1785377^2) < 0 := by decide
-- Both polynomial roots exist in (0,1) over their indicated ranges.
theorem p5_zero_upper : p5 0 1 843 10000 < 0 := by decide
theorem p5_one_lower : p5 1 1 0 1 > 0 := by decide
theorem p5_half_upper : p5 1 2 843 10000 < 0 := by decide
theorem p7_zero_upper : p7 0 1 1 49 < 0 := by decide
theorem p7_one_lower : p7 1 1 0 1 > 0 := by decide
-- r(.55)=81/961 and r(.87)=169/34969; certified intervals enclose endpoints.
theorem range5_left : (1410000 : Int)*3193369 < 45369*100000000 := by decide
theorem range5_right : (81 : Int)*100000000 < 8430000*961 := by decide
theorem range7_left : (480000 : Int)*34969 < 169*100000000 := by decide
theorem range7_right : (1849 : Int)*100000000 < 1460000*127449 := by decide
#print axioms division_identity
#print axioms b_upper_785
#print axioms h_positive_785
#print axioms b_lower_787
#print axioms h_negative_787
#print axioms b_upper_785376
#print axioms h_positive_785376
#print axioms b_lower_785377
#print axioms h_negative_785377
#print axioms p5_zero_upper
#print axioms p5_one_lower
#print axioms p5_half_upper
#print axioms p7_zero_upper
#print axioms p7_one_lower
#print axioms range5_left
#print axioms range5_right
#print axioms range7_left
#print axioms range7_right
end RRSwitch136
