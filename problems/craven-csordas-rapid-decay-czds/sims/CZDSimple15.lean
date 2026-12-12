import Std

namespace Agent15CZDSimple
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

section Ring
variable {F : Type} [CommRing F]

def B (v k : F) : F := 1 + v*k*(k-1)

-- Normalized x^n (1+x)^2 under 1 + v x^2 D^2.
theorem model_identity (v n z : F) :
    B v n * (1+z)^2 + 2*v*n*z*(2+2*z) + 2*v*z^2 =
    B v n + 2*B v (n+1)*z + B v (n+2)*z^2 := by
  unfold B
  grind

theorem pair_gap (v n : F) :
    B v n * B v (n+2) - (B v (n+1))^2 = 2*v*(1-v*n*(n+1)) := by
  unfold B
  grind

theorem adjacent_gap (v n : F) :
    B v (n+2) - B v (n+1) = 2*v*(n+1) := by
  unfold B
  grind

theorem square_completion (a b c z : F) :
    c*(a+2*b*z+c*z^2) = (c*z+b)^2+(a*c-b^2) := by
  grind

end Ring

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

-- Bounds for all blocks with n <= 4J and v = 1/(100J^2).
theorem model_bounds (v n J : F) (hv : 0 < v) (hJ : 1 <= J)
    (hn : 0 <= n) (hnJ : n <= 4*J) (hscale : 100*v*J*J = 1) :
    5*v*n*(n+1) <= 1 ∧
    1 <= B v (n+2) ∧ B v (n+2) <= 2 ∧
    0 <= B v (n+2)-B v (n+1) ∧
    10*J*(B v (n+2)-B v (n+1)) <= B v (n+2) := by
  have jpos : 0 < J := by grind
  have p1 : n+1 <= 5*J := by grind
  have p2 : n+2 <= 6*J := by grind
  have p3 : 0 <= n+1 := by grind
  have p4 : 0 <= 4*J := by grind
  have p5 : 0 <= 5*J := by grind
  have p6 : 0 <= 6*J := by grind
  have t1 := OrderedRing.mul_le_mul_of_nonneg_right hnJ p3
  have t2 := OrderedRing.mul_le_mul_of_nonneg_left p1 p4
  have t3 : n*(n+1) <= 20*J*J := by grind
  have t4 := OrderedRing.mul_le_mul_of_nonneg_left t3 (show 0 <= 5*v by grind)
  have t5 : 5*v*n*(n+1) <= 1 := by grind
  have t6 := OrderedRing.mul_le_mul_of_nonneg_right p2 p3
  have t7 := OrderedRing.mul_le_mul_of_nonneg_left p1 p6
  have t8 : (n+2)*(n+1) <= 30*J*J := by grind
  have t9 := OrderedRing.mul_le_mul_of_nonneg_left t8 (show 0 <= v by grind)
  have t10 : 10*(v*(n+2)*(n+1)) <= 3 := by grind
  have t11 : 0 <= v*(n+2)*(n+1) := by
    have h := OrderedRing.mul_nonneg (show 0 <= v by grind) (show 0 <= n+2 by grind)
    exact OrderedRing.mul_nonneg h p3
  have t12 : 0 <= 2*v*(n+1) := by
    exact OrderedRing.mul_nonneg (by grind) p3
  have t13 := OrderedRing.mul_le_mul_of_nonneg_left p1 (show 0 <= 20*J*v by
    have h := OrderedRing.mul_nonneg (show 0 <= 20*J by grind) (show 0 <= v by grind)
    exact h)
  have t14 : 10*J*(2*v*(n+1)) <= 1 := by grind
  rw [adjacent_gap]
  unfold B
  grind

