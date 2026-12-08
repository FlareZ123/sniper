import Std.Tactic

-- A rigid private normal has degree two and exactly one red incidence.
theorem private_rigid_parity (D L : Nat) :
    ((D+2*L+1)/2-L)%2 = ((D+1)/2)%2 := by omega

theorem residual_two_stubs (D q : Nat) (hd : D%4=1) (hq : q+2=D) :
    q%2=1 ∧ (q-1)%2=0 ∧ ((D-1)/2)%2=0 := by omega

theorem choose_target (x y : Nat) (h : 3 <= x+y) : 2<=x ∨ 2<=y := by omega

-- The high bits in the two-root case agree when the spins are opposite.
theorem opposite_high (s : Int) (h : s%4=1) :
    ((s-1)/4)%2 = ((-s+1)/4)%2 := by omega

theorem aligned_three_flip (q : Int) (h : q%4=1) :
    ((2-q)-1)/4%2 ≠ ((6-q)-1)/4%2 := by omega

theorem two_flip_parity (x : Int) (h : x=0 ∨ x=1) :
    (2*(1-x)-2*x)%2=0 ∧
    (2*(2*(1-x)-2*x))%8=4 := by omega

-- Integer upper bounds of the two forced-count residues (7 or 3 mod 8).
def max0 (q r : Int) := q-r-(q-r-7)%8
def max1 (q r : Int) := q-r-(q-r-3)%8

theorem rich_one (q : Int) (h : 8<=q) :
    0<=max0 q 1 ∧ 0<=max1 q 1 ∧ q < max0 q 1+max1 q 1+2 := by
  unfold max0 max1
  omega

theorem rich_two (q : Int) (h : 9<=q) (h12 : q≠12) :
    0<=max0 q 2 ∧ 0<=max1 q 2 ∧ q < max0 q 2+max1 q 2+2 := by
  unfold max0 max1
  omega

theorem rich_three (q : Int) (h : 14<=q) :
    0<=max0 q 3 ∧ 0<=max1 q 3 ∧ q < max0 q 3+max1 q 3+2 := by
  unfold max0 max1
  omega

theorem row_nonempty (q A B a b c d : Nat) (h : q=a+b+c+d) (hAB : q<A+B+2) :
    (a<=A ∨ b<=B) ∧ (c<=A ∨ d<=B) := by omega

theorem no_opposite_locked_rows (q A B a b c d : Nat) (h : q=a+b+c+d)
    (hAB : q<A+B+2) : ¬ (a>A ∧ d>B) ∧ ¬ (b>B ∧ c>A) := by omega

theorem residual_center (h p : Int) (hh : h%2=0 ∨ h%4=3) :
    ∃ z : Int, -3<=z ∧ z<=3 ∧ (1-h+4*p-z)%8=0 := by
  let r := (1-h+4*p)%8
  have hr : r≠4 := by omega
  by_cases h3 : r<=3
  · exact ⟨r, by omega, h3, by omega⟩
  · exact ⟨r-8, by omega, by omega, by omega⟩

theorem residual_center_zero (h : Int) (hh : h%4=1) :
    ∃ p : Int, (p=0 ∨ p=1) ∧ (1-h+4*p)%8=0 := by
  by_cases h8 : h%8=1
  · exact ⟨0, Or.inl rfl, by omega⟩
  · exact ⟨1, Or.inr rfl, by omega⟩

#print axioms private_rigid_parity
#print axioms residual_two_stubs
#print axioms choose_target
#print axioms opposite_high
#print axioms aligned_three_flip
#print axioms two_flip_parity
#print axioms rich_one
#print axioms rich_two
#print axioms rich_three
#print axioms row_nonempty
#print axioms no_opposite_locked_rows
#print axioms residual_center
#print axioms residual_center_zero
