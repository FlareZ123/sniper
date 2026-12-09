import Std

namespace FiniteTP34

structure G where
  re : Int
  im : Int
  deriving DecidableEq

def mul (u v : G) : G := ⟨u.re*v.re-u.im*v.im,u.re*v.im+u.im*v.re⟩
def one : G := ⟨1,0⟩
def pi : G := ⟨1,2⟩
def norm (u : G) : Int := u.re*u.re+u.im*u.im
def gp (z : G) : Nat → G
  | 0 => one
  | n+1 => mul (gp z n) z

theorem mul_assoc (u v w : G) : mul (mul u v) w = mul u (mul v w) := by
  cases u; cases v; cases w
  simp [mul]
  constructor <;> grind

theorem mul_one (u : G) : mul u one = u := by
  cases u; simp [mul,one]

theorem one_mul (u : G) : mul one u = u := by
  cases u; simp [mul,one]

theorem gp_add (z : G) (m n : Nat) : gp z (m+n) = mul (gp z m) (gp z n) := by
  induction n with
  | zero => simp [gp,mul_one]
  | succ n ih => rw [Nat.add_succ,gp,ih,gp,mul_assoc]

theorem norm_mul (u v : G) : norm (mul u v) = norm u * norm v := by
  simp [norm,mul]
  grind

theorem norm_gp (z : G) (n : Nat) : norm (gp z n) = norm z ^ n := by
  induction n with
  | zero => simp [gp,norm,one]
  | succ n ih => rw [gp,norm_mul,ih,Int.pow_succ]

theorem norm_pi (n : Nat) : norm (gp pi n) = (5 : Int)^n := by
  rw [norm_gp]; rfl

theorem pi_parity (k : Nat) : (gp pi k).re % 2 = 1 ∧ (gp pi k).im % 2 = 0 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rcases ih with ⟨hr,hi⟩
    simp only [gp,mul,pi,Int.mul_one] at *
    constructor <;> omega

theorem pi_mod5_succ (k : Nat) : (gp pi (k+1)).re % 5 ≠ 0 ∧
    ((gp pi (k+1)).im - 2*(gp pi (k+1)).re) % 5 = 0 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rcases ih with ⟨hr,hi⟩
    simp only [gp,mul,pi,Int.mul_one] at *
    constructor <;> omega

theorem pi_re_mod5 (k : Nat) : (gp pi k).re % 5 ≠ 0 := by
  cases k with
  | zero => decide
  | succ k => exact (pi_mod5_succ k).1

def r (k : Nat) : Int := (gp pi (k+k)).re

theorem r_mod5 (k : Nat) : r k % 5 ≠ 0 := pi_re_mod5 (k+k)

theorem double_phase (k : Nat) : r k = (gp pi k).re^2 - (gp pi k).im^2 := by
  unfold r
  rw [gp_add]
  simp [mul,Int.pow_succ]

theorem phase_norm (k : Nat) : norm (gp pi (k+k)) = (25:Int)^k := by
  rw [norm_pi,Int.pow_add]
  induction k with
  | zero => decide
  | succ k ih =>
    simp only [Int.pow_succ]
    grind

theorem phase_recurrence (k t : Nat) : r (k+t+t) = 2*r t*r (k+t) - (25:Int)^t*r k := by
  have h1 : k+t+(k+t) = (k+k)+(t+t) := by omega
  have h2 : k+t+t+(k+t+t) = (k+k)+(t+t)+(t+t) := by omega
  have hn := phase_norm t
  unfold r
  rw [h1,h2,gp_add pi ((k+k)+(t+t)) (t+t),gp_add pi (k+k) (t+t)]
  simp only [norm] at hn
  simp only [mul]
  grind

theorem step_nonzero (t : Nat) (ht : 0 < t) : 1 - 2*r t + (25:Int)^t ≠ 0 := by
  have hn := phase_norm t
  have hpow : 1 < (25:Int)^t := by
    have h : (1:Nat) < 25 := by decide
    have h' := Nat.lt_pow_self (n:=t) h
    have hh : 1 < 25^t := by omega
    exact_mod_cast hh
  unfold r
  simp only [norm] at hn
  intro hzero
  let a := (gp pi (t+t)).re - 1
  let b := (gp pi (t+t)).im
  have hs : a*a + b*b = 0 := by
    dsimp [a,b]
    grind
  have hsq1 : 0 ≤ a*a := by
    rcases Int.le_total 0 a with ha|ha
    · exact Int.mul_nonneg ha ha
    · exact Int.mul_nonneg_of_nonpos_of_nonpos ha ha
  have hsq2 : 0 ≤ b*b := by
    rcases Int.le_total 0 b with hb|hb
    · exact Int.mul_nonneg hb hb
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hb hb
  have ha : a*a = 0 := by omega
  have hb : b*b = 0 := by omega
  have ha0 : a = 0 := by exact (Int.mul_eq_zero.mp ha).elim id id
  have hb0 : b = 0 := by exact (Int.mul_eq_zero.mp hb).elim id id
  dsimp [a,b] at ha0 hb0
  have hre : (gp pi (t+t)).re = 1 := by omega
  rw [hre,hb0] at hn
  omega


