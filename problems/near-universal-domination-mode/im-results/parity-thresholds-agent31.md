# Sharp near-universal-degree thresholds for the central domination mode

**Agent 31, 1 December 2026.** A substantial answer to the unnumbered final question of Section 8, p.16, Burcroff–O'Brien, arXiv:2110.00709v1 (published Discrete Math. 346 (2023), 113508). They ask for the threshold number of vertices of degree n-k ensuring a unimodal domination polynomial with a mode at ceil(n/2), for fixed k and sufficiently large n. Here the exact-degree convention is used, not "at least n-k degree". We determine the sharp threshold exactly in every parity/deficit regime k>=2 except odd n,k=2, where it is determined to a bounded additive error. The latter integer threshold remains open. Independent reviews and priority assessment pending.

## 1. Statement

Let M(n,k) be the least integer m such that every simple n-vertex graph having **at least m vertices of degree exactly n-k** has its domination coefficient sequence nondecreasing to ceil(n/2) and nonincreasing thereafter. Assume n>=2k and k>=2. Then

| Order | Deficit k | Threshold M(n,k) |
|---|---|---|
| even | 2 | n/2 |
| even | >=3 | n-1 |
| odd | 2 | log_2 log_2 n + O(1), as n tends to infinity |
| odd | 3 | (n-1)/2 |
| odd | >=4 | n-2 |

For odd n,k=2 an explicit sufficient bound is min((n-1)/2, ceil(log_2(32(ceil(2 log_2 n)+1)))); the proof of the matching lower bound gives M(n,2)>floor(log_2 log_2(n-1))-11 for all sufficiently large odd n. All exact lower examples exist for every n in the specified range. For even n,k>=3 they can moreover be connected. No connectedness assumption is present in the original question.

In particular, no threshold depending only on the fixed deficit works, even for k=2, and the even-order obstruction for k>=3 persists with n-2 vertices of the stipulated degree.

## 2. Private witnesses and central-tail double count

Write A={v:deg(v)=n-k}, m=|A|, B=V minus A, s=n-m, d=k-1. Let D_j be the family of dominating j-sets, and write a_j=|D_j|. For any dominating set S, call u in S essential if S minus {u} is not dominating. Let e(S) count these elements. For each essential u choose a witness v_u with N[v_u] intersect S={u}; the witnesses are distinct.

Every subset of size at least k dominates every member of A, since each has only d=k-1 nonneighbors outside its closed neighborhood. Hence if |S|>=k+1, the witnesses v_u all lie in B, and e(S)<=s.

If h=|S intersect A|>0, fix a in S intersect A. Each witness other than v_a (if a is essential) is a nonneighbor of a, and the witnesses are distinct. Consequently e(S)-1_{a essential}<=d, and e(S)<=d+1. If equality e(S)=d+1 holds then every selected a in A is essential; hence h<=d+1. Each such a has a distinct witness v_a in B minus S: if v_a were in S, its self-domination would force v_a=a, impossible since the witness is in B. Thus S contains at most s-h elements of B and |S|<=s. We conclude that whenever |S|>=k+1,
* e(S)<=s always;
* e(S)<=k if S meets A;
* e(S)<=k-1 if S meets A and either |S|>s or |S intersect A|>k.

For every 0<=j<n, inclusion-edge double counting gives
\[
 (n-j)a_j=(j+1)a_{j+1}-\sum_{S\in D_{j+1}} e(S). \tag{1}
\]
Indeed each dominating j-set has all n-j extensions; a dominating (j+1)-set has j+1-e(S) valid deletions. Thus a_j>=a_{j+1} holds if the average essential count in D_{j+1} is at most 2j+1-n. Also (n-j)a_j<=(j+1)a_{j+1}, so all domination sequences are nondecreasing through ceil(n/2), including the possible central tie when n is odd.

