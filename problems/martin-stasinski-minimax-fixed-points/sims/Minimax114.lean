import Lean

namespace Minimax114

/-- The factor comparison in the squared complex-binomial ratio bound, j=n+2. -/
theorem factor_bound (n : Nat) :
    ((2*n+3)^2+4)*(n+1)^2*(n+3)^2 <= (2*n+3)^2*(n+2)^4 := by
  have h : ((2*n+3)^2+4)*(n+1)^2*(n+3)^2 +
      (4*n^4+24*n^3+54*n^2+60*n+27) = (2*n+3)^2*(n+2)^4 := by
    grind
  exact Nat.le.intro h

/-- Absolute real binomial numerator for j=n+2, denominator 2^j*j!. -/
def B : Nat -> Nat
  | 0 => 1
  | n+1 => B n * (2*n+3)

/-- Squared Gaussian-integer numerator for the complex binomial, same denominator. -/
def Q : Nat -> Nat
  | 0 => 25
  | n+1 => Q n * ((2*n+3)^2+4)

/-- Exact, uniform squared ratio bound, for every j>=2. -/
theorem norm_ratio (n : Nat) : Q n * (n+2)^2 <= 100*(B n)^2*(n+1)^2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [B, Q]
    have h1 := Nat.mul_le_mul_right (((2*n+3)^2+4)*(n+3)^2) ih
    have h2 := Nat.mul_le_mul_left (100*(B n)^2) (factor_bound n)
    have h3 : (Q n * ((2*n+3)^2+4) * (n+3)^2) * (n+2)^2 <=
        (100*(B n*(2*n+3))^2*(n+2)^2) * (n+2)^2 := by
      calc
        _ = (Q n * (n+2)^2) * (((2*n+3)^2+4)*(n+3)^2) := by grind
        _ <= (100*(B n)^2*(n+1)^2) * (((2*n+3)^2+4)*(n+3)^2) := h1
        _ = (100*(B n)^2) * (((2*n+3)^2+4)*(n+1)^2*(n+3)^2) := by grind
        _ <= (100*(B n)^2)*((2*n+3)^2*(n+2)^4) := h2
        _ = _ := by grind
    have hp : 0 < (n+2)^2 := by exact Nat.pow_pos (by omega)
    have hc := Nat.le_of_mul_le_mul_right h3 hp
    simpa [Nat.add_assoc] using hc

/-- The uniform upper bound 10 on the modulus ratio, squared. -/
theorem norm_ratio_uniform (n : Nat) : Q n <= 100*(B n)^2 := by
  have h1 := norm_ratio n
  have h2 : (n+1)^2 <= (n+2)^2 := by
    exact Nat.pow_le_pow_left (by omega) 2
  have h3 := Nat.le_trans h1 (Nat.mul_le_mul_left (100*(B n)^2) h2)
  exact Nat.le_of_mul_le_mul_right h3 (by exact Nat.pow_pos (by omega))

/-- The shift by three in the base binomial coefficients costs at most 64/5. -/
theorem shift_three (n : Nat) :
    40*(n+2)*(n+3)*(n+4) <= 64*(2*n+1)*(2*n+3)*(2*n+5) := by
  have h : 40*(n+2)*(n+3)*(n+4) + (472*n^3+1944*n^2+1904*n) =
      64*(2*n+1)*(2*n+3)*(2*n+5) := by grind
  exact Nat.le.intro h

/-- Gaussian integer numerator h_(n+2), scaled by 2^(n+2)*(n+2)!. -/
def H : Nat -> Int × Int
  | 0 => (-5, 0)
  | n+1 => let (a,b) := H n
           let r : Int := (2 : Int)*(n : Int)+3
           (a*r+2*b, b*r-2*a)

/-- The norm sequence is the squared norm of the actual signed numerator. -/
theorem norm_correspondence (n : Nat) : (H n).1^2+(H n).2^2 = (Q n : Int) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [H, Q, Int.natCast_mul, Int.natCast_add, Int.natCast_pow]
    calc
      _ = ((H n).1^2+(H n).2^2)*(((2: Int)*(n:Int)+3)^2+4) := by grind
      _ = _ := by rw [ih]; rfl

