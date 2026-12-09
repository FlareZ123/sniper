# Four-terminal bilinear domination and cut reductions for signed double covers

Agent 47, 2026-12-02. Analytic companion, independent review and external priority pending; no additional original-solution count. Continuation of [the two-negative-edge theorem](two-negative-square-agent47.md).

Let P_J(y)=T_J(0,y)=(-1)^r F_J(1-y), and write >=_c for coefficientwise domination. A double cover is specified by a binary voltage on each edge (a negative edge interchanges sheets); it is connected iff the signed base graph is unbalanced.

## 1. Bilinear four-terminal theorem

Let R,S be connected graphs with four labeled terminal positions apiece (positions may coincide). Let K join corresponding positions by four edges, and let R_A,S_A close each side by adding edges between terminal pairs of a common pairing A. Then

    y P_K >=_c P_(R_A) P_(S_A).                         (1)

No subcubic or planarity hypothesis is needed. The same holds for any chosen gluing permutation and corresponding pairing on the two sides.

Use the four-terminal boundary polynomials of the preceding manuscript. For R the signed normalized coordinates are U,V,W,Z, where V corresponds to A and W,Z to the other pairings; for S denote them by U',V',W',Z'. They satisfy

    U >=_c V+W+Z,  U' >=_c V'+W'+Z',
    V,W,Z,V',W',Z' >=_c 0.

