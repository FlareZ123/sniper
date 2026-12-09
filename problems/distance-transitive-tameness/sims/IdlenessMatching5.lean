import Std.Tactic

/-! Agent 5: exact scalar and discrete-concavity obligations for the
signed-matching idleness theorem. The graph-to-matrix construction, finite
alternating path existence, and transportation polytope decomposition are
proved analytically in the manuscript. No mathematical axioms are added. -/
namespace IdlenessMatching5

def saving (d s t ell : Int) : Int := d + s + t - ell

-- Triangle bounds give all negative weights incident to a non-geodesic
-- vertex lower bound -1; edges incident to a geodesic vertex have weight <=0.
theorem non_geodesic_lower (d s t ell : Int)
    (h : 0 ≤ s ∨ 0 ≤ t)
    (h₁ : ell ≤ d+s+1) (h₂ : ell ≤ d+t+1) :
    -1 ≤ saving d s t ell := by
  unfold saving
  omega

theorem geodesic_upper (d s t ell : Int)
    (h : s = -1 ∨ t = -1)
    (h₁ : d+s-1 ≤ ell) (h₂ : d+t-1 ≤ ell) :
    saving d s t ell ≤ 0 := by
  unfold saving
  omega

theorem geodesic_tight (d ell : Int) (h : ell = d-2) :
    saving d (-1) (-1) ell = 0 := by
  unfold saving
  omega

theorem sum_nonpos (xs : List Int) (h : ∀ x ∈ xs, x ≤ 0) : xs.sum ≤ 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons]
    omega

theorem sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons]
    omega

-- For the augmenting path, all removed edges have weight <=0, all
-- replacement tight edges have weight >=0, and a possible final edge >=-1.
theorem augment_path_cost (removed inserted : List Int) (last : Int)
    (hr : ∀ x ∈ removed, x ≤ 0)
    (hi : ∀ x ∈ inserted, 0 ≤ x) (hl : -1 ≤ last) :
    removed.sum - 1 ≤ inserted.sum + last := by
  have h₁ := sum_nonpos removed hr
  have h₂ := sum_nonneg inserted hi
  omega

-- A finite concave integer matching-value sequence whose successive
-- increments are at least -1 has a tail of exact slope -1 after the
-- rightmost maximum. Here k is that rightmost maximum and v the domain end.
theorem exact_tail_steps (F : Nat → Int) (k v : Nat)
    (hstrict : ∀ i, k < i → i ≤ v → F i < F k)
    (hstep : ∀ i, i < v → F i - 1 ≤ F (i+1))
    (hconc : ∀ i, i+2 ≤ v → F (i+2)-F (i+1) ≤ F (i+1)-F i)
    (n : Nat) (hn : k+n < v) : F (k+n+1) = F (k+n)-1 := by
  induction n with
  | zero =>
    have h₁ := hstrict (k+1) (by omega) (by omega)
    have h₂ := hstep k (by omega)
    simp only [Nat.add_zero]
    omega
  | succ n ih =>
    have h₁ := ih (by omega)
    have h₂ := hconc (k+n) (by omega)
    have h₃ := hstep (k+n+1) (by omega)
    change F (k+(n+1)+1) = F (k+(n+1))-1
    have he₁ : k+(n+1)+1 = k+n+2 := by omega
    have he₂ : k+(n+1) = k+n+1 := by omega
    rw [he₁, he₂]
    rw [show k+n+1+1 = k+n+2 by omega] at h₃
    omega

theorem exact_tail (F : Nat → Int) (k v : Nat)
    (hstrict : ∀ i, k < i → i ≤ v → F i < F k)
    (hstep : ∀ i, i < v → F i - 1 ≤ F (i+1))
    (hconc : ∀ i, i+2 ≤ v → F (i+2)-F (i+1) ≤ F (i+1)-F i)
    (n : Nat) (hn : k+n ≤ v) : F (k+n) = F k - (n : Int) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h₁ := ih (by omega)
    have h₂ := exact_tail_steps F k v hstrict hstep hconc n (by omega)
    change F (k+(n+1)) = F k - ((n+1 : Nat) : Int)
    rw [show k+(n+1) = k+n+1 by omega]
    omega

-- Exact gap and breakpoint numerator.
theorem gap_equals_deficiency (F : Nat → Int) (k v : Nat)
    (hkv : k ≤ v)
    (hstrict : ∀ i, k < i → i ≤ v → F i < F k)
    (hstep : ∀ i, i < v → F i - 1 ≤ F (i+1))
    (hconc : ∀ i, i+2 ≤ v → F (i+2)-F (i+1) ≤ F (i+1)-F i) :
    F k - F v = (v : Int) - (k : Int) := by
  have h := exact_tail F k v hstrict hstep hconc (v-k) (by omega)
  have he : k+(v-k)=v := by omega
  rw [he] at h
  omega

-- The convex hull upper bound used for fractional matching sizes. If every
-- matching satisfies w <= M and w+s <= M+k, every convex combination does too;
-- this is the integer-scaled two-term inequality for induction on a mixture.
theorem mixture_bound (a b M k s₁ s₂ w₁ w₂ : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h₁ : w₁ ≤ M) (h₂ : w₂ ≤ M)
    (h₃ : w₁+s₁ ≤ M+k) (h₄ : w₂+s₂ ≤ M+k) :
    a*w₁+b*w₂ ≤ (a+b)*M ∧
    a*w₁+b*w₂+a*s₁+b*s₂ ≤ (a+b)*(M+k) := by
  have h₅ := Int.mul_le_mul_of_nonneg_left h₁ ha
  have h₆ := Int.mul_le_mul_of_nonneg_left h₂ hb
  have h₇ := Int.mul_le_mul_of_nonneg_left h₃ ha
  have h₈ := Int.mul_le_mul_of_nonneg_left h₄ hb
  simp only [Int.mul_add, Int.add_mul] at *
  omega

#print axioms non_geodesic_lower
#print axioms geodesic_upper
#print axioms geodesic_tight
#print axioms augment_path_cost
#print axioms exact_tail_steps
#print axioms exact_tail
#print axioms gap_equals_deficiency
#print axioms mixture_bound
end IdlenessMatching5
