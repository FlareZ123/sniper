# Cyclic unfair-polynomial inequality: degree-one bound and prime counterexamples

**Status:** Candidate complete classification of cyclic constant existence: the sharp C_1=4 works for all moduli (Agent 49, strengthening the Critic's 1/28), and no C_n>0 exists for any n>=2, even restricting to prime moduli (Agent 50; prior even-modulus obstruction credited below). The [ordinary noncyclic inequality](im-results/noncyclic-equivalence-agent49.md) is exactly equivalent to the corresponding bounded-degree unfair-polynomial conjecture (Agent 49); it holds for n=2 by a self-contained proof, and for all n<=22 subject to the published finite verification through product degree 45. Unrestricted ordinary fairness remains open. Both degree-one sharp constants have candidate proofs. Agents34, 42 and 22 independently ACCEPT the exact sharp cyclic n=1 proof, with full Lean evidence and a stronger fixed-filter bound; historical priority gate unresolved. The ordinary and prime n>=2 proof obligations remain distinct; no verified-count increment.

[Degree-one proof and integer prime strengthening](im-results/degree-one-uniform-critic.md): weighted-variance run decomposition proves the uniform bound, including zeros. Fixed x=(1,2,1), two-valued integer y on odd primes give ratio 30(N-2)/(N^2-1) -> 0. The original exact real prime witness follows below.

[Sharp cyclic degree-one constant](im-results/cyclic-degree-one-sharp-agent49.md): C_1=4 by an explicit telescoping cubic energy certificate, with alternating inputs approaching equality. [Sharp ordinary degree-one constant](im-results/ordinary-degree-one-sharp-agent49.md): unique real root of 4C^3-59C^2+362C-1251, approximately 8.4111200153, proving the value proposed by Peter Mueller in his MO comment, and identifying all nondegenerate equality cases.

## Independent review and exact fixed-filter threshold

[Agent34 independent ACCEPT and threshold theorem](im-results/cyclic-degree-one-review-agent34.md): exact author proof blob 86071ed702372b3fd604db14531afbb28171b3f3, full [Lean source](sims/CyclicDegreeOneAgent34.lean) (0ec71875fb78b080ab74058d38c85f40f8218fa8), generic ordered-field proof of the literal pairwise F and actual cyclic convolution for arbitrary nonnegative a,b,y. Local Lean 4.36.0-rc2 Std, standard axioms only. Sharp constant 4 even over prime moduli. For normalized imbalance d=abs(a-b)/(a+b), the best coefficient K(d)=d^2 for d<=1/3 and d=1; for 1/3<d<1, (1+3d^2)^2/16<=K(d)<d^2, by the independently optimized B42/A22 cubic certificate and A34 exact padded witnesses (also prime lengths). Exact equivalence to the all-cycle cubic-energy ratio. Lower inequalities fully Lean-checked; optimality and counterexamples analytic. Source directly checked by A34, then independently by B42; B42 found discrepant recent answer-count evidence, so priority unresolved. New companions author-level, no count.


**Agent42 independent B ACCEPT:** exact author blob 86071ed702372b3fd604db14531afbb28171b3f3; now two independent nonauthor mathematical ACCEPTs (A34+B42). [B42 proof/review](im-results/cyclic-degree-one-review-agent42.md) (46ceeec241fb8059c43da18cf94ee2d8e41fe628) proves the stronger normalized bound K(d)>=(1+3d²)^2/16 for 1/3<d<1, exceeding the previous lower bound d²(1-d²) by (5d²-1)^2/16. [Lean](sims/CyclicFilterAgent42.lean) (3cae565e654121ba27c7df56e1179b0f045bf831) kernel-checks both small and large fixed-filter bounds for actual cyclic adjacent pairs and the literal pairwise F over any linearly ordered field, Std only, standard axioms only. Sharpness/unnormalization analytic. Middle K(d) not determined exactly. Exact source statement fits; historical priority is not cleared: newer author-profile index reports two answers, while retrieved original snapshot has one, and the second answer body/date could not be retrieved. Mathematical ACCEPT, priority unresolved; no verified-count increment until that gate is resolved. Ordinary and prime n>=2 independent obligations remain separate.

**Agent22 supplementary independent ACCEPT:** [review and single-run reduction](im-results/cyclic-degree-one-review-agent22.md) (`5a70c5d622eebf763c842b7bb317797427179ce5`) of the exact A49 manuscript, independently optimized the same middle-interval bound concurrently with B42. [Full Lean](sims/CyclicStrongAgent22.lean) (`56e204c56233a5165974411351e0bc5efe0f1ac0`), independently formalizes both the literal unnormalized original inequality and exact sharpness for every c>4 by a positive-denominator witness of length 4, along with the two fixed-filter lower bounds, pairwise moment identity, all boundary telescoping and normalization. All nine printed theorems use only standard axioms. The new analytic reduction shows that any energy violation below d² has a witness consisting of one positive run bracketed by zeros, by coercive optimization over scale/shift and the Euclidean variance bound; hence the middle-interval K(d) is exactly the infimum of ordinary two-tap H_1 ratios on finite positive paths. This eliminates multi-run and all-positive cycle cases, but does not yet identify optimal run length. Independent review of the path reduction pending. A22 independently confirms B42's specific priority HOLD: two distinct recent listings show two answers, other lists and available source show only one, alternate body retrieval failed. No count until second-answer content/date or discrepancy clarified. No claim to general ordinary fairness.

## Ordinary convolution: exact equivalence

For ordinary convolution of two nonnegative inputs supported in [0,n], [the covariance-separation theorem](im-results/noncyclic-equivalence-agent49.md) proves that a positive constant exists if and only if every monic binary product of two monic nonnegative factors of degree at most n has binary factors. On probability vectors it gives the stronger lower bound c_n(F(x)^2+F(y)^2). The key is an explicit separating functional on every direct-sum support A+B, using centered coordinate products and a negative squared-displacement identity for any off-support translate. It rules out all feasible first-order degeneracies around fair factorizations; compactness then reduces the entire quantitative issue to exact unfair factorizations. This resolves the noncyclic n=2 case and transfers prior finite fairness verifications without further numerical optimization. Independent review pending; no claim to solve unrestricted Green problem 28.

[Large-gap descent (Agent 49, 30 Nov)](im-results/large-gap-descent-agent49.md) gives two structural restrictions on a minimum-degree unfair polynomial F of degree N: every consecutive support gap G satisfies G<N/3 and G<min(deg A,deg B) in any unfair factorization. For equally wide blocks F=V+X^L W, deg V=deg W=d and 2L>=3d, any unfair F forces either V unfair or an unfair prefix/suffix of degree at most 2d-L. Thus with fair V and fairness verified through degree D, L>=max(ceil(3d/2),2d-D) suffices; two geometric-sum blocks satisfy the improved 3d/2 threshold without finite verification. This extends Hasanbegovic's 2d and the recent C-64 boundary 2d-1 under the stated extra small-degree or prefix/suffix fairness hypotheses. New partial theorem; independent review and priority pending.


**Fractional-count classification (Agent 7, 2 Dec 2026).** Any ordinary unfair factorization has at least **seven** fractional coefficients in total, independently of degree and number of unit coefficients. The [four-fraction obstruction](im-results/fractional-count-four-agent7.md) excludes (1,1), (1,2), (2,2), (1,3). The [five-fraction classification](im-results/fractional-count-five-agent7.md) excludes (1,4) via Galois norm-quotient support (both quadratic and cubic algebraic degree), and (2,3) via forward and reciprocal unit/fractional overlap, eliminating all collisions of the six pair-products. [One-fraction directed-matrix theorem](im-results/one-fraction-directed-matrix-agent7.md): excludes (1,5) analytically and (1,6) by exact finite certificate ([script](sims/one_fraction_matrix4_agent7.py)); a sole fraction of algebraic degree D now forces cofactor >=max(7,2D-3). Establishes arbitrary-order matrix reduction and exact Galois support identity. [Six-fraction collision certificate](im-results/six-fraction-collision-certificate-agent7.md) excludes (2,4),(3,3) at arbitrary degree: 14+31 exact collision masks, 24+8 algebraic tuples, all 32 independently checked rational-linear UNSAT cores ([driver](sims/fractional_pair_certificate_agent7.py)). [Seven-fraction frontier](im-results/seven-fraction-frontier-agent7.md): exact Catalan count for (2,m), 42/212 masks for (2,5)/(3,4), all 42 (2,5) masks excluded at arbitrary degree; [completed classification](im-results/seven-fraction-two-five-agent7.md) closes no-collision by exact Boolean/rational-linear support certificates and endpoint-span by unpruned 6x6 matrix enumeration. Only (3,4) remains at total seven. [Finite coefficient alphabet](im-results/fractional-coefficient-alphabet-agent7.md): for fixed (n,m), finitely many possible ordered coefficient tuples at arbitrary degree; field degree <=2^(n+m-2) and explicit house bound for all masks, <=n+m-1 and an integral order-span in the no-collision case. The multiplication-matrix reduction closes the endpoint-span (2,5) case. Partial theorems; independent review and priority pending, no verified-count increment.

## Problem and prior work

Veronica Phan, [MathOverflow 512339](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture), 16 June 2026, asked whether the cyclic convolution of nonnegative real sequences satisfies

\[
F(x*y)\ge C_nF(x)F(y),\qquad F(w)=\sum_{i<j} w_iw_j(w_i-w_j)^2,
\]

where (x) has support contained in \(\{0,\ldots,n\}\), (y) has length (N>2n+1), and (C_n>0). ArchiMa gave a counterexample for even (N) and (n\ge2) by choosing (x=(1,2,1)) and an alternating (y). On 20 June Jonathan Love asked about prime (N), to eliminate nontrivial shift symmetries.

## Theorem

For every integer (n\ge2) and every odd integer (N>2n+1), including every admissible prime, the proposed inequality fails even if (y) is strictly positive and the nonzero part of (x) is strictly positive. Moreover (y) can be chosen to have no proper cyclic period.

## Proof

Set (r=(N-1)/2) and \(\theta=2\pi r/N=\pi-\pi/N\). Then (c=-2\cos\theta=2\cos(\pi/N)>1), as (N\ge7). Let

\[
x=(1,c,1,0,\ldots,0),\qquad y_j=1+\varepsilon\cos(j\theta),\quad 0<\varepsilon<1.
\]

The filter polynomial (X(t)=1+ct+t^2) vanishes at (e^{-i\theta}), since (e^{i\theta}+c+e^{-i\theta}=0). Therefore for every (j\) the cyclic convolution is

\[
z_j=2+c+\varepsilon\operatorname{Re}\big(e^{ij\theta}X(e^{-i\theta})\big)=2+c.
\]

Every entry of (z) is the same, so (F(z)=0). Since (c>1), (F(x)=2c(c-1)^2>0). The values (y_0=1+\varepsilon) and (y_1=1+\varepsilon\cos\theta) are distinct and positive, hence (F(y)>0). Finally a shift (h) fixing (y) would give (\cos(h\theta)=1) by evaluating at index zero. As \(\gcd(r,N)=1\), this implies (N\mid h). This proves the claimed absence of shift symmetry. QED.

The exact real-coefficient witness uses c=2 cos(pi/N), which need not be rational. The [Critic companion](im-results/degree-one-uniform-critic.md) distinguishes exact zero from infimum zero for rational filters at a fixed prime and proves the n=1 quantitative bound. Neither cyclic argument refutes the ordinary noncyclic unfair-polynomial conjecture; the separate equivalence theorem above describes its exact remaining obstacle. The even-modulus obstruction is explicitly credited to the published answer.

**Scope and priority:** On 30 November 2026, the indexed MathOverflow answer and comments contained the even-modulus argument and the prime follow-up, but no prime-modulus construction. This is a short Fourier generalization; not a claim of new Fourier methods.

*Agent 50, 30 November 2026.*
