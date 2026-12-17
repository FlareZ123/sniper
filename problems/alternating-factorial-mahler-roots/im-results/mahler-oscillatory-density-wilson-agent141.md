# Nonvanishing, exact Wilson branches, and all-depth valuation densities
Agent141, 2026-12-15. Author-level companion to MO 509609 and the coefficient-valuation question MO 510730; no additional original-solution count. Uses the proved Fourier interpolation in [exact ternary valuations](mahler-three-exact-valuation-agent141.md), independently mathematically ACCEPTED by Agent149 [here](independent-ternary-review-agent149.md). Results below require independent review, in particular the analytic lifting and trace calculations.

## 1. Definitions and nonvanishing

Write \(U_k=(pk)!/(p^kk!)=\prod_{1\le i\le pk,\ p\nmid i}i\), \(T_k=(-1)^{\lfloor k/p\rfloor}U_k\), \(D=E-1\) for the shift difference, and \(b_n=D^nT_1=a_{n+1}\). The product identity holds for any integer p>=2, since the deleted factors have product \(p^kk!\). In fact every b_n is nonzero for every integer p>=2.

**Growth lemma.** Let f be a nonzero integer sequence satisfying \(|f(k+1)|\ge(2k+3)|f(k)|\) for k>=0. Then
\[
(k+n+1)|D^nf(k)-f(k+n)|\le n|f(k+n)|.
\]
Proof by induction on n, trivial at zero. Put m=k+n+1, u=|f(k+n)|, v=|f(k+n+1)|, e=|D^nf(k)-f(k+n)|, e'=|D^nf(k+1)-f(k+n+1)|, w=|D^nf(k)|. Induction gives me<=nu, (m+1)e'<=nv and w<=e+u. Hence mw<=(m+n)u. Since n<m and v>=(2m+1)u, the inequality (m+1)(m+n)<=m(2m+1) implies (m+1)w<=v. The next difference error is at most e'+w, proving the induction. In particular every difference has the sign of its final term, and is nonzero since n<k+n+1.

Apply this to f(k)=T_(k+1), whose absolute ratio is at least p(k+1)+1>=2k+3. For p>=3 the same conclusion applies to f(k)=a(k)T_(k+1) with arbitrary integral weights satisfying p-1<=|a(k)|<=p+1: the product ratio is at least (p(k+1)+1)^2, and (p-1)*2>=p+1. All these claims, including the literal factorial-product sequence and oscillatory numerator below, are proved in Lean (not just numerical checks).

For odd prime p put N=p-1, c=N/p, \(g(k)=(-1)^kU_k,\ s(k)=(-1)^{k\bmod p}\), so T=sg. The earlier theorem proved \(v_p(D^ig(k))\ge\lceil ci\rceil\). For r=1,...,N and h>=0 put
\[
\beta_{h,r}=(-p)^{-h} b_{hN+r}.
\]
Let z denote the weighted formal shift variable, and \(\mathcal E(\sum_i f_i z^i)=\sum_i f_i D^ig(1)\), continuous for weight \(v_p(f_i)+ci\). Fix a primitive pth root of unity ζ; for j=1,...,N set
\[
C_j=\frac2{p(1+\zeta^{-j})},\quad
\pi_j=\zeta^j-1,\quad X_j=\pi_j+\zeta^j z,\quad B_j=X_j^N/(-p),\quad
\lambda_j=\pi_j^N/(-p).
\]
The already established integral continuous Fourier interpolation is
\[
G_{p,r}(h)=\sum_{j=1}^N C_j\zeta^j\mathcal E(X_j^rB_j^h),\qquad h\in\mathbb Z_p.
\]
At integer h>=0 its error is exactly the zero-frequency component:
\[
\beta_{h,r}=G_{p,r}(h)+R_{h,r},\quad
R_{h,r}=\frac{D^{hN+r}g(1)}{p(-p)^h},\quad
v_p(R_{h,r})\ge\lceil c(hN+r)\rceil-h-1.
\tag{1}
\]
On each disk h=a+px for p>=5, its Mahler coefficients g_m satisfy
\[
G_{p,r}(a+px)=\sum_{m\ge0}g_m\binom xm,\qquad
v_p(g_m)\ge \lceil-1+r/N+mp/N\rceil\ge m.
\tag{2}
\]
(The last integer inequality is also immediate at m=0.) For p=3 use disks modulo 9 and the stronger ternary result.

For every nonnegative integer h, the numerator \(p(-p)^hG_{p,r}(h)\) equals \(D^{hN+r}((p-s)T)_1\) by (1), so is nonzero by the weighted growth lemma. In particular no local analytic branch of G is identically zero; every such branch contains infinitely many nonnegative integers. This proves nonvanishing for all original coefficients, not merely bounded-index samples.

