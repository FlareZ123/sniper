import Std
/- Exact finite polynomial and upward-rounded coefficient arithmetic for m=10,11. -/
namespace FiskBulk1011_41
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def scale : Nat := 1000000000000
def ceilDiv (a b : Nat) : Nat := (a+b-1)/b
def rat (a b : Nat) : Nat := ceilDiv (a*scale) b
def get (a : List Nat) (i : Nat) : Nat := a.getD i 0
def conv (a b : List Nat) (n : Nat) : List Nat :=
  (List.range n).map fun j => ceilDiv ((List.range (j+1)).foldl (fun t k => t+get a k*get b (j-k)) 0) scale
def add (a b : List Nat) (n : Nat) : List Nat :=
  (List.range n).map fun j => get a j+get b j
def twice (a : List Nat) : List Nat := a.map (2*·)
def deriv (a : List Nat) : List Nat :=
  (List.range (a.length-1)).map fun j => (j+1)*get a (j+1)
def central : List Nat := [1, 2, 6, 20, 70, 252, 924, 3432, 12870, 48620, 184756, 705432, 2704156, 10400600, 40116600, 155117520, 601080390]
def pmajor (d db : Nat) (n : Nat) : List Nat :=
  (List.range n).map fun j => ceilDiv ((if j%2=0 then d else db)*get central (j/2)) (4^(j/2))
def firstBound (p a g : List Nat) (a2 n : Nat) : List Nat :=
  conv p (add (add (conv g g n) [a2] n) (conv a (deriv g) n) n) n
def refine (p a g1 e2 delta : List Nat) (rounds : Nat) : List Nat :=
  match rounds with
  | 0 => []
  | rounds+1 =>
    let n := delta.length-1
    let eps := conv p (add (add (twice (conv g1 delta n)) (conv delta delta n) n)
      (conv a (deriv delta) n) n) n
    if rounds=0 then eps else
      refine p a g1 e2 ((List.range n).map fun j => min (get delta j) (get e2 j+get eps j)) rounds

def epsBound (m d db s : Nat) : List Nat :=
  let n := 28
  let p := pmajor d db n
  let a := [rat 1 2,s,scale]
  let root := if m=10 then 7 else 8
  let g := (rat 5 2 + rat (22*root) 28) :: ((List.range (n-1)).map fun j => 3*scale+rat (22*root*(j+1)) 7)
  let g1 := ceilDiv (scale+s) 4 :: List.replicate (n-1) (ceilDiv s 2)
  let a2 := rat ((m-1)^2) 4
  let d0 := firstBound p a g a2 (n-1)
  let e2 := firstBound p a g1 a2 (n-1)
  refine p a g1 e2 d0 10

def chebs : List (List Nat) := [[1],[0,2],[1,0,4],[0,4,0,8],[1,0,12,0,16]]
def cheb (j : Nat) : List Nat := chebs.getD j []
def basis (even small : Bool) (j : Nat) : List Nat :=
  if !even then cheb j else
  let a := cheb j
  let b := if j=0 then [] else cheb (j-1)
  (List.range a.length).map fun k => 2*get a k+(if small then 3 else 4)*get b k

def convNat (a b : List Nat) : List Nat :=
  (List.range (a.length+b.length-1)).map fun j =>
    (List.range (j+1)).foldl (fun t k => t+get a k*get b (j-k)) 0

def remEntry (even : Bool) (d db u : Nat) (eps co : List Nat) : Nat :=
  if even then ceilDiv (u*((List.range co.length).foldl (fun t k => t+get co k*get eps (k+1)) 0)) (2*scale)
  else 4*ceilDiv ((List.range co.length).foldl (fun t k => t+get co k*(d*get eps (k+2)+db*get eps (k+1))) 0) scale

