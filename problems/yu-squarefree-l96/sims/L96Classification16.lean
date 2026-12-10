import L96Agent16

namespace L96Classification16
open Lean.Grind
open L96Agent16

-- The six unordered triple polynomials and integer multipliers were generated
-- by exact rational row reduction in Agent 87's 2+2+2 certificate.
-- The following theorem verifies the explicit identity in every commutative
-- ring, independently of the external computer algebra system.

def E0 {R : Type} [CommRing R] (x z y t : R) : R :=
  2 * x^2 * t +
  x^2 +
  4 * x * z * y +
  4 * x * z * t +
  4 * x * z +
  2 * x * y +
  4 * x * t +
  2 * z^2 * y +
  z^2 +
  4 * z * y +
  2 * z * t

def E1 {R : Type} [CommRing R] (x z y t : R) : R :=
  4 * x * y * t +
  2 * x * y +
  2 * x * t^2 +
  4 * x * t +
  2 * z * y^2 +
  4 * z * y * t +
  4 * z * y +
  2 * z * t +
  y^2 +
  4 * y * t +
  t^2

def E2 {R : Type} [CommRing R] (x z y t : R) : R :=
  2 * x * z * t +
  4 * x * z +
  4 * x * t +
  2 * x +
  z^2 * y +
  2 * z^2 +
  4 * z * y +
  4 * z * t +
  4 * z +
  y +
  2 * t

def E3 {R : Type} [CommRing R] (x z y t : R) : R :=
  x * t^2 +
  4 * x * t +
  x +
  2 * z * y * t +
  4 * z * y +
  4 * z * t +
  2 * z +
  4 * y * t +
  2 * y +
  2 * t^2 +
  4 * t

def E4 {R : Type} [CommRing R] (x z y t : R) : R :=
  x^2 * t +
  2 * x^2 +
  2 * x * z * y +
  4 * x * z +
  4 * x * y +
  4 * x * t +
  4 * x +
  4 * z * y +
  2 * z +
  2 * y +
  t

def E5 {R : Type} [CommRing R] (x z y t : R) : R :=
  2 * x * y * t +
  4 * x * y +
  4 * x * t +
  2 * x +
  z * y^2 +
  4 * z * y +
  z +
  2 * y^2 +
  4 * y * t +
  4 * y +
  2 * t

def P0 {R : Type} [CommRing R] (x z y t : R) : R :=
  -34073120 * x^2 * z * t +
  -136292480 * x^2 * z +
  -149172520 * x^2 * y +
  115099400 * x^2 +
  68146240 * x * z^2 * t +
  17036560 * x * z^2 +
  74586260 * x * z * y * t +
  -361924280 * x * z * y +
  -217318760 * x * z * t +
  -366491280 * x * z +
  149172520 * x * y^2 * t +
  -76046088 * x * y^2 +
  -264271920 * x * y * t +
  -301041732 * x * y +
  115099400 * x * t +
  34073120 * z^3 * y +
  17036560 * z^3 * t +
  34073120 * z^3 +
  77311032 * z^2 * y * t +
  -391365670 * z^2 * y +
  -106771444 * z^2 * t^2 +
  -175202216 * z^2 * t +
  -274796188 * z^2 +
  73126432 * z * y^3 +
  357984266 * z * y^2 * t +
  -96516656 * z * y^2 +
  -339108452 * z * y * t^2 +
  -486822292 * z * y * t +
  -307875696 * z * y +
  -114352990 * z * t^3 +
  -448458080 * z * t^2 +
  -147851488 * z * t +
  -56843872 * z +
  -59273698 * y^3 +
  -89648832 * y^2 * t^2 +
  124187588 * y^2 * t +
  -58149052 * y^2 +
  -177180472 * y * t^3 +
  -613147258 * y * t^2 +
  203769000 * y * t +
  375508594 * y +
  -28354064 * t^4 +
  -142799104 * t^3 +
  -52363444 * t^2 +
  399192756 * t +
  29683200

