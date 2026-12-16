import Std

/- Independent finite integer evaluator. The analytic passage from finite flags
   to graphon squares is in the accompanying manuscript, not formalized here. -/
namespace K5FreeFlag

def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def edgeIndex (a b : Nat) : Nat :=
  let x := min a b; let y := max a b
  if x == 0 then y-1 else if x == 1 then y+2 else if x == 2 then y+4 else 9

def edge (mask a b : Nat) : Nat := if a == b then 0 else if mask.testBit (edgeIndex a b) then 1 else 0

def orders : List (Nat × Nat × Nat × Nat × Nat) := Id.run do
  let mut out := []
  for a in [0:5] do
    for b in [0:5] do
      for c in [0:5] do
        for d in [0:5] do
          for e in [0:5] do
            if a != b && a != c && a != d && a != e && b != c && b != d && b != e && c != d && c != e && d != e then
              out := (a,b,c,d,e) :: out
  return out

structure Term where
  r : Nat
  typ : Nat
  v : Array Int
  weight : Int
  deriving Inhabited

def cert : List Term := [
  ⟨1,0,#[1,0,0,0,0,-1],31979⟩,
  ⟨3,0,#[0,0,0,1,-1,0,0,0],123711⟩,
  ⟨3,3,#[0,0,1,0,-1,0,0,0],208798⟩,
  ⟨3,3,#[1,0,0,0,0,0,0,-1],137836⟩,
  ⟨3,7,#[0,0,0,1,0,-1,0,0],388755⟩,
  ⟨1,0,#[4,2,-2,-10,-1,5],579⟩,
  ⟨3,1,#[10,0,0,-8,5,0,0,0],743⟩,
  ⟨3,3,#[3,9,0,0,0,0,10,-8],654⟩,
  ⟨3,7,#[2,0,0,1,0,1,1,-5],20792⟩,
  ⟨1,0,#[7,-3,9,5,2,-10],867⟩,
  ⟨2,1,#[2,3,3,-5],7314⟩,
  ⟨3,1,#[10,9,9,-8,0,0,0,0],758⟩,
  ⟨3,1,#[9,0,0,10,-10,0,0,0],1412⟩,
  ⟨3,1,#[0,5,-5,0,0,3,-3,0],9068⟩,
  ⟨3,3,#[6,10,-1,0,-1,0,-2,-10],1090⟩,
  ⟨3,7,#[1,0,0,3,0,3,3,-10],14814⟩]

def contribution (mask : Nat) (t : Term) (p : Nat × Nat × Nat × Nat × Nat) : Int :=
  let (a,b,c,d,e) := p
  let E := edge mask
  if t.r == 1 then
    t.v[E a b + E a c + 3*E b c]! * t.v[E a d + E a e + 3*E d e]!
  else if t.r == 2 then
    if E a b == t.typ then t.v[E a c + 2*E b c]! * t.v[E a d + 2*E b d]! else 0
  else
    if E a b + 2*E a c + 4*E b c == t.typ then
      t.v[E a d + 2*E b d + 4*E c d]! * t.v[E a e + 2*E b e + 4*E c e]!
    else 0

def residual (mask : Nat) : Int := Id.run do
  let E := edge mask
  let ne : Int := (pairs.map fun (a,b) => E a b).sum
  let mut ns : Int := 0
  let mut nt : Int := 0
  for a in [0:5] do
    let d := ((List.range 5).map (E a)).sum
    ns := ns + (d*(d-1) : Nat)
    for b in [a+1:5] do
      for c in [b+1:5] do
        nt := nt + (E a b * E a c * E b c : Nat)
  let mut flags : Int := 0
  for t in cert do
    let n := (orders.map (contribution mask t)).sum
    flags := flags + t.weight*n
  return 108000000 - 43200000*ne + 12800000*ns - 51200000*nt - 9*flags

-- All denominators cleared by 108000000. 1/90 corresponds to 1200000.
set_option maxHeartbeats 0 in
theorem exact_flag_certificate : (List.range 1023).all (fun mask => residual mask >= 1200000) = true := by native_decide

set_option maxHeartbeats 0 in
theorem exact_complete_residual : residual 1023 = -2570580320 := by native_decide

#print axioms exact_flag_certificate
#print axioms exact_complete_residual
end K5FreeFlag
