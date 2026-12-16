import Lean

namespace Q5Cert

def wt (x : Nat) : Nat := ((List.range 16).filter (fun i => x.testBit i)).length
def evens : List Nat := (List.range 32).filter (fun x => wt x % 2 == 0)
def odds : List Nat := (List.range 32).filter (fun x => wt x % 2 == 1)
def mask (p : Nat → Bool) : Nat := ((List.range 16).filter (fun i => p (evens[i]!))).foldl (fun s i => s ||| (1 <<< i)) 0
def balls : List Nat := odds.map (fun y => mask (fun x => wt (x ^^^ y) == 1))
def pairCovers : List Nat := (balls.flatMap (fun x => balls.map (fun y => x ||| y))).eraseDups
def tripleCovers : List Nat := (pairCovers.flatMap (fun x => balls.map (fun y => x ||| y))).eraseDups
def contained (s t : Nat) : Bool := (s &&& t) == s
def covered (cs : List Nat) (s : Nat) : Bool := cs.any (fun c => contained s c)
def safe (s r : Nat) : Bool := contained r s && balls.all (fun b => let f := b &&& s; wt f < 2 || !contained f r)
def hits (s t : Nat) : Bool := contained t s && balls.all (fun b => let f := b &&& s; wt f < 2 || (f &&& t) != 0)
def allMasks : List Nat := List.range 65536
def kMasks (k : Nat) : List Nat := allMasks.filter (fun m => wt m == k)
def allLeafSets : List Nat := allMasks.filter (fun m => contained (mask (fun x => x == 0 || x == 15)) m && contained m (mask (fun x => x == 0 || wt x == 4 || (wt x == 2 && contained x 15))))
def leafBad : List Nat := allLeafSets.filter (fun s => !covered pairCovers (s ^^^ 1))
def leafCheck : Bool := leafBad.all (fun s => (kMasks 4).any (safe s))
def fourSets : List Nat := allMasks.filter (fun s => !covered tripleCovers s)
def fourCheck : Bool := fourSets.all (fun s => wt s >= 11 && (kMasks 4).any (hits s) && !(kMasks 3).any (hits s))

def universalSets : List Nat := allMasks.filter (fun m => contained 1 m && contained m (mask (fun x => x == 0 || wt x == 2)))
def universalBad : List Nat := universalSets.filter (fun s => !covered pairCovers s && !(kMasks 4).any (safe s))
def isCycle (s : Nat) : Bool := wt (s ^^^ 1) == 5 && (List.range 5).all (fun i => ((evens.filter (fun x => x != 0 && wt x == 2 && x.testBit i && contained (mask (fun y => y == x)) s)).length == 2))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem universal_certificate : universalSets.length = 1024 ∧ universalBad.length = 12 ∧ universalBad.all isCycle = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem leaf_certificate : allLeafSets.length = 1024 ∧ leafBad.length = 233 ∧ leafCheck = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_certificate : fourSets.length = 1309 ∧ fourCheck = true := by native_decide

#print axioms universal_certificate
#print axioms leaf_certificate
#print axioms four_certificate
end Q5Cert
