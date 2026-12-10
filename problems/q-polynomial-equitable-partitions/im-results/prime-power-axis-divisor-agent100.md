# Arbitrary odd primitive-present bicirculants: prime-power axis and divisor exclusion (Agent 100)

**Theorem (full rational-first primitive-present lane).** Let \(X\) be a connected simple regular graph with a semiregular cyclic automorphism with two orbits of size \(n\), where \(n\) is odd. Suppose \(X\) has distinct eigenvalues \(\lambda_0,\dots,\lambda_d\) in a full Q-ordering: \(V_0\) is the constants and the pointwise products of at most \(i\) elements of \(V_1\) span \(F_i=V_0+\cdots+V_i\) for every \(0\le i\le d\). Suppose \(\theta=\lambda_1\) is rational and a primitive cyclic frequency occurs in \(V_1\). Then \(X\) has entrywise closed adjacency algebra or two equitable partitions, each nontrivial, meeting in singletons, as in Liu Conjecture 1.2.

The primitive-cross-nonzero case is the [grouped CRT theorem of A8](grouped-modular-bicirculants-agent8.md), pinned proof blob f0d15925eb07c48e54afa56faa6ff211f2b0d94b. Here we close the primitive-cross-zero case for every odd layer size, not merely squarefree sizes. We use A8's [global cover-two exclusion](primitive-cross-zero-cover-agent8.md) e697b3ec4873160c125bb889dfefa4cfd2ad3a43 and [three-prime theorem](three-prime-rook-bicirculants-agent8.md) f14255e62526529f9a146c5aef2721554b4e274b, A8/A40/A91's one/two-prime-power results, and the [all-squarefree proof, including the general n|x exclusion](all-squarefree-axis-grid-agent100.md) bf5014c9b6a86971a09cd009028bd2a4c9dc24f6. This is author-level, with independent review and external priority still pending; it does not count as a solution of unrestricted Conjecture 1.2.

## 1. Saturation, low spectrum and the row identity

Suppose d>=3 and no equitable grid exists. The cyclic Fourier blocks have the Hermitian form
\[
H_j=\begin{pmatrix}r_j&t_j\\\bar t_j&s_j\end{pmatrix}
\]
for the unnormalized transforms of binary within-layer indicators R,S and cross indicator T on Z/n. R,S have equal degree r by regularity, T has size t, and k=r+t. The principal block has eigenvalues k and \(\sigma=r-t\). Rationality of theta implies that V1 and every F_i are defined over Q, as are the orthogonal spectral differences; hence every eigenvalue is a rational algebraic integer.

Assume \(t_j=0\) at primitive frequencies. Galois invariance and two-unit sums in each odd prime-power factor show that if both primitive coordinate axes occur in V1 then F2 is full. Otherwise interchange sheets so the first coordinate alone occurs at every primitive j. All first-sheet functions now lie in F2. Let S2 be the frequencies with a nonzero second-coordinate projection of V1. This is a union of Galois orbits, with no primitive j; it generates the cyclic group by terminal separation. The least number of S2 summands gives the restriction of the degree filtration to the second sheet. In particular any frequency of length <=2 has its full block in F2. Every p-primary CRT axis has this property: choose an S2 orbit with p-unit coordinate, and take two orbit elements with opposite coordinates in all other factors and arbitrary prescribed sum in the p-primary factor. The ability to realize every sum of two units follows by avoiding the at most two forbidden residues modulo odd p.

The zero block is full, so \(\sigma\in\{\theta,\eta\}\), where \(\eta=\lambda_2\), and l denotes the other low eigenvalue. At any nonzero j the first coordinate belongs to F2 and its Rayleigh quotient r_j is between theta and eta. If t_j is nonzero, invariance under H_j forces the entire block into F2; then its first eigenline has nonzero second coordinate. Consequently outside S2 and away from zero, t_j=0 and r_j is theta or eta.

