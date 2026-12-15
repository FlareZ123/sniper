/- Exact count of balanced 4+4 profiles with a cap-one Y-shift obstruction. -/
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

def cutCount (mask : Nat) : Nat :=
  (List.range 4).foldl (fun n i => if mask.testBit i then n+1 else n) 0

def cutGroups (a : List Nat) (mask : Nat) : List (Nat × Nat) :=
  let step := fun (state : Nat × Nat × List (Nat × Nat)) (i : Nat) =>
    let (m,k,out) := state
    let m' := m + a.getD i 0
    let k' := k + 1
    if i == 4 || mask.testBit i then (0,0,out ++ [(m',k')]) else (m',k',out)
  let (_,_,out) := (List.range 5).foldl step (0,0,[])
  out

def cutWeight (a : List Nat) (mask : Nat) : Nat :=
  let gs := cutGroups a mask
  let den := gs.foldl (fun z g => z * fact (g.1 + g.2)) 1
  let num := fact 9 / den
  num * gs.foldl (fun z g => z * fact g.2) 1

def signedCut (a : List Nat) (mask : Nat) : Int :=
  let w := Int.ofNat (cutWeight a mask)
  if (4 - cutCount mask) % 2 == 0 then w else -w

def topCoefficient (a : List Nat) : Int :=
  (List.range 16).foldl (fun z mask => z + signedCut a mask) 0

def compositions : Nat → Nat → List (List Nat)
  | n, 0 => if n == 0 then [[]] else []
  | n, k+1 => (List.range (n+1)).flatMap
      (fun x => (compositions (n-x) k).map (fun xs => x :: xs))

def allProfiles : List (List Nat) := compositions 4 5
def capOneObstructedProfiles : List (List Nat) := allProfiles.filter (fun a => decide (topCoefficient a < 0))
def positiveProfiles : List (List Nat) := allProfiles.filter (fun a => decide (0 < topCoefficient a))
def zeroProfiles : List (List Nat) := allProfiles.filter (fun a => decide (topCoefficient a == 0))

theorem all_seventy_profiles : allProfiles.length = 70 := by decide
theorem exactly_thirty_nine_cap_one_obstructions : capOneObstructedProfiles.length = 39 := by decide
theorem exactly_thirty_one_positive_top_coordinate : positiveProfiles.length = 31 := by decide
theorem no_zero_top_coordinate : zeroProfiles.length = 0 := by decide
theorem original_profile_top_coordinate : topCoefficient [1,1,0,1,1] = -1104 := by decide

def cutDenominator (a : List Nat) (mask : Nat) : Nat :=
  (cutGroups a mask).foldl (fun z g => z * fact (g.1 + g.2)) 1

def allProfileSumsAreFour : Bool :=
  allProfiles.all (fun a => decide (a.foldl (· + ·) 0 = 4))

def allCutDivisionsExact : Bool :=
  allProfiles.all (fun a => (List.range 16).all
    (fun mask => decide (fact 9 % cutDenominator a mask = 0)))

theorem all_profiles_sum_to_four : allProfileSumsAreFour = true := by decide
theorem every_cut_factorial_denominator_divides_nine_factorial :
  allCutDivisionsExact = true := by decide
