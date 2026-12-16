import Std

namespace SingleCoreShell96

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
set_option synthInstance.maxSize 10000

-- A cap of a regular parent controls its inner support deficit.
theorem cap_bound (n d c M W : Int)
    (hn : 0 < n) (hd : 0 <= d) (hcap : 2*n*d + d*d <= c*M)
    (hceil : c*M <= n*W) : d <= W := by
  have h0 := Int.mul_nonneg hd hd
  have h1 := Int.mul_nonneg (show 0 <= n by omega) hd
  by_cases h : d<=W
  · exact h
  · have hh : W < d := by omega
    have h2 := Int.mul_lt_mul_of_pos_left hh hn
    grind

-- Every off-side support is below the inner support at the midpoint.
-- Twice the support of a midpoint is the sum of endpoint supports.
theorem strict_midpoint (n W d a b : Int)
    (hW : 0 < W) (hd : d <= W) (ha : a <= n) (hb : b <= n-4*W) :
    a+b < 2*(n-d) := by omega

-- Equal lattice layer counts when the sum of two near-equal tile areas
-- is compared with twice a singleton-band area.
theorem double_gap (n d w K K0 D E : Int)
    (hn : 0 < n) (hKlo : 2*n*d-E <= K) (hKhi : K <= 2*n*d+E)
    (h0lo : 2*n*w-E <= K0) (h0hi : K0 <= 2*n*w+E)
    (h1 : K <= 2*K0+2*D) (h2 : 2*K0 <= K+2*D)
    (hgate : 2*D+3*E < 2*n) : d=2*w := by
  by_cases he : d=2*w
  · exact he
  · by_cases h : d<2*w
    · have hp := Int.mul_le_mul_of_nonneg_left (show d+1<=2*w by omega) (show 0<=2*n by omega)
      grind
    · have hp := Int.mul_le_mul_of_nonneg_left (show 2*w+1<=d by omega) (show 0<=2*n by omega)
      grind

-- Total flat-side splitting uses distinct interior acutes.  Here q-s
-- is the boundary split count and v is the inner split count.
theorem split_slack (q s v a c delta : Nat)
    (hs : s<=q) (hacute : q-s+v<=q)
    (hledger : 2*a+2*c+s+v=2*delta) :
    v<=s ∧ v+a+c<=delta := by omega

-- N counts nonsingleton assigned bands; t counts full inner-pentagon
-- neighbor sides; g counts split inner sides; f counts anchored followers.
-- One unmatched boundary transition must exist for a regular parent;
-- its acute is distinct from the follower and inner-flat acute witnesses.
theorem regular_small_core (N t g f q v : Nat)
    (hN : 3<=N) (hq : q<=2) (hcover : N<=t+g+f)
    (hinj : t+g<=q) (hf : f+v+1<=q) (hg : g<=v) :
    q=2 ∧ N=3 ∧ t=2 ∧ f=1 ∧ v=0 ∧ g=0 := by omega

-- Six cyclic labels: 0=singleton, 1=interior neighbor, 2=anchored follower.
-- These finite propositions are reduced by the kernel's ordinary decide.
def countLabel (l : Fin 3) (a b c d e f : Fin 3) : Nat :=
  (if a=l then 1 else 0)+(if b=l then 1 else 0)+
  (if c=l then 1 else 0)+(if d=l then 1 else 0)+
  (if e=l then 1 else 0)+(if f=l then 1 else 0)

abbrev noSS (a b c d e f : Fin 3) : Prop :=
  ¬(a=0 ∧ b=0) ∧ ¬(b=0 ∧ c=0) ∧ ¬(c=0 ∧ d=0) ∧
  ¬(d=0 ∧ e=0) ∧ ¬(e=0 ∧ f=0) ∧ ¬(f=0 ∧ a=0)

abbrev followI (a b c d e f : Fin 3) : Prop :=
  (a=2 → f=1) ∧ (b=2 → a=1) ∧ (c=2 → b=1) ∧
  (d=2 → c=1) ∧ (e=2 → d=1) ∧ (f=2 → e=1)

def iEdges (a b c d e f : Fin 3) : Nat :=
  (if a=1 ∧ b=1 then 1 else 0)+(if b=1 ∧ c=1 then 1 else 0)+
  (if c=1 ∧ d=1 then 1 else 0)+(if d=1 ∧ e=1 then 1 else 0)+
  (if e=1 ∧ f=1 then 1 else 0)+(if f=1 ∧ a=1 then 1 else 0)

-- If exactly three bands are singletons and adjacent singletons are
-- forbidden, then the nonsingletons are also pairwise nonadjacent.
theorem three_alternate : ∀ a b c d e f : Fin 3,
    noSS a b c d e f → countLabel 0 a b c d e f=3 →
    (a=0 ∨ b=0) ∧ (b=0 ∨ c=0) ∧ (c=0 ∨ d=0) ∧
    (d=0 ∨ e=0) ∧ (e=0 ∨ f=0) ∧ (f=0 ∨ a=0) := by
  decide

-- In a four-vertex diamond core with hexagon degree three, the three
-- interior pentagons need at least two adjacencies along the side cycle.
theorem diamond_degree_three : ∀ a b c d e f : Fin 3,
    noSS a b c d e f → followI a b c d e f →
    countLabel 1 a b c d e f=3 → countLabel 2 a b c d e f<=1 →
    2<=iEdges a b c d e f → False := by
  decide

-- Hexagon degree two in the diamond requires the two inner neighbors
-- adjacent to one another; no such cyclic arrangement is admissible.
theorem diamond_degree_two : ∀ a b c d e f : Fin 3,
    noSS a b c d e f → followI a b c d e f →
    countLabel 1 a b c d e f=2 → 1<=iEdges a b c d e f → False := by
  decide

end SingleCoreShell96
#print axioms SingleCoreShell96.cap_bound
#print axioms SingleCoreShell96.strict_midpoint
#print axioms SingleCoreShell96.double_gap
#print axioms SingleCoreShell96.split_slack
#print axioms SingleCoreShell96.regular_small_core
#print axioms SingleCoreShell96.three_alternate
#print axioms SingleCoreShell96.diamond_degree_three
#print axioms SingleCoreShell96.diamond_degree_two
