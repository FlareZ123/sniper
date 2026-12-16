import Std

namespace MixedPowerExact79

-- The exact lattice cost for p = 2, h = (21*n+X)/35, m = (8*n+Y)/35.
def cost (X Y : Int) : Int :=
  24192*X^2+31752*X*Y+27783*Y^2-1064520*X-691695*Y

def xStar (r : Nat) : Int :=
  ([35,14,28,7,21,35,14,28,7,21,35,14,28,7,21,35,14,28,42,21,35,14,28,42,21,0,14,28,42,21,35,14,28,7,21] : List Int)[r]!

def yStar (r : Nat) : Int :=
  ([0,-8,-16,11,3,-5,-13,-21,6,-2,-10,17,9,1,-7,-15,12,4,-4,-12,-20,7,-1,-9,-17,10,2,-6,-14,13,5,-3,-11,16,8] : List Int)[r]!

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hn hn
    grind

theorem abs_bound_square (x k : Int) (hk : 0 ≤ k)
    (h : x*x < (k+1)*(k+1)) : -k ≤ x ∧ x ≤ k := by
  constructor
  · by_cases hm : -k ≤ x
    · exact hm
    · have h1 := Int.mul_nonneg (show 0 ≤ -x-(k+1) by omega) (show 0 ≤ -x+(k+1) by omega)
      grind
  · by_cases hp : x ≤ k
    · exact hp
    · have h1 := Int.mul_nonneg (show 0 ≤ x-(k+1) by omega) (show 0 ≤ x+(k+1) by omega)
      grind

theorem completed_squares (X Y : Int) :
  2744*cost X Y+32135523920 = 147*(672*X+441*Y-14785)^2+5*(3087*Y+613)^2 := by
  unfold cost
  grind

theorem bounded (X Y : Int) (h : cost X Y ≤ -2152351) :
    -14 ≤ X ∧ X ≤ 58 ∧ -24 ≤ Y ∧ Y ≤ 24 := by
  let u := 672*X+441*Y-14785
  let v := 3087*Y+613
  have hh : 2744*cost X Y+32135523920 = 147*(u*u)+5*(v*v) := by
    have hs := completed_squares X Y
    dsimp [u,v]
    grind
  have hu := square_nonneg u
  have hv := square_nonneg v
  have h1 : u*u < (13357+1)*(13357+1) := by omega
  have h2 : v*v < (72428+1)*(72428+1) := by omega
  obtain ⟨hul,huh⟩ := abs_bound_square u 13357 (by decide) h1
  obtain ⟨hvl,hvh⟩ := abs_bound_square v 72428 (by decide) h2
  dsimp [u,v] at hul huh hvl hvh
  omega

theorem candidate_valid : ∀ r : Fin 35,
    (xStar r+21*(r.val : Int))%35=0 ∧
    (yStar r+8*(r.val : Int))%35=0 ∧
    cost (xStar r) (yStar r) ≤ -2253150 := by decide

def rx (r : Fin 35) : Int := (-21*(r.val : Int))%35

def ry (r : Fin 35) : Int := (-8*(r.val : Int))%35

-- Enumeration is only 35*3*3, and kernel reduction checks the certificate.
theorem finite_gap : ∀ (r : Fin 35) (i j : Fin 3),
    let X := rx r+35*((i.val : Int)-1)
    let Y := ry r+35*((j.val : Int)-1)
    cost X Y ≤ cost (xStar r) (yStar r)+100799 →
    X=xStar r ∧ Y=yStar r := by decide

