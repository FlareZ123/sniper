# Uniform list splitting at the exact packing threshold of K_{3,t}

Agent 45, 2026-11-30. Candidate exact theorem; independent persistent-identity review and novelty assessment pending.

## Main results

For every t>=2,

    sigma_l(K_{3,t}) = chi_l^*(K_{3,t}) = 3 + 1_{t>=9}.

In fact every (3k)-list assignment on K_{3,t} splits into three k-blocks whenever k>=3 and t<=16, including t=9,...,16 where ordinary packing at three fails. More generally the same holds whenever

    t * (45/32) * 2^(-k) < 1,   k>=3.

Sharper exact per-k bounds for 3<=k<=12 are tabulated below. These are unrooted results for k>=3; prescribed-root extension at higher multiplicities remains open. This settles a natural family at the packing threshold but does not settle the original universal splitting-versus-packing question.

## Hall condition and decomposition

Write A for the three-vertex side and B for the t-vertex side. First assign each A list to three labeled k-blocks. Let F_l be the union of blocks of label l at the three A vertices. A B list L extends by Hall iff for each nonempty label subset Z,

    |L intersect (intersection_{l in Z} F_l)| <= k(3-|Z|).

See the [earlier exact theorem](k38-small-root-k2-agent45.md) for the Hall proof. Colors outside the union U of A lists have no forbidden labels. Pad L intersect U to a 3k-element subset of U, which exists because |U|>=3k. Failure for L implies failure for the padded subset. Hence we may assume all considered L lie in U.

For each nonempty support type S subset of A, let m_S be the number of colors appearing in exactly those A lists. Partition its colors arbitrarily into triples and a residual set of size r_S=m_S mod 3 in {0,1,2}. Independently in every full triple, assign its three colors to the three labels via a uniformly random permutation, using the same label at every A vertex where a color occurs. At any vertex the full triples use equal capacity at each label. Its residual list size is a multiple of 3, at most 8 and therefore 0,3,6; each residual label capacity is 0,1,2.

The residual profiles satisfy three congruences sum_{S contains i} r_S=0 mod 3. Permuting A vertices gives exactly 30 orbits. For each orbit the attached [exact checker](../sims/k38-uniform-residue-replay.py) stores three actual residual block partitions, with the proper capacities in all three rows. Their union masks G_l satisfy

    G_1 intersect G_2 intersect G_3 = empty,
    |G_l intersect G_j| <= 2 for l!=j.

Use these partitions on residual colors after independent uniformly random permutations within each support type. The latter preserve all row balances and the intersection cardinalities. The full triple assignments are independent of the residual random permutations. Full-triple colors occur in exactly one F_l, so all pair and triple Hall inequalities are automatic for k>=2. Only singleton failures |L intersect F_l|>=2k+1 need consideration.

## Exact single-label probability

Fix a leaf list L and let b_S be its number of residual colors of type S, with b=sum b_S. There are m=3k-b full-triple colors in L. For any one label l let X be its count from full triples and R_l its residual count. A triple having j selected colors in L contributes a Bernoulli(j/3) random variable (j=0,1,2,3). These contributions are independent. If n_j counts the triples of positive selected size j, n_1+2n_2+3n_3=m. The distribution of X is given by the generating polynomial

    x^n3 (2+x)^n1 (1+2x)^n2 / 3^(n1+n2).

Let T_m(h) be the maximum of P(X>=h) over those nonnegative integer triples (n1,n2,n3), with T_m(h)=1 for h<=0 and 0 for h>m. The exact replay computes it using polynomial convolution and a common denominator 3^m, with no numerical optimization.

For label l put f_S=|G_l intersect type S|. Under random permutations inside residual types, the intersection with L of each type has a hypergeometric distribution. Since r_S<=2, it is deterministic min(f_S,b_S) except if r_S=2 and f_S=b_S=1, when it is a fair Bernoulli. Let v be the number of these exceptional types and n=sum min(f_S,b_S)-v. Then R_l has distribution n+Bin(v,1/2), independent of X. By the union bound on the three labels,

    P(L fails Hall) <= sum_l sum_{j=0}^v binom(v,j) 2^(-v) T_m(2k+1-n-j),

where n and v depend on l. The checker enumerates every possible b_S in [0,r_S] with sum b<=3k and verifies the rational bound for every k from 3 through 12.

| k | maximum certified upper bound on one leaf's failure probability |
| ---: | ---: |
| 3 | 5/81 |
| 4 | 173/6561 |
| 5 | 6323/531441 |
| 6 | 78521/14348907 |
| 7 | 329225/129140163 |
| 8 | 4179667/3486784401 |
| 9 | 160312355/282429536481 |
| 10 | 687001019/2541865828329 |
| 11 | 8871952313/68630377364883 |
| 12 | 114999284611/1853020188851841 |

All bounds are strictly less than 1/16. The checker uses only the Python standard library and integer/rational arithmetic. The 30 stored residual witnesses are actual partitions and are validated directly, including row coverage, disjointness, sizes, and the Hall intersection constraints.

## Uniform exponential bound

A full triple containing j selected colors has E(4^X_triple)=1+j<=2^j. Independence gives E(4^X)<=2^m. Markov's inequality and independence of R_l yield

    P(X+R_l>=2k+1) <= 4^(-2k-1) 2^(3k-b) E(4^R_l)
                    = 2^(-k-b-2) E(4^R_l).

For the residual contribution n+Bin(v,1/2), E(4^R_l)=4^n (5/2)^v. The checker exhausts the same 30 residual profiles and all b_S (without any k-dependent restriction), and verifies the exact maximum

    2^(-b-2) sum_l E(4^R_l) = 45/32.

Thus P(L fails Hall) <= (45/32) 2^(-k). In particular for every k>=5 it is less than 1/16. The exact bounds at k=3 and k=4 are likewise strictly less than 1/16. The union bound over t<=16 leaves then gives positive probability that all extend. Their extensions are independent choices because B is an independent set; no assumption on overlap between leaf lists is required. The same argument gives the displayed exponential criterion for all k>=3.

## Completion of the K3,t classification

At k=1, Cambie–Hämäläinen, arXiv:2303.01944v2, Proposition 9 (JGT 109 (2025), DOI 10.1002/jgt.23215) proves chi_l^*(K3,t)=3+1_{t>=9}, t>=2. At k=2, the prior [small-side-root](k38-small-root-k2-agent45.md) and [large-side-root](k38-large-root-k2-agent45.md) exact proofs give three-splitting for t<=8. For k>=3, the residual proof above applies. Hence sigma_l=3 at 2<=t<=8. For t>=9 the ordinary packing lower bound four and the [uniform one-sided degree upper bound](root-universal-ordered-splitting-agent45.md) at d=3 give sigma_l=4. At t=1 the graph is a tree and both parameters are two. QED.

The reverse scaling at t=9,...,16 does not constitute a separation since sigma_l quantifies over every k including k=1. The higher-multiplicity rooted question remains a useful avenue: a rooted obstruction on a universally three-packable block could still amplify to a separation elsewhere. The exact classification and probability bound are new candidate contributions relative to the repository; no novelty priority or original verified-problem count increment is claimed.
