import Lean

namespace ParallelSuppressedCore42

/-- Minimum cut-minus-component budget for an even 4-edge-connected core. -/
def g (d : Nat) : Nat := d - 2 * (d / 4)

theorem cut_budget (d : Nat) (h : 4 ≤ d) : 2 ≤ g d := by
  unfold g
  omega

theorem cut_budget6 (d : Nat) (h : 6 ≤ d) : 4 ≤ g d := by
  unfold g
  omega

theorem cut_budget10 (d : Nat) (h : 10 ≤ d) : 6 ≤ g d := by
  unfold g
  omega

theorem cut_half (d : Nat) : d / 2 ≤ g d := by
  unfold g
  omega

theorem rounded_deficit (D : Int) (hm : D % 4 = 0) (hb : -2 ≤ D) : 0 ≤ D := by
  omega

/-- h=5,...,9; leaves-only budget after choosing the cheaper sector. -/
theorem small_leaf_star (h k d : Nat) (hh : 5 ≤ h ∧ h ≤ 9)
    (hk : 2*k ≤ h) (hd : h*k ≤ d) (he : d % 2 = 0) :
    4*k ≤ g d + 2 := by
  unfold g
  have H : h = 5 ∨ h = 6 ∨ h = 7 ∨ h = 8 ∨ h = 9 := by omega
  rcases H with H|H|H|H|H <;> subst h <;> omega

/-- Same range, center included; zero center spin. -/
theorem small_zero_center (h k d : Nat) (hh : 5 ≤ h ∧ h ≤ 9)
    (hk : 2*k ≤ h) (hd : h + (h-2)*k ≤ d) (he : d % 2 = 0) :
    4*k ≤ g d + 2 := by
  unfold g
  have H : h = 5 ∨ h = 6 ∨ h = 7 ∨ h = 8 ∨ h = 9 := by omega
  rcases H with H|H|H|H|H <;> subst h <;> omega

/-- Same range, costly center and aligned edges to every costly leaf. -/
theorem small_expensive_center (h k d : Nat) (hh : 5 ≤ h ∧ h ≤ 9)
    (hk : 2*k ≤ h) (hd : h + (h-2)*k ≤ d) (he : d % 2 = 0) :
    4 + 4*k ≤ g d + 2*k + 2 := by
  unfold g
  have H : h = 5 ∨ h = 6 ∨ h = 7 ∨ h = 8 ∨ h = 9 := by omega
  rcases H with H|H|H|H|H <;> subst h <;> omega

/-- Large minimum restrictive degree: sign-free cut estimates. -/
theorem large_leaf_star (h t k d : Nat) (hh : 10 ≤ h) (hk : k ≤ t)
    (hd : h*t ≤ d) : 4*k ≤ g d := by
  have hl := Nat.mul_le_mul_right t hh
  have hb := cut_half d
  omega

theorem large_center_star (h t k d : Nat) (hh : 10 ≤ h) (hk : k ≤ t)
    (hd : h + (h-2)*t ≤ d) : 4 + 4*k ≤ g d := by
  have h8 : 8 ≤ h-2 := by omega
  have hl := Nat.mul_le_mul_right t h8
  have hb := cut_half d
  omega

/-- If all three pins are costly, one favorable side pays eight. -/
theorem favorable_triple (d q : Nat) (hd : 4 ≤ d) (hq : q ≤ 1) :
    (0 : Int) - 2 ≤ (d : Int) - 2*q - 12 + 8 := by omega

/-- Special bundle star: two aligned edges suffice for cut >=8. -/
theorem triple_cut8 (d q b : Nat) (hd : 8 ≤ d) (hq : q ≤ 1) (hb : 2 ≤ b) :
    (-2 : Int) ≤ (d : Int) - 2*q - 12 + 2*b := by omega

theorem triple_cut6 (d q b : Nat) (hd : 6 ≤ d) (hq : q ≤ 1) (hb : 3 ≤ b) :
    (-2 : Int) ≤ (d : Int) - 2*q - 12 + 2*b := by omega

theorem triple_cut4 (d q b : Nat) (hd : 4 ≤ d) (hq : q ≤ 1) (hb : 4 ≤ b) :
    (-2 : Int) ≤ (d : Int) - 2*q - 12 + 2*b := by omega

/-- At least two of >=3 parallel edges can be aligned. -/
theorem parallel_majority (r u : Nat) (hr : 3 ≤ r) (hu : u ≤ r) :
    2 ≤ u ∨ 2 ≤ r-u := by omega

/-- For a cut-four special triple, >=4 leaf-leaf edges allow four penalties. -/
theorem parallel_four (r u : Nat) (hr : 4 ≤ r) (hu : u ≤ r) :
    4 ≤ 2+u ∨ 4 ≤ 1+(r-u) := by omega

/-- Degree-four hub, low-one sector, unique path bit x and three complementary bits. -/
theorem low_one_hub (x N : Nat) (hx : x ≤ 1) (_hN : N ≤ 1) :
    (2 + (3-2*x) + 2*N) % 4 = (1+2*((x+N)%2)) % 4 := by
  have H : x=0 ∨ x=1 := by omega
  rcases H with H|H <;> subst x <;> omega

/-- Rigid degree-two vertex in the same low-one sector. -/
theorem low_one_interior (x N : Nat) (_hx : x ≤ 1) (_hN : N ≤ 1) :
    (1+2*x+2*N)%4 = (1+2*((x+N)%2))%4 := by omega

/-- Opposite negative-loop indicators separate the two high values. -/
theorem low_one_distinct (x N : Nat) (_hx : x ≤ 1) (hN : N ≤ 1) :
    (1+2*((x+N)%2))%4 ≠ (1+2*((x+(1-N))%2))%4 := by omega

/-- Degree-two, low-zero: the red count is one. -/
theorem low_zero_interior (r N : Nat) (hr : r ≤ 2) (hN : N ≤ 1)
    (hp : (1+r+2*N)%2=0) : r=1 ∧ (1+r+2*N)%4=2*(1-N) := by omega

/-- Two congruent odd path lengths contribute even numbers of color-one interiors. -/
theorem special_color_count (m n : Nat) (hm : m%2=1) (hn : n%2=1)
    (hc : m%4=n%4) :
    ((m/2)+(n/2))%2=0 ∧ (((m+1)/2)+((n+1)/2))%2=0 := by omega

end ParallelSuppressedCore42
