import Std
namespace ArtinianOne60

-- The carry indicator in ceil((b-r)/d) is determined by the residue of b.
theorem ceiling_residue (d b p s r : Int) (_hd : 0 < d)
    (hb : b = d*p+s) (hs : 0 ≤ s ∧ s < d) (hr : 0 ≤ r ∧ r < d) :
    let c := p+(if r < s then 1 else 0)
    d*(c-1) < b-r ∧ b-r ≤ d*c := by
  dsimp
  by_cases h : r < s
  · simp [h,Int.mul_add]
    omega
  · simp [h,Int.mul_sub]
    omega

-- A noncarry augmentation can change the ceiling gain by one only at
-- exactly the next residue. This proof includes nonunit weights.
theorem next_residue (r s : Int) :
    (if r < s then (1:Int) else 0)-(if r+1 < s then 1 else 0) = 1 ↔ s=r+1 := by
  by_cases h : r < s <;> by_cases h' : r+1 < s <;> simp [h,h'] <;> omega

-- If every augmentation has a representation using the mixed generator,
-- subtraction leaves a nonnegative exponent vector and representations
-- of all augmentations with one fewer mixed factor.
theorem subtract_common {n : Nat} (a w : Fin n → Int)
    (h : Fin n → Int) (p : Fin n → Fin n → Int)
    (hdiff : ∀ j : Fin n, ∃ i : Fin n, i ≠ j)
    (hw : ∀ j, 0 ≤ w j) (hh : ∀ i, 1 ≤ h i)
    (hp : ∀ i j, 0 ≤ p i j)
    (hrep : ∀ i j, h i*w j+p i j ≤ a j+(if i=j then 1 else 0)) :
    (∀ j, 0 ≤ a j-w j) ∧
    (∀ i j, (h i-1)*w j+p i j ≤ a j-w j+(if i=j then 1 else 0)) := by
  constructor
  · intro j
    obtain ⟨i,hi⟩ := hdiff j
    have H := hrep i j
    simp [hi] at H
    have Hmul := Int.mul_le_mul_of_nonneg_right (hh i) (hw j)
    simp at Hmul
    have Hpure := hp i j
    omega
  · intro i j
    have H := hrep i j
    simp [Int.sub_mul]
    omega

-- In a representation with a smaller mixed count, even an augmentation
-- correction at the larger count cannot reverse the coordinate order.
theorem strictly_larger_mixed_dominates (h H w e f : Int)
    (hH : h < H) (hw : 1 ≤ w) (he : 0 ≤ e ∧ e ≤ 1) (hf : 0 ≤ f ∧ f ≤ 1) :
    h*w-e ≤ H*w-f := by
  have hm := Int.mul_le_mul_of_nonneg_right (show h+1 ≤ H by omega) (show 0 ≤ w by omega)
  simp [Int.add_mul] at hm
  omega

-- In a tie at the maximum mixed count, for each coordinate some tied
-- augmentation has correction 0; the full uncorrected cap is forced.
theorem tied_max (b : Int) (e f : Int)
    (he : 0 ≤ e ∧ e ≤ 1) (hf : 0 ≤ f ∧ f ≤ 1) (hef : e=0 ∨ f=0) :
    max (b-e) (b-f)=b := by omega

-- Ceiling caps are monotone in their numerator, by the strict lower
-- and weak upper defining inequalities (no division lemma needed).
theorem ceiling_mono (d u v c e : Int) (hd : 0 < d)
    (huv : u ≤ v) (hc : d*(c-1)<u ∧ u≤d*c)
    (he : d*(e-1)<v ∧ v≤d*e) : c ≤ e := by
  by_cases h : c ≤ e
  · exact h
  · have hm := Int.mul_le_mul_of_nonneg_left (show e≤c-1 by omega) (show 0≤d by omega)
    omega

-- A unique top mixed count H has sum of minimum quotient caps H-1;
-- ties use the uncorrected caps with sum H. The next power is H or H+1.
theorem power_from_caps (H Q k : Nat) (tie : Bool)
    (hQ : Q+(if tie then 0 else 1)=H) (hk : k=Q+1) :
    k=H+(if tie then 1 else 0) := by cases tie <;> simp at hQ ⊢ <;> omega

-- If H=L-1, all positive support residues are d-w_j. At a noncarry
-- overshoot the full quotient cap is L*w_j/d, whereas the unique carry
-- coordinate is one below it. These are exact ceiling intervals.
theorem last_period_noncarry (d L w p r : Int) (_hd : 0 < d)
    (hw : 0 < w) (hr : 0 ≤ r ∧ r < d-w) (hp : L*w=d*p) :
    d*(p-1)<(L-1)*w-r ∧ (L-1)*w-r≤d*p := by
  simp [Int.sub_mul,Int.mul_sub, hp]
  omega

theorem last_period_carry (d L w p : Int) (_hd : 0 < d)
    (hw : 0 < w ∧ w < d) (hp : L*w=d*p) :
    d*(p-2)<(L-1)*w-(d-1) ∧ (L-1)*w-(d-1)≤d*(p-1) := by
  simp [Int.sub_mul,Int.mul_sub,hp]
  omega

-- At the last-period tie, the pure-only augmentation is also divisible
-- by the product of L mixed factors, enabling common-factor subtraction.
theorem last_period_replacement (d L w p r : Int) (_hd : 0 < d)
    (hr : 0 ≤ r) (hp : L*w=d*p) :
    L*w≤d*p+r ∧ L*w=d*(p-1)+(d-1)+1 := by
  simp [Int.mul_sub,hp]
  omega

-- A bottleneck left unchanged by a pure-power padding keeps the entire
-- feasible mixed-count interval unchanged. Other coordinate capacities
-- can only increase; the chosen coordinate remains an obstruction.
theorem preserved_interval {n : Nat} (a b w : Fin n → Nat) (j : Fin n) (H : Nat)
    (hmono : ∀ i, a i≤b i) (hfit : ∀ i, H*w i≤a i)
    (heq : a j=b j) (hcut : a j<(H+1)*w j) :
    (∀ i, H*w i≤b i) ∧ ¬ (∀ i, (H+1)*w i≤b i) := by
  refine ⟨fun i => Nat.le_trans (hfit i) (hmono i), ?_⟩
  intro h
  have := h j
  omega

-- Equal weights w=1: at a missing integer between noncarry block ends,
-- the count of residues below h is the previous endpoint, so gain>0.
theorem missing_endpoint_positive (h prev : Int) (hp : prev<h) : 0<h-prev := by omega

-- The defect in the equal-weight profile decreases strictly until j=s-1.
-- The difference between the next and current triangular terms is j.
theorem equal_weight_defect_decreases (s j E E' : Int)
    (hj : j<s-1) (hd : E'-E=j-(s-1)) : E'<E := by omega

#print axioms ceiling_residue
#print axioms next_residue
#print axioms subtract_common
#print axioms strictly_larger_mixed_dominates
#print axioms tied_max
#print axioms ceiling_mono
#print axioms power_from_caps
#print axioms last_period_noncarry
#print axioms last_period_carry
#print axioms last_period_replacement
#print axioms preserved_interval
#print axioms missing_endpoint_positive
#print axioms equal_weight_defect_decreases
end ArtinianOne60
