import Std

/- Integer certificate for a bounded coboundary on the positive-return map.
   See the companion manuscript for the real interval interpretation. -/
namespace BoolePotential46

def S : Nat := 2^30
def ceilDiv (a b : Nat) := (a+b-1)/b

def sqrtIter (fuel n g : Nat) : Nat :=
  match fuel with
  | 0 => g
  | k+1 => let h := (g+n/g)/2; if h < g then sqrtIter k n h else g

def firstBound (b t : Nat) (upper : Bool) : Nat :=
  let pos := S*S-b*t
  let neg := b*t-S*S
  let r := sqrtIter 24 ((pos+neg)*(pos+neg)+4*b*S*S*S) (4*S*S)
  (pos+r-neg+(if upper then 2*S else 0))/(2*S)

def firstOK (b t r : Nat) (upper : Bool) : Bool :=
  S ≤ r && (if upper then (r+b)*S*S ≤ r*r*S+r*b*t else r*r*S+r*b*t ≤ (r+b)*S*S)

def rootBound (p b : Nat) (upper : Bool) : Nat :=
  let c := p+S
  let r := sqrtIter 24 (c*c+4*b*S) (c+4*S)
  (c+r+(if upper then 2 else 0))/2

def rootOK (p b r : Nat) (upper : Bool) : Bool :=
  p+S ≤ r && (if upper then b*S ≤ r*(r-p-S) else r*(r-p-S) ≤ b*S)

def Knum (t e : Nat) := t*(2*S-e)*S+2*t*t*(S+e)
def Klo (t e : Nat) := Knum t e/(8*S*S)
def Khi (t el eh : Nat) := ceilDiv (Knum t (if 2*t ≥ S then eh else el)) (8*S*S)

structure Box where
  bl : Nat
  bh : Nat
  tl : Nat
  th : Nat
  deriving Repr

structure State where
  el : Nat
  eh : Nat
  ki : Nat
  loss : Nat
  deriving Repr

def init (b : Box) (wl wh E : Nat) : State :=
  let cl := wl*S*S/(wh*wh+b.bh*S)
  let ch := ceilDiv (wh*S*S) (wl*wl+b.bl*S)
  let low := if E = 0 then S else S+b.bl*b.tl/S
  let high := if E = 0 then S else S+ceilDiv (b.bh*b.th) S
  ⟨cl*low/S, min S (ceilDiv (ch*high) S), Klo b.tl E, 0⟩

def step (b : Box) (wl wh : Nat) (st : State) : State :=
  let cl := wh*S*S/(wh*wh+b.bh*S)
  let ch := ceilDiv (wl*S*S) (wl*wl+b.bl*S)
  let dl := (wl*wl-wl*S-b.bh*S)*S/(wl*wl+b.bh*S)
  let dh := ceilDiv ((wh*wh-wh*S-b.bl*S)*S) (wh*wh+b.bl*S)
  { st with el := cl+dl*st.el/S, eh := min S (ch+ceilDiv (dh*st.eh) S) }

def margin (ql uhi : Nat) (st : State) : Bool :=
  1000*(ql*st.el/S+st.ki) ≥ 1000*(st.loss+Khi uhi st.el st.eh)+S

def addLoss (ql : Nat) (st : State) : State :=
  { st with loss := st.loss+ceilDiv ((S-ql)*st.eh) S }

def scan (fuel n : Nat) (b : Box) (wl wh : Nat) (st0 st1 : State) : Bool :=
  match fuel with
  | 0 => 3*st0.loss ≤ 2*S+3*st0.ki && 3*st1.loss ≤ 2*S+3*st1.ki
  | k+1 =>
    let ql := wl*wl*S/(wl*wl+b.bh*S)
    let uhi := min S (ceilDiv (S*S) wl)
    let s0 := if n=1 then st0 else step b wl wh st0
    let s1 := if n=1 then st1 else step b wl wh st1
    let lo := rootBound wl b.bl false
    let hi := rootBound wh b.bh true
    margin ql uhi s0 && margin ql uhi s1 &&
      (k=0 || (rootOK wl b.bl lo false && rootOK wh b.bh hi true)) &&
      scan k (n+1) b lo hi (addLoss ql s0) (addLoss ql s1)