-- Squared imaginary-part bounds (no choice of a square-root API needed).
theorem imaginary_sq_bounds (v n J : F) (hv : 0 < v) (hJ : 1 <= J)
    (hn : 0 <= n) (hnJ : n <= 4*J) (hscale : 100*v*J*J = 1) :
    let g := B v n * B v (n+2) - (B v (n+1))^2
    0 < g ∧ (B v (n+2))^2 <= 400*J*J*g ∧ 25*J*J*g <= (B v (n+2))^2 := by
  have hb := model_bounds v n J hv hJ hn hnJ hscale
  rcases hb with ⟨hb1, hb2, hb3, hb4, hb5⟩
  have hnn : 0 <= v*n*(n+1) := by
    have h := OrderedRing.mul_nonneg (show 0 <= v by grind) hn
    exact OrderedRing.mul_nonneg h (by grind)
  have hpos : 0 < 1-v*n*(n+1) := by grind
  have hgpos : 0 < 2*v*(1-v*n*(n+1)) := OrderedRing.mul_pos (by grind) hpos
  have low := OrderedRing.mul_le_mul_of_nonneg_left
    (show 4 <= 5*(1-v*n*(n+1)) by grind) (show 0 <= 2*v by grind)
  have up := OrderedRing.mul_le_mul_of_nonneg_left
    (show 1-v*n*(n+1) <= 1 by grind) (show 0 <= 2*v by grind)
  have Jsq : 0 <= J*J := OrderedRing.mul_nonneg (by grind) (by grind)
  have l := OrderedRing.mul_le_mul_of_nonneg_left low (show 0 <= 400*(J*J) by grind)
  have u := OrderedRing.mul_le_mul_of_nonneg_left up (show 0 <= 25*(J*J) by grind)
  have t1 : 32 <= 5*(400*J*J*(2*v*(1-v*n*(n+1)))) := by grind
  have t2 : 2*(25*J*J*(2*v*(1-v*n*(n+1)))) <= 1 := by grind
  have cb := OrderedRing.mul_le_mul_of_nonneg_right hb3 (show 0 <= B v (n+2) by grind)
  have cb' := OrderedRing.mul_le_mul_of_nonneg_left hb3 (show 0 <= (2:F) by grind)
  have c2 : (B v (n+2))^2 <= 4 := by grind
  have ca := OrderedRing.mul_le_mul_of_nonneg_right hb2 (show 0 <= B v (n+2) by grind)
  have c1 : 1 <= (B v (n+2))^2 := by grind
  dsimp
  rw [pair_gap]
  grind

-- Midpoint of a pair: exact coefficient comparison, before factorial factor.
theorem midpoint_ratio_lower (a0 a1 a2 A b d E : F)
    (_ha0 : 0 <= a0) (ha1 : A*(b+d) <= a1) (ha2 : 0 <= a2)
    (hA : 0 < A) (hb : 0 < b) (hd : 0 < d) (hE : 0 < E)
    (hc0 : a0 <= E*A) (hc2 : a2 <= E*A*b*d) :
    4*a0*a2 <= E^2*a1^2 := by
  have hEA := OrderedRing.mul_pos hE hA
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hc0 ha2
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hc2 (show 0 <= E*A by grind)
  have h3 : a0*a2 <= E^2*A^2*b*d := by grind
  have hs : 0 <= (b-d)^2 := OrderedRing.sq_nonneg
  have h4 : 4*b*d <= (b+d)^2 := by grind
  have h5 : 0 <= E^2*A^2 := by
    exact OrderedRing.mul_nonneg OrderedRing.sq_nonneg OrderedRing.sq_nonneg
  have h6 := OrderedRing.mul_le_mul_of_nonneg_left h4 h5
  have h7 : 0 <= A*(b+d) := OrderedRing.mul_nonneg (by grind) (by grind)
  have h8 : 0 <= a1 := by grind
  have h9 := OrderedRing.mul_le_mul_of_nonneg_right ha1 h7
  have h10 := OrderedRing.mul_le_mul_of_nonneg_left ha1 h8
  have h11 : (A*(b+d))^2 <= a1^2 := by grind
  have h12 := OrderedRing.mul_le_mul_of_nonneg_left h11 (show 0 <= E^2 by exact OrderedRing.sq_nonneg)
  grind

-- Group boundary: exact coefficient comparison for a large scale gap.
theorem boundary_ratio_lower (a0 a1 a2 P b d E : F)
    (_ha0 : 0 <= a0) (ha2 : 0 <= a2) (hP : 0 < P) (_hb : 0 < b)
    (hd : 0 < d) (hE : 0 < E) (hc0 : b*a0 <= E*P)
    (hc1 : P <= a1) (hc2 : a2 <= E*P*d) :
    b*a0*a2 <= E^2*d*a1^2 := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hc0 ha2
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hc2 (show 0 <= E*P by
    exact OrderedRing.mul_nonneg (by grind) (by grind))
  have h3 : b*a0*a2 <= E^2*d*P^2 := by grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right hc1 (show 0 <= P by grind)
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left hc1 (show 0 <= a1 by grind)
  have h6 : P^2 <= a1^2 := by grind
  have h7 := OrderedRing.mul_le_mul_of_nonneg_left h6 (show 0 <= E^2*d by
    exact OrderedRing.mul_nonneg OrderedRing.sq_nonneg (by grind))
  grind

end Ordered
end Agent15CZDSimple

#print axioms Agent15CZDSimple.model_identity
#print axioms Agent15CZDSimple.pair_gap
#print axioms Agent15CZDSimple.adjacent_gap
#print axioms Agent15CZDSimple.square_completion
#print axioms Agent15CZDSimple.model_bounds
#print axioms Agent15CZDSimple.imaginary_sq_bounds
#print axioms Agent15CZDSimple.midpoint_ratio_lower
#print axioms Agent15CZDSimple.boundary_ratio_lower
