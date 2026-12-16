import Std

/-! Independent arithmetic bridge for the rank-two review. No external axioms. -/
namespace RankTwoReview4

theorem pow_linear (k : Nat) : 2^(k+4) >= 2*(k+5)+3 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show k+1+4 = (k+4)+1 by omega, Nat.pow_succ]
    omega

theorem pow_ge_succ (k : Nat) : k+1 <= 2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

/-- Weak biased Kraft, a first positive seed at e, and a first negative
    at S=e+t. Outside S<2e only nine windows remain. -/
theorem exceptional_windows (e t : Nat) (he : 1 <= e) (ht : 1 <= t)
    (far : e <= t) (stock : 1+2^(t-1) <= e+t+3) :
    (e=1 ∧ (e+t=2 ∨ e+t=3 ∨ e+t=4)) ∨
    (e=2 ∧ (e+t=4 ∨ e+t=5 ∨ e+t=6)) ∨
    (e=3 ∧ (e+t=6 ∨ e+t=7)) ∨ (e=4 ∧ e+t=8) := by
  have ht4 : t <= 4 := by
    by_cases h : t <= 4
    · exact h
    · have hk := pow_linear (t-5)
      have heq : t-5+4=t-1 := by omega
      rw [heq] at hk
      omega
  have hc : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases hc with h|h|h|h <;> subst t <;> simp at stock <;> omega

/-- The pure-b exponent must lie beyond the local kernel window. -/
theorem marker_after_window (t m q : Nat) (ht : 1 <= t)
    (h : 1+2^(t-1) <= m-q) : t < m := by
  have hp := pow_ge_succ (t-1)
  omega

/-- Direct fresh kernel check of the no-pure-a base at B=1,2,3.
    bMass and U0 indicators encode m=1,2,3 or m>=4/absent. -/
theorem no_pure_base (m : Nat) (hm : 1 <= m) (hm4 : m <= 4)
    (x1 x2 x3 y1 y2 y3 : Int)
    (hx1 : 0 <= x1 ∧ x1 <= 2) (hx2 : 0 <= x2 ∧ x2 <= 3)
    (hx3 : 0 <= x3 ∧ x3 <= 4) (hy1 : 0 <= y1 ∧ y1 <= 3)
    (hy2 : 0 <= y2 ∧ y2 <= 6) (hy3 : 0 <= y3 ∧ y3 <= 10)
    (kraft : (if m=1 then 1250 else if m=2 then 500 else if m=3 then 200 else 0)
        +750*x1+300*x2+120*x3+450*y1+180*y2+72*y3 <= 3125) :
    let u1 : Int := 1+(if 1<m then 1 else 0)-x1
    let u2 : Int := u1+(if 2<m then 1 else 0)-x2
    let u3 : Int := u2+(if 3<m then 1 else 0)-x3
    let h1 := 3+u1-y1
    let h2 := 3*h1+u2-y2
    let h3 := 3*h2+u3-y3
    0 <= h1 ∧ 0 <= h2 ∧ 0 <= h3 ∧
    0 <= h1-1+y1 ∧ 0 <= h2-h1+y2 ∧ 0 <= h3-h2+y3 := by
  have casesM : m=1 ∨ m=2 ∨ m=3 ∨ m=4 := by omega
  rcases casesM with h|h|h|h <;> subst m <;> simp at kraft ⊢ <;> omega

/-- At later degrees the no-pure-a unit seed pays more than the maximum
    possible future scaled tail. -/
theorem no_pure_stock (S : Nat) (hS : 4 <= S) : S+2 < 2^(S-1) := by
  have h : ∀ k : Nat, k+6 < 2^(k+3) := by
    intro k
    induction k with
    | zero => decide
    | succ k ih =>
      rw [show k+1+3=(k+3)+1 by omega,Nat.pow_succ]
      omega
  have hk := h (S-4)
  rw [show S-4+3=S-1 by omega] at hk
  omega

/-- Singleton-a compensation at the two exceptional small indices. -/
theorem singleton_small (u1 u2 : Int) (hu1 : 0 <= u1 ∧ u1 <= 1)
    (hu2 : 0 <= u2) :
    let c1 : Int := if u1=0 then 1 else 0
    let c2 : Int := if u1=1 ∧ u2=0 then 1 else 0
    0 <= -1+u1+c1 ∧ 0 <= u2-u1+c1+c2 := by
  by_cases h : u1=0
  · simp [h]; omega
  · have h1 : u1=1 := by omega
    by_cases h2 : u2=0 <;> simp [h1,h2] <;> omega

/-- Higher coefficient in the L*U convolution is at least -1. If no
    one-b rescue is available, the extra early positive term pays the loss. -/
theorem singleton_large (a b c extra : Int) (ha : 0 <= a)
    (hc : 0 <= c) (step : b <= a+1) (hextra : 0 <= extra) :
    -1 <= c-b+2*a+extra := by omega

theorem singleton_no_rescue (a b c extra : Int) (_ha : 0 <= a)
    (hc : 0 <= c) (step : b <= a+1) (pay : 1 <= a+extra) :
    0 <= c-b+2*a+extra := by omega

/-- Scalar bound used for the pure-aa geometric accounting. -/
def loss : Nat → Nat
  | 0 => 0
  | n+1 => loss n + (3^(n+1)-1)

def loss2 : Nat → Nat
  | 0 => 2
  | n+1 => loss2 n + (7*3^n-1)

theorem loss_bound (n : Nat) : 2*loss n <= 3^(n+1)-3 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [loss]
    have hp : 3^(n+1)>=1 := Nat.one_le_pow _ _ (by decide)
    rw [Nat.pow_succ 3 (n+1)]
    omega

theorem loss2_bound (n : Nat) : loss2 n <= 4*3^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [loss2,Nat.pow_succ]
    omega

end RankTwoReview4
#print axioms RankTwoReview4.exceptional_windows
#print axioms RankTwoReview4.marker_after_window
#print axioms RankTwoReview4.no_pure_base
#print axioms RankTwoReview4.no_pure_stock
#print axioms RankTwoReview4.singleton_small
#print axioms RankTwoReview4.singleton_large
#print axioms RankTwoReview4.singleton_no_rescue
#print axioms RankTwoReview4.loss_bound
#print axioms RankTwoReview4.loss2_bound
