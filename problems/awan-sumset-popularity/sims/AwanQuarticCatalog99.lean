import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace AwanQuarticCatalog99

def B (a : Nat) : Nat := (a+1)*(a+2)*(a+3)*(a+4)/24

def rows : List (Nat × Nat × Nat × Nat × Nat × Nat × Nat) := [
  (0,173,1111,787,1033,64093894690,1111),
  (1,2516,3524,2334,3582,8120446969320,3733),
  (2,423,4585,2865,4399,18455471988101,4585),
  (3,232,1250,470,1244,102667335006,1250),
  (4,141,705,395,687,10457470721,705),
  (5,424,2352,1902,2046,1281889748140,2352)]

def valid (row : Nat × Nat × Nat × Nat × Nat × Nat × Nat) : Bool :=
  let (r,a,b,c,d,D,j) := row
  let offsets := [a,b,c,d]
  offsets.Nodup && offsets.all (fun x => r%2 != x%2 && r%3 != x%3) &&
  B a+B b==D && B c+B d==D && decide (B j<D) && decide (D<B (j+1))

theorem catalog_valid : rows.all valid = true := by decide

def primes : List Nat := [5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]

abbrev Frac := Nat × Nat

def mul (a b : Frac) : Frac := (a.1*b.1,a.2*b.2)
def add (a b : Frac) : Frac := (a.1*b.2+b.1*a.2,a.2*b.2)

def independentRatio (d p : Nat) : Frac :=
  if d%p==0 then ((p^5+p+1)-3*p^2,p*(p^4+1-p))
  else (p^4+1-2*p,p^4+1-p)

def indBound (d : Nat) : Frac :=
  (primes.map (independentRatio d)).foldl mul (4*97^2-3,4*97^2)

def parBound (ps : List Nat) : Frac :=
  (ps.map (fun p => (p^2-1,p^2))).foldl mul (1,1)

def diffs : List (Nat × Nat × List Nat × List Nat) := [
  (938,246,[7,67],[41]),
  (1008,1248,[7],[13]),
  (4162,1534,[2081],[13,59]),
  (1018,774,[509],[43]),
  (564,292,[47],[73]),
  (1928,144,[241],[])]

def goodBound (d : Nat × Nat × List Nat × List Nat) : Bool :=
  let (a,b,pa,pb) := d
  let pp := add (parBound pa) (parBound pb)
  let ii := add (indBound a) (indBound b)
  decide (197*pp.2 < 100*pp.1) && decide (197*ii.2 < 100*ii.1)

theorem coefficient_bound : diffs.all goodBound = true := by decide

#print axioms catalog_valid
#print axioms coefficient_bound
end AwanQuarticCatalog99
