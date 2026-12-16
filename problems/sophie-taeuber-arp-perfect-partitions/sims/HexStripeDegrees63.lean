import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexStripeDegrees63

-- A finite interval monotonicity model. The real proof uses rational
-- coefficient slopes; multiplying by the fixed interpolation denominator
-- makes these integers.
def monoOn (f : Int → Int) (lo hi : Int) : Prop :=
  ∀ a b, lo ≤ a → a ≤ b → b ≤ hi → f a ≤ f b

theorem clamp (f : Int → Int) (lo hi a b x k : Int)
    (hm : monoOn f lo hi) (hlo : lo ≤ a) (hhi : b ≤ hi)
    (hax : a ≤ x) (hxb : x ≤ b) (ha : f a=k) (hb : f b=k) : f x=k := by
  have h1 := hm a x hlo hax (by omega)
  have h2 := hm x b (by omega) hxb hhi
  omega

-- At a hole, the forward/backward coefficient slopes of that residue
-- agree, and a horizontal edge fixes one to an adjacent residue slope
-- plus a constant contribution from the higher coefficients.
theorem backward_contact (v w c k : Int) (hflat : v=w) (hcontact : w=k+c) :
    v=k+c := by omega
theorem edge_clamp (f g : Int → Int) (lo hi a b x k c : Int)
    (hm : monoOn f lo hi) (hlo : lo ≤ a) (hhi : b ≤ hi)
    (hax : a ≤ x) (hxb : x ≤ b)
    (ha : f a=g a+c) (hb : f b=g b+c)
    (hga : g a=k) (hgb : g b=k) : f x=k+c := by
  exact clamp f lo hi a b x (k+c) hm hlo hhi hax hxb (by omega) (by omega)

-- Four columns: the high-X odd column 1 has a flat Y coefficient.
-- Contacts at both even hole types flatten the even columns; two
-- additional interior contacts flatten the remaining odd column 3.
-- The +/-1 in the backward contacts corresponds to the row preceding
-- a hole. All fixed contributions from higher coefficients are offsets.
theorem four_column_propagation
    (f0 f1 f2 f3 : Int → Int) (lo hi a0 b0 a2 b2 a b x k c01 c21 c03 : Int)
    (m0 : monoOn f0 lo hi) (m1 : monoOn f1 lo hi)
    (m2 : monoOn f2 lo hi) (m3 : monoOn f3 lo hi)
    (h0 : lo ≤ a0) (h1 : lo ≤ a2-1)
    (h2 : b0 ≤ hi) (h3 : b2 ≤ hi)
    (h4 : a0 ≤ a) (h5 : a2 ≤ a-1)
    (h6 : a ≤ x) (h7 : x ≤ b-1)
    (h8 : b ≤ b0) (h9 : b ≤ b2)
    (f1lo : f1 lo=k) (f1hi : f1 hi=k)
    (c0a : f0 a0=f1 a0+c01) (c0b : f0 b0=f1 b0+c01)
    (c2a : f2 a2=f1 (a2-1)+c21) (c2b : f2 b2=f1 (b2-1)+c21)
    (c3a : f3 (a-1)=f0 a+c03) (c3b : f3 (b-1)=f0 b+c03) :
    f0 x=k+c01 ∧ f1 x=k ∧ f2 x=k+c21 ∧ f3 x=k+c01+c03 := by
  have z1 : ∀ t, lo ≤ t → t ≤ hi → f1 t=k := by
    intro t ht1 ht2
    exact clamp f1 lo hi lo hi t k m1 (by omega) (by omega) ht1 ht2 f1lo f1hi
  have z0 : ∀ t, a0 ≤ t → t ≤ b0 → f0 t=k+c01 := by
    intro t ht1 ht2
    apply clamp f0 lo hi a0 b0 t (k+c01) m0 h0 h2 ht1 ht2
    · have h := z1 a0 (by omega) (by omega); omega
    · have h := z1 b0 (by omega) (by omega); omega
  have z2 : ∀ t, a2 ≤ t → t ≤ b2 → f2 t=k+c21 := by
    intro t ht1 ht2
    apply clamp f2 lo hi a2 b2 t (k+c21) m2 (by omega) h3 ht1 ht2
    · have h := z1 (a2-1) (by omega) (by omega); omega
    · have h := z1 (b2-1) (by omega) (by omega); omega
  have za := z0 a (by omega) (by omega)
  have zb := z0 b (by omega) (by omega)
  have z3 : f3 x=k+c01+c03 := by
    apply clamp f3 lo hi (a-1) (b-1) x (k+c01+c03) m3 (by omega) (by omega) (by omega) (by omega)
    · omega
    · omega
  exact ⟨z0 x (by omega) (by omega),z1 x (by omega) (by omega),z2 x (by omega) (by omega),z3⟩

