import Std
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace DFSFrontier48

def tri (p : Nat) := p*(p+1)/2

def F (p n : Nat) : Nat :=
  if p=0 then 0 else
    let q := (n-tri p)/p
    let t := (n-tri p)%p
    p*q*q+q*p*(p+1)+p*(p+1)*(2*p+1)/6+t*(2*q+2*p-t+2)

def cMin (p n : Nat) := (n-tri p)/p+1

def cMax (p n : Nat) := (n-tri p)/p+p+(if (n-tri p)%p=0 then 0 else 1)

-- All possible greedy allocations for five labels and one extra capacity
-- in the first label. j=1 has a=n-4; j>=2 has j-1 full capacities,
-- one partly filled label a, and k=5-j trailing singletons.
def fiveCapTest (n : Nat) : Bool :=
  decide (F 6 n ≤ n*(n-5)+10) &&
  (List.range 4).all fun i =>
    let j := i+2
    let k := 5-j
    (List.range (n-k-1-tri (j-1))).all fun x =>
      let a := x+1
      let m := n-k-a-1
      let b := max a (cMax (j-1) m+1)
      decide (F 6 n ≤ F (j-1) m+cMin (j-1) m+(a+k)*b+k*(k+1)/2)

theorem fiveCapFinite : (List.range 10).all (fun i => fiveCapTest (26+i)) = true := by decide

theorem sixIntoSevenFinite : (List.range 5).all (fun i => decide (F 7 (41+i)+4 ≤ F 6 (40+i))) = true := by decide

-- Moving a unit of excess from a later label to the first is beneficial.
theorem transferExtra (a b x y : Int) (hxy : x<y) :
    (a+1)*x+(b-1)*y < a*x+b*y := by grind

-- A canonical compression cannot increase squares plus the first label;
-- the latter increases by at most one, squares drop at least four.
theorem firstWeightedCompression (x y z : Int) (hxy : x+3≤y) (hz : z≤1) :
    (x+1)*(x+1)+(y-1)*(y-1)+z+3≤x*x+y*y := by grind

-- A DFS group of g rank classes has at most g-1 adjacent ancestors of
-- the first-class maximum-degree vertex. Counting non-neighbors gives
-- the capacity defect bound.
theorem groupCapacity (A b g q : Nat) (hg : 1≤g) (hq : q+1≤g) (hb : A≤b+q) :
    A≤b+(g-1) ∧ A-min A b≤g-1 := by omega

theorem addGroupCapacity (A b g A' b' g' : Nat)
    (h : A-min A b≤g-1) (h' : A'-min A' b'≤g'-1)
    (hg : 1≤g) (hg' : 1≤g') :
    (A-min A b)+(A'-min A' b')≤g+g'-2 := by omega

-- The rational analytic tail bounds below are cross-multiplied versions
-- of (N-k)^2/p - N^2/r >= U_r, or the fewer-label variance bound.
theorem fourIntoSix (n : Int) (hn : 26≤n) :
    12*28≤3*(n-2)*(n-2)-2*n*n := by
  have h := Int.mul_nonneg (a := n-26) (b := n+14) (by omega) (by omega)
  grind

theorem fiveIntoSixTail (n : Int) (hn : 36≤n) :
    30*28≤6*(n-1)*(n-1)-5*n*n := by
  have h := Int.mul_nonneg (a := n-36) (b := n+24) (by omega) (by omega)
  grind

theorem fiveIntoSeven (n : Int) (hn : 41≤n) :
    35*42≤7*(n-2)*(n-2)-5*n*n := by
  have h := Int.mul_nonneg (a := n-41) (b := 2*n+54) (by omega) (by omega)
  grind

theorem sixIntoSevenTail (n : Int) (hn : 46≤n) :
    2*n*n-28*n-49*49>8*49 := by
  have h := Int.mul_nonneg (a := n-46) (b := 2*n+64) (by omega) (by omega)
  grind

-- For n>2r, (n-r+p)^2/p is decreasing in p up to r.
-- This is the cross-multiplied comparison p<=q and n-r>=q.
theorem monotoneFewerParts (x p q : Int) (hp : 0<p) (hpq : p≤q) (hx : q≤x) :
    p*(x+q)*(x+q)≤q*(x+p)*(x+p) := by
  have hx0 : 0 ≤ x := by omega
  have hq0 : 0 ≤ q := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right (show p ≤ x by omega) hq0
  have h2 := Int.mul_le_mul_of_nonneg_left hx hx0
  have h4 : 0≤x*x-p*q := by omega
  have h5 := Int.mul_nonneg (a := q-p) (b := x*x-p*q) (by omega) h4
  grind

-- Critical surplus degree has at least two neighbors in the next part
-- and a 3-vertex plateau replaces one vertex of each of two parts.
theorem plateauNeighbors (a loss : Nat) (ha : 4≤a) (hl : loss≤2) : 2≤a-loss := by omega

theorem plateauLength (r i : Nat) (hi : 1≤i ∧ i<r) : (r-i-1)+3+(i-1)=r+1 := by omega

#print axioms fiveCapFinite
#print axioms sixIntoSevenFinite
#print axioms transferExtra
#print axioms firstWeightedCompression
#print axioms groupCapacity
#print axioms addGroupCapacity
#print axioms fourIntoSix
#print axioms fiveIntoSixTail
#print axioms fiveIntoSeven
#print axioms sixIntoSevenTail
#print axioms monotoneFewerParts
#print axioms plateauNeighbors
#print axioms plateauLength
end DFSFrontier48
