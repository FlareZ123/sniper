import Lean

/-! Exact finite ingredients of the six-point adaptive private family.
Quadratic field pairs represent a+b*sqrt(3), with no numerical comparison.
The real Cayley--Bacharach and weighted support arguments are analytic. -/
namespace SparseSix81
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Quad := Int × Int
abbrev Point := Quad × Quad

def X : List Point := [((1,0),(0,-1)),((-1,1),(3,-2)),
  ((-2,1),(3,-1)),((-1,0),(0,1)),((1,-1),(-3,2)),((2,-1),(-3,1))]
def Y : List Point := [((1,0),(-3,1)),((2,-1),(-3,2)),
  ((1,-1),(0,1)),((-1,0),(3,-1)),((-2,1),(3,-2)),((-1,1),(0,-1))]

def qproj (u v : Int) (p : Point) : Quad :=
  (u*p.1.1+v*p.2.1, u*p.1.2+v*p.2.2)
def ins (a : Quad) : List Quad → List Quad
  | [] => [a]
  | b::bs => if a.1 < b.1 ∨ (a.1=b.1 ∧ a.2≤b.2) then a::b::bs else b::ins a bs
def qsort : List Quad → List Quad
  | [] => []
  | a::as => ins a (qsort as)
def sortedProj (u v : Int) (P : List Point) : List Quad := qsort (P.map (qproj u v))

theorem gadget6 : X.length=6 ∧ Y.length=6 ∧ (X++Y).Nodup ∧
  sortedProj 1 0 X=sortedProj 1 0 Y ∧
  sortedProj 0 1 X=sortedProj 0 1 Y ∧
  sortedProj 1 1 X=sortedProj 1 1 Y ∧
  sortedProj 3 2 X=sortedProj 3 2 Y ∧
  sortedProj 2 1 X=sortedProj 2 1 Y ∧
  sortedProj 3 1 X=sortedProj 3 1 Y ∧
  sortedProj 4 1 X≠sortedProj 4 1 Y := by decide

-- All subsets of the indicated nonzero A coefficients have safe ratios
-- with every listed nonzero B coefficient. Zero B never matters.
def subsums : List Int → List Int
  | [] => [0]
  | x::xs => let t := subsums xs; t ++ t.map (x+·)
def safe (A B : List Int) : Bool :=
  (subsums A).all fun s => B.all fun b =>
    decide (s=0 ∨ s=b ∨ 2*s=3*b ∨ s=2*b ∨ s=3*b)

abbrev Row := List Int × List Int
def cases4 : List (List Row × List (List Nat)) := [
  ([([1],[1]),([3],[2]),([2],[1])], [[1,3],[2,2],[3,1]]),
  ([([3],[1,3]),([2],[1,2]),([3],[3,1])], [[1,1,2],[1,2,1],[2,1,1]]),
  ([([3],[1,1,3])], [[1,1,1,1]]),
  ([([1,1],[1]),([1,2],[1]),([2,1],[1])], [[1,1,2],[1,2,1],[2,1,1]]),
  ([([3,3],[2,3])], [[1,1,1,1]]),
  ([([1,1,1],[1])], [[1,1,1,1]])]

def rowEval (r : Row) (e : List Nat) : Int :=
  ((r.1++r.2).zip e |>.map fun (x,p) => x^p).prod

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def smallDet : List (List Int) → Int
  | [[a]] => a
  | [[a,b,c],[d,e,f],[g,h,i]] => det3 a b c d e f g h i
  | _ => 0

theorem all_safe : cases4.all (fun (rows,_) => rows.all fun (a,b) => safe a b) = true := by decide

theorem interpolation_determinants :
  cases4.map (fun (rows,es) => smallDet (rows.map fun row => es.map (rowEval row)))
    = [12,648,9,4,54,1] := by decide

-- Explicit base-12 covering by powers of two. Pair (j,q) denotes 2^j/12^q.
def bandExps : List Nat := [0,18,11,4,22,15,8,1,19,12,5,23,16,9,2,20,13,6,24,17,10,3,21,14,7]
-- Compute normalized denominator directly, avoiding approximate logarithms.
def denom (j : Nat) : Nat := ((List.range 7).filter fun q => decide (12^q ≤ 2^j)).getLast! |> fun q => 12^q
def normalized : List (Nat × Nat) := (bandExps.map fun j => (2^j,denom j)) ++ [(12,1)]
theorem band_ratios : (normalized.zip normalized.tail).all (fun (a,b) =>
    decide (a.1*b.2 < b.1*a.2 ∧ 8*b.1*a.2 ≤ 9*a.1*b.2)) = true := by decide

theorem band_normalization : bandExps.all (fun j =>
  decide (denom j ≤ 2^j ∧ 2^j < 12*denom j ∧ denom j ≤ 12^6)) = true := by decide

theorem exponent_margin : (List.range 25).all (fun j =>
  decide (9^5 * 2^(5*j) < 8^5 * 12^(4*((j+1)/3)+(j+1)%3+1))) = true := by decide

-- Scalar inequalities in the small-support affine covering argument.
theorem cb_proper_bound (r m h : Nat) (hm : m ≤ 3*r+1)
    (hh : h + (r+1) ≤ m) : h ≤ 2*r := by omega

theorem cb_three_lines (r m : Nat) (hm : m ≤ 3*r+1) :
    m < 3*(r+2)-3 := by omega

theorem product_ratio (q : Nat) (hq : 1 ≤ q ∧ q ≤ 6) :
    7*(2*q) ≤ 6*(2*q+2) := by omega

#print axioms cb_proper_bound
#print axioms cb_three_lines
#print axioms product_ratio
#print axioms gadget6
#print axioms all_safe
#print axioms interpolation_determinants
#print axioms band_ratios
#print axioms band_normalization
#print axioms exponent_margin
end SparseSix81
