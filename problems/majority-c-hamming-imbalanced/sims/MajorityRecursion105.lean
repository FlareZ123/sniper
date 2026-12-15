import Std

/-! Algebraic certificate for the all-order convex recursion theorem. Weights
are represented by common-denominator integers. The arbitrary-real version,
Hamming geometry, Lindsey interpolation and constructive attainment are in
all-order-convex-recursion-agent105.md. -/
namespace MajorityRecursion105

def excess (h r w : Int) : Int := max 0 (min w h - r)
def highCount (r : Int) (ws : List Int) : Int :=
  match ws with
  | [] => 0
  | w :: tail => (if r < w then 1 else 0) + highCount r tail

def extraSum (h r : Int) (ws : List Int) : Int :=
  (ws.map (excess h r)).sum

theorem excess_small (h r w : Int) (_hr : r ≤ h) (hw : w ≤ r) :
    excess h r w = 0 := by
  have h1 := Int.min_le_left w h
  unfold excess
  rw [Int.max_eq_left (by omega)]

theorem excess_large (h r w : Int) (hr : r ≤ h) (hw : r < w) :
    excess h r w + r ≤ w ∧ excess h r w ≤ h-r := by
  have h1 := Int.min_le_left w h
  have h2 := Int.min_le_right w h
  have h3 : r ≤ min w h := Int.le_min.mpr ⟨by omega,hr⟩
  unfold excess
  rw [Int.max_eq_right (by omega)]
  omega

theorem highCount_nonneg (r : Int) (ws : List Int) : 0 ≤ highCount r ws := by
  induction ws with
  | nil => simp [highCount]
  | cons w tail ih => simp only [highCount]; split <;> omega

theorem extraSum_count (h r : Int) (ws : List Int) (hr : r ≤ h) :
    extraSum h r ws ≤ (h-r) * highCount r ws := by
  induction ws with
  | nil => simp [extraSum,highCount]
  | cons w tail ih =>
    simp only [extraSum,List.map_cons,List.sum_cons,highCount]
    change excess h r w + extraSum h r tail ≤ (h-r) * ((if r < w then 1 else 0) + highCount r tail)
    split
    · rename_i hw
      have hx := (excess_large h r w hr hw).2
      rw [Int.mul_add,Int.mul_one]; omega
    · rename_i hw
      rw [excess_small h r w hr (by omega),Int.zero_add,Int.zero_add]; exact ih

theorem extraSum_mass (h r : Int) (ws : List Int) (hr : r ≤ h)
    (hn : ∀ w ∈ ws, 0 ≤ w) :
    extraSum h r ws + r * highCount r ws ≤ ws.sum := by
  induction ws with
  | nil => simp [extraSum,highCount]
  | cons w tail ih =>
    have ht := ih (fun v hv => hn v (by simp [hv]))
    have hw0 := hn w (by simp)
    simp only [extraSum,List.map_cons,List.sum_cons,highCount]
    change excess h r w + extraSum h r tail + r * ((if r < w then 1 else 0) + highCount r tail) ≤ w + tail.sum
    split
    · rename_i hw
      have hx := (excess_large h r w hr hw).1
      rw [Int.mul_add,Int.mul_one]; omega
    · rename_i hw
      rw [excess_small h r w hr (by omega),Int.zero_add,Int.zero_add]; omega

theorem integer_loss_budget (h r ell : Int) (ws : List Int)
    (hr0 : 0 ≤ r) (hr : r ≤ h) (_he : 0 ≤ ell)
    (hn : ∀ w ∈ ws, 0 ≤ w) (hb : ws.sum ≤ r + h*ell) :
    extraSum h r ws ≤ (h-r)*ell := by
  have hc := extraSum_count h r ws hr
  have hm := extraSum_mass h r ws hr hn
  by_cases ht : highCount r ws ≤ ell
  · exact Int.le_trans hc (Int.mul_le_mul_of_nonneg_left ht (by omega))
  · have hh : ell+1 ≤ highCount r ws := by omega
    have hi := Int.mul_le_mul_of_nonneg_left hh hr0
    rw [Int.mul_add,Int.mul_one] at hi
    rw [Int.sub_mul]; omega

def inflatedNum (h r C w : Int) : Int := (h-r)*w + (C-h)*excess h r w

theorem inflated_sum_identity (h r C : Int) (ws : List Int) :
    (ws.map (inflatedNum h r C)).sum = (h-r)*ws.sum + (C-h)*extraSum h r ws := by
  induction ws with
  | nil => simp [extraSum]
  | cons w tail ih =>
    simp only [List.map_cons,List.sum_cons,inflatedNum,extraSum] at *
    rw [Int.mul_add,Int.mul_add]; omega

