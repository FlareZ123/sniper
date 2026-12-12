import Std

namespace JacobiKernel114

-- Signed endpoint derivatives at t=1, after rescaling by sqrt(2(1-x)).
def endpointJet (a : Rat) : Nat → Rat
  | 0 => 1
  | 1 => a
  | n+2 => (a^2-(n+1 : Nat)^2)*endpointJet a n

-- A nonintegral parameter has no vanished derivative in the limiting jet.
theorem jet_nonzero (a : Rat) (h : ∀ n : Nat, a ≠ (n : Rat) ∧ a ≠ -(n : Rat))
    (n : Nat) : endpointJet a n ≠ 0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => change (1 : Rat) ≠ 0; decide
    | 1 => simpa [endpointJet] using (h 0).1
    | j+2 =>
      have hp := ih j (by omega)
      have h1 := (h (j+1)).1
      have h2 := (h (j+1)).2
      have h3 : a-(j+1 : Nat) ≠ 0 := by grind
      have h4 : a+(j+1 : Nat) ≠ 0 := by grind
      have h5 : (a-(j+1 : Nat))*(a+(j+1 : Nat)) ≠ 0 := by grind
      rw [endpointJet]
      push_cast at *
      grind

-- For k+1>|a|, the k and k+2 jets have opposite signs.
theorem jet_sign_flip (a : Rat) (n : Nat) (hlo : -((n+1 : Nat) : Rat)<a)
    (hhi : a < ((n+1 : Nat) : Rat)) (hn : endpointJet a n ≠ 0) :
    endpointJet a n * endpointJet a (n+2) < 0 := by
  have h1 : a-((n+1 : Nat) : Rat)<0 := by grind
  have h2 : 0<a+((n+1 : Nat) : Rat) := by grind
  have h3 := Rat.mul_lt_mul_of_pos_right h1 h2
  have h4 : 0 < (endpointJet a n)^2 := by
    have hpos : 0 < endpointJet a n ∨ endpointJet a n < 0 := by grind
    rcases hpos with hp|hp
    · have hp' := Rat.mul_pos hp hp
      grind
    · have hp' : 0 < -endpointJet a n := by grind
      have hp'' := Rat.mul_pos hp' hp'
      grind
  have h5 : a^2-(((n+1 : Nat) : Rat)^2) < 0 := by grind
  have h6 := Rat.mul_lt_mul_of_pos_right h5 h4
  rw [endpointJet]
  push_cast at *
  grind

-- Algebraic contradiction to eventual nonnegative leading coefficients.
theorem no_nonnegative_tail (a : Rat)
    (h : ∀ n : Nat, a ≠ (n : Rat) ∧ a ≠ -(n : Rat))
    (N B : Nat) (hN : N ≤ B) (hlo : -((B+1 : Nat) : Rat)<a)
    (hhi : a < ((B+1 : Nat) : Rat)) :
    ¬ (∀ k : Nat, N ≤ k → 0 ≤ endpointJet a k) := by
  intro ht
  have hflip := jet_sign_flip a B hlo hhi (jet_nonzero a h B)
  have hpos := Rat.mul_nonneg (ht B hN) (ht (B+2) (by omega))
  grind

-- Rising factorials: the derivative prefactor in the resonant Jacobi case.
def rise (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise a n * (a+n)

theorem rise_zero_of_factor (a : Rat) (k i : Nat) (hi : i<k)
    (h : a+(i : Rat)=0) : rise a k=0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [rise]
    by_cases he : i=k
    · subst i; grind
    · have hi' : i<k := by omega
      rw [ih hi']; grind

-- For s=-M, the derivative of order M-n is zero for ceil(M/2)<=n<M.
theorem degenerate_prefactor (M n : Nat) (h : n<M) :
    rise ((n : Rat)-(M : Rat)+1) (M-n)=0 := by
  apply rise_zero_of_factor _ _ (M-n-1) (by omega)
  have hn : n+(M-n-1)+1=M := by omega
  have hn' := congrArg (fun x : Nat => (x : Rat)) hn
  push_cast at hn'
  grind

-- Degree and shifted parameters of the first polynomial outside the gap.
theorem shifted_degree_parameters (M d : Nat) (hd : d=(M-1)/2)
    (hM : 4<=M) (a b : Rat) (hs : a+b=-(M : Rat))
    (ha : a<= -2) (hb : b<= -2) :
    let N := M-d-1
    let A := a+(d : Rat)+1
    let B := b+(d : Rat)+1
    2<=N ∧ 0<=A+B ∧ A+B<=1 ∧ 2<=A+(N : Rat) ∧ 2<=B+(N : Rat) := by
  dsimp
  have hn : d+1+(M-d-1)=M := by omega
  have hlow : M <= 2*(d+1) := by omega
  have hhigh : 2*(d+1)<=M+1 := by omega
  have hc := congrArg (fun x : Nat => (x : Rat)) hn
  have hl := Rat.natCast_le_natCast.mpr hlow
  have hh := Rat.natCast_le_natCast.mpr hhigh
  push_cast at hc hl hh
  constructor
  · omega
  constructor <;> try grind

-- The rational endpoint derivatives giving the sign of the 2-minors.
theorem endpoint_mixed_derivative_numerator (a b t : Rat) :
    (a+2)*(1+t)+b*(1-t) = a+b+2+(a-b+2)*t := by grind

theorem endpoint_at_one (a b : Rat) :
    a+b+2+(a-b+2) = 2*(a+2) := by grind

-- The Euler weight ratio for positive integer parameter a, after norm cancellation.
-- Here the positive factor 2 and the n-independent gamma constant are omitted.
theorem euler_factor_step (n b : Rat) (a : Nat) :
    rise (n+b) (a+1) = rise (n+b) a * (n+b+a) := by rfl

theorem euler_factor_positive (n b : Rat) (hn : 0<=n) (hb : 0<b) (a : Nat) :
    0 < rise (n+b) a := by
  induction a with
  | zero => change (0 : Rat) < 1; decide
  | succ j ih => rw [rise]; exact Rat.mul_pos ih (by grind)

-- Negative integral exponent of the ultraspherical power kernel: finite rank.
theorem negative_integer_rising_zero (m k : Nat) (h : m<k) : rise (-(m : Rat)) k=0 := by
  apply rise_zero_of_factor _ _ m h
  grind

-- Monotonicity of the projective coordinate in the Wronskian factorization.
theorem cross_ratio_positive (x u v : Rat) (_hu : 0<1-x*u) (_hv : 0<1-x*v)
    (huv : u<v) : u*(1-x*v)<v*(1-x*u) := by grind

#print axioms jet_nonzero
#print axioms jet_sign_flip
#print axioms no_nonnegative_tail
#print axioms rise_zero_of_factor
#print axioms degenerate_prefactor
#print axioms shifted_degree_parameters
#print axioms endpoint_mixed_derivative_numerator
#print axioms endpoint_at_one
#print axioms euler_factor_step
#print axioms euler_factor_positive
#print axioms negative_integer_rising_zero
#print axioms cross_ratio_positive
end JacobiKernel114
