import Std

namespace Agent107

-- The exact square factor is minimized at a=s-1: the only algebra needed
-- for the weighted activation moment is 4*x*a <= (x+a)^2.
theorem amgm_nat (x a : Nat) : 4*x*a <= (x+a)*(x+a) := by
  rcases Nat.le_total x a with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    calc
      4*x*(x+d) = 4*x*x + 4*x*d := by simp [Nat.mul_add]
      _ <= 4*x*x + 4*x*d + d*d := Nat.le_add_right _ _
      _ = (x+(x+d))*(x+(x+d)) := by grind
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    calc
      4*(a+d)*a = 4*a*a + 4*a*d := by grind
      _ <= 4*a*a + 4*a*d + d*d := Nat.le_add_right _ _
      _ = ((a+d)+a)*((a+d)+a) := by grind

-- Every selected block contributes a saving at least zero, with strict
-- saving for s>=3: s^2 - 4(s-1) = (s-2)^2.
theorem factor_saving (s : Nat) (hs : 2 <= s) : 4*(s-1) <= s*s := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hs
  have h : 2+d-1 = d+1 := by omega
  rw [h]
  calc
    4*(d+1) <= 4*(d+1)+d*d := Nat.le_add_right _ _
    _ = (2+d)*(2+d) := by grind

-- 4(s-1)/(s*s) <= 3/4 for blocks of size >=4.
theorem factor_four (s : Nat) (hs : 4 <= s) : 16*(s-1) <= 3*s*s := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hs
  have h : 4+d-1 = d+3 := by omega
  rw [h]
  calc
    16*(d+3) <= 16*(d+3) + 8*d + 3*d*d := by omega
    _ = 3*(4+d)*(4+d) := by grind

-- Integral form of AM-GM used to avoid roots or rational axioms.
theorem sum_ge_two (x y z : Nat) (h : z*z <= x*y) : 2*z <= x+y := by
  apply Nat.mul_self_le_mul_self_iff.mp
  calc
    (2*z)*(2*z) = 4*(z*z) := by grind
    _ <= 4*(x*y) := Nat.mul_le_mul_left 4 h
    _ = 4*x*y := by grind
    _ <= (x+y)*(x+y) := amgm_nat x y

-- A finite family of paired nonnegative weights.  Every history activates
-- all chosen blocks in at least one of its two parity signatures, hence
-- its paired product dominates the common product A.  This verifies the
-- discrete Cauchy-Schwarz aggregation used in the paper.
theorem paired_weight_bound (A : Nat) (l : List (Nat × Nat))
    (h : ∀ p ∈ l, A <= p.1*p.2) :
    l.length*l.length*A <= (l.map Prod.fst).sum*(l.map Prod.snd).sum := by
  induction l with
  | nil => simp
  | cons p l ih =>
    have hp : A <= p.1*p.2 := h p (by simp)
    have ht : ∀ q ∈ l, A <= q.1*q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have htail := ih ht
    let n := l.length
    let X := (l.map Prod.fst).sum
    let Y := (l.map Prod.snd).sum
    change n*n*A <= X*Y at htail
    have hmul : (n*A)*(n*A) <= (p.1*Y)*(p.2*X) := by
      calc
        (n*A)*(n*A) = (n*n*A)*A := by grind
        _ <= (X*Y)*(p.1*p.2) := Nat.mul_le_mul htail hp
        _ = (p.1*Y)*(p.2*X) := by grind
    have hcross := sum_ge_two (p.1*Y) (p.2*X) (n*A) hmul
    change (n+1)*(n+1)*A <= (p.1+X)*(p.2+Y)
    calc
      (n+1)*(n+1)*A = n*n*A + 2*(n*A) + A := by grind
      _ <= X*Y + (p.1*Y+p.2*X) + p.1*p.2 := by omega
      _ = (p.1+X)*(p.2+Y) := by grind

#print axioms amgm_nat
#print axioms factor_saving
#print axioms factor_four
#print axioms sum_ge_two
#print axioms paired_weight_bound
end Agent107
