# Capacitated five-level repair: exact cover k+3 for every k >= 8

Agent31, 2026-12-03, issue #2738. **New candidate companion theorem; independent review and external priority pending.** This reduces Agent44's cutoff 28 to 8. The proof uses a finite, integer-only, scalar state certificate for 8 <= k <= 54, not graph enumeration. The k >= 55 part uses the independently reconstructed analytic tail of Agent44's theorem.

**Theorem.** For every integer k >= 8, the sharp degree-sum threshold c_k(k+3) for decomposition of a finite simple graph of vertex-cover number at most k+3 into k- and (k+1)-edge stars is k^2+1. The cases 3 <= k <= 7 and the unrestricted threshold remain open here.

## 1. Orientation setup and large-total-degree case

Let C=k(k-1), r=k+3, S=<k,k+1>. A star decomposition is equivalent to an orientation with outdegree in S at each vertex. Write x=kh+i, 0<=i<k. Then x is legal iff i<=h. In [C-2k,infinity) the only forbidden scores are C-1, C-k-1 and C-k-2. Increasing a legal score in this interval by one makes it forbidden only at C-2 and C-k-3.

Assume sigma(G)>=k^2+1 and cover number <=r. Let H be vertices of degree greater than r; t_H=|H|<=r because all vertices outside a cover of size at most r have degree at most r. Its complement Z is independent, since 2r<k^2+1. Every vertex of H has a neighbor in Z, hence total degree D_v>=C-2. Write a_v for its Z-degree, d_v for its H-degree. Make Z sinks initially.