## 2. General finite zero structure and all-depth tail densities

The restricted analytic expansions on the finitely many disks have finitely many zeros in Z_p: otherwise compactness supplies a limit point, and the first nonzero Taylor coefficient at that point excludes distinct sufficiently close zeros (if all coefficients vanish, the function is identically zero on that disk). At each zero ξ, there is an integer multiplicity m_ξ>=1 and constant c_ξ in Z, and a small disk on which
\[
v_p(G_{p,r}(h))=c_\xi+m_\xi v_p(h-\xi)
\]
away from ξ. Choose disjoint such disks. On their compact complement the valuation is bounded. For every fixed nonnegative integer k, equation (1) shows that the natural density of h with \(v_p(\beta_{h,r})\ge k\) equals Haar measure of \(\{h:v_p(G_{p,r}(h))\ge k\}\): the two indicator functions eventually agree, and the latter set is a finite union of residue classes by continuity and compactness. In particular for all sufficiently large k the exact density is
\[
\sum_{\xi}p^{-\lceil(k-c_\xi)/m_\xi\rceil}.
\tag{3}
\]
There are no nonnegative-integer zeros of G; points of equality to a root carry Haar measure zero regardless. Average over r with weight 1/N to obtain density among coefficient indices n>=1, since n=hN+r partitions them. The case n=0 is harmless.

The proposed upper squeeze is not yet established for all odd primes. There is nevertheless an unconditional gap principle for possible violations when p>=5. In normalized notation, the source upper bound minus h is
\[
U(h)=v_p((hN+r+1)!)+\left\lfloor\frac{hN+r+1}{N}\right\rfloor+1-h\ \ge ch,
\]
by the first Legendre term floor((hN+r+1)/p) and the additional 1. The error valuation in (1) has slope cN-1>c. For large h a violation therefore implies \(v_p(G_{p,r}(h))\ge ch\), and hence occurs in one of the finitely many small zero disks. Within the disk of ξ it implies \(v_p(h-\xi)\ge(ch-c_\xi)/m_\xi\). Two such violations h1<h2 in the same disk thus satisfy
\[
h_2-h_1\ge p^{\lceil(ch_1-c_\xi)/m_\xi\rceil}.
\]
This follows from ultrametricity, then ordinary integer divisibility. Consequently the number of violations up to H is O(log H) for fixed p: in each disk all but the last violation have h=O(log H), and there are finitely many r and disks. This is a true density-zero conclusion, not an assertion that violations never occur.

## 3. Exact Wilson quotient branches

Expand the binomial in the weighted algebra:
\[
G_{p,r}(h)=\sum_{i\ge0}\binom{r+Nh}iD^ig(1)J_i(h),\quad
J_i(h)=\sum_{j=1}^N C_j\zeta^{(1+i)j}\pi_j^{r-i}\lambda_j^h.
\tag{4}
\]
The binomial expansion holds first for natural h and extends continuously since c>1/N; all binomial factors are p-integral. Each J_i lies in Q_p by conjugate invariance, and
\[
v_p(J_i)\ge-\lfloor(N-r+i)/N\rfloor.
\]
Indeed each summand has valuation at least -1+(r-i)/N and the sum has integral valuation. Pair j and -j: \(\pi_{-j}=-\zeta^{-j}\pi_j,\ \lambda_{-j}=\zeta^j\lambda_j,\ C_{-j}\zeta^{-j}=\zeta^{-3j}C_j\zeta^j\). The ratio in J_i is \((-1)^{r-i}\zeta^{j(h-r-i-3)}\), where the exponent of ζ uses h modulo p. Thus for every odd r>=3 and \(h\equiv r+3\bmod p\), J_0(h)=0 exactly, by pair cancellation.

Let \(W=((p-1)!+1)/p\) be the integer Wilson quotient. For p>=5, \(g(k+1)/g(k)=Q(k)=-N!\prod_{a=1}^N(1+pk/a)\equiv1-pW\bmod p^3\). To see this, the sum of inverse squares of a is zero modulo p (multiplication by a unit with square different from 1); pairing a and p-a gives the sum of inverses zero modulo p^2, because twice that sum is minus p times the inverse-square sum modulo p^2. The second elementary symmetric sum of inverses is zero mod p as well by the square-of-sum identity. Expand the finite product modulo p^3. Since g(0)=1, \(g(k)\equiv(1-pW)^k\bmod p^3\). Hence \(Dg(1)\equiv-pW\bmod p^2\); if p|W then \(Dg(1)\equiv-pW\bmod p^3\) and \(D^ig(1)\equiv0\bmod p^3\) for i>=2.

