import TriBorsuk45Bridge
import Std
open Lean.Grind
open Lean.Grind.OrderedRing
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000
namespace NearSpectral45
variable {R : Type} [CommRing R] [LE R] [LT R]
  [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

-- A shifted quadratic times a nonnegative quadratic, plus a linear remainder.
theorem shiftedPositive (x y A B C D E : R) (hx : 0 ≤ x)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hC : 0 < C) (hDisc : 0 < 4*C*E-D*D) :
    0 < y*y*(A*x*x+B*x+C)+D*y+E := by
  have hsq (z : R) : 0 ≤ z*z := by
    simpa [Semiring.pow_two] using (sq_nonneg (a := z))
  have hs := hsq (2*C*y+D)
  have hid : 4*C*(C*y*y+D*y+E) = (2*C*y+D)*(2*C*y+D)+(4*C*E-D*D) := by grind
  have hc : 0 < 4*C := by grind
  have hpos : 0 < C*y*y+D*y+E := by
    by_cases h : 0 < C*y*y+D*y+E
    · exact h
    · have hbad : C*y*y+D*y+E ≤ 0 := by grind
      have hb := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 4*C by grind) hbad
      grind
  have hax := mul_nonneg hA (hsq x)
  have hbx := mul_nonneg hB hx
  have hsum : 0 ≤ A*x*x+B*x := by grind
  have hy := mul_nonneg (hsq y) hsum
  grind

-- In the inactive branch, denominator-cleared a<=1 forces x^2<25.
theorem inactiveLt25 (x a d : R) (hx : 0 ≤ x) (hd : 0 < d) (ha : a ≤ d)
    (hp : d*x*x-4*a*x-2*d ≤ 0) : x*x < 25 := by
  by_cases h5 : 5 ≤ x
  · have h1 := mul_nonneg (show 0 ≤ x-5 by grind) (show 0 ≤ x+1 by grind)
    have h2 := mul_nonneg (show 0 ≤ d-a by grind) hx
    have h3 := mul_nonneg (show 0 ≤ d by grind) h1
    grind
  · have hlt : x < 5 := by grind
    have h1 := mul_le_mul_of_nonneg_right (show x ≤ 5 by grind) hx
    have h2 := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<5 by grind)
    grind

variable [DecidableLE R]
def pp (x : R) : R := if 0 ≤ x then x else 0

-- Exact scaled positive-part polynomial for n=70.
-- Scale=62391839453125000000000000; a=978443/1000000; H=38273/200000; y=2500*x-35603.
theorem poly70 (x : R) (hx : 0 ≤ x) :
    0 < 1698046875*pp (1000000*x*x-3913772*x-2000000)*pp (1000000*x*x-3913772*x-2000000)+(-424989375000000000000000)*x*x+50454805643052734375000000 := by
  by_cases hp : 0 ≤ 1000000*x*x-3913772*x-2000000
  · simp only [pp, ite_eq_left hp]
    let y := 2500*x-35603
    have hId : (1698046875*(1000000*x*x-3913772*x-2000000)*(1000000*x*x-3913772*x-2000000)+(-424989375000000000000000)*x*x+50454805643052734375000000) =
        y*y*(271687500000000*x*x+5611666189500000*x+39808849803955203)+(-17797288182977382)*y+316777563116690231027 := by
      dsimp [y]
      grind
    rw [hId]
    exact shiftedPositive x y 271687500000000 5611666189500000 39808849803955203 (-17797288182977382) 316777563116690231027 hx
      (by grind) (by grind) (by grind) (by grind)
  · simp only [pp, ite_eq_right hp]
    have hlt := inactiveLt25 x 978443 1000000 hx (by grind) (by grind) (by grind)
    have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<424989375000000000000000 by grind)
    grind

-- Denominator-cleared constants in the exact normalization.
theorem scale70 : (1698046875:Int)*53935*701155*18224*1000000*1000000 =
      62391839453125000000000000*(31*701155+29*53935)*805 ∧
    (-424989375000000000000000:Int)*805*701155*2 = 62391839453125000000000000*(-11*701155+29*805) ∧
    (50454805643052734375000000:Int)*701155*200000 =
      62391839453125000000000000*(701155*200000+29*200000-38273*701155) := by decide

