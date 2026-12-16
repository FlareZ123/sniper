import Lean

namespace EqualDisplacement78

-- Exactly the symmetric arithmetic progression -m+1,-m+3,...,m-1.
def offsets : Nat → List Int
  | 0 => []
  | 1 => [0]
  | m+2 => (-(m : Int)-1) :: (offsets m ++ [(m : Int)+1])

-- The coefficients used in the log comparison are derived from exact
-- finite arithmetic progression moments, with denominators cleared.
theorem offset_length (m : Nat) : (offsets m).length = m := by
  induction m using offsets.induct with
  | case1 => rfl
  | case2 => rfl
  | case3 m ih => simp [offsets, ih]

theorem offset_moment2 (m : Nat) :
    3 * ((offsets m).map (fun d => d^2)).sum = (m : Int)*((m : Int)^2-1) := by
  induction m using offsets.induct with
  | case1 => decide
  | case2 => decide
  | case3 m ih =>
    simp only [offsets, List.map_cons, List.map_append, List.map_nil, List.sum_cons,
      List.sum_append, List.sum_nil]
    grind

theorem offset_moment4 (m : Nat) :
    15 * ((offsets m).map (fun d => d^4)).sum =
      (m : Int)*((m : Int)^2-1)*(3*(m : Int)^2-7) := by
  induction m using offsets.induct with
  | case1 => decide
  | case2 => decide
  | case3 m ih =>
    simp only [offsets, List.map_cons, List.map_append, List.map_nil, List.sum_cons,
      List.sum_append, List.sum_nil]
    grind

-- The centered equation combines two length-t products in t paired
-- factors. d and -d occur with the same multiplicity.
theorem pair_factor (N K R D d : Int) (hR : R=N-K+1) (hD : D=N*K-R^2) :
    (N+d)*(K-d) = R^2 + D - d*(R-1)-d^2 := by grind

-- Exact polynomial for the product of normalized paired factors,
-- before dividing by R^4. A=2D-3d², B=2d², E=(D-d²)²-d².
theorem paired_square (R D d : Int) :
    (R^2+D+d*(R-1)-d^2)*(R^2+D-d*(R-1)-d^2) =
    R^4 + (2*D-3*d^2)*R^2 + 2*d^2*R + ((D-d^2)^2-d^2) := by grind

-- Six times the constant C is -(5T+1). For Q(D) in the
-- manuscript, substitution D=C gives 72 Q(C)=25T²-2T-23.
-- This is the exact identity with rational denominators cleared.
theorem coefficient_q (T : Int) :
    -5*(5*T+1)^2 - 40*(5*T+1)*(T-1)
      - 42*(T-1)*(3*T-7) - 60*(T-1)
      + 12*(4*T-1)*(12*T-7) =
    5*(25*T^2-2*T-23) := by grind

-- A difference D=C-1/6 or C-1/3 is incompatible with the centered
-- integer parity. The negative-R bracket has length 1/6.
theorem no_positive_bracket (n k t D : Int)
    (hD : D = (2*n-t+1)*(2*k+t+1)-(2*(n-k)-2*t+1)^2)
    (hlo : -3 < 6*D+5*t^2+1) (hhi : 6*D+5*t^2+1 < 0) : False := by
  have he : 6*D+5*t^2+1 = 4*(-6*k^2 + 18*k*n - 15*k*t + 9*k - 6*n^2 + 15*n*t - 3*n - 6*t^2 + 6*t) + 1 - t^2 := by grind
  have ht : t = 2*(t/2) ∨ t = 2*(t/2)+1 := by omega
  rcases ht with ht|ht
  · have hh : t^2 = 4*(t/2)^2 := by grind
    omega
  · have hh : t^2 = 4*((t/2)^2+t/2)+1 := by grind
    omega

theorem no_negative_bracket (D t : Int)
    (hlo : 0 < 6*D+5*t^2+1) (hhi : 6*D+5*t^2+1 < 1) : False := by omega

end EqualDisplacement78

namespace EqualDisplacement78

-- The offsets used by the canceled equation are the usual t-step
-- arithmetic progression, not an arbitrary symmetric list.
theorem offsets_eq_range (m : Nat) : offsets m =
    (List.range m).map (fun (j : Nat) => 2*(j : Int)-(m : Int)+1) := by
  induction m using offsets.induct with
  | case1 => rfl
  | case2 => rfl
  | case3 m ih =>
    rw [offsets, List.range_succ, List.map_append]
    rw [List.range_succ_eq_map]
    simp only [List.map_cons, List.map_map, List.map_nil,
      Int.natCast_succ]
    rw [ih]
    congr 1
    · grind
    · congr 1
      · apply List.map_congr_left
        intro j hj
        grind
      · grind

-- Exact squared offset averages for positive odd b=1,3,...,2t-1.
def oddOffsets (m : Nat) : List Int := (List.range m).map (fun (j : Nat) => 2*(j : Int)+1)

theorem odd_moment2 (m : Nat) :
    3*((oddOffsets m).map (fun d => d^2)).sum = (m : Int)*(4*(m : Int)^2-1) := by
  induction m with
  | zero => decide
  | succ m ih =>
    simp only [oddOffsets, List.range_succ, List.map_append, List.map_cons,
      List.map_nil, List.sum_append, List.sum_cons, List.sum_nil, Int.natCast_succ] at *
    grind

theorem odd_moment4 (m : Nat) :
    15*((oddOffsets m).map (fun d => d^4)).sum =
      (m : Int)*(4*(m : Int)^2-1)*(12*(m : Int)^2-7) := by
  induction m with
  | zero => decide
  | succ m ih =>
    simp only [oddOffsets, List.range_succ, List.map_append, List.map_cons,
      List.map_nil, List.sum_append, List.sum_cons, List.sum_nil, Int.natCast_succ] at *
    grind

-- Q(C+e) - Q(C) = ((3T-1)/2)e - e²/2. With s=6D+5T+1,
-- the integer-scaled identity becomes 72(Q(D)-Q(C))=6(3T-1)s-s².
theorem coefficient_shift (T D s : Int) (hs : s=6*D+5*T+1) :
    -36*D^2+48*D*(T-1)+(5*T+1)^2+8*(5*T+1)*(T-1) =
      6*(3*T-1)*s-s^2 := by grind

#print axioms offset_length
#print axioms offset_moment2
#print axioms offset_moment4
#print axioms pair_factor
#print axioms paired_square
#print axioms coefficient_q
#print axioms no_positive_bracket
#print axioms no_negative_bracket
#print axioms offsets_eq_range
#print axioms odd_moment2
#print axioms odd_moment4
#print axioms coefficient_shift
end EqualDisplacement78
