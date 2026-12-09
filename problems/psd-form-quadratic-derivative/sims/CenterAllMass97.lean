import Lean
namespace CenterAllMass97

def b0 : List Int := [0,0,0,0,0,0,0,288,768,0,3072,7680]
def b1 : List Int := [288,192,192,10368,10368,4224,576,14976,29952,6144,86016,122880]
def b2 : List Int := [0,0,0,0,0,0,0,288,576,96,3456,7680]
def b3 : List Int := [480,360,360,12960,12960,5760,960,17280,34560,7680,92160,122880]
def bridgeRows : List (Int × List Int) := [
  (3031274321335008,[289,204,204,9826,9826,4046,588,14161,28322,5831,81634,117649]),
  (109918678886208,[36,0,0,2,2,-48,0,16,32,-384,512,4096]),
  (528447872297664,[9,2,-2,0,0,0,-18,-9,18,-81,0,729]),
  (20830092165600,[81,0,0,-1458,-1458,162,0,81,162,-9,-18,1]),
  (28220703681096,[4,4,-12,0,-64,16,8,0,64,-16,-64,64]),
  (1307803494492960,[0,0,0,6,-26,0,0,-12,40,0,-32,64]),
  (38336809715328,[0,0,0,-432,-432,0,0,36,72,0,-12,1]),
  (136270519568180,[0,-36,-20,-630,-854,0,0,0,0,0,0,0]),
  (54999204999616,[0,-9,-2,-198,-737,0,0,0,0,0,0,0]),
  (103825004737430208,[0,0,0,0,1,0,0,0,4,0,16,64]),
  (10076888659815360,[16,12,12,432,432,192,32,576,1152,256,3072,4096]),
  (115113377621405700,[0,0,0,-2,-2,0,0,0,0,0,0,0])]
def commonDen : Int := 2707446307476960
def coeff (k : Nat) : Int := (bridgeRows.map (fun p => p.1 * p.2[k]!)).sum
theorem bridge_positive : bridgeRows.all (fun p => p.1 > 0) = true := by decide
theorem bridge_exact : (List.range 12).all (fun k => coeff k == commonDen*b0[k]! + 2115192427716375*b1[k]! + 1624467784486176*b2[k]! + 913763128773474*b3[k]!) = true := by decide
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k+1)
def shift (p : List Int) (k : Nat) : Int := (List.range p.length).foldl (fun a j => a + p[j]! * Int.ofNat (choose j k)) 0
def den : List Int := [-20225,-210240,-77568,622080]
def denShift : List Int := [314047,1500864,1788672,622080]
theorem den_shift : (List.range den.length).map (shift den) = denShift := by decide
theorem den_positive : denShift.all (fun a => a > 0) = true := by decide
def num : List Int := [-425,-5580,23328]
def numShift : List Int := [17323,41076,23328]
theorem num_shift : (List.range num.length).map (shift num) = numShift := by decide
theorem num_positive : numShift.all (fun a => a > 0) = true := by decide
def res : List Int := [40375,-639000,97280,723456]
def resShift : List Int := [222111,1725928,2267648,723456]
theorem res_shift : (List.range res.length).map (shift res) = resShift := by decide
theorem res_positive : resShift.all (fun a => a > 0) = true := by decide
def mass : List Int := [1007016209375,-1614634875000,8041195432000,-5975003059200,-43718297640960,58589421576192,9167286435840,42258601082880]
def massShift : List Int := [67755585161127,465430590323720,1338640535448640,2067442788756480,1865789144678400,1001023762931712,304977494016000,42258601082880]
theorem mass_shift : (List.range mass.length).map (shift mass) = massShift := by decide
theorem mass_positive : massShift.all (fun a => a > 0) = true := by decide
#print axioms bridge_positive
#print axioms bridge_exact
#print axioms den_shift
#print axioms den_positive
#print axioms num_shift
#print axioms num_positive
#print axioms res_shift
#print axioms res_positive
#print axioms mass_shift
#print axioms mass_positive
end CenterAllMass97
