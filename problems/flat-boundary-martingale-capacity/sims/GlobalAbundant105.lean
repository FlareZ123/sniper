import Std
namespace GlobalAbundant105

-- The coefficient comparison is just product monotonicity on nonnegative
-- factors.  The manuscript identifies the actual falling/rising products.
structure FactorPair where
  x : Rat
  y : Rat

def prodX : List FactorPair → Rat
  | [] => 1
  | a::l => a.x*prodX l

def prodY : List FactorPair → Rat
  | [] => 1
  | a::l => a.y*prodY l

theorem productComparison (l : List FactorPair)
    (h : ∀ a ∈ l, 0 ≤ a.x ∧ a.x ≤ a.y) :
    0 ≤ prodX l ∧ prodX l ≤ prodY l := by
  induction l with
  | nil => exact ⟨by decide, by decide⟩
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    have hy : 0 ≤ a.y := Rat.le_trans ha.1 ha.2
    have h1 := Rat.mul_le_mul_of_nonneg_right ha.2 ht.1
    have h2 := Rat.mul_le_mul_of_nonneg_left ht.2 hy
    exact ⟨Rat.mul_nonneg ha.1 ht.1, Rat.le_trans h1 h2⟩

-- A coefficientwise polynomial comparison, for any number of terms.
structure WeightedTerm where
  a : Rat
  b : Rat
  w : Rat

def sumA : List WeightedTerm → Rat
  | [] => 0
  | x::xs => x.a*x.w+sumA xs

def sumB : List WeightedTerm → Rat
  | [] => 0
  | x::xs => x.b*x.w+sumB xs

theorem coefficientComparison (l : List WeightedTerm)
    (h : ∀ x ∈ l, x.a ≤ x.b ∧ 0 ≤ x.w) : sumA l ≤ sumB l := by
  induction l with
  | nil => simp [sumA,sumB]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have h1 := Rat.mul_le_mul_of_nonneg_right hx.1 hx.2
    simp only [sumA,sumB]
    grind

-- Pointwise labeled recurrence after clearing the single positive u.
theorem labeledBalance (a0 k l u d s prev : Rat)
    (hn : a0*(k+l+1)=1)
    (hs : (l+1)*u*s=k*(1-u)*(1+prev)) :
    (l+1)*u*(a0*(1-u)-d*s)
      +(1-u)*(k*(a0+d)-(k*a0*(1-u)-k*d*prev))=u*(1-u) := by
  have h1 : a0*(k+l+1)*u*(1-u)=u*(1-u) := by rw [hn]; grind
  have h2 : (l+1)*u*s*d=k*(1-u)*(1+prev)*d := by rw [hs]
  grind

-- The low-side slack bound, using exactly the three cross-multiplied
-- inequalities in the manuscript.  No finite list of dimensions is used.
theorem lowSlack (k n rho s d ds a : Rat)
    (hk : 0 < k) (hr : 0 < rho) ( _hr1 : rho ≤ 1)
    (hs : 0 ≤ s) (hd : 0 ≤ d)
    (hsub : k*ds ≤ n*d)
    (hpoly : n*rho*s ≤ k*(1-rho))
    (hcap : d*(1-rho) ≤ a*rho) : ds*s ≤ a := by
  have hrs := Rat.mul_nonneg (Rat.le_of_lt hr) hs
  have h1 := Rat.mul_le_mul_of_nonneg_right hsub hrs
  have h2 := Rat.mul_le_mul_of_nonneg_left hpoly hd
  have h3 := Rat.mul_le_mul_of_nonneg_left hcap (Rat.le_of_lt hk)
  have he : k*rho*(ds*s) ≤ k*rho*a := by
    have h1' : k*rho*(ds*s) ≤ d*(n*rho*s) := by grind
    have h2' : d*(n*rho*s) ≤ k*(d*(1-rho)) := by grind
    have h3' : k*(d*(1-rho)) ≤ k*rho*a := by grind
    exact Rat.le_trans h1' (Rat.le_trans h2' h3')
  have hp := Rat.mul_pos hk hr
  by_cases hh : ds*s ≤ a
  · exact hh
  · have ht : a < ds*s := by grind
    have ht' := Rat.mul_lt_mul_of_pos_left ht hp
    grind

-- Tail endpoint feasibility from the strong regression-slope bound.
theorem slopeSlack (k n kap a ds b L : Rat)
    (hk : 0 < k) (_hn : 0 < n) (_hkap : 0 < kap)
    (ha : 0 ≤ a) (hL : 0 ≤ L) (hb : 1 ≤ b)
    (hsub : k*ds ≤ n*a*kap)
    (hreg : n*kap*b*L ≤ k) : ds*L*b ≤ a := by
  have hbL := Rat.mul_nonneg (Rat.le_trans (by decide : (0:Rat) ≤ 1) hb) hL
  have h1 := Rat.mul_le_mul_of_nonneg_right hsub hbL
  have h2 := Rat.mul_le_mul_of_nonneg_left hreg ha
  have he : k*(ds*L*b) ≤ k*a := by
    have h1' : k*(ds*L*b) ≤ a*(n*kap*b*L) := by grind
    have h2' : a*(n*kap*b*L) ≤ k*a := by grind
    exact Rat.le_trans h1' h2'
  by_cases hh : ds*L*b ≤ a
  · exact hh
  · have ht : a < ds*L*b := by grind
    have ht' := Rat.mul_lt_mul_of_pos_left ht hk
    grind

theorem tailMonotone (a ds L b : Rat)
    (hds : 0 ≤ ds) (hL : 0 ≤ L) (hb : 1 ≤ b)
    (h : ds*L*b ≤ a) : -a+ds*L ≤ 0 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hb (Rat.mul_nonneg hds hL)
  grind

-- Endpoint signs suffice for all convex combinations of endpoints.
theorem affineRange (z0 z1 a u : Rat)
    (h0 : 0 ≤ z1) (h1 : z1 ≤ z0) (h2 : z0 ≤ a)
    (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    0 ≤ (1-u)*z0+u*z1 ∧ (1-u)*z0+u*z1 ≤ a := by
  have hzu := Rat.le_trans h0 h1
  have hnon : 0 ≤ 1-u := by grind
  have hA := Rat.mul_nonneg hnon hzu
  have hB := Rat.mul_nonneg hu h0
  have hC := Rat.mul_le_mul_of_nonneg_left h2 hnon
  have hD := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h1 h2) hu
  grind

#print axioms productComparison
#print axioms coefficientComparison
#print axioms labeledBalance
#print axioms lowSlack
#print axioms slopeSlack
#print axioms tailMonotone
#print axioms affineRange
end GlobalAbundant105
