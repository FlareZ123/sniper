import Mahler141

namespace MahlerNonzero141
open Mahler141

def fd (f : Nat → Int) (n k : Nat) : Int :=
  match n with
  | 0 => f k
  | n+1 => fd f n (k+1) - fd f n k

theorem fd_succ (f : Nat → Int) (n k : Nat) : fd f (n+1) k = fd f n (k+1)-fd f n k := rfl

-- A difference of a rapidly growing sequence cannot cancel its last term.
theorem dominance (f : Nat → Int)
    (grow : ∀ k, (2*k+3)*(f k).natAbs ≤ (f (k+1)).natAbs) :
    ∀ n k, (k+n+1)*(fd f n k-f (k+n)).natAbs ≤ n*(f (k+n)).natAbs := by
  intro n
  induction n with
  | zero => intro k; simp [fd]
  | succ n ih =>
    intro k
    let m := k+n+1
    let u := (f (k+n)).natAbs
    let v := (f (k+n+1)).natAbs
    let e := (fd f n k-f (k+n)).natAbs
    let e' := (fd f n (k+1)-f (k+n+1)).natAbs
    let w := (fd f n k).natAbs
    have he : m*e ≤ n*u := by simpa [m,e,u] using ih k
    have he' : (m+1)*e' ≤ n*v := by
      simpa [m,e',v,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using ih (k+1)
    have hw : w ≤ e+u := by
      dsimp [w,e,u]
      have hh := Int.natAbs_add_le (fd f n k-f (k+n)) (f (k+n))
      simpa using hh
    have hg : (2*m+1)*u ≤ v := by simpa [m,u,v,Nat.mul_add,Nat.add_assoc] using grow (k+n)
    have hn : n < m := by dsimp [m]; omega
    have hw' : m*w ≤ (m+n)*u := by
      calc
        m*w ≤ m*(e+u) := Nat.mul_le_mul_left m hw
        _ = m*e+m*u := by rw [Nat.mul_add]
        _ ≤ n*u+m*u := Nat.add_le_add_right he _
        _ = (m+n)*u := by grind
    have hscalar : (m+1)*(m+n) ≤ m*(2*m+1) := by
      have hh := Nat.mul_le_mul_left (m+1) (show m+n+1 ≤ 2*m by omega)
      rw [Nat.mul_add, Nat.mul_one] at hh
      have haux : (m+1)*(2*m) ≤ m*(2*m+1)+(m+1) := by grind
      exact Nat.le_of_add_le_add_right (Nat.le_trans hh haux)
    have hmw : (m+1)*w ≤ v := by
      have h1 := Nat.mul_le_mul_left (m+1) hw'
      have h2 := Nat.mul_le_mul_right u hscalar
      have h3 := Nat.mul_le_mul_left m hg
      have hh : m*((m+1)*w) ≤ m*v := by
        calc
          m*((m+1)*w) = (m+1)*(m*w) := by grind
          _ ≤ (m+1)*((m+n)*u) := h1
          _ = ((m+1)*(m+n))*u := by grind
          _ ≤ (m*(2*m+1))*u := h2
          _ = m*((2*m+1)*u) := by grind
          _ ≤ m*v := h3
      exact Nat.le_of_mul_le_mul_left hh (by omega)
    have hdiff : (fd f (n+1) k-f (k+n+1)).natAbs ≤ e'+w := by
      rw [fd_succ]
      have hh := Int.natAbs_sub_le (fd f n (k+1)-f (k+n+1)) (fd f n k)
      have hEq : fd f n (k+1)-fd f n k-f (k+n+1) = fd f n (k+1)-f (k+n+1)-fd f n k := by omega
      rw [hEq]
      exact hh
    change (m+1)*(fd f (n+1) k-f (k+n+1)).natAbs ≤ (n+1)*v
    calc
      (m+1)*(fd f (n+1) k-f (k+n+1)).natAbs ≤ (m+1)*(e'+w) := Nat.mul_le_mul_left _ hdiff
      _ = (m+1)*e'+(m+1)*w := by rw [Nat.mul_add]
      _ ≤ n*v+v := Nat.add_le_add he' hmw
      _ = (n+1)*v := by rw [Nat.add_mul, Nat.one_mul]

theorem nonzero_differences (f : Nat → Int) (nz : ∀ k, f k ≠ 0)
    (grow : ∀ k, (2*k+3)*(f k).natAbs ≤ (f (k+1)).natAbs) (n k : Nat) : fd f n k ≠ 0 := by
  intro h
  have hd := dominance f grow n k
  rw [h,Int.zero_sub,Int.natAbs_neg] at hd
  have hv : 0 < (f (k+n)).natAbs := by simpa using nz (k+n)
  have he : n*(f (k+n)).natAbs < (k+n+1)*(f (k+n)).natAbs :=
    Nat.mul_lt_mul_of_pos_right (by omega) hv
  omega

theorem interval_pos (a n : Nat) : 0 < intervalProd a n := by
  induction n with
  | zero => simp [intervalProd]
  | succ n ih => rw [intervalProd]; exact Nat.mul_pos ih (by omega)

theorem interval_first (a n : Nat) (hn : 1 ≤ n) : a+1 ≤ intervalProd a n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n=0
    · subst n; simp [intervalProd]
    · rw [intervalProd]
      have h := ih (by omega)
      have hg := Nat.mul_le_mul_left (intervalProd a n) (show 1 ≤ a+n+1 by omega)
      simpa using Nat.le_trans h (by simpa using hg)

theorem interval_square (a n : Nat) (hn : 2 ≤ n) : (a+1)^2 ≤ intervalProd a n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn' : 2 ≤ n
    · rw [intervalProd]
      have h := ih hn'
      have hg := Nat.mul_le_mul_left (intervalProd a n) (show 1 ≤ a+n+1 by omega)
      exact Nat.le_trans h (by simpa using hg)
    · have h : n=1 := by omega
      subst n
      rw [intervalProd, intervalProd, intervalProd, Nat.one_mul, Nat.pow_succ, Nat.pow_one]
      exact Nat.mul_le_mul_left (a+1) (by omega)

theorem unit_pos (p k : Nat) : 0 < unitProd p k := by
  induction k with
  | zero => simp [unitProd]
  | succ k ih => rw [unitProd]; exact Nat.mul_pos ih (interval_pos _ _)

theorem term_abs (p k : Nat) : (term p k).natAbs = unitProd p k := by
  unfold term
  split <;> simp

theorem literal_nonzero (p : Nat) (hp : 2 ≤ p) (n k : Nat) :
    fd (fun k => term p (k+1)) n k ≠ 0 := by
  apply nonzero_differences
  · intro j h
    have hh := unit_pos p (j+1)
    have he := term_abs p (j+1)
    rw [h] at he
    simp at he
    omega
  · intro j
    simp only [term_abs]
    rw [show unitProd p (j+2) = unitProd p (j+1)*intervalProd (p*(j+1)) (p-1) from rfl]
    have h := interval_first (p*(j+1)) (p-1) (by omega)
    have hp' := Nat.mul_le_mul_right (j+1) hp
    have hg : 2*j+3 ≤ intervalProd (p*(j+1)) (p-1) := by
      rw [Nat.mul_add, Nat.mul_one] at hp'
      omega
    calc
      (2*j+3)*unitProd p (j+1) ≤ intervalProd (p*(j+1)) (p-1)*unitProd p (j+1) := Nat.mul_le_mul_right _ hg
      _ = _ := Nat.mul_comm _ _

-- A second application to the oscillatory numerator, allowing arbitrary
-- sign weights of magnitudes between p-1 and p+1.
def weighted (p : Nat) (a : Nat → Int) (k : Nat) : Int := a k * (term p (k+1))

theorem weighted_abs (p : Nat) (a : Nat → Int) (k : Nat) :
    (weighted p a k).natAbs = (a k).natAbs * unitProd p (k+1) := by
  rw [weighted, Int.natAbs_mul, term_abs]

theorem weighted_nonzero (p : Nat) (hp : 3 ≤ p) (a : Nat → Int)
    (lo : ∀ k, p-1 ≤ (a k).natAbs) (hi : ∀ k, (a k).natAbs ≤ p+1) (n k : Nat) :
    fd (weighted p a) n k ≠ 0 := by
  apply nonzero_differences
  · intro j hz
    have h := weighted_abs p a j
    rw [hz] at h
    have hpos : 0 < (a j).natAbs := by have := lo j; omega
    have hprod := Nat.mul_pos hpos (unit_pos p (j+1))
    simp at h
    omega
  · intro j
    simp only [weighted_abs]
    rw [show unitProd p (j+2) = unitProd p (j+1)*intervalProd (p*(j+1)) (p-1) from rfl]
    have hg := interval_square (p*(j+1)) (p-1) (by omega)
    have hbase : 2*j+3 ≤ p*(j+1)+1 := by
      have hh := Nat.mul_le_mul_right (j+1) (show 2 ≤ p by omega)
      rw [Nat.mul_add, Nat.mul_one] at hh
      omega
    have h2 : 2 ≤ p*(j+1)+1 := by omega
    have hs : (2*j+3)*2 ≤ (p*(j+1)+1)^2 := by
      rw [Nat.pow_succ, Nat.pow_one]
      exact Nat.mul_le_mul hbase h2
    have hcoef : (2*j+3)*(p+1) ≤ (a (j+1)).natAbs * intervalProd (p*(j+1)) (p-1) := by
      have hc : p+1 ≤ (a (j+1)).natAbs*2 := by have := lo (j+1); omega
      calc
        (2*j+3)*(p+1) ≤ (2*j+3)*((a (j+1)).natAbs*2) := Nat.mul_le_mul_left _ hc
        _ = (a (j+1)).natAbs*((2*j+3)*2) := by grind
        _ ≤ (a (j+1)).natAbs*((p*(j+1)+1)^2) := Nat.mul_le_mul_left _ hs
        _ ≤ (a (j+1)).natAbs*intervalProd (p*(j+1)) (p-1) := Nat.mul_le_mul_left _ hg
    calc
      (2*j+3)*((a j).natAbs*unitProd p (j+1))
          ≤ (2*j+3)*((p+1)*unitProd p (j+1)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (hi j))
      _ = ((2*j+3)*(p+1))*unitProd p (j+1) := by grind
      _ ≤ ((a (j+1)).natAbs*intervalProd (p*(j+1)) (p-1))*unitProd p (j+1) := Nat.mul_le_mul_right _ hcoef
      _ = _ := by grind

def oscWeight (p k : Nat) : Int :=
  if ((k+1)%p)%2=0 then (p:Int)-1 else (p:Int)+1

theorem oscillatory_numerator_nonzero (p : Nat) (hp : 3 ≤ p) (n k : Nat) :
    fd (weighted p (oscWeight p)) n k ≠ 0 := by
  apply weighted_nonzero p hp
  · intro j
    unfold oscWeight
    split <;> omega
  · intro j
    unfold oscWeight
    split <;> omega

-- All-order tail derivative estimate for the reduced local Mahler polynomial.
theorem power_linear (p t : Nat) (hp : 2 ≤ p) (ht : 1 ≤ t) : p+t-1 ≤ p^t := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases hz : t=0
    · subst t; simp
    · have h := ih (by omega)
      have hpos : 0 < p^t := Nat.pow_pos (by omega)
      have hstep : p^t + p^t ≤ p^t*p := by
        have hh := Nat.mul_le_mul_left (p^t) hp
        omega
      rw [Nat.pow_succ]
      omega

theorem higher_prime_tail_gain (p d m t : Nat) (hp : 5 ≤ p) (hd : d+2 ≤ p)
    (hm : d+1 ≤ m) (ht : p^t ≤ m) : d+1+t ≤ m := by
  by_cases hz : t=0
  · omega
  · have hh := power_linear p t (by omega) (by omega)
    omega

#print axioms dominance
#print axioms nonzero_differences
#print axioms literal_nonzero
#print axioms weighted_nonzero
#print axioms oscillatory_numerator_nonzero
#print axioms higher_prime_tail_gain
end MahlerNonzero141
