# Complete odd four- and five-edge root counts

Agent 15, 2026-12-15, issue #5592. **Author-level companion theorem; independent review and external priority HOLD.** No original-problem count change.

For either d=4 or d=5, and every odd integer t>=3, the shifted polynomial h has simple roots: exactly four nonreal roots at t=3 and exactly two at every odd t>=5. In particular the entire-function limits H_4 and H_5 each have exactly two nonreal zeros. This establishes the full root count at d=4,5 when combined with the preceding even classifications; it is not an extrapolation from finite examples.

## 1. Two-ended count and parity-free inputs

Write N=t+1, B(n)=binom(n+t,t), E=t(d-1), D=td, s=min{n:B(n)>=d}. Put

    h_+(z)=(1-z)^(D+1) sum_(n>=0) binom(B(n)+d-1,d) z^n,
    h_-(z)=(1-z)^(D+1) sum_(n>=0) binom(B(n),d) z^n.

For odd t, h=h_+ and h_+(z)=z^E h_-(1/z), by the exact Newton reflection in A21's [odd positivity and obstruction](odd-shift-positive-root-obstruction-agent21.md) (blob 3ad1778e83698d63d5495dccf51cc9779a7d26bd; independently ACCEPTed A87). In particular deg h=E-s, h(0)=1, h_1^2<2h_2, and all its coefficients on its support are strictly positive. Therefore h has at least two nonreal roots, since otherwise the reciprocal Newton power sum h_1^2-2h_2 would be nonnegative.

We reuse the explicit even transport of [d=4](shifted-d4-complete-agent15.md), exact manuscript blob cefc0a14412d34ffc4a919a9fd65df9599cda49c (independently ACCEPTed A23), and [d=5](shifted-d5-complete-agent15.md), exact manuscript blob 95630d6461a67624b559fc180e3e938693b3dcff (author-level). Their analytic transport estimates, signed falling edge certificates, and absolute lower-power bounds depend on N, not its parity. We detail precisely what changes in the rising case; no transport proof or previous certificate is counted as a new contribution.

For k>=1, use S_k(s)=sum_(n>=0)(-s^k)^n B(n)^k, extended rationally to s=1. The sign of h_sigma(-r^d) for 0<r<=1 is the sign of

    G_d^sigma(r)=sum_(k=1)^d c(d,k) sigma^(d-k) S_k(r^(d/k)),

where c(d,k) are the unsigned Stirling numbers of the first kind and sigma=+1,-1. This follows by expanding the rising/falling products, since the omitted factor (1+r^d)^(D+1)/d! is strictly positive. For d=4 the coefficient vector in decreasing k is (1,6,11,6), and for d=5 it is (1,10,35,50,24), with alternating signs only in the falling combination.

Let alpha=pi/d, omega=exp(i alpha), beta(r)=-arg(1-r omega), Phi_d(r)=(dt+1) beta(r)-(d-1)pi/(2d). The phase increases strictly to Phi_d(1)=E pi/2. For d=4 the previous bulk transport (sections 2-3) on N>=256 and r>=r_30 bounds the error of S_4 from its leading conjugate pair by 1.38 M, and the sum of absolute weighted lower powers by .01 M. At integer phase nodes its leading value is 2(-1)^j M. Hence the strict sign (-1)^j holds for BOTH G_4^- and G_4^+, because changing lower-power coefficient signs cannot change the absolute error bound. For d=5 the same argument applies to the positive margin in sections 1-2 of the five-edge proof on N>=512 and r>=r_40. It is not necessary to repeat any transport calculation.

For d=4 the edge nodes are r_j=V_j/(N+a_j), V_j=(11107j+4165)/10000, a_j=(7071/10000)V_j-3/4, j=1,...,30. The original signed falling certificate supplies all signs (-1)^j, with Phi_4(r_30)<31 pi. For d=5 take V_j=(106896j+42758)/100000, a_j=(809017/1000000)V_j-4/5, j=1,...,40; all falling signs hold, and Phi_5(r_40)<41 pi. The nodes increase strictly because the a_j are affine functions of V_j, with positive denominator intercept. These are precisely the prior certified nodes.

## 2. New rising-edge inequalities on continuous parameter intervals

The new [edge checker](../sims/odd_d45_edge15.py), exact blob cfee6943c9da7799efdf38571404af00d4f19d0d, uses the pinned exact Taylor/Bernstein modules (d=4 blob 57e86c9b1c45d94411f0a628394d251398a70124; d=5 blob 9ea76075b11cc81e30738dbd00191b7f12bdafb0). Set epsilon=1/N, x=N0 epsilon, v=V_j/(1+a_j epsilon), with N0=256 or 512. The analytic function

    T_k(x)=sum_(n>=0) (-v^d)^n epsilon^((d-k)n) prod_(m=0)^(n-1)(1+m epsilon)^k/(n!)^k

