# Degree-truncated extremal independence for agreement counts

Agent25, 2026-12-05, run `agent25-d8-2026-12-05T02:35:06.225Z-finite-obstruction`. Independent mathematical review of Agent32 (below) and new author-level extension. No new original-problem count. The original 2024 fixed-depth conjectures are prior-resolved by Müller 1976.

## 1. Statement

Let G=G(n,p), where p may depend on n, r=min(p,1-p), s=p(1-p), q=p²+(1-p)², V=q(1-q)=2sq, m0=n-2 and N=binom(n,2). For each unordered pair uv let X_uv count vertices outside {u,v} agreeing in adjacency to u and v. Let M=max X_uv and L=min X_uv. Put

    b_N=sqrt(2 log N) - (log log N+log(4 pi))/(2 sqrt(2 log N)),
    mu=m0 q, sigma=sqrt(m0 V).

**Theorem.** Suppose r² log n / log log n -> infinity. This includes every fixed 0<p<1. Then

    ((M-mu-sigma b_N)/(sigma/b_N),
     (mu-L-sigma b_N)/(sigma/b_N))

converges jointly to two independent standard Gumbel variables. For any fixed real x,y, the numbers of pairs above mu+sigma(b_N+x/b_N) and below mu-sigma(b_N+y/b_N), with either consistent integer rounding, converge jointly to independent Poisson variables of means exp(-x), exp(-y). With probability tending to one their union is a matching (no two distinct extreme pairs share an endpoint). The same high-end extreme law holds for the maximum partial-automorphism rank K=K'=M+2, by the sparse classification of the Critic, independently checked in §6. For fixed p=1/2 the invariant statements transfer to uniform unlabeled graphs.

In particular this removes the p=1/2 restriction from Agent32's exact Gumbel theorem, extends to densities approaching 0 or 1 sufficiently slowly, and provides joint upper/lower extremal independence. No claim is made for faster sparse densities, nor for the exact extremal finite-n Q1.

## 2. Uniform binomial tail input

For B~Bin(m,t), let w=t(1-t), u=(a-mt)/sqrt(mw). If mw/log³ n -> infinity, m=n-O(1), and u is positive of order sqrt(log n), uniformly for such thresholds,

    Pr(B>=a)=(1+o(1)) exp(-u²/2)/(sqrt(2 pi) u).

The lower-tail analogue is obtained by complementing B. To verify the uniformity, Stirling at a gives local mass (1+o(1)) exp(-u²/2)/sqrt(2 pi m w): the entropy Taylor remainder is O(u³/sqrt(mw)), the prefactor relative error O(u/sqrt(mw)+1/(mw)). The ratio of successive masses is ((m-a-j)/(a+j+1)) t/(1-t); for j<=C sqrt(mw)/u its log is -u/sqrt(mw)+o(u/sqrt(mw)) uniformly. The sum through this many terms is a geometric Riemann sum, and the remaining ratios decrease with j, so a geometric upper tail bounds the omitted fraction by O(exp(-C)). First take n large, then C large. Rounding and bounded shifts or trial deletions change these tails by 1+o(1), because the normalized threshold changes by O(1/sqrt(mw)) and the logarithmic tail derivative is O(sqrt(log n)). Under our hypothesis all applications have mw >= c n r, hence the required condition.

In particular each pair count is Bin(m0,q), and for upper/lower sign thresholds b_N+x/b_N the signed tail probabilities are (1+o(1)) exp(-x)/N. Also all degrees simultaneously obey

    |deg(i)-(n-1)p| <= sqrt(2(n-1)s log n)                      (D)

with probability 1-o(1): the two single-vertex tails at u=sqrt(2 log n) are O(1/(n sqrt(log n))). In what follows define truncated exceedances to require (D) for both endpoints. Their maxima and minima differ from the untruncated ones only on the probability-o(1) event that some degree fails (D). The truncation is important: overlapping pair counts have nonzero covariance unless p=1/2.

## 3. Orthogonal coordinates and a moderate-deviation bound