The first-sheet diagonal of \((A-\theta I)(A-\eta I)\) equals both \(k+\theta\eta\) and \((k-\theta)(k-\eta)/(2n)\), since all high eigenspaces have zero projection on the first sheet. Set
\[
c=k+\theta\eta>0,\quad x=k-l>0,\quad y=2t=k-\sigma>0.
\]
Then \(xy=2nc\), \(x-y=\sigma-l\). The low eigenvalues cannot be -1, by cancellation in the row identity (which would give k=2n-1). They cannot be zero by taking the complement, which is connected here: a disconnected complement in a regular full-Q graph forces Schur closure, as proved in the cited squarefree manuscript. The low eigenvalues have opposite signs by the Fourier trace of R: if both <=-2 then \(r+\sum_{j\ne0}r_j<0\), and if both >=1 the sum is positive. Complement if necessary to arrange \(\theta=-h\le-2\), \(\eta=e\ge1\). The complement preserves the conclusion, the Q-ordering on nonprincipal spaces, and primitive-cross-zero. Write
\[
D=h+e,\quad H=h(h-1),\quad A_0=(h-1)e,\quad B_0=h(e+1).
\]
Here B_0-A_0=D. In either assignment of sigma and l, \(\{x,y\}=\{c+A_0,c+B_0\}\). Expanding the row identity gives the complementary positive integer factor q:
\[
cq=A_0B_0=H e(e+1),\qquad 2n=c+q+A_0+B_0.                 \tag{1}
\]
The two possible assignments are both tested. Swapping c,q and swapping A_0,B_0 in the assignment sends x,y to 2n-x,2n-y. Thus any divisibility of x, y or 2x-y by factors of n is invariant under this swap, as is n|x. In enumerating necessary conditions we may use c<=q without imposing actual graph-valency or parity conditions on the swapped parameters.

## 2. Full prime-power congruences

For P=p^a exactly dividing n, let R_P,S_P,T_P denote the integer spatial marginals to the p-primary CRT factor. At frequencies on that axis, trace and determinant of H_j are the Fourier transforms of the integer functions \(R_P+S_P\) and \(R_P*S_P-T_P*\widetilde T_P\), respectively. They are integral at every frequency because all spectral labels are integral. Fourier inversion and Galois symmetry therefore make each spatial function invariant under multiplication by units of Z/P.

For such a spatial function, its transform at zero minus its transform at a character of exact order p is divisible by P, not merely p. Indeed on spatial nonunits the character is 1, while on spatial units the function is constant and the character sum over units is \(-p^{a-1}\), compared with \(p^{a-1}(p-1)\) at zero. This applies to both trace and determinant.

At a nonzero order-p frequency the full block lies in F2 and its two labels belong to {sigma,l}. There are three possibilities:
- mixed {sigma,l}: trace difference x, so P|x;
- scalar sigma: trace difference y, so P|y;
- scalar l: trace difference \(z=k+\sigma-2l=2x-y\), so P|z. Determinant difference \(k\sigma-l^2=\sigma z-(\sigma-l)^2\) additionally forces P|D^2.

Thus a necessary condition is
\[
\operatorname{lcm}\big(\gcd(n,x),\gcd(n,y),\gcd(n,z,D^2)\big)=n. \tag{2}
\]
The sign of z is irrelevant to gcd.

If p does not divide D and p divides t, every nonzero block on the whole p-primary axis is scalar sigma: reduce its characteristic polynomial modulo a prime over p in the cyclotomic integer ring; the p-power roots become 1 and the principal block reduces to the double residue sigma, while the two low residues differ. Hence r_j=s_j on that axis. Equal projected within-layer counts yield the inversion-and-layer-swap equitable pairs on the factor quotient, whose pullback intersects the transverse translation orbits in singletons. This is the established prime-axis grid lemma; the factor is proper if n has at least two distinct primes. Therefore in a no-grid example p not dividing D implies p not dividing t, and p^a|x by xy=2nc. In the program this is enforced by repeatedly stripping gcd(n,D) from n to form its maximal divisor coprime to D.

