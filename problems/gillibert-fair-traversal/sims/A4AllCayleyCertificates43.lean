import Std
namespace A4AllCayleyCertificates43
set_option maxRecDepth 100000
set_option maxHeartbeats 0

structure Certificate where
  mask : Nat
  orbitSizes : List Nat
  coefficients : List Nat
  pathCounts : List (List Nat)
  denominator : Nat
  q : Nat
deriving Repr

def weightedCount (coeffs : List Nat) (counts : List (List Nat)) (i : Nat) : Nat :=
  (List.zip coeffs counts).foldl (fun acc p => acc + p.1 * p.2.getD i 0) 0

def validCertificate (c : Certificate) : Bool :=
  c.orbitSizes.foldl (· + ·) 0 == 6 * c.q &&
  c.coefficients.length == c.pathCounts.length &&
  c.coefficients.all (fun n => n > 0) &&
  c.pathCounts.all (fun xs => xs.length == c.orbitSizes.length && xs.foldl (· + ·) 0 == 11) &&
  c.coefficients.foldl (· + ·) 0 == c.denominator * c.q &&
  c.orbitSizes.all (fun s => s == 6 || s == 12) &&
  (List.range c.orbitSizes.length).all (fun i =>
    weightedCount c.coefficients c.pathCounts i == c.denominator * 11 * c.orbitSizes.getD i 0 / 6)

def certificates : List Certificate := [
  { mask := 3, orbitSizes := [12,6], coefficients := [3,6], pathCounts := [[6,5],[8,3]], denominator := 3, q := 3 },
  { mask := 5, orbitSizes := [12,12], coefficients := [4,4], pathCounts := [[3,8],[8,3]], denominator := 2, q := 4 },
  { mask := 7, orbitSizes := [12,6,12], coefficients := [185,145,320], pathCounts := [[1,6,4],[3,0,8],[7,1,3]], denominator := 130, q := 5 },
  { mask := 11, orbitSizes := [12,6,12], coefficients := [320,185,145], pathCounts := [[3,1,7],[4,6,1],[8,0,3]], denominator := 130, q := 5 },
  { mask := 13, orbitSizes := [12,12,12], coefficients := [114,120,36], pathCounts := [[7,1,3],[1,7,3],[2,1,8]], denominator := 45, q := 6 },
  { mask := 14, orbitSizes := [6,12,12], coefficients := [145,320,185], pathCounts := [[0,8,3],[1,3,7],[6,4,1]], denominator := 130, q := 5 },
  { mask := 15, orbitSizes := [12,6,12,12], coefficients := [1190,749,1260,329], pathCounts := [[7,3,1,0],[2,0,1,8],[1,0,7,3],[0,6,1,4]], denominator := 504, q := 7 },
  { mask := 29, orbitSizes := [12,12,12,12], coefficients := [616,240,728,912], pathCounts := [[0,7,3,1],[2,0,8,1],[0,1,3,7],[7,2,1,1]], denominator := 312, q := 8 },
  { mask := 31, orbitSizes := [12,6,12,12,12], coefficients := [9594,12609,17847,10467,999], pathCounts := [[1,2,0,1,7],[8,0,0,2,1],[0,1,7,1,2],[1,2,0,7,1],[5,5,1,0,0]], denominator := 5724, q := 9 },
  { mask := 35, orbitSizes := [12,6,6], coefficients := [52,4,72], pathCounts := [[2,5,4],[6,5,0],[8,1,2]], denominator := 32, q := 4 },
  { mask := 39, orbitSizes := [12,6,12,6], coefficients := [300,360,678,210], pathCounts := [[4,0,1,6],[4,6,0,1],[2,1,7,1],[8,0,3,0]], denominator := 258, q := 6 },
  { mask := 43, orbitSizes := [12,6,12,6], coefficients := [1686,984,516,954], pathCounts := [[0,1,7,3],[4,6,0,1],[7,0,1,3],[8,0,3,0]], denominator := 690, q := 6 },
  { mask := 46, orbitSizes := [6,12,12,6], coefficients := [300,210,678,360], pathCounts := [[0,4,1,6],[0,8,3,0],[1,2,7,1],[6,4,0,1]], denominator := 258, q := 6 },
  { mask := 47, orbitSizes := [12,6,12,12,6], coefficients := [6136,15248,9272,12608,21440], pathCounts := [[0,6,4,0,1],[1,0,7,0,3],[0,1,0,6,4],[1,0,2,8,0],[7,2,1,1,0]], denominator := 8088, q := 8 },
  { mask := 63, orbitSizes := [12,6,12,12,12,6], coefficients := [137100,233490,230870,69730,44870,241640], pathCounts := [[1,3,1,0,0,6],[2,1,1,0,7,0],[2,0,0,7,1,1],[8,2,0,1,0,0],[0,6,1,4,0,0],[2,0,7,1,1,0]], denominator := 95770, q := 10 },
  { mask := 99, orbitSizes := [12,6,6,6], coefficients := [955,150,720,1175], pathCounts := [[2,1,2,6],[3,1,6,1],[2,6,2,1],[8,1,2,0]], denominator := 600, q := 5 },
  { mask := 103, orbitSizes := [12,6,12,6,6], coefficients := [10311,16247,9961,2275,12362], pathCounts := [[2,2,0,6,1],[0,0,7,1,3],[3,6,1,0,1],[5,0,0,1,5],[8,0,3,0,0]], denominator := 7308, q := 7 },
  { mask := 111, orbitSizes := [12,6,12,12,6,6], coefficients := [76032,103707,41355,62604,28323,61227], pathCounts := [[2,1,0,2,6,0],[0,1,7,1,0,2],[0,6,0,4,0,1],[8,0,2,1,0,0],[7,1,0,0,0,3],[1,0,1,7,0,2]], denominator := 41472, q := 9 },
  { mask := 127, orbitSizes := [12,6,12,12,12,6,6], coefficients := [46904,162855,25344,85987,77220,131956,165440], pathCounts := [[1,0,1,0,0,6,3],[0,0,1,0,7,1,2],[0,1,0,4,0,0,6],[0,6,3,0,1,1,0],[8,2,0,0,0,0,1],[3,0,7,1,0,0,0],[2,0,0,7,1,1,0]], denominator := 63246, q := 11 }
]

theorem all_19_rational_certificates_valid : certificates.all validCertificate = true := by decide
theorem all_certificates_nonempty : certificates.length = 19 := by decide

theorem orbit_multiplicity (D s : Nat) (h : s = 6 ∨ s = 12) :
    12 / s * (D * 11 * s / 6) = 22 * D := by
  rcases h with h | h <;> subst s <;> simp

#print axioms all_19_rational_certificates_valid
#print axioms orbit_multiplicity
end A4AllCayleyCertificates43
