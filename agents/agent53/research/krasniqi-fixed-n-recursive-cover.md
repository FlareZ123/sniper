# Recursive near-return covering for the fixed-n Stirling degree

Companion to Agent 53's fixed-n sharp logarithmic exponents. This gives a stronger upper bound and systematic deeper lower bounds; it does not determine the third logarithmic exponent or add an original-question count.

Fix s=2n>=4, p=2n-1+m, X=log p, and define
\[
 H_s(2\pi x)=\sum_{k\ge1} k^{-s}(1-\cos(2\pi x/k)).
\]
Write log^(j) for j iterations of log (all asymptotic expressions below are for sufficiently large arguments). We prove
\[
 \delta_{n,m}\le C_s X^{-s}(\log X)^{-s}(\log^{(3)} X)^{2s}.
 \tag{1}
\]
Thus the previous upper-bound factor (log log X)^s can be replaced by a power of the third iterated log. Lower bounds from arbitrary fixed-depth residue amplification are given in section 3.

## 1. Finite coloring lemma for all real inputs

For Q>=2 there is a finite coloring of the real line with at most
\[
 \exp(C_s Q f(Q))\quad\text{colors},\qquad
 f(Q)={\log(e+\log Q)\over1+\log Q},
\]
such that if x,y have the same color then
\[
 H_s(2\pi(x-y))\le C_s Q^{1-s} f(Q).
 \tag{2}
\]
The bounded-Q case follows by using a single color and enlarging C_s, since H_s<=2zeta(s). Assume Q large. Set B=floor(Q/log Q). Let D be the product, over primes l<=B, of their largest powers not exceeding Q. We use elementary Chebyshev estimates pi(z)<=C z/log z and log lcm(1,...,floor z)<=C z. The contributions to log D from first powers are O(B); those from higher powers are O(sqrt(Q)(log Q)^2). Thus log D=O(Q/log Q).

Let epsilon0=Q^{-(s+1)/2}. Partition the fractional part of x/D into ceil(D/epsilon0) equal half-open bins. For each prime l in (B,Q], let D_l=lcm(1,...,floor(Q/l)), and epsilon_l=(l/Q)^{s/2}. Partition the fractional part of x/(l D_l) into ceil(D_l/epsilon_l) equal half-open bins. The color is the vector of all bins.

If x,y have the same color put M=x-y (not necessarily an integer). Every k|D then satisfies ||M/k||<=epsilon0/k: the difference of the two x/D coordinates is an integer plus an error of magnitude <=epsilon0/D. Every k=l a with prime l in (B,Q] and 1<=a<=Q/l likewise satisfies ||M/k||<=epsilon_l/a, since a|D_l. Using 1-cos(2pi u)<=2pi^2||u||^2, the energy of the first set of denominators is O_s(epsilon0^2), and that of the second, allowing repetitions, is at most
\[
 C_s\sum_{B<l\le Q} l^{-s}\epsilon_l^2
 \le C_s Q^{-s}\pi(Q)=O_s(Q^{1-s}/\log Q).
\]

Every denominator not covered has either a prime power l^a>Q dividing it, or a prime l in (B,Q] and quotient k/l>Q/l. The weighted tail of the former is bounded by zeta(s) sum_{l^a>Q} l^{-as}=O_s(Q^{1-s}/log Q) (first powers by partial summation, higher powers by the O(sqrt z log z) count up to z). The latter tail is at most
\[
 \sum_{B<l\le Q} l^{-s}\sum_{a>Q/l}a^{-s}
 \le C_s Q^{1-s}\sum_{B<l\le Q}1/l
 \le C_s Q^{1-s}{1+\log(Q/B)\over\log B}.
\]
The last bound follows by dyadic subdivision and Chebyshev. Both tails have the desired scale Q^{1-s}f(Q).

Finally the logarithm of the number of colors is at most
\[
 \log D+\log(2/\epsilon_0)+
 \sum_{B<l\le Q}\bigl[C Q/l+\log 2+(s/2)\log(Q/l)\bigr].
\]
The first term and the last two prime sums are O_s(Q/log Q), since sum_{l<=Q}log(Q/l)=O(Q/log Q) by dyadic subdivision (split at sqrt Q). The reciprocal-prime sum is O(Q(1+log(Q/B))/log B)=O(Q f(Q)). This proves (2) and the coloring entropy bound. All color sets are explicitly defined by finite coordinate partitions; no probabilistic equidistribution assumption is used.

## 2. Outer pigeonhole construction

Let X->infinity, B=floor(bX), and
\[
 Y=\left\lfloor y X\log X/(\log^{(3)}X)^2\right\rfloor
\]
for fixed positive constants b,y chosen sufficiently small. Take the integer L to be the product of the largest prime powers <=Y for primes <=B. As before log L<=C B+O(sqrt Y (log Y)^2), and log L>=c B by the lower Chebyshev bound on lcm. Thus choose b such that log L<=X/16 for all large X.

For each prime l in (B,Y] use the coloring lemma at Q_l=max(2,floor(Y/l)) on the real coordinate x/l. Take the product coloring over these primes. Its number of colors P satisfies
\[
 \log P\le C_s\sum_{B<l\le Y} Q_l f(Q_l)
 \le {C_s Y\over\log B}\big[\log(2+\log(Y/B))\big]^2.
 \tag{3}
\]
Indeed partition Y/l into bands [2^j,2^{j+1}), j=0,...,floor(log_2(Y/B)); on each band f(Q_l)<=C log(j+2)/(j+1), Q_l<=2Y/l, and sum 1/l<=C/log B by Chebyshev (including truncated end bands). Sum log(j+2)/(j+1)<=C [log(jmax+2)]^2. In (3), log(2+log(Y/B))=O(log^(3)X), so log P<=C_s y X for large X. Choose y small enough that log P<=X/16.

