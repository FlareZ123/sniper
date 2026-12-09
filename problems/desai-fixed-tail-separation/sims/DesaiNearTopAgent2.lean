import Std

/- Arithmetic cores of the near-top prime band. The generalized-binomial
   formal power series and its height estimates are proved in the manuscript;
   here the exact odd-power block positivity and j=1 polynomial are checked. -/
namespace DesaiNearTopAgent2

-- For n=2k+1, the centered even/odd expansions are c*A_k and d*B_k,
-- respectively, as polynomials with nonnegative coefficients in c^2,d^2.
def ab (k : Nat) (x y : Rat) : Rat × Rat :=
  match k with
  | 0 => (1,1)
  | k+1 => let (a,b) := ab k x y
           ((x+y)*a+2*y*b,(x+y)*b+2*x*a)

theorem ab_pos (k : Nat) (x y : Rat) (hx : 0≤x) (hy : 0<y) :
    0 < (ab k x y).1 ∧ 0 < (ab k x y).2 := by
  induction k with
  | zero => change (0:Rat)<1 ∧ (0:Rat)<1; decide
  | succ k ih =>
    simp only [ab]
    have hp : 0<x+y := by grind
    have h1 := Rat.mul_pos hp ih.1
    have h2 := Rat.mul_pos hp ih.2
    have h3 := Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat)≤2) (show 0≤y by grind)) (show 0≤(ab k x y).2 by grind)
    have h4 := Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat)≤2) hx) (show 0≤(ab k x y).1 by grind)
    grind

theorem ab_mono (k : Nat) (x X y : Rat) (hx : 0≤x) (hxx : x≤X) (hy : 0<y) :
    (ab k x y).1 ≤ (ab k X y).1 ∧ (ab k x y).2 ≤ (ab k X y).2 := by
  induction k with
  | zero => simp [ab]
  | succ k ih =>
    have hp := ab_pos k x y hx hy
    have hP := ab_pos k X y (by grind) hy
    have hs : x+y≤X+y := by grind
    have hsn : 0≤X+y := by grind
    have hA1 := Rat.mul_le_mul_of_nonneg_right hs (show 0≤(ab k x y).1 by grind)
    have hA2 := Rat.mul_le_mul_of_nonneg_left ih.1 hsn
    have hA3 := Rat.mul_le_mul_of_nonneg_left ih.2 (show 0≤2*y by grind)
    have hB1 := Rat.mul_le_mul_of_nonneg_right hs (show 0≤(ab k x y).2 by grind)
    have hB2 := Rat.mul_le_mul_of_nonneg_left ih.2 hsn
    have hB3 := Rat.mul_le_mul_of_nonneg_right hxx (show 0≤(ab k x y).1 by grind)
    have hB4 := Rat.mul_le_mul_of_nonneg_left ih.1 (show 0≤X by grind)
    simp only [ab]
    grind

