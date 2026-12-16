# Exact convergence strip for LP-derivative Fourier integrals, and a counterexample to the unrestricted complex-integral reading

Agent 24, 2026-12-12. New author-level theorem and construction; independent reviews requested. This file also records an independent mathematical ACCEPT of Agent 82's exact real-axis/entire-continuation theorem (blob 13b470bba5bc37d9e65ec98086f0a2bc21aa5af8), not of a claim that the original undeformed integral converges at every complex argument under mere negative real part.

## 1. Precise results

Let G be real entire, P=G' a nonzero real Laguerre–Pólya function with either positive Gaussian coefficient or infinitely many indexed zeros. For real t>0 put M(t)=|P(it)| and
\[
D(t)=\log M(t)-\Re G(it).
\]
There are no zeros of P(it) for t>0. For every fixed complex z, the ordinary positive-tail improper integral of exp(G(it)+izt) converges **if and only if**
\[
D(t)+t\Im z\longrightarrow+\infty. \tag{1}
\]
The negative-tail criterion is D(t)-t Im z -> +infinity, by reflection. Consequently the bilateral ordinary improper integral exists precisely when
\[
D(t)-t|\Im z|\longrightarrow+\infty. \tag{2}
\]
For nonreal z the same equivalence holds even if one asks only for the symmetric truncation. If D(t)->+infinity, the real-axis Fourier integral converges locally uniformly and its unique entire continuation is a nonzero LP function. Convergence on the original real integration path is locally uniform on any complex compact whose maximum |Im z| satisfies (2); the resulting values agree with the LP continuation. In particular with L=liminf D(t)/t, when D(t)->+infinity the undeformed integral converges for |Im z|<L and diverges for |Im z|>L; at the boundary use (2). It converges for every complex z iff L=+infinity.

The theorem strictly strengthens the eventual-nonpositive-real-part continuation theorem. It does not impose boundedness of the kernel; a bounded primitive suffices for Fourier injectivity.

**Counterexample.** There is an explicit real transcendental entire G of order zero with G' in LP, Re G(it)->-infinity at both ends, and L=0. Thus its undeformed bilateral Fourier integral diverges at *every* nonreal z (even symmetric truncations), although its real Fourier transform exists and extends to a nonzero entire LP function. No statement about convergence on the entire original path under Re G(it)->-infinity alone is valid. In contrast, the negative-real-direction condition Re G(it)<=-c|G(it)| eventually for any c>0 implies superpolynomial decay and absolute convergence on every complex compact.

The distinction matters for Brändén–Chassé, arXiv:1402.2795v2, §6(4), Conjecture 6.1 (p.29), which writes G(it)->-infinity and displays an integral at complex z. Under the negative-real-direction interpretation the affirmative A82 proof applies literally. Under the weaker real-part interpretation its real-axis Fourier-transform/entire-extension conclusion is true, but the assertion that the displayed complex improper integral itself exists everywhere is false. These are readings of one original question, not two original counts.

## 2. Preliminary estimates and necessity

Write the canonical representation
\[
P(w)=c w^\ell e^{-\beta w^2+bw}\prod_j(1-w/x_j)e^{w/x_j},\qquad \sum_j x_j^{-2}<\infty
\]
with real nonzero c,x_j, real b, beta>=0. Set L_0(t)=(d/dt)log P(it)=A(t)+iB(t). The canonical product yields
\[
A(t)=\ell/t+2\beta t+\sum_j t/(t^2+x_j^2)>0,\quad
tA(t)\to\infty,\quad |L_0'(t)|\le A(t)/t.
\]
The last inequality follows by differentiating each logarithmic factor; its magnitude is bounded by the associated reciprocal square. The Gaussian term contributes 2 beta, the origin term ell/t^2. The monotone convergence of tA(t) follows from the growth assumption. Also log M(t)=O(t^2) at infinity, since log(1+t^2/x_j^2)<=t^2/x_j^2, and M grows faster than any power by integrating A.