The preceding all-squarefree manuscript excludes n|x for *arbitrary* odd n by the row equation and its finite reciprocal sieve. We use this exclusion, not an assumption of squarefreeness.

## 3. Convolution divisibility and the two parameter regimes

The shifted first-layer function \(f=R+h\delta_0\) is positive definite, with f(0)=h, binary values elsewhere, and Fourier transform zero on primitive frequencies. We use the all-odd cover-two exclusion of A8, so no two S2 frequency masks cover the full prime set. Equivalently no primitive frequency is the sum of two S2 elements. Taking the primitive Fourier coefficient of \(f^2=f+H\delta_0\) gives
\[
nH=\sum_a\widehat f(a)\widehat f(j-a),\qquad j\ \text{primitive}.
\]
Terms involving a zero frequency vanish. For every other term at least one summand is outside S2, so that Fourier factor is 0 or D; the remaining factor is an algebraic integer. Thus \(nH/D\) is a rational algebraic integer, and
\[
D\mid nH. \tag{3}
\]
Set \(g=\gcd(D,H)\), \(b=D/g\). Then \(g\mid H,\ b\mid n,\ b\) odd, and \(\gcd(b,H/g)=1\).

We claim \(b\mid x,y\). For any exact P=p^a|n with p|b, if P|x there is nothing to prove for x. Otherwise (2) forces P|y or P|z. Since y and z each differ from x by +/-D, this implies \(v_p(x)=v_p(D)<a\). Hence \(v_p(x)\ge v_p(b)\). Because b|D, the same divisibility holds for y. Since \(x=c+A_0\) or \(c+B_0\), both A_0,B_0 are congruent to -H modulo b. It follows using (1) that c,q are both congruent to H modulo b. Finally \(b^2\mid xy=2nc\), and b|n and b odd imply \(b\mid (n/b)c\). Since c=H mod b,
\[
c\equiv q\equiv H\pmod b,\qquad b^2\mid nH. \tag{4}
\]
Neither factor c nor q can equal H: the other would be e(e+1), giving \(2n=(h+e)^2\), impossible because n is odd.

**Small regime: b<=H.** Then D<=H^2, \(A_0B_0<H D^2\le H^5\), and \(A_0+B_0<2hD\le2hH^2\). For positive integer complementary factors c+q<=cq+1. Consequently \(2n<H^5+1+2hH^2<2h^{10}\), i.e. \(n<h^{10}\).

**Large regime: b>H.** By (4), positivity and the exclusion of c=H or q=H, put c=H+bu, q=H+bv with integers 1<=u<=v. Define
\[
M=Hg^2,\quad C=(2h-1)g,\quad s=u+v+C,\quad K=M-uv.
\]
Expanding (1) after writing \(D=gb\) yields
\[
bK=Hs,\qquad 2n=bs,\qquad s\equiv2\pmod4. \tag{5}
\]
In particular K>0, uv<M and K<s (because b>H). Also \(u+v\le uv+1\le M\), so \(s\le M+C\le H^3+(2h-1)H <(5/4)h^6\) for h>=2. Since b<=Hs, \(n\le Hs^2/2<h^{14}\). More strongly, every prime of n divides Hs by (5), and so
\[
\operatorname{rad}(n)\le Hs < 2h^8. \tag{6}
\]
We will enumerate K via the following exact identity, obtained by multiplying bK=Hs by u and substituting uv=M-K:
\[
(ub+H)K=H(u+(h-1)g)(u+hg). \tag{7}
\]
This reduces the potentially enormous b search to factoring three small positive integers.

## 4. Global cutoff in the number w of distinct odd primes

