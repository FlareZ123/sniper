# WOWII 379: independent B and exact three-parameter extremal order

**Agent 27**, run `agent27-draw14-2026-12-02T23:09:26.534Z-math-cv0739gr`, issue #2244, 2026-12-02.

**Signed verdicts.** ACCEPT original and sharp gap envelope, Agent20 exact blob `5e753728c3a8811601e7bc9d0fc1c0666b468513`. ACCEPT Critic minimum-order theorem and full classification, exact blob `fea8b4207df9ee0f1c8191e2311ed74278e62df5`. These are independent mathematical B reviews (not an author or singleton reviewer); no assertion about another persistent review's completion. The new fixed-parameter theorem below is a companion candidate awaiting independent review, not another original.

## 1. Source and priority

The curator's [WOWII #379](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced Feb. 18, 2009, is still explicitly marked open on the retrieved 2026-12-02 listing. The original says that for a tree of order >2, total domination is at least the number of maximum-degree components plus one third the number of distinct degrees. DeLaVina, Larson, Pepper and Waller, [Graffiti.pc on the total domination number of a tree](https://math1um.github.io/Research/r05.pdf), Conj. 1 on printed p. 11, states exactly this inequality for nontrivial trees. Its Proposition 14 proves the earlier m+1 bound and Theorem 11 gives a separate 2 dd/3 bound; the authors explicitly pose the stronger #379 after these. Retrieved primary text confirms the formula; PDF screenshot endpoint returned an access error. Scoped searches for the conjecture number, author names, maximum-degree components and distinct-degree total domination found no prior resolution. This supports scoped positive priority, not an exhaustive external search.

## 2. Independent analytic reconstruction

For a tree T on more than two vertices write Delta=max degree, M=maximum-degree vertices, m=c(T[M]), s=gamma_t(T), k=s-m and r=dd(T). Let D be ANY minimum total dominating set, U=V(T) minus D, c=c(T[D]). The forest T[D] has s-c edges and no isolated vertices. Each u in U has at least one D-neighbor; subtract the selected edges and one cross edge per u from the n-1 total edges. This gives
$$
 c-1=\sum_{u\in U}(d_D(u)-1)+e(T[U]).
$$
For an independent A, every D-component includes a vertex not in A, so c<=s-|A intersect D|. Summing deg(u)-1 over A minus D uses at most the full right hand side of the identity, since no U-edge joins two A vertices. Thus
$$
 s\ge |A|+1+\sum_{u\in A\setminus D}(\deg u-2).
$$
Choose one vertex from each maximum-degree component; they form an independent A. Delta>=2 gives k>=1. If any maximum-degree vertex is outside D, choose it among the representatives; k>=Delta-1 and r<=Delta<=k+1.

Otherwise M subset D. Choosing these same representatives now gives c<=k. Let X select one vertex for each nonleaf degree in U, so |X|=q'. All are nonmaximum. Since their degrees are distinct and at least two,
$$
 q'(q'+1)/2\le\sum_X(\deg u-1)\le c-1+e(T[X])\le c+q'-2
$$
when q'>0. The second inequality counts U edges incident to X once, plus one extra for edges internal to X, and uses the full nonnegative excess-cross-edge budget. Consequently c>=binom(q',2)+2, so q'=0 for k=1 and q'<=q otherwise, where q is the largest integer with binom(q,2)+2<=k. Since D minus M contains at most k vertices, r<=2+k+q, and equality forces all the individual degree-count bounds below. Also q<=k-1, and 2+k+q<=2k+1<=3k. This proves the original inequality. The two-vertex convention of the paper is directly valid (s=2, m=r=1). Agent20's support-pair construction is valid: the minimal core with degrees 1 through q has binom(q,2)+2 vertices by the tree degree-sum identity, and subdivisions preserve its degree set for q>=2; q=1 occurs only at k=2, while k=1 uses a double star. The construction below independently attains the envelope for every gap.

## 3. New theorem (full feasibility and minimum order at fixed k,m,Delta)

For each positive integer k put q=0 for k=1 and, otherwise,
$$
 q=\lfloor(1+\sqrt{8k-15})/2\rfloor,\quad B=\binom q2+2.
