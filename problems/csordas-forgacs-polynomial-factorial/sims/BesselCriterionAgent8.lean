import Std

/- Algebraic core of the finite Bessel-Riccati criterion. Coefficients are
   arbitrary rational formal power series; no analytic axioms are added.
   The real/complex analytic zero-count argument is proved separately. -/
namespace BesselCriterion

attribute [local simp] Rat.zero_add Rat.add_zero

abbrev Series := Nat → Rat

def sAdd (a b : Series) : Series := fun n => a n + b n
def deriv (a : Series) : Series := fun n => (n : Rat) * a n
def tail (a : Series) : Series := fun n => a (n + 1)
def shift (a : Series) : Series
  | 0 => 0
  | n+1 => a n

def one : Series
  | 0 => 1
  | _+1 => 0

def zero : Series := fun _ => 0

def conv (a b : Series) : Nat → Rat
  | 0 => a 0 * b 0
  | n+1 => a 0 * b (n+1) + conv (tail a) b n

theorem conv_add_left (a b c : Series) (n : Nat) :
    conv (sAdd a b) c n = conv a c n + conv b c n := by
  induction n generalizing a b with
  | zero => simp [conv, sAdd, Rat.add_mul]
  | succ n ih =>
    have he : tail (sAdd a b) = sAdd (tail a) (tail b) := rfl
    simp only [conv, he, sAdd]
    rw [ih]
    grind

theorem conv_add_right (a b c : Series) (n : Nat) :
    conv a (sAdd b c) n = conv a b n + conv a c n := by
  induction n generalizing a with
  | zero => simp [conv, sAdd, Rat.mul_add]
  | succ n ih =>
    simp only [conv, sAdd]
    rw [ih]
    grind

theorem conv_zero_left (b : Series) (n : Nat) : conv zero b n = 0 := by
  induction n with
  | zero => simp [conv, zero]
  | succ n ih =>
    have ht : tail zero = zero := rfl
    simp [conv, zero, ht, ih]

theorem conv_one_left (b : Series) (n : Nat) : conv one b n = b n := by
  cases n with
  | zero => simp [conv, one]
  | succ n =>
    have ht : tail one = zero := rfl
    simp [conv, one, ht, conv_zero_left]

theorem conv_shift_left (a b : Series) (n : Nat) :
    conv (shift a) b n = shift (conv a b) n := by
  cases n with
  | zero => simp [conv, shift]
  | succ n =>
    have ht : tail (shift a) = a := rfl
    simp [conv, shift, ht]

theorem conv_shift_right (a b : Series) (n : Nat) :
    conv a (shift b) n = shift (conv a b) n := by
  induction n generalizing a with
  | zero => simp [conv, shift]
  | succ n ih =>
    simp only [conv, shift, ih]
    cases n with
    | zero => simp [conv]
    | succ n => simp [conv]

theorem tail_deriv (a : Series) :
    tail (deriv a) = sAdd (deriv (tail a)) (tail a) := by
  funext n
  simp only [tail, deriv, sAdd, Rat.natCast_add, Rat.natCast_ofNat]
  grind

/- Exact coefficientwise Leibniz rule for D = z d/dz. -/
theorem deriv_conv (a b : Series) (n : Nat) :
    deriv (conv a b) n = sAdd (conv (deriv a) b) (conv a (deriv b)) n := by
  induction n generalizing a with
  | zero => simp [deriv, conv, sAdd]
  | succ n ih =>
    simp only [deriv, conv, sAdd, tail_deriv, conv_add_left,
      Rat.natCast_add, Rat.natCast_ofNat]
    have h := ih (tail a)
    simp only [deriv, sAdd] at h
    grind

theorem deriv_add (a b : Series) (n : Nat) :
    deriv (sAdd a b) n = sAdd (deriv a) (deriv b) n := by
  simp [deriv, sAdd, Rat.mul_add]

/- D^2 B = z B from its coefficient recurrence, including the origin. -/
theorem bessel_ode (b : Series)
    (recurrence : ∀ n, (n+1 : Nat) * ((n+1 : Nat) : Rat) * b (n+1) = b n) :
    deriv (deriv b) = shift b := by
  funext n
  cases n with
  | zero => simp [deriv, shift]
  | succ n =>
    simp only [deriv, shift]
    have h := recurrence n
    grind

def evalPair (a c b : Series) : Series := sAdd (conv a b) (conv c (deriv b))

def nextPair (a c : Series) : Series × Series :=
  (sAdd (deriv a) (shift c), sAdd a (deriv c))

