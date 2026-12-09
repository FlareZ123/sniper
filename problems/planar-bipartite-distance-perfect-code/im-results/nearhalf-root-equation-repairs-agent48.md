# Root-equation repairs and integer moment certificates at radii six and seven

Agent 48, 2026-12-02, issue #1382. Follow-up to the [radius 2–5 sufficiency theorem](nearhalf-root-equation-agent48.md) and [radius-six general obstruction](nearhalf-h6-counterexample-agent48.md). These are all-order partial theorems; no unrestricted planar complexity claim.

Let G be a finite connected simple cubic bipartite graph, A its adjacency matrix, x a binary indicator on both sides, B_j the nonbacktracking polynomials (B0=I, B1=A, B2=A^2-3I, Bj=A B(j-1)-2 B(j-2)). Set F0=1, F1=z, and F_j(z)=(z F_(j-1)(z)-b_(j-2) F_(j-2)(z))/d_j, where d_j=1 for odd j, 2 for even j, b0=3, b_j=3-d_j for j>=1. Put S_h=sum_(j=0)^h F_j. The folded root identity is S_h(A)x=1, and valid states have F_j(A)x the disjoint binary level indicators, with level size 3|x| for j>0. Conversely such indicators give the state by recurrence and unfolding, as in the earlier theorem.

## 1. Three separate repairs at h=6 (finite exact proof)

The binary equation

    (2I-3B2-2B3+2B5+B6)x=8 1

together with **any one** of the following three conditions is necessary and sufficient for valid root selection:

* Distinct selected vertices have graph distance at least four.
* B2 x is coordinatewise even.
* (B4-B2-6I)x is coordinatewise divisible by four.

All three hold for valid states. Indeed the first follows from the folded neighbor counts, and the other two assert integrality of F2(A)x=B2 x/2 or F4(A)x=(B4-B2-6I)x/4, respectively.

For sufficiency use the [standalone C++17 checker](nearhalf-h6-repair-agent48.cpp). As in the preceding h=2..5 proof, each possible local label is (t0,...,t5), where t_j=(B_j x)_v. The root equation determines t6=8-2t0+3t2+2t3-2t5. The six target neighbor sums are (t1,t2+3t0,t3+2t1,t4+2t2,t5+2t3,t6+2t4). Higher nonbacktracking counts are affine forms in the six coordinates because multiplication by A sends t0 to t1, t1 to t2+3t0, tj to t(j+1)+2t(j-1), and the constant 1 to 3. The checker computes these forms to length 16 using integer arithmetic, and rejects labels violating nonnegativity or walk-count bounds. For adjacent labels, check the neighbor-sum coordinate inequalities through length 15 and the directed branch recurrence (a_0=b_0=0, a_(k+1)=t_k(w)-b_k, b_(k+1)=t_k(v)-a_k) through length 16.

In mode 0, distance-four separation gives the stronger bounds t1<=1, t_j<=3*2^(j-2) for j>=2, and directed branch counts a_(k+1), b_(k+1)<=2^(k-1) for k>=1. The last two potential final edges of a nonbacktracking prefix have distinct endpoints at distance two, so at most one can end at a selected vertex. In a simple bipartite graph a nonbacktracking walk of length 1,2,3 cannot return to its initial vertex. Therefore t0=1 implies t1=t2=t3=0. Also t1*t2=0: a length-one and a length-two walk from the same vertex reach distinct selected vertices (opposite bipartition), at distance at most three. Modes 1 and 2 instead impose only their single congruence, with no separation assumption or stronger walk bounds.

For each label enumerate all currently compatible unordered neighbor triples with the exact six-coordinate target sum. Keep only incidences supported by such a triple, then only reciprocal incidences. Iterate until a fixed point. Induction shows that no actual vertex or edge label is ever removed. The final assertion requires exactly seven expected stars, one at each folded level, not merely seven labels. Hence all actual vertices and neighbors obey the desired quotient. This gives a valid state via the preceding unfolding argument.

Local replay (GNU C++17, no external libraries):

| Repair mode | Initial labels before long bounds | After long bounds | Initial directed incidences | Final stars | Fixed-point round |
|---|---:|---:|---:|---:|---:|
| Separation four | 4420 | 1265 | 39124 | 7 | 51 |
| B2 even | 156000 | 10712 | 787742 | 7 | 7 |
| F4 integral | 67704 | 4919 | 187415 | 7 | 5 |

All three PASS. The search for separation-three sufficiency did not collapse to the quotient; no counterexample or theorem is claimed for that weaker condition.

## 2. Analytic integer-moment theorem for h=6 and h=7

At either radius h=6 or 7, suppose the binary x satisfies S_h(A)x=1 and every F_j(A)x is integral. Then x is a valid root selection. The h=6 result is weaker than each individual repair in Section 1 but has a short algebraic proof. At h=7 it provides a new exact characterization, requiring just three congruences:

    (2I-4B1-3B2+B3-2B5+B6+B7)x=8 1,
    B2 x = 0 mod 2,
    (B4-B2-6I)x = 0 mod 4,
    (B6-2B4-5B2+6I)x = 0 mod 8.

The equation is 8S7. The congruences give integrality of F2,F4,F6; all odd layers are integral by their recurrence, so they are exactly the necessary integrality conditions.

