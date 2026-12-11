import Std
/- Exact finite-field certificates for the prism-core exclusion. The prose
   proves the geometric classification and determinant/resultant bridge.
   These literal checks use only kernel reduction, not native_decide. -/
namespace SmallDome27
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def p : Nat := 101
def eval (a : List Nat) (x : Nat) : Nat :=
  a.foldr (fun c v => (c + x*v) % p) 0

-- Ascending y coefficients for each ascending power of z, at x=3.
def P : List (List Nat) := [[94,17,50],[0,91,71],[0,0,74]]
def Q : List (List Nat) := [[96,0,0],[16,5,0],[25,4,0],[58,34,65],[67,18,9]]
def R : List (List Nat) := [[37,79,0,0],[83,62,66,0],[53,24,47,6],[22,8,77,95]]
def A : List Nat := [76,76,32,65,19,52,61,60,71,22,26,67,58]
def B : List Nat := [32,84,0,81,20,7,84,7,72,59,51,71,38]
def U : List Nat := [16,35,58,32,69,67,80,11,3,32,92,88]
def V : List Nat := [22,61,7,55,16,9,91,7,37,11,81,73]

-- Out-of-range entries of a polynomial are zero, not arbitrary values.
def at0 (a : List Nat) (i : Nat) : Nat := a[i]?.getD 0

def productCoeff (a b : List Nat) (k : Nat) : Nat :=
  ((List.range (k+1)).foldl (fun s i => s + at0 a i * at0 b (k-i)) 0) % p

theorem bezout : (List.range 24).all (fun k =>
    (productCoeff A U k + productCoeff B V k) % p == (if k == 0 then 1 else 0)) = true := by decide

theorem resultantDegrees : A.length = 13 ∧ B.length = 13 ∧ A[12]! ≠ 0 ∧ B[12]! ≠ 0 := by decide

def det : Nat → List (List Nat) → Nat
  | 0, _ => 1
  | _+1, [] => 0
  | n+1, r::rs =>
    (List.range (n+1)).foldl (fun acc j =>
      let c := at0 r j
      if c == 0 then acc else
      let sub := rs.map (fun row => row.take j ++ row.drop (j+1))
      let t := (c * det n sub) % p
      if j % 2 == 0 then (acc+t)%p else (acc+p-t)%p) 0

def sylvester (a b : List Nat) : List (List Nat) :=
  let m := a.length-1
  let n := b.length-1
  ((List.range n).map (fun i => List.replicate i 0 ++ a ++ List.replicate (n-1-i) 0)) ++
  ((List.range m).map (fun i => List.replicate i 0 ++ b ++ List.replicate (m-1-i) 0))

def valueResultant (a b : List (List Nat)) (t : Nat) : Nat :=
  let aa := (a.map (fun c => eval c t)).reverse
  let bb := (b.map (fun c => eval c t)).reverse
  let M := sylvester aa bb
  det M.length M

theorem firstSylvester : (List.range 13).all (fun t => valueResultant P Q t == eval A t) = true := by decide

theorem secondSylvester : (List.range 13).all (fun t => valueResultant P R t == eval B t) = true := by decide

-- Direct modular distance/Gram/Schur check of P,Q,R, independently
-- from the specialized polynomial arrays. Since their bidegree bounds
-- are (2,2), (2,4), (3,3), the 4-by-5 nonzero grid suffices.
def sub (a b : Nat) : Nat := (a%p+p-b%p)%p

def inv (a : Nat) : Nat :=
  (List.range 99).foldl (fun r _ => r*a%p) 1

def dist (x y z i j : Nat) : Nat :=
  if i == j then 0 else
  if (i<3 && j<3) || (i>=3 && j>=3) then 1 else
  let u := min i j
  let v := max i j - 3
  if u == v then 1 else
  let pars := [x,y,z]
  if (u+1)%3 == v then sub 4 (at0 pars u)
  else sub 4 (4*inv (at0 pars v))

def gram (x y z i j : Nat) : Nat :=
  (inv 2 * sub (dist x y z 0 (i+1) + dist x y z 0 (j+1)) (dist x y z (i+1) (j+1)))%p

def schur (x y z i j : Nat) : Nat :=
  let g := gram x y z
  let a := g 0 (i+2)
  let b := g 1 (i+2)
  let c := g 0 (j+2)
  let d := g 1 (j+2)
  sub (g (i+2) (j+2)) (inv 3 * sub (4*a*c + 4*b*d) (2*a*d + 2*b*c))

def checkGram (y z : Nat) : Bool :=
  let x := 3
  let h := schur x y z
  let p0 := 12*x*x*y*y * sub (h 0 0 * h 1 1) (h 0 1 * h 1 0) % p
  let q0 := 12*x*x*z*z * sub (h 0 0 * h 2 2) (h 0 2 * h 2 0) % p
  let r0 := 12*x*y*z*z * sub (h 0 1 * h 2 2) (h 0 2 * h 2 1) % p
  (p0 == eval (P.map (fun a => eval a y)) z) &&
  (q0 == eval (Q.map (fun a => eval a y)) z) &&
  (r0 == eval (R.map (fun a => eval a y)) z)

theorem specializedGram : (List.range 4).all (fun i =>
    (List.range 5).all (fun j => checkGram (i+1) (j+1))) = true := by decide

#print axioms bezout
#print axioms resultantDegrees
#print axioms firstSylvester
#print axioms secondSylvester
#print axioms specializedGram
end SmallDome27
