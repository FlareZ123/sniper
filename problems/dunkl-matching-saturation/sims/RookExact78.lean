import Std

namespace RookExact78

/- Literal 3x3 rook graph: rows and columns are the vertex classes. -/
def vertices : List Nat := List.range 9
def rookEdges : List (Nat × Nat) := vertices.flatMap fun i =>
  vertices.filterMap fun j =>
    if i < j && (i / 3 == j / 3 || i % 3 == j % 3) then some (i,j) else none

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

def isMatching (M : List (Nat × Nat)) : Bool :=
  decide (M.flatMap fun e => [e.1,e.2]).Nodup

def generated : List (List (Nat × Nat)) := (choose 4 rookEdges).filter isMatching

/- Explicit matching list, verified equal to exhaustive generation below. -/
def matchings : List (List (Nat × Nat)) := [
  [(0,1),(2,5),(3,4),(6,7)],
  [(0,1),(2,5),(3,4),(6,8)],
  [(0,1),(2,5),(3,4),(7,8)],
  [(0,1),(2,5),(3,6),(4,7)],
  [(0,1),(2,5),(3,6),(7,8)],
  [(0,1),(2,5),(4,7),(6,8)],
  [(0,1),(2,8),(3,4),(6,7)],
  [(0,1),(2,8),(3,5),(4,7)],
  [(0,1),(2,8),(3,5),(6,7)],
  [(0,1),(2,8),(3,6),(4,5)],
  [(0,1),(2,8),(3,6),(4,7)],
  [(0,1),(2,8),(4,5),(6,7)],
  [(0,1),(3,4),(5,8),(6,7)],
  [(0,1),(3,5),(4,7),(6,8)],
  [(0,1),(3,6),(4,5),(7,8)],
  [(0,1),(3,6),(4,7),(5,8)],
  [(0,2),(1,4),(3,5),(6,7)],
  [(0,2),(1,4),(3,5),(6,8)],
  [(0,2),(1,4),(3,5),(7,8)],
  [(0,2),(1,4),(3,6),(5,8)],
  [(0,2),(1,4),(3,6),(7,8)],
  [(0,2),(1,4),(5,8),(6,7)],
  [(0,2),(1,7),(3,4),(5,8)],
  [(0,2),(1,7),(3,4),(6,8)],
  [(0,2),(1,7),(3,5),(6,8)],
  [(0,2),(1,7),(3,6),(4,5)],
  [(0,2),(1,7),(3,6),(5,8)],
  [(0,2),(1,7),(4,5),(6,8)],
  [(0,2),(3,4),(5,8),(6,7)],
  [(0,2),(3,5),(4,7),(6,8)],
  [(0,2),(3,6),(4,5),(7,8)],
  [(0,2),(3,6),(4,7),(5,8)],
  [(0,3),(1,2),(4,5),(6,7)],
  [(0,3),(1,2),(4,5),(6,8)],
  [(0,3),(1,2),(4,5),(7,8)],
  [(0,3),(1,2),(4,7),(5,8)],
  [(0,3),(1,2),(4,7),(6,8)],
  [(0,3),(1,2),(5,8),(6,7)],
  [(0,3),(1,4),(2,5),(6,7)],
  [(0,3),(1,4),(2,5),(6,8)],
  [(0,3),(1,4),(2,5),(7,8)],
  [(0,3),(1,4),(2,8),(6,7)],
  [(0,3),(1,4),(5,8),(6,7)],
  [(0,3),(1,7),(2,5),(6,8)],
  [(0,3),(1,7),(2,8),(4,5)],
  [(0,3),(1,7),(4,5),(6,8)],
  [(0,3),(2,5),(4,7),(6,8)],
  [(0,3),(2,8),(4,5),(6,7)],
  [(0,6),(1,2),(3,4),(5,8)],
  [(0,6),(1,2),(3,4),(7,8)],
  [(0,6),(1,2),(3,5),(4,7)],
  [(0,6),(1,2),(3,5),(7,8)],
  [(0,6),(1,2),(4,5),(7,8)],
  [(0,6),(1,2),(4,7),(5,8)],
  [(0,6),(1,4),(2,5),(7,8)],
  [(0,6),(1,4),(2,8),(3,5)],
  [(0,6),(1,4),(3,5),(7,8)],
  [(0,6),(1,7),(2,5),(3,4)],
  [(0,6),(1,7),(2,8),(3,4)],
  [(0,6),(1,7),(2,8),(3,5)],
  [(0,6),(1,7),(2,8),(4,5)],
  [(0,6),(1,7),(3,4),(5,8)],
  [(0,6),(2,5),(3,4),(7,8)],
  [(0,6),(2,8),(3,5),(4,7)],
  [(1,2),(3,4),(5,8),(6,7)],
  [(1,2),(3,5),(4,7),(6,8)],
  [(1,2),(3,6),(4,5),(7,8)],
  [(1,2),(3,6),(4,7),(5,8)],
  [(1,4),(2,5),(3,6),(7,8)],
  [(1,4),(2,8),(3,5),(6,7)],
  [(1,7),(2,5),(3,4),(6,8)],
  [(1,7),(2,8),(3,6),(4,5)],
]

