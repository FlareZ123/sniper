import Std

namespace FourierDiagonal45

-- All modular quantities are literal integers, not truncated Nat differences.
def wt (b x r : Int) : Int := ((b-r-((x-2*r)%3))/3+1)%3

def cnt (lo hi r : Int) : Int := (((hi-r)/9)-((lo-r)/9))%3

def cell (lo hi b x r : Int) : Int := cnt lo hi r * wt b x r

def weighted (lo hi b x : Int) : Int :=
  if hi < lo then 0 else
    (cell lo hi b x 1 + cell lo hi b x 2 + cell lo hi b x 4 +
     cell lo hi b x 5 + cell lo hi b x 7 + cell lo hi b x 8)%3

def intervals (h a : Int) : List (Int × Int) :=
  if a=2 then [(0,h/2)] else [(0,h/5),(h/4,2*h/5),(h/2,3*h/5),(3*h/4,4*h/5)]
def carries (h a b x : Int) : Int :=
  ((intervals h a).map (fun (lo,hi) => weighted lo hi b x)).sum
def prefixCarries (h a b x : Int) : Int :=
  ((intervals h a).map (fun (lo,hi) => weighted lo (min hi b) b x)).sum

-- Exact filtered residue formula, modulo 3, for h divisible by 9.
def filteredFast (h q b a x : Int) : Int :=
  (q*(q+1)/2 * weighted 0 (h-1) b x + (q+1)*weighted 0 b b x -
     q*carries h a b x - prefixCarries h a b x)%3

def axisPart (b x r : Int) : Int :=
  let L := (b-r)/3
  let A := (b-r-((x-2*r)%3))/3+1
  (L+1)*A-L*(L+1)/2
def axis (q b x : Int) : Int :=
  if q=0 then 0 else (axisPart b x 1 + axisPart b x 2)%3

-- Direct (no interval compression) filtered count for the base scales 3,9.
def jChoices (k j : Nat) : Nat := if j≤k then (k-j)/3+1 else 0
def filterDirect (h k a x : Nat) : Nat :=
  ((List.range h).map (fun ell =>
    if ell%3=0 then 0 else
      let t := (a*ell)%h
      let u := ((h+1-a)*ell)%h
      if t+u>k then 0 else
        let j := (x+3-(2*ell)%3)%3
        ((List.range ((k-t-u)/h+1)).map (fun v => (v+1)*jChoices (k-t-u-h*v) j)).sum)).sum%3

def profiles (h x : Int) : List Int :=
  if x=0 then [0,1,2,3,(h-1)/2,h-4,h-3,h-2,h-1]
  else if x=1 then [0,1,(h-3)/2,(h-1)/2,h-3,h-2,h-1]
  else [0,1,2,(h-3)/2,h-5,h-4,h-3,h-2,h-1]

def liftSurvivors (h x : Int) : List Int :=
  ([0,1,2] : List Int).flatMap (fun q =>
    ((profiles h x).filter (fun b => filteredFast h q b 2 x == 0 && filteredFast h q b 5 x == 0)).map (fun b => q*h+b))
def terminalSurvivors (h x : Int) : List Int :=
  ([0,1] : List Int).flatMap (fun q =>
    ((profiles h x).filter (fun b =>
      decide (2≤q*h+b ∧ q*h+b≤(3*h-3)/2) &&
      filteredFast h q b 2 x == axis q b x && filteredFast h q b 5 x == axis q b x)).map (fun b => q*h+b))
def terminalExpected (x : Int) : List Int := if x=0 then [2,3] else if x=1 then [] else [2]

-- Endpoint counts and weight residues are unchanged by shifts of 27 and 9.
theorem cnt_shift (lo hi r a b : Int) : cnt (lo+27*a) (hi+27*b) r = cnt lo hi r := by
  unfold cnt
  omega
theorem wt_shift (b x r a : Int) : wt (b+9*a) x r = wt b x r := by
  unfold wt
  omega
theorem weighted_shift (lo hi b x i j k : Int)
    (horder : hi+27*j < lo+27*i ↔ hi < lo) :
    weighted (lo+27*i) (hi+27*j) (b+9*k) x = weighted lo hi b x := by
  simp only [weighted, horder, cell, cnt_shift, wt_shift]

