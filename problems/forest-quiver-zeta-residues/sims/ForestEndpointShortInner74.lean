import Std

/-! Arithmetic and exact numerator certificates for P=R=1 in the endpoint
    tie S=D<T. The analytic transfer, p-adic arguments and the prior hull
    obstruction are used as explicit dependencies in the companion proof. -/
namespace ForestEndpointShortInner74

-- Cancellation of the middle and K terms, before any division.
theorem pair_numerator (C S U : Int) :
    (1-C*U)*(1-S*U)-U*(1-S)*(1-C) =
      (1-U)*(1-C*S*U) := by
  grind

-- All correction denominators start strictly after the last left gap.
theorem gap_window (a b S B c M u ai : Nat)
    (ha : 0 < a) (hc : 0 < c) (hS : S = a+b)
    (hB : b < B) (hM : M = S+B+c)
    (hu : a+u < S) (hai : a ≤ ai) (hai' : ai ≤ a+u) :
    u < b ∧ b < S ∧ b < M-b ∧ b < M-S+ai ∧
    b < S+u ∧ b < M-ai := by omega

-- When the tied first outer gap is the competitor exponent, B1 is
-- strictly earlier than every correction on the cancelled left branch.
theorem isolated_right_correction (a b S T B1 B c M g : Nat)
    (ha : 0 < a) (hc : 0 < c) (hS : S=a+b)
    (hT : T=S+g) (hg : g < b) (hb : b < B1)
    (hB : B1 ≤ B) (h2 : 2*B1 ≤ T) (hM : M=S+B+c) :
    B1 < S ∧ B1 < M-b ∧ B1 < M-S+a ∧
    B1 < M-(a+g) ∧ B1 < M+b-B := by omega

-- The binary carry on each consecutive exponent is exact, not mod 2.
theorem carry_step (k : Nat) : 2^k+2^k=2^(k+1) := by
  rw [Nat.pow_succ]; omega

-- A hypothetical zero with L>=3 forces L-2 equally spaced gaps.
-- A bound on their maximum converts to a bound on L.
theorem outer_budget (L g d u b M f : Nat)
    (hL : 2 ≤ L) (hg : 0 < g) (hd : 0 < d)
    (hu : u=g+(L-2)*d) (hub : u < b) (hbM : b < M)
    (hM : M=f*d) : L ≤ f+1 := by
  have h : (L-2)*d < f*d := by omega
  have h' := (Nat.mul_lt_mul_right hd).mp h
  omega

-- With E=g, every right cut exceeds the binary radical degree.
-- T=S+g<2M bounds the number of such cuts by 2f-1.
theorem right_budget (Q d B1 T S g b M f : Nat)
    (hd : 0 < d) (hdB : d ≤ B1) (hQ : Q*B1 < T)
    (hT : T=S+g) (hg : g < b) (hbM : b < M)
    (hSM : S < M) (hM : M=f*d) : Q+1 ≤ 2*f := by
  have h := Nat.mul_le_mul_left Q hdB
  have h2 : (2*f)*d = 2*(f*d) := by rw [Nat.mul_assoc]
  have ht : Q*d < (2*f)*d := by omega
  have ht' := (Nat.mul_lt_mul_right hd).mp ht
  omega

-- Both the long-left and the two-left-cut cases meet the prior hull budget.
theorem hull_long (L Q f I : Nat) (hf : 0 < f)
    (hL : L ≤ f+1) (hQ : Q+1 ≤ 2*f)
    (hI : I=L+Q+1) : I ≤ 4*f := by omega

theorem hull_two (Q f I : Nat) (hf : 0 < f)
    (hQ : Q+1 ≤ 2*f) (hI : I=Q+3) : I ≤ 4*f := by omega

#print axioms pair_numerator
#print axioms gap_window
#print axioms isolated_right_correction
#print axioms carry_step
#print axioms outer_budget
#print axioms right_budget
#print axioms hull_long
#print axioms hull_two
end ForestEndpointShortInner74