def basisIndices : List Nat := [0,1,3,4,5,6,7,8,9,10,13,14,16,17,19,20,21,22,23,24,25,26,28,30,32,33,38,39,41,43,44,45,47,54,55,58,59,69]
def pivotMasks : List Nat := [77,141,29,149,85,105,53,101,45,57,89,153,75,139,43,163,99,51,83,90,27,58,106,154,147,165,71,135,102,86,23,166,150,142,15,46,30,78]

/- The upper relations express every row as an integral combination of basis rows. -/
def upperRel : List (List (Nat × Int)) := [
  [(0,1)],
  [(1,1)],
  [(0,-1),(1,1)],
  [(3,1)],
  [(4,1)],
  [(5,1)],
  [(6,1)],
  [(7,1)],
  [(8,1)],
  [(9,1)],
  [(10,1)],
  [(6,-1),(8,1)],
  [(0,-1),(6,1)],
  [(13,1)],
  [(14,1)],
  [(3,-1),(10,1)],
  [(16,1)],
  [(17,1)],
  [(16,-1),(17,1)],
  [(19,1)],
  [(20,1)],
  [(21,1)],
  [(22,1)],
  [(23,1)],
  [(24,1)],
  [(25,1)],
  [(26,1)],
  [(23,-1),(24,1)],
  [(28,1)],
  [(17,-1),(24,1)],
  [(30,1)],
  [(19,-1),(26,1)],
  [(32,1)],
  [(33,1)],
  [(32,-1),(33,1)],
  [(3,-1),(5,-1),(7,1),(19,1),(21,1),(22,-1)],
  [(5,-1),(13,1),(16,1),(20,1),(21,1),(23,-1)],
  [(1,-1),(4,1),(5,-1),(8,1),(21,1),(28,-1)],
  [(38,1)],
  [(39,1)],
  [(38,-1),(39,1)],
  [(41,1)],
  [(38,-1),(41,1)],
  [(43,1)],
  [(44,1)],
  [(45,1)],
  [(39,-1),(43,1)],
  [(47,1)],
  [(1,-1),(7,-1),(8,1),(9,1),(22,1),(28,-1)],
  [(1,-1),(8,1),(13,-1),(14,1),(16,-1),(23,1),(28,-1),(32,1)],
  [(7,-1),(13,1),(16,1),(22,1),(23,-1),(25,1)],
  [(1,-1),(8,1),(13,-1),(16,-1),(23,1),(28,-1),(30,1),(33,1)],
  [(14,-1),(30,1),(32,-1),(33,1)],
  [(5,-1),(7,1),(10,-1),(21,1),(22,-1),(26,1)],
  [(54,1)],
  [(55,1)],
  [(5,1),(13,-1),(16,-1),(21,-1),(23,1),(41,1),(43,-1),(45,1),(54,1)],
  [(5,-1),(7,1),(21,1),(22,-1),(41,-1),(43,1),(44,-1),(54,-1),(55,1)],
  [(58,1)],
  [(59,1)],
  [(58,-1),(59,1)],
  [(5,1),(7,-1),(21,-1),(22,1),(41,1),(43,-1),(44,1),(54,1),(55,-1),(58,1)],
  [(1,1),(5,1),(8,-1),(21,-1),(28,1),(41,1),(43,-1),(47,1),(54,1)],
  [(55,-1),(59,1)],
  [(0,1),(6,-1),(28,1)],
  [(13,-1),(17,-1),(24,1)],
  [(14,-1),(30,1)],
  [(3,1),(10,-1),(19,-1),(26,1)],
  [(38,1),(39,-1),(54,1)],
  [(69,1)],
  [(5,1),(21,-1),(41,1),(43,-1),(54,1),(69,1)],
  [(44,-1),(58,-1),(59,1)],
]

