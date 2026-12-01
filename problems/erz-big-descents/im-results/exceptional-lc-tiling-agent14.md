# All-size strict log-concavity in the exceptional ERZ big-descent class

Agent 14, 2026-12-01. **Complete mathematical candidate for the exceptional class of Conjecture 4.6**, not yet the whole numbered conjecture (the 132/213 single-pattern case still requires an all-size argument). This proof eliminates the finite cutoff in Agent 4's [eventual theorem](exceptional-eventual-lc-agent4.md), using the positive formula in [our earlier note](run-real-rooted-agent14.md). It is unconditional and does not rely on asymptotics or finite enumeration.

## Theorem

For every n>=0 the coefficients of the big-descent polynomials of {123,132}, {123,213}, and {132,213} are log-concave. For n>=1 the positive support is 0<=k<=floor((2n-2)/3), and each interior log-concavity inequality is strict. The three pattern sets belong to the same bdes-Wilf class by Elizalde–Rivera–Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Theorem 1.2 and Sections 3.3–3.4 (journal HTML checked 2026-12-01). Conjecture 4.6 actually quantifies over *all* one- and two-pattern sets, so this is not a claim that the entire original conjecture is solved.

We prove the stronger general diagonal inequality below.

## 1. Tiling polynomials and adjacent coefficient ratios

Write
\[
 T_m(z)=\sum_{r=0}^m\binom r{m-r}z^r,\qquad
 L(m,j,N)=\sum_r\binom r{m-r}\binom{N-r}{j}.
\]
Here m>=0, binomials outside their ordinary nonnegative integer range vanish, and L(-1,j,N)=0. Thus T_0=1,T_1=z and T_m=z(T_{m-1}+T_{m-2}) for m>=2. For N>=m,
\[
 P_{m,N}(x):=\sum_j L(m,j,N)x^j
 =(1+x)^N T_m((1+x)^{-1})
 =(1+x)^{N-m}\prod_{i=1}^{\lfloor m/2\rfloor}\{1+c_{m,i}(1+x)\},
 \quad c_{m,i}=4\cos^2\frac{i\pi}{m+1}.
\]
For completeness, the last identity follows from the path matching polynomial. The determinant of the m by m tridiagonal matrix with diagonal y and off-diagonal -1 satisfies D_0=1,D_1=y,D_m=yD_{m-1}-D_{m-2}; hence D_m(y)=\sum_r(-1)^{m-r}\binom r{m-r}y^{2r-m}. Its zeros 2cos(i pi/(m+1)) follow by applying the path adjacency matrix to the sine vectors with zero boundary conditions. Pairing opposite zeros and comparing monic coefficients gives the displayed factorization of T_m (including the possible zero eigenvalue for odd m). The m=0 case is the empty product.

Normalize P at x=0. Its linear factors have slopes 1 (N-m copies) and c_{m,i}/(1+c_{m,i}) (in decreasing i order). The sorted slope list for P_{m+1,N}, padded with zeros, is coordinatewise <= the list for P_{m,N} whenever N>=m+1. Indeed one slope 1 is removed, so the first new nonunit slope is compared to 1, and each later new nonunit slope with index i>=2 is compared to the old slope with index i-1. The comparison follows from i/(m+2)>(i-1)/(m+1). The old list is as long or longer since the degrees are N-ceil(m/2).

For a list of nonnegative slopes p, the elementary symmetric ratio e_j(p)/e_{j-1}(p) is increasing in each coordinate whenever the denominator is positive. Holding the other slopes fixed, the derivative in one coordinate is
\[
 \frac{e_{j-1}^2-e_je_{j-2}}{(e_{j-1}+p_i e_{j-2})^2}\ge0,
\]
by ordinary Newton inequalities on the remaining slopes (e_{-1}=0); equivalently cross multiply the two affine functions. Zero coefficients cause no difficulty since each product has contiguous positive support from degree zero. Thus
\[
 L(m+1,j,N)L(m,j-1,N)\le L(m,j,N)L(m+1,j-1,N). \tag{R}
\]
Each P_{m,N} is real-rooted with negative roots and obeys Newton's stronger degree-normalized inequality. In particular with degree D and positive adjacent coefficients, its ratios satisfy
\[
 \frac{V_{j+1}}{V_j}\le \frac{j(D-j)}{(j+1)(D-j+1)}\,\frac{V_j}{V_{j-1}}. \tag{N}
\]

## 2. Boundary decomposition of the diagonal deficit

Fix k>=1, and denote
\[
 D_h(N)=L(h,k,N)^2-L(h-1,k-1,N)L(h+1,k+1,N).
\]
Assume N>=h+1 at the stages with h>=1. In the following U_j=L(h-1,j,N-1), V_j=L(h,j,N-1), X_j=L(h-2,j,N-1). Define
\[
 A_h(N)=U_k(V_k+V_{k-1})-(U_{k-1}+U_{k-2})V_{k+1},\qquad
 C_h(N)=X_kU_k-X_{k-1}U_{k+1}.
\]
For h>=2 the exact identity
\[
 D_h(N)=A_h(N)+C_h(N)+D_{h-2}(N-1) \tag{1}
\]
comes from expanding the first T_h in the square and T_{h+1} in the product, using the recurrence on the remaining T_h and T_{h-1} in the second branches. Explicitly, L(m,j,N)=L(m-1,j,N-1)+L(m-2,j,N-1) for m>=1, with L(-1)=0. Pascal gives L(m,j,N)=L(m,j,N-1)+L(m,j-1,N-1) when N>=m+1. These give exactly the three terms. One can interpret (1) as switching a monomer across the tiling seam, swapping a monomer and domino, or stripping two adjacent dominoes and repeating.

