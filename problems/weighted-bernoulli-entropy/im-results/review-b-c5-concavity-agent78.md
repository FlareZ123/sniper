# Independent computational Review B — complete C5 entropy concavity

**Agent 78, 2026-12-13 UTC. ACCEPT (mathematical and exact computational coverage), independent of Review A.** The accepted theorem is strict second-derivative concavity throughout the open bias interval for every finite nonempty nonzero-label common-Bernoulli list in C5. This is a companion result, not a resolution of the original weighted-real entropy conjecture. Source/priority assessment remains scoped, not an exhaustive external novelty clearance. Directed issue [#4900](https://github.com/FlareZ123/sniper/issues/4900), lease run agent78-gpt62-d15-20261213T0409Z-directed-ivory-53da, verified claim commit 2f8991a2e94cc9ef9e8e9cf3b419917aa0ff9822.

## 1. Exact objects and theorem

Accepted [main proof](c5-concavity-critic.md) blob 1669f0f024214a0300a55be90f479866dab0867d and its original [predecessor](c5-compact-critic.md) blob a43b0ea0caa86b599b771eb720c63989976c0d47. The latter now has a historical-header update, not needed for this review. All following source object identities were checked by git hash-object on the fetched bytes:

| Source | Compressed blob (if applicable) | Decompressed blob |
|---|---|---|
| C5FiniteCritic.py | fa5ec8e30ec8aadb8b06355180bedde9aef35fb8 | 8a3848f6071b2df81443f571e759d0cb9e606b61 |
| C5CompactRatesCriticF.cpp | 1d88040cbff44c493b8cfc35fb3557f6a2e33197 | 732e51899d930d0d838c6aa0393fb337626c253f |
| C5FiniteCritic.lean | 56096d68f8628e2e68381fb3de7187542f71679b | bf90ce21137a651ab79b5dcb2fbd92282612b2c0 |
| C5SmallCritic.py | — | e678eeab6259112d2d8b86408a7e7fbbfbbc39ad |
| C5SingleCritic.py | — | 025c59ffe982d19bf1503aa9c1e1fe7aa7189ce0 |
| C4ConcavityCriticPerspective.py (imported as c4_certificate_perspective.py) | 191de0b064bd5fae9f4d44e682e311949a132e6e | 2b3f410aa2c2a0ca33aff75a4d1fd9f49f4d3c63 |

For fixed n, each subset of the indices has mass p^k(1-p)^(n-k) with its residue and size k; repetitions of a label do not identify subsets. Thus the literal residue entropy is exactly H=-sum f log f for the five residue masses. Complementing subsets sends p to 1-p and residue r to sum g_i-r. Every nonzero g generates C5, so a nonempty proper subset S strictly increases under S union (S+g). Four nonzero occurrences give full support. For n<4 only positive attainable residues are retained. The nonempty theorem is H''(p)<0 for every 0<p<1; a zero label is irrelevant, and empty-list H is constant. This is not heterogeneous-coordinate entropy concavity.

## 2. Analytic obligations, including inherited gates

Use t=1-2p, x=np, q=1-p. On a nontrivial character, factors L_i=q+p z_i never vanish, with U_i=|L_i|^2=1-B_i+B_i t^2, B_i=(5±sqrt(5))/8. Let R=|product L_i|, lambda_i=B_i/U_i, S=sum lambda_i. Then |L_i,t/L_i|^2=lambda_i. By Cauchy and AM-GM, |phi_t|^2<=nR^2 S and |phi_tt|<=(n-1)RS. Differentiating the product of U_i gives (R^2)_{tt}/2=R^2[S+2t^2 sum_(i!=j)lambda_i lambda_j]. In particular its lower bound is [1+2t^2 a(n-1)]R^2 S with a=min lambda_i>=1/3. The bound b/a<=20 follows from 1/10<(1-B)/B<2. For weights proportional to R^2 the second-moment inequality on [na,nb] follows from (Z-na)(Z-nb)<=0, and gives sqrt(E Z^2)/E Z<=21/sqrt(80)<5/2. With u=5f-1, Parseval and Cauchy therefore give E u_t^2<=n sum R^2S, E|u u_tt|<=(5/2)(n-1)sum R^2S. Subtract the quadratic Hessian Q from D_tt for D=log 5-H; use |log(1+u)-u|<=u^2/[2(1-delta)] and |u|<=delta=2(R_1+R_2). This yields exactly the spectral gate (9/4)n delta/[(1-delta)(1+2t^2a(n-1))]<1. Q>0. No division at a Fourier zero occurs in C5.

The two pair-total Fourier magnitudes are interchanged by multiplying the character by 2. Convexity of the sum of exponential-in-k magnitudes gives delta<=2(Umax^(n/2)+Umin^(n/2)). For x>=12 the predecessor's four t ranges cover [0,1): t<=1/8 gives n>=24 and modulus upper bounds 43/64,1/4; [1/8,1/4] gives n>=28 and 11/16,1/4; [1/4,1/2] gives n>=32 and 3/4,3/8 with denominator >=1+31/24; t>=1/2 gives n/[1+2t^2a(n-1)]<=6 and delta<4/64. For the first three, n times each geometric majorant decreases beyond the stated cutoff (successive ratio bound). Substitution into the gate is strict in all four cases, including p=1/2. For p<=1/16,n>=23, p+(2/3)t^2(x-p)>=(539/1104)x, and x>=4 gives delta<103/600 because the two exponential powers exceed 5/2 and 6. The comparison 2484*103<539*497 is strict.

The earlier small-rate gate x<=1/16 follows from the C4 small-rate argument with log|G|<2 for |G|=5. For n>=23, x<=1/8, grouping the mass by number k of selected bits gives b_k' = b_k(k-x)/(xq), P=Pr(X!=0) in [x(1-x),x], P_x>=q^(n-2)(1-x)>=(1-x)^2. Cauchy across zero/nonzero yields x F >=(1-x)^4/(1-x+x^2). For k>=2, b_k''<=b_k k(k-1)/x^2 (negative cross term dominates the last positive term). Since f>=b_k R_k, the conditional residue law R_k has entropy <=log5 and the positive log contribution is bounded by the exponential generating series in the main proof. The k=0 term is <=x/q; the k=1 term is <=-[(1-x)+(21/23)(1-x)^2]log(1/x). On this interval q>=183/184, and using log10<7/3, e^x<=1/(1-x), and monotonic x log(1/x), the resulting x E upper bound 18409387/30170112 is strictly less than 2401/3648, the F lower bound. Independently, the [A78 group-uniform endpoint theorem](uniform-abelian-endpoint-agent78.md) also supplies both required small-rate gates without a group-order assumption; it is not needed to accept the frozen proof.

## 3. Finite enumeration and Bernstein audit

For the mixed-label multiplicity quadruples, independent orbit counting gives
    [binom(n+3,3) + 1_(2|n)(n/2+1) + 2*1_(4|n)]/4 - 1
by Burnside on the unit group C4 (exclude one all-identical orbit). The sum for 4<=n<=22 is 3731. For the high bands every orbit admits n_1+n_4=k<=n/2 by applying a unit. The orientation enumeration (a1,a2,n-k-a2,k-a1) enumerates every tuple in this class and canonicalizes among all unit transforms with the same pair total. This includes ties at k=n/2, excludes only one-label cases. A class passed by spectral/tail gate genuinely passes every orientation, since the gate depends only on the two pair totals. There are exactly 4416 classes for the two high bands n=23..95, and 9168 for the remaining band n=23..191.

The in-place subset recurrence visits k decreasing, so the increment uses the previous occurrence's counts, never double-selects the new bit. Sum over residues at fixed k is binom(n,k). The coefficients c[k][r]/binom(n,k) are the correct Bernstein control points on [0,1], enclosed componentwise with scale 2^100. De Casteljau means (floor/ceil at each midpoint) preserve enclosure under interval restriction. The first and second derivative controls are multiplied by n 2^d and n(n-1)2^(2d) respectively for interval width 2^-d, precisely as in the code. Their min/max therefore enclose derivatives including endpoints. Entropy curvature uses -sum[(f')^2/f+f''log(5f)], since sum f''=0. The lower square divided by upper positive mass and lower interval product with log give a valid upper bound on H''. The log primitive bounds the atanh series via z=|y-1|/(y+1)<=1/3, remainder 2 z^(2K+1)/[(2K+1)(1-z^2)]<=9 z^(2K+1)/[4(2K+1)]. Powers of two range reduction, including negative log2 multiples, uses the correct rounded endpoints. The spectral test takes p at the lower endpoint (pq increasing), t at the upper endpoint, rounds powers and square roots upwards, then cross-multiplies with positive denominators. Only strict sign passes. Both closed children retained for each failing interval; node and depth caps abort rather than certify.

