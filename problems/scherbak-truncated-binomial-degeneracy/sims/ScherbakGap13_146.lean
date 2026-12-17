import Std
namespace ScherbakGap13_146
abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], ys => ys
  | xs, [] => xs
  | x :: xs, y :: ys => (x + y) :: add xs ys

def smul (c : Int) (p : Poly) : Poly := p.map (fun x => c*x)
def neg (p : Poly) : Poly := smul (-1) p

def mul : Poly → Poly → Poly
  | [], _ => []
  | x::xs, ys => add (smul x ys) (0::mul xs ys)

def horner (b : Nat) : Poly × Poly :=
  let A : Int := (Int.ofNat b+2)*(Int.ofNat b+3)
  let B : Poly := [4*(Int.ofNat b+3),2*(Int.ofNat b+3)]
  let C : Poly := [6,9,3]
  let init : Poly × Poly × Poly × Int := ([Int.ofNat b], [], [1], 1)
  let (r,s,_,_) := (List.range (b-1)).foldl (fun (r,s,f,ap) k =>
    let j : Int := Int.ofNat k+1
    let f' := mul f [Int.ofNat b+4-j,1]
    let ap' := ap*A
    (add (smul ((Int.ofNat b-j)*ap') f') (smul (-j) (mul C s)),
     smul j (add (smul A r) (neg (mul B s))), f', ap')) init
  (r,s)

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def check (b : Nat) : Bool :=
  let (r,s) := horner b
  let r := trim r
  let s := trim s
  r.length == b && s.length == b-1 && r.all (· > 0) && s.all (· > 0)

-- Exact integer arithmetic, kernel computation (not native_decide).
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finitePositiveCoefficients : (List.range 27).all (fun k => check (k+2)) = true := by decide

theorem tailBase : (7:Int)^28 * 3^31 * 128 * 31^3 * 32 < 28 * 2 * 4^28 * 8^31 := by decide
theorem monotoneRatio : (31:Int)^3 * 32 > 21 * 32^2 * 33 := by decide
theorem boundSqrtThree : (7:Int)^2 > 3*4^2 := by decide

#print axioms finitePositiveCoefficients
#print axioms tailBase
#print axioms monotoneRatio
#print axioms boundSqrtThree
end ScherbakGap13_146
