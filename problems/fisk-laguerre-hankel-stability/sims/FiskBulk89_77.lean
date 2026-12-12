import Std

/-! Exact scalar and polynomial arithmetic for ordinary orders eight and nine.
The Mobius-Riccati coefficient majorants use upward integer rounding at 10^9.
No external arithmetic tactic or native_decide is used. -/
namespace FiskBulk89_77
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def scale : Nat := 1000000000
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
def central : List Nat := [1,2,6,20,70,252,924,3432,12870,48620,184756,705432,2704156,10400600]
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
  let g := if m=8 then rat 87 14 :: ((List.range (n-1)).map fun j => 2*scale+rat (132*(j+1)) 7)
           else 7*scale :: ((List.range (n-1)).map fun j => (2+22*(j+1))*scale)
  let g1 := ceilDiv (scale+s) 4 :: List.replicate (n-1) (ceilDiv s 2)
  let a2 := rat ((m-1)^2) 4
  let d0 := firstBound p a g a2 (n-1)
  let e2 := firstBound p a g1 a2 (n-1)
  refine p a g1 e2 d0 10

def chebs : List (List Nat) := [[1],[0,2],[1,0,4],[0,4,0,8]]
def cheb (j : Nat) : List Nat := chebs.getD j []
-- For even order, coefficients are twice the upper bounds on Rbar_j.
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
  let row := fun i => (List.range 4).foldl (fun t j => t+remEntry even d db u eps (convNat (basis even small i) (basis even small j))) 0
  ((List.range 4).map row).foldl max 0

def s8 := rem 8 true (rat 1 150) (rat 9 1200) (rat 1 4) (rat 33 4800)
def l8 := rem 8 false (rat 1 400) (rat 9 3200) scale (rat 33 12800)
def s9 := rem 9 true (rat 1 180) (rat 9 1440) (rat 1 4) 0
def l9 := rem 9 false (rat 1 600) (rat 9 4800) scale 0

theorem small8 : rat 119 6400 + rat (1015*33) (32*150^2) + s8 < scale/4 := by decide
theorem large8 : rat 112 800 + rat (12993*33) (8*800^2) + l8 < scale/4 := by decide
theorem small9 : rat 20 1200 + rat (1419*33) (32*180^2) + s9 < scale/4 := by decide
theorem large9 : rat 160 1200 + rat (16909*33) (8*1200^2) + l9 < scale/4 := by decide
#eval s8
#eval l8
#eval s9
#eval l9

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
  let L := den (6+off)
  let c := btimes (R m i) (R m j)
  let lhs := (List.range c.length).foldl (fun a d =>
    let sgn : Int := if (d+off+1)%2=0 then 1 else -1
    plus a (smul (sgn*Int.ofNat (L/den (d+off))) (times (bat c d) (evenify (B m (d+off)))))) [0]
  let rhs := smul (Int.ofNat (L/(if m%2=1 then 8 else 2))) (times (power T (i+j)) q8)
  (List.range (max lhs.length rhs.length)).all fun k => pget lhs k == pget rhs k

def qs8 : List P := [
 [-195,390,-388,386,-214,42,4,-50,25],[-390,390,0,-386,428,-126,-16,250,-150],
 [-390,390,0,386,-456,266,104,-850,550],[-390,390,0,-386,484,-462,-336,2250,-1550],
 [-975,390,-388,386,-1014,266,-76,-850,725],[-1170,390,0,-386,1228,-462,144,2250,-2250],
 [-1170,390,0,386,-1256,714,-168,-5010,5730],[-1755,390,-388,386,-1814,714,-348,-5010,5905],
 [-1950,390,0,-386,2028,-1022,560,9850,-13310],[-2535,390,-388,386,-2614,1386,-940,-17650,27085]]
def qs9 : List P := [
 [-765,0,-508,0,-738,0,-180,0,175],[-1020,0,0,0,984,0,480,0,-700],
 [-1020,0,0,0,-984,0,-960,0,2100],[-1020,0,0,0,984,0,1632,0,-5180],
 [-1785,0,-508,0,-1722,0,-1140,0,2275],[-2040,0,0,0,1968,0,2112,0,-5880],
 [-2040,0,0,0,-1968,0,-3456,0,13160],[-2805,0,-508,0,-2706,0,-3636,0,13335],
 [-3060,0,0,0,2952,0,5664,0,-27060],[-3825,0,-508,0,-3690,0,-8436,0,50635]]
def pairs : List (Nat×Nat) := [(0,0),(0,1),(0,2),(0,3),(1,1),(1,2),(1,3),(2,2),(2,3),(3,3)]
def checks (m : Nat) (qs : List P) : Bool := (pairs.zip qs).all fun ((i,j),q) => expected m i j q

theorem identities8 : checks 8 qs8 = true := by decide
theorem identities9 : checks 9 qs9 = true := by decide

def absSum (q : P) (small : Bool) : Nat :=
  (List.range q.length).foldl (fun a k => a+(pget q k).natAbs*(if small then 2^(8-k) else 1)) 0
def rowMax (qs : List P) (small : Bool) : Nat :=
  ((List.range 4).map fun i => ((pairs.zip qs).foldl (fun a ((j,k),q) =>
    a+if i=j||i=k then absSum q small else 0) 0)).foldl max 0

theorem rows8 : rowMax qs8 true < 1015*8*256 ∧ rowMax qs8 false < 12993*8 := by decide
theorem rows9 : rowMax qs9 true < 1419*8*256 ∧ rowMax qs9 false < 16909*8 := by decide
end Poly
#print axioms small8
#print axioms large8
#print axioms small9
#print axioms large9
#print axioms Poly.identities8
#print axioms Poly.identities9
#print axioms Poly.rows8
#print axioms Poly.rows9
end FiskBulk89_77