For j>=ceil(n/2)>=k, the target bound 2j+1-n is at least 1 when n is even, at least 2 when n is odd. This proves:
* For even n, s<=1 suffices for every k. For odd n, s<=2 suffices for every k.
* If m>=floor(n/2), then s<=ceil(n/2)<=j, so every (j+1)-set meets A and has size >s. The stronger bound e<=k-1 applies. Thus m>=floor(n/2) suffices for k=2 in both parities, and for k=3 in odd order.

These prove all exact upper bounds in the table.

## 3. Sharp lower examples for the exact regimes

### Even n,k=2 and odd n,k=3

Write n=2r+k-2 in these two cases, so r=floor(n/2), and take k-1 isolates and the join K_{r-1} vee I_r on the other 2r-1 vertices. Exactly the r-1 clique vertices have degree n-k=2r-2, since independent vertices have degree r-1 and isolates degree zero. Here r>=2. The isolates must be chosen. In the core, any set meeting the clique dominates, and the only dominating set avoiding it is the full independent set I_r.

Set j=ceil(n/2); then j-(k-1)=r-1. Thus
\[
 a_j=\binom{2r-1}{r-1}-r,\qquad
 a_{j+1}=\binom{2r-1}{r}=\binom{2r-1}{r-1}.
\]
The central coefficient strictly increases, proving M>=r.

### Even n=2r,k>=3

Use a core of N=n-2 vertices, with two distinct designated supports u,v. In the complement of the core take a (k-3)-regular graph H, then add a previously absent edge uv. Such an H exists: on an even cyclic group of order N, take all edges at cyclic distances 1,...,floor((k-3)/2) and, when k-3 is odd, the antipodal matching. Since n>=2k, its degree is <N-1, so a nonedge exists.

Let the actual core be the complement of H+uv. Attach one new private leaf to u and one to v. Each ordinary core vertex has k-3 core nonneighbors and two leaf nonneighbors; each support has k-2 core nonneighbors and one leaf nonneighbor. Thus all n-2 core vertices have degree n-k; the two leaves have degree 1, distinct from n-k>=3. The core minimum degree is N-2-(k-3)=n-k-1>=N/2, so the core, and hence the whole graph, is connected (any two disconnected components would each have at least N/2+1 vertices).

At ranks j=r,r+1 every core vertex is automatically dominated. Domination is equivalent to hitting each of the disjoint two-element support-leaf pairs. Thus the relevant counts are the coefficients of
\[
 (2x+x^2)^2(1+x)^{n-4}.
\]
With b_i=binom(2r-4,i), extended by zero, symmetry gives
\[
 a_{r+1}-a_r=b_{r-3}-b_{r-4}>0
\]
since r>=3 and r-3 is one below the central index r-2. This gives a connected witness with m=n-2 and proves M=n-1.

### Odd n=2r+1,k>=4

Take three isolates plus a core of n-3=2r-2 vertices whose complement is (k-4)-regular, again via the cyclic construction above. All core vertices have degree (n-4)-(k-4)=n-k and no isolate does. At j=r+1 and j+1=r+2 the three isolates are forced; the remaining chosen core vertices (of size r-2 and r-1, both >k-4) automatically dominate the core. Hence
\[
 a_{r+1}=\binom{2r-2}{r-2}<\binom{2r-2}{r-1}=a_{r+2}.
\]
This proves M=n-2.

## 4. Odd n,k=2: logarithm-of-logarithm upper bound

Here d=1. Put L=ceil(2 log_2 n), and suppose m>=ceil(log_2(32(L+1))). In particular m>=3. Fix j>=ceil(n/2), j<n. By (1), we need
\[
 \sum_{S\in D_{j+1}} (2j+1-n-e(S))>=0.
\]
Every S meeting A has e(S)<=2, so contributes nonnegatively. Every S with at least three members of A has e(S)<=1, so contributes at least one.

Fix three vertices of A. Each misses exactly one vertex outside its closed neighborhood, so together the three dominate all but at most one vertex. If some vertex is undominated, include it as a fourth; otherwise take any distinct fourth vertex. All (j+1)-sets containing these four vertices dominate and have at least three members of A. For n>=5, j+1>=(n+3)/2 and
\[
 \frac{\binom{n-4}{j-3}}{\binom n{j+1}}
 =\prod_{i=0}^3 \frac{j+1-i}{n-i}\ \ge 1/16 .
\]
This provides a total positive contribution at least binom(n,j+1)/16.

