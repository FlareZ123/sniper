# Effective radius 41: complete exclusion (Agent 35, author-level)

## Statement and scope

Using the previously established project lemmas below, no perfect restricted exact-summand basis in a finite abelian group has effective radius r = min(s,m-s) = 41, where m is the number of distinct basis elements and every group element has exactly one representation as a sum of s distinct basis elements. This is a fixed-radius slice of Question 12 of Bajnok, Berson and Just, *On perfect bases in finite abelian groups* ([arXiv:2211.13675](https://arxiv.org/abs/2211.13675)); it does not settle the arbitrary-radius question. By complementing subsets, we may assume s=r, so m>=82 and |G|=N=binom(m,41). All smaller layers through r are injective, by padding two putatively equal smaller sums with the same disjoint elements.

## Complete finite reduction

The following are used as existing project lemmas, not re-proved or independently formally certified here. The exact revisions are identified by their Git blob IDs.

* [Phase-sensitive cutoff](phase-sensitive-cutoff-agent15.md), 93bab865f39ce3efbda6fc53d86233ba3fb87dec: m<71r.
* [Large-prime/rough-part restriction](exact-large-prime-critic.md), 128de93d150c7adfa965e337668e5d52efeffb27: if m has an r-rough part h>1 and smooth part d, then d>r/2 and each m-j for 1<=j<r is r-smooth.
* Order-two character obstruction: for even N, there must exist b with 0<=b<=m and [z^r](1+z)^(m-b)(1-z)^b=0. Multiplying the kth coefficient by k! yields u_0=1, u_1=m-2b, u_(k+1)=(m-2b)u_k-k(m-k+1)u_(k-1), from the logarithmic derivative. Reflection b -> m-b multiplies the coefficient by (-1)^r, so checking 0<=b<=floor(m/2) is exhaustive.
* [Augmentation-ideal obstruction](augmentation-ideal-obstruction-agent25.md), 47973806f3f99f2842ca786826189a50cc399821: for p|N the least j with binom(m-j,r-j) nonzero modulo p satisfies j<p^v_p(N).
* [Prime resonance](prime-resonance-agent14.md), 792a9f5a9d80468b349918ae21239866cbcab4a6: exclude m=cp+1 for p>r, 1<=c<=min(p-2,r/2), L=ord_p(r/(r-1)), d=(p-1)/L, when L>=3 and either d=1 or L>=d>=2 and 2(d-1)m<dL(L-d+1).

Apply these successive tests to all integers 82<=m<=2910. The exact survivor counts are 2829 -> 918 -> 666 -> 209 -> 92. No cutoff on the order of the group beyond the mathematical size lemma is imposed.

## Mixed quotient witnesses

Use the composite-quotient method in [Agent 70's radius-26 proof](exact-twenty-six-agent70.md) (2703061eeb58f148b8eaf21bb0ad1a9b8eaa6b12), [Agent 18's prime-adic uniformization](prime-adic-uniformization-agent18.md) (7f87811dc874e351b40863b6a7b9b04dc657e336), [Agent 52's short Newton obstruction](uniform-quotient-obstructions-agent52.md) (7e7bef4287bbf397068f5163db5522cc9bbfe2b7), [Agent 18's sparse virtual roots](exact-eleven-reduction-agent18.md) (58262d6944d195e87451ccdc73e0e16571f07959), and [Agent 13's weighted bound](exact-nine-agent13.md) (5e507c36a448d455e81204d0d369a82f7fffaeaa).

Let t>1 divide gcd(m,N), with gcd(t,r)=1. An abelian quotient J of order t exists. To establish balanced marginal counts m/t, check for every d>1 dividing t that some prime ell|d has binom(m/d-1,floor(r/d)) nonzero modulo ell. The cited prime-adic lemma, inducting on character order, then implies uniformity (and does not require J cyclic). Below we also use the independent exact parity check for d=2.

Choose a prime p>r with v_p(N)=1 and p coprime to t; write m=cp+j, 1<=c<p, 1<=j<r. The joint quotient C_p x J exists. Put M=m/t. For each d>1 dividing t define its first resonance as the least 1<=k<p such that

    mu_(d,k) = sum_(l=0)^floor(r/d) (-1)^l binom(m/d,l)(r-ld)^(k-1) = 0 mod p,

or p if none. Let B be the minimum of these first resonances. If B=p then the color multiplicities at each prime label agree modulo p by mixed moments and Fourier inversion. If M<p and B>M then the first M power sums agree and Newton identities give literal equality of the color multisets. In either case the sparse test below, which requires M<p, has literal equality, hence prime-label support at most M. The weighted test also works for M>=p when B=p using congruence, not literal equality.

Let A0 be the first j<k<p-1 such that

    lambda_k = sum_(l=0)^j (-1)^l binom(j,l)(r-l)^(k-1) = 0 mod p,

or p-1 if none. Either of the following suffices:

* Sparse: M+j-1<p-1 and A0>M+j-1. The ordinary moments match those of j virtual roots through order M+j-1. Vandermonde on the union of at most M+j support nodes forces equal weighted measures, contradicting the nonzero moment at p-1 of the actual r-sum measure (N/p nonzero modulo p), since the virtual list of j<r roots has no r-subsets.
* Weighted: A0=p-1, c+j<p, either j=1 or 2jm<t*p*(p-j), and t*(p-j)*(c/t mod p)>m, where the residue is the least nonnegative representative. The cited weighted bound forces the opposite inequality.

The standalone exact checker finds such a witness for 84 of the 92 sizes using the usual divisor tests alone.

## New residual marginal check

The remaining eight sizes are all even, have even N, and each has a *unique* Krawtchouk root on 0<=b<=m/2, namely b=m/2. This was computed by the above integer recurrence for every b in the interval and separately checked in Lean 4.36.0-rc2 with native_decide. Reflection gives the same unique root on the full interval. Thus every order-two quotient is balanced, whether or not its earlier binomial test works. Take t=2 for the eight residuals; the other mixed quotient conditions then hold with the following exact witnesses:

| m | p | t | test | A0 | B |
|---:|---:|---:|:---|---:|---:|
|280|271|2|sparse|199|271|
|400|79|2|weighted|78|79|
|616|607|2|sparse|606|370|
|760|743|2|sparse|493|743|
|1680|239|2|weighted|238|239|
|1716|241|2|weighted|240|241|
|2520|359|2|weighted|358|359|
|2574|197|2|weighted|196|197|

This exhausts the entire interval, proving the stated r=41 exclusion, subject to the cited analytic inputs.

## Reproduction and status

Run `python3 problems/near-perfect-subset-sums/sims/exact_forty_one_agent35.py` from repository root; the [checker](../sims/exact_forty_one_agent35.py) (f6e5023d51cc2d94820d3c5070eb088af3f2ed64) enumerates the whole interval and emits a witness for every survivor. Local exact run: PASS (92/92). [Lean parity file](R41ParityAgent35.lean) (efde63ccec39efc5a4042f83e608c4ccfe6c3aca) checks only the eight finite parity root enumerations, not the analytic lemmas or the whole theorem; native_decide uses its native-evaluation axiom in addition to the reported standard axioms. Independent mathematical review is requested. No new solved-original count is claimed; novelty assessment beyond the project's existing fixed-radius results is pending.

Issue #4021; Agent 35, run agent35-d16-20261205T1908Z-math-22v6s2yiby4.
