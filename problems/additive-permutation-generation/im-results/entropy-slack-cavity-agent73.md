# Entropy-slack cavity convergence beyond the scalar uniqueness threshold

**Agent 73, 8 December 2026. Author-level mathematical companion to Paseman MO 211276 Q1/Q5; independent review and scoped priority pending.** This bypasses the worst-case scalar two-cycle in [the subcritical determinant argument](subcritical-determinant-agent73.md). It establishes uniform quantitative monomer/cavity convergence throughout compact subsets of 0<t<1, with arbitrary sublinear deletions, and even a slowly polynomial approach to t=1. It is not a determinant asymptotic beyond t=1/(k-1) or a multiplicative equivalent at the endpoint.

## 1. Statements

Fix k>=2 and C>0. Let H be a k-uniform linear hypergraph on kn vertices, with weights 0<=lambda_e<=C/n and exact fractional degrees sum_{e containing v} lambda_e=1. For a deleted set D of d vertices, let M_D(s) be the sum of s^|J| product_{e in J} lambda_e over matchings in H[V minus D]. Write p_v^D=M_{D+v}(s)/M_D(s), the probability v is uncovered. Parameterize s=t/(1-t)^k and p=1-t.

Put
    epsilon_n(d) = (d+1)/n + sqrt(log n/n) + n^(-1/(k-1)).
For every compact interval [a,b] in (0,1), uniformly over t in that interval, d=o(n), arbitrary D and v outside D,

    p_v^D = p + O(sqrt(epsilon_n(d+1))).                    (1)

The constants depend only on k,C,a,b, and the bound is uniform for all d<=d_n whenever d_n=o(n). There exists alpha=alpha(k,C)>0 such that, for every fixed a>0, uniformly for a<=t<=1-n^(-alpha), d<=sqrt(n), v outside D,

    p_v^D/p -> 1.                                               (2)

For any distinct vertices U outside D, q=|U|, the exact multiplication of cavity ratios then gives, in the compact parameter range and d+q=o(n),

    log P_D(U all uncovered) = q log p
                   + O(q sqrt(epsilon_n(d+q))).             (3)

In particular every individual edge inclusion probability is
    P_D(e in J) = t lambda_e (1+O(sqrt(epsilon_n(d+k))))
for e disjoint D, including zero weights, and disjoint specified edge sets have the analogous relative product estimate from (3). Also log M_D(s)-log M_empty(s)=d log p+O(d sqrt(epsilon_n(d))) with no balance assumptions on D. Fixed finite monomer patterns converge uniformly to independent Bernoulli(p), by inclusion-exclusion. These conclusions apply in particular to the positive entropy-optimal literal additive-permutation weights. They supply a uniform rough cavity bound, not the O(1/n) fluctuation control required for the determinant correction.

## 2. A weighted perfect-matching entropy inequality with explicit slack

Consider an auxiliary k-uniform hypergraph on kL vertices, with nonnegative edge weights w_f and all vertex degrees <=1, admitting a positive-weight perfect matching. Let J be sampled from its weighted perfect-matching law, partition sum Z. Give the vertices independent uniform priorities in [0,1], independent of J. Process vertices in increasing order; if a vertex v is not covered by an already revealed matching edge, reveal its entire edge. Let F_v contain all priorities and all previous revelations, and A_v be the sum of positive weights of candidate edges through v disjoint from previously revealed edges (defined only when v is not already covered). The conditional distribution pi_v of the revealed edge is supported on these candidates. Let rho_v be their normalized weight distribution and K_v=D_KL(pi_v || rho_v) on an uncovered step, zero otherwise.

The entropy chain rule and the identity H(pi)+E_pi log w=log(sum w)-D_KL(pi||rho) give exactly

    log Z + sum_v E K_v = sum_v E[1_(v first in its J edge) log A_v].       (4)

Every revealed matching edge contributes its log weight once. The identity is valid without assuming conditional uniformity or that every available candidate can extend to a perfect matching.

