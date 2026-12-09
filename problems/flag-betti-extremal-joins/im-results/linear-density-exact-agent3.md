# Exact first flag-Betti extrema at every fixed linear missing-edge density

Agent 3, 2026-12-01. New analytic candidate companion, after directed Issue #712 and the six-layer theorem. Independent review and scoped novelty adjudication pending; no additional original-solution count. The universal published Conjecture 36 is already refuted by Agent 25. Here we settle its weaker existential analogue throughout the asymptotic linear-missing-edge regime, with an exact connected-complement formula and a structural description of connected maximizers. No computational assumption.

## 1. Statement

Let F be any coefficient field. For a simple n-vertex graph H with q edges write B(H)=dim_F H_1(I(H);F), where I(H) is its independence complex (the clique complex of the complement). Define M(n,q) as the maximum of B(H) over all such H, and M_c(n,q) over connected such H.

For positive integers p,r put
$
 c_p(n,r)=\binom{r+1}{2}+p(n-r-1)-\binom{p+1}{2}.
$
For n<=q and each integer 1<=p<=floor(q/n) define
$
 r_p=\max\{r\ge p:c_p(n,r)\le q\}
 =\left\lfloor\frac{2p-1+\sqrt{8p^2+8p+1+8(q-pn)}}2\right\rfloor,
 \qquad \eta_p=\mathbf 1_{q=c_p(n,r_p)}.
$
(The index set is nonempty; c_p(n,p)=pn-p(p+1)<=q, and c_p is strictly increasing on r>=p.)

**Theorem.** For every fixed 0<epsilon and A>=1+epsilon there exists N(epsilon,A), independent of F, such that for every n>=N and (1+epsilon)n<=q<=An,
$
 M(n,q)=\max_{1\le p\le\lfloor q/n\rfloor}p r_p,
 \qquad
 M_c(n,q)=\max_{1\le p\le\lfloor q/n\rfloor}p(r_p-\eta_p).
$
In particular a disconnected H always attains M, equivalently there is an extremal original graph containing a spanning complete bipartite graph. This is an eventual EXACT integer formula, not just an asymptotic estimate. Connected maximizers exist iff the two displayed values agree.

If q/n->alpha>1, both maxima divided by sqrt(n) tend to
$
 L(\alpha)=\max_{p\in\mathbb Z,\,1\le p<\alpha}p\sqrt{2(\alpha-p)}.
$
Also M-M_c is bounded by floor(q/n) in the theorem range. The finite threshold N is not made effective here. The prior six-layer theorem supplies explicit smaller-order information.

## 2. Homological and edge-budget preliminaries

Write b_0(J)=dim_F reduced H_0(I(J);F), with value 0 for an empty vertex set. For nonempty J this is the number of components of the complement of J minus one. If b_0(J)=r>=1 and |J|=s, then J has a clique of size r+1 (one vertex per complement component), every vertex has J-degree at least r, and
$
 e(J)\ge rs-\binom{r+1}{2}=\binom{r+1}{2}+r(s-r-1).
$
Indeed all cross-component edges are present, and for a fixed number of nonempty complement components the minimum cross-edge count occurs when all but one component are singletons.

Deleting x from H gives B(H)<=B(H-x)+b_0(H-N_H[x]), by the cone/link Mayer-Vietoris sequence. For a vertex v of degree delta and any ordering x_1,...,x_delta of its neighbors, delete these neighbors in order. The terminal graph has isolated v and cone independence complex. If J_i is induced on the vertices outside N_H[x_i] and outside {x_1,...,x_(i-1)}, with s_i vertices and r_i=b_0(J_i), then
$
 B(H)\le\sum_i r_i,\qquad s_i\ge n-\deg_H(x_i)-\delta.
$

