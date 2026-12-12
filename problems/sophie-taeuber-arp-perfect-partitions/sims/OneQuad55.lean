import Lean

namespace OneQuad55

-- All lengths are in the triangular lattice's primitive units.
def K (a b c t : Int) : Int := t*t+2*t*(a+b+c)+2*(a*b+b*c+c*a)

theorem normal_product_identity (a b c t : Int) :
    K a b c t + t*t = 2*(a+t)*(b+t)+2*c*(a+b+t) := by
  simp [K]
  grind

theorem normal_product_bound (a b c t : Int)
    (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) (ht : 0 <= t) :
    (a+t)*(b+t) <= K a b c t := by
  have h1 := Int.mul_nonneg ha hb
  have h2 := Int.mul_nonneg ha ht
  have h3 := Int.mul_nonneg hb ht
  have h4 := Int.mul_nonneg hc (show 0 <= a+b+t by omega)
  have he := normal_product_identity a b c t
  have hf : (a+t)*(b+t) = a*b+a*t+b*t+t*t := by grind
  have he2 : K a b c t + t*t = 2*((a+t)*(b+t))+2*(c*(a+b+t)) := by grind
  omega

theorem pentagon_identity (a b t : Int) :
    K a b 0 t = 2*(a+t)*(b+t)-t*t := by
  simp [K]
  grind

theorem pentagon_drop_bound (a b t : Int)
    (ha : 0 <= a) (hb : 0 <= b) (ht : 0 <= t) :
    t*(b+t) <= K a b 0 t := by
  have hp := normal_product_bound a b 0 t ha hb (by omega) ht
  have hq := Int.mul_le_mul_of_nonneg_right (show t <= a+t by omega) (show 0 <= b+t by omega)
  omega

theorem corner_tail_products (a b t : Int)
    (ha : 0 <= a) (hb : 0 <= b) (ht : 0 <= t) :
    b*t <= K a b 0 t ∧ a*t <= K a b 0 t ∧ 2*a*b <= K a b 0 t := by
  have ht2 := Int.mul_nonneg ht ht
  have ha2 := Int.mul_nonneg ha ht
  have hb2 := Int.mul_nonneg hb ht
  have hab := Int.mul_nonneg ha hb
  have he : K a b 0 t = t*t+2*(a*t)+2*(b*t)+2*(a*b) := by simp [K]; grind
  have hf : 2*a*b = 2*(a*b) := by grind
  omega

theorem corner_two_height (a b t : Int)
    (ha : 0 <= a) (hab : a <= b) (ht : 0 <= t) :
    a*a <= K a b 0 t := by
  have hb : 0 <= b := by omega
  have h := (corner_tail_products a b t ha hb ht).2.2
  have h1 := Int.mul_le_mul_of_nonneg_left hab ha
  have h2 := Int.mul_nonneg ha hb
  have hf : 2*a*b = 2*(a*b) := by grind
  omega

theorem six_length_min_area (a b c t m : Int)
    (hm : 0 <= m) (ha : m <= a) (hb : m <= b) (hc : m <= c) (ht : 0 <= t) :
    6*m*m <= K a b c t := by
  have hab := Int.mul_le_mul ha hb hm (show 0 <= a by omega)
  have hbc := Int.mul_le_mul hb hc hm (show 0 <= b by omega)
  have hca := Int.mul_le_mul hc ha hm (show 0 <= c by omega)
  have h1 := Int.mul_nonneg ht ht
  have h2 := Int.mul_nonneg ht (show 0 <= a+b+c by omega)
  have he : K a b c t = t*t+2*(t*(a+b+c))+2*(a*b)+2*(b*c)+2*(c*a) := by simp [K]; grind
  have hf : 6*m*m = 6*(m*m) := by grind
  omega

theorem side_count (n N M h : Nat) (hh : 0 < h)
    (h₁ : n <= (N+25)*h) (h₂ : M*h <= n) : M <= N+25 := by
  exact Nat.le_of_mul_le_mul_right (Nat.le_trans h₂ h₁) hh

theorem split_second (m a b c C : Nat)
    (h₁ : m <= c) (h₂ : c <= a+26) (h₃ : a+b <= m+C) : b <= C+26 := by omega

theorem one_split (l h : Nat) (hh : h <= 7) (gap : h <= l+3) :
    2 <= l ∨ h <= 5 := by omega

-- Twice the signed coordinate area of a closed polygonal walk is the sum
-- of determinants of ordered pairs of its successive edge vectors.
abbrev V := Int × Int

def det (u v : V) : Int := u.1*v.2-u.2*v.1

def pairs : List V → Int
  | [] => 0
  | a::as => (as.map (det a)).sum + pairs as

def d0 (a : Int) : V := (a,0)
def d1 (a : Int) : V := (0,a)
def d2 (a : Int) : V := (-a,a)
def d3 (a : Int) : V := (-a,0)
def d4 (a : Int) : V := (0,-a)
def d5 (a : Int) : V := (a,-a)

theorem swap_area (l0 l1 l2 l3 l4 l5 l6 l7 : Int) :
    pairs [d0 (l0+l6),d1 (l1+l7),d2 l2,d3 l3,d4 l4,d5 l5] =
    pairs [d0 l6,d1 l7,d0 l0,d1 l1,d2 l2,d3 l3,d4 l4,d5 l5] + 2*l0*l7 := by
  simp [pairs, det, d0,d1,d2,d3,d4,d5]
  grind

#print axioms normal_product_identity
#print axioms normal_product_bound
#print axioms pentagon_identity
#print axioms pentagon_drop_bound
#print axioms corner_tail_products
#print axioms corner_two_height
#print axioms six_length_min_area
#print axioms side_count
#print axioms split_second
#print axioms one_split
#print axioms swap_area
end OneQuad55