def P1 {R : Type} [CommRing R] (x z y t : R) : R :=
  74586260 * x^3 +
  -42591400 * x^2 * z^2 +
  -74586260 * x^2 * z * y +
  217318760 * x^2 * z +
  149902434 * x^2 * y +
  -3220010 * x^2 +
  -51109680 * x * z^3 +
  -158056435 * x * z^2 * y +
  -74586260 * x * z^2 * t +
  278367774 * x * z^2 +
  -149172520 * x * z * y^2 +
  -149172520 * x * z * y * t +
  237913732 * x * z * y +
  228433652 * x * z * t^2 +
  413618786 * x * z * t +
  -246216440 * x * z +
  1459828 * x * y^2 +
  -40131272 * x * y * t^2 +
  -218213088 * x * y * t +
  -159447335 * x * y +
  8905790 * x * t^3 +
  174210937 * x * t^2 +
  70978608 * x * t +
  -155335353 * x +
  -8518280 * z^4 +
  -146719354 * z^3 * y +
  40608302 * z^3 * t +
  -13236844 * z^3 +
  -126119418 * z^2 * y^2 +
  116441272 * z^2 * y * t +
  -102123087 * z^2 * y +
  143643788 * z^2 * t^2 +
  300444888 * z^2 * t +
  -9510334 * z^2 +
  -77142896 * z * y^2 * t +
  -226244168 * z * y^2 +
  31923756 * z * y * t^2 +
  199617442 * z * y * t +
  -85381422 * z * y +
  56708128 * z * t^3 +
  37154616 * z * t^2 +
  372916728 * z * t +
  -243634794 * z +
  -335143280 * y^2 * t +
  -324729366 * y^2 +
  -563369024 * y * t^2 +
  -85230240 * y * t +
  -397910611 * y +
  -248330644 * t^3 +
  -18141134 * t^2 +
  185773966 * t +
  27348672

def P2 {R : Type} [CommRing R] (x z y t : R) : R :=
  17036560 * x^3 +
  85182800 * x^2 * z * y +
  68146240 * x^2 * z +
  149172520 * x^2 * y^2 +
  64926230 * x^2 * y +
  -34073120 * x * z^2 * y +
  -136292480 * x * z^2 * t +
  -85182800 * x * z^2 +
  316112870 * x * z * y^2 +
  325552264 * x * z * y +
  181357704 * x * z * t^2 +
  278860150 * x * z * t +
  355839224 * x * z +
  298345040 * x * y^3 +
  176142087 * x * y^2 +
  56093278 * x * y +
  -142425454 * x * t^3 +
  -502403319 * x * t^2 +
  121821334 * x * t +
  -105704248 * x +
  -51109680 * z^3 * y +
  -34073120 * z^3 * t +
  -34073120 * z^3 +
  293438708 * z^2 * y^2 +
  126876740 * z^2 * y * t +
  437545532 * z^2 * y +
  213542888 * z^2 * t^2 +
  343885052 * z^2 * t +
  252386462 * z^2 +
  105985972 * z * y^3 +
  -35116468 * z * y^2 * t +
  408137176 * z * y^2 +
  106078420 * z * y * t^2 +
  83636768 * z * y * t +
  246245452 * z * y +
  228705980 * z * t^3 +
  48472134 * z * t^2 +
  41499706 * z * t +
  -285205920 * z +
  -6239296 * y^3 * t +
  244666814 * y^3 +
  151073312 * y^2 * t^2 +
  49801192 * y^2 * t +
  286194181 * y^2 +
  240944688 * y * t^3 +
  -335925506 * y * t^2 +
  -383246456 * y * t +
  -371920992 * y +
  56708128 * t^4 +
  -90473268 * t^3 +
  -431601307 * t^2 +
  -651835352 * t +
  -14841600

