import Std

namespace ForestEndpointCarry74

-- All masses and exponents are positive natural integers.  This establishes
-- the strict correction-free window through the full outer convolution.
theorem full_window (a b u v g S B1 B M c T : Nat)
    (hu : 0 < u) (hv : 0 < v) (hg : 0 < g)
    (hgu : g <= u) (hgv : g <= v)
    (hs : S = a + b) (hub : u < b)
    (hB1 : b + v < B1) (hB : B1 <= B)
    (ht : T = S + g) (htwo : 2 * B1 <= T)
    (hm : M = S + B + c) (hc : 0 < c) :
    u + v < S ∧ u + v < B1 ∧ u + v < M - (a + u) ∧
    u + v < M - (b + v) ∧ u + v < M - B + b ∧
    u + v < M - S + a ∧ u + v < M + a ∧ u + v < M + b := by
  omega

-- When the first two outer gaps agree, the next individual cut strictly
-- before the doubled gap can only give coefficient one in the two-cut case.
theorem unique_early_coefficient (g h : Nat) (hg : 0 < g)
    (hh : g < h) (h2 : h < 2 * g) :
    h ≠ g + g ∧ h ≠ g + h ∧ h ≠ 0 ∧ h ≠ g := by omega

-- For a short arm {0,g}, once a consecutive prefix of the longer arm
-- has been forced, the next unmatched shift is exactly (j+1)g.  A gap
-- strictly between jg and (j+1)g cannot be that shift or a later shift.
theorem next_shift (g j h : Nat) (hg : 0 < g) (hj : 1 <= j)
    (hh : j*g < h) (hnext : h < (j+1)*g) :
    h ≠ j*g+g ∧ h < h+g ∧ j*g+g = (j+1)*g := by
  rw [Nat.add_mul, Nat.one_mul] at hnext ⊢
  omega

-- Exact local carry arithmetic in the characteristic-zero evaluation.
theorem ternary_carry (x : Int) (hx : x = 3) :
    3 + x = 2*x ∧ 3 + 2*x = x*x ∧
    1+1 = (2:Int) ∧ 1+1+1 = x := by subst x; decide

-- Finite digits, low degree first.
def bits (l : List Bool) : Nat :=
  match l with
  | [] => 0
  | b::t => (if b then 1 else 0) + 3 * bits t

theorem bits_bound (l : List Bool) : 2 * bits l + 1 <= 3 ^ l.length := by
  induction l with
  | nil => decide
  | cons b t ih =>
    cases b <;> simp [bits, Nat.pow_succ] <;> omega

-- The exact final carry for the all-consecutive ternary arm: the total
-- (1+3)*(1+3+...+3^(R-1))-1+3 is twice 3^R, not a higher power.
def geo3 : Nat → Nat
  | 0 => 0
  | n+1 => 1 + 3 * geo3 n

theorem geo3_identity (n : Nat) : 2 * geo3 n + 1 = 3^n := by
  induction n with
  | zero => decide
  | succ n ih => simp [geo3, Nat.pow_succ]; omega

theorem final_ternary_carry (n : Nat) : 4 * geo3 n + 2 = 2 * 3^n := by
  have h := geo3_identity n
  omega

-- For lattice-aligned outer gaps, the full positive ternary polynomial
-- cannot carry beyond its top exponent.  The bounds on A,B follow from
-- bits_bound with exactly m+1,n+1 digits, padding zero digits if needed.
theorem ternary_lattice_bound (A B m n r : Nat)
    (hr : 0 < r) (hm : r <= m) (hn : r <= n)
    (hA : 2*A+1 <= 3^(m+1)) (hB : 2*B+1 <= 3^(n+1)) :
    0 < A*B+3^r-1 ∧ A*B+3^r-1 < 3^(m+n+1) := by
  let X := 3^(m+n)
  have hp : 0 < X := Nat.pow_pos (by decide : 0 < 3)
  have ha : 2*A <= 3^(m+1) := by omega
  have hb : 2*B <= 3^(n+1) := by omega
  have hprod := Nat.mul_le_mul ha hb
  have hleft : (2*A)*(2*B) = 4*(A*B) := by
    simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have hright : 3^(m+1)*3^(n+1) = 9*X := by
    dsimp [X]
    rw [← Nat.pow_add]
    have he : m+1+(n+1) = m+n+2 := by omega
    rw [he, Nat.pow_add]
    simp [Nat.mul_comm]
  rw [hleft, hright] at hprod
  have hle : r+1 <= m+n := by omega
  have hpow : 3^(r+1) <= X := Nat.pow_le_pow_right (by decide : 0 < 3) hle
  rw [Nat.pow_succ, Nat.mul_comm (3^r) 3] at hpow
  have hfinal : 3^(m+n+1) = 3*X := by simp [X, Nat.pow_succ, Nat.mul_comm]
  have hpos : 3 <= 3^r := by
    have h := Nat.pow_le_pow_right (by decide : 0 < 3) (show 1 <= r by omega)
    simpa using h
  rw [hfinal]
  omega

-- If the gaps lie on dZ and M=f*d, all outer cuts and the Q inner
-- cuts fit below the hull threshold.  These are the scaled count bounds.
theorem aligned_hull (L R Q f d u v B1 T S B c M g : Nat)
    (hd : 0 < d) (hL : (L-1)*d <= u) (hR : (R-1)*d <= v)
    (hu : u < M) (hv : v < M) (hM : M = f*d)
    (hg : g < B) (hB1 : d <= B1) (hQ : Q*B1 <= T)
    (ht : T = S+g) (hm : M = S+B+c) (hc : 0 < c) :
    L + R + Q <= 4*f := by
  have hL' : L-1 < f := (Nat.mul_lt_mul_right hd).mp (by omega : (L-1)*d < f*d)
  have hR' : R-1 < f := (Nat.mul_lt_mul_right hd).mp (by omega : (R-1)*d < f*d)
  have hqd : Q*d <= Q*B1 := Nat.mul_le_mul_left Q hB1
  have hQ' : Q < f := (Nat.mul_lt_mul_right hd).mp (by omega : Q*d < f*d)
  omega

#print axioms full_window
#print axioms unique_early_coefficient
#print axioms next_shift
#print axioms ternary_carry
#print axioms bits_bound
#print axioms geo3_identity
#print axioms final_ternary_carry
#print axioms ternary_lattice_bound
#print axioms aligned_hull

end ForestEndpointCarry74
