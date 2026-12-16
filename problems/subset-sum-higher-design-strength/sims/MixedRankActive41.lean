import MixedRankHigh41
import MixedRankLow41
import MixedRankInactive41

namespace MixedRankActive41

open MixedRankHigh41 (choose chars ord coeff)
open MixedRankLow41 (signs)
open MixedRankInactive41 (ratGt)

def nPrimes : List Nat := [3,5,7,11,13]
def wPrimes : List Nat := [3,5,7,11,13,17,19,23]

def nCutoffs : List (Nat × Nat × Nat) :=
  [(3,4,963),(3,5,61),(3,6,67),(3,7,29),(5,5,109)]

def wCutoffs : List (Nat × Nat × Nat) :=
  [(3,3,3411),(3,4,149),(3,5,61),(3,6,63),(3,7,43),(3,8,37),
   (3,9,37),(3,10,33),(3,11,35),(3,12,37),(3,13,41),(3,14,43),
   (3,15,47),(3,16,49),(3,17,53),(3,18,55),(3,19,59),(3,20,61),
   (3,21,65),(3,22,67),(3,23,71),(3,24,73),(5,5,55),(5,17,53),
   (5,18,55),(5,19,59),(5,20,61),(5,21,65),(5,22,67),(5,23,71),(5,24,73)]

def oddCeil (x : Nat) : Nat := if x%2==0 then x+1 else x

def upper (tbl : List (Nat × Nat × Nat)) (p s L : Nat) : Nat :=
  ((tbl.find? (fun x => x.1 == p && x.2.1 == s)).map (fun x => x.2.2)).getD L

def nSafe (p s g : Nat) : Bool :=
  decide (choose g (s-1-s/p)>16*g*p*(p-1)*(s+1))

def wSafe (p j g : Nat) : Bool :=
  decide (g>=3*j+1) && ratGt ((p-1)*g-2*p) p (j-j/p) (36*p*g*(2*j+1))

def oddPrime (q : Nat) : Bool :=
  q>=3 && q%2==1 && (List.range ((Nat.sqrt q-1)/2)).all (fun i => q%(2*i+3)!=0)

-- Generate all possible orders from a repeated foreign prime rather than
-- testing every integer. The least primary is allowed any cyclic exponent.
def eligibleGs (p L H : Nat) : List Nat :=
  ((List.range ((Nat.sqrt (H-1)-p)/2)).map (fun i => p+2+2*i)).filter oddPrime |>.flatMap (fun q =>
    ((List.range (((H-1)/(q*q)+1)/2)).map (fun i => (2*i+1)*q*q)).filter (fun g =>
      L<=g && g<H && (List.range ((p-3)/2)).all (fun i => g%(2*i+3)!=0)))

def zabs (p : Nat) : Nat := if p%4==1 then (p-1)/4 else (p+1)/4

def ballot (g j : Nat) : Nat := choose (g-2) j-choose (g-2) (j-1)

def nResidual (p g s r : Nat) : Bool :=
  p==3 && s==4 && r==2 && [25,49,75].contains g

def wResidual (p g j : Nat) : Bool :=
  p==3 && ((j==3 && [25,49,75,121,125,147,169,175].contains g) ||
    (g==25 && [4,5,6,7,9,10,11].contains j))

def nCell (p s : Nat) : Bool :=
  let L:=oddCeil (max ((p+2)^2) (s+1))
  let H:=upper nCutoffs p s L
  decide (L<=H ∧ (H-L)%2=0) && nSafe p s H &&
  (eligibleGs p L H).all (fun g => (List.range p).all (fun i =>
    let r:=i+1
    let k:=p*s+r
    if k%2==0 && k<p*g-1 then nResidual p g s r ||
      decide (choose (2*g-2) (s-1)>4*choose (g-1) (s/2)+8*g*k*(p-1)*choose (2*g/p) (s/p))
    else true))

def wCell (p j : Nat) : Bool :=
  let L:=oddCeil (max ((p+2)^2) (2*j+3))
  let H:=upper wCutoffs p j L
  decide (L<=H ∧ (H-L)%2=0) && wSafe p j H &&
  (eligibleGs p L H).all (fun g =>
    let k:=(2*j+1)*p-1
    wResidual p g j || decide (p*zabs p*ballot g j >
      (p*k*k+2*(p-1)*p*g*k)*choose (g/p) (j/p)))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem nonweak_scalar : nPrimes.all (fun p => (List.range (15-max p 4)).all (fun i => nCell p (i+max p 4))) = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem weak_scalar : wPrimes.all (fun p => (List.range (25-p)).all (fun i => wCell p (i+p))) = true := by decide +kernel

def signedBound (m k q h : Nat) : Nat :=
  if h>k then 0 else if 2*q>k then k-h+1 else q*choose (m/q-2) ((k-h)/(2*q))