def P3 {R : Type} [CommRing R] (x z y t : R) : R :=
  68146240 * x^3 * z +
  -149172520 * x^3 +
  85182800 * x^2 * z^2 +
  -298345040 * x^2 * y^2 +
  228738972 * x^2 * y +
  68146240 * x * z^3 +
  161490806 * x * z^2 * y +
  -104353068 * x * z^2 +
  -47286020 * x * z * y^2 +
  -232017584 * x * z +
  -93548392 * x * y^3 +
  194426568 * x * y^2 +
  -339871468 * x * y +
  -113829420 * x * t^3 +
  367041462 * x * t^2 +
  -418475708 * x * t +
  122358896 * x +
  17036560 * z^4 +
  112081004 * z^3 * y +
  -81216604 * z^3 * t +
  -46842128 * z^3 +
  -204628468 * z^2 * y^2 +
  -90457090 * z^2 * y * t +
  -257942892 * z^2 * y +
  -287287576 * z^2 * t^2 +
  -263543596 * z^2 * t +
  -293364428 * z^2 +
  80262544 * z * y^3 +
  136474212 * z * y^2 * t +
  243950394 * z * y^2 +
  -63847512 * z * y * t^2 +
  303065580 * z * y * t +
  -549656160 * z * y +
  -113416256 * z * t^3 +
  274950072 * z * t^2 +
  101020326 * z * t +
  570411840 * z +
  38571448 * y^3 +
  228752658 * y^2 * t +
  99242075 * y^2 +
  174632496 * y * t^2 +
  -358895638 * y * t +
  105704248 * y +
  -8905790 * t^3 +
  -23861253 * t^2 +
  285205920 * t +
  7420800

def P4 {R : Type} [CommRing R] (x z y t : R) : R :=
  102219360 * z^2 * t +
  102219360 * z^2 +
  -146252864 * z * y^3 +
  -370337472 * z * y^2 * t +
  -455130520 * z * y^2 +
  62827336 * z * y * t^2 +
  29947432 * z * y * t +
  314566880 * z * y +
  56689584 * z * t^3 +
  5995440 * z * t^2 +
  281518776 * z * t +
  93548392 * y^3 * t +
  1459828 * y^3 +
  339822752 * y^2 * t^2 +
  -82603176 * y^2 * t +
  -43383860 * y^2 +
  399000328 * y * t^3 +
  487770268 * y * t^2 +
  579058208 * y * t +
  81423512 * y +
  152725968 * t^4 +
  282433336 * t^3 +
  202461820 * t^2 +
  120656752 * t +
  29683200

def P5 {R : Type} [CommRing R] (x z y t : R) : R :=
  -14841600

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem doubled_identity {R : Type} [CommRing R] (x z y t : R) :
  P0 x z y t * E0 x z y t +
  P1 x z y t * E1 x z y t +
  P2 x z y t * E2 x z y t +
  P3 x z y t * E3 x z y t +
  P4 x z y t * E4 x z y t +
  P5 x z y t * E5 x z y t = 66787200 * x := by
  simp only [E0, E1, E2, E3, E4, E5, P0, P1, P2, P3, P4, P5]
  grind

def doubled {R : Type} [CommRing R] (x z : R) : Form R := fun j =>
  if j.val < 2 then 1 else if j.val < 4 then x else z

set_option maxHeartbeats 0 in
theorem coeff_E0 {R : Type} [CommRing R] (x z y t : R) :
  p5 (deleteCoord unitForm 0) (deleteCoord (doubled x z) 0)
    (deleteCoord (doubled y t) 0) = 4 * E0 x z y t := by
  simp (config := {decide := true}) [p5, deleteCoord, unitForm, doubled, E0]
  grind

set_option maxHeartbeats 0 in
theorem coeff_E1 {R : Type} [CommRing R] (x z y t : R) :
  p5 (deleteCoord unitForm 0) (deleteCoord (doubled y t) 0)
    (deleteCoord (doubled x z) 0) = 4 * E1 x z y t := by
  simp (config := {decide := true}) [p5, deleteCoord, unitForm, doubled, E1]
  grind

set_option maxHeartbeats 0 in
theorem coeff_E2 {R : Type} [CommRing R] (x z y t : R) :
  p5 (deleteCoord unitForm 2) (deleteCoord (doubled x z) 2)
    (deleteCoord (doubled y t) 2) = 4 * E2 x z y t := by
  simp (config := {decide := true}) [p5, deleteCoord, unitForm, doubled, E2]
  grind

