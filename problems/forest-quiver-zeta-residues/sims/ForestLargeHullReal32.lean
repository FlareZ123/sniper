import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

-- The exact valuation and mass geometry are established analytically.
-- These are the scalar consequences for the enlarged range.
theorem primitive_low (f ell K C : Nat) (hf : 5 ≤ f) (he : 4*f+1 ≤ ell)
    (hk : 13 ≤ K) (h : (ell-1)*(K+1) ≤ C) : 56*f ≤ C := by
  have h1 : 4*f ≤ ell-1 := by omega
  have h2 : 14 ≤ K+1 := by omega
  have h3 := Nat.mul_le_mul h1 h2
  omega

theorem primitive_repeated (f ell K C : Nat) (hf : 10 ≤ f) (he : 2*f+1 ≤ ell)
    (hk : 7 ≤ K) (h : (ell-1)*(ell+K+1) ≤ C) : 56*f ≤ C := by
  have h1 : 2*f ≤ ell-1 := by omega
  have h2 : 28 ≤ ell+K+1 := by omega
  have h3 := Nat.mul_le_mul h1 h2
  omega

theorem f6_two_scales : 5*12 < 12*12 ∧ 5*12+83 < 13*12 := by decide

theorem f6_three_scales (C : Nat) (h : 13^2*12 ≤ 5*13*12+83*12+C) : 252 ≤ C := by omega

theorem phi_growth_base : (2:Nat)^18 > 160400 := by decide

theorem phi_growth_step : (2:Nat)^10 > 4 := by decide

