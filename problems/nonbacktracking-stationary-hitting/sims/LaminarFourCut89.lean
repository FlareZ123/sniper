import Std
namespace LaminarFourCut89

-- Only arithmetic and finite-list checks, not a formal graph/electrical proof.
theorem overlap_count (q m L : Nat) (hm : m <= 3*q)
    (hL : 2 <= L) (h : 3*q-m+L <= q+4*L-6) :
    2*q+6 <= m+3*L := by omega

theorem singleton_long (q m : Nat) (hq : 2 <= q)
    (hm : m <= 3*q) (h : 3*q-m <= q-1) : 2*q+1 <= m := by omega

theorem rich_count (q m L R : Nat) (hm : m <= 3*q)
    (hL : 2 <= L) (h : 3*q-m+L <= q+2*L-3+R) :
    2*q+3 <= m+L+R := by omega

-- Exact scalar floors from the tridiagonal system, checked by substitution.
theorem r2 : (2 : Rat) * (1/4) = 1/2 ∧
    (3 : Rat)*(1/4)+1/4 = 1 := by decide +kernel

theorem r3 : (2 : Rat)*(2/7)+1/7 = 5/7 ∧
    (3 : Rat)*(2/7)+1/7 = 1 ∧
    (2 : Rat)*(2/7)+3*(1/7)=1 := by decide +kernel

theorem r4 : (2 : Rat)*(3/11+2/11)=10/11 ∧
    (3 : Rat)*(3/11)+2/11=1 ∧
    (3 : Rat)*(2/11)+3/11+2/11=1 := by decide +kernel

theorem unitCredit : (1 : Rat)/3 - (84/305+3/80)=299/14640 ∧
    (5 : Rat)/12 > 2/5 ∧ (10 : Rat)/21 > 2/5 := by decide +kernel

-- The trivalent-star subdivision gives q=6, M=9, L=3.
theorem old_count_counterexample : ¬ (2*6-9+2 : Nat) <= 3 := by decide

-- Vertices 0(center), 1,2,3 (subdivision), 4,5,6 (leaves).
def tree : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,4),(2,5),(3,6)]
def edges : List (Nat × Nat) := tree ++ tree ++ [(4,5),(5,6),(4,6)]
def cutSize (mask : Nat) : Nat :=
    (edges.filter (fun (u,v) => mask.testBit u != mask.testBit v)).length
def shores : List Nat := (List.range 64).filter (fun s => s != 0 && cutSize s == 4)
def noncross (x y : Nat) : Bool :=
    (x &&& y == 0) || (x &&& y == x) || (x &&& y == y)
set_option maxHeartbeats 0 in
theorem witness_min_cut : (List.range 64).all (fun s => s == 0 || 4 <= cutSize s) = true := by decide +kernel
set_option maxHeartbeats 0 in
theorem witness_laminar : shores.all (fun x => shores.all (noncross x)) = true := by decide +kernel

def a : Rat := 1/7
def A0 : Rat := 41/30
def E : Rat := 58947764767/353789681850
def alpha : Rat := 3/7
def sigma : Rat := 721/1920
def eps : Rat := 1/100
def k : Rat := 34829441/341941080
def bc : Rat := 43317091/2013968320
def charge : Rat := 61064290715671/2648686547794560
def U : Rat := alpha-sigma-eps

def W2 (x y : Rat) : Rat :=
    let T := 2+x+y
    2/(T*T)-(11/15+x*y)/T

def W3 (x : Rat) : Rat :=
    let T := 3+x+2*a
    (-2*a) + (((3+2*a)*(3+2*a)+2*a*a)/2-3*A0)/T+3/(T*T)

def leq (x y : Rat) : Bool := decide (x.num * (y.den : Int) <= y.num * (x.den : Int))
def pp (x : Rat) : Rat := if leq 0 x then x else 0

def B1 (x : Rat) : Rat :=
    let T := 2+x+a
    U+charge-W2 x a+E*a/T-pp (k/T-bc)

def B2 (x : Rat) : Rat := U-W2 x a+2*E*a/(2+x+a)

def oldBonus (h : Rat) : Rat := (43/200)*(h-a)
def crossingBonus : Rat := oldBonus (6/17) + 4307925102644411759117/92134732048977935116800

def floors : List (Rat × Rat) :=
    [(a,0), (6/41,oldBonus (6/41)), (3/19,oldBonus (3/19)),
     (2/11,oldBonus (2/11)), (3/13,oldBonus (3/13)), (6/17,oldBonus (6/17)),
     (1/2,B1 (1/2)), (3/5,crossingBonus),
     (5/7,B2 (5/7)), (10/11,B2 (10/11)), (10/9,B2 (10/9)),
     (38/29,B2 (38/29)), (71/47,B2 (71/47)), (65/38,B2 (65/38)),
     (235/123,B2 (235/123)), (420/199,U+a)]

-- Bool exact checks use kernel reduction, not native_decide.
def singleCheck (p : Rat × Rat) : Bool :=
    let (h,B) := p
    leq 0 B && leq B (h-a) && leq B (U+a) && leq B (B1 h) && leq B (W3 a-W3 h)

def pairCheck (p q : Rat × Rat) : Bool :=
    let (h,B) := p
    let (j,C) := q
    leq (W2 h j + B + C - 2*E*a/(2+h+j)) U

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalar_singles : floors.all singleCheck = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalar_pairs : floors.all (fun p => floors.all (pairCheck p)) = true := by decide +kernel

theorem old_bonus_preserved : B1 (1/2) > 1061/14000 ∧
    B2 (5/7)>crossingBonus ∧ B2 (10/11)>B2 (5/7) := by decide +kernel

theorem r3_bead_slack : eps < (1/2-1/3)/((1+a)*(1+a))-pp (k/(1+a)-3*bc) := by decide +kernel

#print axioms overlap_count
#print axioms singleton_long
#print axioms rich_count
#print axioms r2
#print axioms r3
#print axioms r4
#print axioms unitCredit
#print axioms old_count_counterexample
#print axioms witness_min_cut
#print axioms witness_laminar
#print axioms scalar_singles
#print axioms scalar_pairs
#print axioms old_bonus_preserved
#print axioms r3_bead_slack
end LaminarFourCut89