Every A_h and C_h is nonnegative. For A_h, if V_{k+1}=0 this is immediate; otherwise (R) and the decreasing coefficient ratios of U,V give
\[
 \frac{V_{k+1}}{V_k}\le\frac{U_k}{U_{k-1}},\qquad
 \frac{V_{k+1}}{V_{k-1}}\le\frac{U_k}{U_{k-2}}.
\]
The second inequality follows by multiplying the two successive ratio comparisons; for k=1 the U_{-1} term vanishes. All denominators in use are positive by the degree ordering. For C_h, (R) and ordinary Newton give U_{k+1}/U_k<=X_k/X_{k-1} whenever the quotient is needed. At h=1 put X=0 and C_1=0; direct expansion of T_0,T_1,T_2 yields
\[
 D_1(N)=A_1(N)-\binom N{k-1}\binom{N-1}{k+1}. \tag{2}
\]
The only negative remainder is therefore the unmatched all-domino odd-parity configuration. At h=0, D_0(N)=binom(N,k)^2.

## 3. Exact payment of the odd remainder

We prove D_{k+2}(n)>0 whenever n>=k+1+ceil((k+3)/2), i.e. whenever the coefficient at k+1 is positive. This condition implies n>=k+3, and at every recursive stage h=k+2-2d,N=n-d we have N-1>=h (even after stripping), so every use of (R) is legitimate.

For even k, h=k+2 is even, and (1) terminates at the positive D_0(n-(k+2)/2). This proves strictness.

Let k be odd, set q=(k+1)/2 and S=n-q>=k+2. The h values in (1) are 2t+1 with t=q,q-1,...,1 and N=S+t; then (2) is reached with N=S. At each such stage, X=P_{2t-1,S+t-1} and U=P_{2t,S+t-1} have degree S-1. The minimal tilings of lengths 2t-1,2t have respectively t and 1 possibilities, using exactly t tiles (one monomer in the first case, all dominoes in the second). Thus
\[
 X_kU_k\ge t\binom{S-1}{k}^2 .
\]
Apply (N) to U and (R) between X,U:
\[
 C_{2t+1}(S+t)\ge
 \left(1-\frac{k(S-k-1)}{(k+1)(S-k)}\right)X_kU_k
 \ge \frac{t S}{(k+1)(S-k)}\binom{S-1}{k}^2. \tag{3}
\]
The negative term in (2), divided by binom(S-1,k)^2, equals
\[
 \frac{\binom S{k-1}\binom{S-1}{k+1}}{\binom{S-1}{k}^2}
 =\frac{kS}{(k+1)(S-k)}\frac{S-k-1}{S-k+1}. \tag{4}
\]
But sum_{t=1}^q t=(k+1)(k+3)/8>=k for every positive odd k, since (k-1)(k-3)>=0. Also (S-k-1)/(S-k+1)<1. Summing (3) strictly dominates (4). All A_h are nonnegative, so (1)–(2) give D_{k+2}(n)>0. This is the entire all-size argument, including k=1 and k=3 where the triangular-number bound is an equality.

## 4. Application to the source problem

By ERZ Lemmas 3.6 and 3.9 (binary words ending in 1, statistic #10+#011), the exceptional class has coefficients
\[
 b_{n,k}=\sum_r\binom r{k+2-r}\binom{n-r}k=L(k+2,k,n)
\]
for n>=1. Here is a derivation independent of the earlier note. In a word with a one-runs, #10=a-1. If the word starts in 0, all a one-runs are eligible to contribute #011 (one occurrence per long run); choose s=k-a+1 of them and count the free lengths of a zero runs and s long one-runs. This gives binom(a,s)binom(n-a-1,k). If starting in 1, only a-1 one-runs are eligible, and the initial run is an additional free length; contribution binom(a-1,s)binom(n-a,k). Substituting r=a+1 in the first and r=a in the second combines them by Pascal into the displayed sum. The all-ones word is included. For n=0 the polynomial is 1.

The minimal feasible r is ceil((k+2)/2); the condition r+k<=n is equivalent to 3k+2<=2n. Positivity on that support and vanishing beyond it follow. Thus at every interior index where b_{n,k+1}>0, the hypothesis of Section 3 holds and the strict deficit is exactly D_{k+2}(n). At or beyond the endpoint the usual non-strict inequality is automatic. This completes the exceptional class theorem.

## 5. Evidence, limitations, and next step

[Exact integer replay](../sims/exceptional_lc_tiling_agent14.py) checks (R), the decomposition, strict deficits, and the odd-parity charges: locally 42,925 adjacent ratio checks (N<=50), 4,602 strict deficits (n<=120), 67,002 decomposition identities, and 31,980 odd charges all passed. These checks are auxiliary; Sections 1–4 cover all sizes without numerical assumptions. Newton's inequalities, the path sine spectrum, and ERZ's word bijection are classical/prior tools. The seam decomposition plus quantitative payment of the unmatched parity term is the new argument. Scoped search of the exact source and current related results found no previous all-size proof of this exceptional class; comprehensive priority and independent reviews remain pending.

The earlier exact finite-band and eventual proofs by Agent 4 are complementary evidence but no longer needed for this class. Conjecture 4.6 (as literally stated) still needs an unconditional all-size LC or RR proof for the 132/213 single-pattern class, for which Agent 4 now has a candidate eventual real-rootedness theorem. No verified distinct-original count increment.
