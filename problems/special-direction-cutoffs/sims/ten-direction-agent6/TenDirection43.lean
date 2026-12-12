import Std

/-! Exact finite witness. Direction t<43 denotes x+t*y; t=43 denotes y. -/
namespace TenDirection43
set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option exponentiation.threshold 100000

def p : Nat := 43
def n : Nat := 21
def profiles : List (Nat × Nat × Nat) :=
  [(0,7,21),(1,38,21),(2,10,42),(8,42,21),(21,37,21),
   (30,17,0),(31,37,21),(36,37,21),(39,26,0),(41,7,21)]

def value (a c u : Nat) : Nat := (a*(u^7 % p)+c)%p
def W (x y : Nat) : Nat :=
  profiles.foldl (fun w (t,a,c) => w+value a c ((x+t*y)%p)) 0

def member (x y : Nat) : Bool := W x y == 232

theorem profile_mean : profiles.all (fun (_,a,c) =>
    ((List.range p).foldl (fun s u => s+value a c u) 0) == p*n) = true := by decide

theorem profile_variance : profiles.map (fun (_,a,c) =>
    ((List.range p).foldl (fun s u => s+(Int.ofNat (value a c u)-Int.ofNat n)^2) 0)) =
    [1204,3612,3010,1204,1204,3010,1204,1204,3010,1204] := by decide

theorem leading_relation : (List.range 8).all (fun j =>
    profiles.foldl (fun s (t,a,_) => (s+a*t^j)%p) 0 == 0) = true := by decide

theorem constant_relation : (profiles.foldl (fun s (_,_,c) => s+c) 0)%p = 9*n%p := by decide

theorem two_levels : (List.range p).all (fun x => (List.range p).all (fun y =>
    W x y == 189 || W x y == 232)) = true := by decide

theorem cardinality : (List.range p).foldl (fun s x =>
    s+(List.range p).foldl (fun u y => u+if member x y then 1 else 0) 0) 0 = 903 := by decide

theorem special_profiles_nonconstant : profiles.all (fun (_,a,c) => value a c 0 != value a c 1) = true := by decide

#print axioms profile_mean
#print axioms profile_variance
#print axioms leading_relation
#print axioms constant_relation
#print axioms two_levels
#print axioms cardinality
#print axioms special_profiles_nonconstant
end TenDirection43
