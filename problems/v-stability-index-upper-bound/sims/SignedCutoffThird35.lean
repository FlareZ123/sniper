import Std
set_option maxHeartbeats 0

/-- Integer offsets left by A75's compactness, lattice rigidity and unit repair,
    at distance b=2 from the old universal bound. -/
theorem third_signed_profiles
    (s t H L e f p q ep eq : Int)
    (hs : 0 ≤ s ∧ s ≤ 2) (ht : 1 ≤ t)
    (hH : 1 ≤ H) (hL : 1 ≤ L)
    (hef : e ≥ f) (hpsum : 0 ≤ p ∧ 0 ≤ q ∧ 1 ≤ p+q)
    (hp : p ≤ 2*t) (hq : q ≤ 2*t) (hpq : p+q ≤ 2*t+2)
    (hep : 0 ≤ ep ∧ ep ≤ L-1) (heq : 0 ≤ eq ∧ eq ≤ H-1)
    (hrp : p > 0 → eq ≥ 1) (hrq : q > 0 → ep ≥ 1)
    (hsum : e+f = t+H+L-s-3)
    (hpeq : p = t+H+f-2+ep) (hqeq : q = t+L+e-2+eq)
    (hbudget : t+2*(H+L) ≤ s+9) :
    (s=1 ∧ t=1 ∧ H=1 ∧ L=2 ∧ e=1 ∧ f= -1 ∧ p=0 ∧ q=2 ∧ ep=1 ∧ eq=0) ∨
    (s=2 ∧ t=1 ∧ H=1 ∧ L=2 ∧ e=0 ∧ f= -1 ∧ p=0 ∧ q=1 ∧ ep=1 ∧ eq=0) ∨
    (s=2 ∧ t=1 ∧ H=2 ∧ L=2 ∧ e=0 ∧ f=0 ∧ p=2 ∧ q=2 ∧ ep=1 ∧ eq=1) ∨
    (s=2 ∧ t=2 ∧ H=1 ∧ L=2 ∧ e=2 ∧ f= -2 ∧ p=0 ∧ q=4 ∧ ep=1 ∧ eq=0) := by
  have htotal : p+q = 3*t+2*(H+L)-s-7+ep+eq := by omega
  by_cases hp0 : p=0
  · have hqpos : q>0 := by omega
    have hepp := hrq hqpos
    have hh : H=1 ∧ L=2 := by omega
    have hep1 : ep=1 := by omega
    have heq0 : eq=0 := by omega
    have hst : (s=1 ∧ t=1) ∨ (s=2 ∧ t=1) ∨ (s=2 ∧ t=2) := by omega
    rcases hst with h | h | h
    · left; omega
    · right; left; omega
    · right; right; right; omega
  · have hppos : p>0 := by omega
    have heqq := hrp hppos
    by_cases hq0 : q=0
    · have hh : H=2 ∧ L=1 := by omega
      have heq1 : eq=1 := by omega
      have hep0 : ep=0 := by omega
      omega
    · have hqpos : q>0 := by omega
      have hepp := hrq hqpos
      have hh : H=2 ∧ L=2 := by omega
      have hep1 : ep=1 := by omega
      have heq1 : eq=1 := by omega
      right; right; left; omega

#print axioms third_signed_profiles
