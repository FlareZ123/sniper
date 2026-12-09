import Std

/-! The exact algebraic terminal recurrence from the marked-right attachment
transfer for the remaining MAK law. The variable q is arbitrary rational,
except q=1; this suffices to identify the finite generating polynomials.
The combinatorial slot-history and reciprocal-product translation are proved
in the accompanying manuscript, not asserted as Lean theorems here. -/
namespace MarkedTerminal32

def qi (q : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => qi q n + q^n

def pf (q : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => qi q (n+1) * pf q n

theorem qi_tel (q : Rat) (n : Nat) : (1-q)*qi q n = 1-q^n := by
  induction n with
  | zero => simp [qi, Rat.pow_zero, Rat.mul_zero, Rat.sub_self]
  | succ n ih =>
    rw [qi, Rat.pow_succ]
    grind

def op (q : Rat) (i : Nat) (f : Rat → Rat) (x : Rat) : Rat :=
  ((1-q^i*x)*f x-(1-q*x)*f (q*x))/(1-q)

def F (q : Rat) : Nat → Rat → Rat
  | 0 => fun _ => 0
  | n+1 => fun x => op q (n+1) (F q n) x + q^(n+1)*pf q n*(qi q (n+1)-q*qi q n*x)

def G (q : Rat) : Nat → Rat → Rat
  | 0 => fun _ => -1
  | n+1 => fun x => op q (n+1) (G q n) x + x*F q (n+1) x - (q^(n+1))^2*pf q (n+1)*x

def C (q : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => qi q (n+1)*C q n+(q^(n+1))^2*pf q (n+1)

theorem op_clear (q : Rat) (hq : q ≠ 1) (i : Nat) (f : Rat → Rat) (x : Rat) :
    (1-q)*op q i f x = (1-q^i*x)*f x-(1-q*x)*f (q*x) := by
  have hn : (1-q : Rat) ≠ 0 := by grind
  unfold op
  rw [Rat.mul_comm (1-q), Rat.div_mul_cancel hn]

theorem F_clear (q : Rat) (hq : q ≠ 1) (n : Nat) (x : Rat) :
    (1-q)*F q (n+1) x =
      (1-q^(n+1)*x)*F q n x-(1-q*x)*F q n (q*x) +
        (1-q)*q^(n+1)*pf q n*(qi q (n+1)-q*qi q n*x) := by
  rw [F]
  have h := op_clear q hq (n+1) (F q n) x
  grind

theorem G_clear (q : Rat) (hq : q ≠ 1) (n : Nat) (x : Rat) :
    (1-q)*G q (n+1) x =
      (1-q^(n+1)*x)*G q n x-(1-q*x)*G q n (q*x) +
        (1-q)*(x*F q (n+1) x-(q^(n+1))^2*pf q (n+1)*x) := by
  rw [G]
  have h := op_clear q hq (n+1) (G q n) x
  grind

theorem F_one (q : Rat) (hq : q ≠ 1) (x : Rat) : F q 1 x = q := by
  have h := F_clear q hq 0 x
  have h0 : F q 0 x = 0 := rfl
  have h1 : F q 0 (q*x) = 0 := rfl
  rw [h0,h1] at h
  simp [pf, qi, Rat.pow_zero, Rat.pow_succ, Rat.mul_one, Rat.one_mul,
    Rat.mul_zero, Rat.zero_mul, Rat.add_zero, Rat.zero_add] at h
  grind

theorem G_one (q : Rat) (hq : q ≠ 1) (x : Rat) : G q 1 x = q*(1-q)*x := by
  have h := G_clear q hq 0 x
  have h0 : G q 0 x = -1 := rfl
  have h1 : G q 0 (q*x) = -1 := rfl
  rw [h0,h1,F_one q hq] at h
  simp [pf, qi, Rat.pow_zero, Rat.pow_succ, Rat.mul_one, Rat.one_mul,
    Rat.add_zero, Rat.zero_add] at h
  grind

theorem bridge_step (q t p s r x a b : Rat)
    (hs : (1-q)*s=1-t) (hr : r=s+t) :
    ((1-q*t*x)*(a+t*p)-(1-q*x)*(b+t*p) +
          (1-q)*q*t*p*(r-q*s*x)) -
      ((1-t*(q*x))*a-(1-q*(q*x))*b +
          (1-q)*((q*x)*(b+t*p)-t^2*p*(q*x)))
      = (1-q)*(q*t)*(r*p) := by
  grind

theorem bridge (q : Rat) (hq : q ≠ 1) (n : Nat) (x : Rat) :
    F q (n+2) x = G q (n+1) (q*x)+q^(n+2)*pf q (n+2) := by
  induction n generalizing x with
  | zero =>
    have hf := F_clear q hq 1 x
    rw [F_one q hq, F_one q hq] at hf
    rw [G_one q hq]
    simp [qi, pf, Rat.pow_zero, Rat.pow_succ, Rat.mul_one, Rat.one_mul,
      Rat.mul_zero, Rat.zero_mul, Rat.add_zero, Rat.zero_add] at hf ⊢
    grind
  | succ n ih =>
    have hf := F_clear q hq (n+2) x
    have hg := G_clear q hq (n+1) (q*x)
    rw [ih x, ih (q*x)] at hf
    rw [ih (q*x)] at hg
    have ht := qi_tel q (n+2)
    have hr : qi q (n+3) = qi q (n+2)+q^(n+2) := rfl
    have hb := bridge_step q (q^(n+2)) (pf q (n+2)) (qi q (n+2))
      (qi q (n+3)) x (G q (n+1) (q*x)) (G q (n+1) (q*(q*x))) ht hr
    rw [Rat.pow_succ q (n+2)] at hf ⊢
    have hp : pf q (n+3) = qi q (n+3)*pf q (n+2) := rfl
    rw [hp]
    grind

theorem terminal (q : Rat) (hq : q ≠ 1) (n : Nat) :
    C q (n+1) + G q (n+1) 1 = pf q (n+2) := by
  induction n with
  | zero =>
    rw [G_one q hq]
    simp [C, pf, qi, Rat.pow_zero, Rat.pow_succ, Rat.mul_one, Rat.one_mul,
      Rat.zero_add]
    grind
  | succ k ih =>
    have hg := G_clear q hq (k+1) 1
    rw [bridge q hq k 1] at hg
    rw [Rat.mul_one q, Rat.mul_one (q^(k+2)), Rat.one_mul] at hg
    have ht := qi_tel q (k+2)
    have hi : qi q (k+3) = qi q (k+2)+q^(k+2) := rfl
    have hp : pf q (k+3) = qi q (k+3)*pf q (k+2) := rfl
    rw [C, hp]
    grind

#print axioms qi_tel
#print axioms op_clear
#print axioms F_clear
#print axioms G_clear
#print axioms F_one
#print axioms G_one
#print axioms bridge_step
#print axioms bridge
#print axioms terminal
end MarkedTerminal32
