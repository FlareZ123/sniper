import Std

namespace TiedPrimeNoncancel70

private theorem square_step (x : Nat) (hx : 3 ≤ x) :
    (x + 1) * (x + 1) < 2 * (x * x) := by
  have h : 3 * x ≤ x * x := Nat.mul_le_mul_right x hx
  have h' : 2*x + 1 < x*x := by omega
  calc
    (x+1)*(x+1) = x*x + 2*x + 1 := by
      simp [Nat.add_mul, Nat.mul_add]
      omega
    _ < 2*(x*x) := by omega

private theorem square_power_aux (n : Nat) :
    (n+5)*(n+5) < 4 * 2^(n+3) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := square_step (n+5) (by omega)
    have hs : n.succ+5 = n+5+1 := by omega
    have he : n.succ+3 = (n+3)+1 := by omega
    rw [hs,he,Nat.pow_succ]
    calc
      (n+5+1)*(n+5+1) < 2*((n+5)*(n+5)) := h
      _ < 2*(4*2^(n+3)) := Nat.mul_lt_mul_of_pos_left ih (by decide)
      _ = 4*(2^(n+3)*2) := by simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]

/-- The strict ratio margin used for every two-prime tie with l >= 2. -/
theorem square_power (p k l : Nat) (hp : 2 ≤ p) (hk : 5 ≤ k) (hl : 2 ≤ l) :
    k*k < l*l*p^(k-2) := by
  let n := k-5
  have hn : n+5=k := by dsimp [n]; omega
  have he : n+3=k-2 := by dsimp [n]; omega
  have h := square_power_aux n
  rw [hn,he] at h
  have hll : 4 ≤ l*l := by
    have := Nat.mul_le_mul hl hl
    exact this
  have hpow : 2^(k-2) ≤ p^(k-2) := Nat.pow_le_pow_left hp _
  exact Nat.lt_of_lt_of_le h (Nat.mul_le_mul hll hpow)

/-- Strict comparison of coefficients from the normalized binomial-growth bound. -/
theorem ratio_margin (p k l A B : Nat) (hp : 2 ≤ p) (hk : 5 ≤ k) (hl : 2 ≤ l)
    (hB : 0 < B) (hRatio : A*l*l < B*k*k) : A < B*p^(k-2) := by
  have h1 := square_power p k l hp hk hl
  have h2 := Nat.mul_lt_mul_of_pos_left h1 hB
  have h3 : A*(l*l) < (B*p^(k-2))*(l*l) := by
    have h' : A*l*l < B*(l*l*p^(k-2)) := by
      exact Nat.lt_trans (by simpa [Nat.mul_assoc] using hRatio) (by simpa [Nat.mul_assoc] using h2)
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h'
  exact (Nat.mul_lt_mul_right (by exact Nat.mul_pos (by omega) (by omega) : 0 < l*l)).mp h3

/-- The generic nonnegative-valuation case satisfies the exponent margin. -/
theorem exponent_margin (k l a d x : Nat) (hk : 2 ≤ k) (hl : 2 ≤ l) (hd : 1 ≤ d)
    (ha : (k-1)*d ≤ a) (hx : a ≤ x) : a+d+(k-2) ≤ x*l := by
  have hd1 : (k-2) ≤ (k-2)*d := by
    simpa using Nat.mul_le_mul_left (k-2) hd
  have hk1 : k-1=(k-2)+1 := by omega
  rw [hk1,Nat.add_mul] at ha
  have hxa : a*2 ≤ x*l := Nat.mul_le_mul hx hl
  omega

/-- The complete arithmetic contradiction once the prime valuation and ratio
    inequalities are supplied. No finite cutoff on exponents or on group order. -/
