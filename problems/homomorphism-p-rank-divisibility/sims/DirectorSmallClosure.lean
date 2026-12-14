import Std

-- The corrected double-counting inequality and a simultaneous medium count.
theorem incidence_small_closure (N m l h n nh : Nat)
    (part : m + l + h + n = N) (edge : 4*m <= 9*n + 27*nh)
    (breadth : 9*(h+nh) <= N) : 13*(3*m + l + 9*h) <= 37*N := by
  omega

-- A class-two nonextraspecial contribution is at most B0/3.
-- In the nonabelian quotient case all outside terms are low.
theorem elementary_nonnormal_case (N inside outside : Nat)
    (inbound : 3*inside <= N) (outbound : 3*outside <= 2*N) :
    9*inside + 27*outside <= 21*N := by
  omega

-- Exact scalar relation from the cyclotomic three-term collection.
theorem cube_cancellation : forall (alpha beta : Fin 3),
    alpha != 0 -> alpha * beta = -1 -> alpha + beta = 0 := by decide

theorem graph_cube_correction : forall (alpha beta eta n : Fin 3),
    alpha != 0 -> alpha * beta = -1 -> beta * n + eta = 0 ->
    alpha * n = eta := by decide

#print axioms incidence_small_closure
#print axioms elementary_nonnormal_case
#print axioms cube_cancellation
#print axioms graph_cube_correction
