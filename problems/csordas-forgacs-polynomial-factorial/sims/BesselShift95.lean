import Std

/-! Formal rational-coefficient series, without analytic convergence claims.
    `act` is finite polynomial multiplication of a formal power series;
    `euler` acts coefficientwise. The positive rational gamma shift is
    represented by its normalized hypergeometric coefficients. -/
namespace BesselShift95
abbrev Poly := List Rat
abbrev Series := Nat → Rat

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def scale (c : Rat) : Poly → Poly
  | [] => []
  | a::p => (c*a)::scale c p

def act : Poly → Series → Nat → Rat
  | [], _, _ => 0
  | a::_, s, 0 => a*s 0
  | a::p, s, n+1 => a*s (n+1)+act p s n

def shift (s : Series) : Series
  | 0 => 0
  | n+1 => s n

def euler (s : Series) : Series := fun n => (n : Rat)*s n

def derivCoeffs (i : Nat) : Poly → Poly
  | [] => []
  | a::p => ((i:Rat)*a)::derivCoeffs (i+1) p

theorem act_add (p q : Poly) (s : Series) (n : Nat) :
    act (add p q) s n = act p s n+act q s n := by
  induction n generalizing p q with
  | zero =>
    cases p <;> cases q <;> simp [add,act] <;> grind
  | succ n ih =>
    cases p <;> cases q <;> simp [add,act,ih] <;> grind

theorem act_scale (c : Rat) (p : Poly) (s : Series) (n : Nat) :
    act (scale c p) s n = c*act p s n := by
  induction n generalizing p with
  | zero => cases p <;> simp [scale,act] <;> grind
  | succ n ih => cases p <;> simp [scale,act,ih] <;> grind

theorem act_series_linear (p : Poly) (s t : Series) (a b : Rat) (n : Nat) :
    act p (fun k => a*s k+b*t k) n = a*act p s n+b*act p t n := by
  induction n generalizing p with
  | zero => cases p <;> simp [act] <;> grind
  | succ n ih => cases p <;> simp [act,ih] <;> grind

theorem act_shift (p : Poly) (s : Series) (n : Nat) :
    act p (shift s) n = act (0::p) s n := by
  induction n generalizing p with
  | zero => cases p <;> simp [act,shift]
  | succ n ih =>
    cases p with
    | nil => simp [act]; grind
    | cons a p =>
      have h := ih p
      cases n with
      | zero => simp [act,shift] at h ⊢; grind
      | succ n => simp [act,shift] at h ⊢; grind

theorem euler_product_offset (p : Poly) (s : Series) (n i : Nat) :
    ((n:Rat)+(i:Rat))*act p s n =
      act (derivCoeffs i p) s n+act p (euler s) n := by
  induction n generalizing p i with
  | zero => cases p <;> simp [act,derivCoeffs,euler] <;> grind
  | succ n ih =>
    cases p with
    | nil => simp [act,derivCoeffs]; grind
    | cons a p =>
      simp only [act,derivCoeffs,euler]
      have h := ih p (i+1)
      simp only [Rat.natCast_add] at h ⊢
      grind

theorem euler_product (p : Poly) (s : Series) (n : Nat) :
    euler (act p s) n = act (derivCoeffs 0 p) s n + act p (euler s) n := by
  have h := euler_product_offset p s n 0
  simp only [euler] at h ⊢
  grind

def base (b : Rat) : Series
  | 0 => 1
  | n+1 => base b n / (((n:Rat)+1)*((n:Rat)+b))

theorem base_pos (b : Rat) (hb : 0 < b) (n : Nat) : 0 < base b n := by
  induction n with
  | zero => simp [base]; decide
  | succ n ih =>
    have hp : (0:Rat)<(n:Rat)+1 := by grind
    have hq : (0:Rat)<(n:Rat)+b := by grind
    have hn := Rat.mul_pos hp hq
    simp only [base, Rat.div_def]
    exact Rat.mul_pos ih (Rat.inv_pos.mpr hn)

theorem base_ode (b : Rat) (hb : 0 < b) (n : Nat) :
    euler (euler (base b)) n + (b-1)*euler (base b) n = shift (base b) n := by
  cases n with
  | zero => simp [euler,shift]; grind
  | succ n =>
    have hp : (0:Rat)<(n:Rat)+1 := by grind
    have hq : (0:Rat)<(n:Rat)+b := by grind
    have hn := Rat.ne_of_gt (Rat.mul_pos hp hq)
    have h : base b (n+1)*(((n:Rat)+1)*((n:Rat)+b))=base b n := by
      exact Rat.div_mul_cancel hn
    simp only [euler,shift,Rat.natCast_add]
    grind

