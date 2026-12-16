import Std

namespace TransitionBurning11

theorem step_defect_bound (p c a b : Int)
    (hp1 : 1 ≤ p) (hp2 : p ≤ 2) (hc1 : 1 ≤ c) (hc2 : c ≤ 2)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb1 : 1 ≤ b) (hb2 : b ≤ 2) :
    1 - p + c + a - b ≤ 2 := by omega

theorem maximum_defect_structure (p c a b : Int)
    (hp1 : 1 ≤ p) (hp2 : p ≤ 2) (hc1 : 1 ≤ c) (hc2 : c ≤ 2)
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb1 : 1 ≤ b) (hb2 : b ≤ 2)
    (h : 1 - p + c + a - b = 2) :
    p = 1 ∧ c = 2 ∧ a = 1 ∧ b = 1 := by omega

theorem single_transition_even_no_max (r k d : Int)
    (he : r % 2 = 0) (hd : d ≤ 2) (hmax : d = 2 → r - 1 = 2*k) :
    d ≤ 1 := by omega

-- Uniform-delay mass: the two consecutive parities cancel exactly.
theorem uniform_pair_mass (k w : Nat) (hw : w = 1 ∨ w = 2) :
    w * (2 * ((2*k)/w) + 1) + w * (2 * ((2*k+1)/w) + 1) =
    (2*(2*k)+1) + (2*(2*k+1)+1) := by
  rcases hw with rfl | rfl <;> omega

theorem paired_transition_charge (de do_ te to tb : Int)
    (hte : 0 ≤ te) (hto : 0 ≤ to) (htb : 0 ≤ tb)
    (hde : de ≤ 2) (hdo : do_ ≤ 2)
    (he0 : te = 0 → de ≤ 0) (ho0 : to = 0 → do_ ≤ 1)
    (he1 : te = 1 → de ≤ 1)
    (h00 : te = 0 → to = 0 → tb = 0 → de + do_ ≤ 0) :
    de + do_ ≤ 2*(te+to+tb) := by
  by_cases e0 : te = 0
  · have de0 := he0 e0
    by_cases o0 : to = 0
    · have do0 := ho0 o0
      by_cases b0 : tb = 0
      · have hh := h00 e0 o0 b0
        omega
      · omega
    · omega
  · by_cases o0 : to = 0
    · have do0 := ho0 o0
      by_cases e1 : te = 1
      · have de1 := he1 e1
        omega
      · omega
    · omega

theorem unpaired_even_charge (d t : Int) (ht : 0 ≤ t) (hd : d ≤ 2)
    (h0 : t = 0 → d ≤ 0) : d ≤ 2*t := by
  by_cases h : t = 0
  · have h' := h0 h
    omega
  · omega

theorem mixed_arc_surplus (x y c t : Int)
    (hx : 1 ≤ x ∧ x ≤ 2) (hy : 1 ≤ y ∧ y ≤ 2)
    (hc : 1 ≤ c ∧ c ≤ 2) (ht : 1 ≤ t)
    (h1 : t = 1 → x ≠ y) : x + y - c - 1 ≤ t := by
  by_cases h : t = 1
  · have h' := h1 h
    omega
  · omega

theorem transition_threshold (B R : Nat) (h : R ≤ B/2) :
    3*R + (B+1)/2 ≤ 2*B+1 := by omega

theorem augmented_square_capacity (B R : Nat) (h : R ≤ B/2) :
    B*B + (B+1)/2 + R + 2*R ≤ (B+1)*(B+1) := by
  rw [Nat.add_mul, Nat.mul_add]
  simp
  have hh := transition_threshold B R h
  omega

end TransitionBurning11

#print axioms TransitionBurning11.step_defect_bound
#print axioms TransitionBurning11.maximum_defect_structure
#print axioms TransitionBurning11.single_transition_even_no_max
#print axioms TransitionBurning11.uniform_pair_mass
#print axioms TransitionBurning11.paired_transition_charge
#print axioms TransitionBurning11.unpaired_even_charge
#print axioms TransitionBurning11.mixed_arc_surplus
#print axioms TransitionBurning11.transition_threshold
#print axioms TransitionBurning11.augmented_square_capacity

namespace TransitionBurning11

theorem even_histogram_charge (v l : Int) (hl : 0 ≤ l)
    (h1 : v = 1 → 2 ≤ l)
    (h2 : 2 ≤ v → 2*v-1 ≤ l) :
    v ≤ 2*l ∧ 3*v ≤ 2*l ∧ 2*v ≤ l+1 := by
  by_cases hv0 : v ≤ 0
  · omega
  · by_cases hv1 : v = 1
    · have h := h1 hv1
      omega
    · have h := h2 (by omega)
      omega

theorem odd_histogram_charge (v l : Int) (hl : 0 ≤ l)
    (h1 : v = 1 → 1 ≤ l)
    (h2 : 2 ≤ v → 2*v-3 ≤ l) :
    v ≤ 2*l ∧ 3*v ≤ 2*l+4 ∧ 2*v ≤ l+3 := by
  by_cases hv0 : v ≤ 0
  · omega
  · by_cases hv1 : v = 1
    · have h := h1 hv1
      omega
    · have h := h2 (by omega)
      omega

theorem light_sparse_augmentation (o l v : Int)
    (hl : l ≤ o+2) (hv : 3*v ≤ 2*l+4*o) :
    v ≤ 2*o+1 := by omega

-- Three exact resource frontiers; these scalar facts identify the minimum.
theorem hist_first_piece (o e l : Int) (ho : 0 ≤ o) (he : 0 ≤ e)
    (hl : 0 ≤ l) (hlo : l ≤ o) :
    2*l ≤ (2*l+4*o)/3 ∧ 2*l ≤ (l+3*o+e)/2 := by omega

theorem hist_middle_piece (o e l : Int) (ho : 0 ≤ o) (he : 0 ≤ e)
    (hl : o ≤ l) (hl2 : l ≤ o+3*e) :
    (2*l+4*o)/3 ≤ 2*l ∧ (2*l+4*o)/3 ≤ (l+3*o+e)/2 ∧
    (2*l+4*o)/3 = 2*o + (2*(l-o))/3 := by omega

theorem hist_last_piece (o e l : Int) (ho : 0 ≤ o) (he : 0 ≤ e)
    (hl : o+3*e ≤ l) :
    (l+3*o+e)/2 ≤ 2*l ∧ (l+3*o+e)/2 ≤ (2*l+4*o)/3 ∧
    (l+3*o+e)/2 = 2*o+2*e+(l-o-3*e)/2 := by omega

end TransitionBurning11

#print axioms TransitionBurning11.even_histogram_charge
#print axioms TransitionBurning11.odd_histogram_charge
#print axioms TransitionBurning11.light_sparse_augmentation
#print axioms TransitionBurning11.hist_first_piece
#print axioms TransitionBurning11.hist_middle_piece
#print axioms TransitionBurning11.hist_last_piece