def check (b : Box) : Bool :=
  let wl := firstBound b.bl b.th false
  let wh := firstBound b.bh b.tl true
  S ≤ b.bl && b.bl ≤ b.bh && b.bh ≤ 3*S && b.tl ≤ b.th && b.th ≤ S &&
    firstOK b.bl b.th wl false && firstOK b.bh b.tl wh true &&
    scan 128 1 b wl wh (init b wl wh 0) (init b wl wh S)

def cover (fuel : Nat) (b : Box) : Option Nat :=
  if check b then some 1 else
  match fuel with
  | 0 => none
  | k+1 =>
    let (b0,b1) := if b.bh-b.bl ≥ 2*(b.th-b.tl) then
      let m := (b.bl+b.bh)/2; ({b with bh := m}, {b with bl := m})
    else
      let m := (b.tl+b.th)/2; ({b with th := m}, {b with tl := m})
    match cover k b0, cover k b1 with
    | some n0, some n1 => some (n0+n1)
    | _, _ => none

-- Exact adaptive integer execution, separate from the kernel scalar theorems below.
#eval cover 14 ⟨S,3*S,0,S⟩

-- A cover's successful leaves prove an exact rational-point subdivision.
def Contains (b : Box) (bn tn den : Nat) : Prop :=
  b.bl*den ≤ bn*S ∧ bn*S ≤ b.bh*den ∧
  b.tl*den ≤ tn*S ∧ tn*S ≤ b.th*den

inductive Certified : Box → Prop where
  | leaf {b : Box} : check b = true → Certified b
  | splitB {b : Box} (m : Nat) : Certified {b with bh := m} → Certified {b with bl := m} → Certified b
  | splitT {b : Box} (m : Nat) : Certified {b with th := m} → Certified {b with tl := m} → Certified b

theorem coverage {b : Box} (c : Certified b) (bn tn den : Nat) (h : Contains b bn tn den) :
    ∃ l : Box, Contains l bn tn den ∧ check l = true := by
  induction c with
  | leaf hc => exact ⟨_,h,hc⟩
  | @splitB b m _ _ il ir =>
    rcases h with ⟨h0,h1,h2,h3⟩
    rcases Nat.le_total (bn*S) (m*den) with hl | hr
    · exact il ⟨h0,hl,h2,h3⟩
    · exact ir ⟨hr,h1,h2,h3⟩
  | @splitT b m _ _ il ir =>
    rcases h with ⟨h0,h1,h2,h3⟩
    rcases Nat.le_total (tn*S) (m*den) with hl | hr
    · exact il ⟨h0,h1,h2,hl⟩
    · exact ir ⟨h0,h1,hr,h3⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option cbv.maxSteps 4000000

-- (110/146)*(16384/16387) - 2/3 - 3/128 - 5/1024 > 1/1000.
theorem tailMargin : 1000*110*16384*3*1024 > (1000*2*1024+1000*3*3*8+1000*5*3+3*1024)*146*16387 := by decide

theorem harmonic128 : (List.range 128 |>.foldl (fun (t : Nat) j => t + ceilDiv S (j+1)) 0) < 6*S := by decide

-- Check representative complete boxes by kernel reduction (not native_decide).
theorem box0 : check ⟨3154116608,3221225472,1040187392,1073741824⟩ = true := by cbv
theorem box424 : check ⟨2483027968,2550136832,738197504,771751936⟩ = true := by cbv
theorem box847 : check ⟨1073741824,1207959552,0,67108864⟩ = true := by cbv
#print axioms coverage
#print axioms tailMargin
#print axioms harmonic128
#print axioms box0
#print axioms box424
#print axioms box847
end BoolePotential46