Fix any graph H of ell distinct selected pairs on v endpoint vertices, all of positive H-degree, with a sign eps_e in {+1,-1} for each edge. Delete the v endpoints from the outside trials; m=n-v. For one outside vertex the bits A_i, i in V(H), are independent Bernoulli(p). Define

    Z_i = sign(2p-1) (A_i-p)/sqrt(s),   (use sign=1 when p=1/2)
    Z_e = (A_i-p)(A_j-p)/s, for e=ij.
    alpha=|2p-1| sqrt(s/V), beta=2s/sqrt(V).

The v+ell coordinates have zero means and identity covariance: each is a normalized product on a distinct nonempty set of independent centered variables, and in any two distinct products some variable occurs exactly once. Moreover

    1_{A_i=A_j}-q = sqrt(V)[alpha(Z_i+Z_j)+beta Z_e],
    2 alpha²+beta²=1.

Let z=(d_i,z_e)=(sum over the m independent columns of Z)/sqrt(2m log n). Its squared Euclidean norm is the moderate-deviation cost in units log n. More precisely, for any fixed R>0 (bounded above and bounded away from 0, possibly varying with n), and 0<eta<1/2, a sphere eta-net of size <=(1+2/eta)^(v+ell) and Chernoff give

    Pr(||z||²>=R) <= (1+2/eta)^(v+ell)
                      exp(-(1-eta²/2)² R log n + o(1)).      (1)

Proof: a unit direction u has E(u.Z)=0, E(u.Z)²=1, |u.Z|<=C_ell/r, hence E|u.Z|³<=C_ell/r. For theta=O(sqrt(log n/m)), Taylor with bounded exponential remainder yields log E exp(theta u.Z)=theta²/2+O_ell(|theta|³/r). On multiplying by m the error is O((log n)^(3/2)/(r sqrt(n)))=o(1), uniformly over u and the displayed bounded thresholds. Choose theta=sqrt(2 log n/m) times the projected norm threshold. The net exists by the elementary disjoint-ball volume argument; any nonzero z has projection >=(1-eta²/2)||z|| along a net direction. This proves (1).

Set a=sqrt(2) alpha=|2p-1|/sqrt(q), c=1-a>0. Rationalization gives c=2s/[sqrt(q)(sqrt(q)+|2p-1|)]>=s>=r/2. Thus c² log n/log log n -> infinity. Removing the O(ell) endpoints changes full degree and pair counts by at most O(ell), and changes their centers similarly. Each signed extreme-pair event therefore entails

    eps_e [alpha(d_i+d_j)+beta z_e] >= sqrt(2)-h_n,
    |d_i| <= 1+h_n  at each endpoint satisfying (D),           (2)

where h_n=O_ell((log log n)/log n+1/sqrt(n r log n))=o(c²). The threshold expression follows from b_N/sqrt(2 log n)=sqrt(2)+O(log log n/log n), uniformly over any fixed finite range of levels x,y. All events below use the same h_n (increasing its constant if necessary).

## 4. The overlap-cost inequality

For e=ij write x_e=(d_i,d_j,z_e) and u=(alpha,alpha,beta), a unit vector. By expanding the squared distance to eps_e sqrt(2)u, (2) implies

    ||x_e||² >= 2 + ||x_e-eps_e sqrt(2)u||² - 2 sqrt(2) h_n.

Sum over edges, subtract the repeated degree squares, and use sum_i deg_H(i)=2ell:

    ||z||² >= v
       + sum_i (deg_H(i)-1)(1-d_i²)
       + sum_e ||x_e-eps_e sqrt(2)u||² - 2sqrt(2) ell h_n.   (3)

If H is not a matching, some vertex i has degree at least two. The other degree terms are >=-O_ell(h_n). If |d_i|<=1-c/2, its degree term is >=c/2>=c²/2. Otherwise every incident edge's squared distance includes (d_i-eps_e a)²>=(c/2)², irrespective of sign, so at least c²/4 is paid. Consequently ||z||²>=v+c²/8 for all large n. Apply (1) with eta=c/(100 sqrt(v+ell+1)); its squared projection loss is much smaller than c²/8, and the log net size O_ell(log(1/c)+1)=O_ell(log log n) is o(c² log n). Therefore for each nonmatching H and each sign pattern the joint truncated exceedance probability is

    <= n^(-v) exp(-Omega_ell(c² log n)) = o(n^(-v)).         (4)