theorem gcd5_unit (a : Int) (ha : a % 5 ≠ 0) : (5 : Int).gcd a = 1 := by
  have hdecomp : a % 5 + 5*(a/5) = a := by omega
  rw [← hdecomp, Int.gcd_add_mul_left_right]
  have hcases : a % 5 = 1 ∨ a % 5 = 2 ∨ a % 5 = 3 ∨ a % 5 = 4 := by omega
  rcases hcases with h|h|h|h <;> rw [h] <;> decide

theorem cancel_r (k : Nat) (a : Int) (h : (5:Int)^k ∣ a*r k) : (5:Int)^k ∣ a := by
  have hc : ((5:Int)^k).gcd (r k) = 1 :=
    Int.gcd_pow_left_of_gcd_eq_one (gcd5_unit (r k) (r_mod5 k))
  have hh := (Int.dvd_mul_gcd_iff_dvd_mul).mpr h
  rw [hc] at hh
  simpa using hh

theorem q_dvd_later (k t : Nat) : (5:Int)^k ∣ (5:Int)^(k+t) := by
  rw [Int.pow_add]
  exact Int.dvd_mul_right _ _

theorem fixed_multiple_vanish (c : Int) (s t : Nat) (ht : 0 < t)
    (h : ∀ n : Nat, (5:Int)^(s+n*t) ∣ c) : c = 0 := by
  by_cases hn : c = 0
  · exact hn
  exfalso
  let n := c.natAbs
  have hd := Int.natAbs_dvd_natAbs.mpr (h n)
  rw [Int.natAbs_pow] at hd
  change (5:Nat)^(s+n*t) ∣ n at hd
  have hp : 0 < n := Int.natAbs_pos.mpr hn
  have hle : (5:Nat)^(s+n*t) ≤ n := Nat.le_of_dvd hp hd
  have hm : n ≤ n*t := by
    have h1 : 1 ≤ t := by omega
    have hh := Nat.mul_le_mul_left n h1
    simpa using hh
  have hpow := Nat.lt_pow_self (n:=s+n*t) (a:=5) (by decide)
  omega

-- A rational polynomial is represented after multiplying by a common nonzero
-- integer denominator.  Coefficients are in increasing degree order.
def eval (coeff : List Int) (x : Int) : Int :=
  match coeff with
  | [] => 0
  | a :: cs => a + x * eval cs x

theorem eval_congruence (coeff : List Int) (q : Int) : q ∣ eval coeff q - eval coeff 0 := by
  cases coeff with
  | nil => simp [eval]
  | cons a cs =>
    refine ⟨eval cs q, ?_⟩
    simp [eval]
    grind

-- Literal numerator from the Paley four-clique transfer.
def q (k : Nat) : Int := (5:Int)^k
def numerator (k : Nat) : Int :=
  (q k - 1)^4 * ((q k - 9)^2 - 4*(gp pi k).im^2)

theorem numerator_phase (k : Nat) : numerator k =
    (q k-1)^4 * (q k^2 - 20*q k + 81 + 2*r k) := by
  have hn := norm_pi k
  simp only [norm] at hn
  change (gp pi k).re*(gp pi k).re+(gp pi k).im*(gp pi k).im=q k at hn
  have hd := double_phase k
  unfold numerator
  grind

theorem numerator_congruence (D : Int) (k : Nat) :
    q k ∣ D*numerator k - D*(81+2*r k) := by
  rw [numerator_phase]
  refine ⟨D*((q k-20)*(q k-1)^4 + (q k^3-4*q k^2+6*q k-4)*(81+2*r k)), ?_⟩
  grind