def combine (b : Rat) (p q : Poly) : Series := fun n =>
  act p (base b) n+act q (euler (base b)) n

def step (b : Rat) (p q : Poly) : Poly × Poly :=
  (add (derivCoeffs 0 p) (0::q), add (add p (derivCoeffs 0 q)) (scale (1-b) q))

theorem step_correct (b : Rat) (hb : 0 < b) (p q : Poly) (n : Nat) :
    euler (combine b p q) n = combine b (step b p q).1 (step b p q).2 n := by
  have he : euler (euler (base b)) = fun k => shift (base b) k+(1-b)*euler (base b) k := by
    funext k
    have h := base_ode b hb k
    grind
  have hl := euler_product p (base b) n
  have hr := euler_product q (euler (base b)) n
  have hz : act q (euler (euler (base b))) n = act (0::q) (base b) n+(1-b)*act q (euler (base b)) n := by
    rw [he]
    have h := act_series_linear q (shift (base b)) (euler (base b)) 1 (1-b) n
    simpa [act_shift] using h
  simp only [combine,step,act_add,act_scale]
  simp only [euler] at hl hr ⊢
  unfold combine
  grind

def powerPair (b : Rat) : Nat → Poly × Poly
  | 0 => ([1],[])
  | j+1 => step b (powerPair b j).1 (powerPair b j).2

theorem powerPair_correct (b : Rat) (hb : 0<b) (j n : Nat) :
    combine b (powerPair b j).1 (powerPair b j).2 n = (n:Rat)^j * base b n := by
  induction j with
  | zero => cases n <;> simp [powerPair,combine,act] <;> grind
  | succ j ih =>
    change combine b (step b (powerPair b j).1 (powerPair b j).2).1
      (step b (powerPair b j).1 (powerPair b j).2).2 n = _
    rw [←step_correct b hb]
    simp only [euler,ih,Rat.pow_succ]
    grind

-- Exact coefficient-level leading-degree invariants for every gamma shift.
def coeff : Poly → Nat → Rat
  | [], _ => 0
  | a::_, 0 => a
  | _::p, n+1 => coeff p n

theorem coeff_add (p q : Poly) (n : Nat) :
    coeff (add p q) n = coeff p n+coeff q n := by
  induction n generalizing p q with
  | zero => cases p <;> cases q <;> simp [add,coeff] <;> grind
  | succ n ih => cases p <;> cases q <;> simp [add,coeff,ih] <;> grind

theorem coeff_scale (c : Rat) (p : Poly) (n : Nat) :
    coeff (scale c p) n = c*coeff p n := by
  induction n generalizing p with
  | zero => cases p <;> simp [scale,coeff]
  | succ n ih => cases p <;> simp [scale,coeff,ih]

theorem coeff_deriv (i : Nat) (p : Poly) (n : Nat) :
    coeff (derivCoeffs i p) n = ((i:Rat)+(n:Rat))*coeff p n := by
  induction n generalizing i p with
  | zero => cases p <;> simp [coeff,derivCoeffs] <;> grind
  | succ n ih =>
    cases p with
    | nil => simp [coeff,derivCoeffs]
    | cons a p =>
      simp only [derivCoeffs,coeff,ih,Rat.natCast_add]
      grind

theorem step_a (b : Rat) (p q : Poly) (n : Nat) :
    coeff (step b p q).1 n = (n:Rat)*coeff p n + coeff (0::q) n := by
  simp only [step,coeff_add,coeff_deriv]
  grind

theorem step_c (b : Rat) (p q : Poly) (n : Nat) :
    coeff (step b p q).2 n = coeff p n + ((n:Rat)+1-b)*coeff q n := by
  simp only [step,coeff_add,coeff_deriv,coeff_scale]
  grind

def EvenInv (b : Rat) (d : Nat) (p q : Poly) : Prop :=
  coeff p d = 1 ∧ (∀ j, d<j → coeff p j=0) ∧
  (∀ j, d≤j → coeff q j=0) ∧
  coeff q (d-1) = (d:Rat)*((d:Rat)-b)

def OddInv (b : Rat) (d : Nat) (p q : Poly) : Prop :=
  coeff q d=1 ∧ (∀ j, d<j → coeff q j=0) ∧
  (∀ j, d<j → coeff p j=0) ∧
  coeff p d=(d:Rat)*((d:Rat)+1-b)