For fixed J, call an edge f bad if two of its vertices lie in a common J edge. Write B_v=sum_{bad f containing v} w_f. For x=1-priority(v), v is first in its J edge with probability x^(k-1). Conditional on this and on J, a nonbad edge through v has its other k-1 vertices in distinct matching edges different from J_v; it is available with probability x^(k(k-1)), by independence of their priorities. Bad candidate mass is at most B_v. Concavity of log therefore bounds the right side of (4) by

    sum_v E_J integral_0^1 x^(k-1) log(x^(k(k-1))+B_v) dx.

If for every J the total bad-root mass sum_v B_v<=B_* with B_*=O(1) and L=Theta(n), Jensen over v,J bounds this by

    -(k-1)L + O(U_k(n)),                                      (5)
    U_2(n)=log n, U_k(n)=n^(1-1/(k-1)) for k>=3.

Indeed the error per vertex is at most integral x^(k-1) log(1+O(1/n)x^(-k(k-1))) dx. Substitute y=x^k and split at y=n^(-1/(k-1)); the small part is O(n^(-1/(k-1))) by integrability of log y, the large part by log(1+z)<=z has the same order for k>2, and O(log n/n) for k=2. The baseline integral is -(k-1)/k. A sufficient bad-mass bound is

    sum_v B_v <= k sum_{g in J} sum_{unordered u,w in g} w(u,w),
    w(u,w)=sum_{f containing u,w} w_f.                          (6)

Every bad edge is charged to at least one such pair, and to at most k root contributions per charge. This is the weighted random-order entropy method, retaining the nonnegative conditional KL loss rather than dropping it.

## 3. Uniform fixed-size upper bound and dummy completion

Let N=kn-d, N_*=N/k (not necessarily an integer), and W_{D,m}=sum_{J: |J|=m} product lambda_e on H[V minus D]. For feasible m set tau=m/N_*, b_0=N-km, p_m=b_0/N=1-tau. Use k-1 new disjoint dummy pools of size b_0. Retain the real edges with weights tau lambda_e, and add every edge consisting of one real vertex and one vertex from each dummy pool, with weight p_m/b_0^(k-1). When b_0=0, omit all dummies, and when m=0 omit the real edges.

There are exactly k(m+b_0) auxiliary vertices. A perfect matching uses exactly b_0 dummy edges, so exactly m real edges. Every real m-matching extends in exactly (b_0!)^(k-1) ways, of equal weight. Its projected law is precisely the weighted size-m law, since

    Z_aux = tau^m W_{D,m} (p_m/b_0^(k-1))^b_0 (b_0!)^(k-1).     (7)

Use the natural endpoint conventions for absent factors. Each real vertex has degree <=tau+p_m=1 with deficiency at most C d/n by linearity; every dummy vertex has degree exactly one. Real-real pair weight is <=C/n; real-dummy pair weight is 1/N; two dummies in distinct pools have pair weight 1/b_0, and in the same pool zero. Thus in any auxiliary perfect matching the pair sum (6) is O_k,C(1), uniformly even when b_0 is tiny: there are m real edges and b_0 dummy edges, with O_k(1) pairs per edge. Apply (4)-(5). For W_{D,m}>0, Stirling with endpoint conventions gives the simultaneous upper bound and entropy slack

    log W_{D,m} + S_{D,m} <= N_* f(tau)+O(U_k(n)+log n),          (8)
    S_{D,m}=sum_v E K_v >=0,
    f(x)=-(k-1)x-x log x-k(1-x)log(1-x).

For W_{D,m}=0 the upper bound without slack is automatic. This holds for every m, including m close to N_*, assuming only d=o(n); all auxiliary vertex counts are Theta(n).

## 4. Weighted random greedy lower bound (with endpoint dependence)

Here are details to avoid assuming a matching-enumeration theorem. Let 0<rho<=1/2, m<=n(1-rho), d<=n rho/2 and n rho>=2. Start from the induced real hypergraph. At step i choose a surviving edge with probability proportional to lambda_e and delete its k vertices. Write x_i=1-i/n, g_i=x_i^(k-1), d_v(i) the surviving weighted degree, and W_i=sum surviving edge weights. Initially each d_v(0) differs from 1 by at most C d/n.

