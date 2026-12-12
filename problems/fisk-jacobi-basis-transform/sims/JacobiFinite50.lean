import Std

/-! Algebraic support for the all-order negative-branch obstruction
and the shifted positive finite-order Jacobi generating kernel.
All analytic determinant and integration arguments are in the manuscript. -/
namespace JacobiFinite50

def fall (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => fall x n * (x-(n : Rat))

def coeffNumer (A : Rat) (k : Nat) : Rat :=
  fall (A-(k : Rat)-1) k

theorem fall_pos (x : Rat) (n : Nat) (h : (n : Rat) < x+1) :
    0 < fall x n := by
  induction n with
  | zero => change (0 : Rat) < 1; decide
  | succ n ih =>
    rw [fall]
    exact Rat.mul_pos (ih (by grind)) (by grind)

theorem coeff_pos (A : Rat) (k : Nat) (h : 2*(k : Rat)<A) :
    0 < coeffNumer A k := by
  unfold coeffNumer
  exact fall_pos _ _ (by grind)

theorem coeff_first_negative (A : Rat) (k : Nat) (hk : 0<k)
    (hlo : 2*(k : Rat)-1<A) (hhi : A<2*(k : Rat)) :
    coeffNumer A k < 0 := by
  obtain ⟨j,rfl⟩ : ∃ j, k=j+1 := ⟨k-1, by omega⟩
  unfold coeffNumer
  rw [fall]
  have hp := fall_pos (A-((j+1 : Nat):Rat)-1) j (by grind)
  have hn : A-((j+1 : Nat):Rat)-1-(j:Rat)<0 := by grind
  have hh := Rat.mul_pos hp (show 0< -(A-((j+1 : Nat):Rat)-1-(j:Rat)) by grind)
  grind

theorem fall_zero (x : Rat) (k i : Nat) (hi : i<k) (hx : x=(i:Rat)) :
    fall x k=0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [fall]
    by_cases h : i=k
    · subst i; grind
    · rw [ih (by omega)]; grind

/-- At the even lower boundary A=2m-4, the coefficients from k=m-2
    through k=A-1 vanish. -/
theorem evenBoundaryGap (A k : Nat) (h1 : A<=2*k) (h2 : k<A) :
    coeffNumer (A:Rat) k=0 := by
  unfold coeffNumer
  let i := A-k-1
  have hi : i<k := by dsimp [i]; omega
  have he : k+1+i=A := by dsimp [i]; omega
  have hr := congrArg (fun n : Nat => (n : Rat)) he
  push_cast at hr
  apply fall_zero _ _ i hi
  grind

def fact : Nat → Rat
  | 0 => 1
  | n+1 => fact n * ((n+1:Nat):Rat)

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [fact]
    exact Rat.mul_pos ih (by grind)

def signPow : Nat → Rat
  | 0 => 1
  | n+1 => -signPow n

theorem fall_neg_one (n : Nat) :
    fall (-1) n = signPow n * fact n := by
  induction n with
  | zero => change (1:Rat)=1*1; grind
  | succ n ih =>
    rw [fall, fact, ih, signPow]
    grind

theorem even_power (j : Nat) : signPow (2*j)=1 := by
  induction j with
  | zero => decide
  | succ j ih =>
    have he : 2*(j+1)=2*j+2 := by omega
    rw [he, signPow, signPow, ih]
    decide

theorem evenBoundaryReturn (j : Nat) :
    0 < coeffNumer ((2*j : Nat):Rat) (2*j) := by
  unfold coeffNumer
  have h : ((2*j : Nat):Rat)-((2*j : Nat):Rat)-1=(-1:Rat) := by grind
  rw [h, fall_neg_one, even_power]
  simpa using fact_pos (2*j)

/-- Taylor coefficients of exp(A asinh(z))/sqrt(1+z^2)
    through k<=A are positive (up to positive factorial scaling). -/
def jet (A : Rat) : Nat → Rat
  | 0 => 1
  | 1 => A
  | n+2 => (A^2-((n+1:Nat):Rat)^2)*jet A n

theorem jet_pos (A : Rat) (k : Nat) (hA : 0<A) (hk : (k:Rat)<=A) :
    0 < jet A k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    match k with
    | 0 => change (0:Rat)<1; decide
    | 1 => simpa [jet] using hA
    | n+2 =>
      rw [jet]
      have h1 : 0 < A-((n+1:Nat):Rat) := by grind
      have h2 : 0 < A+((n+1:Nat):Rat) := by grind
      have hp := Rat.mul_pos h1 h2
      have h3 : 0 < A^2-((n+1:Nat):Rat)^2 := by grind
      exact Rat.mul_pos h3 (ih n (by omega) (by grind))

/-- The nonintegral middle exponent lies strictly between the last
    two polynomial rows in the boundary determinant. -/
theorem middleExponent (m : Nat) (_hm : 3<=m) (A : Rat)
    (hl : 2*(m:Rat)-4<A) (hu : A<2*(m:Rat)-3) :
    (m:Rat)-3 < (A-1)/2 ∧ (A-1)/2 < (m:Rat)-2 := by grind

/-- The first nonpolynomial term at the odd endpoint has the same
    strict exponent position after subtracting the leading polynomial. -/
theorem oddExponent (m : Nat) (_hm : 3<=m) :
    (m:Rat)-3 < (2*(m:Rat)-4)/2-1/2 ∧
    (2*(m:Rat)-4)/2-1/2 < (m:Rat)-2 := by grind

/-- At A=2m-4 even, the first nonzero coefficient after the gap
    is at index A, above the leading large-w exponent. -/
theorem evenExponent (m : Nat) (hm : 3<=m) :
    (m:Rat)-3 < (2*(m:Rat)-5)/2 ∧
    (2*(m:Rat)-5)/2 < 2*(m:Rat)-4 := by
  have h : (3:Rat)<=(m:Rat) := by exact Rat.natCast_le_natCast.mpr hm
  grind

/-- Parameters of the shifted hypergeometric kernel. -/
theorem shiftedGap (a b : Rat) (ha : 0<=a) (hab : a<=b) :
    let S := a+b+1
    let B := b+1
    let m := b-a+1
    0<S ∧ 0<B ∧ 1<=m ∧ 2*B=S+m := by
  dsimp
  grind

theorem fractionalThreshold (N : Nat) (a b : Rat)
    (h : (N:Rat)-2 <= b-a) :
    (N:Rat)-1 <= b-a+1 := by grind

#print axioms fall_pos
#print axioms coeff_pos
#print axioms coeff_first_negative
#print axioms fall_zero
#print axioms evenBoundaryGap
#print axioms fact_pos
#print axioms fall_neg_one
#print axioms even_power
#print axioms evenBoundaryReturn
#print axioms jet_pos
#print axioms middleExponent
#print axioms oddExponent
#print axioms evenExponent
#print axioms shiftedGap
#print axioms fractionalThreshold
end JacobiFinite50