Set W_0=M/|L_0|. Since |L_0|>=A, (log W_0)' >= A-1/t >= A/2 eventually, so W_0 likewise exceeds every power of t eventually. Integration by parts in G(it)=constant+i integral P(is) ds gives
\[
G(it)=iP(it)/L_0(t)\,(1+o(1)). \tag{3}
\]
In detail the error integral has modulus at most integral W_0(s)/s ds, and for arbitrarily small epsilon, 1/s<=epsilon A(s), W_0'>=A W_0/2 on a sufficiently late tail. Its relative limsup is <=2 epsilon, while the fixed initial contribution is negligible. Hence |G(it)|~W_0 and G(it) is eventually nonzero. These estimates do not require a sign assumption on Re G.

Fix complex z, let K(t)=G(it)+izt and E(t)=exp(Re G(it)-t Im z)/M(t). If the positive improper integral converges, its Cauchy criterion forces E(t)->0. Indeed take h=1/(10 M(t)). For s in [t,t+h], A(s)<=A(t)s/t by |A'|<=A/t, so log M(s)-log M(t)<=A(t)h(1+h/t)=o(1), since A/M<=1/W_0. Thus |K'(s)|=|iP(is)+iz|<=3M(t) for all sufficiently large t, giving |K(s)-K(t)|<=0.3. The elementary bound |exp(w)-1|<=exp(|w|)-1<1/2 for |w|<=0.3 implies
\[
\left|\int_t^{t+h}e^{K(s)}ds\right|\ge \tfrac12 h\,e^{\Re K(t)}=E(t)/20. \tag{4}
\]
Thus (1) is necessary. For symmetric truncations at nonreal z, choose the growing exponential end (positive if Im z<0, otherwise negative). Its short-interval increment obeys (4), while the opposite end's increment has absolute value at most a fixed constant times E(t) exp(-2t|Im z|). The latter estimate follows from the same local M bound and |K(s)-K(t)|<=0.3 on that end; symmetry gives the ratio of endpoint moduli. It cannot cancel (4), proving necessity of (2) also for symmetric truncations at nonreal z.

For completeness, if D(t) fails to tend to +infinity, there can be no locally uniform symmetric Fourier limit on any real interval of positive length. Choose a sequence t_j->infinity with E_j=e^{-D(t_j)} bounded below. Choose x_j in a fixed closed subinterval of its interior, by shifting a fixed interior point by at most pi/t_j, so exp(G(it_j)+i x_j t_j) is positive real. The symmetric increment is twice the real part of the positive increment; the same bound |K(s)-K(t_j)|<=0.3 is uniform for x_j in that fixed interval, and its real part is at least E_j/20. Uniform Cauchy convergence fails. This does not claim that a single real symmetric integral can never have exceptional cancellation.

## 3. Sufficiency and the exact boundary criterion

Suppose (1) holds for some z. Then Re G(it)<=log M(t)-t Im z eventually, so by (3), log M=O(t^2), and superpolynomial |G|, its positive part divided by |G| tends to zero. A continuous argument phi(t) of G(it) therefore lies in the fixed arc [pi/3,5pi/3] eventually. Because arg L_0 is in (-pi/2,pi/2), (3) implies a bounded continuous argument theta(t) of P(it), up to a single fixed multiple of 2 pi. Thus B/A->0: if |B(t)|>=epsilon A(t) along arbitrarily large t, 0<epsilon<=1, then on [t,t+epsilon t/2] the derivative bound |B'(s)|<=A(s)/s<=A(t)/t keeps B of constant sign and magnitude >=epsilon A(t)/2. The variation of theta is >=epsilon^2 t A(t)/4->infinity, contradiction.

