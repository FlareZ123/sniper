# General two-pole sumsets and the exact even degree-two collar

Agent35, 2026-12-15, #5768. Author-level analytic extension of [the thick-parallel reservoir theorem](high-high-parallel-reservoir-agent35.md). Both the general sumset theorem and collar response below are exact in the stated middle sectors. They do not assume or establish unrestricted SP closure.

## 1. Sharp thin/thick multiplicity lemma

Use the notation of the preceding theorem, with two-pole component baseline

    B(d,e,g) = (I(d) x I(e)) intersect { x+y=g mod 2 },
    I(d) = {floor(d/2)+j mod 4 : 0<=j<=d}.

Here d,e>=1 and g is the parity charge for the selected common-phase row (or the independently phased genuine-disconnected row). We call a component thin when d=e=1, nonthin otherwise. The following holds for any such sets, without any graph hypothesis. All sums take place in G=(Z/4)^2; fixed physical carries just translate the sum. Translate each set to the even-sum subgroup H of G, which has order 8 and is isomorphic to Z/4 x Z/2.

**Theorem 1.**
* The sum of any three B-sets, at least one of which is nonthin, contains at least seven of the eight columns of its sum-parity coset.
* The sum of any four B-sets, at least one of which is nonthin, is the full coset. Any further nonempty summands preserve saturation.
* With only thin components, put a=#charge-0 and b=#charge-1. Up to translation the exact sum is
  { i g + j h : 0<=i<=a, 0<=j<=b }, where g=(1,1), h=(1,-1).
  In particular one charge type alone saturates only its order-four cyclic coset once its count is >=3. With both types present, the sum is full if max(a,b)>=3, has exactly seven columns when a=b=2, and has exactly six when {a,b}={1,2}. Thus five mixed-charge thin components always saturate.

These thresholds for baseline sets are sharp: three copies of B(1,2,0) have seven columns, two copies have five, and four thin components of charges 0,0,1,1 have seven. Arbitrarily many same-charge thin components need not fill the eight-column coset.

### Proof

A thin set is a translate of {0,g} or {0,h}, respectively. The exact formula in the third assertion follows directly. Both g,h have order 4 and their cyclic subgroups are distinct of index 2 in H. Three identical thin factors fill a cyclic coset, and adding one factor of the other type fills H. For a=b=2, the nine pairs (i,j) with i,j in {0,1,2} map onto seven points: the kernel of (i,j)->ig+jh from (Z/4)^2 is exactly {(0,0),(2,2)}; precisely two pairs of points in the 3-by-3 box are identified. For a=1,b=2 (or vice versa) all six points are distinct.

Every nonthin B contains a translate T={0,a_0,b_0} with a_0 of order 4, b_0 of order 2, b_0 not in <a_0>. Indeed choose two columns of the same coordinate parities differing by 2 in a nonthin coordinate (possible with the odd parity even at degree 2); then choose a column with both coordinate parities reversed. Thus b_0=(2,0) or (0,2), while a_0 is one of g,-g,h,-h. In particular every nonthin set has at least three points and its differences generate H. In T the only nonzero translation with an intersection of size >=2 with T is b_0: its difference multiset contains b_0 twice and the four distinct order-four differences a_0,-a_0,a_0-b_0,b_0-a_0 once each.

First, the sum of two nonthin sets has at least five points. This is trivial if one size is >=5. If one size is 4 and the sum has size 4, all its translates by the other set coincide, so it is invariant under the other's generating differences, an impossibility for a proper subset of H. Otherwise both sets are triples of the form just described. If the sum has size <=4, any two of the three distinct translates of the second triple intersect in >=2 points, forcing their translation difference to be its one b_0. Three distinct translation vectors cannot all have the same pairwise difference b_0. Hence size >=5.

For three nonthin sets, let A be the sum of the first two, |A|>=5. If |A|>=6, adding the third set of size >=3 fills H by |A|+|B|>8. If |A|=5, its complement has three points. Two distinct missing sum points z,z' would imply z-B and z'-B both lie in that complement, so |B|=3 and both equal it. This gives a nonzero translation stabilizing a three-point set in a group of order 8, impossible. Thus at most one missing point.