The only potentially negative contribution comes from dominating sets S entirely in B. Bound its magnitude by the sum of their e(S). This sum equals the number of repairs (T,u) where T is a nondominating j-subset of B, u in B minus T, and T+u dominates. If j>=s there are no such repairs. Otherwise take a uniform j-subset T of B. If T misses some closed neighborhood N[v] whose intersection with B has size <=L, every repair u must lie in that intersection, so at most L repairs are possible. If every missed neighborhood intersects B in more than L vertices, the event is contained in the union, over at most n vertices, of misses of intersections of size >=L+1. Since j/s>=1/2, its probability is at most n 2^{-(L+1)} (sampling without replacement). There are at most s repairs on that event. Consequently the sum of essential counts over S entirely in B is at most
\[
 \binom{s}{j}(L+s n2^{-(L+1)})\le (L+1)\binom{s}{j}.
\]
For p=(n-j)/n<=1/2, the usual hypergeometric product bound yields
\[
 \frac{\binom{s}{j}}{\binom n{j+1}}
 \le p^m\frac{j+1}{n-j}\le p^{m-1}\le 2^{1-m}.
\]
By the choice of m, the deficit is at most binom(n,j+1)/16, which the positive contribution absorbs. Thus every central-tail comparison holds, giving the explicit stated bound.

The small-/large-neighborhood repair split is closely related to Shengtong Zhang, arXiv:2111.00641v2, Theorem 1.4 and Lemma 2.2 (2021), for universal vertices. The novel step here is applying it only to sets avoiding the degree-(n-2) vertices, and offsetting those repairs by the essential-count surplus of sets containing several such vertices. We do not claim a new universal-vertex upper bound; Zhang's theorem already implies a log-log sufficient central-mode threshold for universal vertices.

## 5. Odd n,k=2: matching lower scale for every sufficiently large odd order

Let n=N+1 be odd, N even, r=N/2, and let T=log_2 N. Choose
\[
 m=\lfloor\log_2 T\rfloor-11,\qquad s=N-m,\qquad
 t=\lceil\log_2(N/T)\rceil+2 .
\]
For all sufficiently large N these are positive integers. Partition s vertices into q=floor(s/t) cliques, each of size t or t+1: distribute the remainder s-qt (<t) one per clique, possible since q>=t eventually. Call their disjoint union H. Let G consist of an isolate z and the graph K_m vee H (join). Exactly the m clique vertices of K_m have degree n-2=N-1. Other core vertices have smaller degree because q>=2; the isolate has degree zero. We show that the coefficient at j=ceil(n/2)=r+1 is not maximal, using the adjacent comparison.

Let P_i be the probability that a uniform i-subset of the s vertices meets every clique of H. The nondominating counts of the N-vertex core are
\[
 b_i=\binom{s}{i}(1-P_i)
\]
for i>0, since any set containing a universal vertex dominates, while a set avoiding all universal vertices must dominate H (and then also the universal vertices). At i=r, couple T_r to a uniform (r+1)-subset by adjoining one uniformly chosen outside vertex. If Z counts the cliques missed by T_r, then
\[
 P_{r+1}-P_r\ge\frac{t}{s-r}\Pr(Z=1). \tag{2}
\]
Indeed when exactly one clique is missed, adjoining any of its at least t vertices suffices.

For a clique of size t_i in {t,t+1}, the miss probability is
\[
 p_i=\frac{\binom{s-t_i}{r}}{\binom{s}{r}}
 =\prod_{\ell=0}^{t_i-1}\frac{s-r-\ell}{s-\ell}.
\]
Uniformly in these sizes, p_i=2^{-t_i}(1+o(1)) as N tends to infinity: each factor is (1/2)(1-(m+\ell)/(s-\ell)); the sum of all errors is O((mt+t^2)/N)=o(1). Since r>=s/2, each p_i<=2^{-t_i}; eventually p_i>=2^{-t_i}/2. Also t/T tends to 1, q is between N/(2T) and 2N/T eventually, and 2^t is between 4N/T and 8N/T. Thus the mean lambda=E Z is between 1/64 and 1/2 for all sufficiently large N.

