import Std

/- Fixed-point certificate for the positive-return derivative margin.
   All bounds are nonnegative integers in units 1/S.
   No floating point arithmetic is used. -/
namespace Boole46

def S : Nat := 2^30

def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

def sqrtIter (fuel n g : Nat) : Nat :=
  match fuel with
  | 0 => g
  | k+1 =>
    let h := (g+n/g)/2
    if h < g then sqrtIter k n h else g

def rootBound (p b : Nat) (upper : Bool) : Nat :=
  let c := p+S
  let r := sqrtIter 24 (c*c+4*b*S) (2^40)
  (c+r+(if upper then 2 else 0))/2

def rootOK (p b r : Nat) (upper : Bool) : Bool :=
  let c := p+S
  c ≤ r && (if upper then b*S ≤ r*(r-c) else r*(r-c) ≤ b*S)

structure Box where
  bl : Nat
  bh : Nat
  wl : Nat
  wh : Nat
  deriving Repr

structure State where
  el0 : Nat
  eh0 : Nat
  el1 : Nat
  eh1 : Nat
  loss0 : Nat
  loss1 : Nat
  deriving Repr

def scan (fuel n : Nat) (b : Box) (st : State) : Bool :=
  match fuel with
  | 0 => 40*st.loss0 ≤ 33*S && 40*st.loss1 ≤ 33*S
  | fuel+1 =>
    let wl := b.wl
    let wh := b.wh
    let ql := wl*wl*S/(wl*wl+b.bh*S)
    let cl := wh*S*S/(wh*wh+b.bh*S)
    let ch := ceilDiv (wl*S*S) (wl*wl+b.bl*S)
    let dl := (wl*wl-wl*S-b.bh*S)*S/(wl*wl+b.bh*S)
    let dh := ceilDiv ((wh*wh-wh*S-b.bl*S)*S) (wh*wh+b.bl*S)
    let el0 := if n=1 then st.el0 else cl+dl*st.el0/S
    let el1 := if n=1 then st.el1 else cl+dl*st.el1/S
    let eh0 := if n=1 then st.eh0 else min S (ch+ceilDiv (dh*st.eh0) S)
    let eh1 := if n=1 then st.eh1 else min S (ch+ceilDiv (dh*st.eh1) S)
    let ok := n=1 || (1000*(ql*el0/S) ≥ 1000*st.loss0+S &&
                       1000*(ql*el1/S) ≥ 1000*st.loss1+S)
    let st' : State := ⟨el0,eh0,el1,eh1,st.loss0+ceilDiv ((S-ql)*eh0) S, st.loss1+ceilDiv ((S-ql)*eh1) S⟩
    let low := rootBound wl b.bl false
    let high := rootBound wh b.bh true
    ok && rootOK wl b.bl low false && rootOK wh b.bh high true && scan fuel (n+1) ⟨b.bl,b.bh,low,high⟩ st'
def check (b : Box) : Bool := scan 64 1 b ⟨0,0,S,S,0,0⟩

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option cbv.maxSteps 1000000
theorem box0 : check ⟨536870912,1073741824,1409286144,1744830464⟩ = true := by cbv
theorem box1 : check ⟨805306368,1073741824,1241513984,1409286144⟩ = true := by cbv
theorem box2 : check ⟨939524096,1073741824,1157627904,1241513984⟩ = true := by cbv
theorem box3 : check ⟨1006632960,1073741824,1115684864,1157627904⟩ = true := by cbv
theorem box4 : check ⟨1040187392,1073741824,1094713344,1115684864⟩ = true := by cbv
theorem box5 : check ⟨1056964608,1073741824,1084227584,1094713344⟩ = true := by cbv
theorem box6 : check ⟨1056964608,1073741824,1073741824,1084227584⟩ = true := by cbv
theorem box7 : check ⟨1040187392,1056964608,1073741824,1094713344⟩ = true := by cbv
theorem box8 : check ⟨1006632960,1040187392,1073741824,1115684864⟩ = true := by cbv
theorem box9 : check ⟨939524096,1006632960,1073741824,1157627904⟩ = true := by cbv
theorem box10 : check ⟨805306368,939524096,1073741824,1241513984⟩ = true := by cbv
theorem box11 : check ⟨536870912,805306368,1073741824,1409286144⟩ = true := by cbv
theorem box12 : check ⟨0,536870912,1073741824,1744830464⟩ = true := by cbv
-- Every rational point in a certified rectangle lies in a checked leaf.
-- The identical subdivision argument applies to real coordinates by order.
def Contains (b : Box) (bn wn den : Nat) : Prop :=
  b.bl*den ≤ bn*S ∧ bn*S ≤ b.bh*den ∧
  b.wl*den ≤ wn*S ∧ wn*S ≤ b.wh*den

