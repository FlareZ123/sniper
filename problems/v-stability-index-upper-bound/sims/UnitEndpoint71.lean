import Std
namespace UnitEndpoint71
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

theorem all_affine_ceilings (j : Int) (hj : 2 <= j) :
    cdiv (-13 * j + (-8)) (26*j+18) = 0 ∧
    cdiv (-13 * j + (-9)) (26*j+18) = 0 ∧
    cdiv (-13 * j + (-5)) (26*j+18) = 0 ∧
    cdiv (5 * j + (4)) (26*j+18) = 1 ∧
    cdiv (-7 * j + (-5)) (26*j+18) = 0 ∧
    cdiv (26 * j + (16)) (26*j+18) = 1 ∧
    cdiv (0 * j + (-1)) (26*j+18) = 0 ∧
    cdiv (-13 * j + (-7)) (26*j+18) = 0 ∧
    cdiv (-13 * j + (-4)) (26*j+18) = 0 ∧
    cdiv (-13 * j + (-3)) (26*j+18) = 0 ∧
    cdiv (5 * j + (5)) (26*j+18) = 1 ∧
    cdiv (-7 * j + (0)) (26*j+18) = 0 ∧
    cdiv (26 * j + (17)) (26*j+18) = 1 ∧
    cdiv (0 * j + (4)) (26*j+18) = 1 ∧
    cdiv (-9 * j + (-5)) (26*j+18) = 0 ∧
    cdiv (7 * j + (6)) (26*j+18) = 1 ∧
    cdiv (-9 * j + (-2)) (26*j+18) = 0 ∧
    cdiv (7 * j + (7)) (26*j+18) = 1 ∧
    cdiv (9 * j + (7)) (26*j+18) = 1 ∧
    cdiv (13 * j + (10)) (26*j+18) = 1 ∧
    cdiv (30 * j + (19)) (26*j+18) = 2 ∧
    cdiv (20 * j + (14)) (26*j+18) = 1 ∧
    cdiv (-5 * j + (-2)) (26*j+18) = 0 ∧
    cdiv (27 * j + (21)) (26*j+18) = 2 ∧
    cdiv (-5 * j + (1)) (26*j+18) = 0 ∧
    cdiv (27 * j + (22)) (26*j+18) = 2 ∧
    cdiv (33 * j + (25)) (26*j+18) = 2 ∧
    cdiv (34 * j + (22)) (26*j+18) = 2 ∧
    cdiv (40 * j + (29)) (26*j+18) = 2 ∧
    cdiv (0 * j + (0)) (26*j+18) = 0 ∧
    cdiv (52 * j + (31)) (26*j+18) = 2 ∧
    cdiv (0 * j + (3)) (26*j+18) = 1 ∧
    cdiv (52 * j + (32)) (26*j+18) = 2 ∧
    cdiv (18 * j + (12)) (26*j+18) = 1 ∧
    cdiv (58 * j + (35)) (26*j+18) = 3 ∧
    cdiv (39 * j + (24)) (26*j+18) = 2 ∧
    cdiv (65 * j + (39)) (26*j+18) = 3 ∧
    cdiv (0 * j + (1)) (26*j+18) = 1 ∧
    cdiv (18 * j + (13)) (26*j+18) = 1 ∧
    cdiv (6 * j + (4)) (26*j+18) = 1 ∧
    cdiv (39 * j + (25)) (26*j+18) = 2 ∧
    cdiv (13 * j + (8)) (26*j+18) = 1 ∧
    cdiv (0 * j + (2)) (26*j+18) = 1 ∧
    cdiv (0 * j + (5)) (26*j+18) = 1 ∧
    cdiv (0 * j + (6)) (26*j+18) = 1 ∧
    cdiv (18 * j + (14)) (26*j+18) = 1 ∧
    cdiv (6 * j + (9)) (26*j+18) = 1 ∧
    cdiv (39 * j + (26)) (26*j+18) = 2 ∧
    cdiv (13 * j + (13)) (26*j+18) = 1 ∧
    cdiv (4 * j + (4)) (26*j+18) = 1 ∧
    cdiv (20 * j + (15)) (26*j+18) = 1 ∧
    cdiv (4 * j + (7)) (26*j+18) = 1 ∧
    cdiv (20 * j + (16)) (26*j+18) = 1 ∧
    cdiv (22 * j + (16)) (26*j+18) = 1 ∧
    cdiv (26 * j + (19)) (26*j+18) = 2 ∧
    cdiv (43 * j + (28)) (26*j+18) = 2 ∧
    cdiv (33 * j + (23)) (26*j+18) = 2 ∧
    cdiv (8 * j + (7)) (26*j+18) = 1 ∧
    cdiv (40 * j + (30)) (26*j+18) = 2 ∧
    cdiv (8 * j + (10)) (26*j+18) = 1 ∧
    cdiv (40 * j + (31)) (26*j+18) = 2 ∧
    cdiv (46 * j + (34)) (26*j+18) = 2 ∧
    cdiv (47 * j + (31)) (26*j+18) = 2 ∧
    cdiv (53 * j + (38)) (26*j+18) = 3 ∧
    cdiv (13 * j + (9)) (26*j+18) = 1 ∧
    cdiv (65 * j + (40)) (26*j+18) = 3 ∧
    cdiv (13 * j + (12)) (26*j+18) = 1 ∧
    cdiv (65 * j + (41)) (26*j+18) = 3 ∧
    cdiv (31 * j + (21)) (26*j+18) = 2 ∧
    cdiv (71 * j + (44)) (26*j+18) = 3 ∧
    cdiv (52 * j + (33)) (26*j+18) = 2 ∧
    cdiv (78 * j + (48)) (26*j+18) = 3 ∧
    cdiv (52 * j + (26)) (26*j+18) = 2 ∧
    cdiv (52 * j + (27)) (26*j+18) = 2 ∧
    cdiv (18 * j + (11)) (26*j+18) = 1 ∧
    cdiv (58 * j + (30)) (26*j+18) = 3 ∧
    cdiv (39 * j + (23)) (26*j+18) = 2 ∧
    cdiv (65 * j + (34)) (26*j+18) = 3 ∧
    cdiv (65 * j + (35)) (26*j+18) = 3 ∧
    cdiv (13 * j + (11)) (26*j+18) = 1 ∧
    cdiv (65 * j + (36)) (26*j+18) = 3 ∧
    cdiv (31 * j + (20)) (26*j+18) = 2 ∧
    cdiv (71 * j + (39)) (26*j+18) = 3 ∧
    cdiv (78 * j + (43)) (26*j+18) = 3 ∧
    cdiv (26 * j + (13)) (26*j+18) = 1 ∧
    cdiv (0 * j + (-2)) (26*j+18) = 0 ∧
    cdiv (26 * j + (14)) (26*j+18) = 1 ∧
    cdiv (30 * j + (16)) (26*j+18) = 2 ∧
    cdiv (20 * j + (13)) (26*j+18) = 1 ∧
    cdiv (34 * j + (19)) (26*j+18) = 2 ∧
    cdiv (40 * j + (28)) (26*j+18) = 2 ∧
    cdiv (39 * j + (21)) (26*j+18) = 2 ∧
    cdiv (65 * j + (38)) (26*j+18) = 3 ∧
    cdiv (39 * j + (22)) (26*j+18) = 2 ∧
    cdiv (13 * j + (7)) (26*j+18) = 1 ∧
    cdiv (43 * j + (25)) (26*j+18) = 2 ∧
    cdiv (33 * j + (22)) (26*j+18) = 2 ∧
    cdiv (47 * j + (28)) (26*j+18) = 2 ∧
    cdiv (53 * j + (37)) (26*j+18) = 3 ∧
    cdiv (52 * j + (30)) (26*j+18) = 2 ∧
    cdiv (78 * j + (47)) (26*j+18) = 3 ∧
    cdiv (22 * j + (15)) (26*j+18) = 1 ∧
    cdiv (26 * j + (18)) (26*j+18) = 1 ∧
    cdiv (46 * j + (29)) (26*j+18) = 2 ∧
    cdiv (78 * j + (38)) (26*j+18) = 3 ∧
    cdiv (22 * j + (13)) (26*j+18) = 1 ∧
    cdiv (78 * j + (46)) (26*j+18) = 3 := by
  repeat (first | apply And.intro | apply cdiv_eq <;> omega)
#print axioms cdiv_eq
#print axioms all_affine_ceilings
end UnitEndpoint71