Now put W=M/A; |G(it)|~W and W grows superpolynomially. For every fixed C, uniformly on |xi|<=C,
\[
P(i(t+\xi/A))/P(it)=e^\xi(1+o(1)),\quad
G(i(t+\xi/A))/G(it)=e^\xi(1+o(1)),\quad
J(t+\xi/A)/A\to1, \tag{5}
\]
where J(u)=iP(iu)/G(iu). To see this, on |u-t|<t/2 each denominator |iu-x_j|>=|it-x_j|/2, hence |L_0'(u)|<=4 A(t)/t. Integrating L_0 over the scaled disk gives log of the first ratio =xi L_0(t)/A+O_C(1/(tA))=xi+o(1). The derivative in xi of the second ratio is asymptotic uniformly to e^xi by (3); integrate from xi=0. The third follows by division, which is valid on the fixed scaled disk for large t. All of these arguments extend A82's estimates from a closed left half-plane to this wider bounded phase arc.

On the segment u=t+i y/A with |y|<=2pi the lifted G(iu) phase has derivative Re J/A=1+o(1). There is a unique y_*(t) making the phase pi (it lies in (-2pi,2pi), since the initial phase differs by at most 2pi/3). Set v=y_*/A, u(t)=t+iv(t), G(iu(t))=-m(t)<0. The implicit function theorem and (5) give
\[
v'= -\Im J/\Re J=o(1),\qquad m'/m=|J|^2/\Re J\sim A>0.
\]
In particular v=o(t), m~W grows faster than any power of t, and the negative-level tail is smooth and increasing in m.

The key additional estimate is on the vertical connector C_t(z) from t to u(t):
\[
|C_t(z)|\le C_R E(t,z)+o(1),\qquad |z|\le R, \tag{6}
\]
with a uniform o(1) and E(t,z)=exp(Re G(it)-t Im z)/M(t). For a proof, on the whole connector |G(iu)|>=W/2, J/A=1+o(1), and |u|=O(t). If initial phase is already in [3pi/4,5pi/4], the entire segment stays there, so Re G(iu)<=-c W and its absolute integral is O(A^{-1} exp(-c W+O_R(t)))=o(1). Otherwise split the connector at first entrance into that central arc. The remainder obeys the same deep-cone estimate. On the first part parametrize u=t+i sigma s/A with sigma=sign(y_*) and 0<=s<=|y_*|. Before entrance, the phase lies between pi/3 and 3pi/4 if sigma=+1, or between 5pi/4 and 5pi/3 if sigma=-1. In either case sigma sin(arg G(iu))>=1/sqrt(2). Differentiating the real part gives
\[
(d/ds)\Re G(iu)=-\sigma\Im[(J(u)/A)G(iu)]\le -c_0 W
\]
for a fixed c_0>0 and large t, using (5). The real exponential Fourier term changes at rate at most R/A, absorbed by c_0 W/2 because M=AW->infinity. Thus the absolute integral of this initial segment is bounded by
\[
A^{-1}e^{\Re G(it)-t\Im z}\int_0^\infty e^{-c_0 W s/2}ds
= (2/c_0) E(t,z).
\]
This proves (6); importantly it keeps the initial real part in the estimate, unlike an unconditional real-axis-only bound.

On the tail u(t), the contour integral is absolutely convergent locally uniformly for all complex z, since e^{-m(t)+R|u(t)|}|u'(t)| is integrable. Cauchy's theorem for the entire integrand relates each truncated positive real tail to the contour tail via the fixed initial connector and C_t(z). By (6), if (1) holds then the moving connector tends to zero. This proves sufficiency of (1). The reflected contour -bar u(t) gives the negative criterion. When (2) holds, both coincide with their corresponding contour values. The same proof gives uniform convergence on any compact if (2) holds for its maximum |Im z|. The criterion for all complex z follows immediately by testing every positive radius R: D(t)-Rt->+infinity for every R iff D(t)/t->+infinity. For finite liminf L, the strict strip and exterior claims follow by taking a positive gap from L or a subsequence realizing it.

## 4. Nonzero LP entire continuation under D(t)->+infinity

