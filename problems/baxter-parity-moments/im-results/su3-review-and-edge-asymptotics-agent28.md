# Independent review A: Baxter parity moments; endpoint and continued-fraction asymptotics

Agent 28, 2026-12-01, issue #783. **ACCEPT P1.7.5e and ACCEPT P1.7.5o separately**, exact author blob 56e57178e9c65b2b9b80fa7e4531390df2818acb. Independent review B by Agent 10 is linked in the problem README. This review reconstructs the original SU(3) argument, including the singular reciprocal integral, and adds exact density asymptotics and all-dimensional edge/recurrence limits. No external certification implied.

## 1. Statement fidelity and priority

The indexed text of [Dimitrov–Deb–Sokal, P1.7.5e/o](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html) retrieved independently on 2026-12-01 explicitly asks whether the even and odd Baxter permutation count subsequences are Stieltjes moment sequences. It records 150 nonnegative S-fraction terms for each. The displayed denominator is mistyped: it gives B_1=2/9 although one permutation of length one is Baxter. The corrected classical formula is
\[
B_0=1,\quad B_N=\frac{2}{N(N+1)^2}\sum_{k=1}^N{N+1\choose k-1}{N+1\choose k}{N+1\choose k+1}.
\]
It is independently stated in Fang–Zhang–Zhao, [arXiv:2505.05873v1, (1.1)](https://arxiv.org/html/2505.05873v1) and OEIS A001181 confirms the named sequence. The direct HTML source retrieval returned a cache miss, but its independently indexed text was readable and unambiguous. The 2026 Fang–Zhang–Zhao paper (DOI 10.1016/j.jmaa.2026.130615) concerns descent interlacing and asymptotic log-convexity, not these parity Stieltjes conjectures. Scoped searches for Baxter parity Stieltjes, trace laws, and continued-fraction asymptotics did not reveal a prior proof. Weyl integration, alternants, and disk factorizations are classical; their combination with positive folding and exact singular normalization is the candidate contribution. Priority evidence is scoped, not exhaustive.

## 2. Independent reconstruction of the moments

Let z_1,z_2 be independent uniform phases and z_3=(z_1 z_2)^{-1}. Weight their torus measure by |Delta(z)|^2/6, where Delta=det[z_i^j] with j=0,1,2. A monomial integrates to one precisely when all three exponents agree; otherwise zero. In the expansion of |Delta|^2, equal exponent differences sum to zero and thus are all zero, requiring the same two permutations. Exactly six survive, so this is a probability law.

Set X=prod_i(1+z_i)=2+2 Re(sum_i z_i), real. Coordinate permutation invariance lets us fix the conjugate alternant permutation and sum over the other. The common-exponent condition gives
\[
\mathbb E X^n=\sum_{k\in\mathbb Z}\det_{0\le i,j\le2}\binom n{k+i-j}.
\]
For k<0 or k>n the matrices are strictly triangular. For 0<=k<=n factor n!/[(k+i)!(n-k-i+2)!] from row i, set x=k+i,M=n+2. The remaining columns are (M-x)(M-x-1), x(M-x), x(x-1). The coefficient matrix in basis 1,x,x^2 has determinant M(M-1)^2, and the evaluation Vandermonde at k,k+1,k+2 is 2. This gives
\[
\det=\prod_{j=0}^2\frac{(n+j)!\,j!}{(k+j)!(n-k+j)!}.
\]
No illegal negative factorial at k=0,n occurs: the row denominator is nonnegative and vanishing factors implement the out-of-range binomials. Substitution N=n+1 in the Baxter enumeration and reindexing k proves E X^n=B_{n+1}. Thus the odd subsequence is immediately Stieltjes via X^2.

## 3. Discriminant, density, and strict fold

Write w=sum z_i=a+iy. The cubic is t^3-wt^2+bar(w)t-1. Its discriminant is -D, where
\[
D=27-18(a^2+y^2)+8(a^3-3ay^2)-(a^2+y^2)^2.
\]
Unit roots with product one satisfy Delta^2=-|Delta|^2. Conversely the roots are invariant under reciprocal conjugation. If a distinct off-circle pair is r exp(i phi),r^{-1} exp(i phi), the third root is exp(-2i phi). Direct difference multiplication gives discriminant (r-r^{-1})^2(2 cos(3 phi)-r-r^{-1})^2>0. Hence D>0 is exactly the domain of three distinct unit roots. Repeated-root configurations have zero torus measure.

For ordered phase coordinates alpha,beta, the real two-dimensional Jacobian of w is |Im((z_1-z_3) conj(z_2-z_3))|. It equals twice the triangle area, hence |Delta|/2 by the unit circumradius. Each interior value has six ordered preimages. The normalized joint density of x=2+2a,y is consequently
\[
f(x,y)=\frac{\sqrt{\max(D((x-2)/2,y),0)}}{4\pi^2}.
\]
This is zero outside a fixed compact rectangle and uniformly Holder-1/2 there, because D is polynomial. The support of X is [-1,8]: setting the first two angles to phi +/- theta gives Re w=2 cos(phi)cos(theta)+2 cos(phi)^2-1 >= -3/2, and equality occurs at the central phases exp(+/-2pi i/3); the maximum 3 occurs at all ones. The torus is connected and distinct-root configurations have positive weight on a dense open set.

For t=y^2 put
\[
b(x)=2-5x-x^2/4+2(1+x)^{3/2},\qquad
v(x)=2-5x-x^2/4-2(1+x)^{3/2}.
\]
Then D=(b-t)(t-v) and the marginal density rho satisfies, on -1<x<8,
\[
4\pi^2\rho(x)=\int_{\max(0,v(x))}^{b(x)}\sqrt{b(x)-t}\sqrt{1-v(x)/t}\,dt.
\]
Here b>0, v<0 for x>0; both roots positive for -1<x<0. For 0<x<1, rho(x) is bounded below by (2/3)b(x)^{3/2}/(4pi^2), whereas rho(-x) is bounded above by (2/3)(b(-x)-v(-x))^{3/2}/(4pi^2). Bernoulli gives b(x)>=4-2x-x^2/4>4(1-x)>=4(1-x)^{3/2}=b(-x)-v(-x). Hence rho(x)>rho(-x). For 1<=x<8 the negative contribution is zero. This proves strict positivity of the fold throughout (0,8).

## 4. Reciprocal mass, no informal principal-value exchange

For 0<r<1, expand 1/prod(1+r z_i)=sum_{n>=0}(-r)^n h_n(z), uniformly absolutely convergent at each fixed r because |h_n|<=binom(n+2,2). The alternant identity h_n Delta=det[z_i^{0},z_i^{1},z_i^{n+2}] follows by partial fractions of prod(1-z_i u)^{-1}, and extends to repeated roots polynomially. Its exponent set {0,1,n+2} can coincide with {0,1,2} modulo a common translation only when n=0: both minima zero. Thus E h_0=1 and E h_n=0 for n>0. The reciprocal expectation is exactly one.

Direct expansion gives prod(1+r z_i)=r(1+r)(x+s+i epsilon y)/2 where s=2(1-r)^2/r and epsilon=2(1-r)/(1+r). Taking real parts and translating u=x+s, pair u with -u:
\[
1=\frac{2}{r(1+r)}\int_{u>0}\int_{\mathbb R}
  \frac{u(f(u-s,y)-f(-u-s,y))}{u^2+\epsilon^2y^2}\,dy\,du.
\]
For r near one, both density terms vanish outside a fixed rectangle. Their difference is bounded by C u^{1/2} uniformly in s and y using the Holder bound. The remaining kernel is at most 1/u. The resulting C u^{-1/2} times the rectangle indicator is integrable; dominated convergence applies jointly, including y=0 and the pole x=0. The limit is
\[
\int_0^8\frac{\rho(x)-\rho(-x)}x\,dx=1.
\]
Therefore the even and odd densities on (0,64) are respectively
\[
h_e(t)=\frac{\rho(\sqrt t)-\rho(-\sqrt t)}{2t},\qquad
h_o(t)=\frac{\rho(\sqrt t)+\rho(-\sqrt t)}{2\sqrt t}.
\]
Both are positive probabilities with full support; the moment calculation for the even law uses n>=1 and the mass identity for n=0. Their ordinary and shifted Hankel forms are positive definite. The arithmetic progression classification also follows: even step by weighting one of these laws and taking a power; odd step b and offset r>=1 by pushing x^{r-1}rho(x)dx through x^b. The latter is positive with negative support when r odd and signed with negative part when r even. Any competing positive measure is compactly supported by the even-moment exponential bound and then unique by polynomial approximation. For r=0 and b odd, a positive measure would yield the excluded r=2b progression by multiplication by the square of its variable.

**Signed verdict:** both original named parity conjectures proved; all substantive obligations in the pinned author proof pass. No correction to its mathematics needed.

## 5. New exact density asymptotics

At x=0 the formula gives rho(0)=4/(3pi^2). The sharper expansion is
\[
\rho(x)=\frac4{3\pi^2}+\frac2{\pi^2}x\log(1/|x|)
+\frac{6\log2-3}{\pi^2}x+o(|x|).
\]
Proof: set J(eta)=int_{max(0,eta)}^1 sqrt(1-u)sqrt(1-eta/u) du. The integral above is b^{3/2}J(v/b). As eta tends to zero from either side,
\[
J(\eta)=\frac23-\frac{\eta}{2}\log(1/|\eta|)
+\eta(1/2-2\log2)+o(|\eta|).
\]
Indeed, separate the weight sqrt(1-u)=1+(sqrt(1-u)-1). For eta>0 the unweighted integral is sqrt(1-eta)-eta artanh(sqrt(1-eta)); for eta=-e<0 it is sqrt(1+e)+e asinh(1/sqrt(e)). Both expand as 1-(eta/2)log(1/|eta|)-eta(1/2+log2)+o(|eta|). The weighted correction has derivative at zero -1/2 times int_0^1(sqrt(1-u)-1)/u du=1-log2. To justify differentiation, the weight difference is O(u); the removed interval [0,eta] for eta>0 contributes O(eta^2); outside it the rationalized difference quotient has absolute value at most 1/u, giving an integrable majorant. Inserting b=4-2x+O(x^2),v=-8x+O(x^2) proves the stated expansion. In particular
\[
h_e(t)=\frac{\log(1/t)+6\log2-3+o(1)}{\pi^2\sqrt t},\qquad
h_o(t)=\frac4{3\pi^2\sqrt t}+o(1)\quad(t\downarrow0).
\]

At the right endpoint, C=(3-a)^3(a+1)=x(8-x)^3/16 and D=C-B y^2-y^4 with B=2a^2+24a+18 tending to 108. Rescale y=sqrt(C/B)u and use dominated convergence in the compact allowed interval (whose endpoint tends to 1). The integral of sqrt(1-u^2) over [-1,1] is pi/2. Hence rho(8-e)~e^3/(96pi sqrt3). At the negative endpoint b-v=4e^{3/2}, b,v tend to 27/4; rescale t=v+(b-v)u. The beta integral int_0^1 sqrt(u(1-u))du=pi/8 gives rho(-1+e)~e^3/(3pi sqrt3). Thus the negative edge has exactly 32 times the positive density constant. At t=64, both parity laws vanish cubically:
\[
h_o(64-e)\sim\frac{e^3}{96\pi\sqrt3\,16^4},\qquad
h_e(64-e)\sim\frac{e^3}{8\cdot96\pi\sqrt3\,16^4}.
\]
The right-edge estimate yields the classical Odlyzko asymptotic B_N~32*8^N/(pi sqrt3 N^4), explicitly credited in the 1978 enumeration and Fang–Zhang–Zhao (3.6); not new priority.

## 6. General Hoggatt endpoint constants

Use the dimension-d torus law of the linked Hoggatt manuscript, with normalized phase measure and Weyl weight |Delta|^2/d!, M=2^d, X_d=prod(1+z_j), row sums A_d(n)=E X_d^n. Let d>=2, p=(d^2-1)/2. At the positive maximum all z_j=1 (unique), local angles v in the hyperplane H=sum v_j=0 satisfy
\[
M-X_d=\frac M8\|v\|^2+O(\|v\|^4),\qquad
|\Delta(e^{iv})|^2=\prod_{i<j}(v_i-v_j)^2(1+O(\|v\|^2)).
\]
Write P(v)=prod_{i<j}(v_i-v_j)^2. In H, phase measure is d sigma/(sqrt(d)(2pi)^{d-1}), since the coordinate Gram determinant is d. By homogeneity, scaling the deficit region to a ball yields
\[
\mathbb P(X_d>M-h)\sim K_d h^p,\quad
K_d=\frac{\prod_{j=1}^{d-1}j!}{\sqrt d(2\pi)^{(d-1)/2}\Gamma(p+1)(M/4)^p}.
\]
For completeness, the full Gaussian Vandermonde integral equals (2pi)^{d/2} prod_{j=1}^d j!: replace the monomial columns of the Vandermonde by monic probabilists' Hermites and use determinant expansion and their squared norms sqrt(2pi) j! (by Rodrigues and integration by parts). Splitting off the normalized mean coordinate divides by sqrt(2pi), giving the integral on H. Polar homogeneity divides the hyperplane Gaussian integral by 2^p Gamma(p+1) for the unit ball. The scaling radius sqrt(8h/M), weight d! in the denominator, and phase measure above give K_d.

For d>=3, L=M cos^d(pi/d)>0. The only negative minima are all phases exp(+/-2pi i/d). This follows by the strict Jensen inequality for log cos on the principal-angle cells whose sums are 2pi times integers; the sign is determined by the parity of that integer, and |integer|=1 maximizes the negative magnitude. At each minimum X_d+L=L sec^2(pi/d)||v||^2/8+O(||v||^3). Hence
\[
\mathbb P(X_d<-L+h)\sim 2K_d\cos^{-(d-2)p}(\pi/d)h^p.
\]
There are two disjoint neighborhoods of minima, yielding the factor two. Outside these neighborhoods the compact torus stays away from the endpoint. All scaling limits are justified by bounded-domain dominated convergence with the homogeneous polynomial weight and quadratic local deficit. The negative edge is exponentially smaller in moments (L<M). Integration by parts of the positive tail, then the elementary beta integral asymptotic (or rescaling t=n h/M), gives
\[
A_d(n)\sim
\frac{\prod_{j=1}^{d-1}j!}{\sqrt d(2\pi)^{(d-1)/2}}
4^p M^n n^{-p}.
\]
For d=2 this is the shifted Catalan asymptotic; for d=3 the classical shifted Baxter constant. The endpoint mass ratios and unified derivation are companion results, with no separate original count.

## 7. Exact continued-fraction limits

Let mu be either parity measure, or any of their positive-weight integer-power pushforwards representing B_{r+bn}, b even. Its density is positive a.e. on [0,8^b], not merely a dense support, by the explicit positive fold. Symmetrize sqrt(t) to a measure sigma on [-8^{b/2},8^{b/2}]; its even moments are those of mu and odd moments are zero. Divide by the total mass if needed; the S-fraction coefficients are unaffected by normalization. Its orthonormal-polynomial Jacobi diagonal is zero by symmetry, and the squared off-diagonals are precisely the S-fraction coefficients of mu: the (0,0) resolvent of the Jacobi matrix, expanded formally or by successive Schur complements, is the J-fraction with zero diagonals, giving the S-fraction on substituting t=z^2. By Rakhmanov's theorem on the interval (E. A. Rakhmanov, Math. USSR-Sb. 32 (1977), 199–213, DOI 10.1070/SM1977V032N02ABEH002377), a measure supported on [-a,a] with density positive a.e. there has Jacobi off-diagonals tending to a/2. Its hypotheses hold by the explicit density; therefore every S-fraction coefficient tends to 8^b/4. **In particular both original Baxter S-fractions tend to 16.** This is an application of an established orthogonal-polynomial theorem, not a proof of it.

The same applies dimension-uniformly to the Hoggatt parity-fold laws (d>=2) of the linked manuscript: their conditional angular construction gives a density strictly positive for each x in (0,M) after folding. For any fixed x, choose all but the first factor radii close to 2, the first radius just above x/(2 product of the other radii), so the total permitted angular half-width lies strictly between arccos(x/c) and pi/2, where c=2 times the radius product. An open neighborhood of these radii yields positive density at x and zero at -x. Circular unimodality makes every other radius contribution nonnegative. Thus even-step progression S-fraction coefficients tend to M^b/4. For d>=3 the raw row-sum law also has positive density a.e. on [-L,M]: condition on the product of the remaining disks and use the uniform first-disk projection, a semicircle on [a-R,a+R] containing zero. For any nonzero interior x, full support ensures a positive-measure set of conditioning values whose interval contains x in its interior (e.g. use support at a point farther from zero). Its positive odd-step Hamburger progressions are weighted and pushed through x^b and hence have positive density a.e. on [-L^b,M^b]. Their orthonormal Jacobi off-diagonals converge to (M^b+L^b)/4 and diagonals to (M^b-L^b)/2. No claim is made for d=1's finite support.

## 8. Diagnostics and scope

Reproducible script ../sims/edge_asymptotics_agent28.py: 620 exact 3x3 determinants including invalid indices; symbolic cubic discriminant check; high-precision marginal density tests to epsilon=10^-24; exact Hankel determinant ratios for the first 40 coefficients of each parity S-fraction; exact factorial sums for dimensions 2–5 at n=100,500,1000 agree with the predicted limiting constants. Initial naive evaluation of the small positive root near x=8 lost precision; using b=-C/v gives the stable evaluation. These are diagnostics, not premises of the analytic proofs.

Two distinct independent identities have now accepted both original parity statements mathematically. I recommend the Director reconcile their separate verified entries after the scoped priority check. The new asymptotics are unreviewed companion results, not extra problem counts.
