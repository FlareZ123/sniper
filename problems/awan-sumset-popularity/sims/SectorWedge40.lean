import Std

namespace SectorWedge40

-- All weighted heights below are the integral numerator U*a + V*b.
theorem weighted_det (U V a b c d : Int) (hdet : a*d-b*c=1) :
    (U*a+V*b)*(V*d) - (U*c+V*d)*(V*b) = U*V := by
  calc
    _ = U*V*(a*d-b*c) := by grind
    _ = _ := by rw [hdet]; simp

theorem wedge_inverse (a b c d x y s t : Int)
    (hdet : a*d-b*c=1) (hs : s=a*x+b*y) (ht : -t=c*x+d*y) :
    x=d*s+b*t ∧ -y=c*s+a*t := by
  have h1 : d*(a*x+b*y)-b*(c*x+d*y)=(a*d-b*c)*x := by grind
  have h2 : c*(a*x+b*y)-a*(c*x+d*y)=-(a*d-b*c)*y := by grind
  rw [hdet] at h1 h2
  rw [← hs, ← ht] at h1 h2
  constructor <;> grind

theorem weighted_wedge_bounds (U V a b c d x y s t : Int)
    (hU : 0 ≤ U) (hV : 0 ≤ V)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hx : x=d*s+b*t) (hy : -y=c*s+a*t) :
    (U*c+V*d)*s ≤ U*(-y)+V*x ∧ (U*a+V*b)*t ≤ U*(-y)+V*x := by
  have h1 : 0 ≤ (U*a+V*b)*t := Int.mul_nonneg (Int.add_nonneg (Int.mul_nonneg hU ha) (Int.mul_nonneg hV hb)) ht
  have h2 : 0 ≤ (U*c+V*d)*s := Int.mul_nonneg (Int.add_nonneg (Int.mul_nonneg hU hc) (Int.mul_nonneg hV hd)) hs
  have he : U*(-y)+V*x = (U*c+V*d)*s + (U*a+V*b)*t := by rw [hx,hy]; grind
  rw [he]
  omega

-- Rational fraction version, with the nonzero denominators explicit.
theorem wedge_fraction (U V a b c d : Rat)
    (hdet : a*d-b*c=1) (ha : U*a+V*b ≠ 0) (hb : U*c+V*d ≠ 0) :
    V*d/(U*c+V*d) - V*b/(U*a+V*b) = U*V/((U*a+V*b)*(U*c+V*d)) := by
  let A := U*a+V*b
  let B := U*c+V*d
  change V*d/B - V*b/A = U*V/(A*B)
  have hA : A ≠ 0 := ha
  have hB : B ≠ 0 := hb
  have hAB : A*B ≠ 0 := by
    intro h
    rcases Rat.mul_eq_zero.mp h with h | h
    · exact hA h
    · exact hB h
  have he : (V*d/B - V*b/A)*(A*B) = U*V := by
    calc
      _ = (V*d/B*B)*A - (V*b/A*A)*B := by grind
      _ = V*d*A - V*b*B := by rw [Rat.div_mul_cancel hB, Rat.div_mul_cancel hA]
      _ = U*V*(a*d-b*c) := by dsimp [A,B]; grind
      _ = _ := by rw [hdet]; grind
  calc
    _ = ((V*d/B - V*b/A)*(A*B))/(A*B) := (Rat.mul_div_cancel hAB).symm
    _ = _ := by rw [he]

-- A finite telescoping identity, stated independently of the height arithmetic.
def pathSum (f : α → Rat) (p : α) : List α → Rat
  | [] => 0
  | q :: qs => f q - f p + pathSum f q qs

def lastFrom (p : α) : List α → α
  | [] => p
  | q :: qs => lastFrom q qs

theorem telescope (f : α → Rat) (p : α) (qs : List α) :
    pathSum f p qs = f (lastFrom p qs) - f p := by
  induction qs generalizing p with
  | nil => simp [pathSum,lastFrom,Rat.sub_self]
  | cons q qs ih => simp only [pathSum,lastFrom,ih]; grind

-- Secant inequality for monotone discrete increments.
def incSum (d : Nat → Int) (start : Nat) : Nat → Int
  | 0 => 0
  | n+1 => incSum d start n + d (start+n)