set_option maxHeartbeats 0 in
theorem coeff_E3 {R : Type} [CommRing R] (x z y t : R) :
  p5 (deleteCoord unitForm 2) (deleteCoord (doubled y t) 2)
    (deleteCoord (doubled x z) 2) = 4 * E3 x z y t := by
  simp (config := {decide := true}) [p5, deleteCoord, unitForm, doubled, E3]
  grind

set_option maxHeartbeats 0 in
theorem coeff_E4 {R : Type} [CommRing R] (x z y t : R) :
  p5 (deleteCoord unitForm 4) (deleteCoord (doubled x z) 4)
    (deleteCoord (doubled y t) 4) = 4 * E4 x z y t := by
  simp (config := {decide := true}) [p5, deleteCoord, unitForm, doubled, E4]
  grind

set_option maxHeartbeats 0 in
theorem coeff_E5 {R : Type} [CommRing R] (x z y t : R) :
  p5 (deleteCoord unitForm 4) (deleteCoord (doubled y t) 4)
    (deleteCoord (doubled x z) 4) = 4 * E5 x z y t := by
  simp (config := {decide := true}) [p5, deleteCoord, unitForm, doubled, E5]
  grind

set_option maxHeartbeats 0 in
theorem doubled_exclusion {R : Type} [Field R] [IsCharP R 0] (x z y t : R)
  (ha : allZero unitForm (doubled x z) (doubled y t))
  (hb : allZero unitForm (doubled y t) (doubled x z)) : x = 0 := by
  have h0 := ha 0; rw [coeff_E0] at h0
  have h1 := hb 0; rw [coeff_E1] at h1
  have h2 := ha 2; rw [coeff_E2] at h2
  have h3 := hb 2; rw [coeff_E3] at h3
  have h4 := ha 4; rw [coeff_E4] at h4
  have h5 := hb 4; rw [coeff_E5] at h5
  have h := doubled_identity x z y t
  have h4c : (4 : R) ≠ 0 := by
    intro h
    have h' := (IsCharP.ofNat_eq_zero_iff (α := R) 0 4).mp h
    omega
  have hLc : (66787200 : R) ≠ 0 := by
    intro h
    have h' := (IsCharP.ofNat_eq_zero_iff (α := R) 0 66787200).mp h
    omega
  have hinv4 := Field.mul_inv_cancel h4c
  have hinvL := Field.mul_inv_cancel hLc
  grind

-- Generic moment equations and ratio-polynomial elimination.
def H6 {R : Type} [CommRing R] (a b : Form R) : R :=
  (sum6 a * sum6 a - square6 a) * sum6 b - 2 * sum6 a * dot6 a b + 2 * mixed6 a b

set_option maxHeartbeats 0 in
theorem sum_omissions {R : Type} [CommRing R] (a b : Form R) :
  sum6 (fun j => p5 (deleteCoord unitForm j) (deleteCoord a j) (deleteCoord b j)) = 6 * H6 a b := by
  simp (config := {decide := true}) [sum6,p5,deleteCoord,unitForm,H6,square6,dot6,mixed6]
  grind

set_option maxHeartbeats 0 in
theorem omit_mixed {R : Type} [CommRing R] (a b : Form R) (j : Fin 6) :
  mixed5 (deleteCoord a j) (deleteCoord b j) = mixed6 a b - a j * a j * b j := by
  have h : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by omega
  rcases h with h | h | h | h | h | h <;> subst j <;>
    simp (config := {decide := true}) [mixed5,mixed6,deleteCoord] <;> grind

set_option maxHeartbeats 0 in
theorem omission_formula {R : Type} [CommRing R] (a b : Form R) (j : Fin 6) :
  p5 (deleteCoord unitForm j) (deleteCoord a j) (deleteCoord b j) =
  2 * (H6 a b - b j * (sum6 a * sum6 a - square6 a)
      - 2 * a j * (sum6 a * sum6 b - dot6 a b)
      + 2 * a j * a j * sum6 b + 4 * sum6 a * a j * b j - 6 * a j * a j * b j) := by
  rw [omit_unit,coeff_moments,omit_sum,omit_sum,omit_square,omit_dot,omit_mixed]
  unfold H6
  grind