/- The complete one-step Bessel differential reduction, proved on formal
   series without assuming analytic convergence or a polynomial degree. -/
theorem reduction_step (a c b : Series) (h : deriv (deriv b) = shift b) :
    deriv (evalPair a c b) = evalPair (nextPair a c).1 (nextPair a c).2 b := by
  funext n
  simp only [evalPair, nextPair, deriv_add, deriv_conv, conv_add_left,
    h, conv_shift_left, conv_shift_right, sAdd]
  grind

def pairAt : Nat → Series × Series
  | 0 => (one, zero)
  | n+1 => nextPair (pairAt n).1 (pairAt n).2

def iterDeriv (b : Series) : Nat → Series
  | 0 => b
  | n+1 => deriv (iterDeriv b n)

/- All monomials of p(D)B are covered by the same recurrence. -/
theorem iterated_reduction (b : Series) (h : deriv (deriv b) = shift b) (j : Nat) :
    iterDeriv b j = evalPair (pairAt j).1 (pairAt j).2 b := by
  induction j with
  | zero =>
    funext n
    simp [iterDeriv, pairAt, evalPair, sAdd, conv_one_left, conv_zero_left]
  | succ j ih =>
    simp only [iterDeriv, pairAt, ih]
    exact reduction_step _ _ _ h

/- The actual Bessel coefficients are defined recursively as 1/(n!)^2. -/
def bessel : Series
  | 0 => 1
  | n+1 => bessel n / (((n+1 : Nat) : Rat) * ((n+1 : Nat) : Rat))

theorem bessel_recurrence (n : Nat) :
    ((n+1 : Nat) : Rat) * ((n+1 : Nat) : Rat) * bessel (n+1) = bessel n := by
  have hn : (0 : Rat) < ((n+1 : Nat) : Rat) := Rat.natCast_pos.mpr (by omega)
  have hpos := Rat.mul_pos hn hn
  have hne : ((n+1 : Nat) : Rat) * ((n+1 : Nat) : Rat) ≠ 0 := by
    intro h; rw [h] at hpos; exact Rat.lt_irrefl hpos
  change ((n+1 : Nat) : Rat) * ((n+1 : Nat) : Rat) *
    (bessel n / (((n+1 : Nat) : Rat) * ((n+1 : Nat) : Rat))) = bessel n
  rw [Rat.mul_comm (((n+1 : Nat) : Rat) * ((n+1 : Nat) : Rat)), Rat.div_mul_cancel hne]

def sScale (k : Rat) (a : Series) : Series := fun n => k*a n

theorem conv_scale_left (k : Rat) (a b : Series) (n : Nat) :
    conv (sScale k a) b n = k*conv a b n := by
  induction n generalizing a with
  | zero => simp only [conv,sScale]; grind
  | succ n ih =>
    have he : tail (sScale k a) = sScale k (tail a) := rfl
    simp only [conv,sScale,he,ih]
    grind

theorem iterDeriv_coeff (b : Series) (j n : Nat) :
    iterDeriv b j n = (n : Rat)^j * b n := by
  induction j with
  | zero => simp [iterDeriv]
  | succ j ih => simp only [iterDeriv,deriv,ih,Rat.pow_succ]; grind

def polyEval (p : List Rat) (x : Rat) : Rat :=
  p.foldr (fun a r => a + x*r) 0

def polyReduce : List Rat → Nat → Series × Series
  | [], _ => (zero,zero)
  | k::ks, j =>
    let r := polyReduce ks (j+1)
    let a := pairAt j
    (sAdd (sScale k a.1) r.1, sAdd (sScale k a.2) r.2)

/- For every finite coefficient list, the reduced pair is exactly the
   polynomial-weighted Bessel coefficient sequence, not merely a monomial
   sample. The offset j tracks multiplication by D^j. -/
theorem polynomial_reduction_offset (p : List Rat) (b : Series)
    (h : deriv (deriv b) = shift b) (j n : Nat) :
    evalPair (polyReduce p j).1 (polyReduce p j).2 b n =
      (n : Rat)^j * polyEval p (n : Rat) * b n := by
  induction p generalizing j with
  | nil => simp [polyReduce,evalPair,sAdd,conv_zero_left,polyEval]
  | cons k ks ih =>
    have hm := congrFun (iterated_reduction b h j) n
    rw [iterDeriv_coeff] at hm
    simp only [evalPair, sAdd] at hm
    have hs := ih (j+1)
    simp only [evalPair,sAdd] at hs
    simp only [polyReduce,evalPair,conv_add_left,conv_scale_left,sAdd,
      polyEval,List.foldr_cons,Rat.pow_succ] at *
    grind

