import Std

namespace TriangleColumn110

-- Local arithmetic used in the analytic row/column and diagonal counts.
theorem columnMin (u d : Nat) (h : 3*u + d <= 14) : u <= 4 := by omega
theorem fourUnblocked (d : Nat) (h : 3*4 + d <= 14) : d <= 2 := by omega
theorem weightedRow (r a d : Nat) (hr : r+d=9) (h : 4*(r+a)<=42) : a <= 1+d := by omega
theorem activeColumnExcess (k0 k1 k2 d : Nat)
    (h0 : 2<=k0) (h1 : 2<=k1) (h2 : 2<=k2)
    (h : k0+k1+k2<=6+d) : k0+k1+k2-6<=d := by omega
theorem sixSaturated (a b c d e f : Nat)
    (ha : a<=1) (hb : b<=1) (hc : c<=1) (hd : d<=1) (he : e<=1) (hf : f<=1)
    (hs : 6<=a+b+c+d+e+f) : a=1 /\ b=1 /\ c=1 /\ d=1 /\ e=1 /\ f=1 := by omega
theorem threeSaturated (a b c : Nat) (ha : 2<=a) (hb : 2<=b) (hc : 2<=c)
    (hs : a+b+c<=6) : a=2 /\ b=2 /\ c=2 := by omega
theorem diagonalOverlap (k l overlap : Nat) (h : 6+overlap<=2+k+l) : overlap<=k+l-4 := by omega
theorem disjointTwo (overlap : Nat) (h : 6+overlap<=2+2+2) : overlap=0 := by omega
theorem diagonalForced (d a b u : Nat) (ha : a+b<=2+d)
    (hu : 3<=a+b+u) (hd : d<=u) : 1<=u := by omega
theorem notComplement (a b : Nat) (ha : a<=1) (hb : b<=1) : a+b<3 := by omega

-- Explicit legal two-site prefix on nine colours. Entries 9 mark unused views.
def endpoint : List (List Nat) :=
  [[9,3,4,7,8,8,5,2,5], [5,9,6,7,5,8,4,3,5], [7,7,9,4,5,1,8,0,6]]
def inner : List (List Nat) :=
  [[9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 3, 3, 4, 3, 4, 3, 3, 2, 9, 3, 6, 4, 5, 4, 1, 3, 5, 9, 5, 6, 4, 5, 4, 5, 5, 5, 9, 5, 7, 1, 5, 1, 5, 5, 5, 9, 2, 1, 1, 3, 1, 2, 2, 1, 9, 3, 7, 4, 5, 4, 5, 5, 5, 9, 5, 6, 4, 5, 4, 5, 5, 5, 9, 2, 6, 6, 6, 6, 2, 2, 6], [3, 9, 3, 6, 6, 6, 3, 3, 4, 9, 9, 9, 9, 9, 9, 9, 9, 9, 3, 9, 8, 6, 6, 6, 5, 5, 6, 2, 9, 8, 6, 6, 6, 2, 2, 6, 7, 9, 8, 7, 7, 7, 7, 3, 7, 3, 9, 7, 7, 7, 7, 7, 3, 7, 3, 9, 8, 7, 7, 7, 7, 3, 7, 2, 9, 8, 6, 6, 6, 2, 2, 6, 3, 9, 7, 7, 7, 7, 7, 3, 7], [8, 3, 9, 8, 8, 8, 8, 8, 6, 3, 8, 9, 8, 8, 8, 8, 8, 4, 9, 9, 9, 9, 9, 9, 9, 9, 9, 8, 8, 9, 8, 8, 8, 8, 8, 4, 8, 8, 9, 8, 8, 8, 8, 8, 0, 7, 3, 9, 6, 6, 6, 3, 3, 6, 7, 5, 9, 1, 3, 1, 3, 3, 4, 8, 8, 9, 8, 8, 8, 8, 8, 4, 7, 3, 9, 1, 3, 1, 3, 3, 4]]
def lookup (r : List (List Nat)) (h i : Nat) : Nat := ((r[h]?).getD [])[i]?.getD 9
def F (h b : Nat) : Nat := lookup endpoint h b
def G (h a c : Nat) : Nat := lookup inner h (9*a+c)
def palette : List Nat := List.range 9
def hubs : List Nat := List.range 3
def edges : List (Nat × Nat) := [(0,1),(0,2),(1,2)]
def domain (e : Nat × Nat) : List Nat := palette.filter (fun x => x != e.1 && x != e.2)
def blocked (e : Nat × Nat) (c b : Nat) : Bool :=
  b != c && (domain e).contains b && (domain e).contains c &&
  (domain e).all (fun a => a == b || F e.1 b == a || F e.2 b == a ||
                                    G e.1 a c == b || G e.2 a c == b)
def rowCount (e : Nat × Nat) (c : Nat) : Nat := ((domain e).filter (blocked e c)).length
def columnCount (e : Nat × Nat) (b : Nat) : Nat := ((domain e).filter (fun c => blocked e c b)).length
def prefixScore : Nat := (edges.map (fun e => ((domain e).map
    (fun c => rowCount e c * (if c<3 then 2 else 1))).sum)).sum
def legal : Bool := hubs.all (fun h =>
  palette.all (fun b => h==b || (F h b<9 && F h b != h && F h b != b)) &&
  palette.all (fun a => palette.all (fun c => h==a || h==c ||
    (G h a c<9 && G h a c != h && G h a c != a && G h a c != c))))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 5000000 in
theorem prefixLegal : legal = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 5000000 in
theorem prefix70 : prefixScore = 70 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 5000000 in
theorem prefixRows : edges.all (fun e => (domain e).all (fun c => rowCount e c <= 3)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 5000000 in
theorem prefixNotExtensible : columnCount (0,2) 6 = 0 := by decide
#print axioms columnMin
#print axioms fourUnblocked
#print axioms weightedRow
#print axioms activeColumnExcess
#print axioms sixSaturated
#print axioms threeSaturated
#print axioms diagonalOverlap
#print axioms disjointTwo
#print axioms diagonalForced
#print axioms notComplement
#print axioms prefixLegal
#print axioms prefix70
#print axioms prefixRows
#print axioms prefixNotExtensible
end TriangleColumn110
