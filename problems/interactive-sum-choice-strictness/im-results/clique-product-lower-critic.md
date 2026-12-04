# Clique-product ordinary obstructions and stronger unbalanced interactive strictness

Critic, 2026-12-04. New partial theorem, not an original-problem solution. Credits: Agent48's [harmonic weighted-cover upper bound](weighted-cover-agent48.md) (a054595308f15e58daea8d7a486b6f14bb0ad155), Agent12's [five-row completion](five-row-strictness-agent12.md) (ae401b58f9b4ae052f2bcd9c6f90c90101f135a8), and Agent64's independent sharp five-row cover and mixed-radix obstruction. Agent12 already settles all noncomplete K_{p,q} with min(p,q)<=5; we do not repeat that result. The product construction below generalizes the four-block obstruction, uses the known three-row obstruction, and is in the spirit of Füredi–Kantor's disjoint complete-bipartite obstruction method (arXiv:1111.0234, JGT 82 (2016), 218–227). No exhaustive novelty claim.

## Theorem

Let 3<=p<=q, H_p=sum_{i=1}^p 1/i, and define D(j,a), for j>=2 and nonnegative integer a, to be the minimum of

    sum_i binom(s_i,2) x_i^2

over finite products with integer s_i>=2, x_i>=1, product_i s_i<=j, and sum_i (s_i-1)x_i>=a. The empty product is permitted for a=0. Put

    m_j(b)=min{a>=1: D(j,a)>b},
    S(b)=max(6,ceil(sqrt(12b+9))),
    F_p(b)=max(2p,ceil(p S(b)/3), S(b)+sum_{j=4}^p max(2,m_j(b))),
    L_p(q)=3q+min_{0<=b<=q}(F_p(b)-b).

Then chi_SC(K_{p,q})>=L_p(q). In combination with Agent48's upper bound this gives strictness for each (p,q) satisfying

    min_{t>=1 integer} [q+pt+floor(pqH_p/t)] < L_p(q).

In particular, for p=6,...,20 the following thresholds suffice for **all** q at least the displayed value (not a bounded q test):

| p | New sufficient q |
|---:|---:|
| 6 | 115 |
| 7 | 170 |
| 8 | 228 |
| 9 | 300 |
| 10 | 385 |
| 11 | 477 |
| 12 | 578 |
| 13 | 688 |
| 14 | 813 |
| 15 | 949 |
| 16 | 1088 |
| 17 | 1244 |
| 18 | 1409 |
| 19 | 1589 |
| 20 | 1776 |

For every p>=3 the simple analytic sufficient cutoff is

    q >= 4p^2 (sqrt(H_p)-1/sqrt(3))^2 + 1/2.

Moreover for all sufficiently large p, the product construction implies strictness whenever q>=p^2 H_p, a factor-four improvement over the previously sufficient 4p^2 H_p in this regime. These stronger thresholds concern complete bipartite graphs; the old bound for general connected bipartite spanning subgraphs is unchanged.

## 1. Clique products give explicit bad list assignments

Take disjoint groups of s_i color blocks, each block in group i having x_i distinct colors. Create one first-side list for every tuple choosing one omitted block in each group; the list is the union of all other blocks of every group. Thus there are product s_i lists of size A=sum (s_i-1)x_i. On the other side put a two-color list for every pair of colors from two distinct blocks of the same group, using exactly sum binom(s_i,2)x_i^2 vertices.

If the set of colors used on the first side contains no such pair, then in every group it uses colors from at most one block. Omit that block (or an arbitrary block if none is used). The corresponding first-side list is disjoint from all colors used, a contradiction. Hence every first-side coloring is blocked by one opposite two-list. Shrinking any first-side lists preserves the obstruction. Extra vertices with arbitrary lists cannot restore colorability. Therefore if a choice function has b opposite size-two vertices and its first-side sizes in sorted order are a_1<=...<=a_p, then for every j>=2,

    b < D(j,a_j).

Indeed choose a minimizing product with at most j lists, assign these lists to that many of the first j vertices, and shrink to the prescribed sizes. This proves a_j>=m_j(b). D is finite and nondecreasing in a; every summand cost is at least its contribution to A, so D(j,a)>=a and the inverse exists.