theorem trace70 : (978443:Nat)^2*70*69 > 1000000^2*68^2 := by decide

theorem neighbor70 :
    70*Puncture45.chooseRec 69 16 = 133924853538047880 ∧
    34*Puncture45.chooseRec 70 34 = 3708379738939688501780 := by decide

theorem color70 :
    (2470:Nat)*200000*(133924853538047880*701155+3708379738939688501780*29) <
      38273*3708379738939688501780*701155 := by decide

theorem dimension70 : 70*69/2 = 2415 ∧ 2470+1>2415+1 := by decide

theorem binomFilter70 :
    (List.range 34).all (fun t => Puncture45.chooseRec t 16 % 17 == (if t == 16 || t == 33 then 1 else 0)) = true := by decide

-- Exact scaled positive-part polynomial for n=74.
-- Scale=66057618445312500000000000; a=195923/200000; H=19809/100000; y=10000*x-145907.
theorem poly74 (x : R) (hx : 0 ≤ x) :
    0 < 40092968750*pp (200000*x*x-783692*x-400000)*pp (200000*x*x-783692*x-400000)+(-426832031250000000000000)*x*x+52974586174668046875000000 := by
  by_cases hp : 0 ≤ 200000*x*x-783692*x-400000
  · simp only [pp, ite_eq_left hp]
    let y := 10000*x-145907
    have hId : (40092968750*(200000*x*x-783692*x-400000)*(200000*x*x-783692*x-400000)+(-426832031250000000000000)*x*x+52974586174668046875000000) =
        y*y*(16037187500000*x*x+342305427850000*x+2488589583289937)+(-10057677735411747)*y+316621586924715737358 := by
      dsimp [y]
      grind
    rw [hId]
    exact shiftedPositive x y 16037187500000 342305427850000 2488589583289937 (-10057677735411747) 316621586924715737358 hx
      (by grind) (by grind) (by grind) (by grind)
  · simp only [pp, ite_eq_right hp]
    have hlt := inactiveLt25 x 195923 200000 hx (by grind) (by grind) (by grind)
    have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<426832031250000000000000 by grind)
    grind

-- Denominator-cleared constants in the exact normalization.
theorem scale74 : (40092968750:Int)*191771*4410733*61344*200000*200000 =
      66057618445312500000000000*(99*4410733+155*191771)*2701 ∧
    (-426832031250000000000000:Int)*2701*4410733*2 = 66057618445312500000000000*(-35*4410733+155*2701) ∧
    (52974586174668046875000000:Int)*4410733*100000 =
      66057618445312500000000000*(4410733*100000+155*100000-19809*4410733) := by decide

theorem trace74 : (195923:Nat)^2*74*73 > 200000^2*72^2 := by decide

theorem neighbor74 :
    Puncture45.chooseRec 74 17 = 22947657099830664 ∧
    Puncture45.chooseRec 74 36 = 1700179760011004467468 := by decide

theorem color74 :
    (4072:Nat)*100000*(22947657099830664*4410733+1700179760011004467468*155) <
      19809*1700179760011004467468*4410733 := by decide

theorem dimension74 : 74*73/2 = 2701 ∧ 4072+1>2701+1 := by decide

theorem binomFilter74 :
    (List.range 37).all (fun t => ((Puncture45.chooseRec t 17 % 19) != 0) == (t == 17 || t == 18 || t == 36)) = true := by decide