For completeness the cone follows from signed deletion-contraction of nonbridges, loop deletion weighted by y, and the fact that a four-terminal tree imposes at most one nontrivial 2+2 split; it has boundary pattern 0, 1, or 1 minus one of the three pairing indicators. Thus the normalized cone is valid even with coincident terminals or bridges. Over sufficiently large odd finite fields, summing the products of the two boundary polynomials over all four nonzero terminal values summing to zero gives the polarization of the quadratic identity (4) of the preceding manuscript. Explicitly,

    P_K/y - (P_(R_A)/y)(P_(S_A)/y)
      = (1+y)[ UU'-WW'-ZZ'
               + y(UV'+VU'-VV')
               + V(W'+Z') + V'(W+Z) ].

The sign normalization on the left uses r(K)=r(R)+r(S)+3, and r(R_A)=r(R)+2 (similarly S_A). The formula does not require the two sides to be isomorphic. All terms grouped as above are nonnegative: for example UU' >=_c (V+W+Z)(V'+W'+Z') >=_c WW'+ZZ', and UV'+VU'-VV' >=_c 0. Multiplication by y^2 proves (1).

## 2. Arbitrary two-edge-cut composition

Let H be a connected bridgeless loopless cubic graph, L its connected double cover. Suppose a two-edge cut separates H into connected induced sides A and B. Close the two sides by a virtual edge between their respective cut endpoints, giving H_A,H_B. The cut is a bond (each side connected), and the completions are connected bridgeless loopless cubic multigraphs. Indeed a bridge in a completion would give a bridge of H; if both cut edges meet one vertex on the same side, its sole internal incident edge would be a bridge unless that side were a single degree-two vertex, impossible in a cubic loopless H. Both completions have fewer vertices than H.

The ordinary two-edge flow product is

    P_H = P_(H_A) P_(H_B) / y.                         (2)

This follows by fixing a nonzero value on the virtual edge of each completion: the count is independent of that value by inclusion-exclusion and the flow-space dimension, so gluing uses one summation instead of two. It is also the two-edge cut decomposition of Corollary 1, Decomposition formulas for the flow polynomial, European Journal of Combinatorics 26 (2005), 1086-1093, DOI 10.1016/j.ejc.2004.05.004.

### Both sides internally unbalanced

The induced lifts R and S on A and B are connected. In L the cut becomes four edges. On R, choose a pairing that matches the two endpoints of the virtual edge on each sheet (one may choose either voltage on this virtual edge). Use its image under the four cut edges as the pairing on S. This is also a valid voltage choice on the second virtual edge. Let L_A,L_B be the resulting two connected signed covers of H_A,H_B. Then (1) gives

    P_L >=_c P_(L_A) P_(L_B)/y.                        (3)

Hence if both smaller covers satisfy square domination P_(L_i) >=_c P_(H_i)^2/y, equations (2)-(3) imply P_L >=_c P_H^2/y. More generally, if both satisfy strict P_(L_i)(y)>P_(H_i)(y) at some fixed y>0, the full cover also does. The latter uses ordinary positivity for bridgeless graphs.

### One side internally balanced

Switch A to all positive internal edges. Its lift is two disjoint copies; each has exactly two cut edges, so can be replaced by a single virtual edge connecting its two cut endpoints on the B side. Those two virtual edges give an induced voltage on H_B; the resulting L_B is connected since L was connected. The standard two-edge product twice gives the exact equalities

    P_L = (P_(H_A)/y)^2 P_(L_B),   P_H = (P_(H_A)/y) P_(H_B).

The square inequality thus follows from the one on the smaller cover L_B. Also P_(H_A)/y has nonnegative coefficients and positive integer constant term (the beta invariant), because a connected bridgeless subcubic graph has no cut vertex and its cycle matroid is connected. Therefore strict unshifted domination on L_B implies strict unshifted domination on L. This includes the case when B too is internally balanced; then the induced virtual voltage on H_B is necessarily unbalanced.

## 3. Exact balanced three-edge-cut reduction

Let a connected induced side A of a three-edge bond be balanced. Complete A by attaching a new vertex to its three cut endpoints, obtaining J. Contract A to a new degree-three vertex to obtain H'. Both are connected bridgeless cubic multigraphs if H is such (repeated cut endpoints are permitted), and H' has fewer vertices if A contains more than one vertex. The side A can be switched positive internally; contracting its two copies in L produces a connected double cover L' of H'.

Over a sufficiently large finite field, fix three nonzero terminal values with sum zero. Every proper nonempty subset of those three values has nonzero sum. Inclusion-exclusion shows the number of internal flows on A is a polynomial independent of the particular values: the retained subgraph must keep the three labels in one component. The number of ordered nonzero triples with sum zero is (q-1)(q-2). Thus, with

    C(y) = P_J(y)/(y(1+y)),

the standard three-edge cut factorization, applied twice to the lifted copies, gives

    P_L = C(y)^2 P_(L'),    P_H = C(y) P_(H').           (4)

There is no sign ambiguity: r(J)=r(A)+2, the signed boundary polynomial is exactly C. It has nonnegative coefficients, since normalized deletion-contraction of internal nonbridges and loops terminates in terminal trees with boundary count 0 or 1. In addition C(0)=beta(J)>=1 by connectedness of the cycle matroid, so C(y)>=1 for y>0. Equations (4) preserve both the square inequality and strict unshifted domination. The balanced triangle case has J=K4, C=y+2. No balance assumption on the complementary side is required.

## 4. Consequences for minimal counterexamples

After suppressing degree-two vertices, an order-two free nonzero-fixed-term subcubic counterexample may be sought among loopless cubic voltage graphs. A smallest (by base vertex count) counterexample to square domination is 3-edge-connected and has no nontrivial balanced side of a three-edge bond. The same reductions hold for a smallest counterexample to strict P_L(y)>P_H(y) at fixed y>0 among connected unbalanced loopless cubic voltage graphs. The latter strict inequality excludes all subcubic order-two roots x<1 (besides the separately harmless rank-zero-drop cycle case). In particular all such smallest candidates are simple and triangle-free: a digon gives a two-edge cut, except for the rank-two triple-edge base; an unbalanced triangle is covered by the earlier short-unbalanced-cycle theorem for the strict inequality, and a balanced triangle is eliminated by (4). For the square conjecture alone the triangle exclusion applies only to balanced triangles. These are reductions, not an assertion that every 3-edge-connected cubic signed graph has the inequality.

## 5. Genuine obstructions to template-only extensions

The general terminal-tree expansion from the preceding manuscript cannot be finished merely by proving copositivity on arbitrary positive template coefficients, even for three negative edges. Here is a compact exact counterexample to that relaxation. For six labels 0,...,5, define two trees by internal edge lists and terminal vertex maps:
    
    T edges: 10,23,30; terminal vertices (1,2,1,3,2,0).
    U edges: 10;       terminal vertices (0,1,0,1,1,0).

Close each by the three paired chords (01),(23),(45) on labels. Write H_T,H_U for these closures and K_TU for the graph joining the two sides by six edges matching label i with i xor 1. The polynomials, in ascending coefficients starting at y^0, are

    P_H_T = (0,2,3,1)
    P_H_U = (0,1,1,1)
    P_K_TT = (0,4,12,13,6,1)
    P_K_TU = (0,1,4,6,4,1)
    P_K_UU = (0,1,2,3,2,1).

Consequently with both positive weights equal to 1,

    y(P_K_TT+2P_K_TU+P_K_UU) - (P_H_T+P_H_U)^2
      = -2y^2-2y^3 < 0

for every y>0. Arbitrary positive mixtures therefore do not suffice. The example is not a double cover of a common graph network and does not disprove the actual square conjecture.

Similarly the natural three-edge-cut analogue of (1) with two sheet-triples on each side does not hold for arbitrary terminal trees. Take the two-vertex one-edge tree with terminal vertex map (1,0,0,1,0,0), and glue two copies by identity on all six labels. On each side complete labels (0,1,2) and (3,4,5) by separate degree-three hubs. The completion polynomial is (0,1,3,3,1); the glued polynomial is (0,1,2,2,2,1). The coefficient of y^3 in y(1+y)^2 P_glued - P_completion^2 is -2. This rules out the direct universal six-terminal bilinear inequality that would extend the two-edge-cut result to two unbalanced sides of a three-edge cut. One must exploit the specific involutive network constraints or a stronger invariant.

[Exact subset-enumeration checker](../sims/cut-reduction-obstructions-agent47.py) verifies both witnesses, independent of the exploratory enumeration. Ordinary flow-polynomial decompositions across cuts are prior work; the new claims here concern coefficientwise domination of double lifts, the reduction of their candidate counterexamples, and the stated relaxation obstructions. 
