import Std

/-! Literal finite-convolution identities for tilted renewal coefficients
and the quadratic-jet repair at the previous least-mass endpoint.
Analytic positivity and convergence are established in the prose proof. -/
namespace MinimaxTailTransfer22
abbrev Series := Nat → Rat

def sumNat : Nat → (Nat → Rat) → Rat
  | 0, f => f 0
  | n+1, f => sumNat n f + f (n+1)

theorem sum_congr (n : Nat) (f g : Nat → Rat)
    (h : ∀ i, i ≤ n → f i = g i) : sumNat n f = sumNat n g := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    rw [sumNat, sumNat, ih (fun i hi => h i (by omega)), h (n+1) (by omega)]

theorem sum_mul_left (a : Rat) (n : Nat) (f : Nat → Rat) :
    a * sumNat n f = sumNat n (fun i => a * f i) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumNat, Rat.mul_add, ih]

def mul (f g : Series) (n : Nat) : Rat := sumNat n (fun i => f i * g (n-i))
def one : Series := fun n => if n=0 then 1 else 0
def pow (f : Series) : Nat → Series
  | 0 => one
  | k+1 => mul (pow f k) f

def comp (f g : Series) (n : Nat) : Rat := sumNat n (fun k => f k * pow g k n)

def tilt (f : Series) (r s : Rat) : Series := fun j => r^j * f j / s

theorem rat_pow_add (r : Rat) (i j : Nat) : r^(i+j)=r^i*r^j := by
  induction j with
  | zero => simp [Rat.pow_zero,Rat.mul_one]
  | succ j ih => rw [Nat.add_succ,Rat.pow_succ,ih,Rat.pow_succ,Rat.mul_assoc]

theorem tilt_convolution_power (f : Series) (r s : Rat) (hs : s≠0)
    (k n : Nat) : s^k * pow (tilt f r s) k n = r^n * pow f k n := by
  induction k generalizing n with
  | zero =>
    by_cases hn : n=0
    · subst n; simp [pow,one]
    · simp [pow,one,hn,Rat.mul_zero]
  | succ k ih =>
    simp only [pow,mul]
    rw [sum_mul_left,sum_mul_left]
    apply sum_congr
    intro i hi
    have e := ih i
    have hpow : r^i * r^(n-i)=r^n := by
      rw [← rat_pow_add]
      congr 1
      omega
    change s^(k+1)*(pow (tilt f r s) k i*(r^(n-i)*f (n-i)/s)) = _
    rw [Rat.pow_succ]
    calc
      _ = (s^k*pow (tilt f r s) k i) * ((r^(n-i)*f (n-i)/s)*s) := by grind
      _ = (r^i*pow f k i)*(r^(n-i)*f (n-i)) := by rw [e,Rat.div_mul_cancel hs]
      _ = _ := by grind

/-- The actual coefficient of P(F(z)), after exponential tilting, is the
weighted finite renewal coefficient. No probabilistic representation is
assumed as a hypothesis. Positive-integer support is used in the analytic
proof to identify convolution powers with sums of k independent steps. -/
theorem tilted_composition (a f : Series) (r s : Rat) (hs : s≠0) (n : Nat) :
    r^n * comp a f n = sumNat n (fun k => (a k * s^k) * pow (tilt f r s) k n) := by
  unfold comp
  rw [sum_mul_left]
  apply sum_congr
  intro k hk
  have e := tilt_convolution_power f r s hs k n
  grind

/-- A zero-constant quadratic jet with literal composition law. -/
structure Jet where
  lin : Rat
  quad : Rat
  deriving DecidableEq

def compose (a b : Jet) : Jet :=
  ⟨a.lin*b.lin, a.lin*b.quad+a.quad*b.lin^2⟩

def h0 (e : Rat) : Jet := ⟨1,e⟩
def h1 (e : Rat) : Jet := ⟨1,-e⟩
def bMob (c : Rat) : Jet := ⟨1+c,-c*(1+c)⟩
def binomJet (a : Rat) : Jet := ⟨a,a*(1-a)/2⟩

def conjugateComplementJet (c e : Rat) : Jet :=
  compose (h0 e) (compose (bMob c) (h0 e))

def repairedPgfJet (a c e : Rat) : Jet :=
  compose (binomJet a) (conjugateComplementJet c e)

theorem h_endpoint_inverse (e : Rat) :
    compose (h0 e) (h1 e) = ⟨1,0⟩ ∧ compose (h1 e) (h0 e)=⟨1,0⟩ := by
  constructor <;> simp only [compose,h0,h1] <;> congr <;> grind

theorem repaired_jet_exact (a c e : Rat) :
    repairedPgfJet a c e =
      ⟨a*(1+c), a*(1+c)/2*((1-a)-(1+a)*c+2*e*(2+c))⟩ := by
  unfold repairedPgfJet conjugateComplementJet compose binomJet h0 bMob
  congr <;> grind

def cStar (a e : Rat) : Rat := (1-a)/(1+a)+e

theorem repaired_quad_factor (a e : Rat) (ha : 0<a) :
    (repairedPgfJet a (cStar a e) e).quad =
      a*(1+cStar a e)/2 * (e*(3+2*cStar a e-a)) := by
  have h : 1+a≠0 := by grind
  rw [repaired_jet_exact]
  have he : (1+a)*cStar a e=1-a+(1+a)*e := by
    unfold cStar
    grind
  grind

theorem repaired_jet_positive (a e : Rat) (ha : 0<a) (ha1 : a<1) (he : 0<e) :
    2*a/(1+a) < (repairedPgfJet a (cStar a e) e).lin ∧
    0 < (repairedPgfJet a (cStar a e) e).quad := by
  have h1 : 0<1+a := by grind
  have hn : 1+a≠0 := by grind
  have hc : 0<cStar a e := by
    have hp : 0<(1-a)/(1+a) := by
      rw [Rat.div_def]
      exact Rat.mul_pos (by grind) (Rat.inv_pos.mpr h1)
    unfold cStar
    grind
  constructor
  · rw [repaired_jet_exact]
    have heq : a*(1+cStar a e)=2*a/(1+a)+a*e := by
      unfold cStar
      grind
    change 2*a/(1+a)<a*(1+cStar a e)
    rw [heq]
    have hp := Rat.mul_pos ha he
    grind
  · rw [repaired_quad_factor a e ha]
    have hp1 := Rat.mul_pos ha (by grind : 0<1+cStar a e)
    have hp2 : 0<a*(1+cStar a e)/2 := by
      rw [Rat.div_def]
      exact Rat.mul_pos hp1 (Rat.inv_pos.mpr (by decide : (0:Rat)<2))
    have hp3 := Rat.mul_pos he (by grind : 0<3+2*cStar a e-a)
    exact Rat.mul_pos hp2 hp3

#print axioms tilt_convolution_power
#print axioms tilted_composition
#print axioms h_endpoint_inverse
#print axioms repaired_jet_exact
#print axioms repaired_quad_factor
#print axioms repaired_jet_positive
end MinimaxTailTransfer22