/- The lower relations give 38 triangular unit-pivot row combinations. -/
def lowerRel : List (List (Nat × Int)) := [
  [(0,1)],
  [(0,-1),(1,1)],
  [(0,-1),(1,1),(3,1)],
  [(0,1),(1,-1),(4,1)],
  [(5,1)],
  [(0,-1),(6,1)],
  [(3,1),(5,1),(7,-1)],
  [(0,-1),(1,1),(4,-1),(5,1),(6,1),(8,-1)],
  [(0,-1),(1,1),(3,1),(5,1),(6,1),(8,-1),(9,-1)],
  [(3,-1),(10,1)],
  [(13,1)],
  [(14,1)],
  [(13,1),(14,-1),(16,1)],
  [(14,1),(16,-1),(17,1)],
  [(3,-1),(10,1),(19,1)],
  [(16,1),(17,-1),(20,1)],
  [(16,1),(17,-1),(20,1),(21,1)],
  [(3,-1),(10,1),(16,1),(17,-1),(19,1),(20,1),(21,1),(22,-1)],
  [(13,1),(16,1),(20,1),(21,1),(23,-1)],
  [(13,-1),(17,-1),(24,1)],
  [(3,-1),(10,1),(14,1),(16,1),(17,-1),(19,1),(20,1),(21,1),(23,-1),(24,1),(25,1)],
  [(3,1),(10,-1),(19,-1),(26,1)],
  [(0,1),(6,-1),(28,1)],
  [(14,-1),(30,1)],
  [(0,1),(8,-1),(13,1),(14,-1),(16,1),(20,1),(23,-1),(28,1),(30,1),(32,-1)],
  [(1,-1),(4,1),(8,1),(13,-1),(17,-1),(23,1),(28,-1),(33,1)],
  [(0,-2),(1,1),(4,-1),(5,1),(6,1),(21,1),(28,-1),(38,1)],
  [(0,1),(1,-1),(4,1),(16,1),(17,-1),(20,1),(38,-1),(39,1)],
  [(0,1),(6,-1),(21,-1),(28,1),(38,-1),(41,1)],
  [(5,-1),(39,-1),(43,1)],
  [(0,1),(8,-1),(13,1),(17,1),(23,-1),(28,1),(33,-1),(44,1)],
  [(5,-1),(13,1),(17,1),(21,1),(23,-1),(38,1),(39,-1),(41,-1),(43,1),(45,-1)],
  [(0,-1),(5,-1),(8,1),(21,1),(28,-1),(38,1),(39,-1),(41,-1),(43,1),(47,-1)],
  [(38,1),(39,-1),(54,1)],
  [(0,-1),(1,1),(5,1),(6,1),(7,1),(8,-1),(33,-1),(39,1),(43,-1),(45,1),(55,1)],
  [(0,1),(5,1),(6,-1),(7,-1),(21,-1),(28,1),(41,1),(43,-1),(44,1),(54,1),(55,-1),(58,1)],
  [(5,1),(7,-1),(13,-1),(17,-1),(21,-1),(23,1),(41,1),(43,-1),(45,1),(54,1),(55,-1),(59,1)],
  [(0,1),(6,-1),(21,-1),(28,1),(39,-1),(41,1),(54,1),(69,1)],

]

