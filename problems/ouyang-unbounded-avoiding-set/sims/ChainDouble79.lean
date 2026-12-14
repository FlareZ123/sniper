import Std

namespace ChainDouble79

-- Only the guaranteed saturated flags in the half-open 81-site prefix.
def sym (j : Int) : Nat :=
  if j == 0 then 3 else
  if j % 3 == 1 then 2 else
  if j % 3 == 2 then 1 else
  if j % 9 == 3 then 2 else
  if j % 9 == 6 then 1 else 0

def shifts : List Int :=
  ((List.range 149).map (fun n => Int.ofNat n - 74)).filter (fun k => k % 3 != 0)

def chain : List Int := [1,3,9,27]

def positions (k : Int) : List Int :=
  ((List.range 81).map Int.ofNat).filter (fun j => 0 <= j+k && j+k <= 80)

def missA (j : Int) : Bool := sym j == 2 || sym j == 3

def missD (k j : Int) : Bool := sym (j+k) == 1 || sym (j+k) == 3

def pairs : List Int -> List (Int × Int)
  | [] => []
  | [_] => []
  | a :: b :: xs => (a,b) :: pairs (b::xs)

def inside (j : Int) (p : Int × Int) : Bool := p.1 < j && j < p.2

def baseHoles (k : Int) : List Int := (positions k).filter (fun j => missA j && missD k j)

def baseCenters (k : Int) : List Int := (positions k).filter (fun j => !(missA j || missD k j))

def opts (k : Int) : List (List Int) :=
  (pairs (baseHoles k)).map (fun p => (baseCenters k).filter (fun j => inside j p))

def afterA (cs : List Int) (j : Int) : Bool := missA j || cs.any (fun c => chain.contains (j-c))

def afterD (k : Int) (cs : List Int) (j : Int) : Bool := missD k j || cs.any (fun c => chain.contains (c-j))

def endOK (k : Int) (cs : List Int) : Bool :=
  let hs := (positions k).filter (fun j => afterA cs j && afterD k cs j)
  let ps := (positions k).filter (fun j => !(afterA cs j || afterD k cs j))
  cs.all (fun c => ps.contains c) && (pairs hs).all (fun p => ps.any (fun j => inside j p))

def search (k : Int) : List (List Int) -> List Int -> Bool
  | [], cs => endOK k cs
  | os :: rest, cs => os.any (fun c =>
      (cs.all (fun d => !(chain.contains (c-d)))) && search k rest (c::cs))

def survives (k : Int) : Bool := search k (opts k) []

-- Exact finite check, including the center-induced additional holes.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_nonmultiple_three_shifts_excluded : shifts.all (fun k => !survives k) = true := by decide

-- Coefficient shifts for the doubled sixth label in a (2,2,1)=(2,2,1) relation.
def coeffs : List Int := [0,1,3,9,27]
def triples : List (Int × Int × Int) :=
  coeffs.flatMap (fun a => coeffs.flatMap (fun c =>
    (coeffs.filter (fun f => a != c && c != f && a != f)).map (fun f => (a,c,f))))
def coeffShift (p : Int × Int × Int) : Int := 80 - 4*p.1 - 3*p.2.1 - p.2.2

theorem all_coefficient_shifts_covered : triples.all (fun p => shifts.contains (coeffShift p)) = true := by decide

theorem coefficient_assignment_count : triples.length = 60 := by decide

theorem shift_count : shifts.length = 100 := by decide

#print axioms all_nonmultiple_three_shifts_excluded
#print axioms all_coefficient_shifts_covered
#print axioms coefficient_assignment_count
#print axioms shift_count

end ChainDouble79
