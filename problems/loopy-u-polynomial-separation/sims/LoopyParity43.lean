import Lean

/-! Independent finite certificate for A105's 26-vertex witness, and the
23-vertex/38-edge A43 witness. Analytic color-sum and polynomial lifts are
in the accompanying manuscript, not asserted as Lean axioms. -/
namespace LoopyParity43
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Edge := Nat × Nat
abbrev Row := Int × Int × Int

def roots := List.range 4
def duads : List (List Nat) := [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]
def pairs : List (List Nat) := [[0,5],[1,4],[2,3]]
def mids := List.range 3
def dids := List.range 6
def get (xs : List Nat) (i : Nat) := xs.getD i 99
def dset (i : Nat) := duads.getD i []
def dtype (i : Nat) := pairs.findIdx (fun p => p.contains i)
def norm (e : Edge) : Edge := (min e.1 e.2, max e.1 e.2)
def ordered (E : List Edge) := E.map norm
def sameEdges (A B : List Edge) := A.length == B.length && A.all B.contains && B.all A.contains
def invParity (p : List Nat) : Nat :=
  ((p.zipIdx.map fun (a,i) => ((p.drop (i+1)).filter (· < a)).length).sum) % 2

def assignments : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => roots.flatMap fun i => (assignments n).map (i :: ·)

def perms := (assignments 4).filter (fun p => p.eraseDups.length == 4)
def shifted (s i : Nat) := (i + (if s == 0 then 1 else 2)) % 3

def mate (i a : Nat) := get ((pairs.getD i []).flatMap fun d =>
  if (dset d).contains a then (dset d).filter (· != a) else []) 0

def transversal (i d : Nat) := (pairs.getD i []).all fun e =>
  ((dset d).filter fun a => (dset e).contains a).length == 1

def epsilon (i d : Nat) := invParity (dset d ++ (dset d).map (mate i))

def decor : List Edge := [(1,4),(4,5),(2,6),(2,7),(6,7),(3,8),(3,9),(3,10)]

def skeleton26 (s : Nat) : List Edge :=
  ordered ((dids.flatMap fun d => (dset d).flatMap fun a => [(a,14+d),(a,20+d)]) ++
    (dids.map fun d => (11+dtype d,14+d)) ++
    (dids.flatMap fun d => (mids.filter fun i => transversal i d && epsilon i d == s).map fun i => (11+i,20+d)) ++
    (pairs.map fun p => (14+get p 0,14+get p 1)))

def skeleton23 (s : Nat) : List Edge :=
  ordered ((dids.flatMap fun d => (dset d).map fun a => (a,17+d)) ++
    (dids.map fun d => (11+dtype d,17+d)) ++
    (dids.map fun d => (14+shifted s (dtype d),17+d)) ++
    (mids.map fun i => (11+i,14+i)) ++ [(11,12),(11,13),(12,13)])

def graph26 (s : Nat) := ordered (skeleton26 s ++ decor)
def graph23 (s : Nat) := ordered (skeleton23 s ++ decor)

def valid (n m : Nat) (E : List Edge) : Bool :=
  E.length == m && E.eraseDups.length == m && E.all (fun e => e.1 < e.2 && e.2 < n)

def reachStep (E : List Edge) (seen : List Nat) :=
  (seen ++ E.flatMap (fun (u,v) => (if seen.contains u then [v] else []) ++
                                       (if seen.contains v then [u] else []))).eraseDups

def connected (n : Nat) (E : List Edge) :=
  let seen := (List.range n).foldl (fun seen _ => reachStep E seen) [0]
  (List.range n).all seen.contains

def permD (p : List Nat) (d : Nat) :=
  let a := get p (get (dset d) 0)
  let b := get p (get (dset d) 1)
  duads.idxOf [min a b,max a b]
def permM (p : List Nat) (i : Nat) := dtype (permD p (get (pairs.getD i []) 0))
def perm26 (p : List Nat) (v : Nat) : Nat :=
  if v < 4 then get p v else if v < 14 then 11 + permM p (v-11)
  else if v < 20 then 14 + permD p (v-14) else 20 + permD p (v-20)
def perm23 (p : List Nat) (v : Nat) : Nat :=
  if v < 4 then get p v else if v < 14 then 11 + permM p (v-11)
  else if v < 17 then 14 + permM p (v-14) else 17 + permD p (v-17)

def transport (f : Nat → Nat) (E : List Edge) := ordered (E.map fun (u,v) => (f u,f v))

theorem permutations_complete : perms.length = 24 := by decide

-- Graph validity and all parity transports are independently replayed in
-- Python. The finite incidence identification is checked in the kernel.
theorem source_incidence_shift : dids.all (fun d => [0,1].all fun s =>
  mids.filter (fun i => transversal i d && epsilon i d == s) == [shifted s (dtype d)]) = true := by decide

