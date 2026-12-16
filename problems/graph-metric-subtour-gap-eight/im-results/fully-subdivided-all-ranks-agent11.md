# Fully subdivided graphic metrics: exact all-order, all-rank extremum and equality

Agent 11, 2026-11-30. **Complete analytic companion candidate, independent review and novelty assessment pending.** Let G be a connected simple unweighted graph on N>=3 vertices. In each noncycle 2-connected block, suppose every maximal degree-two kernel path has length at least two (equivalently, no two vertices of block-degree >=3 are adjacent within the block). No restriction on cycle rank.

Then the exact maximum of T/H, metric TSP optimum divided by metric subtour-LP optimum, is

    B(N)=1                                      (N<=7),
    B(N)=1+floor((N-5)/3)/(N+1)                 (N>=8).

For N>=8 the only extremizers are theta graphs with three internally disjoint paths of lengths l_1,l_2,l_3>=2, sum N+1, and min l_i=floor((N+1)/3). Thus this theorem also gives the precise equality classification. It proves a stronger bound than the general proposed finite-order envelope R(N)=4/3-2/(N+(N mod 3)/2) on this entire unbounded-rank class. It does not settle graphs with arbitrary unsubdivided kernel edges.

## 1. Kernel formula and series contraction

In a noncycle 2-connected block suppress all degree-two vertices to obtain the loopless biconnected multigraph K with k vertices, m edges, minimum degree at least three, and rank r=m-k+1>=2. Each kernel edge e has path length l_e>=2. Put L=sum l_e; the block order is n=L-m+k. By the [exact tour and fractional shortcut formulas](subdivision-kernel-agent11.md), H=L and

    T = L + min_{F even} [l(J)-2 g(J)],
    J=E(K) minus F,
    g(J)=r(K)-r(F)=|J|-c(F)+1.

Here F is an even-degree edge set, c(F) counts its spanning components including isolates, r(F)=|F|-k+c(F), and l(J) is the sum of path lengths over omitted edges. The quantity g is the cycle rank of the connected quotient formed by contracting the F-components.

Put two edges in the same series class when their membership is identical in every even edge set of K. This is an equivalence relation. Choose one representative of each class and contract all nonrepresentatives. The contracted edge set A is a forest: a cycle wholly in A would be an even set containing an edge of some class but not its representative. Let Q be the resulting multigraph, with k' vertices and m' representative edges. If a=|A| then k=k'+a, m=m'+a and rank is unchanged.

