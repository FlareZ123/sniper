import Std

namespace Rank2NoPure76

-- t is the pure-b length truncated to 4, with 4 also denoting no pure b.
-- x_i counts one-a and y_i counts two-a words with exactly i b's.
-- A code with no pure-a word has x_0=y_0=0.
def bMass (t : Nat) : Int := if t=1 then 1250 else if t=2 then 500 else if t=3 then 200 else 0

def bFree (t s : Nat) : Int := if s<t then 1 else 0

-- A single Bernoulli-Kraft inequality at b-probability 2/5, scaled by 5^5.
-- The upper bounds are literal word counts binom(i+1,1) and binom(i+2,2).
theorem base (t : Nat) (x1 x2 x3 y1 y2 y3 : Int)
    (ht : 1 ≤ t ∧ t ≤ 4)
    (hx1 : 0 ≤ x1 ∧ x1 ≤ 2) (hx2 : 0 ≤ x2 ∧ x2 ≤ 3) (hx3 : 0 ≤ x3 ∧ x3 ≤ 4)
    (hy1 : 0 ≤ y1 ∧ y1 ≤ 3) (hy2 : 0 ≤ y2 ∧ y2 ≤ 6) (hy3 : 0 ≤ y3 ∧ y3 ≤ 10)
    (hK : bMass t + 750*x1+300*x2+120*x3+450*y1+180*y2+72*y3 ≤ 3125) :
    let u1 := 1+bFree t 1-x1
    let u2 := u1+bFree t 2-x2
    let u3 := u2+bFree t 3-x3
    let h1 := 3+u1-y1
    let h2 := 3*h1+u2-y2
    let h3 := 3*h2+u3-y3
    0 ≤ h1 ∧ 0 ≤ h2 ∧ 0 ≤ h3 ∧ 0 ≤ h1-1+y1 ∧ 0 ≤ h2-h1+y2 ∧ 0 ≤ h3-h2+y3 := by
  have hc : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases hc with h | h | h | h <;> subst t <;> simp [bMass, bFree] at * <;> omega

-- B(s)=sum_{k>=1} 2^-k (s+k+1)=s+3 bounds the future increments.
-- If the earliest bad tail is H_2 or H_1 at S>=4, their recent
-- difference is at most -1, so geometric stock must be <= S+2.
-- The initial H_2[0]=1 contradicts that bound.
theorem exp_bound (n : Nat) : n+7 ≤ 8*2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    omega

theorem stock_contradiction (S : Nat) (hs : 4 ≤ S) (stock : Nat)
    (hlo : 2^(S-1) ≤ stock) (hhi : stock ≤ S+2) : False := by
  have hb := exp_bound (S-4)
  have he : S-1=(S-4)+3 := by omega
  rw [he, Nat.pow_add, show (2:Nat)^3=8 by decide] at hlo
  rw [Nat.mul_comm] at hlo
  omega

#print axioms base
#print axioms stock_contradiction
end Rank2NoPure76
