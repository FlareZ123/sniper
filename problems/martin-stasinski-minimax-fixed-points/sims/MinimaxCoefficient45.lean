import Std

/-! Independent all-degree integer proof for the explicit pgf perturbation
in Agent 67's Martin--Stasinski Q5 manuscript. With D(n)=2^n n!, B(n)/D(n)
is minus the coefficient of (1-x)^(1/2), and C(n)/D(n) the complex
coefficient of (1-x)^(1/2+i). The analytic binomial-series identification
and the endpoint/oscillation argument are in the accompanying review. -/
namespace Minimax45

def B : Nat → Int
  | 0 => -1
  | n+1 => (2*(n : Int)-1)*B n

def D : Nat → Int
  | 0 => 1
  | n+1 => (2*((n : Int)+1))*D n

def C : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => ((2*(n : Int)-1)*(C n).1+2*(C n).2,
            (2*(n : Int)-1)*(C n).2-2*(C n).1)

def S (n : Nat) : Int := (C n).1^2+(C n).2^2

theorem D_pos (n : Nat) : 0 < D n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [D]
    exact Int.mul_pos (by omega) ih

theorem B_pos (n : Nat) (hn : 1 ≤ n) : 0 < B n := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => decide
    | succ n =>
      rw [B]
      exact Int.mul_pos (by omega) (ih (by omega))

theorem S_nonneg (n : Nat) : 0 ≤ S n := by
  unfold S
  have h1 := Int.sq_nonneg (C n).1
  have h2 := Int.sq_nonneg (C n).2
  grind

theorem S_step (n : Nat) : S (n+1) = ((2*(n : Int)-1)^2+4)*S n := by
  simp only [S,C]
  grind

-- The exact squared version of the telescoping majorant from l >= 2.
theorem scalar_telescoping (n : Int) (hn : 2 ≤ n) :
    (n+1)^2*((2*n-1)^2+4)*(n-1)^2 ≤ (2*n-1)^2*n^4 := by
  let t := n-2
  have ht : 0 ≤ t := by omega
  have ht2 : 0 ≤ t^2 := Int.pow_nonneg ht
  have ht3 : 0 ≤ t^3 := Int.pow_nonneg ht
  have ht4 : 0 ≤ t^4 := Int.pow_nonneg ht
  have he : (2*n-1)^2*n^4 - (n+1)^2*((2*n-1)^2+4)*(n-1)^2 =
      4*t^4+24*t^3+54*t^2+60*t+27 := by
    dsimp [t]
    grind
  omega

theorem norm_majorant (n : Nat) (hn : 2 ≤ n) :
    (n : Int)^2*S n ≤ 100*((n : Int)-1)^2*(B n)^2 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n < 2
    · have he : n = 1 := by omega
      subst n
      decide
    · have hn' : 2 ≤ n := by omega
      have H := ih hn'
      rw [S_step,B,Int.natCast_succ]
      let x : Int := n
      have hx : 2 ≤ x := by dsimp [x]; omega
      change x^2*S n ≤ 100*(x-1)^2*(B n)^2 at H
      have hxsub : (n : Int)+1-1 = x := by dsimp [x]; omega
      rw [hxsub]
      change (x+1)^2*(((2*x-1)^2+4)*S n) ≤ 100*x^2*((2*x-1)*B n)^2
      let a := (x+1)^2*((2*x-1)^2+4)
      have ha : 0 ≤ a := by
        have h1 := Int.sq_nonneg (x+1)
        have h2 := Int.sq_nonneg (2*x-1)
        have hh : 0 ≤ (2*x-1)^2+4 := by grind
        exact Int.mul_nonneg (by grind) hh
      have hA := Int.mul_le_mul_of_nonneg_left H ha
      have hB := Int.mul_le_mul_of_nonneg_right (scalar_telescoping x hx)
        (show 0 ≤ 100*(B n)^2 by
          have hh := Int.sq_nonneg (B n)
          grind)
      have HH : x^2*((x+1)^2*(((2*x-1)^2+4)*S n)) ≤ x^2*(100*x^2*((2*x-1)*B n)^2) := by
        calc
          x^2*((x+1)^2*(((2*x-1)^2+4)*S n)) = a*(x^2*S n) := by dsimp [a]; grind
          _ ≤ a*(100*(x-1)^2*(B n)^2) := hA
          _ = (x+1)^2*((2*x-1)^2+4)*(x-1)^2*(100*(B n)^2) := by dsimp [a]; grind
          _ ≤ (2*x-1)^2*x^4*(100*(B n)^2) := hB
          _ = x^2*(100*x^2*((2*x-1)*B n)^2) := by grind
      exact Int.le_of_mul_le_mul_left HH (Int.pow_pos (by omega))