theorem global_gap (r : Fin 35) (X Y : Int)
    (hx : (X+21*(r.val : Int))%35=0) (hy : (Y+8*(r.val : Int))%35=0)
    (hc : cost X Y ≤ cost (xStar r) (yStar r)+100799) :
    X=xStar r ∧ Y=yStar r := by
  have hs := (candidate_valid r).2.2
  have hb : cost X Y ≤ -2152351 := by omega
  obtain ⟨xl,xh,yl,yh⟩ := bounded X Y hb
  let k := (X-rx r)/35
  let l := (Y-ry r)/35
  have hX : X=rx r+35*k := by
    dsimp [k,rx]
    omega
  have hY : Y=ry r+35*l := by
    dsimp [l,ry]
    omega
  have hrx : 0 ≤ rx r ∧ rx r < 35 := by dsimp [rx]; omega
  have hry : 0 ≤ ry r ∧ ry r < 35 := by dsimp [ry]; omega
  have hk : -1 ≤ k ∧ k ≤ 1 := by omega
  have hl : -1 ≤ l ∧ l ≤ 1 := by omega
  let i : Fin 3 := ⟨Int.toNat (k+1), by omega⟩
  let j : Fin 3 := ⟨Int.toNat (l+1), by omega⟩
  have hi : (i.val : Int)-1=k := by dsimp [i]; omega
  have hj : (j.val : Int)-1=l := by dsimp [j]; omega
  have h := finite_gap r i j
  simp only [hi,hj,←hX,←hY] at h
  exact h hc

-- Degree-5, -4 and -3 homogeneous terms of the exact broom expression.
def g (n h m : Rat) : Rat := m*(n-h)-(7/8)*m^2

def F (n h m : Rat) : Rat := h^3*g n h m

def H (n h m : Rat) : Rat :=
  let z := n-h-m;
  -2*h^2*g n h m+(5/8)*h^3*m+z^2*m^2/8

def JplusK (n h m : Rat) : Rat :=
  let z := n-h-m
  3*h*g n h m-(5/4)*h^2*m+h^3/4+2*h^2*(m/4+z)+z*m^2/2-
    3*z^2*m/8+z^3+m^3/3+(17/8)*z*m^2

def costRat (X Y : Rat) : Rat :=
  24192*X^2+31752*X*Y+27783*Y^2-1064520*X-691695*Y

def lower2 (X Y : Rat) : Rat :=
  -64*X^3/7503125-27*X^2*Y/1071875+883*X^2/1500625-
  27*X*Y^2/1225000+13607*X*Y/12005000-3501*X/171500+
  3041*Y^2/6002500-4601*Y/171500

def lower1 (X Y : Rat) : Rat :=
  -8*X^4/52521875-9*X^3*Y/7503125+3*X^3/214375-
  9*X^2*Y^2/8575000+1003*X^2*Y/12005000-57*X^2/34300+
  76*X*Y^2/1500625-186*X*Y/42875+Y^3/3001250-431*Y^2/343000

def lower0 (X Y : Rat) : Rat :=
  -X^4*Y/52521875-X^3*Y^2/60025000+3*X^3*Y/1715000-11*X^3/171500+
  3*X^2*Y^2/2401000-73*X^2*Y/343000+X*Y^3/6002500-
  9*X*Y^2/42875+Y^4/12005000-11*Y^3/128625

theorem degree_three_expansion (n X Y : Rat) :
    let h := (21*n+X)/35
    let m := (8*n+Y)/35
    F n h m+H n h m+JplusK n h m =
      (216/21875)*n^5-(2799/1500625)*n^4+
      ((41058850-costRat X Y)/180075000)*n^3+
      lower2 X Y*n^2+lower1 X Y*n+lower0 X Y := by
  dsimp [F,H,JplusK,g,costRat,lower2,lower1,lower0]
  grind

-- Missing-edge mass bound and exact same-size cancellation (scalar p=2).
theorem missing_mass (h d : Int) (hd : 0 ≤ d) (hh : d ≤ h) :
    h*h-d*d ≥ h*(h-d) := by
  have hp := Int.mul_nonneg hd (show 0 ≤ h-d by omega)
  grind

theorem compare_same_size (Q QB S D DB R : Rat) :
    Q*(S-D)-QB*(S-DB)+R = (Q-QB)*(S-DB)-Q*(D-DB)+R := by grind

#print axioms completed_squares
#print axioms bounded
#print axioms candidate_valid
#print axioms finite_gap
#print axioms global_gap
#print axioms degree_three_expansion
#print axioms missing_mass
#print axioms compare_same_size
end MixedPowerExact79
