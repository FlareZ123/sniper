import Std
set_option autoImplicit false
set_option warningAsError true
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace Q1ThreeQuarters15
private theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind
private theorem mul_mono {a b c d : Rat} (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hab : a ≤ b) (hcd : c ≤ d) : a*c ≤ b*d := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hab hc
  have hb : 0 ≤ b := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hcd hb
  grind

theorem isolated (v alpha : Rat) (hv0 : 0 ≤ v) (hv : v ≤ 38/125)
    (ha : alpha ≤ 3/4) : 2*v*(alpha-v) < (1-v)*(1-2*v) := by
  have h1 : 0 ≤ (38/125-v)*(9/2-4*(v+38/125)) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ 2*v*(3/4-alpha) := Rat.mul_nonneg (by grind) (by grind)
  grind

def starMargin (x h alpha : Rat) : Rat :=
  (1-x)^2*(1-2*h)-2*h*(1-h)*(alpha-h)+2*h*(x-h)^2

theorem star_gate (x h alpha : Rat) (hx0 : 0 ≤ x) (hx : x ≤ 9/20)
    (hh0 : 0 ≤ h) (hh : h ≤ 9/40) (ha : alpha ≤ 3/4) :
    0 < starMargin x h alpha := by
  have h1 : 0 ≤ (9/20-x)*(2-x-9/20-4*h+4*h*h) :=
    Rat.mul_nonneg (by grind) (by grind [sq_nonneg h])
  have h2 : 0 ≤ 2*h*(1-h)*(3/4-alpha) :=
    Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  have h3 : 0 ≤ (31-40*h)*(9-40*h) := Rat.mul_nonneg (by grind) (by grind)
  unfold starMargin
  grind

theorem cubic_mono (h H : Rat) (hh : 0 ≤ h) (hH : h ≤ H) (hmax : H ≤ 7/25) :
    2*h*(1-h)*(3/4-h) ≤ 2*H*(1-H)*(3/4-H) := by
  have h1 : 0 ≤ (7/25-H)*(7/2-3*(7/25+H)) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ 3/4-7/2*H+3*H*H := by grind
  have h3 : 0 ≤ (H-h)*(3/4-7/2*H+3*H*H) := Rat.mul_nonneg (by grind) h2
  have h4 : 0 ≤ (H-h)*(H-h)*(7/4-3*H) := Rat.mul_nonneg (sq_nonneg _) (by grind)
  have h5 : 0 ≤ (H-h)*(H-h)*(H-h) := Rat.mul_nonneg (sq_nonneg _) (by grind)
  grind

theorem cubic_bound (h H alpha : Rat) (hh : 0 ≤ h) (hH : h ≤ H) (hmax : H ≤ 7/25)
    (ha : alpha ≤ 3/4) :
    2*h*(1-h)*(alpha-h) ≤ 2*H*(1-H)*(3/4-H) := by
  have h1 := cubic_mono h H hh hH hmax
  have h2 : 0 ≤ 2*h*(1-h)*(3/4-alpha) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  grind

theorem coarse_gate (x h alpha X H : Rat) (hx0 : 0 ≤ x) (hx : x ≤ X)
    (hX : X ≤ 1) (hh0 : 0 ≤ h) (hh : h ≤ H) (hH : H ≤ 7/25)
    (ha : alpha ≤ 3/4)
    (hmargin : (1-X)^2*(1-2*H) ≥ 2*H*(1-H)*(3/4-H)) :
    2*h*(1-h)*(alpha-h) ≤ (1-x)^2*(1-2*h) := by
  have h1 := cubic_bound h H alpha hh0 hh hH ha
  have h2 : (1-X)*(1-X) ≤ (1-x)*(1-x) := mul_mono (by grind) (by grind) (by grind) (by grind)
  have h3 : (1-X)*(1-X)*(1-2*H) ≤ (1-x)*(1-x)*(1-2*h) :=
    mul_mono (by grind [sq_nonneg (1-X)]) (by grind) h2 (by grind)
  grind