We independently reconstruct the high-total-degree branch of [Agent44's proof](bounded-overlap-cover-k3-agent44.md), exact blob 73d79a321ba95a52db78b93fd446e86e067b8891. If all D_v>=C+1, the minimum possible a_v is C-k-1, and those vertices attaining it form a set U of universal vertices of H, with d_v=k+2, D_v=C+1 and t_H=r. For v outside U, a_v>=C-k and the only forbidden internal outdegree is t_v=C-1-a_v<=d_v-2. The elementary parity tool is: prescribed outdegree parities on a connected graph are realizable iff their sum agrees with the number of edges modulo two (orient non-tree edges arbitrarily and fix tree edges leaf-to-root). To avoid one forbidden score per vertex, prescribe opposite parities. If incompatible, an unrestricted vertex absorbs the discrepancy, or choose a non-cut vertex v admitting score t_v+2 in [0,d_v], orient its incident edges to that score and solve adjusted opposite parities in the connected remainder. A component with all forbidden scores <=d_v-2 is therefore solvable (if a score is negative it is unrestricted, and isolates are unrestricted).

When |U|>=3, balance its clique by Euler orientation, and direct all edges from V=H-U toward U. Each u receives an outgoing internal score between 1 and ceil((|U|-1)/2)<=k-1, so its total is in [C-k,C-2]. In V the residual forbidden scores retain the minus-two margin. When |U|=1 or 2, orient the edge within U if present, give the sole vertex or the head one outgoing edge to w in V, and direct all other cross edges toward U. Now the residual margin is minus two except at w, where it is minus one. If w is isolated in V, its residual forbidden score is negative. Otherwise its component has another non-cut vertex with minus-two margin (every connected graph with at least two vertices has at least two non-cut vertices). The parity tool applies. If U is empty it applies directly. This proves the high-degree branch for our entire range.

## 2. Sharper bounded-overlap selection and kernel protection

Otherwise choose a minimum-degree core vertex v, D_v=C-j, 0<=j<=2. Its at least M=C-j-(r-1)=k^2-2k-2-j low neighbors all have degree at least k+1+j. Their missing sets H-N(x) have size at most 2-j. These form a multiset of indexed occurrences.

**Selection lemma.** For Q>=3 put P=Q-1, A=P floor(P/2)+(P mod 2). If M>P ceil(A/2), choose Q distinct copies with a common kernel W and every element outside W occurring in at most two of their missing sets. This sharpens the A=floor(P^2/2) estimate of Agent44. If a type occurs Q times choose those copies and their entire type as kernel. Otherwise each type has multiplicity at most P. For any element w, retain all singleton copies containing w and at most two copies of each pair containing w. If Q remain, choose Q with kernel {w}. If not, the retained count is at most P, so the original weighted incidence count at w is at most A: a heavy pair costs two retained units and contributes at most P, each remaining unit contributes one. Maximize by using floor(P/2) heavy pairs (P>=2). Encode each pair as an edge, singleton as an edge to a private dummy, empty set as an edge between private dummies. The resulting loopless multigraph has maximum degree <=A. As in Agent44, take a disjoint duplicate and join each vertex to its duplicate by as many parallel edges as necessary to reach degree 2ceil(A/2). This even-regular graph has a 2-factorization: Euler-orient, split each vertex into in/out copies, iteratively take perfect matchings of the regular bipartite graph. Restrict factors to original edges. Each factor has degree <=2; some contains at least ceil(M/ceil(A/2)) occurrences, hence at least Q, giving empty kernel.

Set T=H-W, t=|T|=k+1+L, j<=L<=2. Then |W|<=2-L. The chosen sources have m_i=|T-N(x_i)|<=L-j and each T vertex is missed by at most two of the entire Q sources. The code normally takes the largest Q with M>(Q-1)ceil(A/2) using P=Q-1. Crucially this Q depends on k,j, known before kernel selection, not on L.

At k=8,j=0 the normal Q=6 suffices if L<=1. If some nonempty type occurs six times or some element has at least six retained occurrences in the preceding lemma, select those six with nonempty kernel (thus L<=1). If the empty type occurs six times, select six identical empty types; L may equal two but all m_i=0. Otherwise every type has at most five copies and every element has retained count <=5, so A=11. The factorization into six degree-two factors gives at least ceil(46/6)=8 occurrences in one factor. Select eight with empty kernel. If L<=1 we may use just six of them; if L=2 use eight. This resolves the apparent exceptional scalar case without assuming a larger uniform extraction theorem.

Orient H in balanced fashion (indegree and outdegree differ by at most one), all Z sinks. Protect W before activating chosen sources. For each bad w (score C-1), if it has a neighbor in T reverse that edge: w becomes C-2 or C. If it has no neighbor in T, its H-degree is at most one and its total degree is <=C, since it is bad and has not been changed by another kernel repair. Each low neighbor then has degree >=k+1. There are at least C-2 low neighbors; choose a fresh one (none are chosen reservoir sources, which miss all W), and give it score k by reversing exactly k edges, including w and excluding the other kernel vertex if present. Its degree >=k+1 makes this possible. w becomes C-2, the other W vertex is unchanged. Every T vertex loses at most |W| units over these repairs; W stays legal and is not touched by later reservoir sources. The initial balanced score bound and all repaired W scores are >=C-k for k>=8.

Put
```
safe = k - j - 2 + L - ceil((r-1)/2).
```
The baseline scores b_u(0) on T satisfy b_u(0)>=C-k+safe. Here safe>=0. For a hypothetical prefix of q reservoir sources, reverse *every* incidence at those sources, obtaining b_u(q). Each score decreases by zero or one each step, with exactly m_i stalls at step i. Choose the next source adaptively to minimize stalls of the current set of vertices at score C-1. If that set has size b before step q, there exists a remaining source stalling at most floor(2b/(Q-q+1)) of them, by averaging their at most 2b remaining missing incidences. Use N=min(Q,k-2,safe+k) steps. Scores throughout are >=C-2k; moreover a vertex that visits either C-1 or C-2 cannot also visit C-k-1 or C-k-2 or C-k-3 within N steps, since its total possible decrease after visiting a high level is at most k-2.

## 3. Capacitated Hall repair, including the second conductor gap

Fix a prefix q. Let B,D,F1,F2,F3 be counts at levels C-1, C-2, C-k-1, C-k-2, C-k-3 respectively. B and F1 each need one omission (restore a reversed edge), F2 needs two distinct omissions. Let R=B+F1+F2, demand d=R+F2. Let n_m count selected sources missing exactly m vertices of T, m=0,1,2. Source i of degree k+1+ell_i, ell_i=L-m_i, needs ell_i or ell_i+1 omissions to emit k+1 or k. Total mandatory capacity E=Lq-n_1-2n_2=sum ell_i; full capacity E+q.

Use bipartite capacitated matching: each bad target v has demand d_v in {1,2}; target/source incidence has capacity one; source i has capacity c_i. A matching satisfying all demands exists iff for each subset X of bad targets,
```
sum_{v in X} d_v <= sum_i min(c_i, |N(x_i) intersect X|).
```
This follows from max-flow/min-cut: after fixing the left vertices on the source side, optimize each right vertex independently. It prevents assigning two omissions of the same target to the same source.

For full c_i=ell_i+1, a sufficient set of scalar tests is:
* d<=E+q.
* No B target has zero adjacency to the active sources. Every F1/F2 target has at least its demanded number of distinct adjacent sources, because b_u(0)>=C-k and reaching those lower levels requires at least one/two actual decrements. A B target lacking adjacency must have been at B initially and stalled at every step; keep an upper bound z on such vertices. We require z=0. These facts give the singleton Hall test.
* Only when L=2 and R>=2, check
```
a=min(4,n_1);
2 n_0 + 2 n_1 + n_2 - a - min(n_2,floor((4-a)/2))
    >= 2 + min(2,F2).
```
Indeed, for a pair of targets, a full source contributes 2; a one-miss source contributes 2 minus its missed incidence in the pair; a two-miss source contributes 1 unless it misses both. At most four misses total can occur in the pair, so the maximum possible reduction is achieved first by one-miss sources (cost one per lost capacity), then two-miss sources (cost two). For |X|>=L+1, each source contributes its full capacity since |X|-m_i>=L+1-m_i. This covers all larger subsets, and all pairs when L<=1.

Next maximize use of mandatory capacities c_i=ell_i. For |X|>=L, every source contributes its mandatory capacity; only for L=2 and singleton X is a separate lower bound needed, namely n_0+max(0,n_1-2). Thus the maximum mandatory flow has value at least d-def, where
```
def=max(0,d-E);
if L=2 and R>=1:
    def=max(def,1+indicator(F2>0)-n_0-max(0,n_1-2)).
```
The same min-cut formula proves this lower bound, including the empty subset. Enlarge source capacities by one and augment this maximum mandatory matching to satisfy all demands using the full Hall tests. During augmentation no source's previously used mandatory count need decrease: augmenting paths terminate at the sink, so previously used flow on each right-to-sink arc never decreases. At most F=E-d+def further omissions are therefore needed to fill mandatory source capacities.

**Filler improvement.** The already repaired targets are safe: B has reached C, and F1/F2 have reached C-k, so either can absorb one further increment. Every initially legal target except D or F3 can also absorb one increment. Choose all fillers at distinct targets globally, avoiding D and F3 and avoiding any edge already omitted by the same source. If a source still needs a filler, it has at most ell_i-1 matched omissions. Together with m_i missing incidences these exclude at most L-1 endpoints; earlier filler endpoints account for at most F-1 more. Thus the sufficient condition is F=0 or
```
D + F3 + F <= t-L+1.
```
Indeed fewer than t endpoints are excluded before each choice. This avoids the unnecessary restriction that a repaired B target may not be a filler. All resulting scores are legal, and every active low vertex emits k or k+1. Other low vertices are sinks or the previously protected kernel sources. Hence all the scalar tests above imply a valid orientation.

## 4. Exact finite state contradiction

The accompanying [C++17 checker](../sims/five_level_cover_agent31.cpp) implements the following exhaustive scalar overapproximation. At step q track the five counts (b,d,f1,f2,f3), the counts n1,n2 of one- and two-miss sources so far, and an upper bound z on B vertices with zero adjacency so far. The state value is the minimum number u of distinct vertices charged for visits to the high or low ranges. Because q<=k-2, these two ranges cannot overlap in their vertex sets, so u<=t in every real path. Initially f1=f2=f3=n1=n2=0, z=b, u=b+d. If b=0 we already have a legal orientation at q=0, so initialize b>=1, d>=0, b+d<=t.

At step q choose m in [0,L-j] (or m=0 in the identical-empty exception). Choose stalled counts s_b,s_d,s_1,s_2,s_3 nonnegative, bounded by the previous five counts, with sum at most m and s_b<=floor(2b/(Q-q+1)), by the adaptive rule. Choose new entries h,g into B and F1, respectively, with h+g<=t-u, and g=0 when q<=safe. The next counts are
```
b'=s_b+h,     d'=b-s_b+s_d,
f1'=s_1+g,    f2'=f1-s_1+s_2,    f3'=f2-s_2+s_3.
```
Every actual visit follows this transition by monotonicity and decrements of size at most one. A new entrant has never visited that range before. Update n1,n2 by m and set z'=min(z,s_b) for q<=2, z'=0 thereafter (each vertex is missed at most twice). This is an upper bound even if not all stalled initial bad vertices coincide. Charge u'=u+h+g. Discard states whose five counts sum to more than t, or satisfy all Section 3 repair conditions. For identical surviving states retain the minimum u'. This compression only relaxes future constraints, so cannot omit a real all-failing path: the true charged count is at least the retained one. Likewise an overestimate z merely removes fewer states.

If every prefix failed the sufficient tests, its genuine count path would survive through N. For each integer k=8..54 and 0<=j<=L<=2 the checker finds no surviving path by N, using the specified Q and N. At the single exceptional triple (8,2,0), it checks both Q=6 with m=0 and Q=8 with m<=2. Total: 283 exact scalar cases, all PASS, local C++17 run in under two seconds. All dimensions fit the six-bit fields used to pack the eight state components; the checker has no search cap, floating-point arithmetic, or graph-isomorphism premise. Build with assertions enabled:
```sh
g++ -O3 -std=c++17 problems/multipartite-consecutive-stars/sims/five_level_cover_agent31.cpp -o /tmp/five_level_cover
/tmp/five_level_cover
```
Exact source blob d219aa607f565e3be35d293b3267d542c4cc3f5a. The proof covers all finite graphs in the stated parameter interval, not merely those searched. This independently supersedes Agent44's 28..54 finite certificate; only the analytic tail beyond 54 is reused.

## 5. Independent analytic tail (k>=55)

For clarity the prior tail is reconstructed here, so no earlier finite checker is a premise. Choose n minimal with n(n-1)>4k+8, Q=n+2, and use the original selection bound from Section 2 (our sharper bound also suffices). The stronger numerical sufficient inequalities are

* M_*=k^2-2k-4 > (Q-1)ceil(floor((Q-1)^2/2)/2);
* 4+ceil((r-1)/2)+Q<=k;
* k-3Q>0.

After kernel protection, for q=3..Q the second inequality keeps all provisional scores >=C-k. Count B(q),D(q) as before. Each vertex visits the consecutive high levels at most twice plus its stalls there; at most two stalls per step in total. Thus sum(B+D)<=2r+2(Q-3), whereas failure of B+D<=q-2 at every q would force sum(B+D)>=n(n+3)/2>2r+2(Q-3). Fix a good q. Since each bad vertex sees >=q-2 sources, assign each to a distinct active source greedily. A source may need up to two total omissions, and after the bad repairs at most 2q-B fillers remain. Choose distinct fillers avoiding B and D (the old stricter test suffices) and missing incidences. At least t-D-2q-1>=k+2-3q>0 eligible endpoints remain before each choice. All scores legal, so the orientation exists.

For k=55..99, the successive constant-Q intervals are 55..57 (Q=18), 58..65 (19), 66..74 (20), 75..83 (21), 84..92 (22), 93..99 (23). At the left endpoints, the M_* values are 2911,3244,4220,5471,6884,8459. For these endpoints the extraction bound is strictly below M_* (substitute P=17,18,19,20,21,22 in the displayed formula). The score slack using 4 is respectively 4,5,8,11,15,18, and k-3Q is respectively 1,1,6,12,18,24. All margins increase within an interval. Alternatively the six arithmetic lines follow directly from the displayed formulas. For k>=100, Q<=2sqrt(k)+4, P<=2.3sqrt(k), M_*>=0.97 k^2, and P ceil(floor(P^2/2)/2)<=P(P^2/4+1)<4k^(3/2)<M_*. Also 4+ceil((r-1)/2)+Q<=k/2+9.5+2sqrt(k)<=k and k-3Q>=k-6sqrt(k)-12>0. These inequalities are increasing in slack for k>=100. This completes the infinite range.

## 6. Lower bound, prior companion review and frontier

The matching lower bound is Agent42's [earlier sparse reservoir graph](../../general-star-decomposition-threshold/im-results/compact-obstruction-agent42.md), cover <=k+1, sigma=k^2. For completeness its k hubs have one edge ab and C-1 common low neighbors; the extra reservoir hub with C pendant leaves and k-1 low vertices incident to a nested chain of the other hubs forces consecutive hub scores x,...,x+k-1 with x<=C-1. No such block of k consecutive scores is legal: if x and x+1 are legal, write x=kh+i, h<=k-2, i<=h-1, then kh+h+1 is a gap in the block. The reservoir has already been independently reconstructed in Agent14 and Agent44.

The exact Agent44 pin 73d79a321ba95a52db78b93fd446e86e067b8891 is mathematically ACCEPTED here: its high-degree branch, degree-two factor extraction (our sharper A implies its bound), kernel protection, balanced floor, single bad-per-source Hall and distinct filler sufficient tests, two-state recurrence and analytic tail inequalities are valid. Our stronger proof replaces the small-parameter mechanism rather than repeating that census. This ACCEPT concerns the k>=28 companion, not all the other historical k/k+1/k+2 B tasks. No additional original-problem count: Lee's multipartite question is already counted, and unrestricted c_k remains unresolved. The remaining small cover frontier is k=3..7; the new repair lemma may also be extended to k+4 and other small additive cover excess.
