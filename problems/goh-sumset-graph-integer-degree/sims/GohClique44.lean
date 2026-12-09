import Std
namespace GohClique44
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Pure algebra; b,c are positive cardinalities.  The integer sign split
-- is important (the expression d*(4*d+1) is not positive for all reals).
theorem productBound (b c : Int) (hb : 1 <= b) (hc : 1 <= c) :
    18*b*c <= (2*b+4*c+3)*(2*b+c-1) := by
  let d := b-c
  have hd : 0 <= d*(4*d+1) := by
    by_cases h : 0 <= d
    · exact Int.mul_nonneg h (by omega)
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have he : (2*b+4*c+3)*(2*b+c-1)-18*b*c = 3*(b-1)+d*(4*d+1) := by
    dsimp [d]
    grind
  omega

theorem endpointBound (b c : Int) :
    18*b*(c-1) <= (2*b+4*c-4)*(2*b+c-1) := by
  have h : 0 <= (2*b-2*c+2)*(2*b-2*c+2) := by
    by_cases h : 0 <= 2*b-2*c+2
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have he : (2*b+4*c-4)*(2*b+c-1)-18*b*(c-1) = (2*b-2*c+2)*(2*b-2*c+2) := by grind
  omega

theorem largeCutoff (n : Int) (hn : 103 <= n) :
    17*(n+6) < 18*n ∧ 68*(n-1) < 18*(4*n-17) := by omega