theorem path_margins :
    (1-(17/50:Rat))^2*(1-2*(7/25)) ≥ 2*(7/25)*(1-7/25)*(3/4-7/25) ∧
    (1-(47/100:Rat))^2*(1-2*(3/25)) ≥ 2*(3/25)*(1-3/25)*(3/4-3/25) ∧
    (1-(63/100:Rat))^2*(1-2*(3/50)) ≥ 2*(3/50)*(1-3/50)*(3/4-3/50) ∧
    (1-(3/8:Rat))^2*(1-2*(1/4)) ≥ 2*(1/4)*(1-1/4)*(3/4-1/4) ∧
    (1-(41/100:Rat))^2*(1-2*(21/100)) ≥ 2*(21/100)*(1-21/100)*(3/4-21/100) ∧
    (1-(54/100:Rat))^2*(1-2*(1/8)) ≥ 2*(1/8)*(1-1/8)*(3/4-1/8) := by grind

def matchN (x : Rat) : Rat := (1-2*x)*((49/25)*x+(99/100)*(1-x))
def matchD (x : Rat) : Rat := x*(2*x+(1/25)*(1-2*x))

theorem match_product (x y : Rat) (hx : 38/125 ≤ x) (hxy : x ≤ y)
    (hs : x+y = 3/4) : matchD x * matchD y < matchN x * matchN y := by
  have hy : y = 3/4-x := by grind
  subst y
  let z := x*(3/4-x)
  have hxmax : x ≤ 3/8 := by grind
  have hz : (38/125:Rat)*(223/500) ≤ z := by
    have h1 : 0 ≤ (x-38/125)*(3/4-x-38/125) := Rat.mul_nonneg (by grind) (by grind)
    grind
  have hpos : 0 ≤ z := by grind
  have h2 : (38/125:Rat)*(223/500)*((38/125)*(223/500)) ≤ z*z :=
    mul_mono (by grind) (by grind) hz hz
  have he : matchN x * matchN (3/4-x) - matchD x * matchD (3/4-x) =
      (6176*z*z+501732*z-68013)/80000 := by
    unfold matchD matchN z
    grind
  grind

theorem large_singleton (D : Rat) (hD : 24 ≤ D) :
    2*(3*D/4-1)*(D-1) ≤ (D/4)^2*(D-2) := by
  let t := D-24
  have ht : 0 ≤ t := by grind
  have h2 := sq_nonneg t
  have h3 : 0 ≤ t*t*t := Rat.mul_nonneg h2 ht
  grind

def upto (lo hi : Nat) : List Nat := (List.range (hi+1-lo)).map (fun n => lo+n)
def isoOK (D h j a : Nat) : Bool :=
  decide ((D-2)*(a-h)*(a-2*h) < 2*j*(D*(h-1)+a-2*h))
