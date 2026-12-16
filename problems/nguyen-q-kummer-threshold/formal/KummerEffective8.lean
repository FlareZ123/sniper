import Std
namespace KummerEffective8

-- Exact exponent shifts for the bilateral and resonant factorizations.
theorem bilateralExponent (n m : Int) :
    n*(n+1)+m*(m+1)+2*n*m = (n+m)*(n+m+1) := by grind

theorem annularExponent (k : Int) :
    k*(k-1)+k+(2*k+1) = (k+1)^2 := by grind

theorem normalizationExponent (k j : Int) :
    (k+j)*(k+j+1)-2*k*(k+j)+k*(k-1) = j*(j+1) := by grind

-- No division by a^n+b: the normalized coefficients are obtained by
-- multiplying product tails that satisfy this literal adjacent relation.
theorem normalizedRec (aPow qPow b cNext cPrev : Rat)
    (h : aPow*qPow=1) (ht : cPrev=(1+b*qPow)*cNext) :
    (aPow+b)*(qPow*cNext)=cPrev := by grind

-- A finite product bound which passes to convergent infinite products.
theorem sumNonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem lowerProduct (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    1-xs.sum ≤ (xs.map (fun x => 1-x)).prod := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 := fun y hy => h y (by simp [hy])
    have hs := sumNonneg xs (fun y hy => (ht y hy).1)
    have h1 : 0 ≤ 1-x := by grind
    have hm := Rat.mul_le_mul_of_nonneg_left (ih ht) h1
    have hc := Rat.mul_nonneg hx.1 hs
    simp only [List.sum_cons,List.map_cons,List.prod_cons]
    grind

theorem plusProductNonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ (xs.map (fun x => 1+x)).prod := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hp : 0 ≤ 1+x := by grind
    simp only [List.map_cons,List.prod_cons]
    exact Rat.mul_nonneg hp ht

theorem upperProductScaled (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    (1-xs.sum)*(xs.map (fun x => 1+x)).prod ≤ 1 := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (by simp [hy])
    have hs := sumNonneg xs ht
    have hp := plusProductNonneg xs ht
    have hc := Rat.mul_nonneg hx hs
    have hh := Rat.mul_nonneg hx hx
    have hstep : (1-(x+xs.sum))*(1+x) ≤ 1-xs.sum := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right hstep hp
    have hi := ih ht
    simp only [List.sum_cons,List.map_cons,List.prod_cons]
    grind

theorem upperProductTwo (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hs : xs.sum ≤ 1/2) : (xs.map (fun x => 1+x)).prod ≤ 2 := by
  have hp := plusProductNonneg xs h
  have hu := upperProductScaled xs h
  have hb : (1:Rat)/2 ≤ 1-xs.sum := by grind
  have hm := Rat.mul_le_mul_of_nonneg_right hb hp
  grind

def geom (r : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => geom r n + r^n

theorem geomIdentity (r : Rat) (n : Nat) : (1-r)*geom r n=1-r^n := by
  induction n with
  | zero => simp [geom,Rat.pow_zero] <;> grind
  | succ n ih => rw [geom,Rat.pow_succ]; grind

-- Algebra behind the Cauchy tail, avoiding division by a vanishing factor.
theorem tailMajorant (r t : Rat) (n : Nat) (hr : 0 ≤ r) (ht : 0 ≤ t)
    (_h : r ≤ 1) : 0 ≤ t * r^n := Rat.mul_nonneg ht (Rat.pow_nonneg hr)

theorem bernoulli (x : Rat) (n : Nat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    1-(n:Rat)*x ≤ (1-x)^n := by
  induction n with
  | zero => simp [Rat.pow_zero] <;> grind
  | succ n ih =>
    have hp : 0 ≤ 1-x := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right ih hp
    have hn : (0:Rat) ≤ (n:Rat) := by exact Rat.natCast_nonneg
    have hc := Rat.mul_nonneg hn (Rat.mul_nonneg h0 h0)
    rw [Rat.pow_succ]
    grind

#print axioms bilateralExponent
#print axioms annularExponent
#print axioms normalizationExponent
#print axioms normalizedRec
#print axioms lowerProduct
#print axioms upperProductScaled
#print axioms upperProductTwo
#print axioms geomIdentity
#print axioms bernoulli
end KummerEffective8
