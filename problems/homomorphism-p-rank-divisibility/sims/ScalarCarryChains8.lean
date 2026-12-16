import Std

namespace Agent8ScalarCarry

-- The carry coefficient is B_j-A_j+A_(j-1).
theorem carry_step (A B prev : Int) (h : B-A+prev=0) :
    A=prev+B := by omega

theorem equal_count_squeeze (A kernel subsets initial : Nat)
    (h1 : A ≤ kernel) (h2 : kernel ≤ subsets)
    (h3 : subsets ≤ initial) (h4 : initial=A) :
    A=kernel ∧ kernel=subsets ∧ subsets=initial := by omega

-- A monomial zero-output polynomial gives U_j = -tail for j>=h.
theorem no_late_zero_outputs (U tail : Nat) (h : (U : Int) = -(tail : Int)) :
    U=0 ∧ tail=0 := by omega

-- If a common-kernel solution lies below the zero-prefix h, add bit h.
-- When K>=2h this makes a larger support still strictly below K.
theorem larger_support (S h K : Nat) (hS : S<h) (hK : 2*h≤K) :
    S<S+h ∧ S+h<K := by omega

theorem half_loss (K h cap : Nat) (hK : K<2*h) (hh : h≤cap) :
    K-h<cap := by omega

-- f=1 denotes a bound anchor (already in the previous short-row span).
-- For useful exact zero-output transfer a free->bound transition loses a
-- full factor of two.  A saving at a free input loses the same factor;
-- a saving at a bound input makes the output free.
theorem local_rank_charge (sigma f f' loss : Nat)
    (hs : sigma≤1) (hf : f≤1) (hf' : f'≤1)
    (hfree : sigma=1 → f=0 → 1≤loss)
    (hbound : sigma=1 → f=1 → f'=0)
    (hbind : f=0 → f'=1 → sigma=0 ∧ 1≤loss) :
    sigma+f'≤loss+f := by omega

theorem telescope_rank_charge (saved loss f0 f1 sigma ell f2 : Nat)
    (h1 : saved+f1≤loss+f0) (h2 : sigma+f2≤ell+f1) :
    saved+sigma+f2≤loss+ell+f0 := by omega

theorem rank_exponent_budget (p d s : Nat) (hp : 1≤p) (_hs : s≤d) :
    p*(d-s)≤p*d-s := by
  have h : s≤p*s := by
    have := Nat.mul_le_mul_right s hp
    simpa using this
  rw [Nat.mul_sub_left_distrib]
  omega

-- One terminal block (even if it does not normalize) has
-- K<2^(m+1) if m<d, with rank increment at least m.
theorem terminal_rank_budget (p d m inc : Nat)
    (hp : 2≤p) (hm : m<d) (hi : m≤inc) :
    p*(m+1)≤(p-1)*d+inc+1 := by
  have h₁ : m+1≤d := by omega
  have h₂ : (p-1)*(m+1)≤(p-1)*d := Nat.mul_le_mul_left _ h₁
  have h₃ : p*(m+1)=(p-1)*(m+1)+(m+1) := by
    have h : p=p-1+1 := by omega
    calc
      p*(m+1) = (p-1+1)*(m+1) := congrArg (fun x => x*(m+1)) h
      _ = (p-1)*(m+1)+(m+1) := by rw [Nat.add_mul, Nat.one_mul]
  omega

theorem monomial_update (g b j prod : Nat) (hg : 1≤g)
    (hb : b≤j*prod) (hprod : 1≤prod) :
    g*b+1≤(j+1)*(g*prod) := by
  have h1 := Nat.mul_le_mul_left g hb
  have h2 : 1≤g*prod := Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by omega) (by omega))
  have he : g*(j*prod)=j*(g*prod) := by ac_rfl
  rw [he] at h1
  rw [Nat.add_mul, Nat.one_mul]
  omega

-- General two-sided/dependent actor potential. E is the integer ceiling
-- of log_2 gain, and m is the rank on the fresh actor variables.
theorem general_potential_charge (m inc f f' E : Int)
    (hi : inc=m ∨ inc=m+1) (hf : f=0 ∨ f=1) (hf' : f'=0 ∨ f'=1)
    (hOld : f=1 → inc=m) (hLarge : E≤m+1)
    (hBound : f'=1 → E≤m)
    (hFree : f=0 → inc=m → E≤m)
    (hBind : f=0 → inc=m → f'=1 → E≤m-1) :
    E≤inc+f-f' := by omega

theorem general_potential_sum (e e' k k' f0 f1 f2 : Int)
    (h1 : e≤k+f0-f1) (h2 : e'≤k'+f1-f2) :
    e+e'≤k+k'+f0-f2 := by omega

#print axioms carry_step
#print axioms equal_count_squeeze
#print axioms no_late_zero_outputs
#print axioms larger_support
#print axioms half_loss
#print axioms local_rank_charge
#print axioms telescope_rank_charge
#print axioms rank_exponent_budget
#print axioms terminal_rank_budget
#print axioms monomial_update
#print axioms general_potential_charge
#print axioms general_potential_sum
end Agent8ScalarCarry
