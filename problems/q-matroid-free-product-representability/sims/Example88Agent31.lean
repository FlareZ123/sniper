import Std

/-! Independent finite check of the exact shift count in Example 88.
Bit vectors are polynomial coefficients modulo x^4+x+1. The source
normalizes the upper-right row to (0,x). A bad hyperplane is exactly a
row (1,beta) with beta and x+b*beta in span_F2(1,a). -/
namespace Example88Agent31
abbrev F := BitVec 4

def step (x : F) : F := (x <<< 1) ^^^ (if x.getLsbD 3 then 3 else 0)
def mul (x y : F) : F :=
  (if y.getLsbD 0 then x else 0) ^^^
  (if y.getLsbD 1 then step x else 0) ^^^
  (if y.getLsbD 2 then step (step x) else 0) ^^^
  (if y.getLsbD 3 then step (step (step x)) else 0)

def span2 (a : F) : List F := [0,1,a,1 ^^^ a]
def inSpan (a x : F) : Bool := (span2 a).contains x
def good (a b x : F) : Bool :=
  (span2 a).all fun beta => !(inSpan a (x ^^^ mul b beta))
def allF : List F := (List.range 16).map (BitVec.ofNat 4)
def goodCount (a b : F) : Nat := (allF.filter (good a b)).length

def compatible (a b : F) : Bool :=
  allF.any fun s => s != 0 && (span2 b).all (fun u => inSpan a (mul s u))

def subfield (a : F) : Bool := inSpan a (mul a a)

def pow (a : F) : Nat → F
  | 0 => 1
  | n+1 => mul a (pow a n)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- All 196 admissible ordered normalized factor pairs, not just the two
published examples. The shift count is 12 for the compatible subfield
pair, 8 for compatible non-subfield pairs, and zero otherwise. -/
theorem exact_count : ∀ a b : F, a ≠ 0 → a ≠ 1 → b ≠ 0 → b ≠ 1 →
    goodCount a b = if compatible a b then (if subfield a then 12 else 8) else 0 := by decide

/-- Source alpha is coefficient vector 0010, alpha^4=alpha+1. -/
theorem source_positive :
    pow 2 4 = 3 ∧ pow 2 11 = 14 ∧ good 2 (pow 2 4) (pow 2 11) = true ∧
    goodCount 2 (pow 2 4) = 8 := by decide

theorem source_negative : goodCount 2 (pow 2 2) = 0 := by decide

/-- The nonzero normalized source ratios split into 2 subfield values
and 12 non-subfield values. Exactly 76 of the 196 pairs are compatible:
4 subfield pairs and 72 non-subfield pairs. -/
def admissible : List F := allF.filter fun a => a != 0 && a != 1
def compatiblePairs : Nat :=
  (admissible.flatMap fun a => (admissible.filter (compatible a)).map (fun b => (a,b))).length

theorem exact_pairs : admissible.length = 14 ∧ compatiblePairs = 76 := by decide

#print axioms exact_count
#print axioms source_positive
#print axioms source_negative
#print axioms exact_pairs
end Example88Agent31