def cycloTable (n : Nat) : List Nat :=
  (List.range' 1 n).foldl (fun tab k =>
    let divs := (List.range' 1 (k-1)).filter (fun j => k % j == 0)
    tab ++ [(2^k-1)/(divs.foldl (fun v j => v*tab[j-1]!) 1)]) []

def phiRangeCheck : Bool :=
  let tab := cycloTable 198
  (List.range' 10 90).all (fun f => (2*f*(2*f+1)) % tab[2*f-1]! != 0)

theorem phi_finite : phiRangeCheck = true := by decide

def primeCheck (p : Nat) : Bool := p ≥ 2 && (List.range' 2 (p-2)).all (fun k => p % k != 0)
def orderCheck (p n : Nat) : Bool := 2^n % p == 1 && (List.range' 1 (n-1)).all (fun k => 2^k % p != 1)

theorem primitive_5 : primeCheck 31 = true ∧ orderCheck 31 5 = true := by decide
theorem primitive_7 : primeCheck 127 = true ∧ orderCheck 127 7 = true := by decide
theorem primitive_8 : primeCheck 257 = true ∧ orderCheck 257 16 = true := by decide
theorem primitive_9 : primeCheck 73 = true ∧ orderCheck 73 9 = true := by decide

theorem q1_range_big (N m f : Nat) (hm : m ≤ 48) (hf : 5 ≤ f)
    (h : 56*f ≤ N+m) : 232 ≤ N ∧ 2*m+4 ≤ N := by omega

theorem q1_range_f6 (N m : Nat) (hm : m ≤ 48) (h : 252 ≤ N+m) :
    204 ≤ N ∧ 2*m+4 ≤ N := by omega

theorem q1_f6_bound : 200*(2:Nat)^(6*48)*4^(2*48+1)*5^204 < 27^204 := by decide

theorem q1_base : 200*(2:Nat)^(5*48)*4^(2*48+1)*5^232 < 27^232 := by decide

theorem q1_step : (2:Nat)^48*5^56 < 27^56 := by decide

theorem q1_all (t : Nat) : 200*(2:Nat)^(240+48*t)*4^97*5^(232+56*t) < 27^(232+56*t) := by
  induction t with
  | zero => decide
  | succ t ih =>
    have he : 240+48*(t+1) = (240+48*t)+48 := by omega
    have he' : 232+56*(t+1) = (232+56*t)+56 := by omega
    calc
      200*2^(240+48*(t+1))*4^97*5^(232+56*(t+1)) =
        (200*2^(240+48*t)*4^97*5^(232+56*t))*(2^48*5^56) := by
          rw [he, he']; simp only [Nat.pow_add]; ac_rfl
      _ < 27^(232+56*t)*(2^48*5^56) := Nat.mul_lt_mul_of_pos_right ih (by decide)
      _ < 27^(232+56*t)*27^56 := Nat.mul_lt_mul_of_pos_left q1_step (Nat.pow_pos (by decide))
      _ = 27^(232+56*(t+1)) := by rw [he']; exact (Nat.pow_add 27 (232+56*t) 56).symm

theorem long_inner_range (q m f N : Int) (hq : 3 ≤ q) (hm : m ≤ 117)
    (hf : 2*q+3 ≤ f) (hN : 56*f-q-m+1 ≤ N) :
    111*q+52 ≤ N ∧ q+m < N ∧ 2*m+2*q-2 ≤ N ∧ 2*q+m ≤ N ∧ q+3+m+4 ≤ N := by omega

theorem long_K_exponent (q m f N D : Int) (hq : 3 ≤ q) (hm : m ≤ 117)
    (hf : 2*q+3 ≤ f) (hN : 56*f-q-m+1 ≤ N) (hD : D ≤ q+m-1) :
    3*q+m+3+(f+2*q)*D-(2*q-1)*N ≤ -11 := by
  have a : 0 ≤ 831*(q-3) := by omega
  have b : 0 ≤ 218*(q-3)*(q-3) := Int.mul_nonneg (by omega) (by omega)
  have c : 0 ≤ (6*q+3)*(117-m) := Int.mul_nonneg (by omega) (by omega)
  have e : 0 ≤ (111*q-m-55)*(f-2*q-3) := Int.mul_nonneg (by omega) (by omega)
  have g : 0 ≤ (2*q-1)*(N-(56*f-q-m+1)) := Int.mul_nonneg (by omega) (by omega)
  have h : 0 ≤ (f+2*q)*(q+m-1-D) := Int.mul_nonneg (by omega) (by omega)
  have he : 3*q+m+3+(f+2*q)*D-(2*q-1)*N =
      -11-831*(q-3)-218*(q-3)*(q-3)-(6*q+3)*(117-m)-
      (111*q-m-55)*(f-2*q-3)-(2*q-1)*(N-(56*f-q-m+1))-(f+2*q)*(q+m-1-D) := by grind
  omega

theorem long_G_exponent (q m f N k : Int) (hq : 3 ≤ q) (hm : m ≤ 117)
    (hf : 2*q+3 ≤ f) (hN : 56*f-q-m+1 ≤ N) (hk : k ≤ q) :
    (f+2*q+1)*k+2-(2*q-1)*N ≤ -1875 := by
  have a : 0 ≤ 1297*(q-3) := by omega
  have b : 0 ≤ 218*(q-3)*(q-3) := Int.mul_nonneg (by omega) (by omega)
  have c : 0 ≤ (2*q-1)*(117-m) := Int.mul_nonneg (by omega) (by omega)
  have e : 0 ≤ (111*q-56)*(f-2*q-3) := Int.mul_nonneg (by omega) (by omega)
  have g : 0 ≤ (2*q-1)*(N-(56*f-q-m+1)) := Int.mul_nonneg (by omega) (by omega)
  have h : 0 ≤ (f+2*q+1)*(q-k) := Int.mul_nonneg (by omega) (by omega)
  have he : (f+2*q+1)*k+2-(2*q-1)*N =
      -1875-1297*(q-3)-218*(q-3)*(q-3)-(2*q-1)*(117-m)-
      (111*q-56)*(f-2*q-3)-(2*q-1)*(N-(56*f-q-m+1))-(f+2*q+1)*(q-k) := by grind
  omega

#print axioms primitive_low
#print axioms primitive_repeated
#print axioms f6_two_scales
#print axioms f6_three_scales
#print axioms phi_growth_base
#print axioms phi_growth_step
#print axioms phi_finite
#print axioms primitive_5
#print axioms primitive_7
#print axioms primitive_8
#print axioms primitive_9
#print axioms q1_range_big
#print axioms q1_range_f6
#print axioms q1_f6_bound
#print axioms q1_base
#print axioms q1_step
#print axioms q1_all
#print axioms long_inner_range
#print axioms long_K_exponent
#print axioms long_G_exponent