-- Exact scaled positive-part polynomial for n=78.
-- Scale=76266375732421875000000000; a=490333/500000; H=10221/50000; y=5000*x-74651.
theorem poly78 (x : R) (hx : 0 ≤ x) :
    0 < 6647265625*pp (500000*x*x-1961332*x-1000000)*pp (500000*x*x-1961332*x-1000000)+(-468691406250000000000000)*x*x+60678299347778320312500000 := by
  by_cases hp : 0 ≤ 500000*x*x-1961332*x-1000000
  · simp only [pp, ite_eq_left hp]
    let y := 5000*x-74651
    have hId : (6647265625*(500000*x*x-1961332*x-1000000)*(500000*x*x-1961332*x-1000000)+(-468691406250000000000000)*x*x+60678299347778320312500000) =
        y*y*(66472656250000*x*x+1463400313375000*x+10889528299694722)+(4152123993756369)*y+400338881354549067897 := by
      dsimp [y]
      grind
    rw [hId]
    exact shiftedPositive x y 66472656250000 1463400313375000 10889528299694722 (4152123993756369) 400338881354549067897 hx
      (by grind) (by grind) (by grind) (by grind)
  · simp only [pp, ite_eq_right hp]
    have hlt := inactiveLt25 x 490333 500000 hx (by grind) (by grind) (by grind)
    have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<468691406250000000000000 by grind)
    grind

-- Denominator-cleared constants in the exact normalization.
theorem scale78 : (6647265625:Int)*2145*33215*22800*500000*500000 =
      76266375732421875000000000*(1*33215+1*2145)*1001 ∧
    (-468691406250000000000000:Int)*3003*33215*2 = 76266375732421875000000000*(-37*33215+1*3003) ∧
    (60678299347778320312500000:Int)*33215*50000 =
      76266375732421875000000000*(33215*50000+1*50000-10221*33215) := by decide

theorem trace78 : (490333:Nat)^2*78*77 > 500000^2*76^2 := by decide

theorem neighbor78 :
    78*Puncture45.chooseRec 77 18 = 12753988614309742800 ∧
    38*Puncture45.chooseRec 78 38 = 1008390400903824136177980 := by decide

theorem color78 :
    (4781:Nat)*50000*(12753988614309742800*33215+1008390400903824136177980*1) <
      10221*1008390400903824136177980*33215 := by decide

theorem dimension78 : 78*77/2 = 3003 ∧ 4781+1>3003+1 := by decide

theorem binomFilter78 :
    (List.range 38).all (fun t => Puncture45.chooseRec t 18 % 19 == (if t == 18 || t == 37 then 1 else 0)) = true := by decide

-- Exact scaled positive-part polynomial for n=90.
-- Scale=3075460620117187500000000; a=122907/125000; H=2767/12500; y=2500*x-39739.
theorem poly90 (x : R) (hx : 0 ≤ x) :
    0 < 3198437500*pp (125000*x*x-491628*x-250000)*pp (125000*x*x-491628*x-250000)+(-16479589843750000000000)*x*x+2394737404318359375000000 := by
  by_cases hp : 0 ≤ 125000*x*x-491628*x-250000
  · simp only [pp, ite_eq_left hp]
    let y := 2500*x-39739
    have hId : (3198437500*(125000*x*x-491628*x-250000)*(125000*x*x-491628*x-250000)+(-16479589843750000000000)*x*x+2394737404318359375000000) =
        y*y*(7996093750000*x*x+191307758375000*x+1516499653500937)+(-1528045177834464)*y+38345365491638465727 := by
      dsimp [y]
      grind
    rw [hId]
    exact shiftedPositive x y 7996093750000 191307758375000 1516499653500937 (-1528045177834464) 38345365491638465727 hx
      (by grind) (by grind) (by grind) (by grind)
  · simp only [pp, ite_eq_right hp]
    have hlt := inactiveLt25 x 122907 125000 hx (by grind) (by grind) (by grind)
    have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<16479589843750000000000 by grind)
    grind

-- Denominator-cleared constants in the exact normalization.
theorem scale90 : (3198437500:Int)*116145*658155*10208*125000*125000 =
      3075460620117187500000000*(41*658155+13*116145)*445 ∧
    (-16479589843750000000000:Int)*4005*658155*2 = 3075460620117187500000000*(-43*658155+13*4005) ∧
    (2394737404318359375000000:Int)*658155*12500 =
      3075460620117187500000000*(658155*12500+13*12500-2767*658155) := by decide

theorem trace90 : (122907:Nat)^2*90*89 > 125000^2*88^2 := by decide