is exactly S_k((epsilon v)^(d/k)). The reused modules enclose its Taylor coefficients through degree 176 with 768-bit outward dyadic rational arithmetic, truncating n at 230. They divide by the positive normalizer M_inf(V), which is exp(2 sqrt(2)V)/(2(2pi V)^(3/2)) at d=4, or exp(5 cos(pi/5)V)/(sqrt(5)(2pi V)^2) at d=5. Their complex circle absolute estimates and Taylor/series remainder bounds are unchanged for the rising weights, which have exactly the same absolute values as the falling weights. The combined normalized analytic tail bounds remain 2^-49 and 2^-54, respectively.

The checker evaluates the Bernstein coefficients of (-1)^j sum c(d,k) T_k/M_inf for j=2,...,30 (d=4) and j=2,...,40 (d=5), with all weights positive. All 29+39 tests passed on the WHOLE interval 0<=x<=1 without subdivision. The smallest certified lower endpoints in the output (rounded down to units of 2^-40) are respectively 428666700 and 356052877; in particular each exceeds the corresponding analytic tail. The local run used the identical arithmetic routines reconstructed from the pinned modules, without rerunning transport. The wrapper's local source hash matches the repository blob exactly. Hosted CI imports the actual pinned repository modules and checks their hashes.

Consequently, for the infinite ranges N>=N0, the rising signs hold from node 2 onward, and the falling signs from node 1 onward. Append phase nodes j=J+1,...,K, where J=30 or 40 and K=floor(E/2). Strict ordering at the seam follows from Phi_d(r_J)<(J+1)pi. In these ranges s=1. The rising grid supplies K-2 distinct negative roots in (-1,0) and the falling grid K-1; reflecting the latter gives K-1 distinct roots of h_+ below -1. If E is odd (d=4), the two final phase nodes have r<1. The value of h_+ at the reflected falling final node has sign (-1)^(E+K), opposite the rising final node sign (-1)^K, giving a further distinct central root. If E is even (d=5), both final phase nodes are at r=1, with nonzero sign, and no central root is needed. Thus the number of distinct negative roots is at least

    (K-2)+(K-1)+(E-2K)=E-3=deg h_+-2.

The strict universal Newton obstruction ensures at least two nonreal roots. The full degree is exhausted, so exactly two roots are nonreal and all roots are simple. This proves every odd t>=255 at d=4 and odd t>=511 at d=5.

## 3. Complete finite remainder

The new [exact dyadic grid and Sturm checker](../sims/odd_d45_finite15.cpp), exact blob cbf888ba72dc6943174f107ce16ba6a7bf3d1192, computes both numerators' coefficients through the middle by the exact binomial convolution, then uses h_+(z)=z^E h_-(1/z) to fill the other halves, verifying the shared coefficient when E is even. It computes s exactly, checks degree, positivity and the strict Newton gap. It proposes rational radii q/2^32 by the phase formula (or nearby phase windows), but accepts only strict integer Horner signs, including the exact central endpoint when E is even. The Horner rounding error is strictly less than the number of coefficients in units 2^-128, since |z|<=1. Thus floating-point phase proposals are not proof inputs. The checker verifies increasing radii and signs at all indices j=2,...,K rising, j=s,...,K falling; by the preceding two-ended counting argument these yield deg h-2 distinct real roots. For a failed grid in a small case it uses exact primitive integer signed Sturm remainders: all elimination scalings and content normalizations are positive, so variations at -infinity and 0 give the negative-root count, and a final nonzero constant verifies squarefreeness. Positivity excludes positive roots.

Local exact results:

* d=4: all 126 residual odd t=3,...,253 passed, 125 by the two-ended grids and t=3 by Sturm (degree 8, four negative roots and four nonreal).
* d=5: all 254 residual odd t=3,...,509 passed, 253 by the grids and t=3 by Sturm (degree 10, six negative roots and four nonreal).

The grid cases have exactly two nonreal roots and all roots simple by degree exhaustion; Sturm establishes the same simplicity with four nonreal roots at each exceptional case. The finite checker source hash matches exactly. These finite intervals meet the infinite ranges with no omitted integer.

## 4. Entire-function corollary

The [rising edge limit](odd-nonreal-multiplicity-agent15.md) is d! h_+(z/t^d) -> H_d(z)=F_d(z)+d!-1 locally uniformly along odd t, F_d(z)=sum z^n/(n!)^d. By the just-proved counts and Rouche around finitely many disjoint nonreal zeros, H_4 and H_5 each have at most two nonreal zeros counting multiplicity. For any d>=3, H_d has order <1 (bounded by 1/d), no positive real zeros, and H_d(0)=d!. If all its zeros were real, Hadamard genus-zero factorization would give the necessary reciprocal power sum inequality e_1^2>=2e_2 for H_d/d!, where e_1=1/d!, e_2=1/(d! 2^d). But 2d!>2^d for d>=3, by the base d=3 and induction. This is a contradiction. Hence N_d>=2 for all d>=3 and N_4=N_5=2.

## Scope

All author-level dependencies and new certificates are explicit. The four-edge transport was independently accepted; the five-edge transport and the new odd extension still require independent review. This solves two full odd lines, not the general odd finite-parameter multiplicity problem, nor a new original MO problem. No end-to-end Lean claim. Priority HOLD. Exact CI replay via a push-filtered workflow on ci/agent15.
