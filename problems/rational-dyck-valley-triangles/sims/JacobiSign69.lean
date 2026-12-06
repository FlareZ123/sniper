import Std

/-! Independent kernel check of the integer-scaled sign-safe window and
    scalar constants. This is not a formalization of the analytic ODE. -/

theorem signSafeSmall (p k N X M : Int)
    (hN : 0 < N) (hk : 1 ≤ k) (hX : 0 < X)
    (hM0 : 0 ≤ M) (hM : M ≤ 8*N)
    (hx : X = 24*((p-k)*N)+16*N+M) :
    0 ≤ p-k ∧ p-k ≤ p-1 ∧
    24*((p-k)*N)+6*N < X ∧ X ≤ 24*((p-k)*N)+27*N ∧ M < 18*N := by
  have hn : 0 ≤ p-k := by
    by_cases hn : 0 ≤ p-k
    · exact hn
    · have hb : p-k ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hb (by omega : 0 ≤ N)
      omega
  omega

theorem signSafeLarge (p k N X M S : Int)
    (hN : 0 < N) (hk : 1 ≤ k) (hS : 3*N < S) (hSX : S ≤ X)
    (hM0 : 0 ≤ M) (hM : M ≤ 11*N)
    (hx : X = 24*((p-k)*N)+16*N+M) :
    0 ≤ p-k ∧ p-k ≤ p-1 ∧
    24*((p-k)*N)+6*N < X ∧ X ≤ 24*((p-k)*N)+27*N ∧ M < 18*N := by
  have hn : 0 ≤ p-k := by
    by_cases hn : 0 ≤ p-k
    · exact hn
    · have hb : p-k ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_right hb (by omega : 0 ≤ N)
      omega
  omega

theorem signParity (p k : Int) : (p-1+(p-k)) % 2 = (k-1) % 2 := by omega

theorem tailRatio (d : Nat) : 7*(d+15)^2 ≤ (d+14)^3 := by
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

theorem secantSqrt (d : Nat) : d+3 ≤ (d+2)^2 := by
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

def P : Rat := 49/48
def l : Rat := 1-5*P/12-P^2/144
def u : Rat := 1/2+P/12
def dl : Rat := 3*l/2-2*P*(1/3+P/48)
def du : Rat := 3*u/2-1+P/3

theorem soninConstants : 0 < dl ∧
    (17:Rat)/8 < (13/16)*8*l^2+2*dl^2 ∧
    8*u^2+(32/13)*dl^2 < (17/10)^2 ∧
    8*u^2+(32/13)*du^2 < (17/10)^2 := by decide +kernel

theorem sampleConstants :
    (277/160:Rat)^2 < 3 ∧
    (7/15:Rat)+5/(12*(157/50)^2) < 7/12 ∧
    (139/100:Rat)^2 < (17/8)/(1+3/(16*(157/50)^2)+3/40) ∧
    (7/6:Rat)^2 < (17/8)/(1+3/(157/50)^2+19/81) := by decide +kernel

theorem turnConstants :
    (17/10*8/5:Rat)^2 < 8 ∧
    (3/2*17/10:Rat)^6*(32/9) < (9/8)^6*512 ∧
    (2/5:Rat)*(2-(22/7)/2) > 1/6 := by decide +kernel

theorem frontierRatio : (51/35*99/35:Rat)*(19/100)/(1-19/100) < 1 := by decide +kernel

#print axioms signSafeSmall
#print axioms signSafeLarge
#print axioms signParity
#print axioms tailRatio
#print axioms secantSqrt
#print axioms soninConstants
#print axioms sampleConstants
#print axioms turnConstants
#print axioms frontierRatio
