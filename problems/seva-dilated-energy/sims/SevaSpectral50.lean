import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def endpoints : Array Int := #[0,438579,940714,1048310,1471556,1925381]
def modulus : Int := 3000001
def signs (a b c d : Nat) : Int := if (a+b+c+d)%2=0 then 1 else -1
def bterm (a b c d : Nat) : Int :=
  let t := (endpoints[a]! - endpoints[b]! + 2*(endpoints[c]! - endpoints[d]!)) % modulus
  signs a b c d * t^2 * (modulus-t)^2
def signedSum : Int := (List.range 6).foldl (fun s a => (List.range 6).foldl (fun s b => (List.range 6).foldl (fun s c => (List.range 6).foldl (fun s d => s + bterm a b c d) s) s) s) 0
def width : Int := endpoints[1]! - endpoints[0]! + endpoints[3]! - endpoints[2]! + endpoints[5]! - endpoints[4]!
-- Energy ratio = (96 width^4 - signedSum)/(96 modulus width^3).
theorem exactWidth : width = 1000000 := by decide
theorem strictDensity : 3 * width < modulus := by decide
theorem exactRatio : (96 * width^4 - signedSum) * 12000000000000000000 = 5162566750243837579 * (96 * modulus * width^3) := by decide
theorem improvesLower : (5162566750243837579 : Int) * 76800000 > 33040343 * 12000000000000000000 := by decide
-- At density 1/3, upper ratio = 1/3 + (c^2 + (1-c)^2)/6, c=917/1000.
theorem upperConstant : (2*1000^2+917^2+83^2 : Nat) = 2847778 := by decide
theorem capImprovement : (2847778 : Nat) * 100000 < 47463 * 6000000 := by decide
#print axioms exactWidth
#print axioms strictDensity
#print axioms exactRatio
#print axioms improvesLower
#print axioms upperConstant
#print axioms capImprovement
