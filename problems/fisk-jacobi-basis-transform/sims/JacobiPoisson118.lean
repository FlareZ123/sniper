import Std

namespace JacobiPoisson118

-- Rational rising factorial, all orders.
def rise (a : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => rise a n * (a + (n : Rat))

theorem rise_add (a : Rat) (m n : Nat) :
    rise a (m+n) = rise a m * rise (a+(m : Rat)) n := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    rw [Nat.add_succ, rise, rise, ih]
    push_cast
    grind

theorem rise_first (a : Rat) (n : Nat) :
    rise a (n+1) = a * rise (a+1) n := by
  have h := rise_add a 1 n
  rw [Nat.add_comm 1 n] at h
  simp [rise] at h ⊢
  grind

theorem endpoint_ratio_cross (a : Rat) (m n : Nat) :
    rise a m * rise (a+(m : Rat)) n =
    rise a n * rise (a+(n : Rat)) m := by
  rw [← rise_add, ← rise_add, Nat.add_comm m n]

-- Duplication identity in the endpoint Poisson kernel.
theorem rise_duplication (a : Rat) (n : Nat) :
    rise (2*a) (2*n) = 4^n * rise a n * rise (a+1/2) n := by
  induction n with
  | zero => simp [rise]
  | succ n ih =>
    have he : 2*(n+1) = (2*n+1)+1 := by omega
    rw [he, rise, rise, ih, rise, rise, Rat.pow_succ]
    push_cast
    grind

-- Binomial-series identity (2 t d/dt + L)(1+t)^(-L),
-- after clearing factorials and the common gamma factor.
theorem weighted_binomial (L : Rat) (k : Nat) :
    (2*((k+1 : Nat) : Rat)+L)*rise L (k+1) =
      L*(rise (L+1) (k+1)+((k+1 : Nat) : Rat)*rise (L+1) k) := by
  rw [rise_first L k]
  have h : rise (L+1) (k+1) = rise (L+1) k * (L+1+(k : Rat)) := rfl
  rw [h]
  push_cast
  grind

-- The endpoint parameter difference is integral in one of the two
-- upper hypergeometric parameters, for every integer difference.
theorem upper_even (a : Rat) (m : Nat) :
    (a+2*(m : Rat))-(a+(a+2*(m : Rat)))/2 = (m : Rat) := by grind

theorem upper_odd (a : Rat) (m : Nat) :
    (a+2*(m : Rat)+1)-(a+(a+2*(m : Rat)+1)+1)/2 = (m : Rat) := by grind

-- The transformed parameter v=4t/(1+t)^2 is strictly increasing
-- for -1<t<1. Algebra after clearing positive denominators.
theorem v_cross (r t : Rat) :
    t*(1+r)^2-r*(1+t)^2=(t-r)*(1-r*t) := by grind

theorem v_cross_pos (r t : Rat) (hrt : r < t) (hprod : r*t < 1) :
    0 < t*(1+r)^2-r*(1+t)^2 := by
  have h1 : 0 < t-r := by grind
  have h2 : 0 < 1-r*t := by grind
  have h3 := Rat.mul_pos h1 h2
  rw [v_cross]
  exact h3

theorem v_upper (t : Rat) : (1+t)^2-4*t=(1-t)^2 := by grind

-- For an ordered step-kernel minor, row i consists of r(i) initial
-- ones. If all rows are nonzero and distinct, the lengths must be
-- exactly 1,...,n, hence the matrix is triangular with unit diagonal.
theorem ordered_step_lengths (n : Nat) (r : Nat → Nat)
    (hpos : ∀ i, i<n → 0<r i)
    (hmax : ∀ i, i<n → r i≤n)
    (hstrict : ∀ i j, i<j → j<n → r i<r j) :
    ∀ i, i<n → r i=i+1 := by
  have hlow : ∀ i, i<n → i+1≤r i := by
    intro i
    induction i with
    | zero => intro hi; have h := hpos 0 hi; omega
    | succ i ih =>
      intro hi
      have h := ih (by omega)
      have hs := hstrict i (i+1) (by omega) hi
      omega
  have hspan : ∀ d i, i+d<n → r i+d≤r (i+d) := by
    intro d
    induction d with
    | zero => intro i hi; simp
    | succ d ih =>
      intro i hi
      have h := ih i (by omega)
      have hs := hstrict (i+d) (i+d+1) (by omega) (by omega)
      have he : i+(d+1)=i+d+1 := by omega
      rw [he]
      omega
  intro i hi
  have h := hspan (n-1-i) i (by omega)
  have he : i+(n-1-i)=n-1 := by omega
  rw [he] at h
  have hb := hmax (n-1) (by omega)
  have hl := hlow i hi
  omega

-- Distinct integration nodes selected one in each successive gap
-- give zero entries above the diagonal and positive ones on it.
theorem triangular_gap (u w : Nat → Rat)
    (hmono : ∀ i j, i≤j → u i≤u j)
    (hgap : ∀ j, u j < w (j+1)) (hdiag : ∀ j, w j < u j) :
    (∀ i j, i<j → u i < w j) ∧ (∀ i, w i < u i) := by
  constructor
  · intro i j hij
    have hj : j-1+1=j := by omega
    have hu := hmono i (j-1) (by omega)
    have hw := hgap (j-1)
    rw [hj] at hw
    grind
  · exact hdiag

#print axioms rise_add
#print axioms rise_first
#print axioms endpoint_ratio_cross
#print axioms rise_duplication
#print axioms weighted_binomial
#print axioms upper_even
#print axioms upper_odd
#print axioms v_cross
#print axioms v_cross_pos
#print axioms v_upper
#print axioms ordered_step_lengths
#print axioms triangular_gap
end JacobiPoisson118