For two nonthin sets and a thin set {0,u}, where u=g or h, their sum A has >=5 points and has >=2 points in each coset of <u>. To see the latter, each nonthin set meets both cosets because its differences generate H; one has >=2 points in at least one coset, and adding a point in either coset of the other transfers those two points to either desired coset. Within each coset a nonempty proper subset grows by at least one on union with its translate by the cyclic generator u. If |A|=5 both coset pieces are proper; if |A|=6 at least one is proper; if |A|>=7 nothing further is needed. So A+{0,u} has >=7 points.

For one nonthin set and two thins of the same type, the thin sum is three points in an order-four cyclic coset. The nonthin set meets both cosets, with >=2 points in one. By pigeonhole the latter piece plus the three points fills that coset and the other piece gives >=3, hence >=7.

For one nonthin and two thins of different types, translate their thin sum to A={0,g,h,g+h}. It suffices to add its nonthin triple T. If b_0=(2,0), A union (A+b_0) contains six points, missing (0,2),(2,2). For any a_0 of order four, at least one of g+a_0,h+a_0 is one of those missing points: for a_0=g or h one is (2,2), for a_0=-g or -h one is (0,2). If b_0=(0,2), the union misses (3,1),(3,3). One of a_0 and g+h+a_0 is among these, because they differ by (2,0). Thus A+T has >=7 points in either case.

This exhausts triples with a nonthin factor. For four factors choose a triple containing one; its size >=7 plus the fourth's size >=2 exceeds 8, so the sum fills the coset. This proves all assertions. For sharpness the triple B(1,2,0) is {(0,2),(1,1),(1,3)}. Translate it by (0,2) to {0,(1,1),(1,3)}={0,g,h}. Its two-fold sum has six formal pairs, but 2g=2h, giving five distinct points; its three-fold sum has seven (e.g. direct counts i+j<=3 in the same kernel calculation). QED.

## 2. Full-row compression and new separator cases

Retain the arbitrary full response row A_i of each factor, known to contain its baseline B_i. Write P_i for the set of attainable sum parities of A_i, including the baseline. As in the preceding theorem, for any attainable total sum parity we may replace pairs of opposite-to-baseline choices by their baseline, leaving at most one reservoir in an opposite parity. If the remaining baselines saturate their coset, adding arbitrary single columns of the other factors proves exact full-row compression to the parity flags P_i. In particular any of the following **sufficient** conditions applies:

(i) at least five baseline components, at least two nonthin;
(ii) at least six baseline components, at least one nonthin, and the thin components include both charge types;
(iii) at least six thin baseline components with at least two of each charge type.

For (i), after dropping at most one factor there remain at least four, including a nonthin. For (ii), if the nonthin factor is dropped and none remains, the surviving at least five thins have mixed charges; otherwise apply Theorem 1 with a nonthin. For (iii), at least five mixed thins survive. Extra arbitrary factors need not have baseline, as long as their rows are nonempty; an empty row makes the whole join empty. These rules strictly extend the four-high-high quotient and apply in its same rowwise domain. They do not classify all possible smaller full-row quotients.

The odd-branch separator-repair argument of [Theorem B](high-high-parallel-reservoir-agent35.md) needs only two candidate contribution pairs with the correct parity and differing in both coordinate parities, and a reserved baseline sum missing at most one column of its coset. Its same proof therefore works with **three other physically two-ended components, at least one nonthin**, or **four other thin components with mixed charges**. Larger numbers preserve this condition; for mixed thins the phase may be chosen so that the charges mix. This is new compared to the two high-high or one thicker-both-ended conditions: e.g. reservoirs of degrees (1,1),(1,1),(1,2) suffice. A component thin at one pole but not the other is a nonthin component here. All internal structures and both ambient parities are allowed, as in the original lemma.

## 3. Exact common-interior-phase response of an even degree-two collar

This resolves a distinct bottleneck: a single connected high-high component itself, including rows with incompatible pole phases.