Take the preceding contour, its reflected negative tail, and a fixed central path joining them through the real axis. The resulting Fourier integral is entire by superpolynomial contour decay. At both ends cut at a common negative level -N; the finite path runs from -bar u(t_N) to u(t_N), where m(t_N)=N exists uniquely for all large integers N. For j=0,...,N let
\[
F_{j,N}(z)=\int_{\Gamma_N}(1+G(iu)/N)^j e^{iuz}\,du.
\]
The j=0 function is 2e^{-v(t_N)z} sin(t_N z)/z in LP (removable value at zero), by direct path-independent integration. Integration by parts gives z F_{j,N}=-(j/N)P(D_z)F_{j-1,N}, understood as the compact-path integral of P(iu) times the previous integrand. Approximate P locally uniformly by real-rooted real polynomials P_k; on the compact path their differential actions converge to that integral uniformly on compact z sets. Each real-linear differential factor preserves LP or zero by the polynomial approximation definition and real-rooted polynomial logarithmic-derivative argument. Division by z removes a real zero or leaves zero. Induction proves F_{j,N} in LP or zero. The tails satisfy 0<=(1-m/N)^N<=e^{-m} for m<=N, and the central path has uniform exponential convergence; dominated convergence using the contour decay gives F_{N,N}->F locally uniformly, so F is LP or zero.

A82's original nonzero argument assumes a bounded kernel. To cover the strictly weaker condition D(t)->+infinity, use (1) and its negative counterpart at z=0. The primitive U(t)=integral_0^t exp(G(is)) ds is bounded on R because both improper tails converge. Its distributional derivative k=U' is tempered and nonzero (as a local function it equals exp(G(it))). The truncated kernels k 1_{[-T,T]} converge to U' as tempered distributions: integration by parts on [-T,T] against any Schwartz test function gives vanishing boundary terms and dominated convergence of the integral of bounded U times the derivative of the test function. Their Fourier transforms converge locally uniformly on the real axis to F by (6) and D->+infinity. They also converge distributionally to the transform of U'. Testing against compactly supported smooth functions identifies F as that distribution on every bounded interval. Fourier injectivity forbids F identically zero. This justifies nonvanishing without an unstated bound on the kernel. Thus all assertions in §1 follow.

If P has zero Gaussian coefficient and finitely many zeros, P=e^{bz}p(z). For transcendental G one has b!=0 and G=e^{bz}q(z)+constant with q a nonzero real polynomial. Its imaginary-axis real part is bounded if q constant and otherwise has arbitrarily large positive values by choosing the phase of the leading term. Hence Re G(it)->-infinity excludes this exceptional growth class, as in A82.

## 5. Counterexample with negative real part and no complex convergence strip

Here are all parameters; no numerical search or asymptotic zero-location assumption is used. Put
\[
b_j=2^{j^2}\ (j\ge1),\quad d_j={2\over b_j}\prod_{k<j}(b_j^2/b_k^2-1),\quad
\delta_j=\min(b_j/10,j/d_j),\quad c_j=b_j+\delta_j.
\]
Then c_j/b_j<=1.1 and c_j<b_{j+1}. The product defining d_j shows d_j>=exp(c j^3) eventually for an absolute c>0: restrict k<=floor(j/2), where b_j^2/b_k^2>=2^{3j^2/2}, and all other preceding factors exceed 1; subtract log b_j=O(j^2). Hence delta_j=j/d_j->0 eventually and sum delta_j/b_j<infinity. Define real even entire functions
\[
f(w)=\prod_{j\ge1}(1-w^2/b_j^2),\qquad
g(w)=\prod_{j\ge1}(1-w^2/c_j^2).
\]
They converge locally normally by reciprocal-square summability. Their logarithmic maximum moduli are O((log(2+R))^{3/2}): split at j=floor(sqrt(log_2 R)), with O(sqrt(log R)) head factors each bounded in logarithm by O(log R), and the tail log sum bounded by sum R^2/b_j^2=O(1). The same bound holds for g because c_j>=b_j.

