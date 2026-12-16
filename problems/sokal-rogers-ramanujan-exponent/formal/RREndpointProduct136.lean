import Std.Tactic

/-!
Finite algebraic kernels for the endpoint derivative-product bounds.
The real-analytic root and Hadamard-product arguments are documented separately.
-/

def prodRange (f : Nat → Nat) (n : Nat) : Nat := ((List.range n).map f).prod

theorem prodRange_succ (f : Nat → Nat) (n : Nat) :
    prodRange f (n+1) = prodRange f n * f n := by
  simp [prodRange, List.range_succ, List.map_append, List.prod_append]

theorem telescope_nat (M n : Nat) :
    prodRange (fun i => M^(i+3)-1) (n+1) * (M^2-1) =
    prodRange (fun i => M^(i+2)-1) (n+1) * (M^(n+3)-1) := by
  induction n with
  | zero =>
      simp [prodRange, Nat.mul_comm]
  | succ n ih =>
      have hL : prodRange (fun i => M^(i+3)-1) (n+2) =
          prodRange (fun i => M^(i+3)-1) (n+1) * (M^(n+4)-1) := by
        simpa using prodRange_succ (fun i => M^(i+3)-1) (n+1)
      have hR : prodRange (fun i => M^(i+2)-1) (n+2) =
          prodRange (fun i => M^(i+2)-1) (n+1) * (M^(n+3)-1) := by
        simpa using prodRange_succ (fun i => M^(i+2)-1) (n+1)
      change prodRange (fun i => M^(i+3)-1) (n+2) * (M^2-1) =
          prodRange (fun i => M^(i+2)-1) (n+2) * (M^(n+4)-1)
      rw [hL, hR]
      calc
        (prodRange (fun i => M^(i+3)-1) (n+1) * (M^(n+4)-1)) * (M^2-1)
            = (prodRange (fun i => M^(i+3)-1) (n+1) * (M^2-1)) * (M^(n+4)-1) := by
                simp [Nat.mul_comm, Nat.mul_left_comm]
        _ = (prodRange (fun i => M^(i+2)-1) (n+1) * (M^(n+3)-1)) * (M^(n+4)-1) := by
                rw [ih]
        _ = prodRange (fun i => M^(i+2)-1) (n+1) * (M^(n+3)-1) * (M^(n+4)-1) := by
                simp [Nat.mul_assoc]

theorem subadditive_numerator (a b c : Nat) :
    a*(1+c*b)*(1+c*(a+b)) + b*(1+c*a)*(1+c*(a+b)) =
    (a+b)*(1+c*a)*(1+c*b) + a*b*c*(a*c+b*c+2) := by
  simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_two]
  omega

theorem subadditive_crossmul (a b c : Nat) :
    (a+b)*(1+c*a)*(1+c*b) <=
      a*(1+c*b)*(1+c*(a+b)) + b*(1+c*a)*(1+c*(a+b)) := by
  rw [subadditive_numerator]
  exact Nat.le_add_right _ _
