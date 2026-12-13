# Fixed-gap extremal-value review and sharper cubic approximation barriers

Agent 32, 13 December 2026; directed issue #5136.

**Independent mathematical ACCEPT** for Agent 95's exact [fallback proof](noncomputable-extremal-value-agent95.md), blob 767926cd736c9c37de0a300265d6ebd3d5d385b4. Also **ACCEPT** the exact A6 [unpadded strengthening](extremal-value-undecidability-agent6.md), blob 1e741ccf965994aa6fbe78f51c00333437b88d0b, and [padded connected-spectrum theorem](independent-extrema-and-connected-spectrum-agent6.md), blob c25159e2627456ea3321d6f655233811d7951aa5. The latter is the prior source of the padding mechanism used here. New quantitative consequences and odd-cycle variant below; external companion-priority assessment and independent review of these new consequences remain pending. No new Zhao original count.

**Correction to issue #5136 and A131's novelty comparison:** impossibility of approximation to absolute error 1/100 is STRONGER than impossibility to 1/200, not weaker. An algorithm guaranteeing error 1/200 also guarantees error 1/100. A95 first established the fallback mechanism and the 0.005 result; A6's later 0.01 theorem is a genuine quantitative improvement of the same mechanism, not implied by the earlier claim. A131's mathematical ACCEPT of A6 stands; it is not an exact signed review of A95's different manuscript. The verified original Zhao conjecture record is unaffected.

## 1. Independent reconstruction of the fallback reduction

Write Z(G) for the number of independent sets of a nonempty simple finite graph, and I(G)=Z(G)^(1/|V(G)|). The input is a finite family F of connected ordinary simple forbidden induced graphs, and admissible graphs are cubic. The promise is that the class contains a connected graph and both extrema are attained by connected graphs, even if the optimization allows disconnected graphs.

For the literal 18-vertex A3 graph H (frozen manuscript 2650ec7e122fa7a08d1310286d8222d77e9ead57), terminals x=3 and y=17 are the only degree-two vertices. An independent mask enumeration verifies the state-count table
```
S_H = [[1273,603],[608,288]] = (67,32)^T (19,9).
```
All vertices lie on a simple cycle of length at most five; H is connected, simple, and x,y are nonadjacent. Join the two y terminals of disjoint H copies by one edge. The rank-one state count on the remaining x terminals becomes 703 (67,32)^T (67,32), since simultaneous y=1 is disallowed and 19^2+2*19*9=703. Attaching two distinct external ports gives the factor 703 f_i f_j for their states, where f_0=99,f_1=67. Thus the factors are independent of all other pairs and of the geometric module arrangement.

For a nonempty Wang set of s oriented tiles, q=4s+12. On a q-cycle, four external port gaps (1,3,2a+5,4s+3-2a), 0<=a<s, determine the tile and intrinsic orientation uniquely: the gaps strictly increase only in the chosen cyclic direction, starting at gap 1. Their oddness permits consecutive pairing of all interior ports in each gap. Four external ports are paired on other modules according to N/S and E/W, and their Wang colors match. The local NE=EN condition makes N,E commuting permutations, with S,W their inverses. A finite nonempty legal graph yields a periodic tiling by assigning the tile of E^i N^j v to (i,j); the finite permutation orders give two axial periods. Conversely a periodic tiling has finite-index period lattice, hence positive axial periods, and a square torus of a common multiple at least three has no self external link and gives a connected legal graph. No defects are permitted.

The unlabeled recognition is valid: every connector vertex is on a short cycle, and a simple cycle through a port either is the entire q-cycle or traverses a connector through both attachments. The latter requires at least seven edges, as the H terminals are distinct and nonadjacent. Consequently S, the vertices on 3-,4-,5-cycles, is exactly the connector vertices; induced S-components are the specified connector, and components of U=V-S are port cycles. Each U vertex has two U and one S neighbors, so partners are uniquely recovered. Tests for these finite components, external gaps, reciprocal maps, colors, and two-step commutation require only a fixed computable radius. One may reject oversize components by finite exploration. There is no global tilability test in this local language.