theorem polynomial_factorial_reduction (p : List Rat) (n : Nat) :
    evalPair (polyReduce p 0).1 (polyReduce p 0).2 bessel n =
      polyEval p (n : Rat) * bessel n := by
  have h := bessel_ode bessel bessel_recurrence
  simpa using polynomial_reduction_offset p bessel h 0 n

/- Finite support and monic leading coefficients, using strict support
   bounds to include degree-minus-infinity (the zero polynomial). -/
def EvenForm (a c : Series) (h : Nat) : Prop :=
  a h = 1 ∧ (∀ n, h < n → a n = 0) ∧ (∀ n, h ≤ n → c n = 0)
def OddForm (a c : Series) (h : Nat) : Prop :=
  c h = 1 ∧ (∀ n, h < n → c n = 0) ∧ (∀ n, h < n → a n = 0)

theorem even_to_odd (a c : Series) (h : Nat) (he : EvenForm a c h) :
    OddForm (nextPair a c).1 (nextPair a c).2 h := by
  rcases he with ⟨hl, ha, hc⟩
  refine ⟨?_, ?_, ?_⟩
  · simp [nextPair, sAdd, deriv, hl, hc h (Nat.le_refl h)]
  · intro n hn
    simp [nextPair, sAdd, deriv, ha n hn, hc n (Nat.le_of_lt hn)]
  · intro n hn
    cases n with
    | zero => omega
    | succ n =>
      have hn' : h ≤ n := by omega
      simp [nextPair, sAdd, deriv, shift, ha (n+1) hn, hc n hn']

theorem odd_to_even (a c : Series) (h : Nat) (ho : OddForm a c h) :
    EvenForm (nextPair a c).1 (nextPair a c).2 (h+1) := by
  rcases ho with ⟨hl, hc, ha⟩
  refine ⟨?_, ?_, ?_⟩
  · have hh : h < h+1 := by omega
    simp [nextPair, sAdd, deriv, shift, hl, ha (h+1) hh]
  · intro n hn
    cases n with
    | zero => omega
    | succ n =>
      have ha' : h < n+1 := by omega
      have hc' : h < n := by omega
      simp [nextPair, sAdd, deriv, shift, ha (n+1) ha', hc n hc']
  · intro n hn
    have hh : h < n := by omega
    simp [nextPair, sAdd, deriv, ha n hh, hc n hh]

theorem degree_parity (h : Nat) :
    EvenForm (pairAt (2*h)).1 (pairAt (2*h)).2 h ∧
    OddForm (pairAt (2*h+1)).1 (pairAt (2*h+1)).2 h := by
  induction h with
  | zero =>
    have h0 : EvenForm one zero 0 := by
      refine ⟨rfl, ?_, ?_⟩
      · intro n hn; cases n with | zero => omega | succ n => rfl
      · intros; rfl
    constructor
    · exact h0
    · exact even_to_odd _ _ _ h0
  | succ h ih =>
    have hs : 2*(h+1) = (2*h+1)+1 := by omega
    have he : EvenForm (pairAt (2*(h+1))).1 (pairAt (2*(h+1))).2 (h+1) := by
      rw [hs]
      exact odd_to_even _ _ _ ih.2
    exact ⟨he, even_to_odd _ _ _ he⟩

/- Exact subleading coefficient needed for the sharper even-degree bound.
   A_(2h+1)[h] = h^2, C_(2h+2)[h] = h(h+1). -/
theorem odd_A_top (h : Nat) :
    (pairAt (2*h+1)).1 h = (h : Rat)*(h : Rat) := by
  induction h with
  | zero => simp [pairAt,nextPair,deriv,sAdd,shift,one]
  | succ h ih =>
    have he := (degree_parity (h+1)).1.1
    have ho := (degree_parity h).2.1
    have he' : (pairAt (2*(h+1))).2 h = (h : Rat)*(h : Rat)+(h : Rat) := by
      rw [show 2*(h+1)=(2*h+1)+1 by omega]
      change (pairAt (2*h+1)).1 h + (h : Rat)*(pairAt (2*h+1)).2 h = _
      rw [ih,ho]
      grind
    change ((h+1 : Nat) : Rat)*(pairAt (2*(h+1))).1 (h+1) +
      (pairAt (2*(h+1))).2 h = ((h+1 : Nat) : Rat)*((h+1 : Nat) : Rat)
    rw [he,he']
    simp only [Rat.natCast_add,Rat.natCast_ofNat]
    grind

theorem even_C_sublead (h : Nat) :
    (pairAt (2*(h+1))).2 h = (h : Rat)*((h+1 : Nat) : Rat) := by
  rw [show 2*(h+1)=(2*h+1)+1 by omega]
  change (pairAt (2*h+1)).1 h + (h : Rat)*(pairAt (2*h+1)).2 h = _
  rw [odd_A_top,(degree_parity h).2.1]
  simp only [Rat.natCast_add,Rat.natCast_ofNat]
  grind

/- The cubic decomposition for ascending coefficients d,c,b,a. -/
theorem cubic_decomposition (a b c d : Rat) (n : Nat) :
    (polyReduce [d,c,b,a] 0).1 n =
        d*one n + (b+a)*shift one n ∧
    (polyReduce [d,c,b,a] 0).2 n = c*one n + a*shift one n := by
  cases n with
  | zero => simp [polyReduce,pairAt,nextPair,sAdd,sScale,deriv,shift,one,zero]
  | succ n =>
    cases n with
    | zero => simp [polyReduce,pairAt,nextPair,sAdd,sScale,deriv,shift,one,zero]
    | succ n =>
      cases n with
      | zero => simp [polyReduce,pairAt,nextPair,sAdd,sScale,deriv,shift,one,zero]
      | succ n => simp [polyReduce,pairAt,nextPair,sAdd,sScale,deriv,shift,one,zero]

/- Signed crossing accounting for the cubic criterion. The sign of an
   odd-multiplicity zero flips; an even-multiplicity zero preserves it. -/
structure RealCrossing where
  mult : Nat
  before : Bool
  after : Bool
  positive : 0 < mult
  parity : (before ≠ after) ↔ mult%2=1

def jump (z : RealCrossing) : Int :=
  (if z.after then 1 else 0) - (if z.before then 1 else 0)
def mass (z : RealCrossing) : Int := (z.mult : Int) + jump z

theorem crossing_mass_bound (z : RealCrossing) :
    mass z = 0 ∨ 2 ≤ mass z := by
  rcases z with ⟨m,l,r,hm,hp⟩
  cases l <;> cases r <;> simp [mass,jump] at hp ⊢ <;> omega

theorem crossing_mass_zero (z : RealCrossing) :
    mass z = 0 ↔ z.mult=1 ∧ z.before=true ∧ z.after=false := by
  rcases z with ⟨m,l,r,hm,hp⟩
  cases l <;> cases r <;> simp [mass,jump] at hp ⊢ <;> omega

def totalMass : List RealCrossing → Int
  | [] => 0
  | z::zs => mass z + totalMass zs

def totalMult : List RealCrossing → Int
  | [] => 0
  | z::zs => (z.mult : Int) + totalMult zs

def totalJump : List RealCrossing → Int
  | [] => 0
  | z::zs => jump z + totalJump zs

theorem total_mass_identity (zs : List RealCrossing) :
    totalMass zs = totalMult zs + totalJump zs := by
  induction zs with
  | nil => rfl
  | cons z zs ih => simp only [totalMass,totalMult,totalJump,mass,ih]; omega

theorem total_mass_zero_or_large (zs : List RealCrossing) :
    totalMass zs = 0 ∨ 2 ≤ totalMass zs := by
  induction zs with
  | nil => exact Or.inl rfl
  | cons z zs ih =>
    have hz := crossing_mass_bound z
    simp only [totalMass]
    omega

theorem total_mass_zero_iff (zs : List RealCrossing) :
    totalMass zs=0 ↔ ∀ z ∈ zs, mass z=0 := by
  induction zs with
  | nil => simp [totalMass]
  | cons z zs ih =>
    have hz := crossing_mass_bound z
    have hzs := total_mass_zero_or_large zs
    simp only [totalMass,List.mem_cons,forall_eq_or_imp,← ih]
    omega

/- J is the last Bessel pole, k the one coincident C/B pole (or zero).
   The signed telescoping count is totalJump = 1-J+k. The exceptional
   degree count is J+1. Therefore no nonreal zeros iff there exists a zero
   other than a simple downward crossing. The analytic proof establishes
   those premises; the following is their exact finite consequence. -/
theorem cubic_defect (zs : List RealCrossing) (J k N : Int)
    (hj : totalJump zs=1-J+k)
    (hn : N=J+1-k-totalMult zs) (hnn : 0≤N) :
    N=2-totalMass zs ∧ (N=0 ↔ ∃ z ∈ zs, mass z ≠ 0) := by
  have h := total_mass_identity zs
  have hm := total_mass_zero_or_large zs
  have hEq : N=2-totalMass zs := by omega
  refine ⟨hEq, ?_⟩
  constructor
  · intro hn0
    classical
    by_cases he : ∃ z ∈ zs, mass z ≠ 0
    · exact he
    · have hz : ∀ z ∈ zs, mass z=0 := by
        intro z hz
        by_cases hz' : mass z=0
        · exact hz'
        · exact False.elim (he ⟨z,hz,hz'⟩)
      have ht := (total_mass_zero_iff zs).mpr hz
      omega
  · rintro ⟨z,hz,hnz⟩
    have ht : totalMass zs ≠ 0 := by
      intro ht
      exact hnz ((total_mass_zero_iff zs).mp ht z hz)
    omega

/- Cleared derivative in cubic bands: G=(t-c)(r+beta). At its level
   delta, the upward/degenerate crossing numerator equals t*(t-c)*G'. -/
theorem cubic_band_derivative (t c beta delta r rp gp : Rat)
    (hlevel : delta=(t-c)*(r+beta))
    (hR : t*rp = -t-r*r)
    (hG : gp = r+beta+(t-c)*rp) :
    t*(t-c)*gp = -t*(t-c)*(t-c) - (beta*(t-c)-delta)*(beta*(t-c)-delta) + delta*t := by
  grind

/- At a real crossing r=q, the cleared Riccati numerator equals W. The
   hypotheses are exactly the quotient rule and Bessel Riccati equation. -/
theorem crossing_numerator (t u v up vp q qp r rp : Rat)
    (hr : r = q) (hq : q*v = -u)
    (hqp : qp*v*v = -(up*v-u*vp))
    (hrp : t*rp = -t-r*r) :
    t*v*v*(rp-qp) = -t*v*v-u*u+t*(up*v-u*vp) := by
  grind

/- More general Riccati identity, valid also away from a crossing. -/
theorem riccati_numerator (t u v up vp q qp r rp f : Rat)
    (hf : f = r-q) (hq : q*v = -u)
    (hqp : qp*v*v = -(up*v-u*vp))
    (hrp : t*rp = -t-r*r) :
    t*v*v*(rp-qp) = -t*v*v-u*u+t*(up*v-u*vp) - v*v*(2*q*f+f*f) := by
  grind

/- Determinant identities for the exact multiplicity lemma. If y=B(-t),
   w=t*y', then t*y'=w and w'=-y. A reduced H=u*y+v*w satisfies these
   identities even when a Bessel pole coincides with a zero of v. -/
theorem multiplicity_determinant (t u v up vp y w yp wp H Hp : Rat)
    (hy : t*yp=w) (hw : wp= -y)
    (hH : H=u*y+v*w) (hHp : Hp=up*y+u*yp+vp*w+v*wp) :
    t*(u*Hp-(up-v)*H) = -(-t*v*v-u*u+t*(up*v-u*vp))*w ∧
    t*v*Hp-(u+t*vp)*H = (-t*v*v-u*u+t*(up*v-u*vp))*y := by
  constructor <;> grind

/- Integer rounding of the odd-degree genus-zero product exponent. -/
theorem odd_exception_count (e j d : Int)
    (hl : 2*(e-j) ≤ 2*d+1) (hu : 2*d+1 ≤ 2*(e-j+1)) : e=j+d := by omega

/- Combinatorial degree bound from the count of Bessel-pole zeros and
   disjoint real gaps. Parity is the conjugation constraint. -/
theorem nonreal_degree_bound (m d c N R U : Nat)
    (hd : d=m/2) (hc : d+1+c ≤ m)
    (hdeg : R+U ≤ N+d) (hreal : N ≤ R+1+c)
    (hEven : U%2=0) : U ≤ 2*(m/2) := by
  omega

#print axioms bessel_ode
#print axioms polynomial_factorial_reduction
#print axioms deriv_conv
#print axioms iterated_reduction
#print axioms degree_parity
#print axioms even_C_sublead
#print axioms cubic_decomposition
#print axioms cubic_defect
#print axioms cubic_band_derivative
#print axioms crossing_numerator
#print axioms riccati_numerator
#print axioms multiplicity_determinant
#print axioms odd_exception_count
#print axioms nonreal_degree_bound

end BesselCriterion