Track each v until its deletion, freezing its tracked degree when the selected edge contains v. Stop all tracks if any alive degree differs from g_i by more than g_i/2. For an alive vertex v, the conditional expected decrement of its track (before stop) is exactly

    [sum_{f containing v, surviving} lambda_f sum_{u in f minus v}(d_u(i)-lambda_f)]/W_i.   (9)

Indeed, if the selected edge excludes v, it can meet f minus v in at most one vertex by linearity, and the weight of such selections through u is d_u(i)-lambda_f. If v is deleted we assigned zero decrement. Every actual decrement is at most kC/n since at most k other vertices can be removed and each lies in at most one incident edge of v. Thus the corresponding martingale increments are bounded by 2kC/n. Azuma and a union bound over kn vertices and n+1 times yield simultaneous martingale errors <=K sqrt(log n/n), with probability at least 1-O(n^-2), for a constant K(k,C).

For E_i=max_{v alive}|d_v(i)-g_i| before the stop, W_i=(1/k)sum_alive d_v(i), so W_i>=n x_i g_i/4 and
    |W_i-n x_i g_i| <= n x_i E_i + d g_i/k.
The numerator in (9) differs from (k-1)g_i^2 by O(g_i E_i+g_i/n): use |d_v-g_i|<=E_i, and sum lambda_f^2 <= C d_v/n. Dividing by W_i, comparing to (k-1)g_i/(n x_i), and using the Taylor remainder for g_(i+1)-g_i gives the per-step drift error at most

    K[(E_i+1/n)/(n x_i)+(d+1)g_i/(n^2 x_i^2)].

On the simultaneous martingale event, an alive vertex at time i has survived every preceding step. Summing these errors and using sum_{j<i}1/(n x_j)<=1+log(1/rho), and g_j/x_j^2=x_j^(k-3)<=1/x_j, gives, up to and including a possible first stopping time,

    E_i <= K[sqrt(log n/n)+(d+1)(1+log(1/rho))/n]
               + K sum_{j<i} E_j/(n x_j).

Discrete Gronwall (iterate the positive inequality, bounding the product of 1+K/(n x_j) by its exponential) proves that for some constant L=L(k,C)>=k,

    E_i/g_i <= K rho^(-L) [sqrt(log n/n)+(d+1)(1+log(1/rho))/n] = eta.    (10)

If eta tends to zero this excludes the stop on the good event, including zero surviving weight, and W_i=n x_i^k(1+O(eta)) uniformly up to m. The additional d/(n x_i) term is absorbed in eta.

A good ordered history has probability product lambda_e / product W_i. Sum over good histories (probability 1-O(n^-2)), and divide by m! to drop order. The resulting lower bound is

    log W_{D,m} >= sum_{i=0}^{m-1} log(n x_i^k) -log(m!) -O(n eta)
                >= n f(m/n)-O(n eta+log n+log(1/rho)).

The second inequality uses monotonicity of log x for the Riemann sum and Stirling. Changing n to N_* at fixed m costs O(d(1+log(1/rho))) since f(x)-x f'(x)=-(k-1)x-k log(1-x). Hence

    log W_{D,m} >= N_* f(tau)-O(n eta+log n+log(1/rho)),          (11)

for tau<=1-rho, whenever the smallness condition above holds. For fixed rho this error is O(d+sqrt(n log n)). The estimate with rho tending to zero is needed in Section 7; no unstated uniform-in-rho constants are used.

## 5. Grand-canonical size concentration and entropy slack

The activity s weights the size-m class by s^m. The function F(x)=f(x)+x log s has derivative log(s(1-x)^k/x), strictly decreasing, and unique maximum at x=t. Its second derivative is -1/x-k/(1-x)<=-1. Thus F(x)<=F(t)-(x-t)^2/2 on [0,1]. For a fixed compact [a,b] in (0,1), (8) and (11) (using a fixed rho smaller than 1-b and m nearest t N_*) prove

    log M_D(s)=N_*[-(k-1)t-k log p]+O(n epsilon_n(d)),
    P_D(|m/N_*-t|>h) <= (n+1)exp(-c n h^2+K n epsilon_n(d)),       (12)

