import Std

namespace ShortEven54

-- Integer-only supporting lemmas for the mixed short-even cutoff.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

 theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [fac]; exact Nat.mul_pos (Nat.succ_pos n) ih

 theorem fac_shift (n l r : Nat) (h : l ≤ n) :
    fac n * fac (l+r) ≤ fac (n+r) * fac l := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Nat.add_succ, Nat.add_succ, fac, fac]
    calc
      fac n * ((l+r+1) * fac (l+r)) = (l+r+1) * (fac n * fac (l+r)) := by ac_rfl
      _ ≤ (n+r+1) * (fac (n+r) * fac l) := Nat.mul_le_mul (by omega) ih
      _ = ((n+r+1) * fac (n+r)) * fac l := by ac_rfl

-- The rational mask numerator is nonincreasing in d once d >= sqrt(h).
theorem d_ratio (h d v : Nat) (hd : 2 ≤ d) (hh : h ≤ d*d) :
    h+d+v+1 ≤ (2*d+v-1)*(2*d+v) := by
  have hd2 : 2*d ≤ d*d := Nat.mul_le_mul_right d hd
  have hdv : v ≤ d*v := by
    simpa using Nat.mul_le_mul_right v (show 1 ≤ d by omega)
  have heq : d*(2*d+v) = d*d+d*d+d*v := by
    rw [Nat.mul_add]
    have heq2 : d*(2*d) = (d+d)*d := by
      rw [Nat.two_mul]
      ac_rfl
    rw [heq2, Nat.add_mul]
  calc
    h+d+v+1 ≤ d*d+d*d+d*v := by omega
    _ = d*(2*d+v) := heq.symm
    _ ≤ (2*d+v-1)*(2*d+v) := Nat.mul_le_mul_right _ (by omega)

-- The ratio in v is nonincreasing after v >= sqrt(h), for d >= 2.
theorem v_ratio (h d v : Nat) (hd : 2 ≤ d) (hh : h ≤ v*v) :
    h+d+v+1 ≤ (2*d+v-1)*(v+1) := by
  have a : v+d+1 ≤ 2*d+v-1 := by omega
  have b := Nat.mul_le_mul_right (v+1) a
  have c : (v+d+1)*(v+1) = v*v + (d+1)*v + v + d+1 := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.add_assoc]
  have p := Nat.zero_le ((d+1)*v)
  omega

-- Ordered inherited labels provide a factorial divisor; this absorbs 2^r.
theorem two_pow_le_two_fac (r : Nat) : 2^r ≤ 2*fac r := by
  induction r with
  | zero => decide
  | succ r ih =>
    cases r with
    | zero => decide
    | succ r =>
      rw [Nat.pow_succ, fac]
      calc
        2^(r+1)*2 ≤ (2*fac (r+1))*2 := Nat.mul_le_mul_right 2 ih
        _ = 2*(2*fac (r+1)) := by ac_rfl
        _ ≤ 2*((r+1+1)*fac (r+1)) := by
          exact Nat.mul_le_mul_left 2 (Nat.mul_le_mul_right _ (by omega))

-- A rational coefficientwise majorant for 2^floor(k/2).
theorem coeff_majorant (k : Nat) : 2^(k/2)*70^k ≤ 99^k := by
  have even_power (j : Nat) : 2^j*70^(2*j) ≤ 99^(2*j) := by
    induction j with
    | zero => decide
    | succ j ih =>
      have e : 2*(j+1) = 2*j+2 := by omega
      rw [e, Nat.pow_succ, Nat.pow_add, Nat.pow_add]
      calc
        2^j*2*(70^(2*j)*70^2) = (2^j*70^(2*j))*(2*70^2) := by ac_rfl
        _ ≤ (99^(2*j))*(99^2) := Nat.mul_le_mul ih (by decide)
  have km : k = 2*(k/2) + k%2 := by omega
  have rem : k%2 = 0 ∨ k%2 = 1 := by omega
  rcases rem with hr|hr
  · have eq : k = 2*(k/2) := by omega
    calc
      2^(k/2)*70^k = 2^(k/2)*70^(2*(k/2)) := by rw [← eq]
      _ ≤ 99^(2*(k/2)) := even_power _
      _ = 99^k := by rw [← eq]
  · have eq : k = 2*(k/2)+1 := by omega
    calc
      2^(k/2)*70^k = 2^(k/2)*70^(2*(k/2)+1) := congrArg (fun x => 2^(k/2)*70^x) eq
      _ = (2^(k/2)*70^(2*(k/2)))*70 := by rw [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ (99^(2*(k/2)))*99 := Nat.mul_le_mul (even_power _) (by decide)
      _ = 99^(2*(k/2)+1) := (Nat.pow_succ _ _).symm
      _ = 99^k := congrArg (fun x => 99^x) eq.symm

-- Integer certificates for the explicitly stated analytic estimates.
theorem mask_base : 2*162^2*3^12 ≤ 8^12 := by decide

theorem opt_constant : 1980*25 ≤ 1311*38 := by decide

theorem chord_constant : 77^2 ≤ 6000 := by decide

theorem sparse_endpoint : 8*76 ≤ 693 := by decide

theorem dense_endpoint : 324*100 ≥ 9*3445 := by decide

theorem small_beta_base : 2^15 ≥ 47*279 := by decide

-- Clear denominators in (81/50)*(48/5)/181 + (21/10)/32768 < 9/100.
theorem log_sparse_base_exact :
    81*48*100*10*32768 + 21*100*50*5*181
      < 9*50*5*181*10*32768 := by decide

theorem log_m_increment : 81*100*75 < 50*181*69 := by decide

theorem dense_base_exact :
    81*1076*5*32768 + 4*5*50*25*181 < 2*50*25*181*32768 := by decide

#print axioms fac_shift
#print axioms d_ratio
#print axioms v_ratio
#print axioms two_pow_le_two_fac
#print axioms coeff_majorant
#print axioms mask_base
#print axioms opt_constant
#print axioms chord_constant
#print axioms sparse_endpoint
#print axioms dense_endpoint
#print axioms small_beta_base
#print axioms log_sparse_base_exact
#print axioms log_m_increment
#print axioms dense_base_exact
end ShortEven54