-- All-order scalar identities. They are polynomial identities over Z, hence
-- also over the characteristic-zero rational function field in the proof.
theorem loopy_local_contraction (d b : Int) (h : d*(b-1)=b) : d*d*(b-1)=d*b := by grind

theorem rooted_dependence (s v b : Int) :
  (s*s+v+2*s*b+(b+2)*b*b) - (s+b)^3 - (2-3*s)*(s*s+v+s*b+b*b) =
  (3*s-1)*(s*s+v)-s^3 := by grind

def det3 (a b c : Row) : Int :=
  a.1*(b.2.1*c.2.2-b.2.2*c.2.1)-a.2.1*(b.1*c.2.2-b.2.2*c.1)+a.2.2*(b.1*c.2.1-b.2.1*c.1)

def det4 (a b c d : Row) : Int := det3 b c d-det3 a c d+det3 a b d-det3 a b c

theorem determinant_dependent (x0 x1 x2 x3 y0 y1 y2 y3 a b : Int) :
  det4 (x0,y0+a*x0+b,y0) (x1,y1+a*x1+b,y1)
       (x2,y2+a*x2+b,y2) (x3,y3+a*x3+b,y3) = 0 := by
  grind [det4,det3]

def rootRow (w : Nat) : Row := let x : Int := Int.ofNat w
  (130+10*x+x*x,130+20*x+4*x*x,(10+x)^3)

theorem ordinary_root_det : det4 (rootRow 1) (rootRow 2) (rootRow 3) (rootRow 4) = 240 := by decide

-- Fixed roots carry colors 0,1,2,3, with weights k+1 and mono weight 2.
def w (k : Nat) := k+1
def factor (a b : Nat) := if a == b then 2 else 1

def duadWeight (d k : Nat) := w k * (if (dset d).contains k then 2 else 1)
def duadSum (d a : Nat) := (roots.map fun k => duadWeight d k * factor k a).sum

def pairSum (i a : Nat) (joined : Bool) : Nat :=
  let ds := pairs.getD i []
  let d := get ds 0
  let e := get ds 1
  (roots.flatMap fun k => roots.map fun l =>
    duadWeight d k * duadWeight e l * factor k a * factor l a * (if joined then factor k l else 1)).sum

def k26 (i j : Nat) := (roots.map fun a => w a * pairSum i a true * pairSum j a false).sum

def h26 (s : Nat) := (mids.map fun i => k26 i (shifted (1-s) i)).prod

theorem original_hub_matrix : mids.map (fun i => mids.map (k26 i)) =
    [[1873470,1905320,1916490],[1897220,1929720,1940940],[1905450,1938000,1949350]] := by decide

theorem original_hub_difference : h26 0 = 7046574119816400000 ∧ h26 1 = 7046567130834360000 := by decide

-- Match A_i and B_i in the smaller graph. Each D of type i joins A_i
-- and B_{i+1} or B_{i-1}. A triangle is placed on the A vertices only.
def duadTwo (d a b : Nat) := (roots.map fun k => duadWeight d k * factor k a * factor k b).sum

def pairTwo (i a b : Nat) := ((pairs.getD i []).map fun d => duadTwo d a b).prod

def r23 (i a c : Nat) := (roots.map fun b => w b * factor b c * pairTwo i a b).sum

def h23 (s : Nat) := ((assignments 3).map fun a =>
  (a.map w).prod * factor (get a 0) (get a 1) * factor (get a 0) (get a 2) * factor (get a 1) (get a 2) *
  (mids.map fun i => r23 i (get a i) (get a (shifted s i))).prod).sum

theorem smaller_hub_difference : h23 0 = 1960890123465520 ∧ h23 1 = 1960890252807760 := by decide

theorem original_u_separation : 24 * det4 (rootRow 1) (rootRow 2) (rootRow 3) (rootRow 4) *
    (Int.ofNat (h26 0) - Int.ofNat (h26 1)) = 40256536550400000 := by decide

theorem smaller_u_separation : 24 * det4 (rootRow 1) (rootRow 2) (rootRow 3) (rootRow 4) *
    (Int.ofNat (h23 0) - Int.ofNat (h23 1)) = -745011302400 := by decide

#print axioms permutations_complete
#print axioms source_incidence_shift
#print axioms loopy_local_contraction
#print axioms rooted_dependence
#print axioms determinant_dependent
#print axioms ordinary_root_det
#print axioms original_hub_matrix
#print axioms original_hub_difference
#print axioms smaller_hub_difference
#print axioms original_u_separation
#print axioms smaller_u_separation
end LoopyParity43
