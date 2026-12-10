import Std
namespace PrimeLine57

def comps : Nat → Nat → List (List Nat)
  | 0, n => if n == 0 then [[]] else []
  | p+1, n => (List.range (n+1)).flatMap fun k => (comps p (n-k)).map (k :: ·)

def cost (p : Nat) (ks : List Nat) (c b : Nat) : Nat :=
  (ks[c]!-1)*(p-1) + ((List.range p).map fun v =>
    if v == c then 0 else ks[v]! * ((-1 - ((v : Int)-(c : Int))*(b : Int)) % (p : Int)).toNat).sum

def colmin (p : Nat) (ks : List Nat) (c : Nat) : Nat :=
  (List.range p).foldl (fun m b => min m (cost p ks c b)) (cost p ks c 0)

def total (p : Nat) (ks : List Nat) : Nat :=
  ((List.range p).map fun c => ks[c]! * colmin p ks c).sum

def normalized (ks : List Nat) : Bool := ks[0]! >= ks[1]! && (ks.drop 2).all (fun k => k <= ks[1]!)
def lower (p n L : Nat) : Bool := ((comps p n).filter normalized).all fun ks => L <= total p ks
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem five_six : lower 5 6 40 = true := by decide
#print axioms five_six
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem seven_five : lower 7 5 35 = true := by decide
#print axioms seven_five
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem five_seven : lower 5 7 60 = true := by decide
#print axioms five_seven
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem seven_six : lower 7 6 56 = true := by decide
#print axioms seven_six

def labels8 : List (List Int) := [[1,0,-1,-2,-3],[1,0,-1,-2,-4],[1,0,-1,-2,-5],[1,0,-1,-3,-4]]
def labelCost (p : Nat) (ls : List Int) (c : Int) (b : Nat) : Nat :=
  (ls.map fun v => if v == c then 0 else ((-1-(v-c)*(b : Int)) % (p : Int)).toNat).sum
def labelTotal (p : Nat) (ls : List Int) : Nat :=
  (ls.map fun c => (List.range p).foldl (fun m b => min m (labelCost p ls c b)) (labelCost p ls c 0)).sum
set_option maxRecDepth 100000 in
theorem large_primes8 : [11,13,17,19,23].all (fun p => labels8.all (fun ls => 40 < labelTotal p ls)) = true := by decide
#print axioms large_primes8
end PrimeLine57