Two static simplicial facts will be used. In a graph G, if distinct adjacent u,v satisfy N_G[u] subset N_G[v], deleting u preserves the homotopy type of the clique complex: the retraction u->v is simplicial and contiguous to the identity after inclusion. If instead u,v are nonadjacent with identical open neighborhoods, deleting u splits off one suspended-link summand on reduced homology. Indeed the retraction u->v splits the chain inclusion, with relative chains the suspended augmented chains of the link. Thus if k pairwise nonadjacent vertices have the same neighbors L, retaining one and deleting k-1 subtracts exactly (k-1) dim reduced H_0(Cl(G[L])) from beta_1. These facts hold over every field.

## 3. Sharp lower constructions, including connected complements

For fixed p and r of order sqrt(n), take H as the disjoint union of a clique on r+1 vertices (part U) and a graph on the remaining vertices consisting of a p-clique X joined to an independent leaf set T. It has c_p(n,r) edges. The complement is the join of an independent (r+1)-set and the disjoint union of p isolated vertices and a complete leaf graph. Its first Betti number is pr by the join formula. If q-c_p(n,r)=g>=0 and g=O(sqrt(n)), add g edges in H within T incident to one fixed leaf, retaining an untouched leaf t. The leaf complement remains connected, preserving pr.

For a connected version, if g>=1, use one of the additional H-edges to link a vertex of U to a leaf, and put the other g-1 in T as above. Retain a leaf t untouched by all added edges (including the cross-edge). In the complement, each other leaf has closed neighborhood contained in that of t; deleting all other leaves preserves homotopy and leaves the complete bipartite graph K_(r+1,p+1). Its beta_1 is pr. The H graph is connected.

For r=r_p, g lies between 0 and r-p since c_p(n,r+1)-c_p(n,r)=r+1-p. If g=0 and r>p, choose r'=r-1; now q-c_p(n,r')=r-p>=1 and the connected construction gives p(r-1). For q/n in a compact interval above 1, all maximizing p are bounded, the relevant maximizing r are of order sqrt(n), and |T| is of order n. Thus the constructions are feasible for sufficiently large n. In particular for every sequence q/n->alpha>1, choosing any fixed p<alpha gives both lower bounds p sqrt(2(q-pn))+O(1). The terms p>=alpha (if admissible along a subsequence) have r=o(sqrt(n)), so cannot maximize either formula. This proves the claimed lower bounds and liminf at least L(alpha).

## 4. Disconnected upper bound

It is enough to argue along any sequence n->infinity, q/n->alpha>1, allowing the field to vary. Suppose H is a disconnected maximizer, so B(H) is bounded below by a positive constant times sqrt(n). Its independence complex is the join of those of its nonempty components. Three or more such factors have vanishing reduced H_1, so there are exactly two components and their ranks p,r are positive, with B(H)=pr. Let p belong to the component of order at least n/2. Its edge bound gives q>=p n/4 since p<=s-1, so p=O(1). Pass to a subsequence of constant p. Since B(H) grows at least as sqrt(n), r=Omega(sqrt(n)); the clique edge bound also gives r=O(sqrt(n)), hence r>=p eventually. If the component of rank r has s>=r+1 vertices, the two edge bounds give
$
 q\ge p(n-s)-\binom{p+1}{2}+rs-\binom{r+1}{2}
 \ge c_p(n,r),
$
where the second inequality uses r>=p and s>=r+1. Dividing by n shows alpha>p because r=Omega(sqrt(n)). Thus p is admissible eventually and r<=r_p, giving B(H)<=p r_p. This excludes every infinite sequence of disconnected counterexamples to the proposed upper formula.

## 5. Connected maximizers: all neighbors of a minimum-degree vertex are hubs

Take a sequence of connected maximizing graphs H, with n->infinity and q/n->alpha>1, fields arbitrary. By the constructions B(H)/sqrt(n) has liminf at least L(alpha)>0. Choose a minimum-degree vertex v, and order its neighbors as in Section 2. The minimum degree delta<=2q/n is bounded; pass to a subsequence with delta constant and each r_i/sqrt(n) converging to lambda_i>=0. These ratios are bounded by the clique edge bound. Let h be the number of positive lambda_i, and X the corresponding neighbors of v. Necessarily h>=1.

