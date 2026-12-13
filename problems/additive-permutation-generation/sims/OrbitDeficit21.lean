import Std

namespace OrbitDeficit21

-- All arithmetic is over literal integers, not residues.
theorem shifted_new_edge (K x yprev ycur z : Int)
    (hx : x = K - ycur - yprev) (hz : z = ycur - K) :
    x + yprev + z = 0 := by omega
theorem shifted_original (K yprev y z x : Int)
    (hz : z = yprev - K) (hx : x + y + z = 0) :
    x = K - y - yprev := by omega
theorem initial_invariant (a b c B C A : Int)
    (hU : a+b+c=0) (hV : A+B+C=0) :
    b-C = -a-c-C ∧ A=(b-C)-B-b := by omega
theorem hole_balance (K a c C p q x : Int)
    (hK : K = -a-c-C) (hx : x=K-p-q) :
    a+x+p+q+c+C=0 := by omega

-- If one of the two A labels forms a literal triple, its complementary
-- triple is literal too; in particular a completion uses the anchor.
theorem complementary_triple (a x p q c C : Int)
    (hs : a+x+p+q+c+C=0) (he : x+p+c=0) : a+q+C=0 := by omega
theorem anchor_options (a c C p q b K : Int)
    (hb : b = -a-c) (hK : K=b-C) :
    (a+p+c=0 ∨ a+p+C=0 ∨ a+q+c=0 ∨ a+q+C=0) ↔
    (p=b ∨ p=c+K ∨ q=b ∨ q=c+K) := by omega
theorem predecessor_identity (a b c C K : Int)
    (hU : a+b+c=0) (hK : K=b-C) : c+K = -a-C := by omega

-- A two-cycle would duplicate the first-tag coordinate.
theorem no_two_cycle (K x1 x2 y1 y2 z1 z2 : Int)
    (hz1 : z1=y2-K) (hz2 : z2=y1-K)
    (h1 : x1+y1+z1=0) (h2 : x2+y2+z2=0) : x1=x2 := by omega

-- At a prescribed length t, each path component loses at most t+1
-- choices of start; this arithmetic is used after summing components.
theorem path_start_lower (p t : Nat) : p ≤ (p-(t+1))+(t+1) := by omega
theorem valid_starts (n good paths lost : Nat)
    (hgood : 4*good ≥ 3*n) (hlost : 4*lost ≤ n)
    (hpaths : paths+lost ≥ good) : 2*paths ≥ n := by omega

-- Connected embedding exponents add across components; an absolute
-- perfect-weight normalized bound follows when h+k < 4m.
theorem absolute_exponent (m h k saving : Int)
    (hs : h+k ≤ 4*m-saving) : 2*m+h+k ≤ 6*m-saving := by omega
theorem absolute_no_isolated (m h k saving : Int)
    (hk : 2*k ≤ m) (hh : 2*h ≤ 7*m-2*saving) :
    h+k ≤ 4*m-saving := by omega

#print axioms shifted_new_edge
#print axioms shifted_original
#print axioms initial_invariant
#print axioms hole_balance
#print axioms complementary_triple
#print axioms anchor_options
#print axioms predecessor_identity
#print axioms no_two_cycle
#print axioms path_start_lower
#print axioms valid_starts
#print axioms absolute_exponent
#print axioms absolute_no_isolated

end OrbitDeficit21
