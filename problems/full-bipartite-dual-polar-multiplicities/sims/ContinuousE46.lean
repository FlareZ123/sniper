import Std
namespace ContinuousE46
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- Exact sparse bivariate integer polynomial arithmetic. Variables are u=q-2,
-- v=5E-12. Scaling by 5^d clears denominators in every rank recurrence.
abbrev Monom := Nat × Nat × Int
abbrev Poly := List Monom

def insert : Monom → Poly → Poly
  | (i,j,c), [] => if c=0 then [] else [(i,j,c)]
  | (i,j,c), (k,l,d)::xs =>
    if c=0 then (k,l,d)::xs
    else if i=k ∧ j=l then if c+d=0 then xs else (i,j,c+d)::xs
    else if i<k ∨ (i=k ∧ j<l) then (i,j,c)::(k,l,d)::xs
    else (k,l,d)::insert (i,j,c) xs

def add (p q : Poly) : Poly := p.foldl (fun r m => insert m r) q
def neg (p : Poly) : Poly := p.map (fun (i,j,c) => (i,j,-c))
def sub (p q : Poly) : Poly := add p (neg q)
def mul (p q : Poly) : Poly :=
  p.foldl (fun r (i,j,c) => q.foldl (fun s (k,l,d) => insert (i+k,j+l,c*d) s) r) []
def const (c : Int) : Poly := if c=0 then [] else [(0,0,c)]
def power (p : Poly) : Nat → Poly
  | 0 => const 1
  | n+1 => mul p (power p n)
def deriv (p : Poly) : Poly := p.filterMap (fun (i,j,c) => if j=0 then none else some (i,j-1,(Int.ofNat j)*c))
def coeff (p : Poly) (i j : Nat) : Int := (p.filter (fun (k,l,_) => k=i && l=j)).foldl (fun s (_,_,c) => s+c) 0

def q : Poly := [(0,0,2),(1,0,1)]
def en : Poly := [(0,0,12),(0,1,1)]
def em : Poly := sub en (const 5)

def centerRankStep (d : Nat) (p h : List Poly) : List Poly :=
  let x := power q (d-1)
  let a := mul em x
  let b := if d≤1 then [] else mul (sub x (const 1)) (add (const 25) (mul (const 5) (mul en (power q (d-2)))))
  (List.range (2*d+1)).map fun i =>
    add (add (if i<p.length then mul (const 5) (p[i]?.getD []) else [])
      (if 0<i then mul a (p[i-1]?.getD []) else []))
      (add (if 1<i then mul (const 5) (p[i-2]?.getD []) else [])
           (if 1<i then mul b (h[i-2]?.getD []) else []))

def centerRank (d : Nat) : List Poly × List Poly :=
  (List.range d).foldl (fun (p,h) i => (centerRankStep (i+1) p h,p)) ([const 1],[])

def scalarRank (d : Nat) : Poly × Poly :=
  (List.range d).foldl (fun (p,h) i =>
    let x := power q i
    let a := mul em x
    let b := if i=0 then [] else mul (const 5) (mul en (mul (power q (i-1)) (sub x (const 1))))
    (add (mul a p) (mul b h),p)) (const 1,[])

def K (t : Nat) : Poly :=
  let f := (scalarRank (t-1)).1
  let m := (centerRank t).1[t]?.getD []
  sub (mul f (deriv m)) (mul (deriv f) m)

def check (t terms : Nat) (c : Int) : Bool :=
  let p:=K t
  p.length==terms && coeff p 0 0==c && p.all (fun (_,_,z) => z>0)

#eval [(3,(K 3).length,coeff (K 3) 0 0),(4,(K 4).length,coeff (K 4) 0 0),(5,(K 5).length,coeff (K 5) 0 0),(6,(K 6).length,coeff (K 6) 0 0)]
#eval [check 3 25 68431, check 4 70 33263538, check 5 153 2045520979656, check 6 286 63286181086049728]

-- The compiled exact polynomial evaluations above verify all 534 coefficient
-- signs and the constants after multiplying the derivative by 5^(2t-2).
-- The following arithmetic declarations are kernel checked; the polynomial
-- evaluations are deliberately not asserted as kernel theorems.

