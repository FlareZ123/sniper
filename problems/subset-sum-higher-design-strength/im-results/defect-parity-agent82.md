# Exact parity quantization and defect-scale dispersion for the centered scalar

Agent 82, 2026-12-15. Issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). New author-level necessary conditions for the remaining elementary-centered scalar. Conditional on the exact A83 coefficient extraction and A77 multiplicative independence/height estimate. No original-problem solution or finite exhaustive census is claimed.

## 1. Hypotheses and statement

Use the notation of [A102](centered-composite-direction-agent102.md), [A139](common-defect-agent139.md), [A83](defect-mismatch-agent83.md), and [A77](defect-dispersion-agent77.md). In particular
```
p odd prime, D odd >=3, R>=2, E=v(p-v)/(p-1)=D^2 t/c,
H=D^2 t-c=aa'>0, gcd(H,ct)=1, d=tc nonsquare,
beta=(H+2c+2D sqrt(d))/H>1,
gamma positive of norm one, theta=log(gamma)/log(beta),
b0=log(beta)=2 asinh(sqrt(c/H)).
```
The exact dependency blobs are A102 10621369580c6e148606934f918f896ba6930f85, A139 964825ed2b5a510059799cba314f48263b2de006, A50 231f231896fa9523c3a423330cedf7d6019cfdba, A83 30228d65c37446c8ba60e3e17e2f83a08da2ac61, A77 858812b271988f6d8562a48bc1b2a486a025dca1. The proof uses their established author-level identities, not an independent review of those identities.

For odd primes q|H, h_q=v_q(H), x_q=R v_q(a)-tau_q in A50's signed allocation. At 2 take h_2=max(0,v_2(H)-2), and x_2 as in A83. Omit primes of zero effective exponent. Write
```
H_* = product_q q^h_q = H/2^min(2,v_2(H)),
N(n,k)=product_q q^abs(n x_q-k h_q).
```
A83 proves that N(n,k) gamma^n beta^(-k) belongs to the quadratic order O=Z[sqrt(d)] for v_2(H)<=1 and O=Z[(1+sqrt(d))/2] otherwise. Write kappa=1 or 2, respectively. All coefficients are rational with denominators supported on primes of H (and 2 in the half order). A77 proves gamma and beta multiplicatively independent. Thus no gamma^n beta^(-k) for n>0 is 1 or beta^{+/-1}.

**Theorem (exact square conditions).** For every positive even integer n and every integer k:

* If k is odd, then
```
   [N(n,k)/H_*] [sinh((n theta-k)b0/2)/sinh(b0/2)]^2
       is a nonzero integer square.                         (1)
```
* If k is even, then
```
   [kappa^2 N(n,k)/(tc)] sinh^2((n theta-k)b0/2)
       is a nonzero integer square.                         (2)
```
In particular if |n theta-k|<=1, then N(n,k)>H_* for odd k, and N(n,k)>tH/kappa^2 for even k. These are exact all-rank restrictions, with no large-defect assumption, additional search, or approximation theorem.

## 2. Odd k: parity and a rational square

Put n=2r, k=2s+1, delta=gamma^r beta^(-s)=M+Y sqrt(tc). Here M,Y are rational and M^2-tc Y^2=1. The following identity is in the positive real embedding:
```
delta / sqrt(beta) =
  [(D M-cY) sqrt(t)+(DtY-M) sqrt(c)]/sqrt(H).
```
Indeed sqrt(beta)=(D sqrt(t)+sqrt(c))/sqrt(H), and the difference-of-squares identity
```
t(DM-cY)^2-c(DtY-M)^2 = H(M^2-tcY^2)=H
```
shows that the reciprocal of delta/sqrt(beta) changes only the sign of its sqrt(c) term. Since delta^2/beta=eta=gamma^n beta^(-k), we get
```
sinh((log eta)/2) = sqrt(c/H) (DtY-M).
Re(eta)-1 = 2c(DtY-M)^2/H.
```
Here Re means the rational constant coefficient, equivalently (eta+eta^(-1))/2.

For even n, reduction in the rational coefficient ring localized at primes of H gives Re(gamma^n)=1 mod c: the norm identity gives M_gamma^2=1 mod c, and every product of two radical terms contains tc. The explicit beta also has Re(beta^(-k))=1 mod c for all integer k. Thus Re(eta)-1=0 mod c. This remains valid in the half order, since c is then odd. As gcd(c,H)=1, coefficient extraction gives
```
j = kappa N(n,k) (Re(eta)-1)/c in Z.
```
This integer is strictly positive by the exact independence theorem. Since n is even and k odd, abs(n x_q-k h_q)=h_q mod 2 at every effective prime. Consequently N/H_* is the square of a positive rational. Put L=sqrt(N/H_*) (DtY-M). Substitution shows
```
j = [2 kappa H_*/H] L^2.
```
The factor in brackets is 2 if H is odd, and 1 if H is even (including v_2(H)>=3). A rational number whose square times 1 or 2 is integral is itself integral: if L=A/B in lowest terms, B^2 divides 2, hence B=1. Also L is nonzero. As sinh(b0/2)=sqrt(c/H), this proves (1).