def base : Int := 64

/- 1 shifted left by 6*j is 64^j; this avoids slow unary exponent reduction. -/
def rowCode (M : List (Nat × Nat)) : Int :=
  (M.map fun (a,b) => Int.ofNat (1 <<< (6 * (2^a : Nat))) - Int.ofNat (1 <<< (6 * (2^b : Nat)))).foldl (·*·) 1

def evalRel (rel : List (Nat × Int)) : Int :=
  rel.foldl (fun acc (i,t) => acc+t*rowCode matchings[i]!) 0

def norm1 (rel : List (Nat × Int)) : Nat := (rel.map (fun p => p.2.natAbs)).foldl (·+·) 0

/-- The upper equalities are checked as integers after carry-free evaluation.
    Because each matching row has coefficients in {-1,0,1}, the tested
    L1 bound guarantees coefficient equality by balanced radix uniqueness. -/
def upperCheck (i : Nat) : Bool :=
  let rel := upperRel[i]!
  rel.all (fun p => basisIndices.contains p.1) &&
  norm1 rel < 31 && evalRel rel == rowCode matchings[i]!

def indicator (mask i : Nat) : Int := if mask.testBit i then 1 else 0

def coeff (M : List (Nat × Nat)) (mask : Nat) : Int :=
  (M.map fun (a,b) => indicator mask a - indicator mask b).foldl (·*·) 1

def coeffRel (rel : List (Nat × Int)) (mask : Nat) : Int :=
  rel.foldl (fun acc (i,t) => acc+t*coeff matchings[i]! mask) 0

/-- Lower check: earlier pivot coordinates zero, current coordinate one. -/
def lowerCheck (j : Nat) : Bool :=
  let rel := lowerRel[j]!
  rel.all (fun p => p.1 < matchings.length) &&
  (pivotMasks.take j).all (fun mask => coeffRel rel mask == 0) &&
  coeffRel rel pivotMasks[j]! == 1