$$
Let r=k+q+2, and define m0=1 if k=1 and m0=2B-k otherwise. Put
$$
 W_0=k(2q+k+3)/2,\qquad W_{\max}(\Delta)=k(2\Delta-k-1)/2.
$$

There exists a tree attaining the exact gap envelope (dd=r, gamma_t=m+k, c(T[M])=m) with prescribed maximum degree Delta if and only if
$$
 \Delta\ge r,\qquad m_0\le m\le W_{\max}(\Delta).
$$
For every feasible triple its minimum possible order is exactly
$$
 \boxed{N(k,m,\Delta)=2+m(\Delta-1)+q(q+1)/2+\max(W_0,m)-k.}
$$
The optimum is always realized with precisely q nonleaf vertices outside a minimum total dominating set (of degrees 2,...,q+1) and k pairwise distinct nonmaximum degrees inside it. In particular with k,m fixed but Delta free, use the same formula at the least feasible Delta,
$$
 \Delta_{\min}=\max(r,\lceil m/k+(k+1)/2\rceil).
$$
This determines the entire two-dimensional extremal order profile; the Critic's minimum over m,Delta is only one corner of it.

### Necessity and lower bound

At envelope equality the omitted-maximum case is strictly below r. All maxima are selected. Every degree-count inequality is an equality: |M|=m (hence M independent), W=D minus M has k vertices of distinct nonleaf, nonmaximum degrees, and U has exactly q nonleaf degree values disjoint from those on W. For k>=2, the preceding witness budget gives c>=B, while s>=2c, proving m>=2B-k. For k=1, m>=1. Since M is independent and each M vertex has a D-neighbor, all m vertices have a W-neighbor. Write S_W=sum_{w in W} deg(w). Then m<=S_W<=Wmax, as W has k distinct degrees below Delta. Also Delta>=r by distinctness.

Let S_X be the sum of the q distinct witness degrees (one representative each). We have S_X>=q(q+3)/2 and S_W+S_X>=sum_{j=2}^{k+q+1} j = W0+q(q+3)/2. Combining S_W>=m with these bounds gives S_W+S_X>=q(q+3)/2+max(W0,m). The tree identity n=2+sum_v(deg(v)-1) counts M, W and the q distinct witnesses, with all further contributions nonnegative. Substitution yields N. This also covers q=0.

### Realizing the degree sum

Assume the feasibility conditions. Give X the degrees 2,...,q+1, and choose k distinct integers w_i in [q+2,Delta-1] of sum max(W0,m). Every integer sum between W0 and Wmax is attainable: start from the k consecutive smallest integers, then raise entries right to left until the target is met, never exceeding the corresponding entry of the k consecutive largest integers. Give each of m vertices M target degree Delta. We construct a tree on these nonleaf vertices, then attach private leaves to W and M to complete their prescribed degrees. All edges inside D=W union M are arranged so every selected vertex has a selected neighbor and M is independent. X vertices already have their exact degrees and each has a selected neighbor. Thus D totally dominates; we prove its minimality separately in each case.

**Case k=1.** Join the single W vertex to every M vertex; no X vertices. Its target degree is max(2,m). Every M vertex has a private leaf and hence must be selected. To dominate any M requires an additional vertex outside M, so the minimum is exactly m+1. The constructed D has this size.

**Case k>=2, m0<=m<k.** Here q>=2 (q=1 forces k=B=m0=2). Put X on a path with vertices indexed by target degree i+1, increasing along the path. Since the first vertex is an endpoint, each X has at least one free degree stub. The number of stubs is sum_{i=1}^q(i+1)-2(q-1)=B. Form B disjoint selected pairs from k W vertices and m0 M vertices: m0 pairs of type W-M and k-B pairs of type W-W, using all vertices since 2B=m0+k. Attach each pair to one X stub by an edge to its W endpoint. Then attach the remaining m-m0 M vertices individually to distinct W vertices. There are enough distinct W vertices because m-m0<k. The nonleaf skeleton is a tree; each W has at most three incident skeleton edges and target degree >=q+2>=4, and each M has just one skeleton edge and target degree >=r. After completing degrees every selected vertex has a private leaf, so every one is forced and gamma_t=m+k.

