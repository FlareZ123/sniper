import Std

namespace Markov120

/-- A finite list of probability-weighted scalar scores. -/
abbrev Law := List (Rat × Rat)

def mass : Law → Rat
  | [] => 0
  | (p, _) :: xs => p + mass xs

def mean : Law → Rat
  | [] => 0
  | (p, s) :: xs => p*s + mean xs

def energy : Law → Rat
  | [] => 0
  | (p, s) :: xs => p*s*s + energy xs

def shift (p s : Rat) (l : Law) : Law := l.map fun (q,t) => (p*q,s+t)

def tensor (a : Law) (b : Law) : Law := a.flatMap fun (p,s) => shift p s b

theorem mass_append (a b : Law) : mass (a++b) = mass a + mass b := by
  induction a with
  | nil => simp [mass] <;> grind
  | cons x xs ih => obtain ⟨p,s⟩ := x; simp [mass,ih]; grind

theorem mean_append (a b : Law) : mean (a++b) = mean a + mean b := by
  induction a with
  | nil => simp [mean] <;> grind
  | cons x xs ih => obtain ⟨p,s⟩ := x; simp [mean,ih]; grind

theorem energy_append (a b : Law) : energy (a++b) = energy a + energy b := by
  induction a with
  | nil => simp [energy] <;> grind
  | cons x xs ih => obtain ⟨p,s⟩ := x; simp [energy,ih]; grind

theorem mass_shift (p s : Rat) (a : Law) : mass (shift p s a) = p * mass a := by
  induction a with
  | nil => simp [shift,mass] <;> grind
  | cons x xs ih => obtain ⟨q,t⟩ := x; simp [shift,mass] at *; grind

theorem mean_shift (p s : Rat) (a : Law) : mean (shift p s a) = p*(s*mass a+mean a) := by
  induction a with
  | nil => simp [shift,mass,mean] <;> grind
  | cons x xs ih => obtain ⟨q,t⟩ := x; simp [shift,mass,mean] at *; grind

theorem energy_shift (p s : Rat) (a : Law) : energy (shift p s a) = p*(s*s*mass a+2*s*mean a+energy a) := by
  induction a with
  | nil => simp [shift,mass,mean,energy] <;> grind
  | cons x xs ih => obtain ⟨q,t⟩ := x; simp [shift,mass,mean,energy] at *; grind

theorem mass_tensor (a b : Law) : mass (tensor a b) = mass a * mass b := by
  induction a with
  | nil => simp [tensor,mass] <;> grind
  | cons x xs ih =>
    obtain ⟨p,s⟩ := x
    simp only [tensor,List.flatMap_cons] at *
    rw [mass_append,mass_shift,ih]; simp [mass]; grind

theorem mean_tensor (a b : Law) : mean (tensor a b) = mean a * mass b + mass a * mean b := by
  induction a with
  | nil => simp [tensor,mass,mean] <;> grind
  | cons x xs ih =>
    obtain ⟨p,s⟩ := x
    simp only [tensor,List.flatMap_cons] at *
    rw [mean_append,mean_shift,ih]; simp [mass,mean]; grind

theorem energy_tensor (a b : Law) : energy (tensor a b) = energy a * mass b + 2 * mean a * mean b + mass a * energy b := by
  induction a with
  | nil => simp [tensor,mass,mean,energy] <;> grind
  | cons x xs ih =>
    obtain ⟨p,s⟩ := x
    simp only [tensor,List.flatMap_cons] at *
    rw [energy_append,energy_shift,ih]; simp [mass,mean,energy]; grind

def experiment (a : Law) : Nat → Law
  | 0 => [(1,0)]
  | k+1 => tensor a (experiment a k)

/-- Mean-zero scores of an arbitrary finite sample have k times the energy. -/
theorem experiment_stats (a : Law) (hm : mass a = 1) (he : mean a = 0) (k : Nat) :
    mass (experiment a k) = 1 ∧ mean (experiment a k) = 0 ∧ energy (experiment a k) = (k : Rat)*energy a := by
  induction k with
  | zero => simp [experiment,mass,mean,energy] <;> grind
  | succ k ih =>
    rcases ih with ⟨h1,h2,h3⟩
    simp [experiment,mass_tensor,mean_tensor,energy_tensor,hm,he,h1,h2,h3]
    grind

/-- The probability and score list with a disjoint sample-size label. -/
def mixture (a : Law) (ws : List (Rat × Nat)) : Law :=
  ws.flatMap fun (w,k) => shift w 0 (experiment a k)

def totalWeight : List (Rat × Nat) → Rat
  | [] => 0
  | (w,_) :: ws => w + totalWeight ws

def expectedSize : List (Rat × Nat) → Rat
  | [] => 0
  | (w,k) :: ws => w*(k : Rat)+expectedSize ws