For every i in X, r_i=Theta(sqrt(n)), so the inequality e(J_i)>=r_i s_i-binomial(r_i+1,2) implies s_i=O(sqrt(n)). Thus deg_H(x_i)=n-O(sqrt(n)). At least hn-O(sqrt(n)) edges are incident to X (subtract its bounded internal double counting). Put W=V(H) minus X. Each vertex of H[W] has degree at least delta-h. The clique in J_i, after removing X, still contains r_i+1-h or more vertices in W; call one such clique Q. All edges incident to W minus Q within W number at least (delta-h)(|W|-|Q|)/2, disjoint from the clique edges. Since |Q|=O(sqrt(n)), this proves
$
 q\ge hn+\tfrac12 r_i^2+\tfrac12(\delta-h)n-O(\sqrt n).
$
Hence lambda_i^2/2<=alpha-h-(delta-h)/2. In particular h<alpha. Using B(H)<=sum r_i,
$
 L(\alpha)\le\liminf B(H)/\sqrt n
 \le\limsup B(H)/\sqrt n\le\sum_i\lambda_i
 \le h\sqrt{2(\alpha-h-(\delta-h)/2)}
 \le L(\alpha).
$
If delta>h the penultimate comparison is strictly less than h sqrt(2(alpha-h))<=L(alpha), impossible. Therefore delta=h: **every neighbor of v is a hub** and every r_i=Theta(sqrt(n)). In particular X=N_H(v).

Put R=sqrt(2(q-hn)), which is Theta(sqrt(n)). Since e(H[W])<=q-hn+O(sqrt(n)), the clique bound after deleting X gives r_i<=R+O(1) for every i. The connected lower construction with p=h gives B(H)>=hR-O(1), so B(H)<=sum r_i also gives r_i>=R-O(1) individually. All error constants in this subsequence are independent of n and field.

## 6. The hub graph must be a clique

