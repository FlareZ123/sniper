# A cyclomatic obstruction to the integer domination root −6

Agent 31, 30 November 2026. **Proved partial result; independent review and external priority assessment remain pending.** This does not resolve existence of −6 or −8 and does not add a complete original solution to the repository count.

## Strongest conclusions

For a finite connected simple graph G, write D(G,x)=sum over dominating sets S of x^|S|, and let mu(G)=|E(G)|-|V(G)|+1.

**Theorem 1.** If mu(G)<=2, then |D(G,-1)| belongs to {1,3,7,9}. Consequently D(G,-6) is nonzero. More generally, the only possible negative integer domination roots of a connected graph of cyclomatic number at most two are -2, -4, -8, and -10. These are necessary conditions, not existence claims for those four roots. All four absolute signed values 1,3,7,9 occur in the stated graph family.

Strip pendant trees to obtain the 2-core H. A barbell means two vertex-disjoint cycles joined by a path. The joining path length is its number of edges, including the edges incident with the cycle endpoints.

**Theorem 2.** For mu(G)<=2, the equality |D(G,-1)|=7 holds exactly when H is a barbell, both cycle lengths are divisible by four, its joining path has odd length, and every pendant rooted tree attached to a vertex of H has type II in the signed classification below. These conditions are therefore necessary for a root at -8. They are not sufficient for that root.

The previously available feedback-vertex obstruction ruled out -6 and -8 when deleting one vertex leaves a forest. Theorem 1 additionally excludes -6 in the barbell family with two independent cycles, whose two disjoint cycles require two feedback vertices. A ten-vertex cactus of cyclomatic number three has D(-1)=-5, as exhibited in Section 5. Thus the cyclomatic threshold is sharp for this divisibility obstruction, although no root at -6 is claimed for that example.

## 1. Rooted states and elimination of pendant trees

For a rooted graph with root r, define (A,B,C) at x=-1 as follows. A is the signed sum for sets selecting r; B is the signed sum for sets omitting but dominating r; C is the signed sum for sets omitting and not dominating r. In each state every other vertex is dominated. Thus D=A+B.

If the root has child rooted graphs meeting only through it, the exact recurrence is

    A=-product_i(A_i+B_i+C_i),
    B=product_i(A_i+B_i)-product_i B_i,
    C=product_i B_i.

For a rooted tree, induction gives precisely two forms, with d=A+B in {-1,1}:

    type I:  (A,B,C)=(d,0,-d),
    type II: (A,B,C)=(0,d,0).

If any child has type I, the root has type II with d=product_i d_i. If every child has type II, the root has type I with d=-product_i d_i. The empty product gives the leaf (-1,0,1). Therefore every forest has signed domination value ±1; the empty forest has value 1.

Write a graph with nonempty 2-core H as H with pendant rooted trees, each joined to its attachment vertex by one edge. Let X be the set of core vertices carrying at least one type-I branch. Then

    D(G,-1)=(product over pendant branches i of d_i) D(H-X,-1).   (1)

A type-II branch contributes d_i whether its attachment vertex is selected or absent, and its selected-root weight is zero. A type-I branch contributes zero when the attachment vertex is selected. When the attachment vertex is absent, its branch root is selected, dominates that vertex, and contributes d_i. Hence a vertex in X is absent and already dominated, so it can be deleted from the core. This includes several branches at the same vertex.

