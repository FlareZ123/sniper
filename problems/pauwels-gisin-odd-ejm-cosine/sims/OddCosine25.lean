import Std

namespace OddCosine25

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def parity (n x : Nat) : Bool :=
  (List.range n).foldl (fun p j => p != x.testBit j) false

def chi (n b z : Nat) : Int := if parity n (Nat.land b z) then -1 else 1

def s5 (z : Nat) : Bool := [1,5,8,13,14,16,17,21,24,29,30].contains z

def pairSum (n d b : Nat) (s : Nat → Bool) : Int :=
  (List.range (2^n)).foldl (fun acc z =>
    let t := Nat.xor z d
    if 0 < z && z < t then
      let v : Int := Int.ofNat (s z).toNat - Int.ofNat (s t).toNat
      acc + chi n b z * (if parity n (Nat.land d b) then v else Int.ofNat v.natAbs)
    else acc) 0

def pairedCheck (n d b : Nat) (s : Nat → Bool) : Bool :=
  let odd := parity n (Nat.land d b)
  s d == odd && pairSum n d b s == (if odd then 0 else -1)

-- Ordered X,Y,Z at each physical qubit, using 0-based j and little-endian bit masks.
def rowTriplet (n j : Nat) : List (Nat × Nat) :=
  let last := 2^(n-1)
  let zrow := (last, 2^n-2^j)
  if j == 0 then [(1,1),(1+last,2^n-2),zrow]
  else if j == n-1 then
    let a := 2^(n-2)
    [(a,a+last),(a+last,a),zrow]
  else
    let a := 2^(j-1)+2^j
    [(a,a),(a+last,2^(j-1)+(2^n-2^(j+1))),zrow]

def rows (n : Nat) : List (Nat × Nat) := (List.range n).flatMap (rowTriplet n)

theorem five_support_certificate : (rows 5).all (fun (d,b) => pairedCheck 5 d b s5) = true := by decide

def sparseSupport (n z : Nat) : Bool :=
  let a := (List.range n).foldl (fun m j => if 0 < j && j < n-2 && j%2 == 1 then m+2^j else m) 0
  let free := 1+2^(n-2)+2^(n-1)
  z != 0 && ((Nat.land z a == 0 || Nat.land z a == a) && Nat.land z (free+a) == z)

-- A second constant-support construction: span(e1,e_(n-1),en,v) minus zero.
theorem sparse_n6_certificate : (rows 6).all (fun (d,b) => pairedCheck 6 d b (sparseSupport 6)) = true := by decide
theorem sparse_n7_certificate : (rows 7).all (fun (d,b) => pairedCheck 7 d b (sparseSupport 7)) = true := by decide

def shortPoints (n : Nat) : List Nat :=
  let points := if n == 5 then [0,1,5,8,13,14]
                else if n == 6 then [0,1,5,16,21,22]
                else if n == 7 then [0,1,13,32,42,43]
                else [0,1,21,64,84,85]
  (points ++ points.map (fun z => z+2^(n-1))).filter (fun z => z != 0)

-- Equivalent sparse form of the paired sums, using the point support directly.
def sparsePairCheck (n d b : Nat) (s : List Nat) : Bool :=
  let odd := parity n (Nat.land d b)
  let c := s.foldl (fun acc z =>
    if (if odd then z != d else !(s.contains (Nat.xor z d))) then acc + chi n b z else acc) 0
  s.contains d == odd && c == (if odd then 0 else -1)

theorem short_n5_certificate : (rows 5).all (fun (d,b) => sparsePairCheck 5 d b (shortPoints 5)) = true := by decide
theorem short_n6_certificate : (rows 6).all (fun (d,b) => sparsePairCheck 6 d b (shortPoints 6)) = true := by decide
theorem short_n7_certificate : (rows 7).all (fun (d,b) => sparsePairCheck 7 d b (shortPoints 7)) = true := by decide
theorem short_n8_certificate : (rows 8).all (fun (d,b) => sparsePairCheck 8 d b (shortPoints 8)) = true := by decide

-- The elementary parity identity underlying the cardinality restriction.
def mismatchCount : List (Bool × Bool) → Nat
  | [] => 0
  | (a,b)::xs => (a != b).toNat + mismatchCount xs

def firstCount : List (Bool × Bool) → Nat
  | [] => 0
  | (a,_)::xs => a.toNat + firstCount xs

def secondCount : List (Bool × Bool) → Nat
  | [] => 0
  | (_,b)::xs => b.toNat + secondCount xs

