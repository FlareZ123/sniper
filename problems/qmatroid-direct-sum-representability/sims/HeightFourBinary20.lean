import Std

/- Literal finite arithmetic certificate; the geometric completeness bridge is in
   the accompanying manuscript. The exhaustive theorem uses native evaluation,
   while the small polynomial identities and field checks use kernel decide. -/
namespace HeightFourBinary20

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def modulus : Nat := 529 -- X^9 + X^4 + 1
private def groupSize : Nat := 511
private def fullMask : Nat := (1 <<< groupSize) - 1

private def mulAux : Nat → Nat → Nat → Bool → Nat
  | 0, _, _, _ => 0
  | fuel+1, a, b, reduced =>
    let t := a <<< 1
    let a' := if reduced && t >= 512 then t ^^^ modulus else t
    (if b % 2 == 1 then a else 0) ^^^ mulAux fuel a' (b >>> 1) reduced

private def mul (a b : Nat) : Nat := mulAux 9 a b true
private def polyMul (a b : Nat) : Nat := mulAux 9 a b false

private def remAux : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | fuel+1, a, b =>
    if a == 0 || a.log2 < b.log2 then a
    else remAux fuel (a ^^^ (b <<< (a.log2-b.log2))) b

private def factors : List Nat := (List.range 4).flatMap fun d =>
  (List.range (2^(d+1))).map fun i => 2^(d+1)+i

theorem no_small_factors : factors.all (fun d => remAux 10 modulus d != 0) = true := by decide

private def powers : List Nat := (List.range groupSize).foldl (fun (l : List Nat) _ =>
  match l with
  | [] => [1]
  | x :: _ => mul x 2 :: l) [] |>.reverse

theorem field_powers_distinct : powers.eraseDups.length = 511 := by decide
theorem field_powers_cycle : mul (powers.getLast!) 2 = 1 := by decide

private def logs : Array Nat := (powers.zipIdx).foldl (fun a (v,i) => a.set! v i) (Array.replicate 512 0)

private def span (rows : List Nat) : List Nat := rows.foldl (fun s a => s ++ s.map (· ^^^ a)) [0]

private def polynomialProducts : List Nat := ((span [1,2,4,8]).drop 1).flatMap fun a =>
  ((span [1,16,42,132]).drop 1).map (polyMul a)

theorem polynomial_upper : polynomialProducts.eraseDups.length = 225 := by decide
theorem polynomial_max_degree : (polynomialProducts.map Nat.log2).foldl max 0 = 10 := by decide

private def pivots : List (List Nat) := (List.range 8).flatMap fun a =>
  (List.range 8).flatMap fun b => (List.range 8).filterMap fun c =>
    if a < b && b < c then some [a,b,c] else none

private def freeEntries (p : List Nat) : List (Nat × Nat) := (p.zipIdx).flatMap fun (v,i) =>
  (List.range 8).filterMap fun j => if v < j && !(p.contains j) then some (i,j) else none

private def normalizedBases : List (List Nat) := pivots.flatMap fun p =>
  let fs := freeEntries p
  (List.range (1 <<< fs.length)).map fun mask =>
    let rows := (p.zipIdx).map fun (v,i) => (1 <<< v) +
      (fs.zipIdx).foldl (fun acc ((r,j),k) =>
        if r == i && (mask >>> k) % 2 == 1 then acc + (1 <<< j) else acc) 0
    1 :: rows.map (· <<< 1)

private def rotate (x s : Nat) : Nat := (x >>> s) ||| ((x <<< (groupSize - s)) &&& fullMask)

private def classMask (rows : List Nat) : Option Nat :=
  let es := (span rows).filterMap fun x => if x == 0 then none else some logs[x]!
  let mask := es.foldl (fun acc e => acc ||| (1 <<< e)) 0
  let translates := es.map (rotate mask)
  if translates.all (mask <= ·) then some ((translates.foldl (· ||| ·) 0)-1) else none

private def classMasks : List Nat := normalizedBases.filterMap classMask

private def allOverlap : List Nat → Bool
  | [] => true
  | x :: xs => xs.all (fun y => (x &&& y) != 0) && allOverlap xs

theorem normalized_census : normalizedBases.length = 97155 := by native_decide
theorem scalar_class_census : classMasks.length = 6477 := by native_decide
theorem all_classes_overlap : allOverlap classMasks = true := by native_decide

#print axioms no_small_factors
#print axioms field_powers_distinct
#print axioms field_powers_cycle
#print axioms polynomial_upper
#print axioms polynomial_max_degree
#print axioms normalized_census
#print axioms scalar_class_census
#print axioms all_classes_overlap

end HeightFourBinary20
