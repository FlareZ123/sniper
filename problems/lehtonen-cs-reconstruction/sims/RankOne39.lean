import Lean

/- Arithmetic cores of two-versus-two-agent39.md. The group-permutation,
   packing and path arguments are analytic. -/

def vis4 (k m a b c : Nat) : Prop :=
  m>=k-1 ∧ a>=1 ∧ b>=1 ∧ c>=1 ∧ m+2*a>=2*(k-1) ∧ m+2*a+3*b>=3*(k-1)
def nonex (m a b c : Nat) : Prop :=
  a≠m+c ∧ b≠m ∧ c≠m

def okA (k m a b c : Nat) : Prop := vis4 k m a b c ∧ nonex m a b c ∧ m+a=b+c
def okB (k m a b c : Nat) : Prop := vis4 k m a b c ∧ nonex m a b c ∧ m+b=a+c

set_option maxHeartbeats 0 in
theorem anchorA (k m a b c : Nat) (hk:k>=8) (h:okA k m a b c) :
  okA (k-1) (m-1) a (b-1) c ∨
  okA (k-1) (m-1) a b (c-1) ∨
  okA (k-1) m (a-1) (b-1) c ∨
  okA (k-1) m (a-1) b (c-1) := by
  simp only [okA,vis4,nonex] at h
  by_cases hc : c>=2
  · by_cases ha : a>=2
    · by_cases hcm : c=m+1
      · by_cases ham : a=m ∨ a=2*m-1
        · left; simp only [okA,vis4,nonex]; omega
        · right; left; simp only [okA,vis4,nonex]; omega
      · right; right; right; simp only [okA,vis4,nonex]; omega
    · by_cases hc2 : c=2
      · left; simp only [okA,vis4,nonex]; omega
      · right; left; simp only [okA,vis4,nonex]; omega
  · by_cases ham : a=m
    · right; right; left; simp only [okA,vis4,nonex]; omega
    · left; simp only [okA,vis4,nonex]; omega

set_option maxHeartbeats 0 in
theorem anchorB (k m a b c : Nat) (hk:k>=8) (h:okB k m a b c) :
  okB (k-1) (m-1) (a-1) b c ∨
  okB (k-1) (m-1) a b (c-1) ∨
  okB (k-1) m (a-1) (b-1) c ∨
  okB (k-1) m a (b-1) (c-1) := by
  simp only [okB,vis4,nonex] at h
  by_cases hc : c>=2
  · by_cases hb : b=m-1
    · by_cases hx : c=m+1 ∨ 2*c=m
      · right; right; left; simp only [okB,vis4,nonex]; omega
      · right; right; right; simp only [okB,vis4,nonex]; omega
    · by_cases ha : a=m+c-2
      · by_cases hx : c=m-1
        · right; right; right; simp only [okB,vis4,nonex]; omega
        · left; simp only [okB,vis4,nonex]; omega
      · right; left; simp only [okB,vis4,nonex]; omega
  · by_cases hb : b=m-1
    · right; right; left; simp only [okB,vis4,nonex]; omega
    · left; simp only [okB,vis4,nonex]; omega

set_option maxHeartbeats 0 in
theorem tightAnchorB (k m a b c : Nat) (hk:k>=8) (h:okB k m a b c)
    (ht:m+2*a=2*(k-1) ∨ m+2*a=2*(k-1)+1) :
  okB (k-1) (m-1) a b (c-1) ∨
  okB (k-1) m (a-1) (b-1) c ∨
  okB (k-1) m a (b-1) (c-1) := by
  simp only [okB,vis4,nonex] at h
  by_cases hb : b=m-1
  · by_cases ha : a>=2
    · right; left; simp only [okB,vis4,nonex]; omega
    · right; right; simp only [okB,vis4,nonex]; omega
  · left; simp only [okB,vis4,nonex]; omega

theorem tightCapacityB (k m a b c : Nat) (hk:k>=8) (h:okB k m a b c)
    (ht:m+2*a=2*(k-1) ∨ m+2*a=2*(k-1)+1) :
    c>=3 ∧ b>=2 ∧ m+2*a+3*b+4*c>4*k ∧ (m+2*a=2*(k-1) → b>=3) := by
  simp only [okB,vis4,nonex] at *
  omega

theorem partialStarC (k m a b c : Nat) (hk:k>=7) (h:vis4 k m a b c)
    (heq:m+c=a+b) :
    let a0 := max 1 (max (m-b) ((2*(k-1)+1-m)/2))
    1<=a0 ∧ a0<=a ∧ a0<m ∧ m-a0<=b ∧ m+2*a0>=2*(k-1) := by
  simp only [vis4] at h
  dsimp
  omega

#print axioms anchorA
#print axioms anchorB
#print axioms tightAnchorB
#print axioms tightCapacityB
#print axioms partialStarC
