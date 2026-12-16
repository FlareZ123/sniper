import Std

namespace InteriorRigidity67

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def typ (a b c : Nat) : Nat :=
  if a < b then (if b < c then 0 else if a < c then 1 else 3)
  else if a < c then 2 else if b < c then 4 else 5

def triples (n : Nat) : List (Nat × Nat × Nat × Nat) :=
  [(0,0,1,2), (6,n-3,n-2,n-1)] ++
  (List.range (n-4)).map (fun i => (12,i+1,i+2,i+3)) ++
  (List.range (n-2)).map (fun i => (18,0,i+1,n-1)) ++
  (List.range (n-2)).flatMap (fun i => [(24,0,1,i+2),(30,0,i+1,i+2)]) ++
  (List.range (n-2)).flatMap (fun i => [(36,i,n-2,n-1),(42,i,i+1,n-1)]) ++
  [(48,0,1,n-1),(54,0,n-2,n-1)]

def raw (w : List Nat) : List Int :=
  let n := w.length
  let keys := (triples n).map (fun (o,i,j,k) => o + typ (w[i]!) (w[j]!) (w[k]!))
  let keys := keys ++ [60 + (if w[0]! > w[n-1]! then 1 else 0)]
  (List.range 62).map (fun j => Int.ofNat ((keys.filter (· == j)).length))

def mak (w : List Nat) : Int :=
  Int.ofNat (((List.range (w.length-1)).map fun i =>
    if w[i]! > w[i+1]! then
      1 + ((w.take i).filter (· < w[i+1]!)).length + ((w.drop (i+2)).filter (· < w[i]!)).length
    else 0).sum)

def insertRank (v : List Nat) (x k : Nat) : List Nat :=
  let u := v.map fun y => y + (if y ≥ x then 1 else 0)
  u.take k ++ [x] ++ u.drop k

def insertAt (v : List Nat) (x k : Nat) : List Nat := v.take k ++ [x] ++ v.drop k

def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (perms n).flatMap fun w => (List.range (n+1)).map fun k => insertAt w n k

def fibers (m k : Nat) : List (List (List Nat)) :=
  (perms m).map fun v => (List.range (m+1)).map fun x => insertRank v x k

def vadd (x y : List Int) : List Int := List.zipWith (· + ·) x y
def vsub (x y : List Int) : List Int := List.zipWith (· - ·) x y
def sumRows (rows : List (List Int)) : List Int := rows.foldl vadd (List.replicate 62 0)

def means (k : Nat) : List (List Int) :=
  ([3,4,5].flatMap fun m => (fibers m k).map fun f => sumRows (f.map raw))

def valFibers (m x : Nat) : List (List (List Nat)) :=
  (perms m).map fun v => (List.range (m+1)).map fun k => insertRank v x k

def valMeans (x : Nat) : List (List Int) :=
  [3,4,5].flatMap fun m => (valFibers m x).map fun f => sumRows (f.map raw)

-- Exact modular elimination over a prime field. Executable rank check.
def rankStep (p : Nat) (col : Nat) (a : List (List Nat)) : Nat × List (List Nat) :=
  match a.find? (fun row => row[col]! % p != 0) with
  | none => (0,a)
  | some r =>
    let x := r[col]! % p
    let rest := a.erase r
    (1, rest.map fun s =>
      let y := s[col]! % p
      List.zipWith (fun si ri => ((x*si)%p + p - (y*ri)%p)%p) s r)

def rankMod (a : List (List Int)) (cols p : Nat) : Nat :=
  let a := a.map fun r => r.map fun x => (x % Int.ofNat p).toNat
  ((List.range cols).foldl (fun (s : Nat × List (List Nat)) c =>
      let (t,b) := rankStep p c s.2
      (s.1+t,b)) (0,a)).1

#eval rankMod (means 1) 62 11
#eval rankMod (means 2) 62 11
#eval rankMod (valMeans 0) 62 11

def quad (k : Nat) (vs : List (List Nat)) : List (List Int × Int) :=
  (List.range (vs[0]!.length+1)).map fun x =>
    let w := vs.map fun v => insertRank v x k
    (vsub (vadd (raw w[0]!) (raw w[1]!)) (vadd (raw w[2]!) (raw w[3]!)),
     mak w[0]! + mak w[1]! - mak w[2]! - mak w[3]!)

def v0 : List (List Nat) := [[0,1,2,5,4,3],[0,1,5,2,3,4],[0,1,2,5,3,4],[0,1,5,2,4,3]]
def v1 : List (List Nat) := [[1,0,2,5,4,3],[1,0,5,2,3,4],[1,0,2,5,3,4],[1,0,5,2,4,3]]
def v5 : List (List Nat) := [[5,0,1,4,3,2],[5,0,4,1,2,3],[5,0,1,4,2,3],[5,0,4,1,3,2]]

def constantRaw (q : List (List Int × Int)) : Bool := q.all fun x => x.1 == q[0]!.1

theorem quad0 : constantRaw (quad 1 v0) = true ∧ (quad 1 v0).map Prod.snd = [0,0,0,0,1,0,0] := by decide
theorem quad1 : constantRaw (quad 1 v1) = true ∧ (quad 1 v1).map Prod.snd = [0,0,0,0,1,0,0] := by decide
theorem quad5 : constantRaw (quad 1 v5) = true ∧ (quad 1 v5).map Prod.snd = [0,0,0,1,0,0,0] := by decide

theorem noDirection (a b c : Int) (h0 : -a+c=0) (h1 : 2*c=0) (h5 : b-c=0) : a=0 ∧ b=0 ∧ c=0 := by omega

theorem centeredLatticeObstruction (n : Int) (h : 2 ≤ n) (t : Int) : n*t ≠ 1 := by
  intro e
  have tpos : 1 ≤ t := by
    by_cases ht : 1 ≤ t
    · exact ht
    · have ht' : t ≤ 0 := by omega
      have hp : n*t ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) ht'
      omega
  have hp : n*1 ≤ n*t := Int.mul_le_mul_of_nonneg_left tpos (by omega)
  omega

#print axioms quad0
#print axioms quad1
#print axioms quad5
#print axioms noDirection
#print axioms centeredLatticeObstruction
end InteriorRigidity67
