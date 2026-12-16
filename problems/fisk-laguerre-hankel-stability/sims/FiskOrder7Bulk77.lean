import Std

/-! Finite exact arithmetic for the order-seven Mobius-Riccati bulk proof.
All interval coefficients are nonnegative upper bounds scaled by 10^9;
every multiplication is rounded upwards, not to nearest. -/
namespace FiskOrder7Bulk77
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
def central : List Nat := [1,2,6,20,70,252,924,3432,12870,48620]
def pmajor (d db : Nat) (n : Nat) : List Nat :=
  (List.range n).map fun j => ceilDiv ((if j%2=0 then d else db)*get central (j/2)) (4^(j/2))
def firstBound (p a g : List Nat) (n : Nat) : List Nat :=
  conv p (add (add (conv g g n) [9*scale] n) (conv a (deriv g) n) n) n
def refine (p a g1 e2 delta : List Nat) (rounds : Nat) : List Nat :=
  match rounds with
  | 0 => []
  | rounds+1 =>
    let n := delta.length-1
    let eps := conv p (add (add (twice (conv g1 delta n)) (conv delta delta n) n)
      (conv a (deriv delta) n) n) n
    if rounds=0 then eps else
      refine p a g1 e2 ((List.range n).map fun j => min (get delta j) (get e2 j+get eps j)) rounds
-- absolute coefficients of R_i R_j in w^{-1}, i,j=0,1,2
-- R0=1, R1=2/w, R2=4/w^2-1.
def prodBounds : List (List Nat) := [[1],[0,2],[1,0,4],
  [0,2],[0,0,4],[0,2,0,8],
  [1,0,4],[0,2,0,8],[1,0,8,0,16]]
def remEntry (d db : Nat) (eps co : List Nat) : Nat :=
  4*ceilDiv ((List.range co.length).foldl (fun t k => t+get co k*(d*get eps (k+2)+db*get eps (k+1))) 0) scale
def rem (d db s : Nat) : Nat :=
  let n := 20
  let p := pmajor d db n
  let a := [rat 1 2,s,scale]
  let g := rat 28 5 :: ((List.range (n-1)).map fun j => rat 6 5+rat (39*(j+1)) 2)
  let g1 := ceilDiv (scale+s) 4 :: List.replicate (n-1) (ceilDiv s 2)
  let d0 := firstBound p a g (n-1)
  let e2 := firstBound p a g1 (n-1)
  let eps := refine p a g1 e2 d0 8
  let entries := prodBounds.map (remEntry d db eps)
  ((List.range 3).map fun i => get entries (3*i)+get entries (3*i+1)+get entries (3*i+2)).foldl max 0

def smallRem : Nat := rem (rat 1 100) (rat 9 800) (rat 1 4)
def largeRem : Nat := rem (rat 1 250) (rat 9 2000) scale

-- E1 <= 9/500, E2 <= 468*(33/32)/10000 in the small-z case.
-- E1 <= 72/500, E2 <= 4335*(33/8)/250000 in the large-z case.
theorem small_bulk : rat 9 500 + rat (468*33) (32*10000) + smallRem < scale/4 := by decide
theorem large_bulk : rat 72 500 + rat (4335*33) (8*250000) + largeRem < scale/4 := by decide
#eval smallRem
#eval largeRem

-- Polynomial identity certificate. All coefficients are integers; lists are
-- padded through degree 12 when comparing, so leading zeroes do not matter.
namespace Poly
abbrev P := List Int
def pget (p : P) (i : Nat) : Int := p.getD i 0
def plus (p q : P) : P := (List.range (max p.length q.length)).map fun j => pget p j+pget q j
def times (p q : P) : P := (List.range (p.length+q.length-1)).map fun j =>
  (List.range (j+1)).foldl (fun a k => a+pget p k*pget q (j-k)) 0
def smul (c : Int) (p : P) : P := p.map (c*·)
def diff (p : P) : P := (List.range (p.length-1)).map fun j => (Int.ofNat (j+1))*pget p (j+1)
def power (p : P) : Nat → P | 0 => [1] | n+1 => times p (power p n)
def B : Nat → P
  | 0 => [143,2,-5]
  | r+1 => plus (times [-(2*Int.ofNat r+1),-1] (B r)) (times [0,2,-2] (diff (B r)))
-- B_r=2^r r! P_r.  The integer multipliers are 46080/(2^(d+2)*(d+2)!).
def denomMul : List Int := [-5760,960,-120,12,-1]
abbrev BP := List P
def bat (p : BP) (i : Nat) : P := p.getD i [0]
def btimes (p q : BP) : BP := (List.range (p.length+q.length-1)).map fun j =>
  (List.range (j+1)).foldl (fun a k => plus a (times (bat p k) (bat q (j-k)))) [0]
def R : Nat → BP
  | 0 => [[1]]
  | 1 => [[-2,-2],[4]]
  | _ => [[3,10,3],[-16,-16],[16]]
def expected (i j : Nat) (q8 : P) : Bool :=
  let c := btimes (R i) (R j)
  let lhs := (List.range c.length).foldl (fun a d =>
    plus a (smul (pget denomMul d) (times (bat c d) (B (d+2))))) [0]
  let rhs := smul 5760 (times (power [1,-1] (i+j)) q8)
  (List.range 13).all fun k => pget lhs k == pget rhs k

def q00 : P := [-429,-284,-402,-180,175]
def q01 : P := [-572,0,536,480,-700]
def q02 : P := [-572,0,-536,-960,2100]
def q11 : P := [-1001,-284,-938,-1140,2275]
def q12 : P := [-1144,0,1072,2112,-5880]
def q22 : P := [-1573,-284,-1474,-3636,13335]
theorem identities : expected 0 0 q00 = true ∧ expected 0 1 q01 = true ∧
  expected 0 2 q02 = true ∧ expected 1 1 q11 = true ∧
  expected 1 2 q12 = true ∧ expected 2 2 q22 = true := by decide

def absSum4 (q : P) : Nat := (List.range q.length).foldl (fun a k => a+(pget q k).natAbs*4^(4-k)) 0
def absSum (q : P) : Nat := q.foldl (fun a c => a+c.natAbs) 0
theorem small_rows : absSum4 q00+absSum4 q01+absSum4 q02 < 468*8*256 ∧
  absSum4 q01+absSum4 q11+absSum4 q12 < 468*8*256 ∧
  absSum4 q02+absSum4 q12+absSum4 q22 < 468*8*256 := by decide
theorem large_rows : absSum q00+absSum q01+absSum q02 < 4335*8 ∧
  absSum q01+absSum q11+absSum q12 < 4335*8 ∧
  absSum q02+absSum q12+absSum q22 < 4335*8 := by decide
end Poly
#print axioms small_bulk
#print axioms large_bulk
#print axioms Poly.identities
#print axioms Poly.small_rows
#print axioms Poly.large_rows
end FiskOrder7Bulk77