def signedCoeff (ds : List Nat) (k : Nat) (xi : List Nat) (skipOrder : Nat) : Nat :=
  let m:=ds.foldl (·*·) 1
  (chars ds).foldl (fun acc th =>
    let q:=ord ds th
    if q==1 || q==skipOrder then acc else
      (List.range (min q ((k+1)/2))).foldl (fun z i =>
        let h:=2*i+1
        if List.zipWith (fun d x => h*x%d) ds th == xi then z+signedBound m k q h else z) acc) 0

def eta (ds : List Nat) : List Nat := (ds.head!/3)::(ds.tail.map (fun _ => 0))

def nTerminal (ds : List Nat) (k L : Nat) : Bool :=
  let g:=(ds.foldl (·*·) 1)/3
  let s:=(k-1)/3
  coeff ds k (eta ds) 3 == L && decide (3*choose (2*g-2) (s-1)>12*choose (g-1) (s/2)+8*L)

def wTerminal (ds : List Nat) (k L J : Nat) : Bool :=
  let g:=(ds.foldl (·*·) 1)/3
  let j:=(k-2)/6
  signedCoeff ds k (eta ds) 3 == L &&
  signedCoeff ds k (ds.map (fun _ => 1)) 0 == J &&
  decide (3*ballot g j>4*L+6*J)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem nonweak_terminal :
  nTerminal [3,5,5] 14 720 = true ∧ nTerminal [3,7,7] 14 864 = true ∧
  nTerminal [9,5,5] 14 2097 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem weak_terminal_1 :
  wTerminal [3,5,5] 20 384 58 = true ∧ wTerminal [3,7,7] 20 672 60 = true ∧
  wTerminal [9,5,5] 20 870 58 = true ∧ wTerminal [3,11,11] 20 1200 64 = true ∧
  wTerminal [3,5,5,5] 20 1984 58 = true ∧ wTerminal [3,5,25] 20 384 58 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem weak_terminal_2 :
  wTerminal [9,7,7] 20 726 60 = true ∧ wTerminal [3,13,13] 20 1344 66 = true ∧
  wTerminal [3,5,5,7] 20 468 44 = true ∧ wTerminal [3,5,5] 26 576 98 = true ∧
  wTerminal [3,5,5] 32 720 150 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem weak_terminal_3 :
  wTerminal [3,5,5] 38 1440 180 = true ∧ wTerminal [3,5,5] 44 1440 240 = true ∧
  wTerminal [3,5,5] 56 2160 330 = true ∧ wTerminal [3,5,5] 62 2160 360 = true ∧
  wTerminal [3,5,5] 68 2160 360 = true := by decide +kernel

def V (q k : Nat) : Nat :=
  let n:=k/q
  n*(k+2)-q*n*(n+1)/2

def lowMargin (p q d : Nat) : Bool :=
  let g:=p*q^(d-1)
  let k:=3*p-1
  let s:=(k-1)/q
  let r:=k-q*s
  let (O,E):=signs q g s r
  decide (min (O+E).natAbs (O-E).natAbs > (p-1)*V p k+k*(k+3)/2)

def rawTerm (e : Int) (a i z : Nat) : Int :=
  if ((i+2)*a)%3==z then 1+e*(if i%2==0 then 1 else -1) else 0

def rawEta (e : Int) (z : Nat) : Int :=
  (if z==0 then -8+4*e else 0)+
  [3,6].foldl (fun x h => x+[1,2].foldl (fun y a => y+(List.range (9-h)).foldl (fun w i => w+rawTerm e a i z) 0) 0) 0

def rawMax (e : Int) (z : Nat) : Int :=
  [1,2,4,5,8].foldl (fun x h => x+(List.range (9-h)).foldl (fun y i => y+rawTerm e (h%3) i z) 0) 0

def cycloPair (f : Nat → Int) : Int × Int := (f 0-f 2,f 1-f 2)

theorem low_terminal : lowMargin 3 5 2 = true ∧ lowMargin 3 7 3 = true ∧ lowMargin 5 11 2 = true ∧
  (cycloPair (rawEta (-1)) == (-8,0)) = true ∧ (cycloPair (rawMax (-1)) == (4,0)) = true ∧
  (cycloPair (rawEta 1) == (-8,0)) = true ∧ (cycloPair (rawMax 1) == (-4,2)) = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem large_numeric : choose 25 7 >16*25^3 ∧ choose 33 15 >144*33^4 ∧
  choose 23 2 >10*25 := by decide +kernel

end MixedRankActive41

#print axioms MixedRankActive41.nonweak_scalar
#print axioms MixedRankActive41.weak_scalar
#print axioms MixedRankActive41.nonweak_terminal
#print axioms MixedRankActive41.weak_terminal_1
#print axioms MixedRankActive41.weak_terminal_2
#print axioms MixedRankActive41.weak_terminal_3
#print axioms MixedRankActive41.low_terminal
#print axioms MixedRankActive41.large_numeric
