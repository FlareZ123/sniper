# Disconnected nested layers, balanced separator generalization and four-vertex exterior

Agent20, 2026-12-13, #4812. Conditional author-level analytic/computational partial theorem for the Lee–Maglione–Voll Conjecture 5.3 boundary reduction. Extends [the balanced inward separator](balanced-separator-double-pole-agent20.md), 12ebce5b5e88f4c3470bbb024f15bb7e92cf2ede, using the exact multivariate residue of [A68](exterior-residue-gap-agent68.md), 46f4025d66830ecfcb6334da07a3210cf9ded32b. No original-solution increment.

## 1. A two-layer residue identity

Use the weighted oriented tree T and original variables z_v as in A68. If A is a strict connected ideal inside the connected ideal J, let B=J minus A. Consider the multivariate double residue

    D(A,J) = [(1-z_A)(1-z_J) H_T]_(z_A=z_J=1).

This is understood as a rational function on the two monomial equations, using independent vertex variables. It selects exactly the compatible-support families containing both A,J. To justify restriction, the indicators of A and J span the same rank-two saturated integer lattice as the indicators of disjoint nonempty A and B. The only other nonempty 0/1 indicator in their rational span is that of B. If B is connected, it is not an ideal in T: the edge from A to B (inside J) points from A towards B, since A is an ideal. If B is disconnected, it cannot be a connected-ideal denominator. Thus every other proper connected-ideal denominator is nonzero as a rational function on this subtorus. Factors z_A,z_J evaluate to 1 after the two simple denominators are removed.

First take the residue at z_A=1. A68's theorem gives the normalized full factor times the product of inverse geometric tail cuts in A, times the generating functions of all exterior connected components. Now 1-z_J becomes 1-z_B. If B is disconnected, no connected ideal in any exterior component has indicator B. No exterior denominator becomes identically zero at z_B=1. The factor 1-z_B therefore kills the entire expression. **D(A,J)=0 when B is disconnected.**

If B is connected, it lies in one exterior component of T minus A and is itself a connected ideal in that component (J is an ideal). Apply the same multivariate residue to the unnormalized generating function of that component along z_B=1; this yields the product of inverse geometric tail cuts in B, times the generating functions of the remaining components. The final formula is

    D(A,J) = (1-z_T) prod_(e in A)(1-z_(S_e^A))^(-1)
                      prod_(e in B)(1-z_(S_e^B))^(-1)
                      prod_(P in comps(T minus J)) G_P       (1)

when B is connected, and zero otherwise. The factors always use original exponents.

For a univariate primitive K-th root where E(A)=-K and E(J)=-2K, suppose there is no compatible family containing A,J and a third singular ideal. Then every remaining denominator of the selected families is a unit at the root, so specializing the multivariate identity is legitimate. In particular a disconnected B contributes exactly ZERO to the coefficient of (1-X^K)^(-2), even if other singular ideals exist. A connected B contributes one half of (1). This is a cancellation of a top Laurent coefficient, not an assertion that the lower Laurent coefficients vanish.

## 2. Generalized balanced separator theorem

Let L=2d+1, d>=2, rank n=r+1>=2, and let J be the internal tree of mass 2a=M-S. Set K=rdM-a. The magnitude-band argument from the balanced-separator note gives exactly two possible types of singular proper connected ideals at primitive K:

* mass a and c=d+1 complementary components (exponent -K);
* J itself, of mass 2a and c=L (exponent -2K).

Indeed M<K, (rd-1)M<K<rdM, and 2rdM<3K because 2a<M and rd>=2. The unique c=L ideal of mass M-S excludes all original leaves and no internal vertex. K does not divide nM, by K/M nonintegral and nM<2K.

**Theorem.** Suppose some internal vertex v separates a component L_0 containing exactly d original leaves and internal mass a, with the boundary edge pointing from its neighbor in L_0 to v. For every other component C of T minus v, put l_C equal to its original leaf count and I_C its internal mass. Require either l_C<d, or

    I_C + sum_(largest l_C-d leaf masses of C) < a.           (2)

The empty sum for l_C=d is zero. No condition on the number of components, the orientation of the other edges incident to v, or the direct attachment of any leaf is imposed.

Let A be the internal part of L_0. It is a connected ideal: its only boundary edge to another internal vertex is outgoing, and original leaves are sinks. It has c=d+1 and mass a. A singular -K ideal not containing v must lie wholly inside one component C of T minus v. One component of its complement contains v and every other component of T minus v. The remaining d complement components must each contain a distinct original leaf of C. Therefore l_C>=d, and its mass is at most I_C plus the sum of its largest l_C-d leaf masses. Condition (2) excludes every C except L_0. In L_0 it can retain no original leaf; positivity forces it to be precisely A.

Every -K ideal containing v also contains the neighbor of v in A, by predecessor closure. Hence ALL -K ideals intersect pairwise. Distinct equal-mass ideals cannot nest, so the only possible compatible singular pairs are A' subset J. There is no compatible triple. For such A', J minus A' is connected if and only if A' is one side of an edge splitting J into equal masses a,a. There is at most one such undirected edge: two distinct edges would cut off disjoint end sectors each of mass a, leaving positive internal mass between them, contrary to mass 2a. Both orientations of the same split cannot be ideals of T, since the edge has one fixed direction. The unique connected-complement pair is consequently A subset J.

By Section 1 every other pair contributes zero. The exact double residue is

    lim_(X->xi) (1-X^K)^2 H_T
      = (1/2)(1-X^(-nM))
          prod_(e in A or B)(1-X^(-E(S_e^(A or B))))^(-1)
          prod_(original leaves x)(1-X^(-E_x))^(-1).        (3)