def rem (m : Nat) (small : Bool) (d db s u : Nat) : Nat :=
  let eps := epsBound m d db s
  let even := m%2=0
  let row := fun i => (List.range 5).foldl (fun t j => t+remEntry even d db u eps (convNat (basis even small i) (basis even small j))) 0
  ((List.range 5).map row).foldl max 0

def s10 := rem 10 true (rat 1 280) (rat 9 2240) (rat 1 4) (rat 33 8960)
def l10 := rem 10 false (rat 1 800) (rat 9 6400) scale (rat 33 25600)
def s11 := rem 11 true (rat 1 360) (rat 9 2880) (rat 1 4) 0
def l11 := rem 11 false (rat 1 1000) (rat 9 8000) scale 0

theorem small10 : rat 117 6400 + rat (2612*33) (32*280^2) + s10 < scale/4 := by decide
theorem large10 : rat 225 1600 + rat (42777*33) (8*1600^2) + l10 < scale/4 := by decide
theorem small11 : rat 75 4000 + rat (3392*33) (32*360^2) + s11 < scale/4 := by decide
theorem large11 : rat 300 2000 + rat (51844*33) (8*2000^2) + l11 < scale/4 := by decide
#eval s10
#eval l10
#eval s11
#eval l11

namespace Poly
abbrev P := List Int
def pget (p : P) (i : Nat) : Int := p.getD i 0
def plus (p q : P) : P := (List.range (max p.length q.length)).map fun j => pget p j+pget q j
def times (p q : P) : P := (List.range (p.length+q.length-1)).map fun j =>
  (List.range (j+1)).foldl (fun a k => a+pget p k*pget q (j-k)) 0
def smul (c : Int) (p : P) : P := p.map (c*·)
def diff (p : P) : P := (List.range (p.length-1)).map fun j => (Int.ofNat (j+1))*pget p (j+1)
def power (p : P) : Nat → P | 0 => [1] | n+1 => times p (power p n)
def B (m : Nat) : Nat → P
  | 0 => [4*(Int.ofNat (m-1))^2-1,2,-5]
  | r+1 => plus (times [-(2*Int.ofNat r+1),-1] (B m r)) (times [0,2,-2] (diff (B m r)))
def evenify (p : P) : P := (List.range (2*p.length-1)).map fun k => if k%2=0 then pget p (k/2) else 0
abbrev BP := List P
def bat (p : BP) (i : Nat) : P := p.getD i [0]
def bplus (p q : BP) : BP := (List.range (max p.length q.length)).map fun i => plus (bat p i) (bat q i)
def bscale (p : BP) (q : P) : BP := p.map (times q)
def btimes (p q : BP) : BP := (List.range (p.length+q.length-1)).map fun j =>
  (List.range (j+1)).foldl (fun a k => plus a (times (bat p k) (bat q (j-k)))) [0]
def T : P := [1,0,-1]
def H1 : BP := [[-2,0,-2],[4]]
def H : Nat → BP
  | 0 => [[1]]
  | 1 => H1
  | j+2 => bplus (btimes H1 (H (j+1))) (bscale (H j) (smul (-1) (times T T)))
def R (m j : Nat) : BP :=
  if m%2=1 then H j else
  bplus (bscale (H j) [1,-1]) (if j=0 then [[0]] else bscale (H (j-1)) (times [1,1] T))
def fac : Nat → Nat | 0 => 1 | n+1 => (n+1)*fac n
def den (r : Nat) : Nat := 2^r*fac r

def expected (m i j : Nat) (q8 : P) : Bool :=
  let off := if m%2=1 then 2 else 1
  let L := den (8+off)
  let c := btimes (R m i) (R m j)
  let lhs := (List.range c.length).foldl (fun a d =>
    let sgn : Int := if (d+off+1)%2=0 then 1 else -1
    plus a (smul (sgn*Int.ofNat (L/den (d+off))) (times (bat c d) (evenify (B m (d+off)))))) [0]
  let rhs := smul (Int.ofNat (L/(if m%2=1 then 8 else 2))) (times (power T (i+j)) q8)
  (List.range (max lhs.length rhs.length)).all fun k => pget lhs k == pget rhs k