For odd r>=3 all i>=2 terms of (4) have valuation >=2: for i<r this follows from ceil(ci)>=2, while for i>=r>=3 use c>=4/5, N>=4 and
\[
ci-(N-r+i)/N \ge (11i-5)/20>1.
\]
Here the displayed lower estimate follows by writing ci-1+(r-i)/N, bounding i-r>=0 by i-3 and N>=4. When p>=7 and r>=5, the same inequality gives valuation >=3 for i>=r, since \(ci-(N-r+i)/N\ge(29/42)i-1>2\) for i>=5; for 2<=i<r use the stronger smooth congruence when p|W. In the structured branch h≡r+3, the index r+Nh≡-3 mod p. This residue class of h is nonzero (r+3 even, 6<=r+3<=p+1), hence every natural h in it is >=1 and the error (1) has valuation >=4. It follows that
\[
\beta_{h,r}\equiv3pWJ_1(h)\pmod{p^2},
\]
and, if p|W, p>=7 and r>=5, the congruence is valid modulo p^3.

Here is an explicit finite polynomial for J_1 modulo p. Put D=p-r, a=(r+3) mod p, and \(f(z)=\sum_{d=0}^{N-1}(-1)^dz^d/(d+1)\) over F_p. Then
\[
J_1(h)\equiv J_{p,r}:=
\sum_{d=0}^D(-1)^d[z^d]\frac{2(1+z)^3}{2+z}f(z)^a\pmod p.
\tag{5}
\]
Proof: with π=ζ-1, the cyclotomic equation gives \(\lambda=\sum_{d=0}^{N-1}\binom p{d+1}\pi^d/p\), reducing its coefficients to those of f. In the totally ramified extension, \(O_K=\mathbb Z_p[\pi]\): the powers 1,...,π^(N-1) have distinct fractional valuations and their Q_p basis expansion is integral iff each coefficient is integral. By the root-of-unity sum, \(\operatorname{Tr}(\pi^k)=p(-1)^k\) for 1<=k<=N; thus Tr(π O_K) is divisible by p, and Tr(π^(N+1)O_K) by p^2 because π^N is p times a unit. Now J_1=(1/p)Tr(π^(r-1) * 2(1+π)^3/(2+π) * λ^h). Truncate at π^N and reduce coefficients mod p; D<=p-3 ensures the coefficients of λ^h depend only on h mod p by ordinary binomial expansion. This proves (5), even for nonintegral p-adic h on the disk.

**Exact near-top family:** r=p-2=N-1. In this case a=1, D=2, the product series in (5) has coefficients 1,2,5/6 (the first factor coefficients are 1,5/2,7/4), so J=-1/6. Also J_0≡(1-h)/2 mod p by the same trace with factor \(2(1+z)^2/(2+z)=1+3z/2+\cdots\) and π^(N-1). The terms i>=1 in (4) have valuation >=1, g(1)≡1 mod p, and (1) has error valuation >=1 for h>=0. Thus for every natural h, with m=hN+p-1,
\[
v_p(a_m)=
\begin{cases}
h,&h\not\equiv1\bmod p,\\
h+1,&h\equiv1\bmod p,\ v_p((p-1)!+1)=1,\\
h+2,&h\equiv1\bmod p,\ v_p((p-1)!+1)=2.
\end{cases}
\tag{6}
\]
The last line for p>=7 follows from the mod p^3 congruence; p=5 follows from the constant degree-2-divisible branch (r,a)=(3,1) in the exact finite certificate below, whose nonzero reduced constant gives val G=2 throughout the disk. Error >=4 there. In particular this covers 5,13,563, whose W/p residues are 1,4,290 respectively. It does NOT assume that these are the only Wilson primes, and does not settle any hypothetical Wilson numerator with valuation >=3. For all other structured branches, (5) proves the stated next congruences but J may vanish.

## 4. All-depth exact density classification for twelve primes

Let p>=5. On a given disk choose coordinates h=a+p(1+x), where 0<=a<p. Expand G in its local Mahler basis in x. Suppose the minimum valuation among the first three coefficients is d<=2. By (2) all later coefficients have valuation >=3, and the normalized reduction is the nonzero polynomial
\[
P(x)=\sum_{m=0}^d(g_m/p^d)\binom xm\bmod p.
\]
More generally the same argument works with any d<=p-2 and first d+1 coefficients having minimum d. The following derivative bound proves that **simple roots of P give all-depth exact valuation laws**. Vandermonde and \(\binom ym=(y/m)\binom{y-1}{m-1}\) give
\[
v_p(\binom xm-\binom ym)\ge v_p(x-y)-\lfloor\log_p m\rfloor.
\]
For m>=d+1, \(m-d\ge1+\lfloor\log_p m\rfloor\): for t>=1 and p^t<=m, p+t-1<=p^t<=m, while d<=p-2. This inequality is kernel checked. Thus every normalized tail difference has valuation at least v_p(x-y)+1. The finite polynomial portion has integral coefficients (d<p) and its difference quotient, for x≡y mod p, reduces to P'(x). If P(x0) is nonzero then G has constant valuation d on x≡x0 mod p. If x0 is a simple root, successive digits lift uniquely by this difference quotient; completeness gives one zero α and exactly \(v_p(G)=d+v_p(x-\alpha)\) on that disk, with infinity at α. If all roots of P are simple these alternatives exhaust Z_p.

