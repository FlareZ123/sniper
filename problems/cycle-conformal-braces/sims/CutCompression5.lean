import Std
namespace CutCompression5
theorem hall_half (k c s : Nat) (h : k - 1 <= 2*c) (hc : c <= s) :
    k/2 <= s := by omega
theorem odd_gap (a b : Nat) (h : a+b=9) (ha : 4<=a) (hb : 4<=b) :
    (a=4 /\ b=5) \/ (a=5 /\ b=4) := by omega
theorem residual_matching_four (d : Nat) (hd : 10<=d) :
    3*(d-1) < 4*d-9 := by omega
theorem replacement_edge_count (d : Nat) (hd : 10<=d) :
    16 < 4*d-9 := by omega
theorem isolated_first_edges (p used : Nat) (h : used <= 4+p) (hp : p<=4) :
    5-p <= 9-used := by omega
theorem three_components (j1 j2 j3 : Nat)
    (h1 : 1<=j1) (h2 : 1<=j2) (h3 : 1<=j3) (h : j1+j2+j3=4) :
    j1=2 \/ j2=2 \/ j3=2 := by omega
theorem two_components (j1 j2 l1 l2 : Nat)
    (h1 : 1<=j1) (h2 : 1<=j2) (h : j1+j2=4)
    (ha : 2<=l1) (hb : 2<=l2)
    (hc : 2*j1-1<=l1) (hd : 2*j2-1<=l2) :
    (4<=l1 /\ 2<=l2) \/ (2<=l1 /\ 4<=l2) \/
      (j1=2 /\ j2=2 /\ l1=3 /\ l2=3) := by omega
theorem one_component (j l : Nat) (hj : j=4) (h : 2*j-1<=l) :
    4+1+2<=l := by omega
theorem five_paths_internal (l1 l2 l3 l4 l5 : Nat)
    (h1 : 1<=l1) (h2 : 1<=l2) (h3 : 1<=l3) (h4 : 1<=l4) (h5 : 1<=l5)
    (h : l1+l2+l3+l4+l5=9) :
    (l1-1)+(l2-1)+(l3-1)+(l4-1)+(l5-1)=4 := by omega
theorem odd_crossing_obstruction (c : Nat) (h : 9<=2*c) : 4<c := by omega
#print axioms hall_half
#print axioms odd_gap
#print axioms residual_matching_four
#print axioms replacement_edge_count
#print axioms isolated_first_edges
#print axioms three_components
#print axioms two_components
#print axioms one_component
#print axioms five_paths_internal
#print axioms odd_crossing_obstruction
end CutCompression5