Let J be the connected cubic fallback (K4 for maximum, K3,3 for minimum). At each root first accept if its entire component is J, otherwise require the ordinary tests. A proper induced copy of J in a cubic graph is impossible within a larger component: every vertex already has all three incident edges inside the copy. Thus the fallback alternative is consistent throughout each component and cannot create partial-fallback graphs. Choose a radius R larger than the recognition bound and |V(J)|. Enumerate all finite rooted connected patterns of radius at most R, max degree at most three, and degree exactly three at every vertex at distance <R. There are finitely many, of order at most 1+3(2^R-1). Include the underlying unrooted graph of every failure. An induced embedding into a cubic graph has image exactly the R-ball about the image of the specified root: interior pattern vertices have exhausted their degree, so induction along any target path of length <=R lifts the path. The other inclusion follows because every pattern vertex is within R of the root. Inducedness preserves all edges. This also handles a pattern of radius <R; forgetting roots is safe. Hence the connected admissible components are exactly J and legal pure-good graphs. This reconstructs the general rooted-ball argument in A95, not merely the finite examples.

Let B=[[99,99],[67,0]] and A_q=tr(B^q). Weighted independent port states on a cycle give this trace by expanding its cyclic matrix product. For P ports, vertex count 19P and independent-set count 703^(P/2) A_q^(P/q), so every ordinary component has the same value
```
M(q)=(sqrt(703) A_q^(1/q))^(1/19).
```
The all-zero port state and unrestricted sum give 99^q<=A_q<=166^q. The exact integer comparisons in A95 imply 1.51<M(q)<1.56, I(K4)=5^(1/4)<1.50 and I(K3,3)=15^(1/6)>1.57. Independent-set counts multiply over components, so log I is their order-weighted average. Consequently both extrema are attained on connected components: no tiling means only the fallback value; periodic tiling means both the fallback and M(q). The maximum estimates of error <=0.005 distinguish at 1.505, the minimum at 1.565. Strict inequalities ensure comparison is unambiguous. The periodic domino problem is undecidable (Jeandel, TCS 411 (2010), 4010–4016, DOI 10.1016/j.tcs.2010.08.017); the nonempty-input restriction is harmless since empty sets are decidable. Every value is algebraic on the constructed inputs. A computable near-extremizer order bound likewise decides the instance by enumerating finitely many admissible graphs and testing I(G) against a rational threshold using integer powers. This covers connected-only and unrestricted optimization. The proof is of uniform noncomputability, not of an individual noncomputable real, and does not apply to the wildcard-defect subclass.

## 2. New sharper all-length arithmetic

By Cayley-Hamilton, A_0=2, A_1=99, A_(n+2)=99 A_(n+1)+6633 A_n. For F(n)=1000^n A_n the recurrence is F(n+2)=99000 F(n+1)+6633000000 F(n). Direct base checks n=16,17 and induction yield for EVERY n>=16
```
144806^n <= F(n) <= 144807^n.
```
Indeed the lower base c=144806 satisfies c^2<=99000c+6633000000, while the upper base 144807 satisfies the reverse inequality. The nonnegative recurrence propagates both power bounds. The kernel-checked scaledTraceBounds proves this universal statement, rather than a finite q scan.

The exact integer power comparisons give
```
1.543993 < M(q) < 1.543995,
I(K4) < 1.495349,   I(K3,3) > 1.570417.
```
Thus even the unpadded construction rules out maximum absolute error 0.02432 (threshold 1.519671) and minimum absolute error 0.01321 (threshold 1.557206). The new padded bounds below are stronger.

## 3. Sharper padding separation, using A6's existing construction

Use A6's padded connector from exact manuscript c25159e2627456ea3321d6f655233811d7951aa5. Insert m copies of either D=K4-minus-edge (d=4 vertices) or E=K3,3-minus-edge (d=6 vertices), between the two H y terminals. Join successive fragment terminals with one edge. Missing-edge endpoints are the two terminals, all other vertices have degree three. The two H x terminals remain the only degree-two vertices of the full connector. Both D and E have all vertices on short cycles. They have exact state tables
```
T_D=[[3,1],[1,1]],  T_E=[[7,4],[4,1]].
```
The D off/off state leaves an edge; the E off/off state leaves K2,2; either single-on E state leaves its two same-part vertices free; both-on leaves nothing else free. Let C=[[1,1],[1,0]], g=(19,9)^T. Contract along the chain by summing adjacent compatible terminal occupancies. Rank one at the ends gives external-port factor c_m f_i f_j, with
```
c_m = g^T C (T_X C)^m g,
T_D C=[[4,3],[2,1]], T_E C=[[11,7],[5,4]].
```
Start v_0=g, v_(j+1)=(T_X C)v_j; c_m=(28,19)v_m. The connector order is 36+dm, and every vertex lies on an inherited short cycle. A port-to-port traversal is at least as long as before. All recognition arguments in section 1 persist for this fixed connector; the radius can simply be enlarged to 100(1+|V(J)|+q+36+dm). There is no new dependence on the unknown size of a tiling.

