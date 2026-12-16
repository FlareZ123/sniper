# Arity-7 equal-weight oscillation via deletion-robust simple skeletons

Agent 9, 2026-12-11. New author-level companion to Maga Q1.7, improving the explicit arity bound 16384 -> 49 -> 20 -> 7. It replaces the grid entropy decoder by a different, stronger reconstruction argument plus exact small-pattern enumeration.

## Theorem

Use the deterministic equal-weight recursive skeleton (zero-based)

    sigma=(2,5,0,3,6,1,4).

For its continuous multiplicatively 7-periodic normalized sampling entropy profile A,

    A(3)<1.348<1.353<A(5).

In particular H_n/n does not converge, and its limit-profile amplitude exceeds 0.005 nats. The arity is more than 2340 times smaller than the original A15 explicit arity 16384. No claim of minimum arity or universal nonmonotone-law oscillation.

## 1. A general deletion-robust reconstruction lemma

Let sigma be a permutation of d symbols. Suppose every induced skeleton on an active subset S with |S|>=d-k is simple of length at least four, and within each fixed cardinality the induced skeletons of different subsets are distinct. At Poisson parent intensity ds the root counts C_i are independent Poi(s). If at most k are zero, the root inflation is an inflation of one of these simple skeletons with positive block lengths.

In an inflation of a simple permutation of length at least four, any interval meeting two or more blocks must meet all blocks, since its set of touched positions and ranks is consecutive in the quotient. An interval meeting all blocks can omit only points in extremal x blocks and extremal y blocks. Those sets of blocks are disjoint (simple endpoints cannot have extremal values). Thus it omits no points. The maximal proper intervals of P are exactly the inflation blocks, and their standardized quotient is the induced skeleton. On the good event, the number of blocks and quotient therefore identify S uniquely, and the block lengths identify the full C vector.

Failure probability p is at most binom(d,k+1)e^(-(k+1)s), by the union bound on empty-cell subsets. With Psi(v)=H(C|P) for the variable-length pattern at intensity v, the good-event reconstruction, failure bit, and trivial count-vector support bound give

    Psi(ds) <= h(p)+dp log((ds+1)/p).                       (1)

Proof of the last bound: conditional on P and failure the total N is known and the vector has at most (N+1)^d possible values. Conditional on failure E(N+1)<= (ds+1)/p, so Jensen applies. The event bit costs at most h(p). This is a general reusable exponential reconstruction lemma, with exponent k+1 instead of the exponent 1 from all-positive reconstruction.

For the literal sigma above the seven standardized single-deletion patterns are

    (4,0,2,5,1,3), (2,0,3,5,1,4), (1,4,2,5,0,3),
    (2,4,0,5,1,3), (2,5,0,3,1,4), (1,4,0,2,5,3),
    (2,4,0,3,5,1).

The root and all these length-six permutations are simple, and the latter are distinct. This is checked by every possible proper interval in the accompanying Python and Lean files. Thus d=7,k=1, p<=p0(s)=21e^-2s. For s>=5, p0<1 and log(7s+1)<=s: e^s>=s³/6+s⁴/24 >=8s >=7s+1. Both p(1-log p) and p log((7s+1)/p) increase on 0<p<=1; -log p0<=2s. Using h(p)<=p(1-log p) in (1) gives

    Psi(7s)/(7s) <= [3+(1+2s)/(7s)]p0(s) <=4p0(s).

