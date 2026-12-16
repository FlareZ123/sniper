import Std
namespace MinPlusBoundary29

-- A selected cut is partitioned into positive and zero child subcuts.
def positives : List (Nat × Nat) → Nat
  | [] => 0
  | (p,_)::xs => p+positives xs
def massLeaves : List (Nat × Nat) → Nat
  | [] => 0
  | (_,l)::xs => l+massLeaves xs

theorem aggregateCut (xs : List (Nat × Nat)) (C M : Nat)
    (h : ∀ x ∈ xs, x.2 ≤ C*x.1+M) :
    massLeaves xs ≤ C*positives xs+M*xs.length := by
  induction xs with
  | nil => simp [massLeaves,positives]
  | cons x xs ih =>
    rcases x with ⟨p,l⟩
    have h1 := h (p,l) (by simp)
    change l ≤ C*p+M at h1
    have h2 := ih (fun y hy => h y (by simp [hy]))
    simp only [massLeaves,positives,List.length_cons,Nat.mul_add,Nat.mul_one]
    omega

-- Each positive child has bound C times its positive leaves; a zero
-- child costs at most M. There are at most d children, and P>=1.
theorem positiveCutStep (xs : List (Nat × Nat)) (C M d : Nat)
    (h : ∀ x ∈ xs, x.2 ≤ C*x.1+M)
    (hd : xs.length ≤ d) (hp : 0 < positives xs) :
    massLeaves xs ≤ (C+d*M)*positives xs := by
  have h1 := aggregateCut xs C M h
  have h2 := Nat.mul_le_mul_left M hd
  have h3 := Nat.mul_le_mul_left (d*M) (show 1 ≤ positives xs by omega)
  rw [Nat.mul_one] at h3
  rw [Nat.add_mul]
  have he : M*d=d*M := Nat.mul_comm M d
  omega

theorem depthCutStep (xs : List (Nat × Nat)) (d n M : Nat)
    (h : ∀ x ∈ xs, x.2 ≤ (1+d*n*M)*x.1+M)
    (hd : xs.length ≤ d) (hp : 0 < positives xs) :
    massLeaves xs ≤ (1+d*(n+1)*M)*positives xs := by
  have hh := positiveCutStep xs (1+d*n*M) M d h hd hp
  have he : 1+d*n*M+d*M=1+d*(n+1)*M := by
    simp [Nat.mul_add,Nat.add_mul,Nat.add_assoc]
  rw [he] at hh
  exact hh

-- Uniform small-MGF estimate for a unary-or-SUM branching recursion.
theorem powLeTwo (x : Rat) (h0 : 0 ≤ x) (h2 : x ≤ 2) (n : Nat) :
    x^n ≤ (2 : Rat)^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h := Rat.mul_le_mul_of_nonneg_right ih h0
    have ht : 0 ≤ (2 : Rat)^n := Rat.pow_nonneg (by decide)
    have hh := Rat.mul_le_mul_of_nonneg_left h2 ht
    rw [Rat.pow_succ,Rat.pow_succ]
    exact Rat.le_trans h hh

theorem powTwoGeOne (n : Nat) : 1 ≤ (2 : Rat)^n := by
  induction n with
  | zero => simp
  | succ k hk =>
    rw [Rat.pow_succ]
    have hK := Rat.mul_le_mul_of_nonneg_right hk (show (0 : Rat) ≤ 2 by decide)
    grind

theorem powerGap (x : Rat) (h1 : 1 ≤ x) (h2 : x ≤ 2) (n : Nat) :
    x^n-1 ≤ ((n : Rat)*(2 : Rat)^n)*(x-1) := by
  induction n with
  | zero => simp <;> grind
  | succ n ih =>
    have h0 : 0 ≤ x := by grind
    have hx : 0 ≤ x-1 := by grind
    have h := Rat.mul_le_mul_of_nonneg_right ih h0
    have hN : 0 ≤ (n : Rat) := by grind
    have hP : 0 ≤ (2 : Rat)^n := Rat.pow_nonneg (by decide)
    have hA := Rat.mul_nonneg hN hP
    have hAX := Rat.mul_nonneg hA hx
    have hX := Rat.mul_le_mul_of_nonneg_left h2 hAX
    have hPow := powTwoGeOne n
    have hB := Rat.mul_le_mul_of_nonneg_right hPow hx
    rw [Rat.pow_succ,Rat.pow_succ]
    change x^n*x-1 ≤ (((n+1 : Nat) : Rat)*((2 : Rat)^n*2))*(x-1)
    simp only [Rat.natCast_add,Rat.natCast_ofNat]
    grind

theorem unarySumMgf (a x : Rat) (ha : 0 ≤ a) (h1 : 1 ≤ x) (h2 : x ≤ 2) (d : Nat) :
    a*x^d+(1-a)*x-1 ≤ (1+a*(d : Rat)*(2 : Rat)^d)*(x-1) := by
  have hp := powerGap x h1 h2 d
  have h := Rat.mul_le_mul_of_nonneg_left hp ha
  have hx : 0 ≤ x-1 := by grind
  have hh := Rat.mul_nonneg ha hx
  grind

-- The coefficient of the Bernoulli positivity map at the lower threshold.
theorem gapFactor (r : Rat) (hr : 0 ≤ r) (h1 : r ≤ 1) (d : Nat) :
    r^(d+2) ≤ r*r := by
  have hpow : r^d ≤ 1 := by
    induction d with
    | zero => simp
    | succ k ih =>
      rw [Rat.pow_succ]
      have hh := Rat.mul_le_mul_of_nonneg_right ih hr
      grind
  have hs := Rat.mul_nonneg hr hr
  have h := Rat.mul_le_mul_of_nonneg_right hpow hs
  rw [Rat.pow_succ,Rat.pow_succ]
  grind

-- The exact identity behind the reciprocal logistic summation.
theorem reciprocalRemainder (A B r e : Rat) (hA : A ≠ 0) (hr : r ≠ 0)
    (_hD : A-B*r+e*r*r ≠ 0) :
    (A*r-B*r*r+e*r*r*r)*(1/(A*r)+B/(A*A)) - 1
    = r*r*(e/A-B*B/(A*A)+B*e*r/(A*A)) := by
  have hAr : A*r ≠ 0 := by
    intro h
    have hz : A=0 ∨ r=0 := by grind
    grind
  have hAA : A*A ≠ 0 := by grind
  grind

-- Polynomial positive/negative Riccati equilibrium comparisons.
theorem attractionGap (b w r : Rat) (_hb : 0 < b) (_hw : 0 ≤ w) (_hr : 0 ≤ r) :
    b*r*r-b*w*w = b*(r-w)*(r+w) := by grind

theorem meanFactor (theta M I : Rat) (hI : I ≠ 0) (_hM : M ≠ 0) (b : Rat) (hb : b ≠ 0) :
    (theta/(b*I))*(b*M*I)=theta*M := by grind

#print axioms aggregateCut
#print axioms positiveCutStep
#print axioms depthCutStep
#print axioms powLeTwo
#print axioms powerGap
#print axioms unarySumMgf
#print axioms gapFactor
#print axioms reciprocalRemainder
#print axioms attractionGap
#print axioms meanFactor
end MinPlusBoundary29