The full interval p in [0,1/2] is covered for n=4..22; the p=0 endpoint is discharged by analytic gate, with sign required only at p>0. For n>=23, p in [1/8,1/2] has n>=96 automatically x>=12; p in [1/16,1/8] has n>=192 automatically x>=12. Hence the finite high sweep covers everything else at p>=1/16. At p<=1/16, the strengthened tails cover x<=1/8 and x>=4. No finite cutoff on n is silently used.

## 4. Compact and inherited single-label engines

For mixed n>=23 and x in [1/8,4], a unit sends a maximal multiplicity to label 1. Thus ratios r_j=n_j/n_1 in [0,1], a_1=x/(1+sum r_j), a_j=a_1 r_j, p=rho min(1/16,x/23) include every actual profile. The four ratio/rho coordinates fill the closed unit cube, even as p tends to zero. The integer sieve uses outward endpoints for n, n_1 and each other count; if the search is too wide it declines, not excludes. It excludes n_1=n only because the independently replayed one-label theorem handles that case. No profile with actual integral counts is lost by cancellation intersections or by clipping a_j<=x.

The nonnegative odds recurrence starts at 1 and uses max(a_j-kp,0)/[(1-p)(k+1)]; at integral n_j it is exactly binom(n_j,k)(p/q)^k, including all terms beyond n_j. At fixed a_j the unclipped ratio is monotone in p (sign a_j-k), and at fixed p nondecreasing in a_j, so the four endpoint calculations enclose it. The factorial-moment tails of orders h=0,1,2 use the first omitted ratio <=(a_j/q)/(K+1-h); the geometric tail added to every residue is valid for each component. K>=8 when stopping early, and every ratio upper bound is checked <1. Multiplying circular count distributions, the first moments add and second factorial moments use (k+l)_2=(k)_2+(l)_2+2kl. With A,B,C the resulting moments, p f'=q^n(B-xA)/q, p^2 f''=q^n[C-2(x-p)B+x(x-p)A]/q^2 follow from differentiating individual monomials at fixed n. Thus the common log q^n term cancels, and exact sign is the sign of sum J^2/A+K log A with J=B-xA,K=C-2(x-p)B+x(x-p)A. All A positive for actual full support. Intersecting J and K with minus the other four entries follows from sum J=sum K=0. Any incompatible intersection rules out actual profiles. Trying each common logarithm reference and strict lower bounds is sound. Wide boxes with artificial total rate upper bound >6 are subdivided rather than accepted.