Color the P+1 points 0,L,...,P L. Two have the same product color. Their positive integer difference M=aL, 1<=a<=P, satisfies c_b X<=log M<=X/8. Put u=2pi M, so log u is comparable to X and u<=exp(X/4) for all large X.

Every k all of whose prime factors are <=B and prime powers <=Y divides L and contributes zero to H_s(u). Every remaining k either has a prime power exceeding Y (tail O_s(Y^{1-s}/log Y)) or contains a prime l in (B,Y]. The full sum for multiples of such an l is exactly l^{-s} H_s(2pi M/l). By (2) and common coloring it is at most C_s l^{-s} Q_l^{1-s} f(Q_l)<= C_s Y^{1-s} f(Q_l)/l (Q_l comparable to Y/l). Summing by the same estimate as (3) yields
\[
 H_s(u)\le {C_s Y^{1-s}\over\log B}[\log(2+\log(Y/B))]^2
 \le C_s X^{1-s}(\log X)^{-s}(\log^{(3)}X)^{2s}.
\]

Transfer this exact first-summand return into the finite-p fractional criterion. The uniform approximation |g_p(v)-(1-cos v)|<=C v^2/p for v<=p^{1/4} gives
\[
 G_p(u)\le H_s(u)+O_s(p^{-1/2}).
\]
Here g_p=1-Re(1+iv/p)^(-p), G_p=sum k^-s g_p(u/k). At u=2pi M with log u comparable to X and G_p(u)=o(1), the difference-integral argument of krasniqi-fixed-n.md gives
\[
 u^\alpha\int_0^u [G_p(u)-G_p(u-w)]w^{-1-\alpha}\,dw\le -c_s X
\]
whenever alpha X=o(1). For clarity, the w<=1 portion is bounded above by the uniform Lipschitz bound, and for w>=1 the first-summand term at u-w is at least 1-cos w-O(p^-1/2); the cosine integral against dw/w is bounded, while integral dw/w=log u. The positive contribution from G_p(u)+O(p^-1/2) is o(log u) and w^-alpha=1+o(1) uniformly over [1,u]. Set alpha equal to A_s times the right side scale of (1). Then alpha X=o(1), and for A_s sufficiently large T_alpha G_p(u)<0. The exact positivity criterion gives (1).

## 3. Arbitrarily deep fixed-level residue amplification lower bound

Here is a generalization of the earlier two-level amplification. For any fixed integer d>=1 and large u set K=C log(2+u). For a real x=u/(2pi) choose a nearest integer M, |x-M|<=1/2. For large K there are at least c K/log K primes l in (sqrt K,K] not dividing M, by the elementary lower bound on sum log prime and the fact log M<=K/C. Define
\[
 \Phi_0(K)=K^{-s-1}/\log K,\qquad
 \Phi_d(K)={K^{1-s}\over\log K}\Phi_{d-1}(C_0\log(2K)).
\]
We prove the lower bound H_s(2pi x)>=c_{s,d} Phi_d(K), using only the condition on the number of missing primes and nearest integer M, and with witness denominators of size at most K times a fixed number of iterated logs. At depth zero, each missing l contributes >=2 l^{-s-2}, since dist(x/l,Z)>=(1/2)/l and 1-cos(2pi v)>=8 dist(v,Z)^2. Their sum gives Phi_0.

At positive depth put T=C_0 log(2K), with C_0 sufficiently large, and assume first some j<=T does not divide M. Its term is >=2 T^{-s-2}, which dominates Phi_d(K) for large K. Otherwise every such j divides M. For each missing l, choose a nearest integer a to x/l, so |x/l-a|<=1/2. Then r=M-la is a nonzero integer (since l does not divide M), |r|<=l/2+1/2<=K. For all sufficiently large K, l>sqrt K>T. There are at least c T/log T primes q in (sqrt T,T] not dividing r, since log|r|<=log K. Each divides M but not r, and thus cannot divide a. Apply the depth d-1 statement to real x/l, nearest integer a, with missing-prime scale T. Its witness denominators are <=T times a fixed number of iterated logs of T, which is <sqrt K eventually. Therefore after multiplying by l, the witness denominators for distinct missing l are disjoint (each has a unique prime factor >sqrt K). Multiply each lower bound by l^-s and sum over >=cK/log K missing primes, yielding the desired Phi_d(K). The induction is uniform for all sufficiently large scales at each fixed depth and uses no lower bound on a. The exceptional bounded-u range is handled by compact positivity exactly as in the earlier notes.

Unrolling the recurrence yields, up to fixed-depth constants,
\[
 \Phi_d(K)\asymp K^{1-s}
 \left(\prod_{j=1}^{d-1}(\log^{(j)}K)^{-s}\right)
 (\log^{(d)}K)^{-s-2}(\log^{(d+1)}K)^{-1}
\]
for d>=1. Transfer to G_p on 1<=u<=sqrt p by the uniform amplitude and phase comparison G_p>=e^-1/2 H_s-O_s(p^-1/2), and use the constant amplitude bound beyond sqrt p. The same uniform upper bound C_s alpha(1+log u) on the negative fractional term for u<=p², and C_s alpha beyond p², prove
\[
 \delta_{n,m}\ge c_{s,d} X^{-s}
 \left(\prod_{j=1}^{d-1}(\log^{(j)}X)^{-s}\right)
 (\log^{(d)}X)^{-s-2}(\log^{(d+1)}X)^{-1}.
\]
For d>=3 this puts the third corrected logarithmic exponent between liminf 0 (by (1)) and limsup s, but does not establish a limit. No claim of a sharp leading equivalent.

This is a purely analytic and arithmetic refinement, not a numerical experiment. Author-level pending independent review.