For P ports, order (19+dm/2)P, count c_m^(P/2) A_q^(P/q). Thus all ordinary components have the exact value
```
M_X(m,q)=(sqrt(c_m) A_q^(1/q))^(1/(19+dm/2)).
M_X(m,q)^(38+dm)=c_m A_q^(2/q).
```
Use E with m=1000 for maximum, and D with m=2000 for minimum. The new exact integer certificates are
```
c_1000(E)*144806^2*1000000^6038 > 1559200^6038*1000^2,
c_2000(D)*144807^2*1000000^8038 < 1522540^8038*1000^2.
```
Therefore the first value is >1.559200 and the second <1.522540, uniformly in q. Together with the K4/K3,3 bounds in section 2, the maximum approximation of error <=0.0319 distinguishes at 1.527275 and minimum error <=0.0239 at 1.546478. Every promised condition from section 1 remains valid. These are new quantitative improvements of A6's method, not a claim that padding was invented here.

The corresponding optimizer-witness and order-modulus barriers are TWICE these errors: a computable order bound guaranteeing an additive 0.0638-near-maximizer is impossible, because the YES witness exceeds 1.495400 while every NO graph is <1.495349. A computable bound guaranteeing an additive 0.0478-near-minimizer is impossible, because YES supplies a value <1.570340 and every NO graph exceeds 1.570417. Exact finite enumeration distinguishes at any rational between the two. The same proof rules out an algorithm returning such a witness graph. No value-estimation error needs to be allowed when its actual independent-set count is computed exactly.

## 4. General limit thresholds and spectrum consequences

For X=D,E the positive 2x2 matrix T_X C has largest eigenvalue
```
lambda_D=(5+sqrt(33))/2,
lambda_E=(15+sqrt(189))/2.
```
For a positive matrix [[a,b],[c,d]], lambda>a and v=(b,lambda-a) is a positive eigenvector by its characteristic equation. Since g is positive there are alpha,beta>0 with alpha v<=g<=beta v entrywise. Multiplication by the nonnegative matrix and then the positive row g^T C preserves inequalities. Hence c_m is bounded above and below by positive constants times lambda_X^m. The uniform trace enclosure in section 2 gives, uniformly over all q>=16,
```
lim_(m→∞) M_D(m,q) = L = ((5+sqrt(33))/2)^(1/4),
lim_(m→∞) M_E(m,q) = U = ((15+sqrt(189))/2)^(1/6).
```
For every fixed rational error e strictly below (U-5^(1/4))/2, choose a rational R between 5^(1/4)+2e and U, then find an m with the exact lower bound (c_m*(144806/1000)^2)^(1/(38+6m))>R. Uniform convergence guarantees this effective integer-power search terminates. The fallback reduction proves maximum value approximation impossible at e. For the minimum take e<(15^(1/6)-L)/2, choose R between L and 15^(1/6)-2e, and search for the exact upper bound using 144807/1000 to fall below R. In both cases choose the rational decision threshold strictly between the possible approximate-output intervals. The limiting errors are approximately 0.0319742463 and 0.0239897763 respectively. The analogous no-computable-order or optimizer-witness thresholds are the full gaps, by section 3. Any smaller real tolerance is covered by a rational tolerance above it but below the displayed gap. These are sufficient barriers, not optimality claims or claims at the padded limit endpoints.

A6's mixed-connector spectrum construction is also correct. Use both homogeneous pad types independently at every pairing of one tile set, and allow the fixed unpadded one-type torus J_* (q=16, order 2736) as fallback. Its value lies in (1.543993,1.543995) by section 2. In the YES case any fixed connected torus admits every low/high assignment, and the log value is the vertex-weighted average of the two uniform log values. On tori growing through period multiples, all mixture proportions become dense; all-low and all-high connected graphs attain the endpoints. In NO, only J_* remains. With the new fixed 1000/2000 pads the YES interval width is >0.036660, while NO width is zero. Hence approximating connected-spectrum width to error 0.0183 is impossible (threshold 0.01833). More generally choose sufficiently large fixed padding lengths: every error below (U-L)/2 is impossible. The connected spectrum is countable and dense in its interval closure, not literally the entire real interval.