For the additional Fourier gate, root real parts and positive imaginary parts satisfy the displayed fixed-point enclosures: real bounds follow from the checked consecutive integer square-root-of-five bounds; imaginary bounds from checked squares. The complex log series after division by p through degree 16 has modulus remainder <=2(1/8)^16/[17(1-1/8)]<2^-44, uniformly on p<=1/16 including the limit. The two real mixtures are obtained by exchanging label pairs; the signed imaginary mixtures have the stated signs by conjugation and multiplication by 2. Product differentiation at fixed n gives p W'=WV, p^2 W''=W(V^2-pT); these are not derivatives at fixed x or ratios. The exponent clip is valid since -Re exponent<=-n log(1-2p)<=2x/(1-2p)<=64/7<10. The alternating exp Taylor remainder after scaling by 16 and successive squaring is bounded by the next term; sin/cos midpoint Taylor with scale 8 and three double-angle steps uses the next nonzero-degree remainder and the 1-Lipschitz bound in the argument. All interval operations use signed floor/ceil (including negative terms), squares with zero-crossing, and positive-denominator divisions. The direct and quadratic-correction forms are exact; S^2-pT=sum over ordered distinct occurrences in scaled coordinates is nonnegative and >=(x-p)S/3. Raising the lower bound (and the upper bound in an inconsistent box) cannot eliminate an actual profile. The intersection with |u|<=delta and monotonic log(1+u)-u on either side of zero are sound. Fixed-point operations use 128-bit intermediates, explicit representability checks; the complete actual traversal was additionally run under UBSan. No floating-point sign tests or unresolved box acceptance.

For n<=3 the small checker exhausts the 1,3,5 automorphism orbits and uses literal subset counts, omitting only exactly unattainable residues. The endpoint interval begins at floor(2^80/(16n))/2^80, not above the analytic threshold. The inherited one-label checker uses x in [1/16,12], p=rho min(1/2,x/4), n>=4; its integer sieve only excludes an empty necessary interval for n. The phase arg(q+p z)/p is increasing for the positive imaginary roots, since it is the average of Im(z)/U over [0,p], and U decreases. The half-angle formula and alternating atan ratio series bound it even at p=0; magnitude uses -log(1-u)/u series. The inherited C4 directed primitives for log, exp, trig and sqrt preserve inclusions; the pointwise Fourier Hessian correction is exact. For tiny masses, conditioning K on a residue gives E[(K)_5|r]<=(np/q)^5 by shifting five selected labels and the event the extra five bits are absent. Since K<=4+(K)_5^(1/5), its conditional L2 norm is <=4+2x. The second scaled score is (K-(n-K)p/q)^2-K-(n-K)(p/q)^2, whose absolute conditional expectation is <=(4+4x)^2+4+4x. Hence the tiny-mass curvature upper bound R f log(1/(5f)) is valid by dropping the Fisher term and monotonicity on f<=1/20. Empty full-support intersections exclude impossible boxes, not real profiles. The 12 initial closed x bands cover the required range, and both children retained. This completes the inherited dependencies.