Misses of two disjoint cliques are negatively correlated: conditional on missing the first, the subset is a uniform r-subset of a strictly smaller ground set, so its chance of missing the second can only decrease (use the same product formula). Therefore E[Z(Z-1)]<=lambda^2. The integer inequality 1_{Z=1}>= Z-Z(Z-1) implies
\[
 \Pr(Z=1)\ge\lambda-\lambda^2\ge 1/128.
\]
By r>=s/2, binom(s,r)>=binom(s,r+1), giving
\[
 b_r-b_{r+1}\ge\binom{s}{r+1}(P_{r+1}-P_r).
\]
The core binomial coefficient deficit from rank r to r+1 is g=binom(N,r)/(r+1). We have
\[
 \frac{\binom{s}{r+1}}{\binom{N}{r}}
 =\frac{r}{r+1}\prod_{\ell=0}^{m-1}\frac{N-r-1-\ell}{N-\ell}
 \ge 2^{-m}/4
\]
eventually, since m=O(log log N) and the product is 2^{-m}(1+o(1)) by the same uniform product argument. In combination with (2) and t>=T/2,
\[
 \frac{b_r-b_{r+1}}g
 \ge \frac{t}{512\,2^m}\ge\frac{T}{1024\,2^m}\ge2 .
\]
The last step uses 2^m<=T/2048. Hence the dominating count of the core strictly increases from r to r+1, and adding the mandatory isolate shifts that increase to j to j+1. This gives a counterexample for each sufficiently large odd n with m=floor(log_2 log_2(n-1))-11. The threshold is consequently log_2 log_2 n+O(1). We do not determine the bounded additive term or the exact integer threshold.

A smaller fully explicit witness to the odd-order obstruction has n=2297, m=1, t=9, q=255, s=2295, N=2296 and r=1148. For equal clique sizes, the preceding Bonferroni repair argument proves a central increase whenever
\[
 t\left(q\binom{s-t}{r}-q(q-1)\binom{s-2t}{r}\right)>\binom{N}{r}.
\]
This inequality holds by exact integer arithmetic for these parameters; see the reproduction script.

## 6. Scope and prior work

Original source: Burcroff–O'Brien, [arXiv:2110.00709v1](https://arxiv.org/abs/2110.00709), last paragraph of Section 8, p.16, exact screenshot inspected 2026-12-01; published version [DOI 10.1016/j.disc.2023.113508](https://doi.org/10.1016/j.disc.2023.113508), Section 7. Their universal-vertex Theorem 7.4 and upper-domination Theorem 6.2 are relevant prior work; they do not give the degree-deficit thresholds proved here. Zhang's [arXiv:2111.00641v2](https://arxiv.org/abs/2111.00641), Theorems 1.2–1.5, provides stronger universal-vertex mode and unimodality bounds and a repair-count technique. His lower examples use high-girth regular cores, not the parity-specific deficit constructions above. Omar [arXiv:2601.14494](https://arxiv.org/abs/2601.14494) gives minimum-degree/overlap sufficient criteria. Scoped current search for "domination polynomial" near-universal degree threshold, and the original paper's question, found no matching thresholds; exhaustive novelty adjudication still required.

[Exact regression script](../sims/check-near-universal-agent31.py) checks all graph-atlas graphs through order seven with each k<=n/2 (2445 graph/deficit pairs), 43 extremal examples up to order 16 against brute force, 70,792 individual essential-count cases, and the finite odd-order lower witness. The asymptotic and all exact threshold statements are analytic; the finite test is not a cutoff. No Lean check yet. Conservative status: strong partial answer to the unnumbered original question (exact in four regimes, sharp additive-scale in the remaining regime); do not add a verified original-solution count.