def divs (n : Nat) : List Nat := (List.range' 1 n).filter (fun j => n%j=0)
def ceil (a j : Nat) : Nat := (a+j-1)/j

def componentLB (n b c : Nat) : Nat :=
  (divs n).foldl (fun best j =>
    if 2*j >= n then best else
      (divs n).foldl (fun low k =>
        if k>=n || Nat.gcd j k != 1 || j*k>n || (2*k=n && j != 1) then low
        else min low (if 2*k=n then n/2+2*b-1
                      else (2*ceil b j-1)*j+(ceil b k+ceil c k-1)*k)) best) (n+1)

def sLower (n b c : Nat) : Nat :=
  max (2*b+c-1) (min (b+2*c) (componentLB n b c))

def threshold (n b c s : Nat) : Bool :=
  17*b*c >= n*s || 68*b*(c-1) >= (4*n-17)*s

def sMax (n b c : Nat) : Nat := max (17*b*c/n) (68*b*(c-1)/(4*n-17))

def profiles : List (Nat × Nat × Nat × Nat × Nat) :=
  ((List.range' 3 100).filter fun n => Nat.gcd n 15015=1 && n%4 != 0).flatMap fun n =>
    (List.range' 1 n).flatMap fun c =>
      (List.range' 1 ((n+3-4*c)/2)).filterMap fun b =>
        let base := 2*b+c-1
        if !threshold n b c base then none else
          let s := sLower n b c
          if s+2*c-1<=n && threshold n b c s then some (n,b,c,s,sMax n b c) else none

theorem all_profiles : profiles = [
 (17,3,3,9,9),(17,4,3,10,12),(17,2,4,8,8),
 (19,4,3,10,10),(19,5,3,12,13),(23,5,4,13,14),
 (29,6,5,16,17),(31,6,5,16,16),(31,7,5,18,19),
 (34,8,5,20,20),(34,6,6,18,18),(37,7,6,19,19),
 (37,8,6,21,22),(38,8,6,21,21),(41,8,7,22,23),
 (43,8,7,22,22),(43,9,7,24,24),(47,9,8,25,26),
 (53,10,9,28,28),(59,11,10,31,31),(61,12,10,33,33),
 (67,13,11,36,36),(71,13,12,37,37),(73,14,12,39,39),
 (83,15,14,43,43)] := by decide

-- Literal prime interval checks.  The analytic coverage uses Vosper and
-- the zero difference-packing slack for the rows passed to this function.
def mask (xs : List Nat) : Nat := xs.foldl (fun m x => m ||| (1 <<< x)) 0

def sumMask (n : Nat) (A B : List Nat) : Nat :=
  A.foldl (fun m a => B.foldl (fun m b => m ||| (1 <<< ((a+b)%n))) m) 0

def countBits (n m : Nat) : Nat := ((List.range n).filter (m.testBit ·)).length

def ap (n u l : Nat) : List Nat := (List.range l).map (fun i => (u+i)%n)

def primeAPRows (n b c cap : Nat) : List (Nat × Nat) :=
  (List.range n).filterMap fun u =>
    let C := ap n 0 c
    let B := ap n u b
    let S := sumMask n (B++C) B
    let s := countBits n S
    if (mask B &&& mask C)=0 && (sumMask n C C &&& S)=0 && s<=cap then some (u,s) else none

theorem primeAPChecks :
  primeAPRows 17 4 3 12 = [(5,12),(11,12)] ∧
  primeAPRows 17 2 4 8 = [(7,8),(12,8)] ∧
  primeAPRows 19 5 3 13 = [] ∧
  primeAPRows 23 5 4 14 = [] ∧
  primeAPRows 29 6 5 17 = [] ∧
  primeAPRows 31 7 5 19 = [] ∧
  primeAPRows 37 8 6 22 = [] ∧
  primeAPRows 41 8 7 23 = [] ∧
  primeAPRows 47 9 8 26 = [] := by decide

def choose : List Nat → Nat → List (List Nat)
| _, 0 => [[]]
| [], _+1 => []
| x::xs, k+1 => (choose xs k).map (fun ys => x::ys) ++ choose xs (k+1)

def extra17 : List (List Nat) :=
  (choose (List.range 17) 3).filter fun B =>
    let C := [0,1,2]
    let S := sumMask 17 (B++C) B
    (mask B &&& mask C)=0 && (sumMask 17 C C &&& S)=0 && countBits 17 S<=9

theorem extra17_check : extra17 = [] := by decide

-- Lower bounds on both parity components in C2 x Cp, from Cauchy-Davenport.
def cd (p x y : Nat) : Nat := if x=0 || y=0 then 0 else min p (x+y-1)
def parityRows (p b c cap : Nat) : List (Nat × Nat) :=
  (List.range (b+1)).flatMap fun b0 =>
    (List.range (c+1)).filterMap fun c0 =>
      let b1 := b-b0
      let c1 := c-c0
      let a0 := b0+c0
      let a1 := b1+c1
      let d0 := max (cd p c0 c0) (cd p c1 c1)
      let d1 := cd p c0 c1
      let e0 := max (cd p c0 b0) (cd p c1 b1)
      let e1 := max (cd p c0 b1) (cd p c1 b0)
      let s0 := max (cd p a0 b0) (cd p a1 b1)
      let s1 := max (cd p a0 b1) (cd p a1 b0)
      if d0+2*e0<=p && d1+2*e1<=p && s0+d0<=p && s1+d1<=p &&
         s0+s1<=cap && e0+e1<=b+c-1 then some (b0,c0) else none

theorem parityChecks : parityRows 17 8 5 20 = [(4,2),(4,3)] ∧
    parityRows 17 6 6 18 = [(3,3)] ∧ parityRows 19 8 6 21 = [(4,3)] := by decide

-- Encode C2 x Cp using e*p+x.  Balanced rows: analytic critical-pair
-- reduction forces all four fibers to have a common AP difference.
def gAdd (p a b : Nat) : Nat := (((a/p+b/p)%2)*p)+(a%p+b%p)%p
def gSub (p a b : Nat) : Nat := (((a/p+2-b/p)%2)*p)+(a%p+p-b%p)%p

def gSumMask (p : Nat) (A B : List Nat) : Nat :=
  A.foldl (fun m a => B.foldl (fun m b => m ||| (1 <<< gAdd p a b)) m) 0

def gDiffMask (p : Nat) (A B : List Nat) : Nat :=
  A.foldl (fun m a => B.foldl (fun m b => m ||| (1 <<< gSub p a b)) m) 0

def fiberAP (p e u l : Nat) : List Nat := (ap p u l).map (e*p+·)

def balanced (p b c cap : Nat) : List (Nat × Nat × Nat) :=
  (List.range p).flatMap fun x => (List.range p).flatMap fun y =>
    ([((x+y)%p),((y+p-x)%p)]).filterMap fun z =>
      let C := fiberAP p 0 0 c ++ fiberAP p 1 x c
      let B := fiberAP p 0 y b ++ fiberAP p 1 z b
      let S := gSumMask p (B++C) B
      if (mask B &&& mask C)=0 && countBits (2*p) (gDiffMask p C B)=2*b+2*c-1 &&
         (gSumMask p C C &&& S)=0 && countBits (2*p) S<=cap then some (x,y,z) else none

theorem balanced17 : balanced 17 3 3 18 = [] := by decide
theorem balanced19 : balanced 19 4 3 21 = [] := by decide

#print axioms productBound
#print axioms endpointBound
#print axioms largeCutoff
#print axioms all_profiles
#print axioms primeAPChecks
#print axioms extra17_check
#print axioms parityChecks
#print axioms balanced17
#print axioms balanced19
end GohClique44