-- Unbounded interval and tail arithmetic (cross multiplied).
theorem tail_budget : 40604425697*200 < 191*43021419840 := by decide
theorem envelope_ratios : 4*36 < 3*49 ∧ 4*25 < 3*36 := by decide
-- A=5/12 > sqrt(2)-1; E0=1+sqrt(2)>12/5.
theorem algebraic_threshold : 2*144 < 17*17 ∧ 7*7 < 2*25 := by decide
-- Verify each rounded interval via exact rational arithmetic.
-- Rat is Lean's exact rational type; all comparisons are concrete.
def table : List (Int × Int × Int × Int) :=
  [(0,0,0,0),(500,1715,1000,1715),(577,1264,377,1264),
   (788,1214,775,1396),(860,1097,734,1178),(931,1062,882,1164),
   (959,1030,904,1077),(979,1018,955,1057)]
def G (r L : Rat) : Rat := (1+(5/12 : Rat)*r*(1-L))/(1-(5/12 : Rat)+(5/12 : Rat)*r)
def intervalCheck (j : Nat) : Bool :=
  let (rl,rh,ll,lh) := table[min (j-1) 7]?.getD (0,0,0,0)
  let (RL,RH,LL,LH) := table[min j 7]?.getD (0,0,0,0)
  let A : Rat := 5/12
  let rl : Rat := (rl : Rat)/1000
  let rh : Rat := (rh : Rat)/1000
  let ll : Rat := (ll : Rat)/1000
  let lh : Rat := (lh : Rat)/1000
  let lowR := (1-(1/2 : Rat)^j)/max 1 (1-A+A*rh)
  let highR := 1/min 1 (1-A+A*rl)
  let lowL := if j≥2 then max (min 1 (G rh lh)) ((1-A*A/(1-A)^2)/(1-A+A/(1-A))) else min 1 (G rh lh)
  let highL := max 1 (G rl ll)
  (RL : Rat)/1000 ≤ lowR && highR ≤ (RH : Rat)/1000 && (LL : Rat)/1000 ≤ lowL && highL ≤ (LH : Rat)/1000

#eval (List.range 8).all (fun i => intervalCheck (i+1))

-- Kernel checks of the exact rational cross-products for every table row.
theorem interval_1 : 1*2 ≤ 1*2 ∧ 12*200 ≤ 343*7 ∧ 1*1 ≤ 1*1 ∧ 12*200 ≤ 343*7 := by decide
theorem interval_2 : 577*623 ≤ 360*1000 ∧ 24*125 ≤ 158*19 ∧ 377*763 ≤ 288*1000 ∧ 24*125 ≤ 158*19 := by decide
theorem interval_3 : 197*222 ≤ 175*250 ∧ 800*500 ≤ 607*659 ∧ 31*13875 ≤ 10762*40 ∧ 2759471*250 ≤ 349*1977000 := by decide
theorem interval_4 : 43*1307 ≤ 1125*50 ∧ 600*1000 ≤ 1097*547 ∧ 367*326750 ≤ 239907*500 ∧ 25773*500 ≤ 589*21880 := by decide
theorem interval_5 : 931*2497 ≤ 2325*1000 ∧ 120*500 ≤ 531*113 ∧ 441*1248500 ≤ 1102367*500 ∧ 65719*250 ≤ 291*56500 := by decide
theorem interval_6 : 959*4924 ≤ 4725*1000 ∧ 800*100 ≤ 103*777 ∧ 113*307750 ≤ 278229*125 ∧ 33917*1000 ≤ 1077*31500 := by decide
theorem interval_7 : 979*648 ≤ 635*1000 ∧ 2400*500 ≤ 509*2359 ∧ 191*243000 ≤ 232069*200 ∧ 311508*1000 ≤ 1057*294875 := by decide
theorem interval_8 : 979*6448 ≤ 6375*1000 ∧ 800*500 ≤ 509*793 ∧ 191*403000 ≤ 390329*200 ∧ 162937*1000 ≤ 1057*158600 := by decide

#print axioms tail_budget
#print axioms envelope_ratios
#print axioms algebraic_threshold
#print axioms interval_1
#print axioms interval_2
#print axioms interval_3
#print axioms interval_4
#print axioms interval_5
#print axioms interval_6
#print axioms interval_7
#print axioms interval_8
end ContinuousE46