theorem axisPart_shift (b x r a : Int) :
    axisPart (b+9*a) x r %3 = axisPart b x r %3 := by
  unfold axisPart
  dsimp only
  have hL : (b+9*a-r)/3=(b-r)/3+3*a := by omega
  have hA : (b+9*a-r-(x-2*r)%3)/3+1=(b-r-(x-2*r)%3)/3+1+3*a := by omega
  rw [hL,hA]
  -- Multiply by two to avoid any nonlinear division step.
  generalize (b-r)/3 = L
  generalize (b-r-(x-2*r)%3)/3+1 = A
  have even (z : Int) : (z*(z+1))%2=0 := by
    have hz : z%2=0 ∨ z%2=1 := by omega
    rcases hz with hz|hz <;> simp [Int.mul_emod, Int.add_emod, hz]
  have h0 : 2*(L*(L+1)/2)=L*(L+1) := by have := even L; omega
  have h1 : 2*((L+3*a)*(L+3*a+1)/2)=(L+3*a)*(L+3*a+1) := by have := even (L+3*a); omega
  have heq : 2*((L+3*a+1)*(A+3*a)-(L+3*a)*(L+3*a+1)/2 - ((L+1)*A-L*(L+1)/2)) =
      3*(2*a*A+2*a*(L+1)+6*a*a-a*(2*L+3*a+1)) := by
    grind
  have hmod : 2*((L+3*a+1)*(A+3*a)-(L+3*a)*(L+3*a+1)/2 - ((L+1)*A-L*(L+1)/2)) %3=0 := by omega
  omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem base_inner : ∀ x : Fin 3,
    (((List.range 27).filter (fun k => filterDirect 3 k 2 x.val == 0 &&
        filterDirect 9 k 2 x.val == 0 && filterDirect 9 k 5 x.val == 0)).map Int.ofNat)
      = profiles 27 (Int.ofNat x.val) := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem base_terminal_9 : ∀ x : Fin 3,
    (([2,3] : List Nat).filter (fun k => filterDirect 3 k 2 x.val == 0)) =
    (if x.val=0 then [2,3] else if x.val=1 then [] else [2]) := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem base_terminal_27 : ∀ x : Fin 3,
    (((List.range 12).filter (fun k => decide (2≤k) && filterDirect 3 k 2 x.val == 0 &&
       Int.ofNat (filterDirect 9 k 2 x.val) == axis (Int.ofNat (k/9)) (Int.ofNat (k%9)) (Int.ofNat x.val) &&
       Int.ofNat (filterDirect 9 k 5 x.val) == axis (Int.ofNat (k/9)) (Int.ofNat (k%9)) (Int.ofNat x.val))).map Int.ofNat)
        = (if x.val=0 then [2,3] else if x.val=1 then [11] else [2]) := by decide +kernel

-- The four h representatives cover all powers 3^j, j≥3, modulo 540.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_lift_tables : ∀ i : Fin 4, ∀ x : Fin 3,
    let h : Int := ([27,81,243,729] : List Int)[i.val]!
    liftSurvivors h (Int.ofNat x.val) = profiles (3*h) (Int.ofNat x.val) := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem all_terminal_tables : ∀ i : Fin 4, ∀ x : Fin 3,
    let h : Int := ([27,81,243,729] : List Int)[i.val]!
    terminalSurvivors h (Int.ofNat x.val) = terminalExpected (Int.ofNat x.val) := by decide +kernel

-- Literal block-count DP for C27, deletion {0,1}.
def dpStep (n y : Nat) (d : Array (Array Nat)) : Array (Array Nat) :=
  (List.range d.size).toArray.map (fun k =>
    (List.range n).toArray.map (fun x =>
      d[k]![x]! + if k=0 then 0 else d[k-1]![(x+n-y)%n]!))
def blockRow27 : Array Nat :=
  let d := (List.range 12).toArray.map (fun k => (List.range 27).toArray.map (fun x => if k=0 && x=0 then 1 else 0))
  ((List.range 25).foldl (fun z i => dpStep 27 (i+2) z) d)[11]!

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exceptional_27 : ((List.range 9).map (fun i => blockRow27[3*i+1]!%60)) = [29,28,28,29,29,29,30,29,29] := by decide +kernel

#print axioms cnt_shift
#print axioms wt_shift
#print axioms weighted_shift
#print axioms axisPart_shift
#print axioms base_inner
#print axioms base_terminal_9
#print axioms base_terminal_27
#print axioms all_lift_tables
#print axioms all_terminal_tables
#print axioms exceptional_27

end FourierDiagonal45
