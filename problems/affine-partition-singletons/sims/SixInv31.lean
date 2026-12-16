import Std
set_option warningAsError true
set_option maxHeartbeats 0
namespace SixInv31
theorem evenInv (s0 s1 s2 s3 s4 s5 s6 s7 s8 m0 m1 m2 m3 m4 m5 : Int)
    (h0 : ((1 : Int) * s0 + (1 : Int) * s1 + (1 : Int) * s2 + (1 : Int) * s3 + (1 : Int) * s4 + (1 : Int) * s5 + (1 : Int) * s6 + (1 : Int) * s7 + (1 : Int) * s8) % 17 = m0)
    (h1 : ((1 : Int) * s1 + (4 : Int) * s2 + (9 : Int) * s3 + (16 : Int) * s4 + (8 : Int) * s5 + (2 : Int) * s6 + (15 : Int) * s7 + (13 : Int) * s8) % 17 = m1)
    (h2 : ((1 : Int) * s1 + (16 : Int) * s2 + (13 : Int) * s3 + (1 : Int) * s4 + (13 : Int) * s5 + (4 : Int) * s6 + (4 : Int) * s7 + (16 : Int) * s8) % 17 = m2)
    (h3 : ((1 : Int) * s1 + (13 : Int) * s2 + (15 : Int) * s3 + (16 : Int) * s4 + (2 : Int) * s5 + (8 : Int) * s6 + (9 : Int) * s7 + (4 : Int) * s8) % 17 = m3)
    (h4 : ((1 : Int) * s1 + (1 : Int) * s2 + (16 : Int) * s3 + (1 : Int) * s4 + (16 : Int) * s5 + (16 : Int) * s6 + (16 : Int) * s7 + (1 : Int) * s8) % 17 = m4)
    (h5 : ((1 : Int) * s1 + (4 : Int) * s2 + (8 : Int) * s3 + (16 : Int) * s4 + (9 : Int) * s5 + (15 : Int) * s6 + (2 : Int) * s7 + (13 : Int) * s8) % 17 = m5)
    :
    s0 % 17 = ((1 : Int) * m0 + (4 : Int) * m1 + (12 : Int) * m2 + (14 : Int) * m3 + (4 : Int) * m4 + (16 : Int) * m5 + (3 : Int) * s6 + (9 : Int) * s7 + (14 : Int) * s8) % 17 ∧
    s1 % 17 = ((13 : Int) * m1 + (14 : Int) * m2 + (12 : Int) * m4 + (13 : Int) * m5 + (7 : Int) * s6 + (7 : Int) * s7 + (4 : Int) * s8) % 17 ∧
    s2 % 17 = ((3 : Int) * m1 + (2 : Int) * m3 + (12 : Int) * m5 + (2 : Int) * s6 + (15 : Int) * s7 + (1 : Int) * s8) % 17 ∧
    s3 % 17 = ((8 : Int) * m1 + (14 : Int) * m2 + (5 : Int) * m3 + (3 : Int) * m4 + (4 : Int) * m5 + (1 : Int) * s6 + (12 : Int) * s7 + (5 : Int) * s8) % 17 ∧
    s4 % 17 = ((16 : Int) * m1 + (14 : Int) * m2 + (8 : Int) * m3 + (12 : Int) * m4 + (1 : Int) * m5 + (15 : Int) * s6 + (16 : Int) * s7 + (4 : Int) * s8) % 17 ∧
    s5 % 17 = ((7 : Int) * m1 + (14 : Int) * m2 + (5 : Int) * m3 + (3 : Int) * m4 + (5 : Int) * m5 + (5 : Int) * s6 + (8 : Int) * s7 + (5 : Int) * s8) % 17 := by
  let q0 := ((1 : Int) * s0 + (1 : Int) * s1 + (1 : Int) * s2 + (1 : Int) * s3 + (1 : Int) * s4 + (1 : Int) * s5 + (1 : Int) * s6 + (1 : Int) * s7 + (1 : Int) * s8) / 17
  have e0 : ((1 : Int) * s0 + (1 : Int) * s1 + (1 : Int) * s2 + (1 : Int) * s3 + (1 : Int) * s4 + (1 : Int) * s5 + (1 : Int) * s6 + (1 : Int) * s7 + (1 : Int) * s8) = m0 + 17 * q0 := by
    have he := Int.emod_add_mul_ediv ((1 : Int) * s0 + (1 : Int) * s1 + (1 : Int) * s2 + (1 : Int) * s3 + (1 : Int) * s4 + (1 : Int) * s5 + (1 : Int) * s6 + (1 : Int) * s7 + (1 : Int) * s8) 17
    rw [h0] at he
    exact he.symm
  let q1 := ((1 : Int) * s1 + (4 : Int) * s2 + (9 : Int) * s3 + (16 : Int) * s4 + (8 : Int) * s5 + (2 : Int) * s6 + (15 : Int) * s7 + (13 : Int) * s8) / 17
  have e1 : ((1 : Int) * s1 + (4 : Int) * s2 + (9 : Int) * s3 + (16 : Int) * s4 + (8 : Int) * s5 + (2 : Int) * s6 + (15 : Int) * s7 + (13 : Int) * s8) = m1 + 17 * q1 := by
    have he := Int.emod_add_mul_ediv ((1 : Int) * s1 + (4 : Int) * s2 + (9 : Int) * s3 + (16 : Int) * s4 + (8 : Int) * s5 + (2 : Int) * s6 + (15 : Int) * s7 + (13 : Int) * s8) 17
    rw [h1] at he
    exact he.symm
  let q2 := ((1 : Int) * s1 + (16 : Int) * s2 + (13 : Int) * s3 + (1 : Int) * s4 + (13 : Int) * s5 + (4 : Int) * s6 + (4 : Int) * s7 + (16 : Int) * s8) / 17
  have e2 : ((1 : Int) * s1 + (16 : Int) * s2 + (13 : Int) * s3 + (1 : Int) * s4 + (13 : Int) * s5 + (4 : Int) * s6 + (4 : Int) * s7 + (16 : Int) * s8) = m2 + 17 * q2 := by
    have he := Int.emod_add_mul_ediv ((1 : Int) * s1 + (16 : Int) * s2 + (13 : Int) * s3 + (1 : Int) * s4 + (13 : Int) * s5 + (4 : Int) * s6 + (4 : Int) * s7 + (16 : Int) * s8) 17
    rw [h2] at he
    exact he.symm
  let q3 := ((1 : Int) * s1 + (13 : Int) * s2 + (15 : Int) * s3 + (16 : Int) * s4 + (2 : Int) * s5 + (8 : Int) * s6 + (9 : Int) * s7 + (4 : Int) * s8) / 17
  have e3 : ((1 : Int) * s1 + (13 : Int) * s2 + (15 : Int) * s3 + (16 : Int) * s4 + (2 : Int) * s5 + (8 : Int) * s6 + (9 : Int) * s7 + (4 : Int) * s8) = m3 + 17 * q3 := by
    have he := Int.emod_add_mul_ediv ((1 : Int) * s1 + (13 : Int) * s2 + (15 : Int) * s3 + (16 : Int) * s4 + (2 : Int) * s5 + (8 : Int) * s6 + (9 : Int) * s7 + (4 : Int) * s8) 17
    rw [h3] at he
    exact he.symm
  let q4 := ((1 : Int) * s1 + (1 : Int) * s2 + (16 : Int) * s3 + (1 : Int) * s4 + (16 : Int) * s5 + (16 : Int) * s6 + (16 : Int) * s7 + (1 : Int) * s8) / 17
  have e4 : ((1 : Int) * s1 + (1 : Int) * s2 + (16 : Int) * s3 + (1 : Int) * s4 + (16 : Int) * s5 + (16 : Int) * s6 + (16 : Int) * s7 + (1 : Int) * s8) = m4 + 17 * q4 := by
    have he := Int.emod_add_mul_ediv ((1 : Int) * s1 + (1 : Int) * s2 + (16 : Int) * s3 + (1 : Int) * s4 + (16 : Int) * s5 + (16 : Int) * s6 + (16 : Int) * s7 + (1 : Int) * s8) 17
    rw [h4] at he
    exact he.symm
  let q5 := ((1 : Int) * s1 + (4 : Int) * s2 + (8 : Int) * s3 + (16 : Int) * s4 + (9 : Int) * s5 + (15 : Int) * s6 + (2 : Int) * s7 + (13 : Int) * s8) / 17
  have e5 : ((1 : Int) * s1 + (4 : Int) * s2 + (8 : Int) * s3 + (16 : Int) * s4 + (9 : Int) * s5 + (15 : Int) * s6 + (2 : Int) * s7 + (13 : Int) * s8) = m5 + 17 * q5 := by
    have he := Int.emod_add_mul_ediv ((1 : Int) * s1 + (4 : Int) * s2 + (8 : Int) * s3 + (16 : Int) * s4 + (9 : Int) * s5 + (15 : Int) * s6 + (2 : Int) * s7 + (13 : Int) * s8) 17
    rw [h5] at he
    exact he.symm
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have eq : s0 = ((1 : Int) * m0 + (4 : Int) * m1 + (12 : Int) * m2 + (14 : Int) * m3 + (4 : Int) * m4 + (16 : Int) * m5 + (3 : Int) * s6 + (9 : Int) * s7 + (14 : Int) * s8) + 17 * ((1 : Int) * q0 + (4 : Int) * q1 + (12 : Int) * q2 + (14 : Int) * q3 + (4 : Int) * q4 + (16 : Int) * q5 + (-3 : Int) * s1 + (-27 : Int) * s2 + (-35 : Int) * s3 + (-33 : Int) * s4 + (-25 : Int) * s5 + (-28 : Int) * s6 + (-20 : Int) * s7 + (-31 : Int) * s8) := by omega
    omega
  · have eq : s1 = ((13 : Int) * m1 + (14 : Int) * m2 + (12 : Int) * m4 + (13 : Int) * m5 + (7 : Int) * s6 + (7 : Int) * s7 + (4 : Int) * s8) + 17 * ((13 : Int) * q1 + (14 : Int) * q2 + (12 : Int) * q4 + (13 : Int) * q5 + (-3 : Int) * s1 + (-20 : Int) * s2 + (-35 : Int) * s3 + (-26 : Int) * s4 + (-35 : Int) * s5 + (-28 : Int) * s6 + (-28 : Int) * s7 + (-34 : Int) * s8) := by omega
    omega
  · have eq : s2 = ((3 : Int) * m1 + (2 : Int) * m3 + (12 : Int) * m5 + (2 : Int) * s6 + (15 : Int) * s7 + (1 : Int) * s8) + 17 * ((3 : Int) * q1 + (2 : Int) * q3 + (12 : Int) * q5 + (-1 : Int) * s1 + (-5 : Int) * s2 + (-9 : Int) * s3 + (-16 : Int) * s4 + (-8 : Int) * s5 + (-12 : Int) * s6 + (-6 : Int) * s7 + (-12 : Int) * s8) := by omega
    omega
  · have eq : s3 = ((8 : Int) * m1 + (14 : Int) * m2 + (5 : Int) * m3 + (3 : Int) * m4 + (4 : Int) * m5 + (1 : Int) * s6 + (12 : Int) * s7 + (5 : Int) * s8) + 17 * ((8 : Int) * q1 + (14 : Int) * q2 + (5 : Int) * q3 + (3 : Int) * q4 + (4 : Int) * q5 + (-2 : Int) * s1 + (-20 : Int) * s2 + (-24 : Int) * s3 + (-17 : Int) * s4 + (-20 : Int) * s5 + (-13 : Int) * s6 + (-17 : Int) * s7 + (-24 : Int) * s8) := by omega
    omega
  · have eq : s4 = ((16 : Int) * m1 + (14 : Int) * m2 + (8 : Int) * m3 + (12 : Int) * m4 + (1 : Int) * m5 + (15 : Int) * s6 + (16 : Int) * s7 + (4 : Int) * s8) + 17 * ((16 : Int) * q1 + (14 : Int) * q2 + (8 : Int) * q3 + (12 : Int) * q4 + (1 : Int) * q5 + (-3 : Int) * s1 + (-24 : Int) * s2 + (-38 : Int) * s3 + (-25 : Int) * s4 + (-31 : Int) * s5 + (-22 : Int) * s6 + (-34 : Int) * s7 + (-29 : Int) * s8) := by omega
    omega
  · have eq : s5 = ((7 : Int) * m1 + (14 : Int) * m2 + (5 : Int) * m3 + (3 : Int) * m4 + (5 : Int) * m5 + (5 : Int) * s6 + (8 : Int) * s7 + (5 : Int) * s8) + 17 * ((7 : Int) * q1 + (14 : Int) * q2 + (5 : Int) * q3 + (3 : Int) * q4 + (5 : Int) * q5 + (-2 : Int) * s1 + (-20 : Int) * s2 + (-24 : Int) * s3 + (-17 : Int) * s4 + (-20 : Int) * s5 + (-14 : Int) * s6 + (-16 : Int) * s7 + (-24 : Int) * s8) := by omega
    omega
#print axioms evenInv
end SixInv31