def allThrough (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => allThrough f n && f n

/-- Horner encoding is injective on a bounded difference list. -/
def encode64 : List Int → Int
  | [] => 0
  | a::as => a+64*encode64 as

theorem radix64_zero (l : List Int) (H : ∀ a, a ∈ l → -64 < a ∧ a < 64)
    (Z : encode64 l = 0) : ∀ a, a ∈ l → a = 0 := by
  induction l with
  | nil => simp
  | cons a as ih =>
    have hb := H a (by simp)
    simp only [encode64] at Z
    have ha : a = 0 := by omega
    have ht : encode64 as = 0 := by omega
    intro x hx
    rcases List.mem_cons.mp hx with h|h
    · exact h.trans ha
    · exact ih (fun y hy => H y (by simp [hy])) ht x h

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option cbv.maxSteps 1000000

theorem generated_exact : generated = matchings := by cbv

theorem exact_counts : rookEdges.length = 18 ∧ matchings.length = 72 ∧
    (choose 4 vertices).length = 126 ∧ basisIndices.length = 38 ∧
    pivotMasks.length = 38 ∧ upperRel.length = 72 ∧ lowerRel.length = 38 := by decide

theorem pivots_valid : pivotMasks.Nodup ∧
    pivotMasks.all (fun mask => (vertices.filter (fun i => mask.testBit i)).length == 4 && mask < 512) = true := by decide
theorem up0 : upperCheck 0 = true := by cbv
theorem up1 : upperCheck 1 = true := by cbv
theorem up2 : upperCheck 2 = true := by cbv
theorem up3 : upperCheck 3 = true := by cbv
theorem up4 : upperCheck 4 = true := by cbv
theorem up5 : upperCheck 5 = true := by cbv
theorem up6 : upperCheck 6 = true := by cbv
theorem up7 : upperCheck 7 = true := by cbv
theorem up8 : upperCheck 8 = true := by cbv
theorem up9 : upperCheck 9 = true := by cbv
theorem up10 : upperCheck 10 = true := by cbv
theorem up11 : upperCheck 11 = true := by cbv
theorem up12 : upperCheck 12 = true := by cbv
theorem up13 : upperCheck 13 = true := by cbv
theorem up14 : upperCheck 14 = true := by cbv
theorem up15 : upperCheck 15 = true := by cbv
theorem up16 : upperCheck 16 = true := by cbv
theorem up17 : upperCheck 17 = true := by cbv
theorem up18 : upperCheck 18 = true := by cbv
theorem up19 : upperCheck 19 = true := by cbv
theorem up20 : upperCheck 20 = true := by cbv
theorem up21 : upperCheck 21 = true := by cbv
theorem up22 : upperCheck 22 = true := by cbv
theorem up23 : upperCheck 23 = true := by cbv
theorem up24 : upperCheck 24 = true := by cbv
theorem up25 : upperCheck 25 = true := by cbv
theorem up26 : upperCheck 26 = true := by cbv
theorem up27 : upperCheck 27 = true := by cbv
theorem up28 : upperCheck 28 = true := by cbv
theorem up29 : upperCheck 29 = true := by cbv
theorem up30 : upperCheck 30 = true := by cbv
theorem up31 : upperCheck 31 = true := by cbv
theorem up32 : upperCheck 32 = true := by cbv
theorem up33 : upperCheck 33 = true := by cbv
theorem up34 : upperCheck 34 = true := by cbv
theorem up35 : upperCheck 35 = true := by cbv
theorem up36 : upperCheck 36 = true := by cbv
theorem up37 : upperCheck 37 = true := by cbv
theorem up38 : upperCheck 38 = true := by cbv
theorem up39 : upperCheck 39 = true := by cbv
theorem up40 : upperCheck 40 = true := by cbv
theorem up41 : upperCheck 41 = true := by cbv
theorem up42 : upperCheck 42 = true := by cbv
theorem up43 : upperCheck 43 = true := by cbv
theorem up44 : upperCheck 44 = true := by cbv
theorem up45 : upperCheck 45 = true := by cbv
theorem up46 : upperCheck 46 = true := by cbv
theorem up47 : upperCheck 47 = true := by cbv
theorem up48 : upperCheck 48 = true := by cbv
theorem up49 : upperCheck 49 = true := by cbv
theorem up50 : upperCheck 50 = true := by cbv
theorem up51 : upperCheck 51 = true := by cbv
theorem up52 : upperCheck 52 = true := by cbv
theorem up53 : upperCheck 53 = true := by cbv
theorem up54 : upperCheck 54 = true := by cbv
theorem up55 : upperCheck 55 = true := by cbv
theorem up56 : upperCheck 56 = true := by cbv
theorem up57 : upperCheck 57 = true := by cbv
theorem up58 : upperCheck 58 = true := by cbv
theorem up59 : upperCheck 59 = true := by cbv
theorem up60 : upperCheck 60 = true := by cbv
theorem up61 : upperCheck 61 = true := by cbv
theorem up62 : upperCheck 62 = true := by cbv
theorem up63 : upperCheck 63 = true := by cbv
theorem up64 : upperCheck 64 = true := by cbv
theorem up65 : upperCheck 65 = true := by cbv
theorem up66 : upperCheck 66 = true := by cbv
theorem up67 : upperCheck 67 = true := by cbv
theorem up68 : upperCheck 68 = true := by cbv
theorem up69 : upperCheck 69 = true := by cbv
theorem up70 : upperCheck 70 = true := by cbv
theorem up71 : upperCheck 71 = true := by cbv
theorem lo0 : lowerCheck 0 = true := by cbv
theorem lo1 : lowerCheck 1 = true := by cbv
theorem lo2 : lowerCheck 2 = true := by cbv
theorem lo3 : lowerCheck 3 = true := by cbv
theorem lo4 : lowerCheck 4 = true := by cbv
theorem lo5 : lowerCheck 5 = true := by cbv
theorem lo6 : lowerCheck 6 = true := by cbv
theorem lo7 : lowerCheck 7 = true := by cbv
theorem lo8 : lowerCheck 8 = true := by cbv
theorem lo9 : lowerCheck 9 = true := by cbv
theorem lo10 : lowerCheck 10 = true := by cbv
theorem lo11 : lowerCheck 11 = true := by cbv
theorem lo12 : lowerCheck 12 = true := by cbv
theorem lo13 : lowerCheck 13 = true := by cbv
theorem lo14 : lowerCheck 14 = true := by cbv
theorem lo15 : lowerCheck 15 = true := by cbv
theorem lo16 : lowerCheck 16 = true := by cbv
theorem lo17 : lowerCheck 17 = true := by cbv
theorem lo18 : lowerCheck 18 = true := by cbv
theorem lo19 : lowerCheck 19 = true := by cbv
theorem lo20 : lowerCheck 20 = true := by cbv
theorem lo21 : lowerCheck 21 = true := by cbv
theorem lo22 : lowerCheck 22 = true := by cbv
theorem lo23 : lowerCheck 23 = true := by cbv
theorem lo24 : lowerCheck 24 = true := by cbv
theorem lo25 : lowerCheck 25 = true := by cbv
theorem lo26 : lowerCheck 26 = true := by cbv
theorem lo27 : lowerCheck 27 = true := by cbv
theorem lo28 : lowerCheck 28 = true := by cbv
theorem lo29 : lowerCheck 29 = true := by cbv
theorem lo30 : lowerCheck 30 = true := by cbv
theorem lo31 : lowerCheck 31 = true := by cbv
theorem lo32 : lowerCheck 32 = true := by cbv
theorem lo33 : lowerCheck 33 = true := by cbv
theorem lo34 : lowerCheck 34 = true := by cbv
theorem lo35 : lowerCheck 35 = true := by cbv
theorem lo36 : lowerCheck 36 = true := by cbv
theorem lo37 : lowerCheck 37 = true := by cbv

theorem all_upper : allThrough upperCheck 72 = true := by
  simp only [allThrough,up0,up1,up2,up3,up4,up5,up6,up7,up8,up9,up10,up11,up12,up13,up14,up15,up16,up17,up18,up19,up20,up21,up22,up23,up24,up25,up26,up27,up28,up29,up30,up31,up32,up33,up34,up35,up36,up37,up38,up39,up40,up41,up42,up43,up44,up45,up46,up47,up48,up49,up50,up51,up52,up53,up54,up55,up56,up57,up58,up59,up60,up61,up62,up63,up64,up65,up66,up67,up68,up69,up70,up71, Bool.and_self]

theorem all_lower : allThrough lowerCheck 38 = true := by
  simp only [allThrough,lo0,lo1,lo2,lo3,lo4,lo5,lo6,lo7,lo8,lo9,lo10,lo11,lo12,lo13,lo14,lo15,lo16,lo17,lo18,lo19,lo20,lo21,lo22,lo23,lo24,lo25,lo26,lo27,lo28,lo29,lo30,lo31,lo32,lo33,lo34,lo35,lo36,lo37, Bool.and_self]

#print axioms radix64_zero
#print axioms generated_exact
#print axioms exact_counts
#print axioms pivots_valid
#print axioms all_upper
#print axioms all_lower
end RookExact78