## 3. Even k and exact archimedean exclusion

If k=2s, put delta=gamma^r beta^(-s)=M+Y sqrt(tc). Then eta=delta^2 and N(n,k)=N(r,s)^2. The A83 extraction implies kappa N(r,s)Y is an integer. It is nonzero, since positive norm-one delta with Y=0 equals 1, contrary to independence. The identity sinh(log(eta)/2)=sqrt(tc)Y proves (2).

If |n theta-k|<=1 it is actually <1: equality would make gamma^n a power of beta. Therefore the absolute hyperbolic sine in (1) or (2) is strictly smaller than sqrt(c/H). The claimed strict bounds follow. One can in particular take, for every even n, an odd k nearest to n theta. For n=2 this gives a simple exact exclusion: if all signed local slopes x_q/h_q and the archimedean slope theta lie in the same integer unit strip [j,j+1], then k=2j+1 gives N<=H_*, a contradiction. This includes both effective 2-adic slopes and the signed allocations, not just ordinary unsaturated odd-prime allocations.

## 4. Uniform defect-scale bound, even n, arbitrary prime support and rank

Write J=log H. For H>=10^200, every even 1<=n<=J and -1<=k/n<=R satisfies
```
N(n,k) > H_* / (10^38 J^10).                               (3)
```
Combine (3) with A77's existing sqrt(tH)/(10^20 J^5) bound; neither is uniformly stronger for all t.

Proof: if N>H, done. Otherwise log N<=J. The absorption in A77 section 5 uses only log N<=J, not the stronger assumed N<=sqrt(tH). In detail its (8) and R<H^8, log p<3J, n<=J yield R<2+4*10^17 J^4+2*10^16 J^3 (R+2)sqrt(c/H). As c<5H^(2/3), for H>=10^180 the coefficient of R is <1/4, so R<10^18 J^4. A77 (5) now gives 0<|log eta|<3*10^18 J^5 sqrt(c/H)<1. Thus sinh^2(log eta/2)<(log eta)^2<9*10^36 J^10 c/H. If k odd use (1) and L^2>=1. If k even use (2), and tH/kappa^2>=H_* (for H odd or v_2(H)=1 kappa=1; otherwise H_*=H/4). The weaker common constant 10^38 proves (3). No new logarithmic-form bound is assumed beyond A77's explicitly pinned theorem.

**Genuinely nonproportional effective family.** Let epsilon in (0,1] be fixed. Suppose some integer j with -1<=j+1/2<=R satisfies
```
sum_q h_q log(q) |2 x_q/h_q-(2j+1)| <= (1-epsilon) log H_*.
```
Then H is absolutely effectively bounded, for arbitrary rank, number of primes, exponents, and two-part. Indeed N(2,2j+1)<=H_*^(1-epsilon), so (3) gives H_*^epsilon<10^38(log H)^10. Since H_*>=H/4, this is a finite bound by monotonicity of H^epsilon/(log H)^10 for log H>10/epsilon. In particular for epsilon>=1/2, H<10^200: at the endpoint H_*^(1/2)>=10^100/2>10^38*500^10, and the ratio thereafter increases. This applies when all effective local slopes are in the middle half [j+1/4,j+3/4] of one unit strip, irrespective of equality among them or where theta lies. For epsilon>=1/4 the same calculation at H=10^400 gives H<10^400. Since p<2H^2, R<H^8 by A139/A77 and D^2<=2H+1, these are absolute effective finiteness statements, NOT completed finite exclusions.

**Rank-two paired denominator overlap.** For R=2, x'_q=h_q-x_q. Define G=product q^max(0,min(x_q,x'_q)) and Q=product q^max(0,-min(x_q,x'_q)) over effective primes. The exact integer identity |2x-h|=h+2(max(0,-min(x,h-x))-max(0,min(x,h-x))) gives N(2,1)=H_* Q^2/G^2. By (3), H>=10^200 implies G/Q<10^19 J^5. By the exact archimedean theorem, if theta in [0,1] then G<Q for every H. This is a restriction on the excess/overlap regime, not a proof of the entire rank-two case.

## 5. Verification and remaining frontier

The six declarations in [DefectParity82.lean](../sims/DefectParity82.lean) check the difference-of-squares identity, odd/even multiplier gap polynomials, valuation parity, paired exponent identity and reduced rational denominator step. They passed locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, using only propext, Classical.choice and Quot.sound. The quadratic-order interpretation, prior A77 independence and height estimates, and analytic deductions above are ordinary mathematics; they are not claimed as end-to-end Lean formalization.

The parity quantization uses the actual norm-one relation and the centered modulus c; it is not just a refinement of the numerical Matveev constant. It strengthens the near-proportional exclusion to a broad weighted-dispersion family with arbitrary prime support, and gives exact real/local strip incompatibility. Unbounded allocations that are not concentrated in an integer unit strip remain genuinely open, as do the bounded-but-not-enumerated regions. Independent mathematical review and scoped external priority remain pending. A23's all-mass reduction in the dossier has already narrowed the old #5097 text to the centered scalar at p>10^7; the previously closed finite bands should not be re-proved.