theorem neighbor90 :
    Puncture45.chooseRec 90 21 = 169935800925669797700 ∧
    Puncture45.chooseRec 90 44 = 101570303433476163296417400 := by decide

theorem color90 :
    (10331:Nat)*12500*(169935800925669797700*658155+101570303433476163296417400*13) <
      2767*101570303433476163296417400*658155 := by decide

theorem dimension90 : 90*89/2 = 4005 ∧ 10331+1>4005+1 := by decide

theorem binomFilter90 :
    (List.range 45).all (fun t => ((Puncture45.chooseRec t 21 % 23) != 0) == (t == 21 || t == 22 || t == 44)) = true := by decide

#print axioms shiftedPositive
#print axioms inactiveLt25
#print axioms poly70
#print axioms scale70
#print axioms trace70
#print axioms neighbor70
#print axioms color70
#print axioms dimension70
#print axioms binomFilter70
#print axioms poly74
#print axioms scale74
#print axioms trace74
#print axioms neighbor74
#print axioms color74
#print axioms dimension74
#print axioms binomFilter74
#print axioms poly78
#print axioms scale78
#print axioms trace78
#print axioms neighbor78
#print axioms color78
#print axioms dimension78
#print axioms binomFilter78
#print axioms poly90
#print axioms scale90
#print axioms trace90
#print axioms neighbor90
#print axioms color90
#print axioms dimension90
#print axioms binomFilter90
-- Uniform certificate for n>=114. L=8000000000, H=1/8.
theorem uniform114 (x : R) (hx : 0 ≤ x) :
    0 < 944*pp (1000*x*x-377*x-18)*pp (1000*x*x-377*x-18)+(-4000000000)*x*x+7000000000 := by
  by_cases hp : 0 ≤ 1000*x*x-377*x-18
  · simp only [pp, ite_eq_left hp]
    let y := 4*x-7
    have hId : 944*(1000*x*x-377*x-18)*(1000*x*x-377*x-18)+(-4000000000)*x*x+7000000000 =
        y*y*(59000000*x*x+162014000*x+142623111)+(15255046)*y+118558739 := by
      dsimp [y]
      grind
    rw [hId]
    exact shiftedPositive x y 59000000 162014000 142623111 (15255046) 118558739 hx
      (by grind) (by grind) (by grind) (by grind)
  · simp only [pp, ite_eq_right hp]
    have hlt : x*x < 1 := by
      by_cases h : 1 ≤ x
      · have hm := mul_nonneg (show 0 ≤ x-1 by grind) (show 0 ≤ 1000*x+623 by grind)
        grind
      · have h1 := mul_le_mul_of_nonneg_right (show x ≤ 1 by grind) hx
        grind
    have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<4000000000 by grind)
    grind

theorem uniformScale114 : (944:Int)*500*1000*1000 = 8000000000*59 ∧
    (-4000000000:Int)*2 = -8000000000 ∧ (7000000000:Int)*8 = 8000000000*(8-1) ∧
    (59:Int)*8*(114-2) ≤ 500*(114-8) ∧
    (377:Int)^2*(114-1) ≥ 16*1000^2 ∧ 18*(114-1) ≥ 2*1000 := by decide

-- Uniform certificate for n>=186. L=675000000, H=1/5.
theorem uniform186 (x : R) (hx : 0 ≤ x) :
    0 < 81*pp (1000*x*x-300*x-11)*pp (1000*x*x-300*x-11)+(-337500000)*x*x+540000000 := by
  by_cases hp : 0 ≤ 1000*x*x-300*x-11
  · simp only [pp, ite_eq_left hp]
    let y := 3*x-5
    have hId : 81*(1000*x*x-300*x-11)*(1000*x*x-300*x-11)+(-337500000)*x*x+540000000 =
        y*y*(9000000*x*x+24600000*x+20112000)+(-3701800)*y+18700801 := by
      dsimp [y]
      grind
    rw [hId]
    exact shiftedPositive x y 9000000 24600000 20112000 (-3701800) 18700801 hx
      (by grind) (by grind) (by grind) (by grind)
  · simp only [pp, ite_eq_right hp]
    have hlt : x*x < 1 := by
      by_cases h : 1 ≤ x
      · have hm := mul_nonneg (show 0 ≤ x-1 by grind) (show 0 ≤ 1000*x+700 by grind)
        grind
      · have h1 := mul_le_mul_of_nonneg_right (show x ≤ 1 by grind) hx
        grind
    have hmul := OrderedRing.mul_lt_mul_of_pos_left hlt (show (0:R)<337500000 by grind)
    grind