inductive Certified : Box → Prop where
  | leaf {b : Box} : check b = true → Certified b
  | splitB {b : Box} (m : Nat) : Certified {b with bh := m} →
      Certified {b with bl := m} → Certified b
  | splitW {b : Box} (m : Nat) : Certified {b with wh := m} →
      Certified {b with wl := m} → Certified b

theorem coverage {b : Box} (c : Certified b) (bn wn den : Nat)
    (h : Contains b bn wn den) :
    ∃ l : Box, Contains l bn wn den ∧ check l = true := by
  induction c with
  | leaf hc => exact ⟨_,h,hc⟩
  | @splitB b m _ _ il ir =>
    rcases h with ⟨h0,h1,h2,h3⟩
    rcases Nat.le_total (bn*S) (m*den) with hl | hr
    · exact il ⟨h0,hl,h2,h3⟩
    · exact ir ⟨hr,h1,h2,h3⟩
  | @splitW b m _ _ il ir =>
    rcases h with ⟨h0,h1,h2,h3⟩
    rcases Nat.le_total (wn*S) (m*den) with hl | hr
    · exact il ⟨h0,h1,h2,hl⟩
    · exact ir ⟨h0,h1,hr,h3⟩

theorem certifiedRectangle : Certified ⟨0,S,S,13*S/8⟩ := by
  apply Certified.splitB 536870912
  · exact Certified.leaf box12
  · apply Certified.splitW 1409286144
    · apply Certified.splitB 805306368
      · exact Certified.leaf box11
      · apply Certified.splitW 1241513984
        · apply Certified.splitB 939524096
          · exact Certified.leaf box10
          · apply Certified.splitW 1157627904
            · apply Certified.splitB 1006632960
              · exact Certified.leaf box9
              · apply Certified.splitW 1115684864
                · apply Certified.splitB 1040187392
                  · exact Certified.leaf box8
                  · apply Certified.splitW 1094713344
                    · apply Certified.splitB 1056964608
                      · exact Certified.leaf box7
                      · apply Certified.splitW 1084227584
                        · exact Certified.leaf box6
                        · exact Certified.leaf box5
                    · exact Certified.leaf box4
                · exact Certified.leaf box3
            · exact Certified.leaf box2
        · exact Certified.leaf box1
    · exact Certified.leaf box0

#print axioms coverage
#print axioms certifiedRectangle

-- Rational inequalities for the infinite-tail bound and the first branch.
theorem tailMargin : 1000*59*4096*40*64 > (1000*33*64+1000*40+40*64)*69*4097 := by decide

theorem harmonic64 : (List.range 64 |>.foldl (fun (t : Nat) j => t + ceilDiv S (j+1)) 0) < 5*S := by decide

theorem firstMargin : 1000*64*64 > (169+64)^2 := by decide

theorem firstRootBound : 13*(13-8) > 8*8 := by decide

#print axioms box0
#print axioms box1
#print axioms box2
#print axioms box3
#print axioms box4
#print axioms box5
#print axioms box6
#print axioms box7
#print axioms box8
#print axioms box9
#print axioms box10
#print axioms box11
#print axioms box12
#print axioms tailMargin
#print axioms harmonic64
#print axioms firstMargin
#print axioms firstRootBound
end Boole46
