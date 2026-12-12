import Std

/-! Arithmetic and binary-digit coverage for the improved rank-one cutoff.
The manuscript proves the analytic and group-theoretic bridges separately. -/
namespace RankOneMillion107
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 1024
set_option linter.unusedVariables false

-- A list of all subset sums of the binary digit weights 1,...,2^(d-1).
def digitSums : Nat → List Nat
  | 0 => [0]
  | d+1 => digitSums d ++ (digitSums d).map (fun x => x + 2^d)

theorem digit_cover (d n : Nat) (hn : n < 2^d) : n ∈ digitSums d := by
  induction d generalizing n with
  | zero =>
    simp at hn
    simp [digitSums, show n = 0 by omega]
  | succ d ih =>
    rw [digitSums, List.mem_append]
    rw [Nat.pow_succ] at hn
    by_cases h : n < 2^d
    · exact Or.inl (ih n h)
    · exact Or.inr (List.mem_map.mpr ⟨n-2^d, ih _ (by omega), by omega⟩)

-- Dyadic constants used for initial/refined near symmetry, spectral sampling,
-- and the global logarithmic binary extraction cost. j=floor(log_2 m).
theorem initial_log_gate (k : Nat) : 3200*(12*(20+k+1)+49) <= 2^(20+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2^(20+(k+1)) = 2^(20+k)*2 := by
      rw [show 20+(k+1)=20+k+1 by omega, Nat.pow_succ]
    rw [he]
    calc
      3200*(12*(20+(k+1)+1)+49) <= 3200*(2*(12*(20+k+1)+49)) := Nat.mul_le_mul_left _ (by omega)
      _ = (3200*(12*(20+k+1)+49))*2 := by ac_rfl
      _ <= 2^(20+k)*2 := Nat.mul_le_mul_right _ ih

theorem refined_log_gate (k : Nat) : 2304*(14*(20+k+1)+76) <= 2^(20+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2^(20+(k+1)) = 2^(20+k)*2 := by
      rw [show 20+(k+1)=20+k+1 by omega, Nat.pow_succ]
    rw [he]
    calc
      2304*(14*(20+(k+1)+1)+76) <= 2304*(2*(14*(20+k+1)+76)) := Nat.mul_le_mul_left _ (by omega)
      _ = (2304*(14*(20+k+1)+76))*2 := by ac_rfl
      _ <= 2^(20+k)*2 := Nat.mul_le_mul_right _ ih

theorem spectral_log_gate (k : Nat) : 10816*(4*(20+k+1)+1) <= 2^(20+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2^(20+(k+1)) = 2^(20+k)*2 := by
      rw [show 20+(k+1)=20+k+1 by omega, Nat.pow_succ]
    rw [he]
    calc
      10816*(4*(20+(k+1)+1)+1) <= 10816*(2*(4*(20+k+1)+1)) := Nat.mul_le_mul_left _ (by omega)
      _ = (10816*(4*(20+k+1)+1))*2 := by ac_rfl
      _ <= 2^(20+k)*2 := Nat.mul_le_mul_right _ ih

theorem digit_cost_gate (k : Nat) : 64*(20+k+1) <= 2^(20+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have he : 2^(20+(k+1)) = 2^(20+k)*2 := by
      rw [show 20+(k+1)=20+k+1 by omega, Nat.pow_succ]
    rw [he]
    calc
      64*(20+(k+1)+1) <= 64*(2*(20+k+1)) := Nat.mul_le_mul_left _ (by omega)
      _ = (64*(20+k+1))*2 := by ac_rfl
      _ <= 2^(20+k)*2 := Nat.mul_le_mul_right _ ih

-- For h>=64, a binary generating list of length <=(4/3) log_2 h
-- can be paired from a bin of density >4/5, with 2L<=h/3.
theorem dense_digit_gate (k : Nat) : 80*(6+k+1) <= 9*2^(6+k) ∧
    8*(6+k+1) <= 2^(6+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 6+(k+1)=6+k+1 by omega, Nat.pow_succ]
    constructor
    · calc
        80*(6+(k+1)+1) <= 2*(80*(6+k+1)) := by omega
        _ <= 2*(9*2^(6+k)) := Nat.mul_le_mul_left _ ih.1
        _ = 9*(2^(6+k)*2) := by ac_rfl
    · calc
        8*(6+(k+1)+1) <= 2*(8*(6+k+1)) := by omega
        _ <= 2*2^(6+k) := Nat.mul_le_mul_left _ ih.2
        _ = 2^(6+k)*2 := by ac_rfl

-- For h>=1024, density >3/5 in the signed envelope permits binary
-- digit pairing with at most eight exclusions per prior sign-orbit pair.
theorem signed_digit_gate (k : Nat) : 160*(10+k+1)+60 <= 3*2^(10+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 10+(k+1)=10+k+1 by omega, Nat.pow_succ]
    calc
      160*(10+(k+1)+1)+60 <= 2*(160*(10+k+1)+60) := by omega
      _ <= 2*(3*2^(10+k)) := Nat.mul_le_mul_left _ ih
      _ = 3*(2^(10+k)*2) := by ac_rfl

-- Initial and improved u/m bounds, using the dyadic gates above.
theorem square_ratio (m u d v : Int) (hm : 0 < m) (hu : 0 <= u)
    (hd : 0 < d) (hv : 0 <= v) (hnear : u*u <= m*v)
    (hgate : d*d*v <= m) : d*u <= m := by
  by_cases h : d*u <= m
  · exact h
  · have du : 0 <= d*u := Int.mul_nonneg (by omega) hu
    have d2 : 0 <= d*d := Int.mul_nonneg (by omega) (by omega)
    have p := Int.mul_pos (show 0 < d*u-m by omega) (show 0 < d*u+m by omega)
    have q := Int.mul_le_mul_of_nonneg_left hnear d2
    have r := Int.mul_le_mul_of_nonneg_right hgate (show 0 <= m by omega)
    grind

-- Large-kernel extraction: a+B<=7h/12, h<=m and h>=64.
theorem big_lift_payment (m h c : Int) (hh : 64 <= h) (hm : h <= m)
    (hc : 12*c >= 12*m-7*h) : m*m+2*m+5 < c*c+2*h*c+4*h := by
  have cpos : 0 <= c := by omega
  have p := Int.mul_nonneg (show 0 <= 12*c-12*m+7*h by omega)
    (show 0 <= 12*c+12*m-7*h by omega)
  have q := Int.mul_nonneg (show 0 <= 12*c-12*m+7*h by omega) (show 0 <= h by omega)
  have r := Int.mul_nonneg (show 0 <= m-h by omega) (show 0 <= 120*h-288 by omega)
  have h2 := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= h by omega)
  grind

-- Small kernels with distinct projected count at least 7m/8.
theorem small_uniform_lift (m h c : Int) (hm : 2^20 <= m) (hh : 2 <= h)
    (hc : 7*m <= 8*c) : m*m+2*m+5 < h*c*c := by
  have p := Int.mul_nonneg (show 0 <= 8*c-7*m by omega) (show 0 <= 8*c+7*m by omega)
  have c2 := Int.mul_nonneg (show 0 <= c by omega) (show 0 <= c by omega)
  have q := Int.mul_nonneg (show 0 <= h-2 by omega) c2
  have r := Int.mul_nonneg (show 0 <= m-100 by omega) (show 0 <= m by omega)
  grind

-- Large kernels with actual occupancy <=4h/5; c>=59m/64.
theorem large_uniform_lift (m h b c : Int) (hm : 2^20 <= m)
    (hh : 0 < h) (hb : 0 < b) (hcap : 5*b <= 4*h)
    (hc : 59*m <= 64*c) : b*(m*m+2*m+5) < h*c*c := by
  have p := Int.mul_nonneg (show 0 <= 64*c-59*m by omega) (show 0 <= 64*c+59*m by omega)
  have q := Int.mul_nonneg (show 0 <= m-100 by omega) (show 0 <= m by omega)
  have r : 4*(m*m+2*m+5) < 5*c*c := by grind
  have p1 := Int.mul_pos (show 0 < 5*c*c-4*(m*m+2*m+5) by omega) hh
  have p2 := Int.mul_nonneg (show 0 <= 4*h-5*b by omega) (show 0 <= m*m+2*m+5 by
    have := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= m by omega)
    omega)
  grind

-- Improved greedy accounting, in rational units (multiply by 40).
-- loss = (11L/10+77/10)+(9/4)(L+1)+27/4+2+3/40.
theorem exact_improved_loss (m u l : Int) (hm : 0 <= m) (hl : 0 <= l)
    (hu : 10*u*u <= m*(134*l+751)) : u*u <= m*(14*l+76) := by
  have p := Int.mul_nonneg hm (show 0 <= 10*(14*l+76)-(134*l+751) by omega)
  grind

-- Quantitative decay in the early and late greedy stages.
theorem greedy_ratios : (18:Nat)*25 > 441 ∧ 7*400 > 2601 ∧
    4*847 < 9*400 := by decide

-- Gap in a small kernel using total duplicate excess <=6h.
theorem small_kernel_gap (a h k : Int) (ha : 262144 <= a)
    (hh : 2 <= h) (hH : h < 1024) (hk : a-6*h <= k) : 10*a <= 9*(k-1)*h := by
  have hkpos : 1 <= k := by omega
  have p := Int.mul_le_mul_of_nonneg_left hh (show 0 <= k-1 by omega)
  rw [show 9*(k-1)*h = 9*((k-1)*h) by ac_rfl]
  omega

-- Gap for k>=3 using signed density <=3/5.
theorem large_kernel_gap (a h k : Int) (hh : 0 <= h) (hk : 3 <= k)
    (hcap : 5*a <= 3*k*h) : 10*a <= 9*(k-1)*h := by
  have p := Int.mul_nonneg (show 0 <= k-3 by omega) hh
  grind

-- Proper-sum lower bound: either a period's cardinality or Kneser.
theorem kneser_fraction (x y h z : Int) (h1 : h <= z)
    (h2 : 5*(x+y) <= 3*(z+h)) : 5*(x+y) <= 6*z := by omega

-- A0 contains at least 7/8 of A and an outlier contributes a disjoint translate.
theorem arc_extension (a a0 z : Int) (ha : 262144 <= a) (ha0 : 7*a <= 8*a0)
    (hz : 3*z >= 8*a0-3*1024) : 25*a < 12*z := by omega

-- Exactly three projected values -r,0,r, with fiber sizes x,y,x.
theorem three_fibers (a x y z u : Int) (ha : 262144 <= a)
    (he : a=2*x+y) (hz1 : 2*x<=z) (hz2 : 2*y<=z)
    (hu : 6*u >= 5*(6*x+2*y+z)-30*1024) : 25*a < 12*u := by omega

-- Paired fraction >=5/6 implies enough ambient room and no-wrap margin.
theorem descendant_room (s p n b bc : Int) (hs : 0 <= s)
    (hp : 5*s <= 6*p) (hb : s*s <= 4*b) (hc : p*p <= 2*bc)
    (hn : b+bc <= n) : 43*s*s <= 72*n := by
  have hp0 : 0 <= p := by omega
  have q := Int.mul_nonneg (show 0 <= 6*p-5*s by omega) (show 0 <= 6*p+5*s by omega)
  grind

theorem no_wrap (s j u n : Int) (hs : 109 <= s)
    (hj : 12*j <= 13*s+12) (hu : 2*u <= 2*s*j-s*(s-1))
    (hn : 43*s*s <= 72*n) : u < n := by
  have p := Int.mul_nonneg (show 0 <= s by omega) (show 0 <= 13*s+12-12*j by omega)
  have q := Int.mul_pos (show 0 < s-108 by omega) (show 0 < s by omega)
  grind

-- Word-ball slope g=2s+floor(s/12), boundary >=(26/25)s.
theorem boundary_increment (s g b a : Int) (hs : 131072 <= s)
    (glo : 25*s-12 <= 12*g) (ghi : g <= 3*s)
    (hb : s*s <= 4*b) (ha : 0 <= a) (pay : g*b <= a*(2*b+4*g)) :
    26*s <= 25*a := by
  have sp : 0 < s := by omega
  have gp : 0 < g := by omega
  have bp : 0 < b := by
    have := Int.mul_pos sp sp
    omega
  have h : g <= 2*a+72 := by
    by_cases h : g <= 2*a+72
    · exact h
    · have p := Int.mul_pos (show 0 < g-2*a-72 by omega) bp
      have q := Int.mul_pos (show 0 < g-2*a by omega) gp
      have r := Int.mul_nonneg (show 0 <= 3*s-g by omega) (show 0 <= 3*s+g by omega)
      grind
  omega

-- R=ceil(m/8), s0>=m/2. Deficit <=R^2/4, whereas eta=1/25
-- times the triangular difference exceeds R^2/4.
theorem cutoff_descent (m r s : Int) (hm : 2^20 <= m) (hr : 0 <= r)
    (rlo : m <= 8*r) (rhi : 8*r < m+8) (hs : m <= 2*s) :
    131072 <= r ∧ 2*s*(s+1) > 27*r*r+2*r := by
  have spos : 0 <= s := by omega
  have p := Int.mul_pos (show 0 < m+8-8*r by omega) (show 0 < m+8+8*r by omega)
  have q := Int.mul_nonneg (show 0 <= 2*s-m by omega) (show 0 <= 2*s+m by omega)
  have t := Int.mul_nonneg (show 0 <= m-1000 by omega) (show 0 <= m by omega)
  grind

#print axioms digit_cover
#print axioms initial_log_gate
#print axioms refined_log_gate
#print axioms spectral_log_gate
#print axioms digit_cost_gate
#print axioms dense_digit_gate
#print axioms signed_digit_gate
#print axioms square_ratio
#print axioms big_lift_payment
#print axioms small_uniform_lift
#print axioms large_uniform_lift
#print axioms exact_improved_loss
#print axioms greedy_ratios
#print axioms small_kernel_gap
#print axioms large_kernel_gap
#print axioms kneser_fraction
#print axioms arc_extension
#print axioms three_fibers
#print axioms descendant_room
#print axioms no_wrap
#print axioms boundary_increment
#print axioms cutoff_descent
end RankOneMillion107
