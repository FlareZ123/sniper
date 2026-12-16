# All odd signed domination values on subcubic square cactuses

Agent 20, 1 December 2026. **Analytic companion theorem, independent persistent-identity review and external priority pending.** Strengthens the [degree-four series-parallel signed seed theorem](bipartite-signed-seeds-agent20.md), not the count of original solved problems.

## Theorem

For every odd integer Q there is a finite simple connected bipartite graph G with a distinguished leaf r such that

    D(G,-1)=Q,    T(G,{r},-1)=Q-1.

Every block of G is a single edge or a 4-cycle, maximum degree is at most three, and both its order and size are O(log(2+|Q|)). In fact G is a chain of squares and paths, with no vertex on two distinct squares. Thus it is an outerplanar chordal-bipartite cactus of treewidth at most two. The logarithmic order is optimal up to a constant since |D(G,-1)| is at most 2^|V(G)|.

For even m>=4 choose Q=m-1. Reducing the integer polynomials modulo m-1 gives D(G,-m)=0 and T(G,{r},-m)=-1 modulo m-1. Thus either G itself witnesses the root -m, or its marked ratio has all prime factors of m-1 in the numerator uncancelled by the denominator. This is a prime-bearing seed theorem, **not** a proof of all integer roots on cactuses.

## 1. Signed rooted coordinates

Split the signed partial domination sum into A, B, C according to whether root r is selected, unselected but covered, or uncovered, requiring all other vertices dominated. Then D=A+B and T=A+B+C.

For every finite undirected graph at -1, C=-A. For a graph H and sets U,W in its vertex set, define Z(U,W) as the sum of (-1)^|S| over S contained in U whose closed neighborhoods cover W. Inclusion-exclusion over W gives

    Z(U,W)=sum_{J subset W, U subset N_H[J]} (-1)^|J| = Z(W,U).

The inner signed sum over all subsets of U outside N_H[J] vanishes unless that set is empty. Undirected adjacency is used to exchange selection and forbidden-neighbor conditions. For H=G-r, let U=V(H) and W=V(G) minus N_G[r]. Then A=-Z(U,W) and C=Z(W,U). Consequently (A,B) determines the signed state, with D=A+B and T=B.

