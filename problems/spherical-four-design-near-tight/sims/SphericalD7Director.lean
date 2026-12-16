import Std

/-! Integer-scaled consequences of the spectral enclosure for the
negative-sign graph of a hypothetical corank-two spherical 4-design in R^7.
The Fourier series, Weyl inequalities, and PSD compressions are analytic
premises proved separately in the accompanying manuscript. -/
namespace SphericalD7Director

theorem spectral_arithmetic :
    4537 - 1000 - 15923 - 984 > (-669 : Int) * 20 ∧
    4538 - 1000 - 15922 < (-619 : Int) * 20 ∧
    4537 - 1000 - 4452 - 984 > (-2000 : Int) ∧
    4538 - 1000 < (177 : Int) * 20 ∧
    4537 - 1000 - 984 > (127 : Int) * 20 := by decide

theorem scaled_psd_coefficients :
    ((1400 : Int) + 669) * (177 - 1400) = -2530387 ∧
    (37 : Int) * (669 * 177 - 140000) + 2530387 = 1731668 ∧
    (37 : Int) * (177 - 669) * 100 = -1820400 := by decide

theorem edge_common_neighbors (c : Int) (hc : 0 ≤ c)
    (hlo : -1731668 ≤ -370000*c - 1820400 + 2530387)
    (_hhi : -370000*c - 1820400 + 2530387 ≤ 1731668) :
    0 ≤ c ∧ c ≤ 6 := by omega

theorem nonedge_common_neighbors (c : Int)
    (hlo : -1731668 ≤ -370000*c + 2530387)
    (hhi : -370000*c + 2530387 ≤ 1731668) :
    3 ≤ c ∧ c ≤ 11 := by omega

theorem local_compression_coefficients :
    ((-1400 : Int) + 669*36)*7400 = 167861600 ∧
    ((-1400 : Int) + 669*36)*(669*322-274400) - (32200-669*14)^2 = -1859339244 ∧
    -(1400+177*36 : Int)*7400 = -57512800 ∧
    (1400+177*36 : Int)*(177*322+274400) - (-32200-177*14)^2 = 1373030484 := by decide

theorem local_triangles (m : Int)
    (hl : 0 ≤ 167861600*m - 1859339244)
    (hu : 0 ≤ 1373030484 - 57512800*m) :
    12 ≤ m ∧ m ≤ 23 := by omega

theorem total_triangles (t : Int) (hl : 37*12 ≤ 3*t)
    (hu : 3*t ≤ 37*23) : 148 ≤ t ∧ t ≤ 283 := by omega

#print axioms spectral_arithmetic
#print axioms scaled_psd_coefficients
#print axioms edge_common_neighbors
#print axioms nonedge_common_neighbors
#print axioms local_compression_coefficients
#print axioms local_triangles
#print axioms total_triangles
end SphericalD7Director