theorem uniformScale186 : (81:Int)*25*1000*1000 = 675000000*3 ∧
    (-337500000:Int)*2 = -675000000 ∧ (540000000:Int)*5 = 675000000*(5-1) ∧
    (3:Int)*8*(186-2) ≤ 25*(186-8) ∧
    (300:Int)^2*(186-1) ≥ 16*1000^2 ∧ 11*(186-1) ≥ 2*1000 := by decide

-- R(p+1)/R(p) <= 2/3 for p>=23, and c(p+1)/c(p) >= 2/3.
-- Both denominator-cleared polynomials are positive in t=p-23.
theorem ratioR (t : R) (ht : 0 ≤ t) :
    let p := t+23
    0 < 2*(p-1)*(3*p+1)*(3*p+2)*(3*p+3)-3*(2*p-1)*(2*p)*(2*p+1)*(2*p+2) := by
  dsimp
  have h2 := mul_nonneg ht ht
  have h3 := mul_nonneg h2 ht
  have h4 := mul_nonneg h3 ht
  have hid :
    2*(t+23-1)*(3*(t+23)+1)*(3*(t+23)+2)*(3*(t+23)+3)-
      3*(2*(t+23)-1)*(2*(t+23))*(2*(t+23)+1)*(2*(t+23)+2) =
      6*t^4+558*t^3+19428*t^2+300108*t+1735200 := by grind
  rw [hid]
  grind

theorem ratioC (t : R) (ht : 0 ≤ t) :
    let n := 4*(t+23)-2
    0 < 3*(n-8)*n*(n-1)*(n-3)*(n-5)-2*(n-12)*(n+4)*(n+3)*(n+1)*(n-1) := by
  dsimp
  have h2 := mul_nonneg ht ht
  have h3 := mul_nonneg h2 ht
  have h4 := mul_nonneg h3 ht
  have h5 := mul_nonneg h4 ht
  have hid :
    let n := 4*(t+23)-2
    3*(n-8)*n*(n-1)*(n-3)*(n-5)-2*(n-12)*(n+4)*(n+3)*(n+1)*(n-1) =
      1024*t^5+104704*t^4+4266944*t^3+86615216*t^2+875640384*t+3526524252 := by
    dsimp
    grind
  rw [hid]
  grind

theorem cTail (n : R) (hn : 90 ≤ n) : n*n*(n-12) < (n-1)*(n-3)*(n-5) := by
  have hnn := mul_nonneg (show 0 ≤ n by grind) (show 0 ≤ n by grind)
  grind

theorem bertrandBridge (n : R) (hn : 186 ≤ n) :
    165*((2*n+2)*(2*n+1)) < 4*n*n*n := by
  have h1 := mul_nonneg (show 0 ≤ n-186 by grind) (show 0 ≤ n*n by
    simpa [Semiring.pow_two] using (sq_nonneg (a := n)))
  have h2 := mul_nonneg (show 0 ≤ n-186 by grind) (show 0 ≤ n by grind)
  grind

theorem baseR : 10*Puncture45.chooseRec 90 21*658155 < Puncture45.chooseRec 90 44*13 := by decide

theorem finiteBridges : (114:Nat)^3 > 132*(146*145/2) ∧ (146:Nat)^3 > 132*(186*185/2) := by decide

#print axioms uniform114
#print axioms uniformScale114
#print axioms uniform186
#print axioms uniformScale186
#print axioms ratioR
#print axioms ratioC
#print axioms cTail
#print axioms bertrandBridge
#print axioms baseR
#print axioms finiteBridges

end NearSpectral45