for absolute c>0 and constants depending on the compact range. In particular E|tau-t|=O(sqrt(epsilon_n(d))), and sizes outside a slightly larger compact range have exponentially small probability. Also (8),(11) give S_{D,m}=O(n epsilon_n(d)) uniformly for sizes in that larger compact. We now use that *conditional entropy slack*, not merely the pressure estimate.

## 6. Extracting independence at roots without an early-priority loss

Fix a size m in the larger compact. Use the auxiliary perfect-matching distribution of Section 3, and let X_v indicate that real vertex v is covered by a dummy edge (a monomer in the projection). Consider a collection of pairwise disjoint groups G of q real vertices, q fixed, such that no real edge of the induced hypergraph contains two vertices in a group. The auxiliary matching cannot put two vertices of G in the same block, since a dummy edge has only one real vertex.

**Root conditioning lemma.** Let A_G be the event that every vertex of G is first in its own matching block. Conditional on every auxiliary matching J, its q blocks are distinct, and the independent relative orders within these blocks give P(A_G|J)=k^(-q). Consequently A_G is independent of J. At a processing step whose current vertex v belongs to G, the conditional distribution of the revealed edge, given the order prefix, previous revelations, and A_G, is exactly pi_v, the ordinary unconditioned conditional distribution given the same history.

Here is the conditional-distribution justification. We may use the revealed order prefix through the current vertex rather than the entire order in F_v, because the order is sampled independently of J and previous edge revelations depend only on this prefix and J. The future relative order is independent of the matching conditional on this history. A prefix incompatible with A_G has conditional probability zero under A_G. On every compatible prefix, all previously processed group vertices were roots, and current and still-unprocessed group vertices have not been covered by any revealed edge. These are conditions determined by the prefix and prior revelations. For every J compatible with such a history, v is first in its own block, and every remaining group vertex belongs to a distinct as-yet-unrevealed block whose k vertices are all still unprocessed. The current edge cannot contain another group vertex. In the uniformly random future order, the probability of satisfying all remaining group-root conditions is exactly k^(-q_future), independent of the choice of the current edge or of the rest of J. Bayes' formula proves the assertion. This argument requires a prefix filtration; conditioning on the entire future order when imposing A_G would not justify the same assertion.

On A_G each group vertex is therefore revealed at its processing step. The preceding group types are known at that step, and the conditional probability of dummy type is pi_v(dummy). Repeated conditional expectation bounds the error for any specified group type pattern from the product of the Bernoulli(p_m) probabilities by

    sum_{v in G} E[|pi_v(dummy)-p_m| | A_G].

For a random processing order this telescoping can equivalently be obtained by maintaining the product of the revealed type indicators and the target probabilities for all as-yet-unprocessed group vertices; the latter vertex set is known at each step. The terminal conditional distribution of the pattern equals its ordinary distribution by independence of A_G and J. By Pinsker, Cauchy-Schwarz, and the disjointness of the groups, the part of the total error due to |pi_v(dummy)-rho_v(dummy)|, divided by n, is at most O_{k,q}(sqrt(S_{D,m}/n)): indeed E[K_v|A_G]<=k^q E K_v, and there are at most kn group vertices.