def qs10 : List P := [[-323, 646, -644, 642, -342, 42, 4, -50, 25], [-646, 646, 0, -642, 684, -126, -16, 250, -150], [-646, 646, 0, 642, -712, 266, 104, -850, 550], [-646, 646, 0, -642, 740, -462, -336, 2250, -1550], [-646, 646, 0, 642, -768, 714, 792, -5010, 3630], [-1615, 646, -644, 642, -1654, 266, -76, -850, 725], [-1938, 646, 0, -642, 1996, -462, 144, 2250, -2250], [-1938, 646, 0, 642, -2024, 714, -168, -5010, 5730], [-1938, 646, 0, -642, 2052, -1022, 80, 9850, -12610], [-2907, 646, -644, 642, -2966, 714, -348, -5010, 5905], [-3230, 646, 0, -642, 3308, -1022, 560, 9850, -13310], [-3230, 646, 0, 642, -3336, 1386, -760, -17650, 26910], [-4199, 646, -644, 642, -4278, 1386, -940, -17650, 27085], [-4522, 646, 0, -642, 4620, -1806, 1360, 29450, -50610], [-5491, 646, -644, 642, -5590, 2282, -1980, -46450, 88585]]
def qs11 : List P := [[-1197, 0, -796, 0, -1170, 0, -180, 0, 175], [-1596, 0, 0, 0, 1560, 0, 480, 0, -700], [-1596, 0, 0, 0, -1560, 0, -960, 0, 2100], [-1596, 0, 0, 0, 1560, 0, 1632, 0, -5180], [-1596, 0, 0, 0, -1560, 0, -2496, 0, 11060], [-2793, 0, -796, 0, -2730, 0, -1140, 0, 2275], [-3192, 0, 0, 0, 3120, 0, 2112, 0, -5880], [-3192, 0, 0, 0, -3120, 0, -3456, 0, 13160], [-3192, 0, 0, 0, 3120, 0, 5184, 0, -26360], [-4389, 0, -796, 0, -4290, 0, -3636, 0, 13335], [-4788, 0, 0, 0, 4680, 0, 5664, 0, -27060], [-4788, 0, 0, 0, -4680, 0, -8256, 0, 50460], [-5985, 0, -796, 0, -5850, 0, -8436, 0, 50635], [-6384, 0, 0, 0, 6240, 0, 11904, 0, -88560], [-7581, 0, -796, 0, -7410, 0, -16308, 0, 146815]]
def pairs : List (Nat×Nat) := [(0,0),(0,1),(0,2),(0,3),(0,4),(1,1),(1,2),(1,3),(1,4),(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)]
def checks (m : Nat) (qs : List P) : Bool := (pairs.zip qs).all fun ((i,j),q) => expected m i j q

theorem identities10 : checks 10 qs10 = true := by decide
theorem identities11 : checks 11 qs11 = true := by decide

def absSum (q : P) (small : Bool) : Nat :=
  (List.range q.length).foldl (fun a k => a+(pget q k).natAbs*(if small then 2^(8-k) else 1)) 0
def rowMax (qs : List P) (small : Bool) : Nat :=
  ((List.range 5).map fun i => ((pairs.zip qs).foldl (fun a ((j,k),q) =>
    a+if i=j||i=k then absSum q small else 0) 0)).foldl max 0

theorem rows10 : rowMax qs10 true < 2612*8*256 ∧ rowMax qs10 false < 42777*8 := by decide
theorem rows11 : rowMax qs11 true < 3392*8*256 ∧ rowMax qs11 false < 51844*8 := by decide
end Poly
#print axioms small10
#print axioms large10
#print axioms small11
#print axioms large11
#print axioms Poly.identities10
#print axioms Poly.identities11
#print axioms Poly.rows10
#print axioms Poly.rows11
end FiskBulk1011_41