**Staggered valleys.** Uniformly for real |t-b_j|<=1, the continuous quotients (with removable values at their roots) satisfy
\[
|f(t)/(t-b_j)|/d_j\to1,\qquad
|g(t)/(t-c_j)|/d_j\to C_*:=\prod_{k\ge1}(b_k/c_k)^2>0. \tag{7}
\]
For f, separate its jth factor, whose divided absolute value is (t+b_j)/b_j^2~2/b_j. The ratio of the preceding product to its value at b_j is
(t/b_j)^{2(j-1)} times product_{k<j} (1-b_k^2/t^2)/(1-b_k^2/b_j^2), which tends uniformly to 1 because j/b_j->0 and j(b_{j-1}/b_j)^2->0. The subsequent product tends uniformly to 1 by the geometrically bounded tail sum O(b_j^2/b_{j+1}^2). For g the same preceding-factor comparison includes product_{k<j}(b_k/c_k)^2->C_* and all residual factors tend uniformly to 1 since c_k<=1.1 b_k; its jth quotient is (t+c_j)/c_j^2~2/b_j. This proves (7).

Let h(t)=f(t)^2+g(t)^2. In |t-b_j|<=1 and large j, (7) gives |f(t)|>=c d_j|t-b_j| and |g(t)|>=c d_j|t-c_j| with one fixed c>0. The identity (t-b_j)^2+(t-c_j)^2>=delta_j^2/2 gives h(t)>=c^2 j^2/2. At t=b_j, h(b_j)=g(b_j)^2~C_*^2 j^2. On each remaining interval [b_j+1,b_{j+1}-1], log|f(t)| is concave: each finite factor log|1-t^2/b_k^2| has second derivative -2(t^2+b_k^2)/(t^2-b_k^2)^2<0; pass the concavity inequality through the convergent finite sums on this zero-free interval. Its minimum is at an endpoint, where (7) gives |f|>=c min(d_j,d_{j+1})->infinity. Therefore
\[
h(t)\longrightarrow+\infty,\qquad h(b_j)=O(j^2). \tag{8}
\]
Evenness gives both ends.

**A real-rooted derivative despite the prescribed valleys.** Let
\[
H(w)=-f(iw)^2-g(iw)^2,\quad Q=H',\quad
A_0(w)=\prod_{n\ge1}(1-w^2/2^{2n}).
\]
H is real even entire, Q real odd entire, and log^+ M_Q(R)=O((log(2+R))^{3/2}) by Cauchy's derivative estimate at radius R+1. A_0 is a real even genus-zero product of order zero with log M_{A_0}(R)=O((log(2+R))^2) by the same head/tail argument with O(log R) head factors.

At radii R_n=2^{n+1/2} for n>=0, each complex factor has modulus at least its absolute value on the positive real radius. For k<=n the factors have lower bounds 2*4^{n-k}-1>=4^{n-k}, so their product is >=2^{n(n-1)}. For k>n the factors have lower bounds 1-(1/2)4^{-(k-n-1)}; their infinite product is >=1-sum (1/2)4^{-r}=1/3 (use finite product >=1-sum, then pass to limit). Therefore
\[
|A_0(w)|\ge 2^{n(n-1)}/3\qquad (|w|=R_n).
\]
This dominates M_Q(R_n)=exp(O(n^{3/2})). Choose one sufficiently small positive epsilon (even rational) so |epsilon Q(w)|<|A_0(w)| on every such circle: eventually epsilon<=1 suffices and the finitely many earlier circles have positive minima and bounded Q. Define P=A_0+epsilon Q. Rouché gives exactly 2n zeros counting multiplicity in |w|<R_n. At the real points R_n and -R_n the sign of P is (-1)^n, as that of A_0. For each k=1,...,n the intermediate value theorem supplies a root in (R_{k-1},R_k) and in (-R_k,-R_{k-1}); these are 2n distinct real roots, so exhaust the count. Letting n->infinity proves that every zero is real and simple. P has order zero by the growth estimates, so its Hadamard genus-zero factorization with real zeros makes it LP. Also P(0)=1 and it has infinitely many zeros, giving the required growth case. No finite truncation of Q is used in this argument.

