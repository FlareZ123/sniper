import Std
namespace UnicyclicExtrema10

def phi (a b h t x : Int) : Int := a*(x-h)*(x-h)+b*(x+t-h)*(x+t-h)

-- Convex interpolation identity, in integers and without division.
theorem convex_identity (a b h t K x : Int) :
    (K-x)*phi a b h t 0 + x*phi a b h t K - K*phi a b h t x =
      K*(a+b)*x*(K-x) := by
  unfold phi
  grind

theorem interior_strict (a b h t K x : Int) (ha : 0<a+b)
    (hx : 0<x) (hk : x<K) :
    phi a b h t x < max (phi a b h t 0) (phi a b h t K) := by
  apply Int.lt_of_not_ge
  intro hbad
  have h0 : phi a b h t 0 <= phi a b h t x := Int.le_trans (Int.le_max_left _ _) hbad
  have hK : phi a b h t K <= phi a b h t x := Int.le_trans (Int.le_max_right _ _) hbad
  have H0 := Int.mul_le_mul_of_nonneg_left h0 (show 0<=K-x by omega)
  have HK := Int.mul_le_mul_of_nonneg_left hK (show 0<=x by omega)
  have eq := convex_identity a b h t K x
  have hp := Int.mul_pos (Int.mul_pos (Int.mul_pos (show 0<K by omega) ha) hx) (show 0<K-x by omega)
  simp only [Int.sub_mul] at H0 eq
  omega

-- Compare the two endpoints of the allowed window when K=2h-t.
theorem endpoint_difference (a b h t : Int) :
    phi a b h t 0 - phi a b h t (2*h-t) = (a-b)*t*(2*h-t) := by
  unfold phi
  grind

theorem heavier_endpoint (a b h t : Int) (hab : b<=a) (ht : 0<=t) (h2 : t<=2*h) :
    phi a b h t (2*h-t) <= phi a b h t 0 := by
  have hp := Int.mul_nonneg (Int.mul_nonneg (show 0<=a-b by omega) ht) (show 0<=2*h-t by omega)
  have e := endpoint_difference a b h t
  omega

-- With heavier port at -h, cut the short arc rather than the long arc.
-- Include the cross-attachment term ab times the resulting port distance.
theorem short_difference (a b h d : Int) :
    (phi a b h (2*h+1-d) 0 + a*b*(2*h+1-d)) -
      (phi a b h d 0 + a*b*d) = b*(2*h+1-2*d)*(a+1) := by
  unfold phi
  grind

theorem short_strict (a b h d : Int) (ha : 0<a) (hb : 0<b) (hd : d<=h) :
    phi a b h d 0 + a*b*d < phi a b h (2*h+1-d) 0 + a*b*(2*h+1-d) := by
  have hp := Int.mul_pos (Int.mul_pos hb (show 0<2*h+1-2*d by omega)) (show 0<a+1 by omega)
  have he := short_difference a b h d
  omega

-- An odd cyclic sequence with adjacent sums constant is itself constant.
-- The following recurrence captures propagation of the alternating values.
theorem alternating (x y z c : Int) (hxy : x+y=c) (hyz : y+z=c) : x=z := by omega

theorem parity_collapse (a b c : Int) (h1 : a+b=c) (h2 : a+a=c) : a=b := by omega

-- Adjacent differences of the cyclic Wiener-rotation slopes, in aggregate
-- form. M is the sum of all the middle weights (other than a,b).
theorem slope_difference (L a b M n : Int) (hn : n=a+b+M) :
    (2-L)*(a+b)+2*M = 2*n-L*(a+b) := by
  rw [hn]
  simp only [Int.sub_mul, Int.mul_add]
  omega

-- Local one-sided exchange: difference of shortening when the branch
-- is on the cycle rather than attached at the divergence vertex.
def loss (h i j : Int) : Int := max 0 (2*(i+j)-(2*h+1)) - max 0 (2*j-(2*h+1))

theorem height_three_wiener_discriminator (h j : Int) :
    2*loss h 1 j - loss h 2 j = if j=h-1 ∨ j=h then -1 else 0 := by
  unfold loss
  simp only [Int.max_def]
  split <;> split <;> split <;> split <;> omega

-- A side tree of height at most one has one of four profiles:
-- 0, z, z+z^2, z+2z^2. The second path position has 0 or z.
def side1 (i : Fin 4) : Int × Int :=
  if i.val=0 then (0,0) else (1, Int.ofNat (i.val-1))
def side2 (i : Fin 2) : Int := Int.ofNat i.val

theorem height_three_only_exception : ∀ a b : Fin 4, ∀ c d : Fin 2,
    (side1 a).1-(side1 b).1+side2 c-side2 d=0 →
    (side1 a).2-(side1 b).2+side2 c-side2 d=0 →
    (a=b ∧ c=d) ∨ (a=2 ∧ b=0 ∧ c=0 ∧ d=1) ∨
    (a=0 ∧ b=2 ∧ c=1 ∧ d=0) := by decide

-- In a two-edge one-sided nontrivial exchange with different endpoint
-- profiles, the two second-position side trees use at least 3 vertices,
-- and the two first-position side trees at least 4. The path contributes 2.
theorem exchange_budget (m s1 s2 : Nat) (h1 : 4<=s1) (h2 : 3<=s2)
    (hm : 2+s1+s2<=m) : 9<=m := by omega

theorem small_attachment_budget (L p m : Nat) (hp : 3<=p) (hL : 5<=L)
    (hm : L+2*p-2<=m) : 9<=m := by omega

theorem small_pentagon_tall_neighbours (m H hx hz : Nat)
    (hm : m<=8) (hs : H+hx+hz<=m) (h1 : 2<=hx) (h2 : 2<=hz) : H<3+hz := by omega

#print axioms convex_identity
#print axioms interior_strict
#print axioms endpoint_difference
#print axioms heavier_endpoint
#print axioms short_difference
#print axioms short_strict
#print axioms alternating
#print axioms parity_collapse
#print axioms slope_difference
#print axioms height_three_wiener_discriminator
#print axioms height_three_only_exception
#print axioms exchange_budget
#print axioms small_attachment_budget
#print axioms small_pentagon_tall_neighbours
end UnicyclicExtrema10
