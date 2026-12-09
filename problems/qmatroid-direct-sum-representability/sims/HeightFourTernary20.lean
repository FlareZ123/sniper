import Std

/- Explicit positive certificates in F_3[X]/(X^9+2X^3+X^2+1)
   and F_3[X]. The subspace/product criterion is proved in the manuscript. -/
namespace HeightFourTernary20
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def q : Nat := 3
private def digit (a i : Nat) : Nat := a / 3^i % 3
private def add (a b : Nat) : Nat := (List.range 12).foldl
  (fun s i => s + (digit a i + digit b i) % 3 * 3^i) 0
private def scale (a c : Nat) : Nat := (List.range 12).foldl
  (fun s i => s + (digit a i * c) % 3 * 3^i) 0
private def sub (a b : Nat) : Nat := add a (scale b 2)
private def deg (a : Nat) : Nat := (List.range 12).foldl
  (fun d i => if digit a i == 0 then d else i) 0
private def modPoly : Nat := 3^9 + 2*3^3 + 3^2 + 1

private def remAux : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b =>
    if a == 0 || deg a < deg b then a
    else remAux k (sub a (scale b ((digit a (deg a))*(digit b (deg b)) % 3) * 3^(deg a-deg b))) b

private def factors : List Nat := (List.range 4).flatMap fun d =>
  (List.range (3^(d+1))).map fun i => 3^(d+1)+i

theorem no_small_factors : factors.all (fun d => remAux 12 modPoly d != 0) = true := by decide

private def mul (a b : Nat) : Nat := (List.range 8).foldl
  (fun z i => add z (scale a (digit b i) * 3^i)) 0
private def mulField (a b : Nat) : Nat := (List.range 9).foldl
  (fun z i =>
    let t := scale a (digit b i)
    let t := (List.range i).foldl (fun u _ =>
      let c := digit u 8
      sub (u*3) (scale modPoly c)) t
    add z t) 0

private def norm (a : Nat) : Nat :=
  let first := (List.range 12).find? fun i => digit a i != 0
  scale a (digit a (first.getD 0))
private def span (basis : List Nat) : List Nat := basis.foldl
  (fun vs x => vs.flatMap fun a => [a, add a x, add a (scale x 2)]) [0]
private def points (basis : List Nat) : List Nat :=
  ((span basis).filter (· != 0)).map norm |>.eraseDups
private def fieldA : List Nat := points [1,15231,3897,675]
private def fieldB : List Nat := points [1,5160,2952,9801]
private def polynomialA : List Nat := points [1,3,9,27]
private def polynomialB : List Nat := points [1,114,243,3675]
private def products (A B : List Nat) (f : Nat → Nat → Nat) : List Nat :=
  A.flatMap fun a => B.map fun b => norm (f a b)
private def strictlyIncreasing : List Nat → Bool
  | [] => true
  | [_] => true
  | a::b::t => a < b && strictlyIncreasing (b::t)
private def fieldProducts : List Nat := products fieldA fieldB mulField
private def polynomialProducts : List Nat := products polynomialA polynomialB mul

theorem field_point_counts : fieldA.length = 40 ∧ fieldB.length = 40 := by decide
theorem poly_point_counts : polynomialA.length = 40 ∧ polynomialB.length = 40 := by decide

theorem field_product_nonzero_distinct :
  (fieldProducts.all (· != 0)) = true ∧
  (strictlyIncreasing (fieldProducts.mergeSort (· ≤ ·))) = true := by native_decide
theorem polynomial_product_nonzero_distinct :
  (polynomialProducts.all (· != 0)) = true ∧
  (strictlyIncreasing (polynomialProducts.mergeSort (· ≤ ·))) = true ∧
  (polynomialProducts.map deg).foldl max 0 = 10 := by native_decide

#print axioms no_small_factors
#print axioms field_point_counts
#print axioms poly_point_counts
#print axioms field_product_nonzero_distinct
#print axioms polynomial_product_nonzero_distinct
end HeightFourTernary20
