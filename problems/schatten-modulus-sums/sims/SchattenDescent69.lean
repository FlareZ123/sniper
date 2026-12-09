import Std

/- Arithmetic kernel for the rank-complement descent.
   M is the number of effects minus one. Matrix and square-root
   constructions are established analytically in the manuscript. -/
namespace SchattenDescent69

def Q (M A S : Nat) : Int := (A : Int)^2 - (M : Int)*A*S + (S : Int)^2

theorem q_invariant (M A S T : Nat) (h : A + T = M*S) :
    Q M A S = Q M S T := by
  have h' : (A : Int) + T = (M : Int)*S := by exact_mod_cast h
  unfold Q
  grind

theorem q_alt (M A S T : Nat) (h : A + T = M*S) :
    Q M A S = (S : Int)^2 - (A : Int)*T := by
  have h' : (A : Int) + T = (M : Int)*S := by exact_mod_cast h
  unfold Q
  grind

theorem gcd_invariant (M A S T : Nat) (h : A + T = M*S) :
    A.gcd S = S.gcd T := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd (Nat.gcd_dvd_right A S)
    have hmul := Nat.dvd_trans (Nat.gcd_dvd_right A S) (Nat.dvd_mul_left S M)
    have hT : T = M*S - A := by omega
    rw [hT]
    exact Nat.dvd_sub hmul (Nat.gcd_dvd_left A S)
  · apply Nat.dvd_gcd _ (Nat.gcd_dvd_left S T)
    have hmul := Nat.dvd_trans (Nat.gcd_dvd_left S T) (Nat.dvd_mul_left S M)
    have hA : A = M*S - T := by omega
    rw [hA]
    exact Nat.dvd_sub hmul (Nat.gcd_dvd_right S T)

/-- In the upper chamber, every positive complement has less than half
    the old column dimension. This gives both termination and the
    positivity margin in the analytic reverse transformation. -/
theorem upper_chamber (M A S : Nat) (hM : 3 ≤ M) (hA : S < A)
    (hS : 0 < S) (hQ : 0 < Q M A S) : 2*S < A := by
  apply Classical.byContradiction
  intro hn
  have h1 : (0 : Int) ≤ (A : Int) - S := by omega
  have h2 : (A : Int) - ((M : Int)-1)*S ≤ 0 := by
    have h3 : 2 ≤ (M : Int)-1 := by omega
    have hs : (0 : Int) ≤ S := by omega
    have h4 := Int.mul_le_mul_of_nonneg_right h3 hs
    omega
  have hp := Int.mul_nonpos_of_nonneg_of_nonpos h1 h2
  have hm : (0 : Int) ≤ (M : Int)-2 := by omega
  have hss : (0 : Int) ≤ (S : Int)*(S : Int) := Int.mul_nonneg (by omega) (by omega)
  have hms := Int.mul_nonneg hm hss
  unfold Q at hQ
  grind

theorem strict_descent (M A S T : Nat) (hM : 3 ≤ M) (hA : S < A)
    (hS : 0 < S) (hQ : 0 < Q M A S) (h : A + T = M*S) :
    2*T < S := by
  have hAA := upper_chamber M A S hM hA hS hQ
  rw [q_alt M A S T h] at hQ
  apply Classical.byContradiction
  intro hn
  have h1 : (S : Int) ≤ 2*(T : Int) := by omega
  have h2 : (2 : Int)*(S : Int) < (A : Int) := by omega
  have ht : (0 : Int) < T := by omega
  have hss := Int.mul_le_mul_of_nonneg_left h1 (show (0 : Int) ≤ S by omega)
  have hat := Int.mul_lt_mul_of_pos_right h2 ht
  grind

/-- Arithmetic terminal paths for the matrix complement operation. -/
inductive Terminates (M : Nat) : Nat → Nat → Prop where
  | base (S : Nat) (hS : 0 < S) : Terminates M (M*S) S
  | step {A S T : Nat} (h : A+T=M*S) (hT : 0<T) (hTS : T<S)
      (tail : Terminates M S T) : Terminates M A S

