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
end PrimeLine57
