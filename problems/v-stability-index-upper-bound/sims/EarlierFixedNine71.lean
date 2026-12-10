import Std
namespace EarlierFixedNine71
set_option maxHeartbeats 0

def cdiv (x d : Int) : Int := (x+d-1)/d

theorem cdiv_eq (x d q : Int) (hd : 0 < d)
    (hl : (q-1)*d < x) (hu : x <= q*d) : cdiv x d = q := by
  unfold cdiv
  apply Int.le_antisymm
  · apply (Int.ediv_le_iff_le_mul hd).2
    omega
  · apply (Int.le_ediv_iff_mul_le hd).2
    have he : (q-1)*d = q*d-d := by rw [Int.sub_mul, Int.one_mul]
    omega

theorem all_affine_ceilings (j : Int) (hj : 5 <= j) :
    cdiv (-21 * j + (-20)) (24*j+22) = 0 ∧
    cdiv (-13 * j + (-6)) (24*j+22) = 0 ∧
    cdiv (-15 * j + (-14)) (24*j+22) = 0 ∧
    cdiv (-11 * j + (-4)) (24*j+22) = 0 ∧
    cdiv (-6 * j + (-5)) (24*j+22) = 0 ∧
    cdiv (-8 * j + (-1)) (24*j+22) = 0 ∧
    cdiv (12 * j + (13)) (24*j+22) = 1 ∧
    cdiv (-2 * j + (5)) (24*j+22) = 0 ∧
    cdiv (-19 * j + (-20)) (24*j+22) = 0 ∧
    cdiv (-3 * j + (-6)) (24*j+22) = 0 ∧
    cdiv (-13 * j + (-14)) (24*j+22) = 0 ∧
    cdiv (-1 * j + (-4)) (24*j+22) = 0 ∧
    cdiv (-4 * j + (-5)) (24*j+22) = 0 ∧
    cdiv (2 * j + (-1)) (24*j+22) = 1 ∧
    cdiv (14 * j + (13)) (24*j+22) = 1 ∧
    cdiv (8 * j + (5)) (24*j+22) = 1 ∧
    cdiv (27 * j + (24)) (24*j+22) = 2 ∧
    cdiv (-7 * j + (-8)) (24*j+22) = 0 ∧
    cdiv (29 * j + (26)) (24*j+22) = 2 ∧
    cdiv (2 * j + (1)) (24*j+22) = 1 ∧
    cdiv (32 * j + (29)) (24*j+22) = 2 ∧
    cdiv (20 * j + (19)) (24*j+22) = 1 ∧
    cdiv (38 * j + (35)) (24*j+22) = 2 ∧
    cdiv (-11 * j + (-12)) (24*j+22) = 0 ∧
    cdiv (37 * j + (34)) (24*j+22) = 2 ∧
    cdiv (-5 * j + (-6)) (24*j+22) = 0 ∧
    cdiv (39 * j + (36)) (24*j+22) = 2 ∧
    cdiv (4 * j + (3)) (24*j+22) = 1 ∧
    cdiv (42 * j + (39)) (24*j+22) = 2 ∧
    cdiv (22 * j + (21)) (24*j+22) = 1 ∧
    cdiv (48 * j + (45)) (24*j+22) = 3 ∧
    cdiv (-9 * j + (-10)) (24*j+22) = 0 ∧
    cdiv (47 * j + (44)) (24*j+22) = 2 ∧
    cdiv (-3 * j + (-4)) (24*j+22) = 0 ∧
    cdiv (49 * j + (46)) (24*j+22) = 3 ∧
    cdiv (6 * j + (5)) (24*j+22) = 1 ∧
    cdiv (52 * j + (49)) (24*j+22) = 3 ∧
    cdiv (24 * j + (23)) (24*j+22) = 2 ∧
    cdiv (58 * j + (55)) (24*j+22) = 3 ∧
    cdiv (24 * j + (22)) (24*j+22) = 1 ∧
    cdiv (58 * j + (50)) (24*j+22) = 3 ∧
    cdiv (-2 * j + (-3)) (24*j+22) = 0 ∧
    cdiv (12 * j + (9)) (24*j+22) = 1 ∧
    cdiv (0 * j + (-1)) (24*j+22) = 0 ∧
    cdiv (22 * j + (19)) (24*j+22) = 1 ∧
    cdiv (13 * j + (12)) (24*j+22) = 1 ∧
    cdiv (45 * j + (42)) (24*j+22) = 2 ∧
    cdiv (22 * j + (18)) (24*j+22) = 1 ∧
    cdiv (48 * j + (44)) (24*j+22) = 2 ∧
    cdiv (27 * j + (20)) (24*j+22) = 2 ∧
    cdiv (59 * j + (54)) (24*j+22) = 3 := by
  repeat (first | apply And.intro | apply cdiv_eq <;> omega)
#print axioms cdiv_eq
#print axioms all_affine_ceilings
end EarlierFixedNine71
