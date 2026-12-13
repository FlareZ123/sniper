import Std
set_option warningAsError true
namespace Ferroni9
/-- Integer-valued binomial coefficients by Pascal recurrence. -/
def binom : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => binom n k + binom n (k+1)

@[simp] theorem binom_zero_right (n : Nat) : binom n 0 = 1 := by cases n <;> rfl

theorem binom_above (n k : Nat) (h : n < k) : binom n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [binom]
      rw [ih k (by omega), ih (k+1) (by omega)]
      rfl

@[simp] theorem binom_diag (n : Nat) : binom n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [binom, ih, binom_above n (n+1) (by omega)]

theorem binom_mirror (n k : Nat) (hk : k ≤ n) : binom n k = binom n (n-k) := by
  induction n generalizing k with
  | zero =>
    have hk0 : k=0 := by omega
    subst k
    rfl
  | succ n ih =>
    by_cases h0 : k=0
    · subst k; simp
    by_cases hn : k=n+1
    · subst k; simp
    obtain ⟨j,rfl⟩ : ∃ j, k=j+1 := ⟨k-1, by omega⟩
    have hj : j+1 ≤ n := by omega
    have he : n+1-(j+1)=(n-(j+1))+1 := by omega
    rw [he]
    simp only [binom]
    rw [ih j (by omega), ih (j+1) hj]
    have he' : n-j=n-(j+1)+1 := by omega
    rw [he']
    omega

theorem binom_pascal_mirror (n k : Nat) (h1 : 1 ≤ k) (h2 : k ≤ n) :
    binom (n+1) k = binom n k + binom n (n+1-k) := by
  obtain ⟨j,rfl⟩ : ∃ j, k=j+1 := ⟨k-1, by omega⟩
  simp only [binom]
  rw [binom_mirror n j (by omega)]
  have he : n+1-(j+1)=n-j := by omega
  rw [he]
  omega

/-- The exact source summation window, 2 through n-2. -/
def window (n : Nat) : List Nat := List.range' 2 (n-3)

theorem window_mem (n j : Nat) (h : j ∈ window n) : 2 ≤ j ∧ j+2 ≤ n := by
  obtain ⟨i,hi,he⟩ := List.mem_range'.mp h
  simp at he
  omega

theorem reverse_window (n : Nat) (hn : 3 ≤ n) :
    (window n).reverse = (window n).map (fun j => n-j) := by
  unfold window
  rw [List.reverse_range', List.range'_eq_map_range, List.map_map]
  apply List.map_congr_left
  intro i hi
  have := List.mem_range.mp hi
  simp only [Function.comp_apply]
  omega

/-- Sum of pointwise sums, now over exact rationals. -/
theorem sum_map_add_rat (l : List Nat) (f g : Nat → Rat) :
    (l.map (fun j => f j + g j)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp [Rat.add_zero]
  | cons j l ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_map_mul_rat (l : List Nat) (c : Rat) (f : Nat → Rat) :
    (l.map (fun j => c * f j)).sum = c * (l.map f).sum := by
  induction l with
  | nil => simp
  | cons j l ih => simp only [List.map_cons, List.sum_cons, ih]; grind

def conv (n m : Nat) (a : Nat → Rat) : Rat :=
    ((window n).map (fun j => (binom m j : Rat) * (a j * a (n-j)))).sum

/-- Symmetric rational weights with the exact binomial coefficient recurrence. -/
theorem conv_sym (n : Nat) (hn : 3 ≤ n) (a : Nat → Rat) :
    conv n n a = 2 * conv n (n-1) a := by
  unfold conv
  have hw (j : Nat) (hj : j ∈ window n) : a (n-j) * a (n-(n-j)) = a j * a (n-j) := by
    have hh := window_mem n j hj
    have he : n-(n-j)=j := by omega
    rw [he, Rat.mul_comm]
  have hr : ((window n).map (fun j => (binom (n-1) (n-j) : Rat)*(a j*a (n-j)))).sum =
      ((window n).map (fun j => (binom (n-1) j : Rat)*(a j*a (n-j)))).sum := by
    have he : (window n).map (fun j => (binom (n-1) (n-j) : Rat)*(a j*a (n-j))) =
        ((window n).reverse.map (fun j => (binom (n-1) j : Rat)*(a j*a (n-j)))) := by
      rw [reverse_window n hn, List.map_map]
      apply List.map_congr_left
      intro j hj
      simp only [Function.comp_apply, hw j hj]
    rw [he, List.map_reverse, List.sum_reverse]
  have he : (window n).map (fun j => (binom n j : Rat)*(a j*a (n-j))) =
      (window n).map (fun j => (binom (n-1) j : Rat)*(a j*a (n-j)) +
        (binom (n-1) (n-j) : Rat)*(a j*a (n-j))) := by
    apply List.map_congr_left
    intro j hj
    obtain ⟨h1,h2⟩ := window_mem n j hj
    have hh := binom_pascal_mirror (n-1) j (by omega) (by omega)
    have hN : n-1+1=n := by omega
    rw [hN] at hh
    rw [hh, Rat.intCast_add, Rat.add_mul]
  rw [he, sum_map_add_rat, hr]
  grind

theorem pow_add_rat (a : Rat) (i j : Nat) : a^(i+j) = a^i * a^j := by
  induction j with
  | zero => simp
  | succ j ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

def scaled (s : Rat) (a : Nat → Rat) (n : Nat) : Rat := s^(n-2) * a n

theorem conv_scale (n m : Nat) (hn : 4 ≤ n) (s : Rat) (a : Nat → Rat) :
    conv n m (scaled s a) = s^(n-4) * conv n m a := by
  unfold conv
  have he : (window n).map (fun j => (binom m j : Rat) * (scaled s a j * scaled s a (n-j))) =
      (window n).map (fun j => s^(n-4) * ((binom m j : Rat) * (a j * a (n-j)))) := by
    apply List.map_congr_left
    intro j hj
    have hh := window_mem n j hj
    have he : j-2+(n-j-2)=n-4 := by omega
    have hp := pow_add_rat s (j-2) (n-j-2)
    rw [he] at hp
    unfold scaled
    rw [hp]
    grind
  rw [he, sum_map_mul_rat]

/-- All-index implication of the source recurrence to the exact shifted Keel recurrence.
Parameter relation is denominator-free: u*s^2=t and s=1+t. -/
theorem source_to_keel (n : Nat) (hn : 4 ≤ n) (t s u : Rat)
    (hs : s=1+t) (hu : u*s^2=t) (a : Nat → Rat)
    (ha : a n = a (n-1) + (u/2)*conv n n a) :
    scaled s a n = (1+t)*scaled s a (n-1) + t*conv n (n-1) (scaled s a) := by
  rw [conv_scale n (n-1) hn, conv_sym n (by omega) a] at *
  unfold scaled
  have h1 : n-2=(n-1-2)+1 := by omega
  have h2 : n-2=(n-4)+2 := by omega
  have hp1 : s^(n-2)=s^(n-1-2)*s := by rw [h1, Rat.pow_succ]
  have hp2 : s^(n-2)=s^(n-4)*s^2 := by rw [h2, pow_add_rat]
  grind

/-- Source's empty-convolution row n=3, and Keel's shifted P_4=1+t. -/
theorem source_to_keel_base (t : Rat) (a : Nat → Rat) (h2 : a 2=1) (h3 : a 3=1) :
    scaled (1+t) a 2 = 1 ∧ scaled (1+t) a 3 = 1+t := by
  simp [scaled, h2,h3]

/-- The derivative multiplier under the affine change y=1+(t/(1+t))*z,
cleared of denominators. -/
theorem derivative_multiplier (t z : Int) :
    (1+t+t*z) * ((1+t+t*z)+(t-1)*(1+t)) =
      t * ((1+t)^2 + (1+t)^2*z + t*z^2) := by grind

/-- The zero-order multiplier under the same change, with cleared denominator. -/
theorem zeroth_multiplier (n t z : Int) :
    (n+1)*(1+t+t*z)+(t-n)*(1+t) = (1+t)^2+(n+1)*t*z := by grind

theorem gamma_cross_difference_rat (a b : Rat) :
    b*(1+a)^2-a*(1+b)^2 = (b-a)*(1-a*b) := by grind

theorem gamma_cross_positive (a b : Rat) (ha : -1 < a) (hab : a < b) (hb : b < 0) :
    0 < b*(1+a)^2-a*(1+b)^2 := by
  have h1 : 0 < 1+a := by grind
  have h2 : 0 < 1+b := by grind
  have h3 : 0 < -a := by grind
  have h4 : 0 < (-a)*(1+b) := Rat.mul_pos h3 h2
  have h5 : 0 < 1-a*b := by grind
  rw [gamma_cross_difference_rat]
  exact Rat.mul_pos (by grind) h5

/-- The order-preserving coordinate change on the right reciprocal half. -/
theorem gamma_strict_rat (a b : Rat) (ha : -1 < a) (hab : a < b) (hb : b < 0) :
    a/(1+a)^2 < b/(1+b)^2 := by
  have ha2 : 0 < (1+a)^2 := by
    have h : 0 < 1+a := by grind
    rw [show (1+a)^2=(1+a)*(1+a) by grind]
    exact Rat.mul_pos h h
  have hb2 : 0 < (1+b)^2 := by
    have h : 0 < 1+b := by grind
    rw [show (1+b)^2=(1+b)*(1+b) by grind]
    exact Rat.mul_pos h h
  apply (Rat.lt_div_iff hb2).mpr
  have h := gamma_cross_positive a b ha hab hb
  have he : a/(1+a)^2*(1+b)^2 = (a*(1+b)^2)/(1+a)^2 := by
    simp only [Rat.div_def]
    grind
  rw [he]
  apply (Rat.div_lt_iff ha2).mpr
  grind


end Ferroni9

#print axioms Ferroni9.binom_mirror
#print axioms Ferroni9.binom_pascal_mirror
#print axioms Ferroni9.reverse_window
#print axioms Ferroni9.conv_sym
#print axioms Ferroni9.conv_scale
#print axioms Ferroni9.source_to_keel
#print axioms Ferroni9.source_to_keel_base
#print axioms Ferroni9.derivative_multiplier
#print axioms Ferroni9.zeroth_multiplier
#print axioms Ferroni9.gamma_cross_difference_rat
#print axioms Ferroni9.gamma_cross_positive
#print axioms Ferroni9.gamma_strict_rat
