import Std

/- Finite checks for the clique overlap classification; these check only the
   finite vertex-intersection arithmetic, not the analytic entropy theorem. -/
namespace CliqueOverlap31

def card (m : Nat) : Nat := (List.range 5).countP (fun i => m.testBit i)
def tri (i : Fin 10) : Nat := #[7,11,19,13,21,25,14,22,26,28][i]
def quad (i : Fin 5) : Nat := #[15,23,27,29,30][i]
def overlap (x y : Nat) : Nat := card (x &&& y)

theorem triangle_masks_complete :
    ∀ x : Fin 32, card x.val = 3 ↔ ∃ i : Fin 10, tri i = x.val := by decide

theorem quadrangle_masks_complete :
    ∀ x : Fin 32, card x.val = 4 ↔ ∃ i : Fin 5, quad i = x.val := by decide

theorem full_mask_complete :
    ∀ x : Fin 32, card x.val = 5 ↔ x.val = 31 := by decide

theorem no_three_triangles : ∀ i j k : Fin 10,
    ¬ (overlap (tri i) (tri j) ≤ 1 ∧
       overlap (tri i) (tri k) ≤ 1 ∧ overlap (tri j) (tri k) ≤ 1) := by decide

theorem two_triangles_meet_one : ∀ i j : Fin 10,
    overlap (tri i) (tri j) ≤ 1 → overlap (tri i) (tri j) = 1 := by decide

theorem quadrangle_triangle_intersect : ∀ i : Fin 5, ∀ j : Fin 10,
    2 ≤ overlap (quad i) (tri j) := by decide

theorem quadrangles_intersect : ∀ i j : Fin 5,
    2 ≤ overlap (quad i) (quad j) := by decide

theorem full_triangle_intersect : ∀ j : Fin 10, overlap 31 (tri j) = 3 := by decide

theorem full_quad_intersect : ∀ j : Fin 5, overlap 31 (quad j) = 4 := by decide

-- Rational inequalities after multiplying by positive common denominators.
-- Exponents at beta=7/20, scaled by 60; extension margin scaled by 700.
theorem hierarchy_margins :
    (-60 : Int) + 2*21 <= -10 ∧
    (-120 : Int) + 5*21 <= -10 ∧
    (-200 : Int) + 9*21 <= -10 ∧
    (100 : Int) - 8*7 > 0 := by decide

-- Endpoint exponents scaled by 6.
theorem loss_endpoint_exponents :
    (-6 : Int) + 3 = -3 ∧ (-10 : Int) + 7 = -3 := by decide

-- Improved K5 overlap error exponents; cross-multiplied by 3.
theorem k5_errors :
    3*1 >= 2 ∧ 3*2 >= 4 ∧ 3*2 >= 5 ∧ 3*3 = 9 := by decide

-- K5 contributes only at the n^(5/3) scale; K6 large-line activity.
-- First scaled by 3, second by 3, third by 30.
theorem rare_and_large_margins :
    (5 : Int) - 1 = 4 ∧ (18 : Int) - 15 = 3 ∧
    (30 : Int) + 15 < 50 := by decide

#print axioms triangle_masks_complete
#print axioms quadrangle_masks_complete
#print axioms full_mask_complete
#print axioms no_three_triangles
#print axioms two_triangles_meet_one
#print axioms quadrangle_triangle_intersect
#print axioms quadrangles_intersect
#print axioms full_triangle_intersect
#print axioms full_quad_intersect
#print axioms hierarchy_margins
#print axioms loss_endpoint_exponents
#print axioms k5_errors
#print axioms rare_and_large_margins
end CliqueOverlap31