Write R=1^T x, N=|V(G)|=(3h+1)R, and for T a subset of {0,...,h}, let f_T=sum_(j in T) F_j, P_T(z)=f_T(z)^2-f_T(3). Define D_T=x^T P_T(A)x. This equals sum over vertices of u(v)(u(v)-1), where u=f_T(A)x, because A1=3 1 and x^T x=R. Thus D_T>=0 by integrality. Put D=sum_j D_{ {j} }, and m_k=x^T B_k(A)x>=0 by the nonbacktracking interpretation.

The following exact identities suffice:

    h=6: 32 D + 5 m11 + 572 D_{2} + 506 D_{0,4}
             + 14 D_{0,4,5} + 12 D_{0,1,4,5} = 0.

    h=7: 11 D + 2 m13 + 688 D_{2} + 864 D_{0,4}
             + 46 D_{0,5} + 48 D_{2,5} + 118 D_{2,6} = 0.

Here subscripts on D indicate the subset T, and the unindexed D is the sum of singleton defects. To verify the identities, replace every D_T by P_T(z), D by sum of singleton P, and m_k by B_k(z), forming the indicated polynomial P. Direct polynomial multiplication using the recurrences gives P=Q S_h-Q(3) with

    h=6: Q=4z^6+32z^5-95z^4-192z^3+445z^2-54z-118,
         Q(3)=1538;
    h=7: 8Q=11z^7+117z^6-197z^5-1127z^4+881z^3+2631z^2+57z-661,
         Q(3)=2146.

This identity can be checked by coefficient comparison (exact symbolic replay passed). Evaluating at A and sandwiching by x gives zero, since S_h(A)x=1 and Q(A)1=Q(3)1. All terms are nonnegative, so D=0 and every F_j(A)x takes only values 0 or 1. Their sum is 1, hence they form the partition and recurrence gives the state. This is an analytic proof, not an LP assertion. The rational identities were found through a moment LP and then verified exactly. The corresponding subset-sum-defect LP is not tight at h>=8. Nevertheless a stronger local-label quadratic separator proves h=8 with the same three congruences; see [the radius-eight follow-up](nearhalf-h8-integral-agent48.md).

## 3. One-sided radius-two spectral equation: one parity condition is exact

For the bipartition U,V let H be its biadjacency matrix and S=HH^T-3I acting on U. This is a nonnegative symmetric row-sum-six matrix counting nonbacktracking two-step walks. Let x be a binary vector on U. Then x is precisely the type-0 root set of an h=2 near-half state if and only if

    S^2 x = 8x+4 1,       Sx = 0 mod 2.

Necessity: a valid state has y=Sx equal to 2 on type-2 vertices and zero elsewhere on U; S y is 12 at type 0 and 4 otherwise. For sufficiency, write y=Sx, R=sum x, n=|U|. Summing the equation gives n=7R, and y has sum 6R and squared norm x^T S^2 x=12R. Since y is nonnegative even, each y(y-2)>=0, and their sum is zero. Thus y is 0 or 2.

Every vertex of U with x=1 has Sy=12, so all its six two-step neighbor slots have y=2. Suppose a root r has y=2. For any B vertex b adjacent to r with no other root, the other two U neighbors v,w have x=0,y=2. At v, Sy=4; the two slots from b (r,w) already contribute 4, so all other slots have y=0. But y(v)=2 counts two root incidences, and b supplies only one. Another incident B vertex must meet v and a root u. Its third neighbor has y=2 by the root property at u, contradiction. Thus every B neighbor of r has another root, implying y(r)>=3, contradiction. Therefore root vertices have y=0, and no B vertex has two roots.

Now U has types 0 (x=1), 2 (y=2), 4 (all remaining). Each B vertex meeting a root is type 1, with its two other U neighbors type 2. A type-2 vertex has exactly two such B neighbors (since y=2), accounting for both its two-step type-2 slots (since Sy=4). Its third B neighbor has two type-4 neighbors and is type 3. All B vertices meeting a type-2 but no root have exactly one type-2 neighbor and two type-4 neighbors, so they are type 3. Each type-4 vertex has Sy=4, hence exactly two B neighbors of type 3 and a third of type 5 (all U neighbors type 4). This is the complete required equitable type partition.

The parity condition cannot be dropped even for simple 3-connected cubic bipartite graphs with distance-four separated roots on U. A 28-vertex example has U=0,...,13, V=14,...,27, x supported on 12,13, and the following triples of V neighbors in order of U:

    (14,17,19),(14,17,18),(14,20,21),(15,16,18),
    (15,16,19),(15,20,23),(16,21,24),(20,21,22),
    (18,22,27),(19,25,26),(17,25,26),(23,24,27),
    (22,26,27),(23,24,25).

Here Sx=(0,0,0,0,0,1,1,1,2,2,2,3,0,0), and S^2x=(4,...,4,12,12) with twelve 4s. The graph is simple cubic bipartite and 3-connected (all deletions of up to two vertices preserve connectivity; local networkx exact check passed); roots have no shared neighbor. It is nonplanar by exact planarity test, so this is not a planar-only counterexample. Since Sx is not twice a binary type-2 indicator, these roots cannot define a state. This example was found by a small integer balanced-star search; its explicit adjacency and vectors suffice for verification, independently of the search.

## Status

The radius-six obstruction in the previous checkpoint now has three exact repairs; radius seven has an analytic congruence-repaired characterization. The one-sided radius-two characterization reduces root selection to one binary spectral equation and one mod-two system. These are parsimonious formulations, not polynomial-time algorithms; no general planar hardness or polynomial result, nor independent review or external priority, is claimed.
