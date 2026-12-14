import Std
/- Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true.
Strict kernel verification of the **literal** canonical twelve-support T*
in the analytic orbit theorem: full difference multiplicity spectrum
and absence of nonzero translation period. No extra axioms except
standard propext. This is not a full formalization of the all-dimension
geometric classification or a binary cover. -/
def canonicalTwelve : List Nat :=
  [8, 9, 10, 11, 16, 18, 21, 23, 24, 25, 30, 31]

def xorPairs : List Nat :=
  canonicalTwelve.flatMap (fun x =>
    (canonicalTwelve.filter (fun y => x < y)).map (fun y => Nat.xor x y))

def pairMult (w : Nat) : Nat :=
  (xorPairs.filter (fun x => x == w)).length

def hasPeriod (v : Nat) : Bool :=
  canonicalTwelve.all (fun x => canonicalTwelve.contains (Nat.xor x v))

theorem canonical_has_twelve : canonicalTwelve.length = 12 := by decide

theorem canonical_difference_spectrum :
  (List.range 32).all (fun w =>
    if w == 0 then pairMult w == 0
    else if w == 4 then pairMult w == 0
    else if w == 1 || w == 2 || w == 7 then pairMult w == 4
    else pairMult w == 2) = true := by decide

theorem canonical_no_nonzero_period :
  (List.range 31).all (fun d => !hasPeriod (d+1)) = true := by decide

#print axioms canonical_difference_spectrum
#print axioms canonical_no_nonzero_period