theorem poly_implies_congruence (D : Int) (coeff : List Int) (k : Nat)
    (h : 512*eval coeff (q k) = D*numerator k) :
    q k ∣ 2*D*r k - (512*eval coeff 0-81*D) := by
  have he := Int.dvd_trans (eval_congruence coeff (q k))
      (Int.dvd_mul_left 512 (eval coeff (q k) - eval coeff 0))
  have hn := numerator_congruence D k
  have hd := Int.dvd_sub he hn
  have eq : 512 * (eval coeff (q k) - eval coeff 0) -
      (D * numerator k - D * (81 + 2 * r k)) =
      2 * D * r k - (512 * eval coeff 0 - 81 * D) := by grind
  rwa [eq] at hd

theorem residue_step (A C : Int) (k t : Nat)
    (h0 : q k ∣ A*r k-C) (h1 : q (k+t) ∣ A*r (k+t)-C)
    (h2 : q (k+t+t) ∣ A*r (k+t+t)-C) :
    q k ∣ C*(1-2*r t+(25:Int)^t) := by
  have d1 : q k ∣ q (k+t) := q_dvd_later k t
  have d2 : q k ∣ q (k+t+t) := Int.dvd_trans d1 (q_dvd_later (k+t) t)
  have e1 := Int.dvd_trans d1 h1
  have e2 := Int.dvd_trans d2 h2
  have e1' := Int.dvd_trans e1 (Int.dvd_mul_left (2*r t) (A*r (k+t)-C))
  have e0' := Int.dvd_trans h0 (Int.dvd_mul_left ((25:Int)^t) (A*r k-C))
  have hh := Int.dvd_sub (Int.dvd_sub e1' e0') e2
  have hr := phase_recurrence k t
  have eq : 2*r t*(A*r (k+t)-C) - (25:Int)^t*(A*r k-C) - (A*r (k+t+t)-C)
      = C*(1-2*r t+(25:Int)^t) := by grind
  rwa [eq] at hh

-- No integer multiple of an integer-valued count with this exact numerator
-- can be a fixed integer polynomial along ANY infinite arithmetic progression.
-- The assertion implies nonexistence of a rational polynomial on that
-- progression, by clearing the finitely many coefficient denominators.
theorem no_polynomial_on_progression (D : Int) (hD : D ≠ 0) (coeff : List Int)
    (s t : Nat) (ht : 0 < t) :
    ¬ (∀ n : Nat, 512*eval coeff (q (s+n*t)) = D*numerator (s+n*t)) := by
  intro h
  let C := 512*eval coeff 0-81*D
  have hc (n : Nat) : q (s+n*t) ∣ 2*D*r (s+n*t)-C :=
    poly_implies_congruence D coeff (s+n*t) (h n)
  have hf (n : Nat) : q (s+n*t) ∣ C*(1-2*r t+(25:Int)^t) := by
    have h1 : s+(n+1)*t = s+n*t+t := by grind
    have h2 : s+(n+2)*t = s+n*t+t+t := by grind
    have e1 := hc (n+1)
    have e2 := hc (n+2)
    rw [h1] at e1
    rw [h2] at e2
    exact residue_step (2*D) C (s+n*t) t (hc n) e1 e2
  have hz := fixed_multiple_vanish (C*(1-2*r t+(25:Int)^t)) s t ht hf
  have hC : C = 0 := by
    rcases Int.mul_eq_zero.mp hz with hC|hstep
    · exact hC
    · exact False.elim (step_nonzero t ht hstep)
  have hd (n : Nat) : (5:Int)^(s+n*t) ∣ 2*D := by
    have h' := hc n
    rw [hC,Int.sub_zero] at h'
    exact cancel_r (s+n*t) (2*D) h'
  have hD0 := fixed_multiple_vanish (2*D) s t ht hd
  omega

theorem count_nonquasipolynomial (T : Nat → Int)
    (hcount : ∀ k : Nat, 0 < k → 512*T k = numerator k)
    (D : Int) (hD : D ≠ 0) (coeff : List Int) (s t : Nat) (hs : 0 < s) (ht : 0 < t) :
    ¬ (∀ n : Nat, D*T (s+n*t) = eval coeff (q (s+n*t))) := by
  intro hp
  apply no_polynomial_on_progression D hD coeff s t ht
  intro n
  have h := hcount (s+n*t) (by omega)
  have h' := hp n
  grind

end FiniteTP34

#print axioms FiniteTP34.norm_pi
#print axioms FiniteTP34.pi_parity
#print axioms FiniteTP34.pi_re_mod5
#print axioms FiniteTP34.phase_recurrence
#print axioms FiniteTP34.step_nonzero
#print axioms FiniteTP34.numerator_phase
#print axioms FiniteTP34.no_polynomial_on_progression
#print axioms FiniteTP34.count_nonquasipolynomial
