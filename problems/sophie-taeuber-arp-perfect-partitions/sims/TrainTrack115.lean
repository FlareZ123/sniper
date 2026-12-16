import Std

/-! Integer scalar core of the edge-to-edge centrally symmetric obstruction.
The geometric train-track and counting arguments are proved separately. -/
namespace TrainTrack115

def area (a b c : Int) : Int := a*b+b*c+c*a

def det (p q : Int × Int) : Int := p.1*q.2-p.2*q.1

def uStep (b c : Int) : Int × Int := (-c,b+c)
def vStep (a c : Int) : Int × Int := (-a-c,c)
def wStep (a b : Int) : Int × Int := (-a,-b)

theorem uv_cross (a b c : Int) : det (uStep b c) (vStep a c) = area a b c := by
  simp [det,uStep,vStep,area]
  grind

theorem uw_cross (a b c : Int) : det (uStep b c) (wStep a b) = area a b c := by
  simp [det,uStep,wStep,area]
  grind

theorem vw_cross (a b c : Int) : det (vStep a c) (wStep a b) = area a b c := by
  simp [det,vStep,wStep,area]
  grind

theorem area_difference (a b c d : Int) : area a b d - area a b c = (a+b)*(d-c) := by
  unfold area
  grind

theorem product_difference (a b x y : Int) : x*y-a*b = (x-a)*y+a*(y-b) := by grind

theorem top_band (a b x y delta : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hx : a ≤ x) (hy : b ≤ y) (h : x*y-a*b ≤ delta) :
    (x-a)*y ≤ delta ∧ x*(y-b) ≤ delta := by
  have h1 : 0 ≤ a*(y-b) := Int.mul_nonneg ha (by omega)
  have h2 : 0 ≤ b*(x-a) := Int.mul_nonneg hb (by omega)
  have h3 := product_difference a b x y
  have h4 : x*y-a*b=x*(y-b)+b*(x-a) := by grind
  omega

theorem no_small_track_total (p h : Nat) (hp : p ≤ 1) (hs : p+3*h = 5) : False := by omega
theorem single_tile (p h : Nat) (hp : p ≤ 1) (hs : p+3*h = 3) : p=0 ∧ h=1 := by omega

-- Integer, no-real-power version of the final power comparison.
theorem large_delta (n d : Nat) (hn : 1 ≤ n) (h : n ≤ 18*d) : n^4 ≤ (18*d)^5 := by
  have hp := Nat.pow_le_pow_left h 4
  have he : (18*d)^4 ≤ (18*d)^5 := by
    have hd : 1 ≤ 18*d := by omega
    calc
      (18*d)^4 = (18*d)^4*1 := by simp
      _ ≤ (18*d)^4*(18*d) := Nat.mul_le_mul_left _ hd
      _ = (18*d)^5 := by grind
  exact Nat.le_trans hp he

theorem two_small_products (x y d : Nat) (hxy : x*y ≤ 2*d) (h : x ≤ y) :
    (x*x*y)^2 ≤ (2*d)^3 := by
  have hxx : x*x ≤ x*y := Nat.mul_le_mul_left x h
  have hh : x*x ≤ 2*d := Nat.le_trans hxx hxy
  have hp : (x*y)^2 ≤ (2*d)^2 := Nat.pow_le_pow_left hxy 2
  have hm := Nat.mul_le_mul hh hp
  calc
    (x*x*y)^2 = (x*x)*(x*y)^2 := by grind
    _ ≤ (2*d)*(2*d)^2 := hm
    _ = (2*d)^3 := by grind

#print axioms uv_cross
#print axioms uw_cross
#print axioms vw_cross
#print axioms area_difference
#print axioms top_band
#print axioms no_small_track_total
#print axioms single_tile
#print axioms large_delta
#print axioms two_small_products
end TrainTrack115
