import Std

/- Finite arithmetic certificates for the supporting-line obstruction.
The determinant-to-residue implication and the Galois subgroup reduction
are proved separately in the accompanying manuscript. No native_decide. -/
namespace Polygon87

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def units (n : Nat) : List Nat := (List.range n).filter (fun a => Nat.gcd a n == 1)
def squares (n : Nat) : List Nat := ((units n).map (fun a => a*a%n)).eraseDups

def cosets (n : Nat) : List (List Nat) :=
  ((units n).map (fun a => (units n).filter (fun b => (squares n).any (fun s => a*s%n == b)))).eraseDups

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | a::as => let ss := subsets as; ss ++ ss.map (List.cons a)

def closed (n : Nat) (H : List Nat) : Bool :=
  H.all (fun a => H.all (fun b => H.contains (a*b%n)))

-- Full unit group or index-two subgroup not containing complex conjugation.
def admissible (n : Nat) : List (List Nat) :=
  units n :: ((subsets (cosets n)).map List.flatten).filter
    (fun H => H.length*2 == (units n).length && H.contains 1 &&
      !(H.contains (n-1)) && closed n H)

def res (n : Nat) (z : Int) : Nat := (z % (n : Int)).toNat

def differences (n p q r : Nat) : List Nat :=
  let p : Int := p; let q : Int := q; let r : Int := r
  [p-q,p-r,q-p,q-r,r-p,r-q].map (res n)

def translations (n p q r : Nat) : List Nat :=
  let p : Int := p; let q : Int := q; let r : Int := r
  [p+q-r,p+r-q,q+r-p,-(p+q-r),-(p+r-q),-(q+r-p)].map (res n)

def badTriple (n p q r : Nat) : Bool :=
  if p == q || p == r || q == r then false else
  let ds := differences n p q r
  let ts := if n%2 == 0 then [] else translations n p q r
  ds.any (fun d => ds.count d == 1 && !(ts.contains d)) ||
    (n%2 == 0 && ds.count (n/2) == 2)

def excludes (n : Nat) (H : List Nat) : Bool :=
  H.any (fun p => H.any (fun q => H.any (fun r => badTriple n p q r)))

def finiteForbidden : List Nat := [10,11,13,14,15,16,21,24,25,27,35,36,49]

theorem finite_exclusions : finiteForbidden.all
    (fun n => (admissible n).all (excludes n)) = true := by decide

-- For the surviving exceptional moduli, list precisely the groups for which
-- this determinant test gives no contradiction. Sorting is only canonicalization.
def survivors (n : Nat) : List (List Nat) :=
  ((admissible n).filter (fun H => !(excludes n H))).map (fun H => (units n).filter (fun a => H.contains a))

theorem seven_group : survivors 7 = [[1,2,4]] := by decide

theorem eight_groups : (survivors 8).length = 2 ∧
    (survivors 8).contains [1,3] = true ∧ (survivors 8).contains [1,5] = true := by decide

theorem nine_group : survivors 9 = [[1,4,7]] := by decide

theorem twelve_groups : (survivors 12).length = 2 ∧
    (survivors 12).contains [1,5] = true ∧ (survivors 12).contains [1,7] = true := by decide

theorem eighteen_group : survivors 18 = [[1,7,13]] := by decide

def gaussianUnits (n : Nat) : List Nat := (units n).filter (fun h => h % Nat.gcd n 4 == 1 % Nat.gcd n 4)

theorem planar_cases : [7,10,16,24].all (fun n => excludes n (gaussianUnits n)) = true := by decide

/- Arithmetic in Q[z]/(z^6+z^3+1), with z a primitive ninth root.
Coefficients are exact integers. The contacts are multiplied by 3. -/
abbrev Poly := List Int

def basis (n : Nat) : Poly :=
  if n%9 < 6 then (List.range 6).map (fun i => if i == n%9 then 1 else 0)
  else (List.range 6).map (fun i => if i == n%9-6 || i == n%9-3 then -1 else 0)

def plus (p q : Poly) : Poly := List.zipWith (·+·) p q

def times (a : Int) (p : Poly) : Poly := p.map (a*·)