/-- A random sample-size experiment has Fisher energy equal to expected sample size times the input energy. -/
theorem mixture_stats (a : Law) (hm : mass a = 1) (he : mean a = 0) (ws : List (Rat × Nat)) :
    mass (mixture a ws) = totalWeight ws ∧ mean (mixture a ws) = 0 ∧ energy (mixture a ws) = expectedSize ws * energy a := by
  induction ws with
  | nil => simp [mixture,mass,mean,energy,totalWeight,expectedSize] <;> grind
  | cons x xs ih =>
    obtain ⟨w,k⟩ := x
    rcases ih with ⟨h1,h2,h3⟩
    rcases experiment_stats a hm he k with ⟨g1,g2,g3⟩
    simp only [mixture,List.flatMap_cons,mass_append,mean_append,energy_append,mass_shift,mean_shift,energy_shift]
    unfold mixture at h1 h2 h3
    rw [h1,h2,h3,g1,g2,g3]
    simp [totalWeight,expectedSize]; grind

/-- The weighted random sample-size construction is an exact Fisher isometry
when the expected sample size is one. -/
theorem random_sample_isometry (a : Law) (hm : mass a = 1) (he : mean a = 0) (ws : List (Rat × Nat))
    (hw : totalWeight ws = 1) (hk : expectedSize ws = 1) :
    mass (mixture a ws) = 1 ∧ mean (mixture a ws) = 0 ∧ energy (mixture a ws) = energy a := by
  rcases mixture_stats a hm he ws with ⟨h1,h2,h3⟩
  exact ⟨h1.trans hw,h2,by rw [h3,hk]; simp⟩

/-- A non-affine binary-to-four-outcome example, after merging the two mixed words. -/
theorem binary_nonlinear_fisher (p u : Rat) (hp : p ≠ 0) (hq : 1-p ≠ 0) :
    (p*u)*(p*u)/(p*p/2) + ((1-2*p)*u)*((1-2*p)*u)/(p*(1-p)) +
      ((1-p)*u)*((1-p)*u)/((1-p)*(1-p)/2) = u*u/p + u*u/(1-p) := by
  grind

/-- Trace saturation of nonnegative slope magnitudes in an l1 unit ball. -/
def squares : List Rat → Rat
  | [] => 0
  | x :: xs => x*x + squares xs

theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp [List.sum_cons]
    grind

theorem square_sum_bound (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : squares xs ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp [squares]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (by simp [hy])
    have hs := sum_nonneg xs ht
    have hb := ih ht
    have hmul := Rat.mul_nonneg hx hs
    simp [squares,List.sum_cons]
    grind

/-- A nonnegative list of sum at most one whose squared sum is one
contains one unit entry and only zero entries elsewhere. -/
theorem member_le_sum (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) (y : Rat) (hy : y ∈ xs) : y ≤ xs.sum := by
  induction xs with
  | nil => simp at hy
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht : ∀ a ∈ zs, 0 ≤ a := fun a ha => h a (by simp [ha])
    have hs := sum_nonneg zs ht
    simp only [List.mem_cons] at hy
    simp only [List.sum_cons]
    rcases hy with heq | hm
    · grind
    · have hh := ih ht hm
      grind

theorem slope_saturation (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x)
    (hm : xs.sum ≤ 1) (he : squares xs = 1) :
    ∃ ys zs : List Rat, xs = ys ++ 1 :: zs ∧ (∀ x ∈ ys ++ zs, x = 0) := by
  induction xs with
  | nil => simp [squares] at he
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => h y (by simp [hy])
    have hs := sum_nonneg xs ht
    have hb := square_sum_bound xs ht
    have hmul := Rat.mul_nonneg hx hs
    simp only [List.sum_cons] at hm
    simp only [squares] at he
    have hmass : x+xs.sum = 1 := by
      have hh : 0 ≤ (1-(x+xs.sum))*(1+(x+xs.sum)) := Rat.mul_nonneg (by grind) (by grind)
      have hh' : 0 ≤ (x+xs.sum)*(x+xs.sum) - (x*x+squares xs) := by grind
      have h' : (x+xs.sum)*(x+xs.sum) = 1 := by grind
      have hprod : (1-(x+xs.sum))*(1+(x+xs.sum)) = 0 := by grind
      rcases Rat.mul_eq_zero.mp hprod with hp | hp
      · grind
      · grind
    have hcross : x*xs.sum = 0 := by
      have hh : (x+xs.sum)*(x+xs.sum) = 1 := by rw [hmass]; grind
      have hh' : x*x+2*(x*xs.sum)+xs.sum*xs.sum = 1 := by grind only
      grind only
    by_cases hz : x = 0
    · have hrest : squares xs = 1 := by grind
      rcases ih ht (by grind) hrest with ⟨ys,zs,heq,hzero⟩
      refine ⟨x::ys,zs,by simp [heq],?_⟩
      intro y hy
      simp only [List.cons_append,List.mem_cons] at hy
      rcases hy with heq | hm
      · grind
      · exact hzero y hm
    · have hsum : xs.sum = 0 := by grind
      have hone : x = 1 := by grind
      refine ⟨[],xs,by simp [hone],?_⟩
      intro y hy
      simp at hy
      have hypos := ht y hy
      have hyle := member_le_sum xs ht y hy
      grind

#print axioms slope_saturation
#print axioms mass_tensor
#print axioms mean_tensor
#print axioms energy_tensor
#print axioms experiment_stats
#print axioms mixture_stats
#print axioms random_sample_isometry
#print axioms binary_nonlinear_fisher

end Markov120