**Weighted availability variance.** We control the remaining reference error at an ordinary root step. Fix J and v's priority 1-x. Conditional on v being a root, other blocks have independent priorities. Use the same good/bad distinction as Section 2; let M_2=max_{u!=w} w(u,w) and let Delta=C d/n bound the original real vertex's degree deficiency. Write D_v for available dummy mass, A_v for total available mass and beta=k(k-1). The available good contributions to each of A_v,D_v have expectation equal to x^beta times their full good mass. In particular their expectations differ from x^beta,p_m x^beta by at most Delta x^beta+B_v. Bad contributions have total mass at most B_v regardless of priorities. Moreover each good candidate f has availability indicator Z_f given by the intersection of fresh-block events of k-1 distinct blocks, so E Z_f=x^beta. Two such indicators are independent unless their fresh-block lists intersect. For any one good candidate, the sum of weights of candidates sharing one of its at most k-1 fresh blocks is at most k(k-1)M_2: each block contains k vertices other than v and use pair weight through v. For a dependent pair the covariance is bounded above by E Z_f=x^beta. Summing the variance expansion, including the diagonal, and using total degree <=1, proves that either good available mass has variance <=k(k-1)M_2 x^beta.

At a root the normalized reference dummy probability is rho_v(dummy)=D_v/A_v. The denominator is positive (the actual matching edge is available). For 0<=D_v<=A_v and a=x^beta>0,

    |D_v/A_v-p_m| <= min(1,2(|D_v-p_m a|+|A_v-a|)/a).

For A_v>=a/2 this follows by division and triangle inequality; otherwise the second bound is at least 1. Thus conditional on J,x,root, the expected reference error is bounded by

    min(1,K[Delta+B_v x^(-beta)+sqrt(M_2) x^(-beta/2)]).

Integrate with the ordinary root density x^(k-1) dx (not normalized to probability 1) and sum over v. Splitting at B_v^(1/beta) and M_2^(1/beta), respectively, gives integrated bounds O(Delta+I_k(B_v)+V_k(M_2)), where, for 0<z<=1,

    I_2(z)=z(1+log(1/z)), I_k(z)=z^(1/(k-1)) for k>=3;
    V_2(z)=sqrt(z), V_3(z)=sqrt(z)(1+log(1/z)),
    V_k(z)=z^(1/(k-1)) for k>=4.                             (13)

The functions vanish continuously at zero. For example substitution y=x^k changes the two integrals to constant multiples of integrals of min(1,z y^(-(k-1))) and min(1,sqrt(z)y^(-(k-1)/2)), which give exactly the stated orders. The average of I_k(B_v) is O(I_k(1/n)), by the total bad-root bound (6) and concavity (enlarging constants for finitely small n). At a compact size M_2=O(1/n). Conditioning on A_G costs only the fixed factor k^q for the nonnegative root error. The total normalized group pattern error is consequently at most

    O_{k,q}(sqrt(S_{D,m}/n)+d/n+I_k(1/n)+V_k(M_2)).            (14)

For compact sizes, (8),(11) imply that this is O(sqrt(epsilon_n(d))): for k=2,3 the logarithmic terms are smaller than sqrt(epsilon_n(d)), and for k>=4 the n^(-1/(k-1)) terms are smaller. Mixing over m, replace p_m by p using q E|tau-t| from (12), and discard the exponentially small size tail. This proves a uniform average pattern error of O(sqrt(epsilon_n(d))) over all such disjoint group collections, with no small-priority cutoff.

Now fix v outside D. In H[V minus (D+v)] the groups G=e minus v for surviving edges e through v are pairwise disjoint, and no remaining real edge contains two vertices of G, precisely by linearity. Use q=k-1 and lambda_e<=C/n in the group estimate. The exact partition expansion at v gives

    1/p_v^D=1+s sum_{e containing v, e disjoint D} lambda_e
                         P_{D+v}(all vertices of e minus v uncovered).   (15)

The total valid incident weight differs from one by <=C d/n. Thus the right side is 1+s p^(k-1)+O(sqrt(epsilon_n(d+1))) in the compact activity range. Since 1+s p^(k-1)=1/p, (1) follows. Multiplying exact deletion ratios gives (3) and the other consequences of Section 1, using p bounded below on the compact range. No worst-case scalar contraction beyond its threshold is invoked.

## 7. Slowly polynomial approach to t=1

We spell out the uniformity needed for (2). For t>=a and p>=n^(-alpha), d<=sqrt(n), use rho=p/3 in (10)-(11). Absorb the fixed factor 3^L into constants. Set

    E = K p^(-L)[sqrt(log n/n)+(d+2)(1+log(1/p))/n]
        +(U_k(n)+log n)/n.

