import Std

/-- A factor of 1+x preserves the adjacent log-concavity inequality when the
three constituent inequalities hold. All inputs are nonnegative naturals. -/
theorem pascal_step (a b c d : Nat)
    (h1 : a*c <= b*b) (h2 : b*d <= c*c) (h3 : a*d <= b*c) :
    (a+b)*(c+d) <= (b+c)*(b+c) := by
  have h := Nat.add_le_add (Nat.add_le_add h1 h3) (Nat.add_le_add (Nat.le_refl (b*c)) h2)
  simpa [Nat.add_mul, Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm, Nat.mul_comm] using h

/-- Cross inequality follows from adjacent inequalities if b*c is positive. -/
theorem cross_from_adjacent (a b c d : Nat)
    (h1 : a*c <= b*b) (h2 : b*d <= c*c)
    (hb : 0 < b) (hc : 0 < c) : a*d <= b*c := by
  have h := Nat.mul_le_mul h1 h2
  have h' : (a*d)*(b*c) <= (b*c)*(b*c) := by
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  exact Nat.le_of_mul_le_mul_right h' (Nat.mul_pos hb hc)

/-- A general large-isolate-block pair count, expressed without division.
The true pair count E satisfies 2E >= W*(W-1)+2W*(N-W).
When W>=N/2 and N>=8C this implies 3E >= (N+C)*(N-2).
We use the equivalent monotone bound 8E+4N>=3N^2. -/
theorem half_isolates_pair_bound (N W M E : Nat)
    (hn : N = W+M) (hw : M <= W)
    (he : W*(W-1)+2*W*M <= 2*E) :
    3*N*N <= 8*E+4*N := by
  have hsub : W*(W-1)+W = W*W := by
    cases W <;> simp [Nat.succ_mul, Nat.mul_succ, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  have hwm : M*M <= W*M := Nat.mul_le_mul_right M hw
  have hww : W*M <= W*W := Nat.mul_le_mul_left W hw
  have h4 : 4*(W*(W-1)+2*W*M) <= 8*E := by omega
  have hA : 4*(W*(W-1))+8*(W*M) <= 8*E := by
    simp only [Nat.mul_add, Nat.mul_assoc] at h4
    omega
  have hB : 4*(W*W)+8*(W*M) <= 8*E+4*W := by omega
  have hexp : N*N = W*W+2*(W*M)+M*M := by
    rw [hn]
    grind
  have hC : 3*(N*N) <= 4*(W*W)+8*(W*M) := by omega
  have hD : 3*(N*N) <= 8*E+4*N := by omega
  simpa [Nat.mul_assoc] using hD

/-- Scaled inequality for the eight-to-one size regime, written as
3E+2(N+C) >= (N+C)N to avoid subtraction. -/
theorem eight_to_one (N C E : Nat)
    (hN : 8*C <= N) (hE : 3*N*N <= 8*E+4*N) :
    (N+C)*N <= 3*E+2*(N+C) := by
  have h := Nat.mul_le_mul_right N hN
  grind

/-- The h=3 graph has only isolates before universal vertices. -/
theorem h3 (N C E : Nat) (hN : 2*C <= N)
    (hE : N*N = 2*E+N) : (N+C)*N <= 3*E+2*(N+C) := by
  have h := Nat.mul_le_mul_right N hN
  grind

/-- The exceptional p=2,h=4 layer sizes are W=4C, M=2C. -/
theorem h4binary (C E : Nat) (hC : 0 < C)
    (hE : 32*C*C <= 2*E+4*C) :
    (6*C+C)*(6*C) <= 3*E+2*(6*C+C) := by
  grind

/-- Extension counting on independent pairs gives 3T+2E<=NE.
The pair-count bound then proves the only new LC inequality after adding
C universal vertices, namely E^2 >= (N+C)T. -/
theorem universal_addition_k2 (N C E T : Nat)
    (hE : (N+C)*N <= 3*E+2*(N+C))
    (hT : 3*T+2*E <= N*E) :
    (N+C)*T <= E*E := by
  have h1 := Nat.mul_le_mul_right E hE
  have h2 := Nat.mul_le_mul_left (N+C) hT
  grind

#print axioms pascal_step
#print axioms cross_from_adjacent
#print axioms half_isolates_pair_bound
#print axioms eight_to_one
#print axioms h3
#print axioms h4binary
#print axioms universal_addition_k2
