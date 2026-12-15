import Lean.Elab.Tactic.Omega
import Init.Tactics

abbrev C4RType := Nat × Nat

def allTypes : List C4RType := [(0,0),(0,1),(1,0),(1,1),(2,0),(2,1)]

def selectedTypes (mask : Nat) : List C4RType :=
  ((List.range 6).filter (fun k => Nat.testBit mask k)).map (fun k => (k / 2, k % 2))

def c4Sums (x y : Nat) : List Nat :=
  if x == 0 then [y]
  else if y == 0 then [x]
  else if x == 1 && y == 1 then [0]
  else if x == 2 && y == 2 then [0, 2]
  else [2]

def rSums (x y : Nat) : List Nat :=
  if x == 0 && y == 0 then [0]
  else if x == 1 && y == 1 then [0, 1]
  else [1]

def canSumTo (x y target : C4RType) : Bool :=
  (c4Sums x.1 y.1).contains target.1 && (rSums x.2 y.2).contains target.2

def coversTransition (newMask oldMask : Nat) : Bool :=
  let fresh := selectedTypes newMask
  let available := selectedTypes (Nat.or newMask oldMask)
  allTypes.all (fun target =>
    fresh.any (fun x => available.any (fun y => canSumTo x y target)))

def topMixed (mask : Nat) : Bool :=
  (selectedTypes mask).any (fun x => x.1 == 2 || x.2 == 1)

def typeWeight (r : Nat) (x : C4RType) : Nat :=
  (if x.1 == 2 then 2 else 1) * (if x.2 == 1 then r - 1 else 1)

def maskWeight (r mask : Nat) : Nat :=
  (selectedTypes mask).foldl (fun n x => n + typeWeight r x) 0

def coverCost (p r s0 s1 s2 : Nat) : Nat :=
  maskWeight r s0 + (p - 1) * maskWeight r s1 + (p * (p - 1)) * maskWeight r s2

def topMixedCover (s0 s1 s2 : Nat) : Bool :=
  coversTransition s0 0 && coversTransition s1 s0 &&
  coversTransition s2 (Nat.or s0 s1) && topMixed s2

/-- For N=4*3^2*5=180, every support cover with a top mixed block costs at least 28. -/
theorem top_mixed_cover_3_2_5 :
  ∀ s0 s1 s2 : Fin 64,
    topMixedCover s0.val s1.val s2.val = true →
    28 ≤ coverCost 3 5 s0.val s1.val s2.val := by
  native_decide

/-- For N=4*3^2*7=252, every support cover with a top mixed block costs at least 36. -/
theorem top_mixed_cover_3_2_7 :
  ∀ s0 s1 s2 : Fin 64,
    topMixedCover s0.val s1.val s2.val = true →
    36 ≤ coverCost 3 7 s0.val s1.val s2.val := by
  native_decide

/-- For N=4*3^2*11=396, every support cover with a top mixed block costs at least 46. -/
theorem top_mixed_cover_3_2_11 :
  ∀ s0 s1 s2 : Fin 64,
    topMixedCover s0.val s1.val s2.val = true →
    46 ≤ coverCost 3 11 s0.val s1.val s2.val := by
  native_decide

/-- For N=4*5^2*3=300, every support cover with a top mixed block costs at least 36. -/
theorem top_mixed_cover_5_2_3 :
  ∀ s0 s1 s2 : Fin 64,
    topMixedCover s0.val s1.val s2.val = true →
    36 ≤ coverCost 5 3 s0.val s1.val s2.val := by
  native_decide
