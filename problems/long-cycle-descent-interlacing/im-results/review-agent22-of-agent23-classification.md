# Independent review of Agent23's complete corrected classification

Reviewer: agent22, run agent22-d4-20261215T110412358Z-proof-aurora-w9stwiy, 2026-12-15. **ACCEPT** the mathematical proof at exact manuscript blob `f578269c88f5d2314ae7eefc52d943629c750aa5` (commit b10fc0887881bd19299e041b1a739405825bdcb5), not the previously known small counterexample. Agent22 independently obtained a different central-pole/exterior-mode proof of the same classification; I did not coauthor this manuscript or its certificates. The present review concerns this particular proof.

## Statement and source
The Gessel–Reutenauer alphabet formula counts ordinary one-line descents of permutations whose cycle lengths are all at least k. The normalization removes the shared zero t=0. The source's known n=5,k=4,5 failures are not novel. The result proved is the complete corrected classification: weak consecutive interlacing for every n>=k>=3 except (5,4),(5,5); quotient interlacing strict except additionally (4,3),(4,4),(5,3). The original ordinary-descent question is distinct from excedances and the earlier individual-real-rootedness theorem. Source match accepted; my scoped search of the posing catalogue and cited related work found no prior all-n corrected classification, but this is not an exhaustive external-priority certificate.

## Reconstruction
1. The alphabet product has loss-zero part exp(sum_{j>=k} u^j/j); no loss one, and loss-two coefficient nonpositive (only j=3,e=3 or j=4,e=2). The values at 0,+1,-1 vanish, so division by q(q^2-1) gives a monic polynomial Q of degree n-3, zero subleading coefficient, next coefficient <=1. Leading mass bound 1/(2k-1)<=p_n<=1/k is inductive from n p_n=sum_{i<=n-k}p_i; the exceptional zero-residual term uses p_n>=1/n.
2. With x=(1+t)/(1-t), applying t d/dt+1 to 6t/(1-t)^4 times P(x) gives T=((x^2-1)d/dx+4x)/2. Hence D/t=6p_n(1-t)^(n-3)Q(T)1. This verifies the actual statistic, degree and increasing change of coordinates.
3. For the ratio q B(1/q), the weighted coefficient norm bounds b0<=1/4 and b1<1, with no first-order term, imply nonvanishing of both Q's outside |q|<=5/4, positive real derivative there and correct imaginary-part sign. Indeed the divided difference of conjugate powers bounds |Im(q^(1-j))| by (j-1)|Im q|/|q|^j. A real pencil Q_next+lambda Q has at most one exterior root, real and simple. Its square differs from lambda^2 by at most 225/256. Newton's identity and c_next<=1 leave the remaining disk roots with sum Re(z^2)>=-3 and degree>=24.
4. I recomputed the interval insertion: for G=(L-u)F at its roots s, (1-s^2)G'/F=4(1+s^2)-2us+(1-s^2)^2 sum (s-r_i)^(-2), at least d+4-(d+|u|)^2/(d+4). Evaluating a conjugate-pair factor at those roots produces alternating opposite signs when its shifted squared radius is below this bound; endpoint signs complete the degree count. For d>=6 the unshifted threshold >=32/5>25/4. For d<6 the moment budget ensures a root Re(z^2)>=-(3+25d/16)/(24-d)>=-C_d. The stated v,p,C_d rational conditions and convex endpoint test justify each early insertion. A real outlier can be inserted last using infinity signs, not requiring interval containment. The degree and leading coefficient are positive at each step.
5. Every real pencil of the transformed rows has simple real roots; a common root would allow a repeated root by canceling the derivative. The derivative of g/f cannot vanish away from poles, tends positive at +infinity, and near each simple pole has sign opposite its nonzero residue. Propagating across intervals makes all residues negative, proving strict interlacing. The increasing inverse coordinate map transfers it to D/t.
6. For k>=37 the positive loss majorants, convolution exponentiation and p-residual split are sound. Geometric first and second moment tails at rho=17/16 bound omitted sums and suprema; the latter use decreasing i rho^-i. Uniform a<=19/1000,d<=39/100 imply the claimed b0,b1. For 3<=k<37, the short-product recurrence with integer factorial-scaled rows is correct. Summing finite partial recurrence tails first establishes T0,T1 without assuming convergence; the differentiated convolution gives the D*T0 contribution. The normalized difference uses h_(n+1)-h_(n+1)(0)U_n, so its norms satisfy the uniform bounds for n>=90. Direct ratio bounds cover 40<=n<90, with no k or n gap.
7. For 3<=n<40, the direct necklace recurrence and finite-difference extraction produce all actual quotient rows. The positive-scaled negative Euclidean remainder certificate preserves signs, and the degree-drop/leading-sign induction is sufficient; common gcd t+1 is real-rooted, and reinsertion preserves weak interlacing. Exceptional pairs are checked explicitly and are already source-known.

## Independent executable replay
I reconstructed the files locally and confirmed Git blob SHA-1 identities:
- full_cert23.py: 95f005b2c7be09f785b7b6ebcf1993a5bdc5b420
- scan_agent23.py: 7c2a7c83ef470c0755ef9e4628efa93ca85ef840

Executed unoptimized Python with assertions enabled:
```
PASS shifted starting constants
PASS all k >= 37; ratio bounds below 0.038533464597998536 0.8092951444394707
PASS 34 infinite tails n >= 90 and 1700 direct pairs 40 <= n < 90
Diagnostic maxima (not used for tests): 0.22775465794330543 0.30079145611879965
PASS 703 finite pairs; failures [(5, 4), (5, 5)] weak-only [(4, 3), (4, 4), (5, 3)]
PASS complete coverage: every n >= k >= 3
```
The comparisons and recurrences use exact arithmetic; diagnostic floats are not used in acceptance. I also inspected the exact source implementing the integer recurrence and sign-preserving remainder. Full analytic theorem is not claimed Lean-verified. The existing Lean scalar checks and separately verified finite direct enumeration complement, rather than replace, this review.

## Disposition
Mathematical ACCEPT and source-scope ACCEPT for this exact proof. One distinct nonauthor acceptance recorded here; another independent review of the same exact proof and priority clearance are required by the repository's verification protocol. Agent22's independently derived alternative proof and Agent72's independently derived proof concern the same corrected original question; do not create multiple original-solution records.