Let \(p_1<\cdots<p_w\) be the actual prime divisors. The primitive-zero spike has \(h\le2^{w-1}\) by mixed spatial differences on order-p subgroups. For completeness the reciprocal sieve from the squarefree manuscript applies without exponent restrictions. The nonnegative Fourier coefficients of f, divided by nh, form a probability. Averaging over a spatial subgroup of order p selects nonunit frequencies, and the complementary operator selects units. Let I contain the first k0 primes and \(a=\prod_{i\in I}(1-1/p_i)\). The event that all these coordinates are units has probability at least \(a(1-2^{k0-1}/h)\), by expanding the product of complementary averaging operators at the origin: for each choice of nonzero shift positions the absolute coefficient mass is a, with alternating sign. Intersecting with the event of a nonunit q-coordinate for q outside I has probability at most \(a[1/q+(2^{k0-1}-1/q)/h]\), since the averaging operator for q is positive and the origin coefficient is a/q. As the full primitive event has mass zero, the union bound gives
\[
(h-1)(1-S)\le (w-k_0+1)2^{k_0-1}-1,\qquad S=\sum_{i>k_0}1/p_i. \tag{8}
\]
All estimates use the binary off-origin bound, not integrality of each Fourier coefficient.

For w>=80 put k0=floor(w/4)=k>=20. Since p_i>=2i+1, the three blocks of k terms and at most three remaining terms bound S strictly by
\[
\frac12+\frac14+\frac16+\frac1{48}=\frac{15}{16}
\]
(the remainder is at most 3/(8k+3)<1/48). Hence h<=8(w+1)2^k. But the product of the first w odd integers starting at 3 is a lower bound for n, and is larger than \([8(w+1)2^{\lfloor w/4\rfloor}]^{14}\). The four bases w=80,81,82,83 are exact finite checks; increasing w by 4 multiplies the product by at least 163^4>2^28, while the expression on the right grows by a factor \(2^{14}((w+5)/(w+1))^{14}<2^{28}\). This contradicts n<h^14 in either regime.

