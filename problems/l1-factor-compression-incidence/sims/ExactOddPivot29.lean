import Lean
open Lean
open Lean.Grind

namespace ExactOddPivot29

def H (p u : Rat) : Rat := 4*p*p*p + 2*u*(u+3-6*p+6*p*p)
def J (p u : Rat) : Rat := -(4*u+6)*p*p*p - 6*u*p*p - 6*u*u*p + 2*u*u

def W (p u : Rat) : Rat := (4*u+6)*p*p*p + 6*u*p*p + 4*u*u

/-- The numerators of g'' for both signed affine multipliers are negative. -/
theorem signed_concavity (p u l : Rat) (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (hu : 0 < u) (hu1 : u ≤ 1) (hl : -(1/2) ≤ l) (hl1 : l ≤ 1/2) :
    -H p u + l*J p u < 0 := by
  have hu0 : 0 ≤ u := Rat.le_of_lt hu
  have hp2 : 0 ≤ p*p := Rat.mul_nonneg hp hp
  have hp3 : 0 ≤ p*p*p := Rat.mul_nonneg hp2 hp
  have hp2le : p*p ≤ p := by
    have hh := Rat.mul_nonneg hp (show 0 ≤ 1-p by grind)
    grind
  have hp3le : p*p*p ≤ 1 := by
    have hh := Rat.mul_nonneg hp2 (show 0 ≤ 1-p by grind)
    grind
  have hu2 : 0 ≤ u*u := Rat.mul_nonneg hu0 hu0
  have hA : 0 ≤ (4*u+6)*p*p*p := by
    have hh := Rat.mul_nonneg (show 0 ≤ 4*u+6 by grind) hp3
    grind
  have hB : 0 ≤ 6*u*p*p := by
    have hh := Rat.mul_nonneg (show 0 ≤ 6*u by grind) hp2
    grind
  have hC : 0 ≤ u*u*p := Rat.mul_nonneg hu2 hp
  have hC' : 0 ≤ u*u*(1-p) := Rat.mul_nonneg hu2 (by grind)
  have hJ1 : J p u ≤ W p u := by grind [J,W]
  have hJ2 : -W p u ≤ J p u := by grind [J,W]
  have hs : 0 ≤ (p-2/3)*(p-2/3) := by
    rcases (show 0 ≤ p-2/3 ∨ 0 ≤ 2/3-p by grind) with h | h
    · exact Rat.mul_nonneg h h
    · have h' := Rat.mul_nonneg h h
      grind
  have hs' : 0 ≤ 18*u*((p-2/3)*(p-2/3)) :=
    Rat.mul_nonneg (by grind) hs
  have hid : 2*H p u - W p u = (2-4*u)*p*p*p + 4*u + 18*u*((p-2/3)*(p-2/3)) := by grind [H,W]
  have hstrict : W p u < 2*H p u := by
    rcases (show u ≤ 1/2 ∨ 1/2 ≤ u by grind) with h | h
    · have hprod := Rat.mul_nonneg (show 0 ≤ 2-4*u by grind) hp3
      grind
    · have hprod := Rat.mul_nonneg (show 0 ≤ 4*u-2 by grind) (show 0 ≤ 1-p*p*p by grind)
      grind
  have hW : 0 ≤ W p u := by grind [W]
  have hterm : l*J p u ≤ W p u/2 := by
    rcases (show 0 ≤ l ∨ l ≤ 0 by grind) with h | h
    · have h1 := Rat.mul_nonneg h (show 0 ≤ W p u - J p u by grind)
      have h2 := Rat.mul_nonneg (show 0 ≤ 1/2-l by grind) hW
      grind
    · have h1 := Rat.mul_nonneg (show 0 ≤ -l by grind) (show 0 ≤ J p u + W p u by grind)
      have h2 := Rat.mul_nonneg (show 0 ≤ 1/2+l by grind) hW
      grind
  grind

/-- Root polynomial at the right bracket x=(m+1)/m is positive. -/
theorem right_bracket (m : Rat) (hm : 2 ≤ m) : 0 < 4*m*m*m-4*m*m-4*m+1 := by
  let k := m-2
  have hk : 0 ≤ k := by grind
  have hk2 := Rat.mul_nonneg hk hk
  have hk3 := Rat.mul_nonneg hk2 hk
  have hid : 4*m*m*m-4*m*m-4*m+1 = 4*k*k*k+20*k*k+28*k+9 := by grind
  grind

#print axioms signed_concavity
#print axioms right_bracket

/-- Integer homogenization of the numerator for the multiplier bound. -/
def lambdaHom (m X Q : Rat) : Rat :=
  let n := m+1
  let d := m*X+n*Q
  let h := d-X
  let a := m*(m-2)*(X+Q)*(X+Q)+4*X*Q-3*Q*Q
  let b := m*m*(X+Q)*(X+Q)-2*m*X*(X+Q)-Q*Q
  m*X*n*d*(X+Q)*(X+Q)*h*Q + (X+2*d)*a*n*n*(X+Q)*Q*Q + m*X*X*h*(Q-2*d)*b

def horner (x : Rat) : List Rat → Rat
  | [] => 0
  | a::as => a+x*horner x as

theorem horner_nonneg (x : Rat) (hx : 0 ≤ x) (cs : List Rat)
    (hc : cs.all (fun c => decide (0 ≤ c)) = true) : 0 ≤ horner x cs := by
  induction cs with
  | nil => simp [horner]
  | cons a as ih =>
    have ha : 0 ≤ a := of_decide_eq_true (List.all_eq_true.mp hc a (by simp))
    have htail : as.all (fun c => decide (0 ≤ c)) = true := by
      apply List.all_eq_true.mpr
      intro c hmem
      exact List.all_eq_true.mp hc c (by simp [hmem])
    exact Rat.add_nonneg ha (Rat.mul_nonneg hx (ih htail))

def row0 : List Rat := [11136, 99200, 312352, 523904, 542664, 370456, 170750, 52836, 10552, 1232, 64]
def row1 : List Rat := [86240, 672336, 1988416, 3198792, 3204942, 2124545, 952573, 286918, 55776, 6336, 320]
def row2 : List Rat := [264752, 1844304, 5127976, 7896864, 7635291, 4903983, 2134736, 624866, 118088, 13040, 640]
def row3 : List Rat := [416160, 2610768, 6799224, 9971316, 9257976, 5736066, 2415054, 684788, 125472, 13440, 640]
def row4 : List Rat := [354600, 1995900, 4813894, 6644273, 5859686, 3468341, 1400290, 381728, 67368, 6960, 320]
def row5 : List Rat := [155304, 769716, 1672794, 2110195, 1717177, 944239, 355977, 90982, 15104, 1472, 64]
def row6 : List Rat := [27216, 113400, 206172, 215226, 142440, 62068, 17828, 3258, 344, 16, 0]

def rows : List (List Rat) := [row0,row1,row2,row3,row4,row5,row6]

def coeffPoly (k z : Rat) : Rat := horner z (rows.map (horner k))

set_option maxHeartbeats 800000 in
/-- The expanded certificate is checked as an identity, not assumed. -/
theorem lambda_identity (k z : Rat) :
    lambdaHom (k+2) ((k+2)*(1+z)+z) ((k+2)*(1+z)) = coeffPoly k z := by
  simp only [lambdaHom, coeffPoly, rows, row0,row1,row2,row3,row4,row5,row6, List.map_cons,List.map_nil,horner]
  grind

theorem lambda_positive (k z : Rat) (hk : 0 ≤ k) (hz : 0 ≤ z) :
    0 < lambdaHom (k+2) ((k+2)*(1+z)+z) ((k+2)*(1+z)) := by
  rw [lambda_identity]
  have h0 : 0 ≤ horner k (row0.tail) := horner_nonneg k hk _ (by decide)
  have h1 : 0 ≤ horner k row1 := horner_nonneg k hk _ (by decide)
  have h2 : 0 ≤ horner k row2 := horner_nonneg k hk _ (by decide)
  have h3 : 0 ≤ horner k row3 := horner_nonneg k hk _ (by decide)
  have h4 : 0 ≤ horner k row4 := horner_nonneg k hk _ (by decide)
  have h5 : 0 ≤ horner k row5 := horner_nonneg k hk _ (by decide)
  have h6 : 0 ≤ horner k row6 := horner_nonneg k hk _ (by decide)
  have htail : 0 ≤ horner z [horner k row1,horner k row2,horner k row3,horner k row4,horner k row5,horner k row6] := by
    apply horner_nonneg z hz
    simp [h1,h2,h3,h4,h5,h6]
  have hh : 0 ≤ z * horner z [horner k row1,horner k row2,horner k row3,horner k row4,horner k row5,horner k row6] := Rat.mul_nonneg hz htail
  have hrow : 0 < horner k row0 := by
    have h := Rat.mul_nonneg hk h0
    change 0 ≤ k * horner k [99200,312352,523904,542664,370456,170750,52836,10552,1232,64] at h
    change 0 < 11136 + k * horner k [99200,312352,523904,542664,370456,170750,52836,10552,1232,64]
    grind
  change 0 < horner k row0 + z * horner z [horner k row1,horner k row2,horner k row3,horner k row4,horner k row5,horner k row6]
  grind

#print axioms horner_nonneg
#print axioms lambda_identity
#print axioms lambda_positive

end ExactOddPivot29