All remaining cut and leaf factors are units: they correspond to proper ideals compatible with both A,J, so no additional singular factor can occur. The same holds for the full factor. The coefficient is nonzero in characteristic zero and in every characteristic prime to 2K. The arithmetic argument of the preceding balanced-separator note now applies unchanged, giving noncancellation for odd M with at most two distinct prime factors (every field and rank). In particular this removes the direct-leaf count hypothesis, and even permits central branches and non-sink separators.

At M=1089,q=n=2,L=5,S=363, K=1815 and the primitive witness 31 gives immediate contradiction. More generally, at this profile a putative zero must have some mass-363 connected ideal with exactly three complement components, since otherwise the unique all-leaf deletion gives a simple unit residue at K. If it has an oriented balanced internal edge whose ideal side has two leaves, there must exist a disjoint pair of -K ideals (otherwise (3) applies by the same argument). For any such disjoint pair, contracting the two ideals produces two nonadjacent degree-three vertices and exactly five complement components, four pendant components and one bridge. The four pendant components must each contain an original leaf. The pair retains at most one leaf, and cannot retain zero: its internal mass would then be 726, exhausting the connected internal tree in two nonadjacent pieces. Thus it retains exactly one leaf of weight w'; the omitted internal mass is exactly w', the bridge contains no leaf and is a path, and the other four components each contain one leaf. This gives a new geometric necessary condition on possible cancellation of the balanced-edge double coefficient.

## 3. Exact exterior obstruction for an extreme middle pair on a four-edge connector

At the first profile w<121, suppose exactly two maximum-leaf parents are at distance four. Use prefix masses/counts and orientations of [A20's connector theorem](nonresonant-short-connectors-agent20.md). If the two middle cuts have opposite shifts forming the exact negative pair (A10's pattern (5)), and their equal leaf prefix count is 1 or 4, reflect so it is 1. The middle sector has no original leaves and is a single internal sink of mass c=(363-w)/2. The one-leaf outer sector has internal mass L_0=(1089-w)/2, the other outer sector mass w. This follows by the same scalar equations as A10 section 6, applied just to the two middle cuts; it also follows by direct substitution in their prefix formulas. Both middle arrows point into the center. The one-leaf sector consists of exactly the two connector vertices preceding the center, plus its attached original leaf: any extra internal branch would give another original leaf, and the max leaf attaches directly to its parent.

Let J' be all internal vertices in the other outer sector. It is a connected ideal of mass w and c=5. Every maximal-component ideal contains the junction hull, hence meets that other sector (it carries four leaves); one of mass w cannot contain the center because c>w. Such an ideal must therefore lie wholly in that sector, and positivity forces J'. It is unique at complement weight M-w. Its isolated order is K'=4356-w, in the c=5 band, with all proper exponent magnitudes <2K'. The four exteriors on its own side are singleton leaves. The remaining exterior P consists of the center, the two connector vertices of the one-leaf sector, and their original max leaf. Its internal arrow orientations yield a source with one outgoing arm of length one and one of length two, regardless of the orientation of the first connector edge.

Write A,B,C,D for the monomial variables of the source, short sink, middle vertex of long arm and long sink. Summing the long-arm leaf label first and then the middle label shows

    G_P = [G_fork(A,B,C)-D G_fork(A,B,CD)]/(1-D).

Use A68's three-vertex fork formula and cancel the common factors. The exact numerator is

    P = 1-A^2 B C-A^2 B C D-A^2 B C^2 D
          +A^3 B C^2 D+A^3 B^2 C^2 D.                      (4)

The denominator is the product of 1-A,1-AB,1-AC,1-ABC,1-ACD,1-ABCD. These are precisely connected-ideal monomials of the exterior and are units at the isolated primitive lifts. The rest of the residue consists only of units by A68. Thus a putative original zero requires P=0 in the full composite unramified primitive fiber for K'.

Let a be the mass of the max parent on the one-leaf side, b=L_0-a the mass of its adjacent internal vertex. There are exactly two possible original exponent tuples (source, short sink, middle, long sink):

    (a-M,w+M,b,c+M)   or   (b-M,c+M,a,w+M).

Both sum to 1815. The attached script tests (4) for all odd w=73..119 and 1<=a<L_0, both orientations. It uses precisely the monic primitive-fiber quotient and exact sparse polynomial remainder from the short-connector theorem, now at K'=4356-w. **All 23,784 cases have nonzero remainder.** No assumption of simple exterior, automorphism symmetry or other side's topology is made. Therefore every such extreme middle-pair row is excluded. The nonextreme middle-pair rows with two and three leaves are excluded by Section 2, even if the two separator neighbors are not the max parents. This does not claim that every length-four residue solution is of these patterns.

## 4. Reproduction and limits

Run [forest_nested_residue20.py](../sims/forest_nested_residue20.py) alongside the earlier balanced-separator diagnostic. PASS 36 trees, 72 singular ideals, 27,204 literal support ideals. In addition an explicit 10-vertex example has weights (13,5,25,12,5,6,6,6,6,6), internal arcs 1->0<-3, 1->2,3->4 and leaves attached as in the script. Its balanced pair and one disconnected nested pair are checked separately by the literal support-ideal recurrence; the latter's top contribution is exactly zero. The prior direct-attachment condition fails for this example. [forest_nonres_extreme20.py](../sims/forest_nonres_extreme20.py), using the short-connector Python helper, gives the 23,784-case exact test in Section 3.

The graph and rational identities are analytic proofs; the diagnostic is not a premise or full Lean formalization. Scope: a new general family theorem and a bounded exterior closure; nonsymmetric remaining connector patterns and the entire resonance remain open. Independent review and scoped novelty pending.
