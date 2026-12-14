import Std

/- Arithmetic component of the two-deletion argument. The geometric enumeration
   and incidence identities are justified in the accompanying manuscript, not
   asserted to be formalized here. -/

theorem oneLowBound (m lo hi total k : Nat)
    (hm : 1 ≤ m) (hlo : lo ≤ hi) (hk : k ≤ 1)
    (ht : k * lo + (m-k)*hi ≤ total) :
    lo + (m-1)*hi ≤ total := by
  have h : k = 0 ∨ k = 1 := by omega
  cases h with
  | inl h =>
    subst k
    have he : m = (m-1)+1 := by omega
    have hmul : m*hi = (m-1)*hi + hi := by
      calc
        m*hi = ((m-1)+1)*hi := congrArg (fun x : Nat => x*hi) he
        _ = (m-1)*hi + hi := by simp [Nat.add_mul]
    simp only [Nat.zero_mul, Nat.sub_zero, Nat.zero_add] at ht
    omega
  | inr h =>
    subst k
    simpa using ht

theorem twoLow (m lo hi total k : Nat)
    (hm : 1 ≤ m) (hlo : lo ≤ hi)
    (ht : k * lo + (m-k)*hi ≤ total)
    (hs : total < lo + (m-1)*hi) : 2 ≤ k := by
  by_cases hk : k ≤ 1
  · have hb := oneLowBound m lo hi total k hm hlo hk ht
    omega
  · omega

theorem initialCuts :
    4*31 < 8*16 ∧ 3*15 < 7*7 ∧ 2*6 < 6*3 ∧ 2 < 5 := by decide

theorem slackCuts :
    3*2700 < 344+9*864 ∧ 4*7150 < 1440+10*2720 ∧
    5*16870 < 5600+11*7160 ∧ 6*36344 < 15568+12*16884 ∧
    7*72648 < 35504+13*36400 := by decide

theorem nextResidues :
    2700+20=2720 ∧ 7150+10=7160 ∧ 16870+14=16884 ∧
    36344+56=36400 ∧ 72648+120=72768 := by decide

#print axioms oneLowBound
#print axioms twoLow
#print axioms initialCuts
#print axioms slackCuts
#print axioms nextResidues
