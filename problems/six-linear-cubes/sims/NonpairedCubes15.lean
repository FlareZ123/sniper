import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace NonpairedCubes15

def zs (m w : Int) : List Int :=
  ((List.range 15).map (fun k => (w*m)%80 + 80*(Int.ofNat k-7))).filter
    (fun z => decide (w*z*z ≤ m*m))

def solutions (m : Int) : List (Int × Int × Int × Int) :=
  (zs m 27).flatMap (fun x =>
    (zs m 45).flatMap (fun y =>
      (zs m 57).flatMap (fun z =>
        (zs m 60).filterMap (fun t =>
          if 729*x + 2025*y + 3249*z + 3600*t == m &&
             27*x*x + 45*y*y + 57*z*z + 60*t*t == m*m then
            some (x,y,z,t)
          else none))))

def smallSolutions : List (Int × Int × Int × Int × Int) :=
  (List.range 52).flatMap (fun k =>
    let m := 9*(Int.ofNat k+1)
    (solutions m).map (fun (x,y,z,t) => (m,x,y,z,t)))

theorem no_small : smallSolutions = [] := by decide

theorem at_477 : solutions 477 = [(79,25, -11, -20)] := by decide

theorem coefficient_witness :
  (1:Int)^3 + 80^3 - 27^3 - 45^3 - 57^3 - 60^3 = 0 ∧
  (80:Int)^2*477 + 27^2*(-160) + 45^2*(-268) + 57^2*(-340) + 60^2*(-358) = 0 ∧
  (80:Int)*477^2 - 27*(-160)^2 - 45*(-268)^2 - 57*(-340)^2 - 60*(-358)^2 = 0 ∧
  (477:Int)^3 + (-160)^3 + (-268)^3 + (-340)^3 + (-358)^3 = -211 := by decide

theorem cutoff : (27:Int)^3*8^2 > 1000^2 ∧
    (992:Int)*477^3 > 1000*210*80^3 := by decide

-- A bounded congruent integer has a representative in the 15-element chart.
theorem chart (z r : Int) (hr0 : 0 ≤ r) (hr1 : r < 80)
    (hz0 : -477 ≤ z) (hz1 : z ≤ 477) (hc : z % 80 = r) :
    ∃ k : Int, -7 ≤ k ∧ k ≤ 7 ∧ z = r + 80*k := by
  refine ⟨z / 80, ?_, ?_, ?_⟩ <;> omega

#print axioms no_small
#print axioms at_477
#print axioms coefficient_witness
#print axioms cutoff
#print axioms chart
end NonpairedCubes15