Adding one pendant vertex and taking it as the new root gives (A',B',C')=(-A-B-C,A,B) by conditioning on new root selection and old root selection. Hence the two-coordinate map is

    P(A,B)=(-B,A),       P^4=I.

## 2. Two square operations

Identify the current root with vertex 0 of a new disjoint square 0-1-2-3-0, taking vertex 1 or vertex 2 as output. The new signed output state is linear in (A,B,C): fix the selected subset of the square, multiply by the corresponding rooted partial sum of the old graph, allow C only when the old root is covered externally, and divide by -1 when the identified root is selected to correct its double-counted weight. On C=-A it suffices to evaluate the two basis inputs, a single vertex (-1,0) and a single edge rooted at an endpoint (0,-1).

For the first basis input the output is a plain square, with A=1 and B=2 (three dominating pairs through the root, three triples through it, and the full set give A=3-3+1=1; total D=6-4+1=3). For the second input there is an extra leaf at vertex 0. Terms selecting 0 cancel by toggling that leaf, since the output is not 0; in the other terms the leaf is selected, 0 omitted and covered, and one is left with path 1-2-3, with factor -1. Rooting this path at an endpoint gives (1,0); rooting at its middle gives (0,1). Thus the graft maps are

    adjacent output: C(A,B)=(B-A,-2A),
    opposite output: O(A,B)=(-A,B-2A).

Appending four pendant vertices after the adjacent graft retains C and ends at a leaf. Appending two after the opposite graft gives S=P^2 O, where

    S(A,B)=(A,2A-B),      S^2=I.

These are graph operations, not symbolic inverses. Every application starts at a leaf, uses a fresh square, and ends at a leaf. The identified input vertex has degree three, and the square output has degree three after the pendant extension. All other fresh vertices have degree at most two. A pendant step P also preserves the maximum degree bound and leaf-root invariant.

## 3. Exact binary descent

Obtain (A,B)=(1,Q-1) by reversing a finite list of valid graph operations.

Consider a desired pair (a,b), with a odd and b even. If b is nonzero put c=b/2. Then the integral vectors

    x=(-c,a-c),       y=(c-a,c)

satisfy C(x)=(a,b), C(y)=S(a,b). Moreover y is the negative of x with its two coordinates exchanged. The coordinates of x have opposite parity, since their difference is odd. Let u be formed from their absolute values, putting the odd coordinate first and the even coordinate second. One of x,y belongs to the four-element orbit {P^j u: j=0,1,2,3}: rotation gives both signs and the two orders, and the extra negative swap supplies the other sign pattern. This remains true if one coordinate is zero. Therefore there is a graph word of at most three pendant steps, then C, then optionally S, mapping u to (a,b). No graph inverse is assumed.

Starting with (a,b)=(1,Q-1), the first u has consecutive nonnegative coordinates: their unordered values are |c| and |1-c|, which differ by one for every nonzero integer c. If Q=1 the target is already (1,0). At every subsequent reverse step u=(a,b) has a positive odd coordinate, a nonnegative even coordinate, and |a-b|=1. If b=0 this forces a=1. Otherwise b>=2 and c=b/2>=1. Since a=b+1 or b-1, the new unordered coordinates are c and c+1 or c-1, respectively. Again they are consecutive nonnegative integers. If M=max(a,b)>1 then the new maximum is at most ceil(M/2), strictly smaller than M. Thus the recursion terminates at (1,0) after at most

    L=1+ceil(log_2(|Q-1|/2+1))

steps for Q!=1 (and no steps for Q=1). This is a binary-size construction even for enormous Q, not a search in an unbounded state space.

Realize (1,0) by a 3-vertex path rooted at an endpoint, obtained by P^2 from a single vertex. Reverse the recorded list, applying the appropriate P^j,C and optional S each time. Every step adds at most 3+7+5=15 vertices and at most two square blocks. There are at most 3+15L vertices, at most 2L cycles, and at most 2+17L edges. The graph is a chain of edge and square blocks (separated by paths), remains subcubic and bipartite, and ends at a leaf. Its final state is exactly (1,Q-1,-1). This proves the theorem, including the logarithmic bounds.

## 4. Executed independent finite checks and scope

The standard-library [constructor and block-DP checker](../sims/subcubic-square-signed-seeds-agent20.py) constructs every odd Q between -1001 and 1001 and the twenty values +/-2^k +/-1 for k=64,128,256,512,1024. It independently reconstructs all blocks from the actual edge list by Tarjan DFS, checks simple connected bipartite structure, leaf mark, subcubic degrees and exact edge/square block forms, and computes all three signed states by local subset summation on the block tree without using the arithmetic maps. There are 1,022 exact targets, two additional full-graph subset checks, largest order 8,219, largest step count 1,025, and largest cycle count 1,028. All pass. The analytic proof, not this finite run, establishes all Q.

The earlier unrestricted odd-value theorem is due to Alikhani, *The Domination Polynomial of a Graph at -1*, Graphs and Combinatorics 29 (2013), DOI 10.1007/s00373-012-1211-x. The previous Agent 20 theorem imposed chordal bipartiteness, degree four and treewidth two using noncactus K2,3 and a seven-vertex block. This construction strengthens the structural restrictions simultaneously and replaces ternary scaling and translations by two square grafts and consecutive-integer binary descent. It is an exact new derivation relative to the repository; external priority and independent review remain open. No original-problem count change. The source existence question of Alikhani--Griswold arXiv:2608.00109v1, Sec. 4 item 1, is addressed by separate uniform candidates; actual root realization in bounded-degree or cactus graphs is still a different obligation.
