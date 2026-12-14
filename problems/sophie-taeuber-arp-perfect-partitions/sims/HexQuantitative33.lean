import Std
import Std.Tactic

namespace HexQuantitative33

def rowsum (f : Int → Int) (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => rowsum f a n + f (a + Int.ofNat n)

theorem rowsum_left (f : Int → Int) (a : Int) (n : Nat) :
    rowsum f a (n+1) = f a + rowsum f (a+1) n := by
  induction n with
  | zero => simp [rowsum]
  | succ n ih =>
    rw [rowsum, ih, rowsum]
    have he : a + Int.ofNat (n+1) = a+1+Int.ofNat n := by simp <;> omega
    rw [he]
    omega

theorem rowsum_up (old nxt c : Int → Int) (a : Int) (n : Nat)
    (h : ∀ i, nxt i = old i + c (i-1) - c i) :
    rowsum nxt a n = rowsum old a n + c (a-1) - c (a+Int.ofNat n-1) := by
  induction n with
  | zero => simp [rowsum]
  | succ n ih =>
    rw [rowsum, rowsum, ih, h]
    have he : a + Int.ofNat (n+1) - 1 = a+Int.ofNat n := by simp <;> omega
    rw [he]
    omega

theorem rowsum_down (old nxt e : Int → Int) (a : Int) (n : Nat)
    (h : ∀ i, nxt i = old i + e (i+1) - e i) :
    rowsum nxt a n = rowsum old a n + e (a+Int.ofNat n) - e a := by
  induction n with
  | zero => simp [rowsum]
  | succ n ih =>
    rw [rowsum, rowsum, ih, h]
    have he : a + Int.ofNat (n+1) = a+Int.ofNat n+1 := by simp <;> omega
    rw [he]
    omega

-- One layer of shrinking at BOTH endpoints spends no row-sum budget.
theorem shrink_up (old nxt c : Int → Int) (a : Int) (n : Nat)
    (h : ∀ i, nxt i = old i + c (i-1) - c i)
    (hc : ∀ i, 0 ≤ c i ∧ c i ≤ old i)
    (ho : ∀ i, 0 ≤ old i) :
    rowsum nxt (a+1) n ≤ rowsum old a (n+2) := by
  rw [rowsum_up old nxt c (a+1) n h, rowsum]
  rw [rowsum_left old a n]
  have hca := (hc a).2
  have hcend := (hc (a+1+Int.ofNat n-1)).1
  have hend := ho (a+Int.ofNat (n+1))
  have he : a+1-1=a := by omega
  rw [he]
  omega

theorem shrink_down (old nxt e : Int → Int) (a : Int) (n : Nat)
    (h : ∀ i, nxt i = old i + e (i+1) - e i)
    (hc : ∀ i, 0 ≤ e i ∧ e i ≤ old i)
    (ho : ∀ i, 0 ≤ old i) :
    rowsum nxt (a+1) n ≤ rowsum old a (n+2) := by
  rw [rowsum_down old nxt e (a+1) n h, rowsum]
  rw [rowsum_left old a n]
  have hca := (hc (a+1)).1
  have hcend := (hc (a+1+Int.ofNat n)).2
  have hstart := ho a
  have he : a+1+Int.ofNat n = a+Int.ofNat (n+1) := by simp <;> omega
  rw [he] at hcend ⊢
  omega

-- Axial height identities; the mixed differences telescope along a row.
def xst (f : Int → Int → Int) (i j : Int) : Int :=
  f (i+1) j + f (i-1) j - 2*f i j
def cst (f : Int → Int → Int) (i j : Int) : Int :=
  f (i+1) j + f i (j+1) - f (i+1) (j+1) - f i j
def est (f : Int → Int → Int) (i j : Int) : Int :=
  f (i-1) j + f i (j-1) - f (i-1) (j-1) - f i j

theorem axial_up (f : Int → Int → Int) (i j : Int) :
    xst f i (j+1) = xst f i j + cst f (i-1) j - cst f i j := by
  simp only [xst,cst]
  have he : i-1+1=i := by omega
  rw [he]
  omega

theorem axial_down (f : Int → Int → Int) (i j : Int) :
    xst f i (j-1) = xst f i j + est f (i+1) j - est f i j := by
  simp only [xst,est]
  have he : i+1-1=i := by omega
  rw [he]
  omega

-- When X is the shortest axial span, C+E≤Y.
theorem shortest_span_product (x y c e : Int)
    (hx : 0 ≤ x) (hc : 0 ≤ c) (he : 0 ≤ e)
    (hcx : c ≤ x) (hex : e ≤ x) (hs : c+e ≤ y) :
    x*y ≤ 2*x*y-c*c-e*e := by
  have h1 := Int.mul_nonneg hc (show 0 ≤ x-c by omega)
  have h2 := Int.mul_nonneg he (show 0 ≤ x-e by omega)
  have h3 := Int.mul_nonneg hx (show 0 ≤ y-c-e by omega)
  grind

theorem shared_side_product (x y c e : Int)
    (_hx : 0 ≤ x) (hc : 0 ≤ c) (he : 0 ≤ e)
    (hcx : c ≤ x) (hcy : c ≤ y) (hex : e ≤ x) :
    x*(y-e) ≤ 2*x*y-c*c-e*e := by
  have h1 := Int.mul_nonneg hc (show 0 ≤ y-c by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ x-c by omega) (show 0 ≤ y by omega)
  have h3 := Int.mul_nonneg he (show 0 ≤ x-e by omega)
  grind

-- A linear support functional at the two endpoints of a pointed arc.
theorem support_inside (alpha beta x y s t : Int)
    (ha : 0 ≤ alpha) (hb : 0 ≤ beta) (hx : x ≤ s) (hy : y ≤ t) :
    alpha*x+beta*y ≤ alpha*s+beta*t := by
  have h1 := Int.mul_nonneg ha (show 0 ≤ s-x by omega)
  have h2 := Int.mul_nonneg hb (show 0 ≤ t-y by omega)
  grind

theorem support_outside (alpha beta y s t : Int)
    (hb : beta ≤ 0) (hy : y ≤ t) :
    alpha*s+beta*t ≤ alpha*s+beta*y := by
  have h1 := Int.mul_nonneg (show 0 ≤ -beta by omega) (show 0 ≤ t-y by omega)
  grind

-- Equal lower rows: the difference of the two masses is a
-- two-point equation with nonnegative weights.
theorem row_mass_difference (x y c d e v z : Int)
    (hc : c-d = v-z) :
    (2*x*(y+v)-c*c-e*e)-(2*x*y-d*d-e*e) =
       (2*x-c-d)*v+(c+d)*z := by
  grind

theorem row_zero_forward (c d z : Int)
    (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : c-d = -z) (hm : (c+d)*z = 0) : z = 0 := by
  have h := Int.mul_eq_zero.mp hm
  rcases h with h | h <;> omega

theorem row_zero_backward (x c d v : Int)
    (hc : c ≤ x) (hd : d ≤ x)
    (he : c-d = v) (hm : (2*x-c-d)*v = 0) : v = 0 := by
  have h := Int.mul_eq_zero.mp hm
  rcases h with h | h <;> omega

end HexQuantitative33

#print axioms HexQuantitative33.shrink_up
#print axioms HexQuantitative33.shrink_down
#print axioms HexQuantitative33.axial_up
#print axioms HexQuantitative33.axial_down
#print axioms HexQuantitative33.shortest_span_product
#print axioms HexQuantitative33.shared_side_product
#print axioms HexQuantitative33.support_inside
#print axioms HexQuantitative33.support_outside
#print axioms HexQuantitative33.row_mass_difference
#print axioms HexQuantitative33.row_zero_forward
#print axioms HexQuantitative33.row_zero_backward