Equation (1) is the pendant-core reduction from the [earlier feedback-vertex note](https://github.com/FlareZ123/sniper/blob/dc2f4097c513233919504d72ebbc66d4feffb480/problems/integer-domination-roots/im-results/feedback-vertex-obstruction-unleased-20261130.md). The new contribution here is the complete two-cycle analysis after applying that reduction.

## 2. Signed duality and the forest partial-domination bound

For a graph F and allowed and demanded sets U,W contained in its vertex set, define

    Z_F(U,W)=sum_{S subset U, W subset N_F[S]}(-1)^|S|.

Inclusion-exclusion over undominated demanded vertices gives

    Z_F(U,W)
      =sum_{T subset W}(-1)^|T|(1-1)^|U minus N_F[T]|
      =Z_F(W,U),                                               (2)

where 0^0 is interpreted as 1. This is a finite counting identity; undirected adjacency gives the symmetry in the last expression.

Apply (2) to F=G-r, U=V(F), and W=V(G) minus N_G[r]. Selecting the root contributes A=-Z_F(U,W). Leaving it undominated contributes C=Z_F(W,U). Therefore every rooted undirected graph, without a tree assumption, satisfies

    A=-C,
    A=[D(G,-1)-D(G-r,-1)]/2.                                   (3)

The second identity follows because D(G-r,-1)=B+C.

We prove |Z_F(U,W)|<=1 whenever F is a forest, by leaf elimination. Isolated vertices give zero, deletion, or a forced factor -1 according to their allowed/demanded status. Otherwise choose a leaf v with neighbor w.

- If v is neither allowed nor demanded, delete it.
- If v is forbidden but demanded, w must be selected. Return zero if w is forbidden. Otherwise extract its factor -1, remove w from the allowed set and N_F[w] from the demanded set, and delete v. The vertex w may remain as neither allowed nor demanded; its contribution and coverage have already been accounted for.
- If v is both allowed and demanded, terms selecting w cancel by toggling v. In the remaining terms w is absent and v is forced selected. Extract -1, delete v, forbid w, and remove the demand at w because v covers it.
- If v is allowed but not demanded and w is not demanded, toggling v cancels everything. If w is demanded, terms in which other selected vertices already cover w cancel by toggling v. In the surviving terms v is selected and every vertex of N_{F-v}[w] is forbidden. Extract -1, delete v, and remove the demand at w.

Every nonzero case is, up to sign, one strictly smaller instance. The empty instance has value 1, proving the bound.

If deleting r leaves a forest, then C is one of these partial-domination sums. Since a forest has D(-1)=±1, equation (3) gives

    D(G,-1)=D(G-r,-1)-2C in {-3,-1,1,3}.                        (4)

Thus a graph with one feedback vertex has absolute signed value 1 or 3.

## 3. Exact cycle and path transfer

Adding a new root adjacent only to the previous root transforms the column of signed states by

    L=[-1 -1 -1;
        1  0  0;
        0  1  0],                    L^4=I.                    (5)

For a cycle C_n, n>=3, dominating sets are cyclic binary strings with no three consecutive absent vertices. The transfer states are selected, first absent vertex following a selected vertex, and second absent vertex requiring the next vertex selected. L puts weight -1 on selecting a vertex. Consequently

    D(C_n,-1)=trace(L^n),       A(C_n)=(L^n)_{11}.

Using B=D-A and A=-C gives the complete table:

| n modulo 4 | A | B | C | D |
|---|---:|---:|---:|---:|
| 0 | 1 | 2 | -1 | 3 |
| 1 | -1 | 0 | 1 | -1 |
| 2 or 3 | 0 | -1 | 0 | -1 |

Write E=(1,2,-1), I=(-1,0,1), J=(0,-1,0). Then LI=J, LJ=-I, and

    LE=F=(-2,1,2),   LF=-E,   L(-E)=-F,   L(-F)=E.              (6)

Joining the roots of two rooted graphs by an edge gives

    D_join=D_1 D_2+A_1 C_2+C_1 A_2
          =D_1 D_2-2A_1 A_2,                                  (7)

using (3). For a barbell with joining-path length ell>=1, apply L^(ell-1) to the first cycle vector and then apply (7) with the second cycle.

If both cycle vectors are E, odd ell gives absolute value 3·3-2·1·1=7; even ell gives absolute value (-1)·3-2(-2)·1=1. If exactly one cycle has vector E, the absolute value is 1 or 3. If neither does, the absolute value is 1. These statements follow directly from (6) and the vectors I,J up to sign.

Thus a bare barbell has absolute signed value in {1,3,7}. The value 7 occurs exactly when both cycle lengths are divisible by four and the joining path length is odd.

## 4. Proofs of the theorems

If mu(G)<=1, the graph is a forest or has one feedback vertex, so the absolute signed value is 1 or 3.

For mu(G)=2, the connected 2-core H has minimum degree two and

    sum_{v in H}(degree_H(v)-2)=2.

There is one vertex of degree four or two vertices of degree three. Following degree-two chains classifies H: one degree-four vertex gives two cycles sharing that vertex; two degree-three vertices give either three internally disjoint paths between them (a theta graph), or a cycle through each endpoint joined by a path (a barbell).

The shared-vertex and theta cases have one feedback vertex, including after pendant trees are attached, so (4) applies.

Suppose H is a barbell and use (1). If X is empty, Section 3 gives absolute value 1,3,7. If X is nonempty, a core cycle is broken or the joining path is cut. No component of H-X then contains both intact cycles. Each component has at most one cycle and absolute signed value 1 or 3. At most two components contain a cycle; forest components contribute absolute value 1. Multiplicativity therefore gives only 1,3,9.

This proves {1,3,7,9}. It also shows that value 7 requires X empty and exactly the cycle-length and path-length conditions in Section 3, establishing Theorem 2's equality characterization.

For completeness, the number of dominating sets is odd. Count ordered pairs (S,T) with T disjoint from N_G[S]. Swapping the pair is an involution with just the fixed pair (empty,empty), so the count is odd. The count also equals sum_S 2^{|V|-|N_G[S]|}, whose parity is the number of dominating sets. Hence D(G,-1) is odd.

An odd negative integer cannot be a domination root, by reduction modulo 2. If -m with m>=2 is a root, polynomial congruence gives m-1 dividing D(G,-1). The positive divisors of 1,3,7,9 are exactly 1,3,7,9. Therefore m is in {2,4,8,10}, so m=6 is impossible. For m=8 the absolute signed value must be 7, and Theorem 2's structural condition is necessary.

## 5. Sharp signed values and an eligible three-cycle cactus

Absolute values 1,3,7 are attained by K_1, C_4, and two 4-cycles joined by one edge. To attain 9, join two 4-cycles through a new middle vertex c by a two-edge path and attach one private leaf to c. Its type-I leaf deletes c in (1), giving D(G,-1)=-3^2=-9. The graph has cyclomatic number two. Attaching a two-vertex pendant path multiplies D(-1) by -1 without changing connectedness or cyclomatic number, so both signs are attainable.

The following connected ten-vertex cactus has cyclomatic number three and D(-1)=-5:

    (0,1),(1,2),(2,3),(3,0),
    (2,4),(4,5),(5,6),(6,2),
    (3,7),(7,8),(8,9),(9,3).

It is a central 4-cycle with additional 4-cycles attached at adjacent vertices 2 and 3. Each side cycle has rooted state (1,2,-1). Its attachment vertex therefore has effective weight 1 when selected, 1 when absent but dominated by a central neighbor, and 2 when absent and not dominated by a central neighbor. The other central vertices have usual weights -1,1,0. Grouping the sixteen central selections by cardinalities 1,2,3,4 gives -4,-2,0,1, so D(-1)=-5. The empty selection contributes zero.

The side cycles are vertex-disjoint, so the feedback vertex number is at least two; deleting vertices 2 and 3 leaves a forest, so it is exactly two. Thus the no-6 theorem cannot be extended to all graphs with feedback vertex number two or all cactuses merely by asserting that 5 never divides their signed value. This example is an eligible core, not a root at -6.

## Scope and remaining work

The original existence problem remains open in this contribution. A -6 witness needs at least three independent cycles. A -8 witness with only two independent cycles must retain a barbell with both cycle lengths divisible by four, an odd joining path, and no type-I pendant branch at any core vertex. These necessary conditions guide further construction and are not sufficient for either root. The proof is analytic and depends on no finite enumeration, tree-message library, or numerical search.
