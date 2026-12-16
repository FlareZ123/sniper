import Std.Tactic

/-- Exact defect of a nonempty interval, with the singleton-slot correction. -/
theorem binary_defect (r m wl wr wc a b : Int)
    (hm : m = a+b+wl+wr-wc) :
    (2*r+3)-m = (2-wl)+(2-wr)+(wc-1)+(r-a)+(r-b) := by omega

theorem zero_light_or_heavy (w : Int) :
    2-w = (2-w)+(2-w)+(w-1)-1 := by omega

/-- Starting at a heavy vertex, the two arm slacks dominate the odd capacity deficit. -/
theorem heavy_start_slack (r m wl wr wc a b : Int)
    (hm : m = a+b+wl+wr-wc) (hl : wl=2)
    (hr : 1<=wr) (hc : wc<=2) :
    2*r+1-m <= (r-a)+(r-b) := by omega

/-- Twice a half-length from a light center is 2*arm cost + 2*endpoint weight - 1. -/
theorem light_half_slack (r a w h : Int) (hw : 1<=w)
    (hh : h=2*a+2*w-1) : 2*r+1-h <= 2*(r-a) := by omega

/-- A scaled affine supporting-line estimate for odd slot capacities. -/
theorem odd_slot_line (r t : Nat) :
    2*r+1+2*(t-r) >= 2*t+1 := by omega

/-- Combine the two cluster penalties without charging the same slack twice.
    All variables may be integers scaled by a common denominator. -/
theorem joint_charge (s x y a b p q : Int)
    (hp : 2<=p) (hq : 2<=q) (hs : 0<=s)
    (hx : p*(x-a)<=s) (hy : q*(y-b)<=s) :
    x+y-a-b<=s := by
  have hx' : x-a<=s := by
    by_cases h : 0<=x-a
    · have h1 := Int.mul_le_mul_of_nonneg_right hp h
      omega
    · omega
  have hy' : y-b<=s := by
    by_cases h : 0<=y-b
    · have h1 := Int.mul_le_mul_of_nonneg_right hq h
      omega
    · omega
  by_cases hx0 : 0<=x-a
  · by_cases hy0 : 0<=y-b
    · have h1 := Int.mul_le_mul_of_nonneg_right hp hx0
      have h2 := Int.mul_le_mul_of_nonneg_right hq hy0
      omega
    · omega
  · omega

/-- A single cluster bound can be combined with a cardinality cap for the other anchor. -/
theorem one_charge (s x y a b p : Int)
    (hp : 1<=p) (hs : 0<=s) (hx : p*(x-a)<=s) (hy : y<=b) :
    x+y-a-b<=s := by
  by_cases h : 0<=x-a
  · have h1 := Int.mul_le_mul_of_nonneg_right hp h
    simp at h1
    omega
  · omega

/-- Defect accounting after endpoint, center, and unused-slot contributions. -/
theorem anchor_base (B k x y ell D s unused z endpoint heavy : Int)
    (hD : D>=endpoint+heavy+s-z+unused)
    (he : endpoint>=ell+k-1-x) (hh : heavy=k-y)
    (hz : z<=1) (hu : unused>=2*(B-k)) :
    D>=2*B-2+ell-x-y+s := by omega

theorem anchor_mass (B S D ell x y a b s : Int)
    (hD : D=B*B+2*B-1-S)
    (hb : D>=2*B-2+ell-x-y+s) (hc : x+y-a-b<=s) :
    S<=B*B+1-ell+a+b := by omega

theorem additive_one_mass (B S ell a b loss : Int)
    (hm : S<=B*B+1-ell+a+b)
    (h : a+b<=2*B+ell-loss) :
    S<=(B+1)*(B+1)-loss := by
  rw [Int.add_mul, Int.mul_add, Int.mul_add]
  simp
  omega

#print axioms binary_defect
#print axioms zero_light_or_heavy
#print axioms heavy_start_slack
#print axioms light_half_slack
#print axioms odd_slot_line
#print axioms joint_charge
#print axioms one_charge
#print axioms anchor_base
#print axioms anchor_mass
#print axioms additive_one_mass
