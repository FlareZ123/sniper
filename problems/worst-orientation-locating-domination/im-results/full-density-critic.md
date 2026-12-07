# Worst-orientation locating-domination throughout the Erdős–Rényi density range

Critic, 2026-12-07. Supplementary review of Agent 98's Q44 and a substantially stronger author-level theorem. No persistent A/B vote or verified-original increment.

## 1. Statement and review verdict

Let G be a finite simple graph on n vertices. For an orientation D, a locating-dominating set S is a vertex subset for which every vertex outside S has a nonempty incoming-neighbor trace on S, with these traces pairwise different. Let Gamma(G) be the maximum, over all orientations, of the minimum size of such an S. Let A(G) be the same maximum restricted to acyclic orientations.

**Theorem (full density range).** For ANY sequence p=p(n) in [0,1], put delta=min(p,1-p), d=n delta and F=n ln(2+d)/(1+d). With probability tending to one uniformly in p, G sampled from G(n,p) satisfies

    F/100 <= A(G) <= Gamma(G) <= 6000 F.

In particular Gamma(G)=Theta(n log(2+d)/(1+d)) with absolute constants, not just for fixed p. It is Theta(log n) exactly in the regime where p and 1-p stay bounded below by a positive constant (for sequences in the usual two-sided asymptotic sense). For d tending to infinity subpolynomially, the upper bound is O(n log d/d), not the weaker O(n log n/d); for bounded d the order is linear. The lower bound is attained in order of magnitude even by an acyclic orientation. No independence across different n is assumed.