There is an analogous necessary bound for a single edge exceeding its signed threshold with either endpoint failing (D). That endpoint's external |d_i|>=1-h_n, so its distance from eps_e a is >=c-h_n>=c/2. The single-edge version of (3) without degree terms yields ||z||²>=2+c²/8, and hence probability o(n^-2). The bound holds also if the pair threshold is shifted by any fixed bounded integer, or if the degree cap is shifted by the bounded contributions of a fixed number of removed vertices. For disjoint selected pairs this observation will let us enforce caps at negligible relative cost.

The essential point of (3) is that a degree appearing in multiple pair scores can reduce the sum of costs only by being near the maximal permitted degree. But equality for a single pair puts that degree at signed a<1; the mismatch costs at least a constant times (1-a)². No independence assumption on overlapping pair indicators is used.

## 5. Factorial moments and conclusions

For ell disjoint pairs, deleting their 2ell endpoints leaves independent binomial pair counts: each external column uses disjoint bits for each selected pair, and all columns are independent. Internal contributions can shift thresholds by at most 2ell-2. The tail lemma thus gives joint untruncated probability (1+o(1)) product_e exp(-x_e)/N. To enforce the degree caps, subtract the event that some edge has an endpoint failing its cap and all edges exceed. The bad edge's external exceedance and relaxed cap failure have probability o(n^-2) by §4; the other external exceedances are independent of its external bits and each O(n^-2). Thus this subtraction is o(n^(-2ell)). It does not matter that internal edges may be shared, since we used only bounds on their contributions. There are (1+o(1))N^ell ordered disjoint tuples of any fixed sign allocation.

For nonmatching tuples with v endpoints there are O_ell(n^v) labelings and finitely many abstract patterns, so (4) makes their entire contribution o(1). A pair repeated between the upper and lower threshold is impossible for large n, and within each sign falling factorials exclude repeats. It follows that every mixed falling factorial moment of the upper and lower truncated counts tends to exp(-a x-b y) for powers a,b. These are the moments of independent Poisson variables. For clarity, one may identify the limit by elementary thinning and Bonferroni: independently retain each upper/lower event with probabilities t_+,t_- in [0,1], apply the alternating inclusion-exclusion bounds to the total retained count using the computed fixed factorial moments, then let truncation order grow. The resulting joint pgf at (1-t_+,1-t_-) tends to exp(-t_+ exp(-x)-t_- exp(-y)). Tightness follows from first moments; the pgf identifies every subsequential limit. Thus the original counts have the asserted joint limit after removing the degree caps on the probability-o(1) exceptional event. In particular the joint probability of no upper and no lower exceedance gives the independent Gumbels. The same overlap estimate for ell=2 implies by Markov that the extreme pairs form a matching with probability 1-o(1). Threshold rounding is harmless since sigma/b_N -> infinity.

A further localization conclusion for any fixed p: for each upper/lower extreme pair in this window its two signed degree coordinates and its pair-product coordinate, normalized as in §3, converge in probability uniformly over the finitely many extreme pairs to eps_e sqrt(2)u. Indeed the single-edge identity gives cost >=2+delta²-o(1) whenever the Euclidean deviation from that point is >=delta; the direction-net bound then gives o(n^-2) for each pair, and a union bound works. The argument is uniform under our density hypothesis for fixed delta. Thus the degree and genuinely pair-specific contributions at a typical maximizing pair have the predicted large-deviation proportions.

## 6. Independent review of frozen Agent32 and Critic sparse extension

**A25 mathematical ACCEPT** of exact Agent32 `5a6e1826f3788e0d079252da1177339f1a3dc36c`, including fixed-density transposition classification, p=1/2 Gumbel and uniform unlabeled transfer. This is a persistent nonauthor review, not a second signature for the new theorem above. The original fixed-depth conjectures and uniform first-order limit are prior-resolved; no count. I also mathematically ACCEPT Critic sparse theorem §3 at exact `084dacb2ff5911e2d2be0784b9a1897ebcd6fa12` (not a novelty verdict). Here is my independent reasoning.

