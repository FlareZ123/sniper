import Std

namespace GohAffine3239

def divs : List Nat := [1,17,19,323]

def K (x y : Nat) : Nat :=
  divs.foldl (fun a j => min a (((x+j-1)/j+(y+j-1)/j-1)*j)) 323

def gwBranch (x y k j : Nat) (ans : Nat) : Nat :=
  if j <= k then ans else
  let r := (x-k+j)/j
  let v := (y-k+j)/j
  if r*j > x+j-k-1 || v*j > y+j-k-1 || r+v-1 > 323/j then ans else
  let d := (x-r*j)+(y-v*j)
  let rho := (r*j-x)+(v*j-y)
  if d >= k || rho+k >= j then ans else
  let value := max (k*(x+y-j)) (max (k*(x+y-k)-(k-d)*(j-rho-k)) (k*(r+v-1)*j))
  min ans value

def T (x y k : Nat) : Nat :=
  if k == 1 then K x y else
  let gw := [17,19,323].foldl (fun a j => gwBranch x y k j a) (k*(x+y)-(4*k*k-2*k)/3)
  max (k*max x y) (max (k*min 323 (x+y-k)-90) gw)

structure Prof where
  r : Nat
  e : Nat
  f : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

def profiles (c : Nat) : List Prof := Id.run do
  let g := c-52
  let z := 93-(104-c)
  let mut out := []
  for r in List.range (g+1) do
    if r < 11 then continue
    for f in List.range (g-r+1) do
      for e in List.range (min 83 (c-r)+1) do
        if e < max 1 f then continue
        if f > 0 && r+e > g then continue
        let y := c-r-f
        if y < 52 || z < 52 then continue
        if (List.range (min y e)).all (fun k => T y e (k+1) <= (k+1)*z+e*(y-52)) then
          out := out ++ [⟨r,e,f,y,z⟩]
  return out

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact63 : profiles 63 = [⟨11,1,0,52,52⟩] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact64 : profiles 64 = [⟨11,1,0,53,53⟩,⟨11,2,0,53,53⟩,⟨11,3,0,53,53⟩,⟨11,4,0,53,53⟩,⟨11,1,1,52,53⟩,⟨12,1,0,52,53⟩,⟨12,2,0,52,53⟩] := by decide

def pointwise (l k : Nat) (P : Prof) : Bool :=
  decide (l*(min k P.e+min k P.f) <= k*(l-P.r))

set_option maxHeartbeats 0 in
theorem packed63 : (profiles 63).all (fun P => pointwise 21 22 P) = true := by decide

set_option maxHeartbeats 0 in
theorem packed64 : (profiles 64).all (fun P => pointwise 22 24 P) = true := by decide

theorem gap63 : 22*2115+2*21*2638 = 21*22*323+8100 := by decide

theorem gap64 : 24*2242+2*22*2862 = 22*24*323+9192 := by decide

theorem dysonValues : (21*(126-21)-90=2115) ∧ (22*(146-22)-90=2638) ∧ (22*(128-22)-90=2242) ∧ (24*(147-24)-90=2862) := by decide

#print axioms exact63
#print axioms exact64
#print axioms packed63
#print axioms packed64
#print axioms gap63
#print axioms gap64
#print axioms dysonValues
end GohAffine3239