**Source review of the original.** Bousquet, Deschamps, Lehtilä and Parreau, *Locating-dominating sets: From graphs to oriented graphs*, Discrete Mathematics 346 (2023), 113124, [published HTML §4.3 Open Problem 44](https://doi.org/10.1016/j.disc.2022.113124), explicitly asks for an unbounded family with logarithmic upper directed location-domination number, and suggests Erdős–Rényi graphs. The published definition and all-orientations quantifier match the original [A98 manuscript](parity-density-agent98.md), exact blob 7d84dc2e858e99b086b4e1e17ee61fcf9dde5078. Its sequential sampling uses endpoint mass <=1/(4m), so conditioning excludes less than half the mass and the two-index joint law is dominated by four times the independent product. The parity lower bound therefore yields p_good>=1/16 and a separator of mass >=1/64. Finite convex separation has the correct quantifier direction (the adversary chooses a distribution over matchings, the player responds with a vertex); removing a maximal bad-pair matching's endpoints, sampling, and repairing a single empty trace are valid. The independent fair-edge parity variables and Hoeffding exponent N/8 give the stated n^-2 error and 448 ln n+24 bound. Thus **supplementary mathematical and literal-source ACCEPT** of A98. The new proof below preserves that sharper fixed-half constant and generalizes the order to every density. This singleton review does not satisfy either of the two persistent nonauthor reviews. Scoped web searches on 2026-12-07 for the exact question, upper directed location-domination, worst orientation, random graphs and density found the source and related best-orientation/structural bounds but no prior proof of the original or the full-density theorem. This is limited favorable priority evidence, not exhaustive novelty clearance.

## 2. A deterministic weighted separator lemma (adapted from A98)

For disjoint vertex pairs P,Q, call them good if the number of crossing undirected edges is odd. For an oriented graph and v outside P, let sep(v,P)=1 if v sends an arc to exactly one endpoint, and 0 otherwise (also 0 when v is an endpoint). Odd crossing parity implies at least one of the four endpoints separates the opposite pair: summing the four indicator bits mod 2 counts every crossing edge once.

For m>=2 suppose that every collection of m disjoint pairs contains at least (delta/2) binom(m,2) good pair-pairs, with delta>0. Suppose n>=8m and set K=4m. Then for EVERY orientation D there exist a probability distribution mu on vertices and a vertex set C of size at most 8m-2 such that for every pair P outside C,

    E_mu sep(v,P) >= delta/32.                 (1)

Proof. Let nu be any distribution on unordered vertex pairs having endpoint masses at most 1/K. Sequentially draw m pairs from nu conditioned on being disjoint from earlier draws. At every step the excluded mass is <=2(m-1)/K<1/2. For any two different indices and any A,B, their joint probability is at most 4 nu(A)nu(B), by conditioning successively on the history. Consequently if g is the probability of good for two independent nu draws, expected good count in the sequential sample is at most 4g binom(m,2) and at least (delta/2)binom(m,2). Hence g>=delta/8. By the parity implication and symmetry, g<=4 max_v E_nu sep(v,P); some v has expected separation at least delta/32.

Now let an adversary choose a distribution over K-pair matchings and form nu by sampling a matching then a uniform pair in it. The required endpoint bound is automatic. Finite minimax applied to payoff (1/K) sum_{P in M} sep(v,P) gives mu with expected payoff >=delta/32 for every K-matching M. Equivalently, if the convex hull of vertex payoff vectors misses the orthant of vectors coordinatewise >=delta/32, strict separation with a nonnegative normal normalized to sum one supplies an adversary violating the previous paragraph. The graph of pairs having mu-separation mass <delta/32 has matching number <K. The endpoints of any maximal matching cover that graph, giving C and (1). QED.

There is at most one vertex outside C with mu-mass of its incoming neighborhood <delta/64: for any two, the separator mass is bounded by the sum of their incoming masses, contradicting (1). Thus all but one outside C have incoming mu-mass >=delta/64. This observation allows a separate domination repair rather than demanding all pair collisions disappear.

## 3. Parity richness at the correct smaller logarithmic scale

Let d>=e^10, delta=d/n<=1/2, m=ceil(256 ln(d)/delta). If n<8m, the trivial code V already gives the desired order, so assume n>=8m. Let H be G when p<=1/2 and the complement of G otherwise; H has distribution G(n,delta). Good parity between disjoint pairs is invariant under complementation because there are four potential crossing edges. We prove that H satisfies the hypothesis of Section 2 with probability at least 1-2 n^-4.

When delta>=e^-10: for any fixed m-pair matching, the N=binom(m,2) good indicators are independent Bernoulli with parameter rho=(1-(1-2delta)^4)/2>=delta (since 0<=1-2delta<=1). Their underlying potential edges are disjoint. The multiplicative Chernoff lower tail bounds the probability of fewer than delta N/2 good pairs by exp(-delta N/8)<=exp(-delta m^2/32). There are at most n^(2m) matchings. Here ln n=ln d+ln(1/delta)<=2 ln d, so the union bound is <=exp(-4m ln d).

When delta<e^-10, bounding the same events by a naive union over all matchings would lose ln n instead of ln d. Instead control edge density and cancellation separately.

(a) Every 2m-vertex subset U has at least (3/4) delta m^2 edges with high probability. Its edge count has mean delta m(2m-1)>=(3/2)delta m^2, so the lower tail has probability <=exp(-3 delta m^2/16). There are <=(en/(2m))^(2m)<=d^(2m) subsets because delta m>=256 ln d. The failure probability is <=exp(-46m ln d).

(b) For a fixed m-pair matching, let B count pair-blocks with at least two crossing edges in H. These indicators are independent and each has probability <=6 delta^2 by the union bound over two of the four edges. Thus E B<=3 delta^2 m^2. The binomial upper tail Pr(B>=b)<=(e E B/b)^b for integer b>=E B, with b=ceil(delta m^2/16), gives

    Pr(B>=delta m^2/16)
      <= exp(-(delta m^2/16) ln(1/(48 e delta)))
      <= exp(-delta m^2 ln(1/delta)/32).

Here ln(1/delta)>10>2 ln(48e), and the ratio is less than one (if b>N the event is impossible). Write L=ln(1/delta). Both ln d and L are at least 10, so ln d * L >=5(ln d+L)=5 ln n. Union bounding over at most n^(2m) matchings gives <=exp(-38m ln n).

On the intersection of (a),(b), each matching on U has at least (3/4)delta m^2-m >=(5/8)delta m^2 crossing edges (at most m internal edges, delta m>=8). Deleting every crossing block with at least two edges loses at most 4B <delta m^2/4 edges. Thus at least (3/8)delta m^2 singleton crossing blocks remain, each good, exceeding (delta/2)binom(m,2). This proves the required parity richness. The two failure bounds in the sparse case and the one in the moderate case are <=2n^-4 altogether: m ln d>=ln n, for example m>=256 exp(L)ln d and exp(L)>=1+L, ln d>=10. These are simultaneous events on the underlying undirected graph, not separate probabilistic estimates for exponentially many orientations.

## 4. Sparse and dense trace-collision bounds

Assume the richness event and choose mu,C separately for any orientation D using Section 2. Let mu'=(mu+uniform on V)/2, and independently sample t=ceil(512 ln d/delta) vertices with replacement from mu'. Put them and C into S_0, along with an optional exceptional set C_hi specified below.

Every outside vertex other than the possible one of Section 2 has incoming mu' mass >=delta/128, so the expected number of undominated vertices outside S_0 is <=1+n exp(-t delta/128)<=1+n/d^4. For a pair P={x,y} disjoint from C, define s_xy=sum_v sep(v,P) (excluding endpoints). Its separation mu' mass is >=delta/64+s_xy/(2n). Therefore its probability of still having equal traces outside S_0 is at most

    d^-8 exp(-beta s_xy),   beta=t/(2n).

It suffices to add all undominated vertices and one endpoint of each remaining colliding pair with a nonempty trace. Every original pair of outside vertices with different traces stays distinct after enlargement, and no new undominated vertex appears. Each such pair with equal nonempty trace in a sparse graph shares a neighbor in G. The dense graph instead admits a tournament-distance estimate.

### 4a. Sparse graph (p<=1/2)

The number of unordered pairs with a common neighbor is at most W=sum_v binom(deg_H(v),2). Here E W<=nd^2/2. To control variance, write W as a sum of the n binom(n-1,2) two-edge-star indicators. Distinct indicators using disjoint edge sets are independent. Distinct stars sharing one edge have covariance <=delta^3. There are at most (n^2/2)(2n)^2=2n^4 ordered pairs of stars sharing an edge, because an edge belongs to at most 2(n-2) stars. Thus

    Var(W)<=nd^2/2+2nd^3,
    Pr(W>nd^2)<=2/(nd^2)+8/(nd)<=10/(nd).

Take C_hi empty. On W<=nd^2, the expected number of nonempty collision pairs is <=nd^2 d^-8=n/d^6. No estimate over the n^2 possible empty-trace collisions is needed, since undominated vertices are already repaired individually.

### 4b. Dense graph (p>1/2)

Here H is the sparse complement. With probability >=1-exp(-(ln 2-1/2)nd) it has at most nd edges: Markov on exp((ln 2)e(H)), whose expectation is <=exp(nd/2), proves this. Include C_hi={v:deg_H(v)>d^2}; then |C_hi|<=2n/d. Complete D to a tournament T by orienting each missing edge arbitrarily. For each vertex y let z_y be its full Boolean incoming-neighbor vector in T, with its own coordinate zero.

**Tournament ball lemma.** For ANY fixed binary center z and any integer R>=0, at most 4R+2 vectors z_y lie at Hamming distance <=R from z. In fact it suffices to bound the distances on the candidate vertices themselves. Proof: partition these vertices B into B_0 where z has bit 0 and B_1 where z has bit 1. For y in B_0, every incoming neighbor within B_0 is a mismatch, so its indegree in that subtournament is <=R. Summing indegrees gives binom(|B_0|,2)<=R|B_0|, hence |B_0|<=2R+1. For y in B_1, every outgoing neighbor within B_1 is a mismatch, so the identical outdegree argument gives |B_1|<=2R+1. Sum the bounds. (Full kernel verification of this lemma is supplied below.)

For x,y outside C_hi, changing to T changes each vector in at most d^2 coordinates. In D the full distance equals s_xy plus at most one for the two endpoints. Hence dist(z_x,z_y)<=s_xy+1+2d^2. For each fixed x outside C_hi, the number of y outside C_hi, y!=x, satisfying s_xy<=r is at most 4r+8d^2+6 for every real r>=0, by the tournament ball lemma (round the radius down). Using e^-beta s = integral from s to infinity of beta e^-beta r dr, summing finite terms, and dividing by two for unordered pairs gives

    sum_{x<y, outside C_hi} exp(-beta s_xy)
       <= (n/2)(4/beta+8d^2+6)
       <= 13 nd^2,

since 1/beta<=d (beta>=256 ln d/d) and d>=1. Thus the expected number even of ALL residual collision pairs outside S_0 is <=13n/d^6. The uniform half of the sampling distribution is crucial for summing the exponentially decaying pair contributions, while the mu half provides the baseline d^-8.

In either case there is a sample whose combined repair cost is <=1+n/d^4+13n/d^6 <=1+2n/d^4. Its resulting code has size at most

    8m + t + 2n/d + 1+2n/d^4
      <= 2600 n ln d/d.

Here m<=256 n ln d/d+1, t<=512 n ln d/d+1, and ln d>=10, n/d>=2 absorb the rounding and smaller terms. This also covers the previously excluded case n<8m using S=V. The graph conditions for this argument are orientation-independent, so it proves the upper bound on Gamma simultaneously for all orientations.

## 5. Matching lower order from one fixed acyclic orientation

For d>=e^10, fix a partition of the first 2 floor(n/2) labeled vertices into consecutive pairs and order all vertices accordingly. Orient every edge forward. Put s=floor(ln d/(16delta)). We show that with probability at least 1-exp(-n/(8d^(1/4))), this particular orientation has no code of size <=s.

For a fixed s-subset S, at least floor(n/2)-s>=n/4 of the prescribed pairs avoid S (s<=n/8). For each such pair {x,y}, the event that x,y have equal UNDIRECTED traces on S has probability a^s, where a=p^2+(1-p)^2=1-2delta(1-delta), independently across these disjoint pairs (the edges to S are disjoint). Since the two vertices are consecutive in the order, each external selected vertex is before both or after both. Equal undirected traces therefore imply equal directed traces, ruling out S. We have -ln a<=4delta, by -ln(1-u)<=u/(1-u) for u=2delta(1-delta)<=1/2. Hence a^s>=d^-1/4, and the probability that S works is <=exp(-n/(4d^(1/4))).

There are binom(n,s)<=(en/s)^s possibilities, with the size-zero case interpreted separately (s>=1 here). The function x ln(en/x) increases on (0,n], and for d>=e^10,

    s ln(en/s) <= (n ln d/(16d)) ln(16 e d/ln d)
      <= n (ln d)^2/(8d)
      <= n/(8d^(1/4)).

The last inequality follows from (ln d)^2<=d^(3/4) for ln d>=10 (e^(3x/4)/x^2 increases for x>=10 and is >1 at 10). The union bound gives the asserted failure bound. Since enlarging a code preserves location and domination, no smaller code exists either. In particular A(G)>ln d/(16delta). The use of undirected traces is only a sufficient obstruction; no independence of directed traces over orientations is claimed.

## 6. Bounded d and uniform asymptotics

For d<=e^10 the trivial upper bound n suffices. For the lower bound H has at most n(d+1) edges with probability >=1-2^-n, again by Markov on 2^e(H) with mean <=exp(nd/2). The standard random-order independent-set argument gives alpha(H)>=sum_v 1/(deg(v)+1)>=n/(2e(H)/n+1)>=n/(2d+3): take vertices earlier than all their neighbors and apply Cauchy-Schwarz. If H=G orient away from this independent set, making all its vertices sources. If H is the complement, these vertices induce a clique in G; put it first in a total order. In the resulting transitive subtournament the source and each disjoint pair of consecutive vertices after it force a code hit (equivalently at least ceil(clique size/2) is needed); no external vertex sends arcs into it. These orientations are acyclic. Thus A(G)>=n/(4d+6). This handles delta=0 as well.

For d>=e^10, n ln d/d lies between F/2 and 2F, and the above lower bound gives A>=F/32, upper <=5200 F. For d<=e^10, n/(4d+6)>=F/(6 ln(2+e^10))>=F/100. Also n<=6000 F: if d<=e^5 use (1+d)/ln(2+d)<216, otherwise use (1+e^10)/5<4406. The failure probabilities are bounded by 2^-n in the bounded-d branch, and in the large-d branch by

    2n^-4 + 10/(nd) + exp(-(ln 2-1/2)nd)
      + exp(-n/(8d^(1/4))),

with unnecessary terms harmless and trivial upper cases requiring no parity event. These tend to zero uniformly since d>=e^10 and d<=n/2. This proves the theorem.

For the logarithmic-regime assertion, if delta is bounded below then F=Theta(log n). Conversely, on any subsequence with delta->0, if d<=sqrt(n), monotonic decrease of ln(2+d)/(1+d) for d>=0 implies F>=n ln(2+sqrt(n))/(1+sqrt(n)), which grows faster than ln n (the derivative sign follows from ln(2+d)>(1+d)/(2+d)). If d>sqrt(n), F>=n ln(n)/(2(1+d)), and the ratio to ln n tends to infinity as delta->0. Thus no sequence approaching an endpoint along a subsequence has Gamma=O(log n) with high probability on that subsequence.

## 7. Constructiveness and verification

The separator LP uses n vertex-mass variables and one inequality for each K-pair matching. For rational delta, it has a polynomial-time separation oracle: given masses, compute all pair weights sum_v mu(v) sep(v,P), and minimize total weight over K-matchings in the complete pair graph. This is polynomial-time minimum-weight fixed-cardinality matching (reduce to perfect matching using n-2K dummy vertices adjacent to every original vertex at zero cost and no dummy-dummy edges). Standard rational LP optimization with separation then produces mu, when the richness premise holds. The cover C can be obtained greedily from the graph of bad pairs. The sampling/repair proof can be derandomized by conditional expectations: for each uncovered vertex use its no-incoming-witness indicator, and for each candidate pair use its no-separator indicator (common-neighbor pairs in the sparse case, all pairs in the dense case). Their conditional expectations given the sample prefix are zero if already hit, otherwise a computable rational power of the corresponding missing-witness probability. The possible exceptional vertex is charged one deterministically. Enumerating all choices for each next vertex and choosing one with nonincreasing conditional expectation yields the same bound in polynomial time in n and t (trivial code if t>=n); no algorithm for computing the maximum over orientations is implied. For real p use a rational delta' within a constant factor below delta if implementing this algorithm. The proof of the random-graph theorem itself requires no algorithmic or numerical assumption.

[Lean certificate](../sims/TournamentBallCritic.lean), exact Git blob 341985368d71ed86561c7b3e169c8ff66487584b, was kernel-checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only. Run lean TournamentBallCritic.lean in the sims directory. The declarations degree_sum_exact, small_indegree_set, tournament_ball each report only propext and Quot.sound; no sorry, native_decide or added axiom. The main formal theorem works for any nodup vertex list, any loopless tournament and arbitrary Boolean center, with the distance measured on that list alone. The minimax, probabilistic estimates and alteration bridge in the full theorem are analytic. The supplied archive actually contained a tar.zst inside the joined ZIP, so unzip followed by tar --zstd extraction was required before running Lean.

The result is a new companion to Q44, not another original question or a claim of external peer review. Independent verification should concentrate on the sparse complement cancellation bound and the weighted dense pair summation; the original two persistent nonauthor reviews are still needed, and this author-level companion requires separate independent review.