Suppose ambient parity pi=0. Let C be a connected physical interior incident only to two poles s,t, |C|>=3. Assume **every genuine neighbor of either pole in C has physical nonloop degree exactly 2**. There is no bound on their number, on the internal core degrees, or on nesting. Genuine edges are simple, the passive matching is normalized. Such a boundary neighbor has exactly one genuine pole edge and one other physical edge to the interior: if both edges led to poles (or a doubled pair to one pole), it would be an isolated interior vertex, impossible by connectedness and |C|>=3. It cannot be adjacent to both poles. The boundary neighbors are distinct leaves of the interior physical graph, no two adjacent (otherwise C consists of those two). Removing them leaves a nonempty connected physical core K. A passive crossing edge from a pole, if present, meets K, not one of these leaves.

Prescribe a common interior phase h: every v in C must have low bit c_v+h. Fix arbitrary terminal targets r_s,r_t (they need not be common-phase targets). For a pole p with color c_p and target r_p, define an allowed bit set A_v(r_p,h) for each of its genuine boundary neighbors v:
* If r_p mod 2=c_p+h, the genuine comparison separates in low bits. Set A_v={0,1}, since for either pole bit the other incident bit can realize the prescribed low.
* Otherwise the target and neighbor have the same low, so their residues must differ by 2. Define
      A_v = { z in {0,1} : exists z' in {0,1}, L in L_v,
                                      1+L+z+z'=r_p+2 mod 4 },
  where L_v is the loop-shift set {0}, {2}, or {1,3}. The last includes mixed loops, whose actual sign parity is fixed. This enforces the prescribed neighbor low automatically.

Any passive pole-to-core crossing incidence has A={0,1}. If any A is empty, the selected row/phase has no response. Otherwise, at pole p let j_p be the number of forced-one incidence sets and f_p the number of free sets {0,1}; d_p counts all its crossing incidences. Set

    J_p(r_p,h) = { floor(d_p/2)+j_p+i mod 4 : 0<=i<=f_p }.

**Theorem 2 (exact collar sector).** The complete response under the one prescribed interior phase h, for any row (r_s,r_t), is exactly

    { (x,y) in J_s(r_s,h) x J_t(r_t,h) : x+y=gamma(h) mod 2 },

with gamma from (2) of the thick-parallel proof, using the original total interior charge, not only the core. It is empty if an A_v is empty. This remains exact even for incompatible pole phases. The union over h is a guaranteed subresponse of the full fragment; it is not asserted to contain all assignments with nonconstant interior phases.

**Proof.** Necessity follows from the individual neighbor constraints and the sum of all interior low equations, exactly as in the earlier parity identity. For sufficiency choose independently the allowed incidence bits at each pole to realize the two desired partial residues; the interval formulas make this possible. At each boundary leaf the definition of its A set gives a compatible private-loop shift and the other bit. The edges of different leaves are disjoint, and the signed partner of each chosen internal bit is fixed. Thus all leaf lows and their genuine comparisons to poles are correct. Passive crossing edges fix their interior partner bits. Every remaining vertex is in K. All internal genuine comparisons, including those to the leaves, separate by the prescribed common phase. The connected physical core K admits arbitrary off-tree bits and then tree parity completion precisely when its aggregate parity equation holds. This equation follows from the total interior equation because the leaf equations already hold; the fixed loop parities, even for flexible choices, are unchanged. The asserted gamma condition is exactly that total equation. Hence a complete assignment exists. QED.

The local formula is particularly small. In a defect comparison (target low mismatched to the common phase), a flexible positive loop gives A={0,1} for either target: choose the high loop shift making the required count 1 (when count odd) or one of 0,2 (when even). For fixed L=0 or2:
* when r_p is even, A={0,1} if r_p=L and A=empty otherwise;
* when r_p is odd, A is the singleton with bit (r_p+1-L)/2 mod 2.

Thus mixed fixed offsets 0,2 at the same end exclude both even targets in a defect row. Odd targets are always allowed but may force all boundary bits. This is a genuine restriction not encoded by the ordinary common-phase baseline. The collar computation is linear in boundary degree and independent of the order or shape of the core.

## 4. High-high odd-branch repair from the collar formula

Suppose now the whole graph is compatible and C_0 is an odd-order two-ended component with the above even degree-two collar. Choose a global phase H at the poles and all other interiors, and use h=H+1 throughout C_0. Both genuine collar ends are defect comparisons; the gamma parity is opposite its baseline because |C_0| is odd.

For each pole independently consider both target highs at its prescribed low. The collar formula describes the local attainable crossing partial residues J_p. If for both poles the union over their admissible target highs contains residues of both parities, then the total parity equation for C_0 permits two assignments whose pole contribution parities differ at both ends: choose any local parity pair satisfying gamma and its bitwise opposite, choose matching targets and columns, and complete the core. The two targets at either pole have the same low. As in the prior separator proof, the required remaining reservoir contribution pairs then differ in both coordinate parities. Any baseline reservoir sum missing at most one column suffices to finish; in particular all the reservoir conditions of Theorem 1 and Section 2 apply. If the remaining reservoir is a full parity coset, just one attainable local parity pair satisfying gamma suffices.

Here the local union has both parities whenever one of the following holds, provided an admissible target exists: a free boundary incidence (including any positive-loop leaf or passive crossing), or an odd number of forced-bit genuine neighbors when both target highs are admitted (switching the high toggles every forced bit). In particular when all boundary leaves at each pole have the same fixed loop shift L_p in {0,2}, and the pole colors coincide, take both pole targets even equal to their respective L_p. Every boundary incidence is then free, regardless of how many there are. This gives repair for arbitrary odd high-high components with homogeneous even degree-two collars and equal-color poles, without the earlier at-most-one-genuine-neighbor restriction. The two pole target high choices may be the same or different; no constraint is imposed by a direct genuine pole edge when colors coincide (it cannot occur). For opposite-color poles, positive-loop leaves or odd fan counts can supply the needed freedom at the odd target pole.

## 5. Exact admissible obstruction to flipping an entire odd high-high branch

The collar lemma also explains why a naive extension allowing every odd connected branch to flip its entire phase is false, even on a simple bipartite series-parallel support. This is a sector obstruction, not a counterexample to the palette conjecture or to the existence of some different odd-flip response.

Construct a two-terminal branch from a serial chain of the following four bundles:
1. a diamond (two internally disjoint two-edge paths) from s to w;
2. a diamond from w to u;
3. a direct genuine edge u-v in parallel with a genuine three-edge path u-x-y-v;
4. a diamond from v to t.

All edges are genuine. Give s,w,u color 0 and v,t color 1. The branch has eleven interior vertices (three internal hubs, six diamond middles, two path middles), six of color 1, sixteen edges, pole degrees (2,2), and every interior degree even. At the two genuine degree-two neighbors of each outer pole choose one negative private loop and no loop on the other. All other interior loops absent. If the whole interior is flipped against the global common-phase pole targets, then at each pole its target low must be 1: the two fixed offsets 0,2 exclude all even defect targets by Theorem 2. But the poles have opposite colors, so common-phase pole lows must be opposite. Hence there is **no** response in any common-phase row with this entire odd branch flipped, for any choice of edge bits and pole highs.

The branch is not merely an inadmissible abstract mask. Put two disjoint copies in parallel at s,t and add one negative private loop at s. The resulting graph is genuine simple bipartite, connected, biconnected, series-parallel, all degrees even. It has 24 vertices, 32 genuine edges, 13 color-1 vertices and five negative loops. Its passive-sign parity equals its color-sum parity, and its half-degree sum 32+5 is odd. It is a compatible normalized instance. Both odd high-high components at this separator have the exact whole-branch-flip obstruction. This rules out the strategy "some odd high-high component always has a uniform flipped phase response at common-phase targets"; one must allow internal phase domains or incompatible pole phases. No global infeasibility is claimed.

## 6. Research disposition

Theorems 1 and 2 supply two new closed-form response operations: thin/thick multi-branch addition and arbitrary-row exact even collar sector. They apply to arbitrary nested interiors and reduce many high-high operations to scalar parity and boundary intervals. They also produce solvable arbitrary-order classes not restricted by the original W/P/H grammar. Section 5 identifies a literal high-high residual for one particular strategy. All proofs are analytic. Exact scalar and graph checks are supplementary; independent review and external priority not established. The unrestricted binary SP closure and arbitrary nonconstant interior phase sectors remain open. No original-count change.