theorem norm_le (n : Nat) (hn : 1 ≤ n) : S n ≤ 100*(B n)^2 := by
  by_cases h : n = 1
  · subst n; decide
  · have hn2 : 2 ≤ n := by omega
    have H := norm_majorant n hn2
    let x : Int := n
    have hx : 2 ≤ x := by dsimp [x]; omega
    change x^2*S n ≤ 100*(x-1)^2*(B n)^2 at H
    have hx' : (x-1)^2 ≤ x^2 := by
      have he : x^2-(x-1)^2=2*x-1 := by grind
      omega
    have H' := Int.mul_le_mul_of_nonneg_right hx' (show 0 ≤ 100*(B n)^2 by
      have h := Int.sq_nonneg (B n); grind)
    have HH : x^2*S n ≤ x^2*(100*(B n)^2) := by
      calc
        x^2*S n ≤ 100*(x-1)^2*(B n)^2 := H
        _ = (x-1)^2*(100*(B n)^2) := by grind
        _ ≤ x^2*(100*(B n)^2) := H'
    exact Int.le_of_mul_le_mul_left HH (Int.pow_pos (by omega))

theorem real_lower (n : Nat) (hn : 1 ≤ n) : -(10*B n) ≤ (C n).1 := by
  have H := norm_le n hn
  have Hb := B_pos n hn
  have Hi := Int.sq_nonneg (C n).2
  unfold S at H
  have Hre : (C n).1^2 ≤ 100*(B n)^2 := by grind
  by_cases hc : -(10*B n) ≤ (C n).1
  · exact hc
  · have hlt : 10*B n < -(C n).1 := by omega
    have hpos : 0 < -(C n).1+10*B n := by omega
    have hpos2 : 0 < -(C n).1-10*B n := by omega
    have ht := Int.mul_pos hpos hpos2
    have he : (-(C n).1+10*B n)*(-(C n).1-10*B n) = (C n).1^2-100*(B n)^2 := by grind
    omega

-- (B(n+3)/D(n+3))/(B(n)/D(n)) >= 5/64 for n>=1.
theorem scalar_shift (n : Int) (hn : 1 ≤ n) :
    5*(n+1)*(n+2)*(n+3) ≤ 8*(2*n-1)*(2*n+1)*(2*n+3) := by
  let t := n-1
  have ht : 0 ≤ t := by omega
  have ht2 : 0 ≤ t^2 := Int.pow_nonneg ht
  have ht3 : 0 ≤ t^3 := Int.pow_nonneg ht
  have he : 8*(2*n-1)*(2*n+1)*(2*n+3)-5*(n+1)*(n+2)*(n+3)=
      59*t^3+243*t^2+238*t := by
    dsimp [t]
    grind
  omega

theorem shift_majorant (n : Nat) (hn : 1 ≤ n) :
    5*B n*D (n+3) ≤ 64*B (n+3)*D n := by
  have hb := B_pos n hn
  have hd := D_pos n
  have H := scalar_shift (n : Int) (by omega)
  have HH := Int.mul_le_mul_of_nonneg_right H (Int.mul_nonneg (Int.le_of_lt hb) (Int.le_of_lt hd))
  simp only [B,D,Int.natCast_succ] at *
  -- Multiply scalar inequality by 8, then expand the recurrences.
  have H8 := Int.mul_le_mul_of_nonneg_left HH (show (0:Int)≤8 by decide)
  grind

/- For degree n+3, the perturbation coefficient is
  2*B(n+3)/D(n+3) + Re(C(n))/(128 D(n)).
  The following exact inequality says it is at least B(n+3)/D(n+3).
  All denominators strictly positive by D_pos. -/
theorem perturbed_coefficient_lower (n : Nat) :
    128*B (n+3)*D n ≤ 256*B (n+3)*D n+(C n).1*D (n+3) := by
  by_cases h : n = 0
  · subst n; decide
  · have hn : 1 ≤ n := by omega
    have hr := real_lower n hn
    have hD := D_pos (n+3)
    have hR := Int.mul_le_mul_of_nonneg_right hr (Int.le_of_lt hD)
    have hS := shift_majorant n hn
    have hS2 := Int.mul_le_mul_of_nonneg_left hS (show (0:Int)≤2 by decide)
    grind

theorem perturbed_coefficient_positive (n : Nat) :
    0 < 256*B (n+3)*D n+(C n).1*D (n+3) := by
  have h := perturbed_coefficient_lower n
  have hpos := Int.mul_pos (Int.mul_pos (show (0:Int)<128 by decide) (B_pos (n+3) (by omega))) (D_pos n)
  omega

#print axioms D_pos
#print axioms B_pos
#print axioms S_step
#print axioms scalar_telescoping
#print axioms norm_majorant
#print axioms norm_le
#print axioms real_lower
#print axioms scalar_shift
#print axioms shift_majorant
#print axioms perturbed_coefficient_lower
#print axioms perturbed_coefficient_positive
end Minimax45
