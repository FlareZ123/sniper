import Std
namespace PFRank3Angles96

def H : Int := 8192
structure Box where
  q0 : Int
  q1 : Int
  v0 : Int
  v1 : Int
  excluded : Bool
  deriving Repr

def A (q v : Int) : Int := v*(q*q+q*H+H*H)
def B (q v : Int) : Int := v*v*(q*H^2+q*q*H+q^3)+(q-H)*(v+2*H)*H^3+(q*q-H*H)*(H*H+(v+H)*q)*H
def C (q v : Int) : Int := v^3*q^3+(q-H)*(v+2*H)*v*q*q*H+(q*q-H*H)*(H*H+(v+H)*q)*v*H
def delta (q v : Int) : Int :=
  let a := A q v; let b := B q v; let c := C q v
  a*a*b*b-4*b^3*H-4*a^3*c*H-27*c*c*H^4+18*a*b*c*H^2
-- T(v+dn/dd) times the positive H^5*dd^3 denominator.
def scaledT (q v dn dd : Int) : Int :=
  ((q-H)*(v+2*H)*dd^2-dn*v*(q-H)*dd+H^2*dn^2)
  *(v*(q*q-H*H)*dd-dn*H^3)
  -dn*(q*q-H*H)*(H*H+(v+H)*q)*H*dd^2

def check (b : Box) : Bool :=
  if b.excluded then decide (delta b.q0 b.v0 > 0) else
    let q := b.q1
    let v := b.v1
    let dd := v*v*(q-H)
    let dn := dd+H*H*(q+H)
    decide (0 < dd ∧ (6*dn ≥ 7*dd ∨ scaledT q v dn dd < 0))

def same (a b : Box) : Bool := decide (a.q0=b.q0 ∧ a.q1=b.q1 ∧ a.v0=b.v0 ∧ a.v1=b.v1)
def cover : Nat → Box → List Box → Option (List Box)
  | _,_,[] => none
  | 0,a,b::bs => if same a b then some bs else none
  | n+1,a,b::bs =>
    if same a b then some bs else
      if 6*(a.q1-a.q0) ≥ 9*(a.v1-a.v0) then
        let m := (a.q0+a.q1)/2
        match cover n {a with q1:=m} (b::bs) with
        | none => none
        | some rest => cover n {a with q0:=m} rest
      else
        let m := (a.v0+a.v1)/2
        match cover n {a with v1:=m} (b::bs) with
        | none => none
        | some rest => cover n {a with v0:=m} rest

def boxes : List Box := [
  ⟨16384,34816,8192,20480,false⟩,
  ⟨16384,25600,20480,32768,false⟩,
  ⟨25600,34816,20480,26624,false⟩,
  ⟨25600,30208,26624,32768,false⟩,
  ⟨30208,34816,26624,32768,true⟩,
  ⟨34816,53248,8192,20480,false⟩,
  ⟨34816,53248,20480,32768,true⟩,
  ⟨16384,20992,32768,38912,false⟩,
  ⟨20992,25600,32768,35840,false⟩,
  ⟨20992,25600,35840,38912,true⟩,
  ⟨16384,20992,38912,41984,false⟩,
  ⟨16384,18688,41984,45056,false⟩,
  ⟨18688,20992,41984,43520,false⟩,
  ⟨18688,20992,43520,45056,true⟩,
  ⟨20992,25600,38912,45056,true⟩,
  ⟨25600,34816,32768,45056,true⟩,
  ⟨16384,18688,45056,48128,false⟩,
  ⟨18688,20992,45056,48128,true⟩,
  ⟨16384,17536,48128,49664,false⟩,
  ⟨17536,18688,48128,49664,true⟩,
  ⟨16384,17536,49664,51200,false⟩,
  ⟨17536,18688,49664,51200,true⟩,
  ⟨18688,20992,48128,51200,true⟩,
  ⟨20992,25600,45056,51200,true⟩,
  ⟨16384,17536,51200,52736,false⟩,
  ⟨17536,18688,51200,52736,true⟩,
  ⟨16384,16960,52736,53504,false⟩,
  ⟨16960,17536,52736,53504,true⟩,
  ⟨16384,16960,53504,54272,false⟩,
  ⟨16960,17536,53504,54272,true⟩,
  ⟨17536,18688,52736,54272,true⟩,
  ⟨18688,20992,51200,54272,true⟩,
  ⟨16384,16960,54272,55040,false⟩,
  ⟨16960,17536,54272,55040,true⟩,
  ⟨16384,17536,55040,55808,true⟩,
  ⟨17536,18688,54272,55808,true⟩,
  ⟨16384,18688,55808,57344,true⟩,
  ⟨18688,20992,54272,57344,true⟩,
  ⟨20992,25600,51200,57344,true⟩,
  ⟨25600,34816,45056,57344,true⟩,
  ⟨34816,53248,32768,57344,true⟩,
  ⟨53248,71680,8192,20480,false⟩,
  ⟨53248,71680,20480,32768,true⟩,
  ⟨71680,90112,8192,20480,false⟩,
  ⟨71680,90112,20480,32768,true⟩,
  ⟨53248,90112,32768,57344,true⟩]
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_boxes : boxes.all check = true := by decide
#print axioms all_boxes

def coverOK : Bool := match cover 13 ⟨2*H,11*H,H,7*H,false⟩ boxes with
  | some [] => true
  | _ => false
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem coverage : coverOK = true := by decide
#print axioms coverage

theorem coefficient_bounds :
  (36:Int)*6-13*7>9*6 ∧ 96*6-36*7>24*6 ∧ 88*6-35*7>22*6 ∧
  32*6-14*7>8*6 ∧ 4*6-2*7>6 ∧ 27*6^3-7^3>0 ∧
  35*7>4*36 ∧ (117*6-7*16)*(117*2-2*32-7*16)>4*96*32 := by decide
#print axioms coefficient_bounds
end PFRank3Angles96
