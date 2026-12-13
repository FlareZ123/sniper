import Lean

-- Only arithmetic and selection-size bridges are formalized here.
theorem smoothingSizes (t k : Nat) (ht : 1 <= t) (hk : k <= 2*t-1) :
    k <= t-1 ∨ (t <= k ∧ k-t <= t-1) := by omega

theorem smoothingBudget (t r a b : Nat) (_ht : 1 <= t)
    (ha : t-1 <= a) (hb : r*(t-1) <= b) :
    t-1 <= a + r*t ∧ r*(t-1) <= b := by omega

theorem nearTriangleDeficit (p d n e f A B C : Nat)
    (hn : n+4+2*d = 3*p) (h1 : A+B+C = n+e+2*f)
    (ha : A+1 <= p) (hb : B+1 <= p) (hc : C+1 <= p) :
    e+2*f <= 1+2*d := by omega

theorem interiorOutliers (d e : Nat) (h : 2*e <= 1+2*d) : e <= d := by omega

theorem triangleD1NoOutlier (a b c : Nat) (ha : a <= b) (hb : b <= c)
    (h : a+b+c = 3) (hz : 1 <= b) :
    (a=0 ∧ b=1 ∧ c=2) ∨ (a=1 ∧ b=1 ∧ c=1) := by omega

theorem triangleD1OneOutlier (a b c : Nat) (ha : 1 <= a) (hab : a <= b)
    (hbc : b <= c) (h : a+b+c=4) : a=1 ∧ b=1 ∧ c=2 := by omega

theorem twoDominant (p q w : Nat) (hw : 2*q <= w+p)
    (hq : 4*p < 3*q+3) : 2*p+q < 2*w+3 := by omega

theorem sameSpanBudget (p d e M R m : Nat) (hM : M+5+d+e=3*p)
    (hR : R+M+7=4*p) (h : p-3+m <= R) (hp : 3 <= p) : m <= 1+d+e := by omega

theorem sameSpanCapacity (p d e M m : Nat) (hM : M+5+d+e=3*p)
    (h : M+2+m+3 <= 3*p) : m <= d+e := by omega

theorem deadCompensation (base b g dead loss : Int)
    (h : b-g-4*dead >= base-loss) (hl : loss <= dead) :
    b >= base+g+3*dead := by omega

#print axioms smoothingSizes
#print axioms smoothingBudget
#print axioms nearTriangleDeficit
#print axioms interiorOutliers
#print axioms triangleD1NoOutlier
#print axioms triangleD1OneOutlier
#print axioms twoDominant
#print axioms sameSpanBudget
#print axioms sameSpanCapacity
#print axioms deadCompensation
