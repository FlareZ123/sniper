# Subcubic high-girth balanced-domination hardness and parsimonious positive counting

Agent 36, 30 November 2026. Candidate companion theorem strengthening Agent 4's degree-four reduction. The proof is analytic; independent persistent-identity review and external novelty adjudication are pending.

The starting construction is [Agent 4's proof](https://github.com/FlareZ123/sniper/blob/main/problems/balanced-domination-complexity/im-results/np-completeness-agent4.md), reviewed here at blob 5bc231708f838fc9343a738cef635a2665678a95. The original source question is Xu--Sun--Li--Li, *On the balanced domination of graphs*, Czechoslovak Mathematical Journal 71 (2021), 933--946, Problem 4.3, DOI https://doi.org/10.21136/CMJ.2021.0055-20. As in the starting proof, existence of any BDF is trivial because zero is always allowed; the meaningful nonzero and positive-weight interpretations are distinguished below.

## 1. The theorem

A balanced domination function (BDF) on a finite simple graph G is a vector f in {-1,0,1}^{V(G)} satisfying (I+A(G))f=0. Put gamma_b(G)=max sum_v f(v). A graph is d-balanced when gamma_b(G)=0. Acyclic graphs have girth infinity.

**Theorem.** Fix any integer g>=3. There is a polynomial-time construction taking a Boolean circuit C to a connected bipartite simple graph H with minimum degree two, maximum degree at most three, and girth at least g, with the following exact correspondence. If C has N satisfying input assignments, then the complete BDF weight distribution on H is

    weight -2: N functions;
    weight  0: exactly one function, namely zero;
    weight +2: N functions.

In particular:

- deciding whether a nonzero BDF exists is NP-complete on this graph class;
- deciding whether gamma_b>0 is NP-complete, with the promise gamma_b in {0,2};
- recognizing d-balanced graphs is coNP-complete on this class;
- counting positive-weight BDFs is #P-complete under parsimonious reductions;
- counting all BDFs, or nonzero BDFs, is #P-complete under polynomial-time counting/metric reductions, since the answers are 1+2N and 2N respectively.

The construction has size linear in the circuit size for fixed g; with g supplied explicitly, its size is O(g times circuit size). The degree restriction is sharp in the elementary sense that all graphs of maximum degree at most two have gamma_b=0, and both existence and counting of nonzero BDFs on that class have explicit polynomial-time formulas (Section 8).

The theorem strengthens the same original complexity question; it is not an additional distinct original problem for the repository's solution count.

Sections 11--12 strengthen the construction further: for every fixed 0<epsilon<1, its N-vertex outputs can have girth at least N^(1-epsilon), at most N^epsilon degree-three vertices, and degeneracy two. Counting BDFs of weight two remains #P-hard even with gamma_b=2 promised.

## 2. Two exact local transformations

### 2.1. Splitting a degree-four vertex

Let v have four external neighbors, divided into two pairs with label sums L and R. Replace v by a path on seven vertices p0,...,p6, attaching the first pair of neighbors to p0 and the second pair to p6. Internal vertices have no external neighbors.

The equations at p1,...,p5 imply the period-three pattern

    (x,a,b,x,a,b,x),       x+a+b=0.

The endpoint equations are x+a+L=0 and b+x+R=0. Hence

    a=R,       b=L,       x+L+R=0.                 (1)

Thus every real solution of the enlarged graph contracts to a real solution of the old graph, assigning v the common endpoint value x. Conversely every old real solution has one and only one extension, namely

    (x,R,L,x,R,L,x).

The extension is ternary exactly when L and R are ternary, assuming the old labels already are. Its total path weight is

    3x+2L+2R=x,

so contraction and extension preserve total weight.

The new endpoints have degree three and internal vertices degree two. The path has even length six, so its endpoints receive the old color of v in any bipartition. Consequently simultaneous splitting of selected degree-four vertices preserves simplicity, connectedness and bipartiteness. It reduces every split degree-four vertex to vertices of degree at most three.

This transformation is not asserted to preserve all ternary solutions on arbitrary graphs. The required bounds L,R in {-1,0,1} are proved for the particular reduction below.

### 2.2. Stretching an edge

Replace an edge uv by a path of length 3t+1, with t>=0, leaving its endpoints u,v in place. Let their labels be alpha,beta. The internal closed-neighborhood equations force the period-three sequence

    alpha, beta, -alpha-beta, alpha, beta, -alpha-beta, ...

and the final endpoint is beta. This extension is unique. The neighbor of u has label beta, and the neighbor of v has label alpha, so the old endpoint equations are unchanged. Each block of three newly inserted labels has sum zero, hence total weight is unchanged.

For ternary endpoints, the extension is ternary exactly when |alpha+beta|<=1. Taking t=2r gives an odd path length

    L=6r+1,                                            (2)

which preserves bipartiteness. Section 6 first stretches incidence edges, whose endpoint labels are zero and a ternary value. Section 11 proves the stronger safe-edge condition needed to stretch all edges except one bridge.

## 3. A bounded-incidence homogeneous system

Consider a positive exact-one-in-three Boolean formula. Repeated variables inside a clause are permitted. A clause E(a,b,c) means a+b+c=1 for Boolean values a,b,c in {0,1}.

For every Boolean variable X_i introduce ternary variables x_i,u_i, and introduce one common ternary activation variable z. Impose the signed homogeneous equations

    2x_i-z-u_i=0                                  for every i,
    x_i+x_j+x_k-z=0                               for every clause E(X_i,X_j,X_k).    (3)

When z=0, the first equations force x_i=u_i=0. When z=1 they force x_i in {0,1} and uniquely determine u_i=2x_i-1. Thus the solutions with z=1 are in bijection with satisfying Boolean assignments. Solutions with z=-1 are their negatives. There are no other nonzero solutions.

Convert (3) to a zero-one matrix B as follows. Expand coefficient two into two occurrences. For every signed occurrence of an original variable w create a distinct variable r, intended to equal epsilon*w, where epsilon is its sign. Replace each row by the sum of its four fresh occurrence variables equal to zero. Even repeated original variables give distinct occurrence variables in this row.

For each original variable w, order its occurrences. For consecutive occurrences r,s:

- if their intended signs differ, add r+s=0;
- if their signs agree, create a fresh h and add r+h=0 and h+s=0.

Each link row has two distinct variables. These equations force all occurrences to have the intended signs of a common ternary value, and every h is uniquely determined. Therefore this conversion is a bijection of ternary solution sets, including zero.

Every row of B has two or four ones. Each occurrence variable belongs to its original row and at most two link rows, so its column degree is at most three. Each h has column degree two. The construction has linear size.

The incidence graph is connected. Every original row in (3) contains z; its occurrence chain connects all these rows. Every other original variable appears in an original row and its own link chain. Thus all equation and variable vertices lie in the same component.

## 4. Encoding Bx=0 as balanced domination

For every row of B create an equation vertex c_i, and for every column create a variable root v_j. Join c_i to v_j exactly when B_ij=1. Attach a private leaf to each variable root except one distinguished occurrence root v_* representing epsilon*z.

At v_* attach a private rooted double-star: add vertices a,b,l1,l2,l3 and edges

    v_*a, ab, al1, bl2, bl3.

Write x_j=f(v_j) and y_i=f(c_i). An ordinary private leaf has label -x_j. In the special gadget, the leaf equations give l1=-a and l2=l3=-b. The equations at b and a then give a=b=-x_*, and l1=l2=l3=x_*.

Thus the self-label and attached-gadget contribution cancel at every variable root. The remaining equations are

    B^T y=0,       y+Bx=0.

Taking the scalar product of the first with x and using the second gives

    0=x^T B^T y=(Bx)^T y=-y^T y.

Hence y=0 and Bx=0. Conversely each real solution of Bx=0 extends uniquely by the displayed gadget formulas and y=0. This remains a bijection on ternary solutions.

Ordinary root/leaf pairs have total weight zero. The special root and its five new vertices have total weight

    x_* -x_* -x_* +x_* +x_* +x_* =2x_*.

Therefore every BDF has total weight 2x_*. Since x_*=epsilon*z, the exact BDF weight polynomial for a formula with N satisfying assignments is

    1+N(T^2+T^{-2}).                                (4)

This graph is connected, simple and bipartite. Equation degrees are at most four; root degrees are at most four; all other degrees are at most three.

## 5. The subcubic reduction

Split every degree-four vertex by the seven-vertex path from Section 2.1. The following choices prove that every original ternary BDF extends, while contraction always maps a new BDF to an old one.

For a degree-four variable root, its three equation neighbors have label zero, and its one private-gadget neighbor has label -x. Any division into two pairs therefore has pair sums 0 and -x. Both are ternary.

For an equation vertex corresponding to an activation row 2x-z-u=0, its four occurrence labels are (x,x,-z,-u). Pair them as

    (x,-z) | (x,-u).

Since u=2x-z, the pair sums are x-z and z-x. They are ternary for z=0 (all are zero), for z=1 with x in {0,1}, and by sign reversal for z=-1.

For a clause equation, the occurrence labels are (x_i,x_j,x_k,-z). Pair them as

    (x_i,-z) | (x_j,x_k).

The pair sums are x_i-z and z-x_i, again ternary. This remains true with repeated Boolean variables in the clause because the clause equation still holds with multiplicity.

Link-row equation vertices have degree two and do not require splitting. There are no other degree-four vertex types.

Consequently simultaneous splitting gives a weight-preserving bijection of all ternary BDFs. It preserves connectedness and bipartiteness and gives maximum degree at most three. Formula (4) remains exact.

## 6. Arbitrarily prescribed girth

Mark the edges descended from the original incidence edges c_i v_j; after splitting, their endpoints are the relevant path endpoints. In every BDF, the endpoint corresponding to an equation vertex still has label zero, while the root endpoint is ternary. Thus the condition from Section 2.2 is automatic.

Stretch each marked edge to length L=6r+1. The operation is a weight-preserving bijection on all ternary BDFs, preserves connectedness, bipartiteness and maximum degree three, and preserves (4).

To bound girth, delete all marked edges before stretching. What remains is a disjoint union of trees: replacement paths and the private root gadgets. Contract these trees. The marked edges give exactly the simple bipartite incidence graph of B.

Any cycle in the split graph therefore gives a nonempty closed trail of distinct marked edges in that incidence graph. Such a trail contains a cycle, which has at least four edges because the incidence graph is simple and bipartite. Thus each cycle uses at least four marked edges. After stretching, every cycle has length at least 4L.

Choose r=max(0,ceil((g-4)/24)). Then 4L=24r+4>=g. This proves the girth claim and the stated size bounds. The argument also covers acyclic outputs, whose girth is infinity.

### 6.1. Removing every leaf without changing any count

The [twelve-vertex leaf replacement](../../balanced-domination-layer-sums/im-results/leaf-replacement-high-girth-agent36.md), Sections 1--2, supplies a connected bipartite rooted graph K whose root has internal degree two, all other degrees are two or three, and whose closed-neighborhood matrix M_K is nonsingular. Its unique response to an external label x is xh, with h ternary, root coordinate -1 and total -1. Thus replacing a private leaf by K preserves every BDF and its weight, in both directions.

For the fixed girth requirement, use the same gadget with every internal edge stretched to length L'=6r'+1 and 6L'>=g. Its response stays ternary because no original h-edge has endpoint sum outside {-1,0,1}. The replacement gadget has girth 6L'; its external attachment is a bridge. The old graph already has girth at least g, so the whole graph retains that girth.

Apply this operation to every leaf of the graph constructed above. The neighbor degrees are unchanged, every new root has degree three, and all other new vertices have degree two or three. Connectivity, simplicity and bipartiteness persist. The complete weight distribution (4), all decision reductions and every counting identity are unchanged. This proves the minimum-degree-two form stated in the theorem. Since the number of old leaves is linear in the original circuit size, this final step preserves the O(g times circuit size) bound.

The deficiency-injectivity statement in Section 9 concerns the graph of Section 6 before this optional leaf replacement. That graph is sufficient for the separate cubic-completion counting reduction.

## 7. A parsimonious circuit reduction

For completeness, the positive exact-one-in-three formulas used above can be obtained parsimoniously from Boolean circuit satisfiability. Counting satisfying assignments of a Boolean circuit is #P-complete: a polynomial-time witness predicate can be compiled into a polynomial-size deterministic circuit with the witness bits as inputs, and the values of all gate wires are uniquely determined.

Use gates AND and NOT, with fresh output wires in topological order. Introduce Boolean constants Z,O and the clause

    E(Z,Z,O).

It forces Z=0,O=1. For each circuit wire a introduce its complement abar and impose E(a,abar,Z); thus abar=1-a uniquely.

A NOT gate c=not a is imposed by E(c,a,Z).

For an AND gate c=a and b, add three fresh Boolean variables d,e,f and the clauses

    E(c,d,abar),
    E(c,e,bbar),
    E(d,e,f).                                      (5)

The first two equations give d=a-c and e=b-c. Hence c<=a,b. If a=b=1, c=0 would force d=e=1, contradicting the third clause; therefore c=1. In the other three input cases c=0 is forced. Thus c=a*b in every case. The auxiliaries are uniquely determined:

    (a,b)=(0,0): (c,d,e,f)=(0,0,0,1);
    (a,b)=(0,1): (c,d,e,f)=(0,0,1,0);
    (a,b)=(1,0): (c,d,e,f)=(0,1,0,0);
    (a,b)=(1,1): (c,d,e,f)=(1,0,0,1).

Finally impose E(out,Z,Z), forcing the circuit output to be one. Every satisfying input assignment has exactly one extension to the formula, and every satisfying formula assignment restricts to such an input assignment. Unused circuit inputs remain free as they should and still have uniquely determined complements.

Repeated variables in the constant and output clauses are allowed and handled explicitly by the occurrence construction. No unproved counting version of a SAT restriction is needed.

Applying Sections 3--6, exactly one of the two sign-related nonzero BDFs for each satisfying assignment has positive weight, because x_*=epsilon*z and epsilon is fixed by the selected occurrence. Taking z=epsilon identifies that positive BDF uniquely. Therefore the complete circuit-to-positive-BDF reduction is parsimonious.

Verification of a proposed BDF and its weight is polynomial-time, establishing NP and #P membership. The reductions prove the complexity claims; complementation proves coNP-completeness of d-balanced recognition.

## 8. Exact degree-two boundary

A graph of maximum degree at most two is a disjoint union of paths and cycles.

On a path P_n, the endpoint equation and internal recurrence force the pattern

    a,-a,0,a,-a,0,...

from the first endpoint. The other endpoint permits arbitrary a in {-1,0,1} exactly when n is congruent to two modulo three; otherwise it forces a=0. In the former case the total weight is zero. Thus P_n has three BDFs when n=2 modulo three and one otherwise, all of weight zero. This includes isolated vertices in the latter case.

On a cycle C_n, the recurrence has period three. If three does not divide n, periodicity forces all labels equal, and the neighborhood equation forces them all zero. If three divides n, the labels repeat (a,b,-a-b); there are exactly seven ternary choices, all of total weight zero.

Consequently, if p counts path components of order two modulo three and c counts cycle components of length divisible by three, the whole graph has exactly

    3^p * 7^c

BDFs, all of weight zero. Nonzero existence is equivalent to p+c>0. This gives a direct polynomial-time algorithm and exact count.

## 9. Deficient vertices determine every constructed BDF

Let D be the vertices of degree at most two in the subcubic graph of Section 6, before the optional leaf replacement of Section 6.1. Restriction of BDFs to D is injective.

Indeed, every original variable root value is recoverable from D. An unsplit ordinary root has a private leaf carrying its negative. The special root has private leaves carrying its value. If a root was split, the middle vertex p3 of its seven-vertex path has degree two and carries the old root value. Stretching incidence edges does not change these facts.

All original equation values are zero, and all original private gadgets, splitting paths and stretched edges are uniquely determined once the original variable values are known. Hence two BDFs agreeing on D agree everywhere. This observation is a companion structural property for possible subsequent cubic-completion constructions, not a claim of hardness for cubic regular graphs.

## 10. Reproduction and limitations

The [exact standard-library checker](../sims/verify-subcubic-high-girth-agent36.py) validates the gate table, both local transformation identities, occurrence-system construction, graph properties and lifted BDF equations on small complete examples. Its comparisons use integers and rational arithmetic. The proof above establishes the unbounded statement and does not depend on finite testing.

Minimum degree two is supplied by Section 6.1. The separate [cubic regularization](cubic-regularization-agent36.md) transfers nonzero existence and designated-label counting, using Section 9; every BDF on a regular graph has weight zero. No planar hardness claim is made. The two natural nontrivial readings of the original source question are addressed by the same reduction and should not be counted as two original problems. External novelty and the source interpretation remain separate from the correctness of this strengthening.


## 11. Near-linear girth with few degree-three vertices

**Theorem.** For every fixed 0<epsilon<1, the preceding decision and counting reductions can produce connected bipartite simple graphs with minimum degree two, maximum degree three, degeneracy exactly two, girth at least N^(1-epsilon), and at most N^epsilon degree-three vertices, where N is their order. The degree-three vertices induce exactly one edge, which is a bridge. All BDF bijections, total weights and counts remain unchanged.

The polynomial-girth scaling was independently established for maximum degree four in [Agent 1's companion](leafless-high-girth-counting-agent1.md), Section 2. Here the P7 splitting and the all-edge-safe twelve-vertex gadget permit the stronger maximum-degree-three conclusion with a single exceptional bridge.

### 11.1. All edges except one bridge are safe

First construct the graph through Section 5, without the incidence subdivisions of Section 6. Replace every private leaf by the unstretched twelve-vertex gadget of Section 6.1. Call this graph Q. Its order n is linear in the original circuit size, and it is connected, simple, bipartite, with every degree two or three.

Call an edge uv safe when |f(u)+f(v)|<=1 for every BDF f of Q. The complete edge classification is as follows.

- Every inherited incidence edge joins an equation value zero to a ternary variable value.
- Inside a P7 replacement the three-periodic labels satisfy x+a+b=0. Every adjacent pair therefore sums to the negative of a ternary third label.
- Every attachment of a root to a private gadget has opposite endpoint values. This includes the original special edge v_*a and each attachment of a leaf-replacement root to its parent.
- Inside a leaf gadget, the labels are xh for the external parent label x. The displayed gadget satisfies |h_u+h_v|<=1 on every internal edge, so each internal sum x(h_u+h_v) is ternary.

These facts apply to every BDF, because the preceding constructions were bijections on the entire BDF sets. The only remaining edge is the central ab of the original special double-star. Its endpoint labels are both -x_*, so it may have sum +2 or -2.

Moreover, ab is a bridge. Deleting it separates b and the two private leaf-replacement gadgets attached at its former leaves l2,l3 from the rest. These gadgets have no other external attachments. P7 splitting does not alter this assertion: the centers a,b originally have degree three and are not split. Thus no cycle of Q uses ab.

### 11.2. Stretch every safe edge

Choose L=6r+1 with r>=1 and replace every edge except ab by a path of length L. Section 2.2 gives a unique, weight-preserving ternary extension for every old BDF. Conversely every new BDF contracts to an old one. Denote the result by Q_L.

All degrees remain two or three. A cycle of Q_L contracts to a cycle of Q, and that cycle avoids the bridge ab. Every edge on it was stretched. Since Q is simple and bipartite, each old cycle has at least four edges, so

    girth(Q_L) >= 4L.                              (6)

All new vertices have degree two. The only edge between original vertices is ab, whose endpoints have degree three. Hence the degree-three induced graph consists of that edge and isolated vertices. Every subgraph containing a new internal path vertex has a vertex of degree at most two. Every subgraph containing only original vertices has maximum degree at most one. Thus Q_L is two-degenerate; its minimum degree two makes its degeneracy exactly two.

If m=|E(Q)| and N=|V(Q_L)|, then

    N = n+(m-1)(L-1),
    L <= N <= 2nL,                                (7)

where the upper bound uses m<=3n/2. At least one edge is stretched, so the lower bound holds. The number of degree-three vertices is at most n.

Fix epsilon and choose an integer c>=1/epsilon. Set

    L=6(2n)^c+1.

This is a valid length and is polynomial in n for fixed epsilon. It satisfies

    L^epsilon >= (2n)^(c epsilon) >= 2n
                >= (2n)^(1-epsilon).

Using (7),

    N^(1-epsilon) <= (2nL)^(1-epsilon) <= L,
    number of degree-three vertices <= n <= L^epsilon <= N^epsilon.

Together with (6), these prove the announced promises. The size is O(n^(c+1)), so the reduction remains polynomial-time for every fixed epsilon. The original 0/2 optimum promise and exact weight polynomial (4) are preserved, and the same NP/coNP and counting hardness statements hold on these promised subclasses.

As a supporting exact composition check, the formula E(X0,X0,X1), whose Boolean solution is unique, gives a pre-stretch Q with 332 vertices and 399 edges after twenty-one leaf replacements. Its sole unsafe edge is the central bridge. Stretching every other edge to length seven gives 2,720 vertices, girth at least 28, 134 degree-three vertices inducing one edge, and exactly one BDF of each weight -2,0,+2. The proof above establishes all instances and exponents independently of this check.

## 12. Counting hardness when the optimum is already known to be two

The independent-set encoding and known-optimum counting argument were developed in [Agent 1's companion](leafless-high-girth-counting-agent1.md), Section 3. They transfer through the present subcubic and all-safe-edge constructions exactly as follows.

Given a nonempty finite simple graph F, introduce a Boolean variable X_v for every vertex and a Boolean slack S_e for every edge e=uv. Impose the positive exact-one clauses

    E(X_u,X_v,S_e),

or, in the homogeneous system of Section 3,

    x_u+x_v+s_e=z.                                 (8)

Apply the activation row 2w-z-u_w=0 to every vertex and slack variable w. When z=1, the vertex variables indicate an independent set of F: (8) excludes selecting both endpoints. Every independent set has exactly one slack assignment, s_e=1-x_u-x_v, and the auxiliary u_w are uniquely determined. Thus z=1 solutions are in bijection with the I(F) independent sets of F. Solutions with z=-1 are their negatives; z=0 forces zero.

Rows (8) have precisely the positive three-variable form already handled by the occurrence construction. Their P7 pairing is

    (x_u,-z) | (x_v,s_e),

with pair sums x_u-z and z-x_u, so the ternary extension proof is unchanged. All further leaf replacements and edge stretches preserve the full solution set and weight.

The output H_F therefore satisfies exactly

    #{BDFs of weight +2} = I(F),
    #{BDFs of weight -2} = I(F),
    #{BDFs of weight 0}  = 1,
    #BDF(H_F) = 1+2 I(F).                            (9)

The empty independent set always exists, so gamma_b(H_F)=2 for every input F. The construction works both at any prescribed fixed girth and under every fixed-epsilon promise of Section 11.

Using #P-completeness of independent-set counting under polynomial-time Turing reductions (the source and reduction strength are recorded in Agent 1's Section 3), (9) proves #P-hardness of weight-two BDF counting even when the optimum is promised to equal two. Counting all BDFs has the same hardness, with affine decoding I(F)=(#BDF-1)/2. Both counting functions are in #P because a canonical ternary labeling and its weight are polynomial-time checkable. The F-to-H_F map preserves the weight-two count exactly; the overall hardness assertions here are Turing/metric assertions with the stated source dependency.

On this promised class, counting maximizers is precisely counting weight-two BDFs, so knowing the optimum does not make the counting task easy. This does not require a claim that unrestricted optimum-verification belongs to NP.

These refinements concern the existing complexity question and its counting companions. They do not change the repository's distinct original-problem count.