-- Exact coefficient identities for the positive-area polynomial relation.
structure Shape where
  x : Int
  y : Int
  c : Int
  e : Int

def area (s : Shape) : Int := 2*s.x*s.y-s.c*s.c-s.e*s.e
def bil (u v : Shape) : Int := u.x*v.y+u.y*v.x-u.c*v.c-u.e*v.e

def quadAt (u v w : Shape) (t : Int) : Shape :=
  ⟨u.x+t*v.x+t*t*w.x,u.y+t*v.y+t*t*w.y,u.c+t*v.c+t*t*w.c,u.e+t*v.e+t*t*w.e⟩

theorem quadratic_expansion (u v w : Shape) (t : Int) :
    area (quadAt u v w t) = area u + 2*t*bil u v +
      t*t*(2*bil u w+area v) + 2*t*t*t*bil v w + t*t*t*t*area w := by
  cases u; cases v; cases w; simp [area,bil,quadAt]; grind

-- Coefficient at degree four of an area polynomial of degree eight.
-- The full degree-four identity can be read by multiplying the two
-- Laurent-free coefficient arrays; no polynomial library is assumed.
def coeff4 (u v w z s : Shape) : Int :=
  2*(u.x*s.y+v.x*z.y+w.x*w.y+z.x*v.y+s.x*u.y) -
  (2*u.c*s.c+2*v.c*z.c+w.c*w.c) -
  (2*u.e*s.e+2*v.e*z.e+w.e*w.e)

theorem fourth_coefficient (u v w z s : Shape) :
    coeff4 u v w z s = 2*bil u s+2*bil v z+area w := by
  cases u; cases v; cases w; cases z; cases s; simp [coeff4,bil,area]; grind

-- Algebra behind the lower bound B(s,v) >= c sqrt(A)|v|.
-- Lorentz coordinates t=X+Y, z=(X-Y,sqrt(2)C,sqrt(2)E).
-- For null v, |z_v|=t_v; if q(s)>0 then t_s^2-|z_s|^2=2q(s).
theorem rationalized_lorentz_gap (t z q : Int) (h : t*t-z*z=2*q) :
    (t-z)*(t+z)=2*q := by grind

-- For R^2*L^(m-1) <= sqrt(AK) with 3 log L=2 log R.
-- Here logarithms are abstract cleared exponents, m=2 or 4.
theorem radius_power_quadratic (r l a k : Int) (h : 3*l=2*r)
    (hr : 4*r+2*l≤a+k) : 16*r≤3*(a+k) := by omega
theorem radius_power_sextic (r l a k : Int) (h : 3*l=2*r)
    (hr : 4*r+6*l≤a+k) : 8*r≤a+k := by omega

#print axioms clamp
#print axioms backward_contact
#print axioms edge_clamp
#print axioms four_column_propagation
#print axioms quadratic_expansion
#print axioms fourth_coefficient
#print axioms rationalized_lorentz_gap
#print axioms radius_power_quadratic
#print axioms radius_power_sextic
end HexStripeDegrees63