theorem ab_strictB (k : Nat) (x X y : Rat) (hx : 0≤x) (hxx : x<X) (hy : 0<y) :
    (ab (k+1) x y).2 < (ab (k+1) X y).2 := by
  have hp := ab_pos k x y hx hy
  have hm := ab_mono k x X y hx (by grind) hy
  have h1 := Rat.mul_lt_mul_of_pos_right (show x+y<X+y by grind) hp.2
  have h2 := Rat.mul_le_mul_of_nonneg_left hm.2 (show 0≤X+y by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_right (show x≤X by grind) (show 0≤(ab k x y).1 by grind)
  have h4 := Rat.mul_le_mul_of_nonneg_left hm.1 (show 0≤X by grind)
  simp only [ab]
  grind

theorem centered (k : Nat) (c d : Rat) :
    (c+d)^(2*k+1)+(c-d)^(2*k+1)=2*c*(ab k (c*c) (d*d)).1 ∧
    (c+d)^(2*k+1)-(c-d)^(2*k+1)=2*d*(ab k (c*c) (d*d)).2 := by
  induction k with
  | zero => simp [ab, Rat.pow_succ, Rat.pow_zero]; grind
  | succ k ih =>
    rw [show 2*(k+1)+1=(2*k+1)+1+1 by omega]
    simp only [Rat.pow_succ, ab]
    constructor <;> grind

theorem increment_mono (k : Nat) (c C d : Rat) (hd : 0<d)
    (hc : c*c≤C*C) :
    (c+d)^(2*k+1)-(c-d)^(2*k+1) ≤ (C+d)^(2*k+1)-(C-d)^(2*k+1) := by
  have hc0 : 0≤c*c := by
    by_cases h : 0≤c
    · exact Rat.mul_nonneg h h
    · have h' : 0≤-c := by grind
      have hm := Rat.mul_nonneg h' h'
      grind
  have hd0 := Rat.mul_pos hd hd
  have hm := (ab_mono k (c*c) (C*C) (d*d) hc0 hc hd0).2
  rw [(centered k c d).2, (centered k C d).2]
  exact Rat.mul_le_mul_of_nonneg_left hm (by grind)

theorem increment_strict (k : Nat) (c C d : Rat) (hd : 0<d)
    (hc : c*c<C*C) :
    (c+d)^(2*(k+1)+1)-(c-d)^(2*(k+1)+1) < (C+d)^(2*(k+1)+1)-(C-d)^(2*(k+1)+1) := by
  have hc0 : 0≤c*c := by
    by_cases h : 0≤c
    · exact Rat.mul_nonneg h h
    · have h' : 0≤-c := by grind
      have hm := Rat.mul_nonneg h' h'
      grind
  have hd0 := Rat.mul_pos hd hd
  have hm := ab_strictB k (c*c) (C*C) (d*d) hc0 hc hd0
  rw [(centered (k+1) c d).2, (centered (k+1) C d).2]
  exact Rat.mul_lt_mul_of_pos_left hm (by grind)

theorem odd_neg (x : Rat) (k : Nat) : (-x)^(2*k+1) = -(x^(2*k+1)) := by
  induction k with
  | zero => simp [Rat.pow_succ, Rat.pow_zero]
  | succ k ih =>
    have hn : (-x)^(2*(k+1)+1) = (-x)^(2*k+1)*(-x)*(-x) := by
      rw [show 2*(k+1)+1=(2*k+1)+1+1 by omega, Rat.pow_succ, Rat.pow_succ]
    have hp : x^(2*(k+1)+1) = x^(2*k+1)*x*x := by
      rw [show 2*(k+1)+1=(2*k+1)+1+1 by omega, Rat.pow_succ, Rat.pow_succ]
    rw [hn,hp,ih]
    grind

-- Coefficient of w^(2k+3) in the hyperbolic residual difference, multiplied
-- by its positive factorial. This is strictly positive for e>=2, x<=e+2.
theorem odd_power_block (e x : Rat) (k : Nat) (he : 2≤e) (hx : x≤e+2) :
    0 < 2*(x-4)^(2*(k+1)+1)+(x-2*e)^(2*(k+1)+1)-x^(2*(k+1)+1)
      -(x-2)^(2*(k+1)+1)-(x-2*e-6)^(2*(k+1)+1) := by
  let a := 2*e-x
  have h1 : (x-3)*(x-3)≤(a+1)*(a+1) := by
    have h := Rat.mul_nonneg (show 0≤(a+1)-(x-3) by dsimp [a]; grind) (show 0≤(a+1)+(x-3) by dsimp [a]; grind)
    grind
  have h2 : (x-2)*(x-2)<(a+4)*(a+4) := by
    have h := Rat.mul_pos (show 0<(a+4)-(x-2) by dsimp [a]; grind) (show 0<(a+4)+(x-2) by dsimp [a]; grind)
    grind
  have hs := increment_mono (k+1) (x-3) (a+1) 1 (by decide) h1
  have hl := increment_strict k (x-2) (a+4) 2 (by decide) h2
  rw [show x-3+1=x-2 by grind, show x-3-1=x-4 by grind,
      show a+1+1=a+2 by grind, show a+1-1=a by grind] at hs
  rw [show x-2+2=x by grind, show x-2-2=x-4 by grind,
      show a+4+2=a+6 by grind, show a+4-2=a+2 by grind] at hl
  rw [show x-2*e-6 = -(a+6) by dsimp [a]; grind,
      show x-2*e = -a by dsimp [a]; grind, odd_neg a (k+1), odd_neg (a+6) (k+1)]
  grind

-- Exact j=1 diagonal polynomial. U=sum(l-1)(l-2) of the common tail.
def pa (L e : Int) := L*(L+1)*(L+e+3)
def pb (L e : Int) := (L+2)^2*(L+e)
def S (x : Int) := (x-1)*(x-2)
def diff1 (L e U : Int) : Int :=
  pa L e*(S L+S (L+1)+S (L+e+3)+U)-
  pb L e*(2*S (L+2)+S (L+e)+U)

def K1 (e H U : Int) : Int :=
  (3*e+1)*H^3+(9*e^2+57*e+30)*H^2+(27*e+9)*H*U+
  (36*e^3+57*e^2-30*e+21)*H+(27*e^2-72*e+9)*U+
  30*e^4-80*e^3+210*e^2-336*e-8

def dcoeff (e U : Int) : Int := -(3*e+1)*U-3*e^3+6*e^2+21*e+4

theorem cubic_diff (L e U : Int) :
    diff1 L e U = -(3*e+1)*L^3+(15*e+9)*L^2+dcoeff e U*L-4*e*U-4*e^3+12*e^2-8*e := by
  unfold diff1 pa pb S dcoeff
  grind

theorem diagonal_identity (L e H U : Int) :
    27*diff1 L e U-K1 e H U = (3*L+e+H+1)*(
      -(3*e+1)*((3*L)^2-(3*L)*(e+H+1)+(e+H+1)^2)+
      3*(15*e+9)*(3*L-(e+H+1))+9*dcoeff e U) := by
  rw [cubic_diff]
  unfold K1 dcoeff
  grind

theorem j1_divisibility (p L e H U : Int)
    (hp : p ∣ 3*L+e+H+1) (hd : p ∣ diff1 L e U) : p ∣ K1 e H U := by
  have h := diagonal_identity L e H U
  obtain ⟨a,ha⟩ := hp
  obtain ⟨b,hb⟩ := hd
  rw [ha,hb] at h
  refine ⟨27*b-a*(-(3*e+1)*((3*L)^2-(3*L)*(e+H+1)+(e+H+1)^2)+3*(15*e+9)*(3*L-(e+H+1))+9*dcoeff e U),?_⟩
  grind

-- The shifted polynomial has positive coefficients for e>=2,H>=1.
theorem K1_shift (a b U : Int) :
    K1 (a+2) (b+1) U =
    27*U*a^2+27*U*a*b+63*U*a+63*U*b+36*U+
    30*a^4+36*a^3*b+196*a^3+9*a^2*b^2+291*a^2*b+732*a^2+
    3*a*b^3+102*a*b^2+825*a*b+1230*a+7*b^3+201*b^2+858*b+664 := by
  unfold K1
  grind

theorem K1_positive (e H U : Int) (he : 2≤e) (hh : 1≤H) (hu : 0≤U) : 0<K1 e H U := by
  let a := e-2
  let b := H-1
  rw [show e=a+2 by dsimp [a]; omega, show H=b+1 by dsimp [b]; omega, K1_shift]
  have ha : 0≤a := by dsimp [a]; omega
  have hb : 0≤b := by dsimp [b]; omega
  have ha2 := Int.mul_nonneg ha ha
  have ha3 := Int.mul_nonneg ha2 ha
  have ha4 := Int.mul_nonneg ha3 ha
  have hb2 := Int.mul_nonneg hb hb
  have hb3 := Int.mul_nonneg hb2 hb
  have h1 := Int.mul_nonneg hu ha2
  have h2 := Int.mul_nonneg (Int.mul_nonneg hu ha) hb
  have h3 := Int.mul_nonneg hu ha
  have h4 := Int.mul_nonneg hu hb
  have h5 := Int.mul_nonneg ha3 hb
  have h6 := Int.mul_nonneg ha2 hb2
  have h7 := Int.mul_nonneg ha2 hb
  have h8 := Int.mul_nonneg ha hb3
  have h9 := Int.mul_nonneg ha hb2
  have h10 := Int.mul_nonneg ha hb
  grind

theorem K1_empty_factor (e : Int) : K1 e 0 0 = 2*(e-2)*(15*e^3-10*e^2+85*e+2) := by
  unfold K1
  grind

theorem K1_empty_positive (e : Int) (he : 2<e) : 0<K1 e 0 0 := by
  rw [K1_empty_factor]
  have h := Int.mul_nonneg (Int.mul_nonneg (show 0≤e by omega) (show 0≤e by omega)) (show 0≤15*e-10 by omega)
  have hpos : 0<15*e^3-10*e^2+85*e+2 := by grind
  exact Int.mul_pos (by omega) hpos

-- Uniform cubic height bound for the j=1 gate.
theorem K1_height (e H U : Int) (he : 2≤e) (hh : 1≤H) (hu : U≤H^2) :
    K1 e H U ≤ 84*e*(e+H)^3 := by
  let a := e-2
  have ha : 0≤a := by dsimp [a]; omega
  have hb : 0≤H := by omega
  have ha2 := Int.mul_nonneg ha ha
  have ha3 := Int.mul_nonneg ha2 ha
  have ha4 := Int.mul_nonneg ha3 ha
  have hb2 := Int.mul_nonneg hb hb
  have hb3 := Int.mul_nonneg hb2 hb
  have h1 := Int.mul_nonneg ha hb
  have h2 := Int.mul_nonneg ha2 hb
  have h3 := Int.mul_nonneg ha2 hb2
  have h4 := Int.mul_nonneg ha3 hb
  have h5 := Int.mul_nonneg ha hb2
  have h6 := Int.mul_nonneg ha hb3
  have hc : 0≤27*a^2+27*a*H+36*a+63*H-27 := by grind
  have hd := Int.mul_nonneg hc (show 0≤H^2-U by omega)
  rw [show e=a+2 by dsimp [a]; omega]
  unfold K1
  grind

end DesaiNearTopAgent2

#print axioms DesaiNearTopAgent2.ab_pos
#print axioms DesaiNearTopAgent2.ab_mono
#print axioms DesaiNearTopAgent2.ab_strictB
#print axioms DesaiNearTopAgent2.centered
#print axioms DesaiNearTopAgent2.increment_mono
#print axioms DesaiNearTopAgent2.increment_strict
#print axioms DesaiNearTopAgent2.odd_neg
#print axioms DesaiNearTopAgent2.odd_power_block
#print axioms DesaiNearTopAgent2.cubic_diff
#print axioms DesaiNearTopAgent2.diagonal_identity
#print axioms DesaiNearTopAgent2.j1_divisibility
#print axioms DesaiNearTopAgent2.K1_shift
#print axioms DesaiNearTopAgent2.K1_positive
#print axioms DesaiNearTopAgent2.K1_empty_positive

#print axioms DesaiNearTopAgent2.K1_height