theorem incSum_upper (d : Nat → Int) (start n : Nat) (c : Int)
    (h : ∀ j, j < n → d (start+j) ≤ c) : incSum d start n ≤ (n:Int)*c := by
  induction n with
  | zero => simp [incSum]
  | succ n ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hl := h n (by omega)
    simp only [incSum,Int.natCast_succ,Int.add_mul,Int.one_mul]
    omega

theorem incSum_lower (d : Nat → Int) (start n : Nat) (c : Int)
    (h : ∀ j, j < n → c ≤ d (start+j)) : (n:Int)*c ≤ incSum d start n := by
  induction n with
  | zero => simp [incSum]
  | succ n ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hl := h n (by omega)
    simp only [incSum,Int.natCast_succ,Int.add_mul,Int.one_mul]
    omega

theorem incSum_split (d : Nat → Int) (start i j : Nat) :
    incSum d start (i+j) = incSum d start i + incSum d (start+i) j := by
  induction j with
  | zero => simp [incSum]
  | succ j ih =>
    change incSum d start (i+j) + d (start+(i+j)) = incSum d start i + (incSum d (start+i) j + d (start+i+j))
    rw [ih, Nat.add_assoc start i j]
    omega

theorem convex_secant (d : Nat → Int) (hm : ∀ i j, i ≤ j → d i ≤ d j)
    (i j : Nat) :
    (j:Int)*incSum d 0 i ≤ (i:Int)*incSum d i j := by
  have hu := incSum_upper d 0 i (d i) (fun u hu => by simpa using hm u i (by omega))
  have hl := incSum_lower d i j (d i) (fun u _ => hm i (i+u) (by omega))
  have h1 := Int.mul_le_mul_of_nonneg_left hu (by omega : (0:Int) ≤ j)
  have h2 := Int.mul_le_mul_of_nonneg_left hl (by omega : (0:Int) ≤ i)
  calc
    _ ≤ (j:Int)*((i:Int)*d i) := h1
    _ = (i:Int)*((j:Int)*d i) := by grind
    _ ≤ _ := h2

-- Scalar cutoff localization. i is the predecessor of an omitted node.
theorem cutoff_tail (h a i C W w0 wi wa : Int)
    (hh : 0 < h) (hi : 0 < i) (hia : i ≤ a) (hW : 0 ≤ W)
    (h0 : 4*w0 ≤ h) (hsmall : 4*W ≤ h)
    (hnear : h-W < wi) (hfinal : wa ≤ h)
    (hbudget : a*W ≤ C*h)
    (hconvex : (a-i)*(wi-w0) ≤ i*(wa-wi)) : a-i < 2*C := by
  have hgap : h < 2*(wi-w0) := by omega
  have hgap2 : wa-wi < W := by omega
  have hn : 0 ≤ a-i := by omega
  have h1 : (a-i)*h ≤ (a-i)*(2*(wi-w0)) := Int.mul_le_mul_of_nonneg_left (by omega) hn
  have h2 : 2*((a-i)*(wi-w0)) ≤ 2*(i*(wa-wi)) := Int.mul_le_mul_of_nonneg_left hconvex (by omega)
  have h3 : i*(wa-wi) < i*W := Int.mul_lt_mul_of_pos_left hgap2 hi
  have h4 : i*W ≤ a*W := Int.mul_le_mul_of_nonneg_right hia hW
  have hlt : (a-i)*h < (2*C)*h := by
    calc
      _ ≤ 2*((a-i)*(wi-w0)) := by calc
        _ ≤ _ := h1
        _ = _ := by grind
      _ ≤ 2*(i*(wa-wi)) := h2
      _ < 2*(i*W) := by omega
      _ ≤ 2*(a*W) := by omega
      _ ≤ 2*(C*h) := by omega
      _ = _ := by grind
  exact Int.lt_of_mul_lt_mul_right hlt (by omega)

#print axioms weighted_det
#print axioms wedge_inverse
#print axioms weighted_wedge_bounds
#print axioms wedge_fraction
#print axioms telescope
#print axioms incSum_upper
#print axioms incSum_lower
#print axioms incSum_split
#print axioms convex_secant
#print axioms cutoff_tail
end SectorWedge40
