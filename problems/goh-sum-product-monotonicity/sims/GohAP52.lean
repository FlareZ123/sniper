import Std

def ap52 (a d k : Nat) : List Nat := (List.range k).map (fun i => a + d*i)

def gcd52 (a b : Nat) : Nat := Nat.gcd a b

def lcm52 (a b : Nat) : Nat := a / gcd52 a b * b

def subsets52 {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => let ys := subsets52 xs; ys ++ ys.map (fun s => x::s)

def max52 : List Nat → Nat := List.foldl max 0

def min52 (xs : List Nat) : Nat := xs.foldl min (xs.headD 0)

def inverseResidue52 (ell d target : Nat) : Nat :=
  ((List.range d).find? (fun t => (ell*t)%d == target%d)).getD 0

def intersection52 (a d b h : Nat) (s : List Nat) : Int :=
  let ell := s.foldl lcm52 1
  let t := inverseResidue52 ell d (a*a)
  let u : Int := (Int.ofNat (b*min52 s) - Int.ofNat (ell*t)) / Int.ofNat d
  let v : Int := (Int.ofNat (ell*t) - Int.ofNat (a*max52 s)) / Int.ofNat d
  (Int.ofNat h*u) / Int.ofNat ell + (Int.ofNat h*v) / Int.ofNat ell + 1

def cardinal52 (a d k h : Nat) : Int :=
  let b := a + d*(k-1)
  ((subsets52 (ap52 a d k)).filter (fun s => !s.isEmpty)).foldl
    (fun z s => if s.length%2 == 1 then z+intersection52 a d b h s else z-intersection52 a d b h s) 0

set_option maxRecDepth 100000
set_option maxHeartbeats 10000000

theorem goh_seven_cardinal : cardinal52 7 30 7 4356976298793 = 179187759084495 := by decide
theorem goh_seven_next : cardinal52 7 30 7 4356976298794 = 179187759084491 := by decide
theorem goh_eight_cardinal : cardinal52 7 6 8 4738561306 = 244953137543 := by decide
theorem goh_eight_next : cardinal52 7 6 8 4738561307 = 244953137541 := by decide

#print axioms goh_seven_cardinal
#print axioms goh_seven_next
#print axioms goh_eight_cardinal
#print axioms goh_eight_next

def fiveConsecutiveDeltas52 : List Int :=
  (List.range 60).map (fun h => cardinal52 1 1 5 (h+1) - cardinal52 1 1 5 h)

theorem goh_five_consecutive : fiveConsecutiveDeltas52.all (fun d => decide (13 ≤ d)) = true := by decide

theorem goh_five_aggregate (P C : Int)
    (hp : P ≤ 12) (hc : -10 ≤ C)
    (h0 : P = 12 → -8 ≤ C) (h1 : P = 11 → -9 ≤ C) : 0 ≤ 20-P+C := by omega

#print axioms goh_five_consecutive
#print axioms goh_five_aggregate

theorem goh_six_near_cardinal : cardinal52 32 65 6 144324867649 = 4285885890268 := by decide
theorem goh_six_near_next : cardinal52 32 65 6 144324867650 = 4285885890270 := by decide
#print axioms goh_six_near_cardinal
#print axioms goh_six_near_next

theorem goh_six_min_cardinal : cardinal52 32 65 6 173098702336 = 5140356600007 := by decide
theorem goh_six_min_next : cardinal52 32 65 6 173098702337 = 5140356600009 := by decide
#print axioms goh_six_min_cardinal
#print axioms goh_six_min_next
