import Std

-- Each entry: order m, complete cut q, minimum l, next cut q'.
private def cuts : List (Int × Int × Int × Int) :=
  [(6,-7,-138,-90), (7,-90,-483,-371), (8,-371,-592,-889),
   (9,-889,-1134,-1826), (10,-1826,-2160,-3403),
   (11,-3403,-3900,-5904), (12,-5904,-6432,-9659),
   (13,-9659,-10200,-15084), (14,-15084,-15660,-22683),
   (15,-22683,-23100,-33031), (16,-33031,-33120,-46801)]

theorem repairTiltStrictCuts : cuts.all (fun (m,q,l,r) =>
    decide ((m-4)*r < l + m*(q+1) ∧ l ≤ q)) = true := by decide

-- Densities expressed with a common positive scale t; rhs already
-- includes the finite correction and the local certificate.
theorem repairTiltTransfer (t x z k h rhs : Int)
    (hr : 10*h ≤ 10*t - 10*x + 5*z + 2*k)
    (hs : 195*x + 10*z + 4*k ≤ rhs) :
    215*(t-x) ≥ 195*t + 20*h - rhs := by omega

theorem repairTiltOddMoment (z t : Int) (hz : 0 ≤ z) :
    120*(t-z) + 20*z ≤ 120*t := by omega

theorem repairTiltConstants :
    (46800 : Int)*119 = 300*3*6188 ∧
    (4756 : Int)* (3*215*119) = 5117 * (8*(75*119-900)+20*3*119) ∧
    (4756 : Int)*4947 > 4586*5117 := by decide

#print axioms repairTiltStrictCuts
#print axioms repairTiltTransfer
#print axioms repairTiltOddMoment
#print axioms repairTiltConstants