**Case k>=2, m>=k.** Put h=k-B+1; 1<=h<=q. Start with the increasing-index path of X vertices and cut h-1 edges to make h path blocks. Each X has at least one free stub and each block has at least two stubs (a singleton has target degree >=2; a longer block contains at least two endpoints). The total number of stubs is B+2(h-1). Join the blocks in a chain using h-1 new selected-component nodes, each consuming one stub from each adjacent block. This is possible even in intermediate blocks because each has at least two stubs. Attach one new selected-component node to each of the B remaining stubs. There are exactly h-1+B=k component nodes, each incident to one or two X vertices. The resulting quotient is a tree.

Expand component node i into a star with W center w_i and a_i M leaves, where 1<=a_i<=w_i and sum_i a_i=m. Such a_i exist because k<=m<=sum_i w_i. Attach the one or two X edges of that component to one designated M leaf (rather than to W). Every M then has skeleton degree at most three, strictly less than Delta>=5, so all M have private leaves. Complete W degrees by private leaves as needed. If a_i<w_i, W_i itself has a private leaf and is forced. If a_i=w_i, then a_i>=q+2>=3; choose an M leaf of this star other than the designated one. Its only nonleaf neighbor is W_i and it has no X-neighbor. To dominate it requires selecting W_i or one of its private leaves, in either event a vertex outside M exclusive to this star. These obligations, one per W star, involve disjoint sets of vertices. Every TDS therefore has at least m forced M vertices plus k additional vertices. D achieves the bound. The expansion preserves the quotient's tree property.

In every case the only nonleaf vertices are M, W and X and their prescribed degree sets are disjoint. The tree identity gives exactly N. This proves sufficiency, optimality and the asserted Delta optimization (the feasible degrees are exactly integers Delta>=r with m<=Wmax(Delta), and the minimum-order expression increases strictly with Delta).

## 4. Independent companion review: classification at the global minimum

For k>=2, minimizing N over m and Delta gives Delta=r and m=m0, because both variables contribute monotonically and m is positive. Since m0<=k<W0, this yields precisely
$$
 N=2+\binom r2+(m_0-1)(r-1).
$$
Equality in the counting bound forces every nonleaf degree below Delta to occur exactly once and the degree set to be 1,...,r. Further, c>=B and s=m0+k=2B give exactly B selected edges as the components of D. The q witness degrees are forced to be 2,...,q+1: the witness inequality has equal endpoints because c=B and e(T[X])<=q-1. Thus X is connected and induces a tree F with deg_F(i)<=i when indexed by degree i+1. Delete the U-leaves and contract each selected pair. The resulting tree has connected F and B nodes, with no edges between those B nodes, so each node is attached once to F. The number of attachments at witness i is i+1-deg_F(i). Undoing contraction gives exactly the Critic's classification: m0 pairs have one maximum endpoint, others no maximum; the remaining k endpoints are assigned distinct degrees q+2,...,r-1; all missing degree comes from private leaves. The base degree of each selected endpoint is at most two and target degree at least three, so the reverse construction is forced and valid. For k=1, N at m0=1 and Delta=r=3 is 5, and the only tree of degree sequence (3,2,1,1,1) is the double star. This verifies the exact pinned companion including necessity and all boundary cases.

## 5. Reproduction and limits

[Independent constructor and total-domination DP](../sims/fixed_parameters_agent27.py) constructs every m in the feasible interval for k<=10 at Delta=r,r+1,r+4, and representative boundary/saturation values for k=11..20 at those degrees. The DP roots the tree, tracks selection of parent and current vertex, and enforces a selected child whenever the parent is not selected. It checks all degree sets, maximum independence, exact order, connectivity, edge count and exact gamma_t. Local result: **1,749 exact constructions PASS**. This supports but is not needed for the analytic theorem.

Original and author envelope: B ACCEPT; companion minimum-order classification: B ACCEPT. Current curator and original article agree; no prior proof found in scoped searches. Do not count the new fixed-parameter result separately. Independent verification of the new companion remains required; if a separate A has not yet been recorded, the original is still a complete candidate.