def finiteMatch (D k h : Nat) : Bool :=
  let j := k-h
  if 125*h ≤ 38*D then true else
  if !isoOK D h j D || !isoOK D j h D then true else
  let A := D-h
  let L := 2*D*j*A
  let L' := (D-2)*(D-2*h)*(A+2*j)
  if L ≤ L' then true else
  let M := 2*(D-2)*(D-2*h)*j*(A-2)
  let B0 := max (D-j) (M/(L-L')+1)
  !isoOK D j h (B0+j)
def matchAt (D : Nat) : Bool :=
  (upto (7*D/10+1) (3*D/4)).all (fun k =>
    (upto 2 ((k-1)/2)).all (fun h => finiteMatch D k h))

def needsSingleton (D k : Nat) : Bool :=
  decide ((D-k)^2*(D-2) < 2*(k-1)*(D-1))
def singletonPairs : List (Nat × Nat) :=
  (upto 7 23).flatMap (fun D =>
    ((upto (7*D/10+1) (3*D/4)).filter (needsSingleton D)).map (fun k => (D,k)))
def cornerCheck (D k i j : Nat) : Bool :=
  let A := max D (2*(i+1))-1
  let B := max D (2*(j+1))-1
  let n := A*B-i*B-j*A
  let lhs := (D-2)*n*n
  let rhs := (A+B)*((k-1)*A*B-i*i*B-j*j*A)
  decide (i*B+j*A ≤ A*B) &&
    (decide (lhs ≥ (A+B)*(k-1)*A*B) ||
      (decide (2*i*i*B+(i*i+j*j)*A ≤ (k-1)*A*B) &&
       decide ((i*i+j*j)*B+2*j*j*A ≤ (k-1)*A*B) && decide (lhs ≥ rhs)))
def disjointCheck (D k : Nat) : Bool :=
  (upto 0 ((k-2)/2)).all (fun i => (upto i (k-2-i)).all (cornerCheck D k i))
def leafOK (D k x h a : Nat) : Bool :=
  let i := x+1-h
  decide ((D-2)*(a-x-1)^2*(a-2*h) <
    2*(D*(h-1)+a-2*h)*((k-h)*(a-h)-i*i))
def leafCandidates (D k x : Nat) : List (Nat × Nat) :=
  (x :: upto 2 (x/2)).flatMap (fun h =>
    ((upto (max D (2*(x+1))) (2*h+8*D*(k-h)/(D-2))).filter (leafOK D k x h)).map
      (fun a => (h,a)))
def centralOK (D k x y a b : Nat) : Bool :=
  let A := a-1
  let B := b-1
  let n := A*B-x*B-y*A
  decide ((D-2)*n*n < (A+B)*((k-1)*A*B-x*x*B-y*y*A))
def centralSurvivors (D k : Nat) : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  (upto 2 ((k-1)/2)).flatMap (fun x =>
    let y := k-1-x
    (leafCandidates D k x).flatMap (fun (h,a) =>
      ((leafCandidates D k y).filter (fun (_,b) => centralOK D k x y a b)).map
        (fun (j,b) => (x,y,a,b,h,j))))

theorem finite_singleton_pairs : singletonPairs =
    [(7,5),(8,6),(11,8),(12,9),(14,10),(15,11),(16,12),(18,13),(19,14),(20,15)] := by decide
theorem finite_disjoint_singleton : singletonPairs.all (fun (D,k) => disjointCheck D k) = true := by decide
theorem finite_central_singleton :
    (singletonPairs.map (fun (D,k) => (D,k,centralSurvivors D k)) : List (Nat × Nat × List (Nat × Nat × Nat × Nat × Nat × Nat))) =
      [(7,5,[(2,2,7,7,2,2)]),(8,6,[]),(11,8,[]),(12,9,[(4,4,12,12,4,4)]),
       (14,10,[]),(15,11,[]),(16,12,[]),(18,13,[]),(19,14,[]),(20,15,[])] := by
  apply eq_of_beq
  decide
theorem residual_theta : ((7:Rat)/2-1)/2 > 2-1 ∧
    (4:Rat)*(5/2)/(4-5/2) > 4 ∧ (4:Rat)*(5/2)/(4-5/2) > (8:Rat)*7/15 := by grind

theorem finite_match_7_49 : (upto 7 49).all matchAt = true := by decide
theorem finite_match_50_99 : (upto 50 99).all matchAt = true := by decide
theorem finite_match_100_149 : (upto 100 149).all matchAt = true := by decide
theorem finite_match_150_199 : (upto 150 199).all matchAt = true := by decide

#print axioms isolated
#print axioms star_gate
#print axioms cubic_mono
#print axioms cubic_bound
#print axioms coarse_gate
#print axioms path_margins
#print axioms match_product
#print axioms large_singleton
#print axioms finite_singleton_pairs
#print axioms finite_disjoint_singleton
#print axioms finite_central_singleton
#print axioms residual_theta
#print axioms finite_match_7_49
#print axioms finite_match_50_99
#print axioms finite_match_100_149
#print axioms finite_match_150_199
end Q1ThreeQuarters15