theorem even_to_odd (b : Rat) (d : Nat) (p q : Poly) (h : EvenInv b d p q) :
    OddInv b d (step b p q).1 (step b p q).2 := by
  rcases h with ⟨hp,hp0,hq0,hq⟩
  refine ⟨?_,?_,?_,?_⟩
  · rw [step_c,hp,hq0 d (by omega)]; grind
  · intro j hj
    rw [step_c,hp0 j hj,hq0 j (by omega)]; grind
  · intro j hj
    rw [step_a,hp0 j hj]
    cases j with
    | zero => omega
    | succ k => simp only [coeff,hq0 k (by omega)]; grind
  · rw [step_a,hp]
    cases d with
    | zero => simp [coeff]; grind
    | succ d =>
      simp only [coeff,Nat.add_sub_cancel] at hq ⊢
      rw [hq]; grind

theorem odd_to_even (b : Rat) (d : Nat) (p q : Poly) (h : OddInv b d p q) :
    EvenInv b (d+1) (step b p q).1 (step b p q).2 := by
  rcases h with ⟨hq,hq0,hp0,hp⟩
  refine ⟨?_,?_,?_,?_⟩
  · rw [step_a,hp0 (d+1) (by omega)]; simp [coeff,hq]; grind
  · intro j hj
    rw [step_a,hp0 j (by omega)]
    cases j with
    | zero => omega
    | succ k => simp only [coeff,hq0 k (by omega)]; grind
  · intro j hj
    rw [step_c,hp0 j (by omega),hq0 j (by omega)]; grind
  · simp only [Nat.add_sub_cancel]
    rw [step_c,hp,hq]
    simp only [Rat.natCast_add]
    grind

theorem even_power_invariants (b : Rat) (d : Nat) :
    EvenInv b d (powerPair b (2*d)).1 (powerPair b (2*d)).2 := by
  induction d with
  | zero =>
    refine ⟨by rfl,?_,?_,?_⟩
    · intro j hj; cases j with
      | zero => omega
      | succ k => rfl
    · intro j hj; rfl
    · simp [powerPair,coeff]
  | succ d ih =>
    have h := odd_to_even b d _ _ (even_to_odd b d _ _ ih)
    have he : 2*(d+1)=2*d+1+1 := by omega
    rw [he]
    exact h

theorem odd_power_invariants (b : Rat) (d : Nat) :
    OddInv b d (powerPair b (2*d+1)).1 (powerPair b (2*d+1)).2 :=
  even_to_odd b d _ _ (even_power_invariants b d)

-- The two determinant identities, after clearing t denominators, are valid
-- for arbitrary rational jets; they also handle a vanishing v or B value.
def W (t c u v du dv : Rat) : Rat := -t*v*v-u*u+c*u*v+t*(du*v-u*dv)

theorem determinant_v (t c u v du dv B R : Rat) :
    v*((t*du-t*v)*B+(u+t*dv-c*v)*R) =
      (u+t*dv-c*v)*(u*B+v*R)+W t c u v du dv * B := by
  simp [W]; grind

theorem determinant_u (t c u v du dv B R : Rat) :
    u*((t*du-t*v)*B+(u+t*dv-c*v)*R) =
      (t*du-t*v)*(u*B+v*R)-W t c u v du dv * R := by
  simp [W]; grind

theorem crossing_identity (t c u v du dv R : Rat) (h : u+v*R=0) :
    v*v*(-t-R*R-c*R)+(du*v-u*dv)*t = W t c u v du dv := by
  simp [W]; grind

end BesselShift95
#print axioms BesselShift95.act_add
#print axioms BesselShift95.act_scale
#print axioms BesselShift95.act_series_linear
#print axioms BesselShift95.act_shift
#print axioms BesselShift95.euler_product_offset
#print axioms BesselShift95.euler_product
#print axioms BesselShift95.base_pos
#print axioms BesselShift95.base_ode
#print axioms BesselShift95.step_correct
#print axioms BesselShift95.powerPair_correct
#print axioms BesselShift95.determinant_v
#print axioms BesselShift95.determinant_u
#print axioms BesselShift95.crossing_identity
#print axioms BesselShift95.coeff_add
#print axioms BesselShift95.coeff_scale
#print axioms BesselShift95.coeff_deriv
#print axioms BesselShift95.step_a
#print axioms BesselShift95.step_c
#print axioms BesselShift95.even_to_odd
#print axioms BesselShift95.odd_to_even
#print axioms BesselShift95.even_power_invariants
#print axioms BesselShift95.odd_power_invariants