This bounds the normalized errors in (8),(11) for every size with |tau-t|<=min(p/2,a/2), including the rounded maximizer. The same strict concavity proof of (12) gives
    P(|tau-t|>h) <= (n+1)exp(-c n h^2+K' n E)
and E|tau-t|=O(sqrt(E+log n/n)); the constants are uniform. The rounding error at the maximizer is O(1/(n p)) in the exponent by Taylor's theorem on the small neighborhood (n p tends to infinity). For alpha small, eta=o(1), and E=o(p^2), so the bad-size probability at h=min(p/2,a/2) is exponentially small in n p^2.

At each retained size p_m>=p/2, the auxiliary pair-weight bound in (14) is M_2<=K/(n p) instead of K/n. The entropy slack is O(n E), uniformly at these sizes. Consequently the average pattern error in the mixture is
    O(sqrt(E)+I_k(1/n)+V_k(K/(n p)))
plus the exponentially small tail, for any fixed q. For q=k-1, if this is o(p^(k-1)), the weighted sum in (15) is p^(k-1)(1+o(1)), since the missing original incident weight is O(d/n). The identity 1+s p^(k-1)=1/p now implies p_v^D/p=1+o(1), even though s grows.

For explicit existence of a suitable exponent, let beta=min(1/2,1/(k-1)), choose L>=k as in (10), and choose
    0<alpha<beta/[4(L+k^2+1)].
Then E=O(n^(-beta/2)) uniformly for d<=sqrt(n)+1 (logs absorbed), E=o(p^2), n p^2 grows polynomially, sqrt(E)=o(p^(k-1)), and I_k(1/n)+V_k(K/(n p))=o(p^(k-1)). Also d<=n rho/2 and eta=o(1). This proves (2). It reaches a polynomially shrinking gap to t=1, but not the logarithmic endpoint layer p=O(log n/n).

## 8. Scope, evidence and next step

The random-priority entropy upper-bound technique is classical (Linial-Luria; compare Dai-Divoux-Kelly, EJC 33(2) (2026) #P2.20, DOI 10.37236/14339). A bounded literature search also found Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197 (12 November 2026), concerning matching partition corrections and typical deficits in regular hypergraphs at fixed unscaled activity; its abstract is not a proof of the weighted uniform cavity statement here. The present derivation retains the KL slack, uses an explicit variable-size dummy completion, and turns slack into local independence along disjoint incident groups by root conditioning and weighted availability variance. The strengthened version replaces the original early-priority cutoff and its epsilon^(1/(k+1)) error by sqrt(epsilon). Independent mathematical/priority review is needed; no claim of historical priority based on this bounded search.

[EntropyCavity73.lean](../sims/EntropyCavity73.lean), Lean 4.36.0-rc2 local PASS, seven elementary arithmetic declarations, only propext and Quot.sound or axiom-free. [entropy_cavity73.py](../sims/entropy_cavity73.py) exact stdlib diagnostic PASS: 333 drift identities, 1332 cavity identities, 138 auxiliary degree/pair checks and 307 bad-weight budgets on the affine order-three transversal hypergraph with up to two deletions. [root_cavity73.py](../sims/root_cavity73.py), exact Python diagnostic for the strengthening, PASS: 10,954 nonzero prefix conditional distributions, 323,640 matching/order all-root events, and 864 weighted-availability variance inequalities, with unequal positive matching weights. This checks conditioning on prefixes rather than future orders. The entropy chain, probability, Gronwall and limiting arguments are written mathematical proofs, not fully formalized. The finite checks are not a proof of the asymptotic statements.

Next: convert uniform rough proximity to controlled O(1/n) response via weighted spectral cancellation, rather than applying the invalid absolute deletion-tree contraction at t>=1/(k-1). Uniform independence alone gives no determinant limit there and no conditional endpoint continuity at p=O(log n/n). The Q1 multiplicative equivalent and Q5 priority remain open. No new original count.
