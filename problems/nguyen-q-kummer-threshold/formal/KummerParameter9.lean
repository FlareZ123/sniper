import Std
namespace KummerParameter9

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n+1

theorem triAdd (n m : Nat) : tri (n+m) = tri n + tri m + n*m := by
  induction m with
  | zero => simp [tri]
  | succ m ih =>
    rw [Nat.add_succ, tri, tri, ih, Nat.mul_succ]
    omega

theorem triDouble (n : Nat) : 2*tri n = n*(n+1) := by
  induction n with
  | zero => simp [tri]
  | succ n ih =>
    rw [tri, Nat.mul_add, Nat.mul_add, ih]
    simp [Nat.add_mul, Nat.mul_add]
    omega

theorem lowExponent (n m : Nat) :
    tri (n+m)+tri n = tri m+(n+m+1)*n := by
  rw [triAdd, Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.mul_comm m n]
  have h := triDouble n
  rw [Nat.mul_add, Nat.mul_one] at h
  omega

theorem highExponent (s m : Nat) :
    tri s+tri (s+1+m) = (s+1)*(s+1+m)+tri m := by
  rw [triAdd (s+1) m, tri, Nat.mul_add]
  have h := triDouble s
  rw [Nat.mul_add, Nat.mul_one] at h
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem powAdd (a : Rat) (n m : Nat) : a^(n+m) = a^n*a^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih, Rat.mul_assoc]

theorem powMul (a : Rat) (n m : Nat) : a^(n*m) = (a^n)^m := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.mul_succ, powAdd, ih, Rat.pow_succ]

theorem mulPow (a b : Rat) (n : Nat) : (a*b)^n = a^n*b^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, ih]; grind

theorem powNonzero (a : Rat) (ha : a ≠ 0) (n : Nat) : a^n ≠ 0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ]; intro h; exact (Rat.mul_eq_zero.mp h).elim ih ha

-- The three factors describe the same finite product after clearing
-- powers of q or w, respectively. All indices start at one.
def negProd (q w : Rat) : Nat → Rat
  | 0 => 1
  | m+1 => negProd q w m * (1+w/q^(m+1))
def polyProd (q w : Rat) : Nat → Rat
  | 0 => 1
  | m+1 => polyProd q w m * (q^(m+1)+w)
def posProd (q w : Rat) : Nat → Rat
  | 0 => 1
  | m+1 => posProd q w m * (1+q^(m+1)/w)

theorem negScale (q w : Rat) (hq : q ≠ 0) (m : Nat) :
    q^tri m * negProd q w m = polyProd q w m := by
  induction m with
  | zero => simp [tri, negProd, polyProd]
  | succ m ih =>
    rw [tri, negProd, polyProd, powAdd, powAdd]
    have hp : q^(m+1) ≠ 0 := by
      exact powNonzero q hq (m+1)
    have hc : (w / q^(m+1))*q^(m+1) = w := Rat.div_mul_cancel hp
    have he : q^m*q = q^(m+1) := by rw [Rat.pow_succ]
    grind

theorem posScale (q w : Rat) (hw : w ≠ 0) (m : Nat) :
    w^m * posProd q w m = polyProd q w m := by
  induction m with
  | zero => simp [posProd, polyProd]
  | succ m ih =>
    rw [posProd, polyProd, Rat.pow_succ]
    have hc : (q^(m+1)/w)*w = q^(m+1) := Rat.div_mul_cancel hw
    grind

-- Exact low term after the scale change y=q^k*z, k=n+m+1.
-- The power w^m corresponds to the m negative-index factors.
theorem lowTerm (q w z y : Rat) (n m : Nat) (hq : q ≠ 0) (hw : w ≠ 0)
    (hy : y = q^(n+m+1)*z) :
    q^tri (n+m) * q^tri n * z^n * negProd q w m =
      y^n * w^m * posProd q w m := by
  have he := lowExponent n m
  have hs : q^tri (n+m) * q^tri n = q^tri m * (q^(n+m+1))^n := by
    rw [← powAdd, he, powAdd, powMul]
  have hy' : y^n = (q^(n+m+1))^n * z^n := by rw [hy, mulPow]
  have hn := negScale q w hq m
  have hp := posScale q w hw m
  grind

-- Exact high term (n=k+m) after scaling. This is the y^k G(w,y)
-- contribution, not merely its asymptotic leading term.
theorem highTerm (q z y : Rat) (s m : Nat)
    (hy : y = q^(s+1)*z) :
    q^tri s * q^tri (s+1+m) * z^(s+1+m) =
      y^(s+1) * q^tri m * y^m := by
  have he := highExponent s m
  have hs : q^tri s * q^tri (s+1+m) = (q^(s+1))^(s+1+m) * q^tri m := by
    rw [← powAdd, he, powAdd, powMul]
  have hy' : y^(s+1+m) = (q^(s+1))^(s+1+m)*z^(s+1+m) := by rw [hy, mulPow]
  have hy'' : y^(s+1+m) = y^(s+1)*y^m := powAdd y (s+1) m
  grind

#print axioms triAdd
#print axioms triDouble
#print axioms lowExponent
#print axioms highExponent
#print axioms powAdd
#print axioms powMul
#print axioms mulPow
#print axioms powNonzero
#print axioms negScale
#print axioms posScale
#print axioms lowTerm
#print axioms highTerm
end KummerParameter9
