import Std
namespace ConcentricSphereExtrema102

-- Homogeneous certificate for the derivative in the smallest radius.
theorem d5_smallest_certificate (u v w : Rat) :
    let h := 2*u+v+w
    let s := u+w
    let t := u+v+w
    let p := 8*s*s-39*s*t-3*s*h+21*t*t+21*t*h
    let n := 40*s^3-24*s*s*t-48*s*s*h+21*s*t*t-18*s*t*h-3*s*h*h-20*t^3+51*t*t*h-42*t*h*h+11*h^3
    16*s^5*p^2-w^3*n^2 =
    10816*u^9 +
    52416*u^8*v +
    82368*u^8*w +
    98448*u^7*v^2 +
    365568*u^7*v*w +
    274752*u^7*w^2 +
    84672*u^6*v^3 +
    622608*u^6*v^2*w +
    1103424*u^6*v*w^2 +
    514479*u^6*w^3 +
    28224*u^5*v^4 +
    479808*u^5*v^3*w +
    1675296*u^5*v^2*w^2 +
    1856862*u^5*v*w^3 +
    580104*u^5*w^4 +
    141120*u^4*v^4*w +
    1128960*u^4*v^3*w^2 +
    2472015*u^4*v^2*w^3 +
    1880760*u^4*v*w^4 +
    397152*u^4*w^5 +
    282240*u^3*v^4*w^2 +
    1411200*u^3*v^3*w^3 +
    2150400*u^3*v^2*w^4 +
    1160544*u^3*v*w^5 +
    159936*u^3*w^6 +
    282240*u^2*v^4*w^3 +
    987840*u^2*v^3*w^4 +
    1096704*u^2*v^2*w^5 +
    420672*u^2*v*w^6 +
    34560*u^2*w^7 +
    141120*u*v^4*w^4 +
    366912*u*v^3*w^5 +
    301056*u*v^2*w^6 +
    80640*u*v*w^7 +
    3072*u*w^8 +
    28224*v^4*w^5 +
    56448*v^3*w^6 +
    33792*v^2*w^7 +
    6144*v*w^8 := by
  dsimp
  grind

-- Homogeneous certificate along the diagonal of the two smallest radii.
theorem d5_diagonal_certificate (u w : Rat) :
    let h := 2*u+w
    let t := u+w
    let m := 17*t^3-15*t*t*h-45*t*h*h+11*h^3
    64*t^7*(9*h-5*t)^2-w^3*m^2 =
    10816*u^9 +
    82368*u^8*w +
    274752*u^7*w^2 +
    514479*u^6*w^3 +
    580104*u^5*w^4 +
    397152*u^4*w^5 +
    159936*u^3*w^6 +
    34560*u^2*w^7 +
    3072*u*w^8 := by
  dsimp
  grind

-- Three-dimensional diagonal inequality, after squaring positive sides.
theorem d3_diagonal_factor (r : Rat) :
    (2*r*r-1)^3-r^4*(4*r-3)^2 = (1-r)^3*(8*r^3-3*r-1) := by grind

#print axioms d5_smallest_certificate
#print axioms d5_diagonal_certificate
#print axioms d3_diagonal_factor
end ConcentricSphereExtrema102