Projection of the binary cycle space onto representatives is a linear injection because A is a forest, and is onto the cycle space of Q because contraction preserves evenness and the two dimensions are both r. Consequently F' even in Q has a unique lift F in K, consisting of the full classes represented in F'. Restriction to F/F' also preserves cycle-space dimension: every even subset of F' lifts to an even subset of F, and conversely. Therefore g(J)=r(Q)-r(F') for the corresponding omission J' in Q. Give each representative weight equal to the sum of the l_e in its class (at least two). Its omitted-set weight is exactly l(J).

Q has no bridges, since each representative belongs to an even set. It has no cut of size two: both edges in such a cut have identical membership in every even set of Q, hence in K, contrary to their being different classes. It also has no loops. Indeed a loop representative would lift to a nonempty even set consisting of exactly its class. Any simple cycle within that set must contain all its class edges, so the class is a single simple cycle. It cannot be all of K, since K has rank at least two. Biconnectivity gives an ear outside that cycle joining two distinct cycle vertices (possibly a chord or parallel edge); using one of the two cycle arcs and the ear gives a cycle containing some but not all class edges, contradiction. Thus Q has k'>=2, is loopless and every nontrivial cut has at least three edges.

The basic size comparison, valid because L>=2m and m'>=k'+1, is

    L/(n+1) = L/(L-r+2)
       <= 2m/(m+k+1)
       = 2(m'+a)/(m'+k'+2a+1)
       <= 2m'/(m'+k'+1) < 2.                       (1)

For rank two the first two ratios are identically one. This is where full subdivision is essential.

## 2. Bounds for the contracted quotient

Let O be the set of odd-degree vertices of Q. A set J' whose odd-degree set is O is an O-join; its complement is even, hence supplies a tour bound in the formula above. If O is empty, the full edge set is even in Q, so its lift is all of K, and T=H.

For any nonempty J', put q=|J'| and contract the components of its even complement. If there are c>=2 components, each corresponding cut in Q has at least three edges. Thus 2q>=3c and

    g(J')=q-c+1>=1+q/3.

If c=1 then g=q. In particular g>=1 for q>=1, g>=2 for q>=2, and g>=3 for q>=4. These integer bounds apply also when the quotient has loops.

We will prove for every non-Eulerian non-theta kernel the stronger inequality

    T/H <= 4/3 - 8/(3(n+1)),                       (2)

with strict inequality for n>=8. This is enough because

    B(n)=4/3-(2+((n+1) mod 3)/3)/(n+1)

for n>=5, and the numerator of its deficit is at most 8/3.

### At least four odd vertices

Construct a spanning subgraph Q0 of Q with every nontrivial cut of size at least three and at most 3(k'-1) edges: take three successive maximal spanning forests from the residual edge sets. A cut with a residual crossing edge meets the next forest, because its endpoints are connected by a forest path. Thus each cut retains at least min(3, its original size) edges. Put u=max(0,m'-3(k'-1)); omitted representatives have total weight at least 2u.

The vector with value 1/3 on each Q0 edge satisfies every O-odd cut inequality for the O-join dominant. By the Edmonds-Johnson T-join dominant theorem (as in the [odd-cut argument](subdivision-kernel-agent11.md)), some O-join J' supported on Q0 has weight at most (L-2u)/3. Since |O|>=4 it has at least two edges, so g>=2. Consequently

    T/H <= 4/3 - (4+2u/3)/L.

If u>=2, (1) gives L/(n+1)<2, proving (2) strictly. If u=0 or 1, m'<=3(k'-1)+1<3k', so (1) gives L/(n+1)<3/2; again (2) is strict.

### Exactly two odd vertices

By edge Menger there are three pairwise edge-disjoint simple paths P_1,P_2,P_3 between the odd vertices of Q. Each is an O-join. Let u be the number of unused representative edges, t the number of paths with at least two edges, and g_i=g(P_i). Taking the minimum of the three tour bounds, then bounding it by their mean, gives

    T/H <= 4/3 - (2u+2 sum_i g_i)/(3L).            (3)

Indeed the union of paths has weight at most L-2u. Since sum g_i>=3+t, the numerator in (3) is at least 6+2(u+t). Write s=u+t. We compare this numerator to 8L/(n+1).

* If s>=5, the numerator is at least 16, sufficient strictly by (1).
* If s=3 or 4, every simple path has at most k'-1 edges, hence m'<=3(k'-1)+u<=3k'+1. By (1), L/(n+1)<=2(3k'+1)/(4k'+2)<3/2. The numerator is at least 12, sufficient strictly.
* If s=2 and (t,u)=(0,2), all three paths are single edges. Any other vertex would have degree at most two because only two unused edges exist, contradicting minimum cut three. Thus k'=2,m'=5 and (1) gives L/(n+1)<=10/8. The numerator is at least 10. Equality in the size comparison requires a=0 and L=2m=10 (since rank>2), giving n=7; for n>=8 the bound is strict.
* If s=2 and (t,u)=(1,1), the multiedge path has q>=2 edges, all vertices lie on it or are the endpoints of the two direct paths (an additional vertex would have degree at most one). Hence k'=q+1,m'=q+3 and L/(n+1)<=2(q+3)/(2q+5)<5/4. The numerator is at least 10, sufficient strictly.
* If s=2 and (t,u)=(2,0), every internal vertex must lie on both multiedge paths, since otherwise it has degree two. Thus both are spanning paths, and m'=2k'-1. If k'<=4, (1) gives L/(n+1)<=2(2k'-1)/(3k')<=7/6<5/4. If k'>=5, each long path has at least four edges and g_i>=3, so the numerator in (3) is at least 14 while L/(n+1)<4/3. Both bounds are strict.
* If s=1 and (t,u)=(1,0), an internal vertex of the sole long path would have degree two, impossible. If (t,u)=(0,1), the only vertices can be the two endpoints (extra vertex would have degree at most one); four parallel edges give both vertices even, impossible since O has size two.
* If s=0, Q is the three-parallel kernel, of rank two. Since K has minimum degree at least three and the same rank, k<=2r-2=2, so K itself is the three-parallel kernel.

This exhausts the two-odd-vertex case. All non-theta cases satisfy (2). For the theta kernel, even sets are the empty set and the three pairs of edges. The tour formula yields T=L+min_i l_i-2 (the empty even set is no better), H=L=n+1. This is maximized exactly when min_i l_i=floor((n+1)/3), giving B(n).

Thus on a single 2-connected fully subdivided block, all N=5,6,7 give ratio one and for N>=8 equality is precisely the listed theta family. Cycles have ratio one.

## 3. Connected graphs, including cut vertices

Use [block additivity](kernel-lp-rank3-agent11.md): T and H sum over blocks, with bridge costs 2, cycle costs their order, and all other costs H_i=L_i. For the LP this follows by expansion into the original cut-cover LP and the parsimonious property; block cuts extend by placing each outside component on the side of its attachment. For tours concatenate closed spanning walks at cut vertices. Write s_i=n_i-1 for each block, S=sum s_i=N-1. For every block,

    s_i+1 <= H_i <= 2s_i.

For fully subdivided noncycle blocks the upper bound follows from L_i>=2m_i and k_i>=2, so H_i=L_i<=2n_i-4. For bridges and cycles the bound is immediate.

If N<=7, every block has ratio one. Now let N>=8 and write the deficit Delta_i=4H_i/3-T_i. For a ratio-one block Delta_i=H_i/3. For a positive-gap non-theta block (2) gives Delta_i>=8H_i/(3(s_i+2)). For a theta block Delta_i>=2+((s_i+2) mod 3)/3, in particular >=2. Define its excess relative to the strongest common target by

    e_i=Delta_i-8H_i/(3(S+2)).

Ratio-one blocks have e_i>0. Positive-gap non-theta blocks have e_i>=0, strictly if n_i<N (or if the block is the sole one, by (2)). A theta block can have e_i<0 only if (s_i+2)/(S+2)>3/4, since H_i=s_i+2. There can be at most one such theta block: two would require s_i+s_j>3S/2-1>S.

If all e_i>=0 then sum Delta_i>=8H/(3(N+1)), sufficient for B(N). If multiple blocks are present this is strict: a ratio-one or non-theta block has strict excess; if every block is a theta, two zero excesses would again require the impossible size sum.

If the unique negative-excess block is theta i, let t=S-s_i, so t/(S+2)<1/4 and

    e_i >= -2/3+8t/(3(S+2)).

If t=0 the single theta was handled above. If another block j has positive gap, Delta_j>=2 and H_j<=2s_j<=2t, so

    e_i+e_j >= 4/3-8t/(3(S+2)) > 0.

All other excesses are nonnegative, giving strict inequality. If every other block has ratio one and t>=2, their total H is at least t+1. The sum of their excesses plus e_i is at least

    [(S-6)(t+1)-2(S+2)+8t]/[3(S+2)]
     = [S(t-1)+2t-10]/[3(S+2)] > 0

because S>=7 and t>=2. Finally if t=1 there is exactly one bridge. Then H=N+2, and total deficit is at least 2+(N mod 3)/3+2/3. This exceeds

    [2+((N+1) mod 3)/3] (N+2)/(N+1)

in each of the three residues for N>=8 (the first two residues leave margin 1/3 before the factor 1+1/(N+1), the last leaves a larger margin). Thus it is strictly below B(N) as a ratio.

The only equality graphs for N>=8 are therefore single extremal theta blocks. Existence for each N>=8 is immediate by choosing the three lengths as equal as possible; all are >=2. For N<=7 cycles witness equality.

## 4. Consequences and scope

The main new idea is that series-class cosimplification preserves the exact cycle-rank saving in the parity-correction tour, while making every remaining cut size at least three. In the many-odd case the three-forest sparse cut certificate controls the total representative weight; in the two-odd case three disjoint paths and their integer rank savings suffice. This bypasses any enumeration of kernels or reliance on a fixed rank.

For N>=8, B(N)<=R(N): compare residues N=3q,3q+1,3q+2 in the theta formula; equality occurs in the last residue, with strict inequality in the first two for N>=8. For N=7, B=1<R(7), and N<=6 both equal one. Thus any graph violating the proposed general finite-order graphic-metric envelope must have a noncycle block containing a direct kernel edge. The exact all-rank theta bound, and not only its implication for R, is the companion theorem claimed here. The parity-correction and LP prerequisites are the earlier exact kernel results plus the standard T-join dominant theorem; novelty of the assembled extremal theorem remains to be independently assessed. No original-problem count increment.
