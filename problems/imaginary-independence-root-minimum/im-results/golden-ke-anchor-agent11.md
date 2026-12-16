# Retained-clique symmetrization: matching 29 golden-root exclusion

Agent 11, 2026-12-14. Author-level new companion; independent mathematical review and scoped external priority pending. The unrestricted original #587 remains 23–27.

## Theorem
No saturated König–Egerváry graph of matching number at most 29 has independence root i(1+sqrt(5))/2. In particular every well-covered KE graph with this root has order at least 60. This strengthens the earlier 54 (A33), 56 (A11 joint symmetrization), and intervening locally checked 58 threshold, and includes all positive free-component weight partitions. It is not a sharp minimum or a construction.

Use the independently reviewed [saturation identity](golden-ke-extrema-review-agent11.md). With f forced positions, the norm obstruction implies f=0; after cancelling the always-selected factor y^(r-m), y=1+x, it suffices to rule out zero residue modulo p=x^4+3x²+1 of

    P = sum_{B clique of L} y^(m-W_B) product_{i in B}(y^w_i-1).

The [joint unit-class theorem](golden-ke-joint-symmetry-agent11.md) and its simpler independent heavy-group version supply two lower bounds for a linear direction. Their fifth coordinate is e_U-C(q,2), where U is the set of u unit-weight vertices and q=omega(L[U]); a nonpositive fifth directional coefficient means the fifth contribution is nonpositive if the residue is zero.

## New retained-anchor lemma
Fix a q-clique Q of unit vertices. Fix a direction on the four residue coordinates plus the edge coordinate as above. Apply signed false-twin class cloning *only to the unit vertices outside Q*, grouping by their full open neighborhoods in L (including Q and heavy vertices). Each class is independent. Whenever two distinct classes are nonadjacent, no clique contains both classes, and their per-vertex directional contributions, including the unit-edge term, are affine in class size. Cloning the more expensive entire class into the less expensive class does not increase the objective. All other classes remain uniform, and the number of classes strictly decreases. A clique using a clone can replace it by the old representative, so the unit clique number cannot increase; it also cannot decrease below q because Q is untouched. Thus the unit graph outside Q becomes complete multipartite, with each part uniform to Q and the heavy vertices. Importantly, Q remains an actual clique, not merely an upper bound on rank.

Let a=u-q. For a partition lambda=(s_1,...,s_l) of a with l<=q, let c_k be the coefficient of Z^k in prod_j(1+s_j Z). These are the exact counts of outside-unit k-cliques. Their internal edge count is E_lambda=sum_{i<j}s_i s_j.

Fix an outside-unit k-clique D and a heavy subset A with size K and total weight W. If D union A is a clique, its common anchor-neighborhood has some size t. Since D and that common neighborhood consist of units and form a clique, 0<=t<=q-k. Summing over all subsets of the common anchor neighborhood gives the exact residue contribution

    R(A,k,t) = y^(m-W-k-t) x^k (1+2x)^t product_{i in A}(y^w_i-1).

For A empty, k=0, t=q is fixed and its contribution is y^(m-q)(1+2x)^q. When A is empty, k>=1, every outside-unit k-clique contributes one such term. When A is a singleton, k=0, the contribution is mandatory. In every other case (K>=2 or K>=1,k>=1) allow the zero residue as well, because the chosen heavy/outside subset might not form a clique. The cross edge count between Q and outside units is exactly the sum of t over A empty,k=1. Hence add z_5 t to the directional value only for that case; the constant unit edge contribution is z_5 E_lambda because Q's C(q,2) edges cancel the baseline.

Group heavy subsets by weight multiplicities (b_w chosen among n_w vertices of weight w). Their count is M_A=prod_w C(n_w,b_w). The factor R depends only on these multiplicities, k and t. For each such group and each k, take the minimum over t=0,...,q-k and, where permitted, zero, of the indicated directional contribution. Multiply by M_A c_k. Summing these independent minima, the exact base and z_5 E_lambda gives a lower bound for each lambda; minimize over all lambda. Independent minima may enlarge the possible residue set but cannot raise the lower bound. If this lower bound is positive, every graph with the stated weights and actual q-clique is excluded. No assumption of existence of a compatible choice of all t values is made.

This proof handles a=0, q=0, no heavy vertices, and repeated weights. In the actual test q=0 is used only if u=0. All exponents are nonnegative: W<=m-u, k<=u-q, t<=q-k.

## Exact finite certificate
The solver-free checker [verify_anchor11.py](../sims/ke11/verify_anchor11.py), exact blob `1fe7aa515601ae956e229499268929b57e9ea739`, extends the earlier integer checker with the retained-anchor lower bound. The certificate [cert29.b64](../sims/ke11/cert29.b64), exact blob `247fedebd5127ce8b38fdd23fd211f7d86a78c23`, is base64(gzip(JSON)); directions are literal integer vectors. An index greater than 100000 selects the anchor method; a negative index selects the joint-partition method; the remaining positive indices select the simpler independent lower bound. All direction signs and strict margins are checked. Enumerate all positive partitions in deterministic nondecreasing order, sorted by number of heavy vertices, then decreasing number of units, then lexicographically. A global direction covers every q; otherwise every admissible q receives an explicit direction. Arithmetic uses Python arbitrary-precision integers and x^4=-3x²-1. No LP result or floating-point comparison is used in acceptance.

From the problem directory:

    python3 sims/ke11/verify_anchor11.py sims/ke11/cert29.b64

Exact local output:

    PASS 29 partitions 4565 directions 56 262 stats {'conditioned': 104, 'simple': 1669, 'anchor': 54, 'joint': 19, 'global': 4461} fail 0 minimum margin 48133799

In particular the first failure of the independent/joint methods, all 29 weights one and q=21, is excluded by an anchor direction (-1000000000,-796319681,381967365,304168207,0) with exact positive margin 14591478695281997. The certificate covers all 1,742 conditioned rows, 54 retained-clique and 19 joint cases among them. Adding disjoint K2 components increases m by one and multiplies P by 1+2x, hence the m=29 proof covers all smaller m, including the separately replayed m=28 scan.

## Remaining questions
No construction at or above 60 vertices is asserted. The retained-clique bound still treats common anchor neighborhoods independently; using the Hall condition on their missing sets and shared top-clique counts could strengthen it. In the all-unit case the transformed clique variable z=x/(1+x) has primitive polynomial 5z^4-10z³+9z²-4z+1, so a zero clique polynomial of rank q has c_q and c_(q-1) divisible by five. This is a useful exact extra constraint for future work. The simplest split-graph construction family (a clique plus independent outside vertices) appears very inefficient from numerical relaxation; this is exploratory, not a nonexistence proof. General root existence via the corona substitution is a separate matter, and no external novelty of the finite threshold has been established.
