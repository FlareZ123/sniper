import Lean

/-! Rational/integer counting and parameter inequalities for the sharp edge-budget
nonbacktracking gap laws. Graph and electrical reductions are proved in the manuscript. -/
namespace NBEdgeBudget4

def C : Rat := 14004

/-- The two handshake/kernel inequalities used for the actual excess j=m-n. -/
theorem kernel_counts (b j k p : Nat) (hb : b ≤ 2*j) (hj : j ≤ k)
    (hp : p ≤ j+b) : b ≤ 2*k ∧ p ≤ 3*k := by omega

/-- The low-deficit path mass bound, with an arbitrary path-count upper bound. -/
theorem mass_conversion (n e m h F H : Rat) (hn : 0 ≤ n) (hm : 0 ≤ m)
    (he : 0 ≤ e) (_hF : 0 ≤ F) (hH : h ≤ H)
    (hcount : n/2 ≤ 4*e*m*h) (hs : e*n=C*F) :
    n*n ≤ 8*C*m*F*H := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hH (show 0 ≤ 4*e*m by grind [Rat.mul_nonneg])
  have h2 : n/2 ≤ 4*e*m*H := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 hn
  have hr : 4*e*m*H*n = 4*m*H*(e*n) := by grind
  rw [hr,hs] at h3
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (show (0:Rat) ≤ 2 by decide)
  grind [C]

/-- General graph: h is at most 8000F and at most 3k. -/
theorem general_count (n e m h F k : Rat) (hn : 0 ≤ n) (hm : 0 ≤ m)
    (he : 0 ≤ e) (hF : 0 ≤ F) (h1 : h ≤ 8000*F) (h2 : h ≤ 3*k)
    (hcount : n/2 ≤ 4*e*m*h) (hs : e*n=C*F) :
    n*n ≤ 896256000*m*F*F ∧ n*n ≤ 336096*m*k*F := by
  have ha := mass_conversion n e m h F (8000*F) hn hm he hF h1 hcount hs
  have hb := mass_conversion n e m h F (3*k) hn hm he hF h2 hcount hs
  constructor <;> grind [C]

/-- Bridgeless packing: h <=216 eps b makes the mass bound quadratic in eps. -/
theorem packed_count (n e m h F b : Rat) (hn : 0 ≤ n) (hm : 0 ≤ m)
    (he : 0 ≤ e) (hF : 0 ≤ F) (h1 : h ≤ 216*e*b)
    (hcount : n/2 ≤ 4*e*m*h) (hs : e*n=C*F) :
    n*n*n ≤ 1728*C*C*m*b*F*F := by
  have h := mass_conversion n e m h F (216*e*b) hn hm he hF h1 hcount hs
  have h2 := Rat.mul_le_mul_of_nonneg_right h hn
  grind [C]

/-- Two distinct constraints on the number of branch vertices. -/
theorem packed_budget (n e m h F b k : Rat) (hn : 0 ≤ n) (hm : 0 ≤ m)
    (he : 0 ≤ e) (hF : 0 ≤ F) (hh : h ≤ 216*e*b)
    (hcount : n/2 ≤ 4*e*m*h) (hs : e*n=C*F)
    (hb : b ≤ 7000*F) (hk : b ≤ 2*k) :
    n*n*n ≤ 12096000*C*C*m*F*F*F ∧
    n*n*n ≤ 3456*C*C*m*k*F*F := by
  have h := packed_count n e m h F b hn hm he hF hh hcount hs
  have hnon : 0 ≤ 1728*C*C*m*F*F := by
    have hpos : 0 ≤ (1728:Rat)*C*C*m := by
      have hc0 : 0 ≤ C := by unfold C; decide
      have hc : 0 ≤ (1728:Rat)*C*C := Rat.mul_nonneg (Rat.mul_nonneg (by decide) hc0) hc0
      exact Rat.mul_nonneg hc hm
    exact Rat.mul_nonneg (Rat.mul_nonneg hpos hF) hF
  have ha := Rat.mul_le_mul_of_nonneg_left hb hnon
  have hc := Rat.mul_le_mul_of_nonneg_left hk hnon
  constructor <;> grind [C]

/-- The literal finite sum-of-squares bound for balanced long path lengths. -/
theorem squares_sum (xs : List Rat) (u : Rat)
    (hx : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ u) :
    (xs.map (fun x => x*x)).sum ≤ u*xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := hx a (by simp)
    have hb := Rat.mul_le_mul_of_nonneg_left ha.2 ha.1
    have hc := ih (fun x h => hx x (by simp [h]))
    simp only [List.map_cons, List.sum_cons]
    grind

/-- Budget and vertex feasibility for the sparse triangular-ear choice. -/
theorem sparse_counts (n k s : Rat) (hs : 2 ≤ s)
    (hn : 8*s*s*s ≤ n) (hk : 2*s*s ≤ k) :
    3*s+3*s*s ≤ n ∧ s*(s+1) ≤ k := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hs (show 0 ≤ s by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right hs (show 0 ≤ s*s by exact Rat.mul_nonneg (by grind) (by grind))
  grind

/-- Sparse construction loss after the denominator n/s is introduced. -/
theorem sparse_loss (s N : Rat) (hs : 2 ≤ s) (hN : 8*s*s ≤ N) :
    3*s*s/2+9*s+5+23*N ≤ 25*N := by
  have hh := Rat.mul_le_mul_of_nonneg_left hs (show 0 ≤ s by grind)
  grind

/-- Dense construction: simultaneous feasibility of path interiors and edge budget. -/
theorem dense_counts (n k K f q h t : Rat)
    (hf0 : 0 ≤ f) (hf : f ≤ n/8) (hn : n ≤ k) (hK : K ≤ k)
    (hq : q ≤ f/2) (hh : h ≤ f) (hht : h*t ≤ f)
    (hcore : q*(q-3)/2 ≤ K/8) :
    q+3*h*t+h ≤ n ∧ q*(q-3)/2+h*(t+1) ≤ k := by grind

/-- The numerical dense-ear deficit bound from the separate analytic estimates. -/
theorem dense_loss (f a b c d : Rat) (hf : 0 ≤ f)
    (ha : a ≤ 7*f/4) (hb : b ≤ 42*f) (hc : c ≤ 704*f) (hd : d ≤ 384*f) :
    a+b+c+d ≤ 1200*f := by grind

/-- Unrestricted cactus loss with N=n/h, h>=1 and h<=sqrt(n)/4. -/
theorem cactus_loss (h N : Rat) (hN : 16*h ≤ N) (hn : 16 ≤ N) :
    2*h+1+2*N+11 ≤ 4*N := by grind

/-- Exact constants used in taking cube and square roots. -/
theorem constants : (896256000 : Nat)*(1+24524000) < 10^18 ∧
    (12096000 : Nat)*14004^2 < 10^27 ∧ (3456 : Nat)*14004^2 < 10^18 ∧
    (168048 : Nat)<10^9 ∧ (672192 : Nat)<10^9 ∧ (1200 : Nat)^3*4 < 2000^3 := by decide

#print axioms kernel_counts
#print axioms mass_conversion
#print axioms general_count
#print axioms packed_count
#print axioms packed_budget
#print axioms squares_sum
#print axioms sparse_counts
#print axioms sparse_loss
#print axioms dense_counts
#print axioms dense_loss
#print axioms cactus_loss
#print axioms constants
end NBEdgeBudget4