def intersectionCount : List (Bool × Bool) → Nat
  | [] => 0
  | (a,b)::xs => (a && b).toNat + intersectionCount xs

theorem symmetric_difference_count (xs : List (Bool × Bool)) :
  mismatchCount xs + 2 * intersectionCount xs = firstCount xs + secondCount xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;> simp [mismatchCount, intersectionCount, firstCount, secondCount, Bool.toNat] <;> omega

theorem equal_weight_even (xs : List (Bool × Bool)) (h : firstCount xs = secondCount xs) :
  mismatchCount xs % 2 = 0 := by
  have t := symmetric_difference_count xs
  omega

theorem cardinality_restriction (r k a : Nat) (hr : r = 2*k) (ha : a = k+1) (he : a%2=0) :
  (6+r)%4=0 := by omega

def jac (n : Nat) (row : Nat × Nat) (z : Nat) : Int :=
  let (d,b) := row
  let atShift : Int := if z == d then 1 else 0
  if parity n (Nat.land d b) then chi n b z + atShift else -atShift

def cols (n : Nat) : List Nat :=
  if n == 4 then [1,2,3,4,5,6,7,8,9,10,11,14]
  else if n == 5 then [1,2,3,4,5,6,7,8,9,12,16,18,19,22,28]
  else if n == 6 then [1,2,3,4,5,6,7,8,12,16,17,24,32,34,35,38,44,56]
  else [1,2,3,4,5,6,7,8,12,16,24,32,33,48,64,66,67,70,76,88,112]

def mod3 (x : Int) : Nat := (x % 3).toNat

def minor (n : Nat) : List (List Nat) :=
  let r := rows n
  if n == 2 then [1,3].map (fun i => [1,2].map (fun z => mod3 (jac n (r.getD i (0,0)) z - jac n (r.getD 0 (0,0)) z)))
  else if n == 3 then (List.range 7).map (fun i => (List.range 7).map (fun z => mod3 (jac n (r.getD (i+1) (0,0)) (z+1) - jac n (r.getD 0 (0,0)) (z+1))))
  else r.map (fun p => (cols n).map (fun z => mod3 (jac n p z)))

def get (m : List (List Nat)) (i j : Nat) : Nat := (m.getD i []).getD j 0

def inverse3 (a : List (List Nat)) : List (List Nat) := Id.run do
  let k := a.length
  let mut m := (List.range k).map (fun i => a.getD i [] ++ (List.range k).map (fun j => if i==j then 1 else 0))
  for j in List.range k do
    let i := ((List.range k).find? (fun i => j <= i && get m i j != 0)).getD j
    let rj := m.getD j []
    let ri := m.getD i []
    m := (m.set i rj).set j ri
    let inv := get m j j
    let pivot := (m.getD j []).map (fun v => (v*inv)%3)
    m := m.set j pivot
    for i in List.range k do
      if i != j then
        let c := get m i j
        m := m.set i (List.zipWith (fun x y => (x+3-(c*y)%3)%3) (m.getD i []) pivot)
  return m.map (List.drop k)

def inverseCheck (a : List (List Nat)) : Bool :=
  let k := a.length
  let b := inverse3 a
  (List.range k).all (fun i => (List.range k).all (fun j =>
    ((List.range k).foldl (fun s t => (s + get a i t * get b t j) % 3) 0) == (if i == j then 1 else 0)))

theorem jacobian_minor2 : inverseCheck (minor 2) = true := by decide
theorem jacobian_minor3 : inverseCheck (minor 3) = true := by decide
theorem jacobian_minor4 : inverseCheck (minor 4) = true := by decide
theorem jacobian_minor5 : inverseCheck (minor 5) = true := by decide
theorem jacobian_minor6 : inverseCheck (minor 6) = true := by decide
theorem jacobian_minor7 : inverseCheck (minor 7) = true := by decide

#print axioms five_support_certificate
#print axioms sparse_n6_certificate
#print axioms sparse_n7_certificate
#print axioms short_n5_certificate
#print axioms short_n6_certificate
#print axioms short_n7_certificate
#print axioms short_n8_certificate
#print axioms symmetric_difference_count
#print axioms equal_weight_even
#print axioms cardinality_restriction
#print axioms jacobian_minor2
#print axioms jacobian_minor3
#print axioms jacobian_minor4
#print axioms jacobian_minor5
#print axioms jacobian_minor6
#print axioms jacobian_minor7

end OddCosine25