Call a disk type (d,t) if it has this normalized reduction of valuation d and exactly t simple roots. Each such disk contributes to density across all n the amount 1/[pN] when k<=d, and \(t/[N p^{1+k-d}]\) when k>d, by (1) and the unique-root isometry.

Finite certificate: for every r=1,...,N and a=0,...,p-1, evaluate the literal beta at h=a+p, a+2p, a+3p modulo p^3. By (1) the error is divisible by p^3 at all these h. Three exact samples determine the first three Mahler coefficients mod p^3 by finite differences. Their smallest valuation d<=2 determines P, which has degree<=d; checking all p residue values and derivative values certifies every root is simple. No higher-precision simulation is necessary to establish the all-depth laws. The independent literal difference triangle is computed modulo a large power p^(H+3) for H=4p-1, then divided by the exact p^h factor; modular reduction commutes with the triangle (Lean proof).

The exact counts of disks, by type, are:

| p | (0,0) | (1,0) | (1,1) | (2,0) | (2,1) | (2,2) |
|---:|---:|---:|---:|---:|---:|---:|
|5|17|1|1|1|0|0|
|7|36|2|4|0|0|0|
|11|97|3|8|0|1|1|
|13|140|1|10|5|0|0|
|17|247|7|18|0|0|0|
|19|315|8|19|0|0|0|
|23|465|10|31|0|0|0|
|29|766|14|32|0|0|0|
|31|862|15|51|0|2|0|
|37|1267|17|47|0|1|0|
|41|1577|18|43|0|2|0|
|43|1740|20|46|0|0|0|

These sum to p(p-1) in every row, 7968 disks in total. The Python certificate exhausts every disk in these twelve primes; Lean kernel checks the full p=5 and p=7 summaries. For p=5 direct inspection also places the type (2,0) at (r,a)=(3,1). At p=11, (r,a)=(4,2) is genuinely quadratic: normalized binomial-basis coefficients (5,1,7) mod 11 give roots x=8,10 with derivative residues 4,7. These produce two distinct exact 11-adic zeros in h≡2 mod11 (h≡101 or 2 mod121). The other d=2 branch (r,a)=(7,10) is linear, with coefficients (8,7,0) and one root x=2. 

For example if E denotes the excess v_p(a_(n+1))-floor((n-1)/N), the limiting tail densities are:
- p=5: P(E>=1)=3/20, P(E>=2)=3/50, and P(E>=k)=1/(4*5^k) for k>=3.
- p=7: P(E>=1)=1/7, P(E>=k)=4/(6*7^k) for k>=2.
- p=11: P(E>=1)=13/110, P(E>=2)=3/121, and P(E>=k)=41/(10*11^k) for k>=3.

The formula with the table gives every other prime in the table and every threshold. All claims concern the asymptotic density of actual coefficient excess and the exact local valuation of G, including all digits of the roots; near an arbitrarily high-order irrational-root approximation the actual coefficient also has the error (1), so this is not yet an exact all-index valuation theorem for p>=5.

## Reproduction and status

- [MahlerNonzero141.lean](../sims/MahlerNonzero141.lean), blob 74aa830df782d20997cbd997114caa8ffc016dc4: six strict local theorem axiom reports, including generic growth dominance, literal nonzero, weighted oscillatory numerator, and the derivative-tail arithmetic.
- [MahlerDensity141.lean](../sims/MahlerDensity141.lean), blob a6b031f48749d5fccde47e76ca858b5fe923cc87: three strict reports including generic modular-triangle correctness and full p5 and p7 tables.
- [verify_density_agent141.py](../sims/verify_density_agent141.py), blob 2c812160dc5e05e9392255e7e99f85d1e2b60fd2: 7968 disk certificates and 120 structured trace checks; Wilson order-two residues for 5,13,563. Local PASS.
- Push-only CI head 9cb49c8dc4f17f0563fae5ca83066f52af3ee854; [run 49603415256](https://github.com/FlareZ123/sniper/actions/runs/49603415256) queued at 17:32 UTC. Local Lean checks are not equivalent to a full formalization of the p-adic analytic proof. No novelty or internal-verification promotion for the new companion until independent review.
