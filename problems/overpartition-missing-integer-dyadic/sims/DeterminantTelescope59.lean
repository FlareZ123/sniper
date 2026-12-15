import Std
namespace DeterminantTelescope59

-- Algebra underlying the two exact B-hit inequalities.
theorem b_minus (x c a b k z H : Int) (h : H = x*c+a*b) :
    (c*k-a)*(c*z-b)-H = c*(k*(c*z-b)-x-a*z) := by grind

theorem b_plus (x c a b k z H : Int) (h : H = x*c+a*b) :
    (c*k+a)*(c*z+b)-H = c*(k*(c*z+b)-x+a*z) := by grind

-- The companion inequalities in a form linear in b for fixed c,a.
theorem a_plus (x c a b k z H : Int) (h : H = x*c+a*b) :
    k*H-(c+k*a)*(c*z+b) = c*(k*(x-a*z)-(c*z+b)) := by grind

theorem a_minus (x c a b k z H : Int) (h : H = x*c+a*b) :
    k*H-(c-k*a)*(c*z-b) = c*(k*(x+a*z)-(c*z-b)) := by grind

-- Exact convergent-basis numerator and denominator determinant identity.
theorem cf_basis (p q P Q a j : Int) :
    (a*p+j*P)*q-p*(a*q+j*Q) = j*(P*q-p*Q) := by grind

-- Harmonic mean argument: no intermediate with both endpoint distances >=2L.
theorem harmonic_bound (u v L : Int) (hL : 0 ≤ L)
    (hu : 2*L ≤ u) (hv : 2*L ≤ v) : L*(u+v) ≤ u*v := by
  have h : 0 ≤ (u-L)*(v-L) := Int.mul_nonneg (by omega) (by omega)
  have h' : L*L ≤ (u-L)*(v-L) := by
    have h1 : L*L ≤ (u-L)*L := Int.mul_le_mul_of_nonneg_right (by omega) hL
    exact Int.le_trans h1 (Int.mul_le_mul_of_nonneg_left (by omega) (by omega))
  grind

-- Off-intermediate CF coefficients obey the harmonic summation bound.
theorem coefficient_right (u D j L : Int) (hu : 0 < u) (hD : u < D)
    (h : u*(j*D-u) < L*D) : u*(j-1) < L := by
  have h1 : 0 < u*(D-u) := Int.mul_pos hu (by omega)
  have h2 : (u*(j-1))*D < L*D := by grind
  exact Int.lt_of_mul_lt_mul_right h2 (by omega)

theorem coefficient_left (u D j L : Int) (hu : 0 < u) (hD : 0 < D)
    (h : u*(u-j*D) < L*D) : u*(-j) < L := by
  have h1 : 0 < u*u := Int.mul_pos hu hu
  have h2 : (u*(-j))*D < L*D := by grind
  exact Int.lt_of_mul_lt_mul_right h2 (by omega)

-- Norm +4 is the only positive multiple of 4 strictly below 7.
theorem norm_four (N Y d : Nat) (hN : N%2=0) (hY : Y%2=0)
    (h : N^2=2*Y^2+d) (hd : 0<d ∧ d<7) : d=4 := by
  have hN4 : N^2%4=0 := by
    rw [Nat.pow_mod]
    have he : N%4=0 ∨ N%4=2 := by omega
    rcases he with he|he <;> simp [he]
  have hY4 : Y^2%4=0 := by
    rw [Nat.pow_mod]
    have he : Y%4=0 ∨ Y%4=2 := by omega
    rcases he with he|he <;> simp [he]
  have hmod := congrArg (fun x : Nat => x%4) h
  rw [hN4, Nat.add_mod, Nat.mul_mod, hY4] at hmod
  omega

-- The crucial modulus restriction on the s=0 possible Pell exception.
theorem norm_four_modulus (c b Y : Int) (hy : c ∣ Y)
    (h : (c*b+1)^2=2*Y^2+4) : c ∣ 3 := by
  rcases hy with ⟨v,hv⟩
  refine ⟨c*b*b+2*b-2*c*v*v, ?_⟩
  grind

-- The c=1, i=2, b=5 candidate has N-sqrt(2)Y > 1/3.
theorem exceptional_gap : (17:Nat)^2 > 9*32 := by decide

-- Exact exponent bound for the complete common determinant block.
theorem common_complexity (m r i d t : Nat)
    (hd : d+m=2*r+i) (ht : t+i=r) (hr : 2*r+1≤m) :
    4*min d t+3≤m := by
  have h1 : min d t ≤ d := Nat.min_le_left ..
  have h2 : min d t ≤ t := Nat.min_le_right ..
  omega

-- Integer telescoping identity, with arbitrary signed endpoints.
def diffs (f : Nat → Int) (a : Nat) : Nat → Int
  | 0 => 0
  | n+1 => diffs f a n + (f (a+n+1)-f (a+n))

theorem telescope (f : Nat → Int) (a n : Nat) : diffs f a n = f (a+n)-f a := by
  induction n with
  | zero => simp [diffs]
  | succ n ih => simp only [diffs, ih, Nat.add_assoc]; omega

#print axioms b_minus
#print axioms b_plus
#print axioms a_plus
#print axioms a_minus
#print axioms cf_basis
#print axioms harmonic_bound
#print axioms coefficient_right
#print axioms coefficient_left
#print axioms norm_four
#print axioms norm_four_modulus
#print axioms exceptional_gap
#print axioms common_complexity
#print axioms telescope
end DeterminantTelescope59