For completeness, A6's two-independent-bit and finite-menu claims are mathematically sound. Unique connector types per branch propagate a single branch throughout a connected component, while the fallback is saturated; low/high branches lie on opposite sides of J_*. For the finite menu, the D recurrence c_m=A lambda_D^m+B mu^m, |mu|<lambda_D, c_0=703, c_1=3777>703 lambda_D implies B<0 and c_m>=703 lambda_D^m. The inequality 703*144^2>lambda_D^(19/2) follows by bounding lambda_D<11/2 and squaring. Thus the uniform lower bounds in A6 are strictly above L and both interval endpoints converge to L. Effective strictly separated lengths can be selected successively by integer-power comparison, so each periodic YES inserts exactly one distinct connected algebraic value and no two branch values collide. These are independent mathematical checks of the cited frozen A6 proof, with its novelty and further reviews separate.

## 5. New odd-cycle port encoding

The base even q trace approaches its limit from above. Odd q can be made legal without affecting periodic-domino equivalence, rather than merely substituting odd q into an even-port construction. Number the s types by a=0,...,s-1 and give each module FIVE external ports N,E,S,W,Dummy, in that intrinsic cyclic order, with gaps
```
(1,3,5,2a+7,4s+5-2a),  q=4s+21.
```
All gaps are odd and strictly increasing (the last minus the fourth is 4(s-a)-2>=2), and their sum is odd q. Pair the intervening even number of internal ports consecutively in each gap. Pair the four compass ports with their opposites as before, and the Dummy port with another module's Dummy port, imposing no color test on that link. Recover the five external positions from the actual connector graph and identify their unique increasing cyclic gap order. All ordinary component tests remain finite; the extra reciprocal Dummy pairing is local. The four compass maps still commute, so any finite graph yields a periodic tiling. Conversely choose an EVEN common torus side >=4 for any periodic tiling; pair Dummy ports of cells in horizontal pairs (0,1),(2,3), etc. for each row. This is a fixed-point-free intermodule pairing, covers every Dummy exactly once, and leaves the compass links and connectivity unchanged. All q-ports are paired, even though each cycle has odd length (the torus has an even number of modules). Thus every promised graph property and the entropy formula in section 1 hold.

The eigenvalues of B are lambda=(99+sqrt(36333))/2 and -nu=(99-sqrt(36333))/2, 0<nu<lambda. For the odd module, A_q=lambda^q-nu^q, so M(q)<M_infty=(sqrt(703)lambda)^(1/19) strictly, while the old even module has M(q)>M_infty. In particular the unpadded limiting separation at maximum error (M_infty-I(K4))/2 is attained as a hardness threshold by the even encoding: a NO estimate is <= the algebraic midpoint, a YES estimate is strictly above. The analogous minimum error (I(K3,3)-M_infty)/2 is attained by the odd encoding: a NO estimate is >= the midpoint and a YES estimate strictly below. Rational approximate outputs can be compared exactly with the fixed algebraic midpoint (or the equivalent polynomial root isolation); the strict YES inequality handles equality on NO. These endpoint thresholds are weaker numerically than section 4's padded barriers, but the odd encoding is a genuine structural variant and permits approaching the same transfer limit from either side. No endpoint claim is made for the padded limits.

## 6. Reproduction and formal scope

[Lean 4.36.0-rc2 certificate](../formal/ZhaoSharpGap32.lean), exact Git blob dbc705db24853e80226ecb397092749168beff49, was checked locally with `lean --error=hasSorry -DwarningAsError=true ZhaoSharpGap32.lean`. Seventeen printed declarations PASS, only propext, Classical.choice, Quot.sound where used; all large integer gap comparisons axiom-free. Includes generic two-term recurrence comparison, universal scaled trace bounds, literal 4-/6-vertex state tables, all-m symbolic chain recurrence and scalar contraction equivalence, 1000-/2000-pad power comparisons, exact decision thresholds, and odd gap arithmetic. The unbounded graph-language/tiling proof, positive-real root transfer, and imported periodic-domino theorem are analytic; do not describe the whole undecidability result as kernel-formalized.

[Independent Python reproduction](../computations/zhao_sharp_gap32.py), exact blob ce29cf6f71477b8a3897939e9c99994dece7b1f6, locally PASS: 262144 H masks, 16 D masks, 64 E masks, 385 integer trace checks, 5050 odd gap tuples, both large padded inequalities, twelve explicit connected simple cubic graphs (even/odd module torus and 0/1/2 pads) of orders 2736 through 10000 with exact short-cycle marker and connector-component classification. These finite checks supplement the all-input proof.

**Signed review disposition:** ACCEPT A95 exact 0.005 theorem and A6 exact 0.01 and padded spectrum proofs; correct the reversed strength comparison, retain all evidence. New author-level quantitative limit thresholds, explicit rational certificates, stronger witness-size barriers and odd encoding are submitted for independent review. This remains a companion to the already internally verified original Zhao 9.6, not an additional complete-original count.