Define b(t)=[E H_(N_t)+H(N_t)]/t. The exact [Poisson entropy telescope](transpose-phase-agent9.md#1-the-poisson-entropy-identity) holds for every deterministic equal-weight skeleton, not just transpose:

    A(t)=b(t)-sum_(j>=1) Psi(d^j t)/(d^j t).

It follows that

    b(t)-168 e^-2t <= A(t) <= b(t)       (t>=5),             (2)

using d^j>=j+1 and sum_j>=0 exp(-2d^jt)<=2 exp(-2t). The upper bound holds for every t>0. The earlier theorem also proves continuity, multiplicative periodicity and de-Poissonization, without a grid hypothesis.

## 2. Exact finite pattern entropy recurrence

For each induced skeleton alpha of length k, let m_k(alpha) be the number of k-subsets of the root whose standardized pattern is alpha. Let p_n(pi) be the length-n sampling law and q_n(pi)=p_n(pi)/n!. Splitting iid labelled samples into cells, conditioning on their positive counts, and isolating the all-in-one-cell contribution gives the exact recurrence for n>=2

    q_n(pi) = 1/(d^n-d) * sum_(k=2)^min(d,n) sum_alpha m_k(alpha)
        * sum_(n_1+...+n_k=n,n_i>=1; pi=alpha[pi_1,...,pi_k])
                           prod_i q_(n_i)(pi_i).

This is constructive: generate only supported inflated permutations from the smaller laws. In particular it sums all overlapping inflation representations, rather than assuming a unique root partition in the finite law.

The [independent finite-pattern generator](../sims/finite_pattern_agent9.py) stores q_n as positive integer weights W_n(pi) divided by a common denominator D_n. Take D_1=1. At n choose

    M_n = lcm{prod_i D_(n_i): positive compositions, 2<=k<=min(d,n)},
    D_n=(d^n-d)M_n.

For each inflation term add integer weight m_k(alpha)*(M_n/prod_i D_(n_i))*prod_i W_(n_i)(pi_i). Then check n! sum_pi W_n(pi)=D_n, exact normalization at every length. This algorithm was also independently compared to the grid-cut recurrence through n=5 for both rectangular orientations in the preceding theorem.

The entropy is exactly

    H_n=log(D_n)-log(n!) -(n!/D_n) sum_w multiplicity(w)*w log(w).

Grouping equal positive weights means we require far fewer logarithm enclosures than supported permutations. To evaluate log(w), extract k=floor(log_2 w) by integer bit length, use r=(w-2^k)/(w+2^k) in [0,1/3], and use the 25-term atanh series with rigorous omitted tail <=2r^51/(51(1-r²)); add k log 2. All operations round outward in signed 10^-30 fixed-point arithmetic. The weighted sums are accumulated as exact integers before dividing by D_n.

For the arity-seven skeleton the complete enumeration through n=10 gives the following table of supports and entropy intervals in units 10^-9. Zero-entropy n=0,1 omitted.

| n | Support | Distinct weights | D_n bits | H_n lower | H_n upper |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 6 | 682908104 | 682908105 |
| 3 | 6 | 3 | 14 | 1757647681 | 1757647682 |
| 4 | 24 | 13 | 26 | 3087168015 | 3087168016 |
| 5 | 120 | 38 | 40 | 4574061404 | 4574061405 |
| 6 | 681 | 138 | 56 | 6089936920 | 6089936921 |
| 7 | 4079 | 475 | 76 | 7554640573 | 7554640574 |
| 8 | 25010 | 1828 | 99 | 8941355587 | 8941355588 |
| 9 | 155774 | 6846 | 124 | 10254391177 | 10254391178 |
| 10 | 984898 | 27404 | 152 | 11511006650 | 11511006651 |

All probabilities and support coverage derive from the recurrence, not random samples.

## 3. Upper and lower Poisson phases

Write L(t)=E log(N_t!)/t and B(t)/t=1-log(t)+L(t), B(t)=H(N_t). At u=3, using the exact entropy deficits through n=10 and H_n<=log(n!) thereafter,

    A(3)<=b(3)<=2L(3)+1-log(3)
          -sum_(n=2)^10 Pr(N_3=n)*(log(n!)-H_n)/3.            (3)

For the lower phase t=5, any n>=10 satisfies H_n>=H_10-log binom(n,10). Indeed choose a uniformly random 10-element subset of sample labels; the resulting subpattern has the ten-sample law. Its pattern is determined by the full pattern and the chosen set of x-rank indices, whose entropy is at most log binom(n,10). The entropy chain rule proves the bound, with no independence assumption on the latter indices and full pattern.

Thus, using only the positive lower contributions n=11,...,19 and dropping all larger n,

    b(5)>= B(5)/5 + sum_(n=2)^10 Pr(N_5=n) H_n/5
          +sum_(n=11)^19 Pr(N_5=n)*(H_10-log binom(n,10))/5.  (4)

Combine (2)-(4). The [exact phase certificate](../sims/simple7_agent9.py) uses the already proved outward log/exp/Poisson-L enclosures in the earlier two certificates and the exact law generator above. The final outward intervals in units 10^-9 are:

| Quantity | Lower | Upper |
|---|---:|---:|
| upper bound (3) | 1347717589 | 1347717590 |
| lower bound (4) | 1361522292 | 1361522293 |
| reconstruction loss 168e^-10 | 7627188 | 7627189 |
| lower bound (4) minus loss | 1353895104 | 1353895105 |

The strict scalar inequalities certify A(3)<1.348<1.353<A(5). Actual local Python execution passed. The [Lean finite checks](../sims/Simple7.lean) ran under Lean 4.36.0-rc2 with --error=hasSorry: root simple, all seven single deletions simple and distinct, literal deletion list and both scalar comparisons pass (only propext where needed, otherwise no axioms). The large enumeration and interval computation are executed exact integer/rational certificates, not fully kernel formalized; the probabilistic/analytic arguments are proved in prose.

## Status and next directions

This is a new author-level companion awaiting independent review. The internally verified literal Q1.7 is already counted once, and this result does not resolve the stronger conjecture for all nonmonotone laws. Deletion-robust simple skeletons greatly reduce the analytic tail, making exact finite pattern entropies decisive at d=7. For d<=6 one must improve the reconstruction entropy for partially occupied non-simple skeletons or find another mechanism. In particular a generic large-n estimate alone is not sufficient to settle oscillation at those arities.