set_option maxHeartbeats 0 in
theorem pointwise_necessity {R : Type} [Field R] [IsCharP R 0] (a b : Form R)
  (h : allZero unitForm a b) (j : Fin 6) :
  b j * (6 * a j * a j - 4 * sum6 a * a j + (sum6 a * sum6 a - square6 a)) =
  2 * a j * (sum6 b * a j + dot6 a b - sum6 a * sum6 b) := by
  have ht := sum_omissions a b
  unfold sum6 at ht
  simp only [h 0,h 1,h 2,h 3,h 4,h 5] at ht
  have hj := h j
  rw [omission_formula] at hj
  have h2 : (2:R) ≠ 0 := by
    intro hh
    have := (IsCharP.ofNat_eq_zero_iff (α:=R) 0 2).mp hh
    omega
  have h6 : (6:R) ≠ 0 := by
    intro hh
    have := (IsCharP.ofNat_eq_zero_iff (α:=R) 0 6).mp hh
    omega
  have hi2 := Field.mul_inv_cancel h2
  have hi6 := Field.mul_inv_cancel h6
  grind

set_option maxHeartbeats 0 in
theorem ratio_relation {R : Type} [CommRing R] (a r A B X Y K : R)
  (h1 : r*(6*a*a-4*A*a+X)=2*(B*a+K))
  (h2 : 6*(r*a)*(r*a)-4*B*(r*a)+Y=2*r*(A*(r*a)+K)) :
  2*a*r*(B-A*r)+X*r*r-Y=0 := by grind

set_option maxHeartbeats 0 in
theorem one_centered_quartic {R : Type} [CommRing R] (a r C Y K : R)
  (h1 : 2*a*r=C*r*r+Y) (h2 : r*(6*a*a-C)=2*(a+K)) :
  3*C*C*r^4+(6*C*Y-4*C)*r*r-4*K*r+3*Y*Y-2*Y=0 := by
  calc
    _ = 3*(C*r*r+Y)^2-4*C*r*r-4*K*r-2*Y := by grind
    _ = 3*(2*a*r)^2-4*C*r*r-4*K*r-2*Y := by rw [← h1]
    _ = 2*r*(r*(6*a*a-C)-2*(a+K)) := by grind
    _ = 0 := by rw [h2]; grind

set_option maxHeartbeats 0 in
theorem unequal_quartic {R : Type} [CommRing R] (a r X Y K : R)
  (h1 : 2*a*r*(1-r)=Y-X*r*r) (h2 : r*(6*a*a-4*a+X)=2*(a+K)) :
  (3*X*X-2*X)*r^4+(-4*K-2*X)*r^3+(8*K-6*X*Y+4*X+4*Y)*r*r+
    (-4*K-2*Y)*r+3*Y*Y-2*Y=0 := by
  calc
    _ = 3*(Y-X*r*r)^2-(4*r*(1-r)+2*(1-r))*(Y-X*r*r)+
      2*X*r*r*(1-r)^2-4*K*r*(1-r)^2 := by grind
    _ = 3*(2*a*r*(1-r))^2-(4*r*(1-r)+2*(1-r))*(2*a*r*(1-r))+
      2*X*r*r*(1-r)^2-4*K*r*(1-r)^2 := by rw [← h1]
    _ = 2*r*(1-r)^2*(r*(6*a*a-4*a+X)-2*(a+K)) := by grind
    _ = 0 := by rw [h2]; grind

set_option maxHeartbeats 0 in
theorem equal_quadratic {R : Type} [CommRing R] (a r X K : R)
  (h1 : 2*a*r=X*(1+r)) (h2 : r*(6*a*a-4*a+X)=2*(a+K)) :
  (3*X*X-2*X)*(r*r+1)+(6*X*X-6*X-4*K)*r=0 := by
  calc
    _ = 3*(X*(1+r))^2-4*r*(X*(1+r))+2*X*r*r-2*(X*(1+r))-4*K*r := by grind
    _ = 3*(2*a*r)^2-4*r*(2*a*r)+2*X*r*r-2*(2*a*r)-4*K*r := by rw [← h1]
    _ = 2*r*(r*(6*a*a-4*a+X)-2*(a+K)) := by grind
    _ = 0 := by rw [h2]; grind

