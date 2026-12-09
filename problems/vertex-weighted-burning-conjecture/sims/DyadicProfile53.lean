import Std

theorem binary_advance (r s u v w : Int) (hs : 1 ≤ s ∧ s ≤ 2)
    (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1) (hw : 0 ≤ w ∧ w ≤ 1) :
    2*r-1 ≤ 2*r+s-u-v+w ∧ 2*r+s-u-v+w ≤ 2*r+3 := by omega

theorem queried_offset_bounds (base x b d0 d1 d2 d3 : Int)
    (hbase : -8 ≤ base ∧ base ≤ 2) (hx : -6 ≤ x ∧ x ≤ 18)
    (hb : -2 ≤ b ∧ b ≤ 1) (h0 : 0 ≤ d0 ∧ d0 ≤ 1)
    (h1 : 0 ≤ d1 ∧ d1 ≤ 1) (h2 : 0 ≤ d2 ∧ d2 ≤ 1)
    (h3 : 0 ≤ d3 ∧ d3 ≤ 1) :
    let a := base+x
    let p := a-d0
    let A := p+1+d1+b
    let B := A-d2
    let C := B-d3+b
    (-20 ≤ a ∧ a ≤ 24) ∧ (-20 ≤ p+1 ∧ p+1 ≤ 24) ∧
    (-20 ≤ A ∧ A ≤ 24) ∧ (-20 ≤ B-1 ∧ B-1 ≤ 24) ∧
    (-20 ≤ C ∧ C ≤ 24) := by dsimp; omega

theorem separated_affine_coordinates (q m n c d : Int) (hq : 46 ≤ q)
    (hmn : m < n) (hc : -20 ≤ c ∧ c ≤ 24) (hd : -20 ≤ d ∧ d ≤ 24) :
    m*q+c+2 ≤ n*q+d := by
  have h : 0 ≤ (n-m-1)*q := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.one_mul] at h
  omega

theorem same_slope_difference (q m c d : Int) : (m*q+c)-(m*q+d)=c-d := by omega

theorem disjoint_bands (a q : Int) (ha : 2 ≤ a) (hq : a ≤ q ∧ q ≤ 2*a-2) :
    a ≤ q ∧ q ≤ 2*a-2 ∧
    2*a-1 ≤ 2*q-1 ∧ 2*q ≤ 4*a-4 ∧
    4*a-2 ≤ 4*q-2 ∧ 4*q+1 ≤ 8*a-7 := by omega

theorem band_count (H a t : Int) (hH : H=8*a-6+t) (ht : 0 ≤ t ∧ t≤7) :
    H-a=7*(a-1)+1+t ∧ 7*(2*a+2*t)=2*(H-a)+12*(1+t) := by omega

theorem tail_loss_bound (H a t : Int) (hH : H=8*a-6+t) (ht : 0 ≤ t ∧ t≤7) :
    7*(2*a+2*t)≤2*(H-a)+96 := by omega

theorem recurse_decreases (H a t : Nat) (hH : H+6=8*a+t) (h : 11≤H) :
    a<H ∧ 2≤H ∧ 8*(a-1)≤H-1 := by omega

theorem lp_deficit_suffices (B loss S : Int) (h : S ≤ B*B+2*B+1-loss) :
    S ≤ (B+1)*(B+1)-loss := by
  have hsq : (B+1)*(B+1)=B*B+2*B+1 := by simp [Int.add_mul,Int.mul_add]; omega
  omega

#print axioms binary_advance
#print axioms queried_offset_bounds
#print axioms separated_affine_coordinates
#print axioms same_slope_difference
#print axioms disjoint_bands
#print axioms band_count
#print axioms tail_loss_bound
#print axioms recurse_decreases
#print axioms lp_deficit_suffices