/-- The signed numerator is bounded below by minus ten times the base numerator. -/
theorem signed_bound (n : Nat) : -(10*(B n : Int)) <= (H n).1 := by
  have hq : (Q n : Int) <= 100*(B n : Int)^2 := by
    exact_mod_cast norm_ratio_uniform n
  have hn := norm_correspondence n
  have hs : (H n).1^2 <= 100*(B n : Int)^2 := by
    have hb : 0 <= (H n).2^2 := by
      by_cases hp : 0 <= (H n).2
      · exact Int.pow_nonneg hp
      · have hh : 0 <= -(H n).2 := by omega
        have hh2 : 0 <= (-(H n).2)^2 := Int.pow_nonneg hh
        have he : (-(H n).2)^2 = (H n).2^2 := by grind
        rw [he] at hh2
        exact hh2
    omega
  apply Int.le_of_not_gt
  intro h
  have hlt : 10*(B n : Int) < -(H n).1 := by omega
  have hb : 0 <= 10*(B n : Int) := by omega
  have hh := Int.mul_self_lt_mul_self hb hlt
  have he1 : (10*(B n : Int))*(10*(B n : Int)) = 100*(B n : Int)^2 := by grind
  have he2 : (-(H n).1)*(-(H n).1) = (H n).1^2 := by grind
  rw [he1, he2] at hh
  omega

/-- The shared positive denominator 2^j*j!. -/
def D : Nat -> Nat
  | 0 => 1
  | j+1 => D j * (2*(j+1))

def baseNum : Nat -> Nat
  | 0 => 0
  | 1 => 1
  | n+2 => B n

def complexNum : Nat -> Int × Int
  | 0 => (1,0)
  | 1 => (-1,-2)
  | n+2 => H n

def shiftDen (j : Nat) : Nat := 8*(j+1)*(j+2)*(j+3)

theorem denom_pos (j : Nat) : 0 < D j := by
  induction j with
  | zero => decide
  | succ j ih => simp only [D]; exact Nat.mul_pos ih (by omega)

theorem shift_denom (j : Nat) : D (j+3) = D j * shiftDen j := by
  simp only [D, shiftDen]
  grind

theorem base_recurrence (j : Nat) (hj : 0 < j) :
    baseNum (j+1) = baseNum j * (2*j-1) := by
  cases j with
  | zero => omega
  | succ j =>
    cases j with
    | zero => decide
    | succ n =>
      simp only [baseNum, B]
      have he : 2*(n+1+1)-1 = 2*n+3 := by omega
      rw [he]

theorem complex_recurrence (j : Nat) :
    complexNum (j+1) = ((complexNum j).1*(2*(j:Int)-1)+2*(complexNum j).2,
                       (complexNum j).2*(2*(j:Int)-1)-2*(complexNum j).1) := by
  cases j with
  | zero => decide
  | succ j =>
    cases j with
    | zero => decide
    | succ n =>
      simp only [complexNum, H, Int.natCast_add]
      apply Prod.ext <;> grind

theorem B_pos (n : Nat) : 0 < B n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [B]; exact Nat.mul_pos ih (by omega)

/-- The exact numerator of p_(j+3), denominator 128*D(j+3), for the proposed pgf. -/
def scaledCoeff (j : Nat) : Int :=
    256*(baseNum (j+3):Int) + (complexNum j).1*(shiftDen j : Int)

/-- The perturbation preserves at least half the strictly positive base coefficient,
    in every degree >=3, with no numerical cutoff. -/
theorem coefficient_half (j : Nat) :
    128*(baseNum (j+3):Int) <= scaledCoeff j := by
  cases j with
  | zero => decide
  | succ j =>
    cases j with
    | zero => decide
    | succ n =>
      have hn : (10 : Int)*(shiftDen (n+2) : Int) <=
          128*(2*(n:Int)+3)*(2*(n:Int)+5)*(2*(n:Int)+7) := by
        have hs := shift_three (n+1)
        have ht : 10*shiftDen (n+2) <= 128*(2*n+3)*(2*n+5)*(2*n+7) := by
          simp only [shiftDen]
          have h : 40*(n+3)*(n+4)*(n+5) <= 64*(2*n+3)*(2*n+5)*(2*n+7) := by
            grind
          have hh := Nat.mul_le_mul_left 2 h
          grind
        exact_mod_cast ht
      have hm := Int.mul_le_mul_of_nonneg_right (signed_bound n) (Int.natCast_nonneg (shiftDen (n+2)))
      have hb := Int.mul_le_mul_of_nonneg_left hn (Int.natCast_nonneg (B n))
      simp only [scaledCoeff, baseNum, complexNum, B, Int.natCast_mul, Int.natCast_add]
      grind

theorem coefficient_positive (j : Nat) : 0 < scaledCoeff j := by
  have h := coefficient_half j
  have hp : 0 < baseNum (j+3) := by
    change 0 < B (j+1)
    exact B_pos (j+1)
  have hq : (0 : Int) < (baseNum (j+3) : Int) := by exact_mod_cast hp
  omega

#print axioms factor_bound
#print axioms norm_ratio
#print axioms norm_ratio_uniform
#print axioms shift_three
#print axioms norm_correspondence
#print axioms signed_bound
#print axioms denom_pos
#print axioms shift_denom
#print axioms base_recurrence
#print axioms complex_recurrence
#print axioms coefficient_half
#print axioms coefficient_positive
end Minimax114
