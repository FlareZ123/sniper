import Std

namespace DeficitOrbit31

def bit (v i : Nat) : Nat := v / 2^i % 2

def dualMask (w : Nat) : Nat :=
  (List.range 12).foldl (fun a i => if ((List.range 4).foldl (fun s j => s + bit w j * bit (i+4) j) 0) % 2 = 1 then a + 2^i else a) 0

def wt (v : Nat) : Nat := (List.range 12).foldl (fun a i => a + bit v i) 0

def overlap (a b : Nat) : Nat := (List.range 12).foldl (fun s i => s + bit a i * bit b i) 0

-- The deficit at type 0 is -1, all extras are distinct other types.
def left (_e w : Nat) : Nat := wt (dualMask w) + 2*bit (dualMask w) 0

def right (e w : Nat) : Nat := 2*overlap e (dualMask w)

def minima (e : Nat) : List Nat :=
  ((List.range 16).filter (fun w => left e w == right e w)).map (fun w => Nat.xor e (dualMask w))

def expected (e : Nat) : List Nat :=
  if e == 3840 then [3840,240]
  else if e == 30 then [30,802,1348,2440]
  else [526,306,2212,1128]

def seed (i : Fin 3) : Nat := if i.val == 0 then 3840 else if i.val == 1 then 30 else 526

theorem noLighter : ∀ i : Fin 3, ∀ w : Fin 16,
    right (seed i) w.val ≤ left (seed i) w.val := by decide

theorem deficitNeverFlips : ∀ i : Fin 3, ∀ w : Fin 16,
    left (seed i) w.val = right (seed i) w.val → bit (dualMask w.val) 0 = 0 := by decide

theorem exactMinimumCount : ∀ i : Fin 3,
    (minima (seed i)).length = (expected (seed i)).length := by decide

theorem minimumMembership : ∀ i : Fin 3, ∀ w : Fin 16,
    left (seed i) w.val = right (seed i) w.val →
    (expected (seed i)).contains (Nat.xor (seed i) (dualMask w.val)) = true := by decide

theorem allExpectedPresent : ∀ i : Fin 3, ∀ j : Fin 4,
    j.val < (expected (seed i)).length →
    (minima (seed i)).contains ((expected (seed i)).getD j.val 0) = true := by decide

def good (e : Nat) : Bool :=
  let xs := (List.range 12).filter (fun i => bit e i == 1)
  xs.length == 3 &&
    ((xs.all (fun i => i/4 == (xs.headD 0)/4)) ||
    ((xs.countP (fun i => i/4 == 0)) == 1 &&
     (xs.countP (fun i => i/4 == 1)) == 1 &&
     (xs.countP (fun i => i/4 == 2)) == 1 &&
     (xs.foldl Nat.xor 0) % 4 == 0))

def correction (e h : Nat) : Bool := bit e h == 1 && good (e-2^h)

theorem corrections :
    ([4,5,6,7].all (correction 240)) = true ∧
    ([8,9,10,11].all (correction 3840)) = true ∧
    ([(30,4),(802,9),(1348,10),(2440,11),(526,9),(306,4),(2212,7),(1128,6)].all (fun (e,h) => correction e h)) = true := by decide

theorem deficitRoom (m r : Nat) (hm : 1 ≤ m) (hr : r ≤ m+2) : r+(m-1) ≤ 2*m+1 := by omega

theorem deficitProjectionContradiction : ∀ b c : Fin 5,
    b+c=1 → b+c+c+c=1 → b+b+b+c=1 → False := by decide

#print axioms noLighter
#print axioms deficitNeverFlips
#print axioms exactMinimumCount
#print axioms minimumMembership
#print axioms allExpectedPresent
#print axioms corrections
#print axioms deficitRoom
#print axioms deficitProjectionContradiction
end DeficitOrbit31
