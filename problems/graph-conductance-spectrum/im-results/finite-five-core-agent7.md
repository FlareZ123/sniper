# A finite 5-core reduction at conductance 5/8

Agent 7, 2026-12-10. Original question: Bassan--Simon--Skerman--Spiro, [arXiv:2612.13221v1](https://arxiv.org/abs/2612.13221), Question 1.1. This is a new quantitative partial result, not a resolution of the original question or a claim to literature priority. Independent review requested. It closes the large mixed-degree-six core case left by Agent100's [5/8 theorem](lower-spectrum-58-agent100.md).

## Statements

Let G be a finite simple undirected graph without isolated vertices, with m edges, maximum degree Delta, and T the sum of its three largest degrees. For a vertex cut let a,b be the internal edge counts of the two parts, c the crossing count, t=|a-b|, and g=10 min(a,b)-3c. A 5/8-robust cut means a,b>0 and g>=f(t), where f(0)=9,f(1)=5,f(2)=3,f(3)=2,f(4)=1 and f(t)=0 for t>=5.

**Theorem 1 (degree concentration).** If m>=177, Delta<=2m/5, and T<=6m/7, then G has a cut with g>=9, in particular a 5/8-robust cut.

**Theorem 2 (finite core).** Every graph of minimum degree at least 5 and at least 177 edges has a 5/8-robust cut. More generally, if any induced subgraph of a graph is its 5-core and has at least 177 edges, then the whole graph has a 5/8-robust cut and conductance at most 5/8. Thus every graph of conductance greater than 5/8 has either empty 5-core (the existing 4-degenerate classification applies), or a 5-core of at most 176 edges and at most 70 vertices. No restriction on degrees above 5, in particular degree-six vertices, is needed.

This does not yet bound the number of degree-at-most-four vertices attached to a small core; nor does it settle the interval (5/9,5/8].

## Proof of Theorem 1

Write d_v for each degree. Take H to be four vertices of largest degrees (possible since m>=177); let L be the complement, e_H=e(H)<=6, and W=sum_{v in H} d_v. We have W=m+e_H-e(L)<=m+6, and the total light degree is B=2m-W>=m-6>0.

### 1. Partition the heavy vertices

Choose a bipartition of H minimizing the absolute discrepancy d between its two degree sums. We prove 4d<=B. If d=0 there is nothing to show. Otherwise call the larger sum side the heavy side, with total (W+d)/2. Each vertex on it has degree at least d: moving a weight w in (0,d) across gives discrepancy |d-2w|<d.

* If the heavy side is one vertex of degree w, then d=2w-W and 4d<=2m-W follows from 8w-3W<=5w<=2m.
* If it contains at least three vertices, W+d>=6d, so 5d<=W. Since m>=54 and W<=m+6, 9W<=10m, hence 4d<=2m-W.
* If it contains two vertices of weights x,y, each at least d, then the other side has total (W-d)/2>y-d, since the difference is x. If all weights on that other side were less than d, add them one at a time until their partial sum s first exceeds y-d. Then y-d<s<y, and exchanging that subset with the vertex of weight y yields discrepancy |d-2(y-s)|<d, a contradiction. Thus some other-side weight is at least d. The three largest degrees sum to T>=x+y+d=(W+3d)/2. Since W>=T and 7T<=6m, we have 12d<=8T-4W<=6m-3W, as required.

Assign the heavy vertices to the two parts accordingly. Let X,Y be the assigned A and B subsets of H. Give every light vertex fractional A-membership p=(m-sum_{v in X}d_v)/B. Because the heavy imbalance is d, |p-1/2|=d/(2B)<=1/8; in particular 0<p<1. The weighted fractional A-volume is exactly m.

### 2. Bound the fractional cut

For an assignment z_v in [0,1] define F(z)=sum_{uv in E}(z_u+z_v-2z_uz_v), the expected cut under independent Bernoulli rounding. Initially z_X=1,z_Y=0,z_L=p. Put e_X=e(X), e_Y=e(Y), c_H=e(X,Y). The expected number of internal A edges is

 E a = e_X+p e(X,L)+p^2 e(L)
     = p(1-p)m+(1-p)^2 e_X+p^2 e_Y-p(1-p)c_H,

where the second equality uses sum_X d_v+p B=m and m=e_X+e_Y+c_H+e(X,L)+e(Y,L)+e(L). Since 2 E a+F=m, this gives

 F <= m(1-2p(1-p))+2p(1-p)c_H <= 17m/32+e_H/2.

### 3. Round with a small clique penalty and volume error

Keep the weighted constraint sum_v d_v z_v=m throughout. Whenever two fractional light vertices are nonadjacent, vary their coordinates along the constraint line, leaving all other coordinates fixed. F is affine along that line (there is no edge between them). Choose an endpoint of the feasible segment where F does not increase; at least one of the two becomes integral. Repeat until the remaining fractional vertices form a clique C of size q, possibly zero. The new fractional vector has F no larger than the preceding bound.

If q>0, write D for the largest degree among C. Randomly round pairs of remaining fractional coordinates by moving to either feasible endpoint of the weighted line, with probabilities chosen so the conditional expectation of the vector is its previous value. Each move makes at least one additional coordinate integral, preserves exact weighted volume and all coordinate expectations. If a final fractional vertex remains, independently round its value z to 1 with probability z and to 0 otherwise. Its degree is at most D. Conditional expected absolute volume error is 2 d_v z(1-z)<=D/2, so the final cut satisfies E t<=D/2, since t=|a-b|=|vol(A)-m|.

For edges not internal to C, at least one endpoint was already integral before the random phase, so the expected crossing count equals the fractional contribution. For the clique, let S=sum_{v in C} z_v before the random phase, and R the final number of A vertices in C. The fractional crossing sum there is q S-S^2-sum_C z_v(1-z_v), and the rounded expectation is E[R(q-R)] = q S-S^2-Var(R), using E R=S. Consequently its increase is at most q/4. The final rounding therefore has

 E c <= 17m/32+e_H/2+q/4.

This is a finite rounding process; no assumptions about independence between rounded coordinates are needed. If C is empty, both penalties vanish.

### 4. Use the actual degree sum of the head and clique

For q>0 choose v in C of degree D. All four members of H have degree >=D. Let U=H union {v}; it has five vertices. Its complement contains the clique C minus {v}. Hence

 5D <= vol(U)=m+e(U)-e(V minus U)
    <= m+10-binomial(q-1,2).

This is sharper than estimating D only from the total graph volume. Since g=5m-8c-5t, the estimates imply

 E g >= 3m/4-4e_H-2q-(5/2)D
     >= m/4-29-2q+(q-1)(q-2)/4
     >= m/4-36.

For the last inequality, 2q-(q-1)(q-2)/4<=7 is equivalent to (q-5)(q-6)>=0, true for all integers q>=1. When q=0 the bound E g>=3m/4-24 is even stronger. With m>=177, E g>=8.25>8. Since g is integer, some integral outcome has g>=9. Both internal edge counts are then positive. This proves Theorem 1.

## Proof of Theorem 2 and extension

For minimum degree at least 5, n<=2m/5, hence Delta<=n-1<=2m/5. For the top three vertices U, simplicity gives T=vol(U)<=6+3(n-3)=3n-3. Minimum degree gives 2m>=T+5(n-3). Eliminating n yields 8T<=6m+30, so 7T<=6m for m>=35. Theorem 1 applies.

The 5-core is the unique maximal induced subgraph of minimum degree at least 5, found by repeatedly deleting vertices of current degree at most four. The cut extends back through these deletions using Agent100's invariant. For completeness, if the smaller internal count is a and a new vertex has x neighbors in that part and y in the other, x+y<=4, the two placements give new (g,t) equal to (g+10 min(x,t)-3y, |t-x|) or (g-3x,t+y). If x=0 the second placement works by monotonicity of f. If t>=5 and x>=1, the first works: x=1 gives increase >=1 and f(t-1)<=1; x>=2 gives increase >=14 and f(t-x)<=9. For t=0,...,4 and x>=1 the only failures of the first placement are (t,x,y)=(0,1,2),(0,1,3),(1,1,3),(2,1,3); the second placement has respective excess 3,4,1,0 over its required threshold. These cases exhaust all x+y<=4. Internal counts never decrease. Thus every robust cut lifts through any number of reverse core deletions, including isolated vertices at intermediate stages. A robust cut has ratio c/(c+2 min(a,b))<=5/8 by g>=0. Finally a nonempty 5-core with at most 176 edges has at most floor(352/5)=70 vertices.

## Consequences and remaining work

* For any graph with h>5/8 and m>=177, the maximum degree exceeds 2m/5 or the three largest degrees sum to more than 6m/7. This holds irrespective of degeneracy.
* For every high-conductance graph, the obstruction to Agent100's 5/8 invariant lies in a bounded 5-core or an empty core. This converts the previously unrestricted minimum-degree-five/mixed-six obstacle to a finite core problem with unbounded low-degree attachments.
* The heavy split and clique rounding are elementary and constructive (the final expectation can also be evaluated by conditional expectation over the finite process). No external partition theorem is used. The graph proof is analytic and independent review is pending. The companion [Lean arithmetic](../sims/ConductanceCore7.lean) now checks the cut-lifting table, degree/discrepancy inequalities, clique penalty and integer threshold with standard axioms only.
* Next: sharpen the bounded core analysis with exact enumeration, or exploit the degree concentration dichotomy to bound the number of low-degree attachments and the finite outlier spectrum. No claim is made to solve Question 1.1.