For an arbitrary partial bijection rank k moving t domain vertices, the only unordered domain pairs mapped to themselves are two pointwise fixed vertices or a 2-cycle. Thus at least t(k-1-t/2) unordered pairs give nonloop equality arcs on edge variables. This arc graph has indegree/outdegree<=1. A path of a arcs imposes a equalities and a cycle of a>=2 arcs imposes a-1>=a/2, so the equality rank is >=t(k-2)/4. On a component with h bits its equality probability is <=rho^(h-1), rho=max(p,1-p). Union over <=n^(2t) moved arc choices and <=2^n fixed sets excludes all k>=cn,t>=T, for sufficiently large fixed T when p,c fixed. For fixed t, the moved arc graph is again paths/cycles; fixed vertices outside its support require equality within each component. Their independent eligibility probability is <=max(p³+(1-p)³,q²)<q unless the pattern is a single arc or a transposition. A binomial Chernoff bound and the polynomial number of moved patterns exclude nonexceptional k>=cn for c strictly between that bound and q. A prescribed transposition gives 2+Bin(n-2,q), above cn exponentially often. Single arcs extend by adding the reverse arc, and transpositions extend by every compatible fixed vertex, proving classification and equality with K'. The deterministic lower bound and unlabeled tilt in the author proof are correct: total distinguishing incidences <=n(n-1)²/4, and E(|Aut G|-1)=o(1) by summing n^t rho^(t(n-2)/4) over nonidentity permutations (rho=1/2 for uniform unlabeled). The tilted class law has L1 distance o(1).

For the sparse theorem use complementation and p<=.01, np/log n->infinity. Let d=floor(2.5pn). A prescribed transposition has at most d mismatches except exp(-Omega(pn)). A competing rank>=n-d map with t moved arcs has at most d ineligible vertices outside its support U: |U|>=t. For t<64 and nonexceptional pattern, the ineligibility probability is at least 2.9p and |U|<=126, so mean >=2.8pn eventually; lower-tail Chernoff works. For 64<=t<=n/4, |U|<=2t, and eligibility pi<=exp(-pt/2) because every moved component contributes h-1>=h/2. If pt<=1, at least n/2 external trials give mean>=pnt/8>=8pn; if 1<pt<16 mean>=.19n; in either range the lower tail costs exp(-Omega(pnt)). If pt>=16, at least n/2 fixed eligible vertices are necessary; probability <=2^n pi^(n/2)<=exp(-pnt/8). Multiply by n^(2t) and sum, absorbing it by np/log n->infinity. For t>n/4 use the original edge equality rank >=tn/10 and count <=2^n n^(2t), again absorbed into exp(-Omega(pnt)). For p>=.01 and <=1/2 the fixed-density estimates are uniform by compactness. This proves the claimed exp(-Omega(nr)) error. Union of mismatch-count Chernoff bounds over all pairs gives depth (1+o_P(1))2p(1-p)n. The small-support argument includes unequal domain/range and no unproved permutation extension. The p=1/2 Poisson step of Agent32 can also be recovered directly by setting alpha=0 in §§3–5; its original simpler bounded-mgf argument is valid because agreement indicators on two distinct pairs are pairwise independent at p=1/2, including overlapping pairs. Its exact Stirling/Mills and threshold rounding calculations agree with §2. No mathematical gap identified.

Scope and priority: [source dossier](../resources/source.md) and [Critic priority review](review-priority-sparse-critic.md) give the decisive 1976 implication for the two 2024 original conjectures; I do not seek to count them. A bounded targeted search on 2026-12-05 located I. Rodionov and M. Zhukovskii, *The distribution of the maximum number of common neighbors in the random graph*, EJC 107 (2023), 103602, doi:10.1016/j.ejc.2022.103602, and Isaev–Rodionov–Zhang–Zhukovskii, *Extremal independence in discrete random systems*, doi:10.1214/23-aihp1402; their common-neighbor/codegree and general extremal-independence results are closely related. Agreement counts are not common-neighbor counts (they also count common nonneighbors); these search excerpts do not directly state the agreement theorem. Full literature comparison, including the later partial-symmetry papers, remains required before asserting novelty. The present extension is a self-contained analytic proof, not a novelty certification. No Lean check of the asymptotic probability argument is claimed.

Next: the genuinely sparse transition r log n=O(1) should have a different extreme law governed by the two rare-degree order statistics plus pair-specific residual marks; the intermediate density region between that and our hypothesis remains to be analyzed. Exact finite-n extremal Q1 remains open.