theorem cancellation_impossible (p q k l A B a b d e x : Nat)
    (hp : 2 ≤ p) (hq : 2 ≤ q) (hk : 5 ≤ k) (hl : 2 ≤ l)
    (hA : 0 < A) (hB : 0 < B) (hd : 1 ≤ d) (he : 1 ≤ e)
    (hb : (l-1)*e ≤ b) (hRatio : A*l*l < B*k*k)
    (hdiv : p^x ∣ q^e-1) (hm : a+d+(k-2) ≤ x*l) :
    A*p^a*(p^d-1) ≠ B*q^b*(q^e-1) := by
  have hp0 : 0 < p := by omega
  have hq0 : 0 < q := by omega
  have hpe : 0 < p^d := Nat.pow_pos hp0
  have hqe : 1 < q^e := by
    have h := Nat.pow_le_pow_right hq0 he
    simpa using (Nat.lt_of_lt_of_le (by omega : 1 < q) (by simpa using h))
  have hv : p^x ≤ q^e-1 := Nat.le_of_dvd (by omega) hdiv
  have hv' : p^x ≤ q^e := by omega
  have hpow : p^(x*(l-1)) ≤ q^b := by
    rw [Nat.pow_mul]
    calc
      (p^x)^(l-1) ≤ (q^e)^(l-1) := Nat.pow_le_pow_left hv' _
      _ = q^(e*(l-1)) := (Nat.pow_mul _ _ _).symm
      _ ≤ q^b := Nat.pow_le_pow_right hq0 (by simpa [Nat.mul_comm] using hb)
  have hlx : x*l=x*(l-1)+x := by
    have h : l-1+1=l := by omega
    calc
      x*l = x*(l-1+1) := by rw [h]
      _ = x*(l-1)+x := by simp [Nat.mul_add]
  have hright : p^(x*l) ≤ q^b*(q^e-1) := by
    rw [hlx,Nat.pow_add]
    exact Nat.mul_le_mul hpow hv
  have hcoef := ratio_margin p k l A B hp hk hl hB hRatio
  have hpos : 0 < A*p^a := Nat.mul_pos hA (Nat.pow_pos hp0)
  have hleft : A*p^a*(p^d-1) < A*p^(a+d) := by
    rw [Nat.pow_add,←Nat.mul_assoc]
    exact Nat.mul_lt_mul_of_pos_left (by omega) hpos
  have hmiddle : A*p^(a+d) < B*p^(x*l) := by
    calc
      A*p^(a+d) < (B*p^(k-2))*p^(a+d) :=
        Nat.mul_lt_mul_of_pos_right hcoef (Nat.pow_pos hp0)
      _ = B*p^(a+d+(k-2)) := by
        simp only [Nat.pow_add]
        ac_rfl
      _ ≤ B*p^(x*l) := Nat.mul_le_mul_left B (Nat.pow_le_pow_right hp0 hm)
  exact Nat.ne_of_lt (Nat.lt_of_lt_of_le (Nat.lt_trans hleft hmiddle) (by simpa [Nat.mul_assoc] using Nat.mul_le_mul_left B hright))

/-- A single exponential cutoff propagates to all larger primary exponents. -/
theorem exponential_cutoff (p R k n : Nat) (hp : 2 ≤ p) (h : k+2 < p^R) :
    k+2+2*n < p^(R+n) := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    have hp1 : 2 ≤ p^(R+n) := by omega
    have hm := Nat.mul_le_mul_left (p^(R+n)) hp
    rw [show R+(n+1)=R+n+1 by omega, Nat.pow_succ]
    omega

/-- The arithmetic contradiction for exponent-one ties under the LTE cutoff. -/
theorem exponent_one_impossible (p R k n a d e : Nat) (hp : 2 ≤ p)
    (hk : 2 ≤ k) (ha : a=k-1+n) (hd : (k-1)*d ≤ a)
    (he : e ≤ a+d+2) (h : k+2 < p^R) (hlte : p^(R+n) ≤ e) : False := by
  have hd' : d ≤ n+1 := by
    by_cases hn : d ≤ n+1
    · exact hn
    · exfalso
      have hm : (k-1)*(n+2) ≤ (k-1)*d := Nat.mul_le_mul_left _ (by omega)
      have hmn : n+1 ≤ (k-1)*(n+1) := by
        simpa using Nat.mul_le_mul_right (n+1) (show 1 ≤ k-1 by omega)
      rw [show n+2=n+1+1 by omega,Nat.mul_add,Nat.mul_one] at hm
      omega
  have hcut := exponential_cutoff p R k n hp h
  omega

end TiedPrimeNoncancel70
#print axioms TiedPrimeNoncancel70.square_power
#print axioms TiedPrimeNoncancel70.ratio_margin
#print axioms TiedPrimeNoncancel70.exponent_margin
#print axioms TiedPrimeNoncancel70.cancellation_impossible

#print axioms TiedPrimeNoncancel70.exponential_cutoff
#print axioms TiedPrimeNoncancel70.exponent_one_impossible