def multiply (p q : Poly) : Poly :=
  (List.range 6).foldl (fun s i => (List.range 6).foldl
    (fun s j => plus s (times ((p[i]?.getD 0) * (q[j]?.getD 0)) (basis (i+j)))) s) [0,0,0,0,0,0]

def conjugate (p : Poly) : Poly :=
  (List.range 6).foldl (fun s i => plus s (times (p[i]?.getD 0) (basis (9-i)))) [0,0,0,0,0,0]

def b9 : Poly := [1,1,-1,0,0,0]

def contact3 (j : Nat) : Poly :=
  let a := match j%3 with
    | 0 => [0,0,0,-6,0,0]
    | 1 => [3,0,0,0,0,0]
    | _ => [-2,0,0,2,0,0]
  multiply a (basis (3*(j/3)))

def support3 (j : Nat) : Poly :=
  let p := multiply (multiply b9 (basis (9-j))) (contact3 j)
  plus p (conjugate p)

theorem nonagon_support : (List.range 9).all (fun j => support3 j == [6,0,0,0,0,0]) = true := by decide

/- Independent replay of A86's heptagon and a smaller integral-coordinate
witness. Normal form modulo Phi_7(X)=1+X+...+X^6. -/
def basis7 (n : Nat) : Poly :=
  if n%7 < 6 then (List.range 6).map (fun i => if i == n%7 then 1 else 0)
  else [-1,-1,-1,-1,-1,-1]

def multiply7 (p q : Poly) : Poly :=
  (List.range 6).foldl (fun s i => (List.range 6).foldl
    (fun s j => plus s (times ((p[i]?.getD 0) * (q[j]?.getD 0)) (basis7 (i+j)))) s) [0,0,0,0,0,0]

def conj7 (p : Poly) : Poly :=
  (List.range 6).foldl (fun s i => plus s (times (p[i]?.getD 0) (basis7 (7-i)))) [0,0,0,0,0,0]

def g7 : Poly := [0,1,1,0,1,0]
def kg (a c : Int) : Poly := plus [a,0,0,0,0,0] (times c g7)

def support7 (B U : Poly) (k : Int) (j : Nat) (a c : Int) : Poly :=
  let x := basis7 (7-j)
  let m := multiply7 (multiply7 B x) (kg a c)
  let v := multiply7 U x
  plus (plus m (conj7 m)) (times (-k) (plus v (conj7 v)))

theorem quadratic7 : plus g7 (conj7 g7) = [-1,0,0,0,0,0] ∧
  multiply7 g7 (conj7 g7) = [2,0,0,0,0,0] := by decide

def B86 : Poly := [-628438524,-1040207571,-485578686,-145990323,-912259710,-737931618]
def U86 : Poly := [-2587116945034692,-19084985716470632,-6665659347444930,
  2632881193190640,-12527502672686260,-18131284629356752]
def points86 : List (Int × Int) := [(-297813614,210654248),(694120448,1138177922),
  (-642738845,-216533380),(952405882,-593689906),(-426574190,-387113692),
  (242360986,233892050),(363050548,-88031062)]

theorem replay_heptagon86 : (List.range 7).all (fun j =>
  let (a,c) := (points86[j]?).getD (0,0)
  support7 B86 U86 21 j a c == [42*4153837194491439,0,0,0,0,0]) = true := by decide

def B87 : Poly := [-10412904,-5171893,-5541780,-11863101,-3259218,-11211426]
def U87 : Poly := [73838719677,50952805607,29310464415,107393115984,23809648293,93079419870]
def points87 : List (Int × Int) := [(-9443,2829),(12047,-2353),(-7574,1329),
  (-11459,195),(-12047,-2535),(-10367,-2829),(-6965,-141)]

theorem smaller_heptagon : (List.range 7).all (fun j =>
  let (a,c) := (points87[j]?).getD (0,0)
  support7 B87 U87 1 j a c == [2*7916596233,0,0,0,0,0]) = true := by decide

-- All certificates use kernel reduction, not native execution.
#print axioms finite_exclusions
#print axioms seven_group
#print axioms eight_groups
#print axioms nine_group
#print axioms twelve_groups
#print axioms eighteen_group
#print axioms planar_cases
#print axioms nonagon_support
#print axioms quadratic7
#print axioms replay_heptagon86
#print axioms smaller_heptagon
end Polygon87