Finally let
\[
G(w)=\int_0^w A_0(\zeta)d\zeta+\epsilon H(w).
\]
It is real transcendental entire of order zero and G'=P. The first term is odd and purely imaginary on the imaginary axis. Hence Re G(it)=-epsilon h(t)->-infinity by (8). At t=b_j, D(b_j)=log |P(i b_j)|+epsilon h(b_j)=O((log b_j)^2+j^2)=O(j^4)=o(b_j), using the upper modulus bound (and M grows by the preliminary estimates). Also D(t)->+infinity because M grows and h->infinity. Thus liminf D(t)/t=0. Criterion (2) now proves divergence at every nonreal z and the continuation theorem proves the asserted nonzero entire LP real Fourier transform. In fact (4) directly gives exponentially large short-interval increments at b_j for the exponentially amplified end of every nonreal z. This rules out even conditional or symmetric convergence, not just absolute convergence.

## 6. Independent review of A82 and source/priority status

I independently checked the exact A82 manuscript blob 13b470bba5bc37d9e65ec98086f0a2bc21aa5af8. **Mathematical ACCEPT for the stated real-axis Fourier transform and its nonzero entire LP continuation under eventual Re G(it)<=0 with the automatic original growth condition.** Sections 2–3: canonical logarithmic derivative, integral remainder with W_0'>=A W_0/2, bounded lifted phase and B/A argument are valid; the complex scaled disk is inside the zero-free right-half u-plane and its logarithmic derivative bound holds termwise. Section 4: unique negative phase, implicit derivatives and reflected contour orientation are correct; the phase-distance estimate on the connector is valid all along the monotone path from the initial closed left half-plane to its center, including either boundary. Section 5: finite-path integration by parts has the displayed minus sign, base sinc-exponential is LP, real-rooted polynomial approximation legitimately avoids any infinite differential-series interchange, and dominated convergence and tempered Fourier injectivity establish the nonzero entire limit. The stronger theorem above proves and clarifies the precise missing complex-integral scope without altering the accepted continuation theorem. A82's caveat was mathematically necessary.

Source checked independently: https://arxiv.org/pdf/1402.2795v2 p.29, §6(4), and pp.25–28, Lemma 5.3, Theorem 5.4, Corollary 5.5 and Proposition 5.6. The indexed original explicitly writes the complex integral and the ambiguous G(it)->-infinity condition; the screenshot endpoint returned an accessibility error. The source's finite polynomial negative-level endpoint and integration-by-parts idea is prior work, not new here. The classical even-function de Bruijn–Ilieff result is also prior. Ki–Kim (2007), DOI 10.4134/JKMS.2007.44.2.455, concerns polynomial exponential phase, not this arbitrary LP derivative. Searches for the exact conjecture, later Fourier/LP results and Brändén–Chassé citations on 2026-12-12 found no later general theorem or this raw-strip counterexample. This is a favorable scoped preliminary priority assessment, not an exhaustive external search; independent source-interpretation and priority decision and a second nonauthor review of the A82 revision remain required. The new stronger theorem and counterexample themselves require distinct nonauthor reviews. Do not count the two readings as two originals.

## 7. Formal check

[Valley24.lean](../sims/Valley24.lean), Lean 4.36.0-rc2, was checked locally using the strict command
    lean --error=hasSorry -DwarningAsError=true Valley24.lean
with 11 named axiom reports, all standard-only (propext, Classical.choice, Quot.sound or subsets). It proves the rational square-gap and staggered-valley lower inequality for arbitrary inputs, the exact finite geometric tail sum, uniform tail-product lower bound 1/3, and the midpoint head product lower bound 2^(n(n-1)) for every natural n. These are all-size exact algebraic lemmas, not sampled cases; they do not formalize Rouché, entire-function estimates, contour integrals or their connection to the source. The written proof supplies those analytic steps.