theorem terminal_invariant {M A S : Nat} (h : Terminates M A S) :
    Q M A S = (A.gcd S : Int)^2 := by
  induction h with
  | base S hS =>
    have hg : (M*S).gcd S = S := Nat.gcd_eq_right (Nat.dvd_mul_left S M)
    rw [hg]
    exact q_alt M (M*S) S 0 (by omega) |>.trans (by simp)
  | @step A S T h hT hTS tail ih =>
    rw [q_invariant M A S T h, gcd_invariant M A S T h]
    exact ih

/-- If the invariant is the square of the gcd, overshooting the
    rank bound is impossible. -/
theorem no_overshoot (M A S : Nat) (hS : 0<S)
    (hQ : Q M A S = (A.gcd S : Int)^2) : A ≤ M*S := by
  apply Classical.byContradiction
  intro hn
  have h1 : (0 : Int) < (A : Int) - (M : Int)*S := by
    have hh : (M : Int)*S < (A : Int) := by exact_mod_cast (show M*S<A by omega)
    omega
  have ha : (0 : Int) < A := by omega
  have hp := Int.mul_pos ha h1
  have hgs : A.gcd S ≤ S := Nat.le_of_dvd hS (Nat.gcd_dvd_right A S)
  have hsq := Nat.mul_self_le_mul_self hgs
  have hsq' : (A.gcd S : Int)*(A.gcd S : Int) ≤ (S : Int)*(S : Int) := by exact_mod_cast hsq
  unfold Q at hQ
  grind

theorem invariant_sufficient (M A S : Nat) (hM : 3 ≤ M) (hA : S < A)
    (hS : 0<S) (hQ : Q M A S = (A.gcd S : Int)^2) : Terminates M A S := by
  induction S using Nat.strongRecOn generalizing A with
  | ind S ih =>
    have hB := no_overshoot M A S hS hQ
    let T := M*S-A
    have h : A+T=M*S := by dsimp [T]; omega
    by_cases hz : T=0
    · have hA' : A=M*S := by omega
      rw [hA']
      exact Terminates.base S hS
    · have hT : 0<T := by omega
      have hg := Nat.gcd_pos_of_pos_right A hS
      have hgi : (0 : Int) < A.gcd S := by omega
      have hpos : 0 < Q M A S := by
        rw [hQ]
        simpa [Int.pow_succ] using Int.mul_pos hgi hgi
      have hTS2 := strict_descent M A S T hM hA hS hpos h
      have hTS : T<S := by omega
      have hQ' : Q M S T = (S.gcd T : Int)^2 := by
        rw [← q_invariant M A S T h, ← gcd_invariant M A S T h]
        exact hQ
      exact Terminates.step h hT hTS (ih T hTS S hTS hT hQ')

theorem exact_arithmetic (M A S : Nat) (hM : 3≤M) (hA : S<A) (hS : 0<S) :
    Terminates M A S ↔ Q M A S = (A.gcd S : Int)^2 := by
  exact ⟨terminal_invariant, invariant_sufficient M A S hM hA hS⟩

-- m=4: admissible (3,1), (8,3), (21,8), versus forbidden (11,4).
example : Terminates 3 21 8 := by
  exact (exact_arithmetic 3 21 8 (by decide) (by decide) (by decide)).2 (by decide)
example : ¬ Terminates 3 11 4 := by
  intro h
  have hi := terminal_invariant h
  exact (by decide : Q 3 11 4 ≠ (Nat.gcd 11 4 : Int)^2) hi

#print axioms q_invariant
#print axioms q_alt
#print axioms gcd_invariant
#print axioms upper_chamber
#print axioms strict_descent
#print axioms terminal_invariant
#print axioms no_overshoot
#print axioms invariant_sufficient
#print axioms exact_arithmetic
end SchattenDescent69