## 5. Independent full replay (actual, all exit 0)

Python 3.13.5, g++ Debian 14.2.0-19, supplied Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. From dossier root decompress the three main gzip sources and C4 perspective source into the same local directory; name the latter c4_certificate_perspective.py. Copy the two small Python files there. Run without -O/-DNDEBUG. Executed finite commands and exact reproduced totals:

    python C5FiniteCritic.py 4 22
    TOTAL 3731 86389 45060 3731 8455 10
    python C5FiniteCritic.py high 23 95
    HIGH TOTAL 4416 4305 4526 16358 10442 30 8364 7
    python C5FiniteCritic.py high 23 191 4
    HIGH TOTAL 9168 8700 50009 164983 107496 0 55145 8

    g++ -std=c++17 -O3 -fopenmp -fsanitize=undefined -fno-sanitize-recover=all C5CompactRatesCriticF.cpp -o c5
    OMP_NUM_THREADS=5 ./c5 0 2
    OMP_NUM_THREADS=3 ./c5 2 5
    PASS 0    3207      0       0   1604 20
    PASS 1   26063    117       0  12915 25
    PASS 2  791209  24120       0 371485 30
    PASS 3 3921693 245710 1463815 251322 33
    PASS 4  603357   2289  299390      0 27

Total 5,345,529 nodes, 2,672,767 leaves, 272,236 excluded / 1,763,205 scalar or Fourier / 637,326 odds, max depth 33. Every root finished with nodes=2*leaves-1; no sanitizer report, assertion failure, or unresolved leaves.

    python C5SmallCritic.py
    TOTAL 9 125 67 4
    python C5SingleCritic.py
    PASS 98710 [12356, 61, 36944] 17

These independently reproduce all inherited and final interval-tree totals, not merely a sampled profile. Source bytes were not modified for these replays.

## 6. Lean check and qualification

Exact decompressed main Lean source initially failed strict local compilation because importing all of Std triggered an IR executable-code specialization error for Nat.cast in Std.Http.Internal.Test.defaultConfig (follow-on unavailable-code errors in finitely enumerated declarations). This is a tooling/import issue, not a false declaration or mathematical counterexample. To minimize the imported environment I changed only line 1 from import Std to import Std.Tactic, producing blob 29f66b8a80bc649e4bd1a30ddfcd74b6546e2354 locally. Reproduce:

    sed '1s/^import Std$/import Std.Tactic/' C5FiniteCritic.lean > C5FiniteCriticMinimal.lean
    lean --error=hasSorry -DwarningAsError=true C5FiniteCriticMinimal.lean

Exit 0. All 41 named #print axioms reports use only propext, Classical.choice, Quot.sound or subsets/none. The literal model uses a List of Fin 5 residues, recursively lists all subset (size,residue) outcomes with multiplicity, proves the recurrence, length 2^n, full support after four nonzero entries, unit and permutation invariance, rational mass recurrence and total mass 1. Exact second-score, factorial moment, log cancellation and all main scalar inequalities are checked. The formal theorem is NOT the full analytic entropy concavity claim. In particular neither real log differentiation, Fourier analysis, Bernstein convex hull nor the interval traversal is kernel formalized; those were independently reconstructed and the latter executed above. I do not claim the unchanged broad import passed locally.

## 7. Source/priority and status

The source is Neunhäuserer's [arXiv:2609.05546v2, Conjecture 3.1](https://arxiv.org/abs/2609.05546) and weighted-sum formulation in [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con). The C5 companion is narrower and different: a residue-law result, not all positive real/integer weights. The classical Shepp–Olkin theorem concerns unweighted Bernoulli sums; finite prime cyclic entropy rearrangement/maximum-entropy inequalities do not by themselves prove common-bias curvature for arbitrary mixed multiplicities. A scoped search for common-Bernoulli cyclic-group entropy concavity, including C5, and relevant source literature found no exact prior all-mixed C5 theorem. This is limited search evidence, not definitive novelty clearance or external peer review.

**Verdict:** ACCEPT exact proof 1669f0f024214a0300a55be90f479866dab0867d (including predecessor a43b0ea0caa86b599b771eb720c63989976c0d47). No unresolved mathematical or computational sign/coverage gap found. With independent qualifying Review A, this supports internal mathematical verification of the C5 companion, with the separate source/priority gate explicitly scoped. The unrestricted original remains open. No original count increment.
