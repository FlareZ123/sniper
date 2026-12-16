import Lean

namespace OddStarGapStrong9

-- Arithmetic underpinning the weighted-independent-set induction.
-- On deletion of a closed neighborhood of size d+1, the potential 14n-e
-- decreases by 14(d+1)-r, where r is the number of deleted edges.
theorem deletion_low (d o r : Int) (hd : 0 ≤ d) (hd' : d ≤ 1)
    (ho : 0 ≤ o) (hr : d ≤ r) :
    14*(d+1)-r ≤ 10*(3+o) := by omega

theorem deletion_two (o r : Int) (ho : 1 ≤ o) (hr : 2 ≤ r) :
    42-r ≤ 10*(3+o) := by omega

theorem deletion_three (r : Int) (hr : 6 ≤ r) : 56-r ≤ 10*(3+2) := by omega

-- With all degree-two vertices sinks, their set is independent. A
-- degree-three vertex has three neighbors; s of them are degree two.
-- The internal-edge bounds for s=0,1,2,3 are respectively 3,2,1,0.
-- The s=2 bound uses the orientation obstruction: the other neighbor
-- cannot be adjacent to both sinks, since the center and that neighbor
-- would both exhaust their two outgoing slots on the same sinks.
theorem touched_six (s ds en : Int) (hs : 0 ≤ s) (hs' : s ≤ 3)
    (hds : 9-s ≤ ds) (he : en ≤ 3-s) : 6 ≤ ds-en := by omega

-- If all degree-two vertices are sinks and all degree-three vertices
-- have outdegree at most one, the two expressions for the total
-- outgoing deficit force both classes to be empty.
theorem no_small_classes (n2 n3 K : Int) (hn2 : 0 ≤ n2) (hn3 : 0 ≤ n3)
    (h1 : 2*n2+n3 ≤ K) (h2 : 2*K ≤ 2*n2+n3) :
    n2 = 0 ∧ n3 = 0 := by omega

-- The Brooks-coloring terminal case: 4-regular, all weights five.
theorem regular_terminal (q a : Int) (hq : 0 ≤ q) (ha : q ≤ 4*a) :
    14*q-2*q ≤ 10*(5*a) := by omega

-- If W is the guaranteed weighted independent-set weight, extending
-- it with representatives of every unblocked K5 bounds W by 5l.
-- The internal edges satisfy e <= 2q-Z, and q+k=5l.
theorem sharp_local (q z k l e W : Int)
    (h1 : 14*q-e ≤ 10*W) (h2 : W ≤ 5*l)
    (h3 : e ≤ 2*q-z) (h4 : q+k = 5*l) :
    2*q+z ≤ 10*k := by omega

-- The global count: U <= K unsaturated vertices; R residual charges;
-- S clean saturated vertices charged at least two unmatched slots.
theorem global_gap (n u r s Q Z K m D : Int)
    (hn : n = u+r+s) (hu : u ≤ K) (hr : r ≤ Q)
    (hs : 2*s ≤ Z) (hl : 2*Q+Z ≤ 10*K)
    (hk : K = D-2*m) : 12*m ≤ 6*D-n := by omega

#print axioms deletion_low
#print axioms deletion_two
#print axioms deletion_three
#print axioms touched_six
#print axioms no_small_classes
#print axioms regular_terminal
#print axioms sharp_local
#print axioms global_gap
end OddStarGapStrong9