-- In the nonreal triple-repeat branch the omitted base coefficient is 12.
set_option maxHeartbeats 0 in
theorem triple_repeat_minus {R : Type} [CommRing R] (x : R) (h : x*x = -2) :
  let a := x-1; let b := -x-1
  3*(b+2*a)+6*(a*a+2*a*b)+3*a*a*b = 12 := by
  dsimp
  grind

-- Affine singleton-system determinant and augmented minors.
def m00 {R : Type} [CommRing R] (x y : R) : R := 2*x*y+4*x+4*y+2
def m01 {R : Type} [CommRing R] (x : R) : R := x*x+4*x+1
def c0 {R : Type} [CommRing R] (x y : R) : R := -2*x*x-4*x*y-4*x-2*y

theorem minors {R : Type} [CommRing R] (x y : R) :
  m00 x y*m00 x y-m01 x*m01 y =
    3*(x*x*y*y+4*x*x*y+5*x*x+4*x*y*y+8*x*y+4*x+5*y*y+4*y+1) ∧
  m00 x y*c0 y x-m01 y*c0 x y = -6*(y+1)*(x*x*y+x*x+2*x*y+y*y+y) ∧
  m01 x*c0 y x-m00 x y*c0 x y = 6*(x+1)*(x*x+x*y*y+2*x*y+x+y*y) := by
  simp only [m00,m01,c0]
  grind

set_option maxHeartbeats 0 in
theorem singleton_affine {R : Type} [CommRing R] (x y z t : R) :
  p5 unitFive (fun i => if i.val<2 then 1 else if i.val<4 then x else z)
    (fun i => if i.val<2 then 1 else if i.val<4 then y else t) =
    4*(m00 x y*z+m01 x*t-c0 x y) := by
  simp (config := {decide := true}) [p5,unitFive,m00,m01,c0]
  grind

-- The two independent remaining omissions for (1,1)^2,(I,-I)^2,(z,t),(p,q).
set_option maxHeartbeats 0 in
theorem special_singletons {R : Type} [Field R] [IsCharP R 0] (I z p t q : R)
  (hI : I*I = -1) (ht : 2*t = 2*I*z+I-1) (hq : 2*q=2*I*p+I-1)
  (h1 : p5 unitFive (fun i => if i.val=0 then 1 else if i.val<3 then I else if i.val=3 then z else p)
       (fun i => if i.val=0 then 1 else if i.val<3 then -I else if i.val=3 then t else q)=0)
  (h2 : p5 unitFive (fun i => if i.val=0 then 1 else if i.val<3 then -I else if i.val=3 then t else q)
       (fun i => if i.val=0 then 1 else if i.val<3 then I else if i.val=3 then z else p)=0) :
  2*p*z = -I ∧ 2*(p+z) = -1-I := by
  simp (config := {decide := true}) [p5,unitFive] at h1 h2
  have h2c : (2:R) ≠ 0 := by
    intro h
    have := (IsCharP.ofNat_eq_zero_iff (α:=R) 0 2).mp h
    omega
  have h3c : (3:R) ≠ 0 := by
    intro h
    have := (IsCharP.ofNat_eq_zero_iff (α:=R) 0 3).mp h
    omega
  have hi2 := Field.mul_inv_cancel h2c
  have hi3 := Field.mul_inv_cancel h3c
  grind

set_option maxHeartbeats 0 in
theorem singleton_hyperbola {R : Type} [CommRing R] (I z p t : R)
  (hI : I*I = -1) (ht : 2*t=2*I*z+I-1)
  (hp : 2*p*z = -I) (hs : 2*(p+z) = -1-I) :
  2*z*t = (1-I)*z+(1+I)*t := by
  grind

#print axioms doubled_identity
#print axioms doubled_exclusion
#print axioms pointwise_necessity
#print axioms one_centered_quartic
#print axioms unequal_quartic
#print axioms equal_quadratic
#print axioms triple_repeat_minus
#print axioms minors
#print axioms singleton_affine
#print axioms special_singletons
#print axioms singleton_hyperbola
end L96Classification16