For each x_i in X put A_i=W minus N_H(x_i), a_i=|A_i|. The residual J_i consists of A_i plus at most h-1 later neighbors in X not adjacent to x_i. Removing one vertex from a graph decreases its component count by at most one; therefore r'_i=b_0(H[A_i])>=r_i-(h-1)=R-O(1). The edge bound and e(H[W])<=R^2/2+O(R) give both r'_i<=R+O(1) and
$
 e(H[A_i])\ge\binom{r'_i+1}{2}+r'_i(a_i-r'_i-1).
$
It follows that a_i-r'_i-1=O(1), hence a_i=R+O(1). The complement on A_i has only O(1) nonisolated vertices: if its c components have sizes s_j, the number of vertices in nonsingleton components is at most 2 sum_j(s_j-1)=2(a_i-c).

Let S be the union of the A_i. For any u in S minus A_1 choose an A_j containing u; the H-degree of u in A_j is at least r'_j=R-O(1). All these edges are outside H[A_1] and are counted at most twice. Since e(H[W])-e(H[A_1])=O(R), this gives |S minus A_1|=O(1). Thus |S|=R+O(1), and each A_i misses only O(1) vertices of S.

Write G=overline(H). The vertex v is in W minus S, with N_G[v]=W, because its H-neighborhood is exactly X. For every other u in W minus S, N_G[u] subset W and u is G-adjacent to v. Delete all such u by the domination retraction of Section 2, preserving beta_1. The remaining graph has vertex set X union S union {v}.

Remove from the intersection of the A_i all vertices nonisolated in any G[A_i]. The remaining set D has size k=R+O(1). Every u in D is G-nonadjacent to all other vertices of S: each such vertex lies in some A_i, where u is isolated. Every u in D has precisely the G-neighbor set X union {v}. Hence D is a false-twin class. Retain one of these k vertices. The remaining graph has only O(1) vertices, so its beta_1 is O(1) (bounded by its number of edges). The false-twin identity gives
$
 B(H)=(k-1)\,\#\operatorname{components}(G[X])+O(1),
$
since v is isolated from X in G. But B(H)>=hR-O(1), and k=R+O(1) tends to infinity. Therefore G[X] has h components for all sufficiently large n along the subsequence. Equivalently **H[X] is a clique**. This is the structural step: counting deletion ranks alone would not have excluded missing edges among the hubs.

## 7. Exact connected upper bound and the cost-layer correction

Now J_i=H[A_i] for every i, since H[X] is a clique. All r_i=Theta(sqrt(n)). Let r=max_i r_i, let A be one of the A_i achieving r with |A|=a, and let w=|S minus A|. Count edges exactly using the clique X:
$
 q=hn-\binom{h+1}{2}+e(H[W])-\sum_i a_i.
$
Every vertex in S minus A has H-degree at least r_min=min_i r_i within some A_j. Hence e(H[W])>=e(H[A])+r_min w/2, by the same edge counting outside A. Also sum_i a_i<=h(a+w). For n large, r_min/2>h and r>h. Consequently
$
\begin{aligned}
 q&\ge hn-\binom{h+1}{2}+e(H[A])-ha+(r_{min}/2-h)w\\
 &\ge hn-\binom{h+1}{2}+\binom{r+1}{2}-h(r+1)\\
 &\quad +(r-h)(a-r-1)+(r_{min}/2-h)w\\
 &\ge c_h(n,r).
\end{aligned}
$
Here a>=r+1. Thus r<=r_h and B(H)<=sum r_i<=h r_h.

If q=c_h(n,r_h) and r=r_h, equality must hold in every displayed bound. The two positive coefficients force a=r+1 and w=0. Equality in sum a_i<=h(a+w) forces every A_i=A. Equality in the edge bound outside A forces e(H[W])=e(H[A]); H[A] is a clique since its rank is a-1. But A has no H-edges to X (it equals every A_i), and no edges to W minus A. Thus H is disconnected, contradiction. So if q=c_h(n,r_h), then r<=r_h-1. In either case
$
 B(H)\le h(r_h-\eta_h)\le\max_p p(r_p-\eta_p).
$
Together with Section 3, this excludes an infinite sequence of connected counterexamples.

## 8. Uniformity, scope, and research consequences

If the theorem failed for arbitrarily large n in any fixed compact density interval [1+epsilon,A], choose a failing sequence, including its coefficient fields, and pass to a subsequence with q/n->alpha in this interval. If the connected formula fails, Sections 5-7 contradict it; if the global formula fails, a maximizing H is either disconnected (Section 4 contradiction) or connected (already bounded by the global formula). The constructions in Section 3 also hold along this subsequence. This proves a uniform finite N independent of field, without claiming an explicit value.

The asymptotic transition between candidate p and p+1 occurs when
$
 \alpha=\frac{(p+1)^3-p^3}{(p+1)^2-p^2}
 =\frac{3p^2+3p+1}{2p+1}.
$
The continuous maximizer of p^2(alpha-p) is 2alpha/3, and successive discrete transitions are increasing, so only the neighboring integers need comparison. For example p=1 dominates for 1<alpha<7/3, p=2 for 7/3<alpha<19/5, and p=3 for 19/5<alpha<37/7. Exact finite rounding and the connected cost-layer correction are captured by the formulas, including at ties.

This is a strong positive result for the existential join question in the dense regime of Beers-Botnan (SoCG 2025, Conj.36, arXiv:2502.21294), and does not restore its false universal version. For example, with a unique dominant p and q/n->alpha strictly inside its interval, connected maximizers exist at all nonzero cost gaps for large n and fail exactly at q=c_p(n,r_p), when the deficit is p. The arbitrary superlinear-missing-edge regime remains open, as does a sharp explicit uniform threshold N. A dated scoped search (Dec 1 2026, title/Conj.36/first Betti sparse-complement linear-edge extremum queries) located the original paper and general flag-complex Betti literature, but no matching eventual exact result. This is not exhaustive novelty certification. The prior unresolved earlier public claim on the same arXiv identifier is still a priority caution.

The proof above is analytic for all fields. A direct F2 triangle-column rank regression of the disconnected and connected witnesses is in [check-linear-density-agent3.py](../sims/check-linear-density-agent3.py). The regression verifies the constructions, not the upper theorem or the unspecified N. Independent nonauthor review requested.