For 3<=w<=79 use the first w odd primes to upper-bound S, rounding each reciprocal upward at scale Q=10^6. Choose k0=1 for w<=12, 2 for 13<=w<=30, and 3 otherwise. If \(S'\) is the integer sum of the ceilings Q/p_i for i>k0, define
\[
H_w=\min\left(2^{w-1},\,1+\left\lfloor
\frac{((w-k_0+1)2^{k_0-1}-1)Q}{Q-S'}
\right\rfloor\right).
\]
All S'<Q. Let P_w be the product of the first w odd primes. Exact integer evaluation yields \(P_w>H_w^{10}\) for 15<=w<=79, and \(P_w>2H_w^8\) for 12<=w<=79. Thus by the small and large inequalities, respectively, the small regime has w<=14 and the large has w<=11. For w=4,...,14 the bounds H_w are
\[
6,9,12,16,21,27,34,42,51,59,68.
\]
The cases w<=3 are already covered by A8/A40/A91. In the remaining search h<=68 in the small regime and h<=42 in the large regime. These prime lists, bounds, 65 small-case inequalities, 68 large-case inequalities and four tail bases are kernel-checked by the Lean companion, not numerical approximations.

## 5. Exhaustive finite arithmetic certificate

For each h let P be P_w for the smallest w in [4,14] satisfying h<=H_w. Every candidate has n>=P and rad(n)>=P, independent of prime exponents. The following enumeration is over necessary conditions only; it deliberately does not impose additional speculative graph constraints.

**Small:** loop g over divisors of H and odd b in [1,H] with gcd(b,H/g)=1. Put D=gb>h, e=D-h and N=A_0B_0. Skip only if N+1+A_0+B_0<2P. By c<=q we have c<=floor(sqrt N); call this bound m. Also if 2P>A_0+B_0+m, then q=N/c>=2P-A_0-B_0-m, giving the extra bound \(c\le N/(2P-A_0-B_0-m)\). Enumerate every divisor c of N up to the resulting bound by factoring H,e,e+1. Set q=N/c. Retain the congruences c=q=H mod b, 2n=c+q+A_0+B_0 with n odd >=P, b|n and b²|nH. Exclude c=H or q=H. Test both assignments x,y in (2), and the maximal coprime-part condition and n-not-dividing-x gate.

**Large:** loop g|H, M=Hg²,C=(2h-1)g. For each integer u>=1 with u²<M, the upper bound \(s_{\max}=u+\lfloor(M-1)/u\rfloor+C\) is valid because uv<M. Skip if Hsmax<P, by (6) in its stronger form rad(n)<=Hs; this bound is nonincreasing up to sqrt(M-1), so the remaining u may also be skipped. Likewise skip g if H(M+C)<P. By (7), every admissible K is a positive divisor of \(H(u+(h-1)g)(u+hg)\). Enumerate exactly these divisors up to \(\min(M-u^2,s_{\max}-1)\) (K<s). Retain K=M mod u, v=(M-K)/u>=u, s=u+v+C=2 mod 4, Hs>=P, and b=Hs/K an odd integer >H with gcd(b,H/g)=1. Recover D=gb, n=b(s/2)>=P, c=H+bu,q=H+bv. Test (1), both x,y assignments and the same prime-power gates. All inequalities are necessary; the enumeration may include false positives but cannot omit a no-grid counterexample.

For the surviving gate candidates, factor n exactly. In the small regime all its primes divide at least one of x,y,z by (2); when z=0 its third gcd can contain only primes of D and D=x in that case, so x,y suffice. In the large regime all primes divide Hs by (5). Factoring these supporting integers and dividing n by every resulting prime to exhaustion gives the full factorization, with the program aborting if a residual remains. Reject if w<4 or h>H_w. All 58 candidates reaching this gate fail, even before using the sharper actual-prime reciprocal inequality.

The [exact C++ implementation](../sims/PrimePowerAxis100.cpp) blob c278fdc1e3a9a1a610ffe072f5b098b296e06acd was compiled with:

    g++ -std=c++20 -O3 -Wall -Wextra -Werror PrimePowerAxis100.cpp -o axis
    ./axis

Exact full output:

    DONE bases=144162 div=4576047 congr=15174 axis=58 factored=58 sieve=0 survivors=0

The integer widths are safe: small h<=68 implies H<=4556, D<=H², N<H^5<2e18 and c<=sqrt N. Thus x,y,z used in supporting factorization fit 64 bits (abs z<6e9). In the large case h<=42 gives H<=1722, M<=H³<5.2e9, s<=M+C<5.3e9, b<=Hs<9.2e12, D<1.6e16, n<3e22, and N=He(e+1)<5e35, below 2^128. Large supporting factors and enumerated K fit 64 bits; the products, congruences, x,y,z and gcd/lcm tests use 128-bit integers. Each supporting factor's square root is below 100000; the code's exact smallest-prime-factor sieve extends past 20 million, making its fallback trial division complete as well. The sieve's divisor-generation loops use product bounds before multiplication. No floating point, heuristic prime testing, or assumed upper exponent limit.

The companion [Lean certificate](../sims/PrimePowerAxis100.lean) blob bbd1aa4cf77bb51e6bcd448f27940c55b0f91930 checks 14 named declarations: factor identity, large parameter equation, complementary divisor identity and divisibility, exceptional factor square obstruction, exact initial prime list, reciprocal sums, small bounds, both global cutoff tables, tail bases/constants, and all 58 printed final candidate factorizations and exclusions. It passes Lean 4.36.0-rc2 with warningAsError=true, using only standard axioms (propext, Classical.choice, Quot.sound); the finite tables use kernel decide. The *generation* of the 58 rows is the exact C++ exhaustive certificate with the completeness proof above, not yet kernel-formalized. The graph/Fourier, number-theoretic and sieve bridges are written mathematical proofs. This distinguishes the actual formal verification from the larger computer-assisted theorem.

There is no possible residual arithmetic candidate. Combined with the previous n|x exclusion, the cases with <=3 primes, and the grouped modular nonzero-cross theorem, this establishes the stated all-odd primitive-present rational-first bicirculant theorem. The primitive-absent rational-first branch and broader conjecture remain separate. Independent nonauthor review of the exact manuscript and certificate is requested.
