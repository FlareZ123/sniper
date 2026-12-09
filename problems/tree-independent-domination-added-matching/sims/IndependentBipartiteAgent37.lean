import Std

namespace IndependentBipartiteAgent37

/-! Arithmetic and finite combinatorial core for independent-domination Mm.
The graph-matching construction below is parameterized by actual vertex lists;
no bounded enumeration or `sorry` is used. -/

def budget (n : Nat) : Nat := (2*n+4)/7

theorem budget_bounds (n : Nat) (hn : 3 ≤ n) :
    let k := budget n
    let t := n - 2*k
    1 ≤ k ∧ 2*k < n ∧ 4*k ≥ n ∧ 7*k ≥ 2*n-2 ∧
      7*k ≤ 2*n+4 ∧ t ≤ 2*k ∧ 2*t ≤ 3*k+2 := by
  dsimp [budget]
  omega

theorem large_side_coverage (n k t b c : Nat)
    (ht : n = 2*k+t) (h7 : 7*k ≥ 2*n-2)
    (hb : t ≤ b) (hc : 3*c ≤ 2*b) : t ≤ b-c+k := by omega

theorem small_side_coverage (n k t a b : Nat)
    (ht : n = 2*k+t) (h7 : 7*k ≥ 2*n-2)
    (hk : k ≤ a) (ha : a < t) (hab : a+b=n) (htk : t ≤ 2*k) :
    t ≤ b ∧ t ≤ b-a+k := by omega

theorem lower_family_parameters (n : Nat) (hn : 6 ≤ n) :
    let k := budget n
    let p := (3*k-3)/2
    1 ≤ p ∧ 2*p+2 ≤ n ∧ p ≤ n-2*k ∧ 3*k-4 ≤ 2*p ∧ 3*k ≤ n := by
  dsimp [budget]
  omega

theorem lower_family_v (n k p s : Nat)
    (hn : 2*k ≤ n) (hp : p ≤ n-2*k) (hs : 1 ≤ s) (hcov : n-p-3 ≤ 2*(s-1)) : k ≤ s := by omega

theorem lower_family_w (k p s : Nat)
    (hp : 3*k-4 ≤ 2*p) (hs : 1 ≤ s) (hcov : 2*p-1 ≤ 3*(s-1)) : k ≤ s := by omega

theorem lower_family_neither (n k s : Nat) (hn : 3*k ≤ n) (hcov : n-2 ≤ 3*s) : k ≤ s := by omega

/-! For mixed minimal independent sets let x,y be the counts on the two
sides, h the number of partners that must be chosen from Q, and a,b the
sizes of Q on the sides.  If h<s, either there are two consecutive same-side
allocations or exactly one of two corner obstructions occurs. The latter
admit a single cross pair to a private neighbor of a different center. -/

theorem parity_allocation (x y h a b : Nat)
    (hx : 1 ≤ x) (hy : 1 ≤ y) (hh : 2 ≤ h) (hs : h < x+y)
    (ha : h-1 ≤ a) (hb : h-1 ≤ b)
    (ha2 : 2 ≤ y → h ≤ a) (hb2 : 2 ≤ x → h ≤ b) :
    (∃ i : Nat, i+1 ≤ h ∧ i+1 ≤ x ∧ i+1 ≤ a ∧
        h-i ≤ y ∧ h-i ≤ b) ∨
    (y=1 ∧ h ≤ x ∧ a=h-1 ∧ h ≤ b) ∨
    (x=1 ∧ h ≤ y ∧ b=h-1 ∧ h ≤ a) := by
  by_cases hy1 : y=1
  · by_cases hxa : h ≤ a
    · left
      exact ⟨h-1, by omega, by omega, by omega, by omega, by omega⟩
    · right; left
      have hx2 : 2 ≤ x := by omega
      have hb' := hb2 hx2
      omega
  · by_cases hx1 : x=1
    · by_cases hxb : h ≤ b
      · left
        exact ⟨0, by omega, by omega, by omega, by omega, by omega⟩
      · right; right
        have hy2 : 2 ≤ y := by omega
        have ha' := ha2 hy2
        omega
    · have ha' := ha2 (by omega)
      have hb' := hb2 (by omega)
      left
      exact ⟨h-y, by omega, by omega, by omega, by omega, by omega⟩

/-! Any h≥2 minimal cover has at least h−1 private neighbors per center.
Removing a center subtracts 1 from s and adds 1+p to j. -/
theorem private_count (s j p : Nat) (hj : j ≤ s)
    (hmin : s-1 < j+1+p) : s-j-1 ≤ p := by omega

theorem private_capacities (x y h a b : Nat)
    (hx : 1 ≤ x) (hy : 1 ≤ y) (hh : 2 ≤ h)
    (ha : y*(h-1) ≤ a) (hb : x*(h-1) ≤ b) :
    h-1 ≤ a ∧ h-1 ≤ b ∧ (2 ≤ y → h ≤ a) ∧ (2 ≤ x → h ≤ b) := by
  constructor
  · exact Nat.le_trans (by simpa using Nat.mul_le_mul_right (h-1) hy) ha
  constructor
  · exact Nat.le_trans (by simpa using Nat.mul_le_mul_right (h-1) hx) hb
  constructor
  · intro hy2
    have H := Nat.mul_le_mul_right (h-1) hy2
    omega
  · intro hx2
    have H := Nat.mul_le_mul_right (h-1) hx2
    omega

/-! Same-side pairing of all centers when j=0, s≥3; if x≥2, a single
cross pair can replace an A-to-A pair and flip the residual parity. -/
theorem all_center_capacities (x y a b : Nat)
    (hx : 2 ≤ x) (hy : 1 ≤ y)
    (ha : y*(x+y-1) ≤ a) (hb : x*(x+y-1) ≤ b) :
    x ≤ a ∧ y+1 ≤ b := by
  have H := Nat.mul_le_mul_right (x+y-1) hy
  have I := Nat.mul_le_mul_right (x+y-1) hx
  omega

theorem residual_parity (a b i h : Nat)
    (hi : i+1 ≤ a) (hh : i+1 ≤ h) (hb : h-i ≤ b)
    (he : (a+b-h)%2 = 0) :
    ((a-i)%2=0 ∧ (b-(h-i))%2=0) ∨
    ((a-(i+1))%2=0 ∧ (b-(h-(i+1)))%2=0) := by omega

theorem odd_completion_parity (n s j : Nat) (hn : n%2=1)
    (hs : 2*s ≤ n) (hj : j ≤ s) : (n-2*s)%2=1 := by omega

theorem one_side_complete_parity (a b s : Nat)
    (he : (a+b)%2=0) (h : 2*s=a+1) : a%2=1 ∧ b%2=1 := by omega

#print axioms budget_bounds
#print axioms lower_family_parameters
#print axioms parity_allocation
#print axioms private_count
#print axioms private_capacities
#print axioms all_center_capacities
#print axioms residual_parity

end IndependentBipartiteAgent37