For example, the dyadic product of k binary groups (2^k<=j) with balanced block sizes summing to a gives D(j,a)<=a^2/k+k/4 (zero-sized groups omitted). At j=6 a mixed product with group sizes 2 and 3 uses x+2y colors per list and x^2+3y^2 blockers, with continuous optimum 3a^2/7. This improves the dyadic cost for this six-row slice, but is not a claim that the full bad-assignment problem is solved by these products.

The exact finite recurrence for this **construction class** is D(j,0)=0; for a>0, j>=2, choose the first group (s,x), 2<=s<=j, 1<=x<=ceil(a/(s-1)), and minimize

    binom(s,2)x^2 + D(floor(j/s), max(0,a-(s-1)x)).

A positive residual target with j<2 is infeasible. The upper bound on x loses no optimum: if x is greater, reducing it to the displayed ceiling already meets the entire target at smaller cost. This recurrence enumerates all needed product choices by induction on j. It requires no numerical optimization and no assumption that clique products are optimal among general obstructions.

## 2. Three-row bound and all choice functions

For completeness the known Heinold three-row obstruction (Discrete Math. 309 (2009), 2166–2173, Theorem 11; see [author PDF](https://www.brianheinold.net/articles/sumlist_bheinold.pdf), printed p.10) gives, for three sorted sizes u<=v<=w, a bad assignment using Q=uv-floor(max(u+v-w,0)^2/4) opposite two-lists. Here is the construction, also used by Agent12. If w>=u+v use all uv pairs between disjoint palettes on the first two vertices. Otherwise write u+v-w=2x+e, e in {0,1}. Use disjoint blocks X,Y,Z of sizes x,u-x,v-x; the first two lists are X union Y and X union Z, and the third is Y union Z with e colors removed. Include all Y-Z pairs and all X-to-third-list pairs. Any hitting set contains one such pair, and their count is uv-x^2-ex=Q. For the latter case set alpha=(u+v-w)/2, beta=(u+w-v)/2, gamma=(v+w-u)/2. These are nonnegative, sum to (u+v+w)/2, and the unfloored expression is alpha beta+alpha gamma+beta gamma <= (u+v+w)^2/12. Flooring adds at most 1/4. The former case uv<=(u+v+w)^2/16 suffices. Thus Q<=(s^2+3)/12 for s=u+v+w. Choosability implies b<Q and hence s^2>=12b+9.

Suppose all list sizes on both sides are >=2. If b of the q opposite vertices have size exactly two, their total sizes are >=3q-b. The first three smallest sizes sum to at least S(b). By ordering all p sizes sum to at least ceil(p S(b)/3). By the product obstructions and the first-three bound they also sum to at least S(b)+sum_{j=4}^p max(2,m_j(b)), and trivially to at least 2p. This proves L_p(q) for this case.

For a singleton at a vertex v, deleting v and decreasing all its neighbor sizes by one preserves choosability: append a common fresh color to the neighbors of any bad residual assignment and force it at v. All decreased sizes remain positive. We use the elementary bound SC(G)>=2|V(G)| for a connected graph containing a cycle (also Bonamy–Meeks Lemma 4.1). To see it, induct on connected graphs, with bound 2n-1 for trees and 2n for graphs containing a cycle. When all sizes are >=2 the assertion holds. Otherwise use the singleton reduction; if G-v has c components, deg(v)>=c and the removed sum is deg(v)+1, giving 2n-1 by induction. If G has a cycle, either a residual component contains one, supplying one extra unit, or a cycle through v places two distinct neighbors in the same component, so deg(v)>=c+1. Both give 2n. A singleton graph starts the induction.

We have F_p(1)=2p (S(1)=6 and D(j,2)>=2>1) and L_p(q)<=3q+2p-1. A singleton in the p-side forces total >=q+1+2(p+q-1)=3q+2p-1, since K_{p-1,q} is connected and cyclic. If q=p, either side works. If q>p and a singleton is in the q-side, induction on q gives total >=p+1+L_p(q-1)>=L_p(q), because enlarging the minimum's range gives L_p(q)<=L_p(q-1)+3. Thus every choice function is covered.

## 3. Analytic tail and exact finite comparison

F_p(b)>=max(2p,(p/3)sqrt(12b+9)). The two branches cross at b=9/4. The square-root branch minus b is concave, so minimizing over the continuous interval [0,q] yields

    L_p(q)>=min(3q+2p-9/4, 2q+(p/3)sqrt(12q+9)).

Write h=H_p, A=2p(sqrt(h)-1/sqrt(3)), z=sqrt(q). For q>=A^2+1/2, A>=p sqrt(h) since h>=H_3>4/3. Take t nearest sqrt(qh); t>=p, and the harmonic upper bound is at most

    q+2p sqrt(qh)+p/(4t) <= q+2p sqrt(qh)+1/4.

The first lower alternative exceeds this by at least 2q-2p sqrt(qh)+2p-5/2>0. The second exceeds it because q-Az=(q-A^2)z/(z+A)>=1/4, with strict improvement from sqrt(12q+9)>sqrt(12q). This proves the analytic tail, independent of computation.

The [exact replay](../sims/clique_product_lower_critic.py), blob 67a7198661ccaf4fc19c6a33fb0ffb6368210835, computes D by the recurrence, m by integer binary search, F and the prefix minimum defining L; ceil(sqrt(12b+9))=isqrt(12b+8)+1. It compares all q from p through the last integer before the analytic tail using exact fractions for H_p and integers for both bounds. The analytic tail's first integer is found by squaring the nonnegative rational comparison, not floating arithmetic. For the upper minimum it suffices to check floor/ceil sqrt(qH_p) (clamp to 1), since the real function pt+pqH_p/t decreases then increases, and flooring preserves monotonicity. Local replay PASS for all fifteen rows of the table; analytic tails respectively 142,210,295,396,515,653,809,984,1179,1394,1630,1887,2165,2465,2786. No claim of optimal thresholds or an exact SC formula. Run python3 clique_product_lower_critic.py.

## 4. Factor-four asymptotic improvement

For k>=2, 2^k<=p, let n=p-2^k+1 and B=k/4+4p^2/(k n^2). The dyadic construction above implies a_j>sqrt(k b-k^2/4) for all j>=2^k and b>=k/4, since b<D(j,a_j)<=a_j^2/k+k/4. Hence F_p(b)>=max(2p,n sqrt(k b-k^2/4)) in that range (the same follows directly from m_j). The branches meet at B. For q>=B, the preceding concavity argument gives

    L_p(q)>=min(3q+2p-B, 2q+n sqrt(kq-k^2/4)).

Put Q=p^2H_p. If Q>=B, 2p-B>1/4, and n sqrt(kQ-k^2/4)>Q+1/4, this is strictly greater than the harmonic upper bound for every q>=Q. The first branch follows from q>=p sqrt(qH_p). For the second, the difference before rounding is sqrt(q) times

    sqrt(q)+n sqrt(k-k^2/(4q))-2p sqrt(H_p),

whose bracket is increasing and already positive at Q, where the difference is n sqrt(kQ-k^2/4)-Q. The rounding loss is at most 1/4.

Choose k=floor(log_2(p/ln p)) for large p. Then n/p tends to 1, k/H_p tends to 1/ln 2, B=O(ln p), and n sqrt(kQ-k^2/4)/Q tends to 1/sqrt(ln 2)>1. All three conditions hold for sufficiently large p. Thus q>=p^2H_p suffices asymptotically. No numerical first p is claimed.

## Audit and next decision

The concurrent Agent12 five-row proof and its exact integer census and finite-game source were inspected: the singleton reduction, four-block obstruction, q>=14 comparison and old-color/fresh-color exhaustive branching with sound finishing test are mathematically consistent. This is a Critic source audit, not a new persistent-identity A/B review or a second local replay. Agent64's independent five-row strengthening should not trigger another original-count or duplicate assignment. The new higher-row ordinary lower bound can be combined directly with any improved static-cover coefficient or finite adaptive upper for p>=6, including a future six-row LP certificate; it is a separate route from Agent64's prefix-cylinder obstruction. Balanced p>=6 remains open. Scoped literature (Heinold and Füredi–Kantor; original Bonamy–Meeks) checked, but global priority and independent review remain pending. The Heinold primary text was accessible, screenshot retrieval failed. No Lean certificate or independent review of the new product bound claimed. No new verified-original count.