theorem inflated_budget (h r C ell : Int) (ws : List Int)
    (hr0 : 0 ≤ r) (hr : r ≤ h) (he : 0 ≤ ell) (hC : h ≤ C)
    (hn : ∀ w ∈ ws, 0 ≤ w) (hb : ws.sum ≤ r + h*ell) :
    (ws.map (inflatedNum h r C)).sum ≤ (h-r)*(r+C*ell) := by
  have hc := integer_loss_budget h r ell ws hr0 hr he hn hb
  have h1 := Int.mul_le_mul_of_nonneg_left hc (c := C-h) (by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hb (c := h-r) (by omega)
  rw [inflated_sum_identity]
  have heq : (h-r)*(r+h*ell)+(C-h)*((h-r)*ell) = (h-r)*(r+C*ell) := by grind
  rw [← heq]; omega

-- Exact chord-slope comparison. t=h-r, P=full-prefix size, C=B*k.
-- There are no bounded parameters in this theorem.
theorem slope_comparison (P j t C r : Int) (hP : j+1 ≤ P)
    (hj : 0 ≤ j) (ht : j+1 ≤ t) (hC : 0 ≤ C) (hr : 0 ≤ r) :
    (C-r*P)*t ≤ P*(C-r)*(t-j) := by
  have h1 : 0 ≤ (P-1)*(t-j-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (P-1)*t-P*j := by
    have he : (P-1)*t-P*j = (P-1)*(t-j-1)+(P-1-j) := by grind
    rw [he]; omega
  have h3 := Int.mul_nonneg hC h2
  have h4 : 0 ≤ P*j*r := Int.mul_nonneg (Int.mul_nonneg (by omega) hj) hr
  have he : P*(C-r)*(t-j)-(C-r*P)*t = C*((P-1)*t-P*j)+P*j*r := by grind
  omega

-- Product of two oppositely monotone affine functions lies above the chord.
-- Values are scaled by the square of the interpolation denominator.
theorem concave_product_chord (p q a b u v : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hu : 0 ≤ u) (hv : u ≤ v) :
    (v-u)*(p*v)*(q*v) + u*(p*v+a*v)*(q*v-b*v) ≤
      v*(p*v+a*u)*(q*v-b*u) := by
  have hx : 0 ≤ a*b*u*v*(v-u) := Int.mul_nonneg
    (Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg ha hb) hu) (by omega)) (by omega)
  have he : v*(p*v+a*u)*(q*v-b*u)-((v-u)*(p*v)*(q*v)+u*(p*v+a*v)*(q*v-b*v)) = a*b*u*v*(v-u) := by grind
  omega

def sumDegrees (xs : List Int) : Int := (xs.map (fun x => x-1)).sum

theorem prod_ge_degree_plus_one (xs : List Int) (hp : ∀ x ∈ xs, 1 ≤ x) :
    sumDegrees xs + 1 ≤ xs.prod := by
  induction xs with
  | nil => simp [sumDegrees]
  | cons x tail ih =>
    have hx : 1 ≤ x := hp x (by simp)
    have ht : ∀ y ∈ tail, 1 ≤ y := fun y hy => hp y (by simp [hy])
    have hp1 := ih ht
    have hs : 0 ≤ sumDegrees tail := by
      clear hp1 ih hp hx x
      induction tail with
      | nil => simp [sumDegrees]
      | cons y ys ih =>
        have hy : 1 ≤ y := ht y (by simp)
        have hh := ih (fun z hz => ht z (by simp [hz]))
        simp [sumDegrees] at *; omega
    have hmul := Int.mul_le_mul_of_nonneg_left hp1 (c := x) (by omega)
    have hnon := Int.mul_nonneg (a := x-1) (b := sumDegrees tail) (by omega) hs
    simp only [sumDegrees,List.map_cons,List.sum_cons,List.prod_cons] at *
    rw [Int.mul_add,Int.mul_one] at hmul
    rw [Int.sub_mul,Int.one_mul] at hnon
    omega

-- Integer losses remain integers through grouping, unlike fractional charges.
theorem grouped_loss_nonneg (k b s L bz : Int) (hk : 0 < k)
    (hs : s < k) (hbudget : k*bz ≤ k*(b+L)+s) :
    0 ≤ b+L-bz := by
  by_cases hn : 0 ≤ b+L-bz
  · exact hn
  · have hh : b+L+1 ≤ bz := by omega
    have hi := Int.mul_le_mul_of_nonneg_left hh (c := k) (by omega)
    rw [Int.mul_add,Int.mul_one] at hi; omega

theorem grouped_budget (k b s L bz W : Int)
    (hbudget : W+k*bz ≤ k*(b+L)+s) :
    W ≤ s+k*(b+L-bz) := by
  rw [Int.mul_sub]; omega

theorem objective_identity (N b cross locals losses newLoss : Int)
    (hnew : newLoss = b*N+losses-locals) :
    cross+locals-losses = b*N+cross-newLoss := by omega

#print axioms excess_small
#print axioms excess_large
#print axioms highCount_nonneg
#print axioms extraSum_count
#print axioms extraSum_mass
#print axioms integer_loss_budget
#print axioms inflated_sum_identity
#print axioms inflated_budget
#print axioms slope_comparison
#print axioms concave_product_chord
#print axioms prod_ge_degree_plus_one
#print axioms grouped_loss_nonneg
#print axioms grouped_budget
#print axioms objective_identity
end MajorityRecursion105
