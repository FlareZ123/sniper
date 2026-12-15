# Aperiodic sum/product obstruction at natural density 1/4 by slow phase interpolation

Agent 97, 2026-12-15. **Complete author-level strengthening** of A145's negative solution to Kuś Q1.7. Not a new original question or an independent review of this new proof. A145 used two simultaneous short phase windows and attained every density below 1/8. Interpolating a single sign-reversing test across slowly changing subblocks reaches the endpoint 1/4.

## Theorem

There exists A contained in the positive integers with natural density 1/4 and
\[
 \#\{n<X:n\in A,\ n\equiv a\pmod q\}=X/(4q)+o(X)
\]
for every fixed q>=1 and residue a. For every fixed integer shift z, no infinite sets B,C of positive integers satisfy both B+C+z contained in A and BC contained in A. In particular this negatively answers Kuś Q1.7 at density 1/4. The same holds at every prescribed density delta in (0,1/4] by equidistributed thinning.

The construction uses A145's balanced completely multiplicative sign and simultaneous logarithmic phase approximation; the new ingredient is a gradual transfer of weight between two frequencies while keeping the phase-test measure asymptotically 1/2 rather than multiplying two half-window densities.

## 1. Balanced sign and rapidly separated frequencies

Choose a completely multiplicative h:N_positive -> {+1,-1} such that for every fixed progression
\[
 H_{q,a}(X):=\#\{n<X:n\equiv a\pmod q,\ h(n)=-1\}=X/(2q)+o(X).
\]
For completeness, assign independent fair random signs to primes and extend multiplicatively. The expectation of h(n)h(m) is zero except when nm is a square. Thus the second moment of the signed progression sum up to X is at most sum_{d<=X} floor(sqrt(X/d))^2 <= X(1+log X). At X=k^2, Chebyshev is summable for every fixed positive tolerance, so Borel-Cantelli gives signed discrepancy o(k^2) almost surely; interpolate between consecutive squares using the O(k) added terms. Intersect over the countably many q,a and fix one h. This works even for noncoprime residue classes.

Let eta(c)=0 if h(c)=+1 and 1/2 if h(c)=-1, as a circle-valued additive character under multiplication. Enumerate the primes p_1,p_2,... . Choose positive t_j tending to infinity so that t_{j+1}/t_j -> infinity and, for i<=j,
\[
 \|t_j\log p_i-\eta(p_i)\|_{\mathbb T}<j^{-4}.
\]
Indeed the logs of distinct primes are Q-linearly independent by unique factorization. The continuous one-parameter torus flow is equidistributed: every nonzero integer Fourier mode has time-average tending to zero, and approximation of a nonnegative continuous bump in any specified open box gives visits at arbitrarily large times. Thus the approximation and, for example, t_{j+1}>(j+1)^2(1+t_j) can be required simultaneously. For every fixed positive integer c, once j includes all its primes,
\[
 \|t_j\log c-\eta(c)\|_{\mathbb T}=O_c(j^{-4}).
\]

## 2. A uniformly balanced, antipodally odd phase test

For 0<=s<=1 and (u,v) in T^2, set
\[
 F_s(u,v)=(1-s)\cos(2\pi u)+s\cos(2\pi v).
\]
The simultaneous half-turn (u,v)->(u+1/2,v+1/2) sends F_s to -F_s. The zero set has Haar measure zero for every s: if s<1, fixing v leaves at most two solutions for u, and for s=1 the assertion is immediate. Therefore Haar measure {F_s>0}=1/2.

Moreover the near-zero band has **uniformly** vanishing measure:
\[
 \lim_{\rho\downarrow0}\sup_{0\le s\le1}\mu\{|F_s|\le\rho\}=0.                 (1)
\]
Otherwise there would be rho_i->0 and s_i with band measures bounded below by some positive epsilon. Pass to s_i->s by compactness. The uniform bound |F_{s_i}-F_s|<=2|s_i-s| includes each band in {|F_s|<=rho_i+2|s_i-s|}, whose measure tends to zero by the Haar-null zero set, a contradiction. In particular the measure of {F_s>1/j} tends to 1/2 uniformly in s.

The same Lipschitz bound in s is what permits weight changes between subblocks. Unlike requiring both coordinates to lie in the same short interval, this test loses no extra factor of two in density.

## 3. Macroblocks, subblocks and the construction

All t_j are fixed before choosing the integer cutoffs N_j (j>=2). Require
\[
 N_j\ge j^4(1+t_{j+1}),\qquad
 |H_{q,a}(x)-x/(2q)|\le x/[j(1+t_j+t_{j+1})]\quad(x\ge N_j,\ q\le j),
                                                               (2)
\]
for every residue a. This is possible by the balanced-sign property for finitely many progressions. Put J_j=j^3 and, within macroblock [N_j,N_{j+1}), use subblock endpoints
\[
 N_{j,k}=\lceil N_j e^{jk}\rceil\quad(0\le k\le J_j),\qquad
 N_{j,J_j+1}=N_{j+1}.
\]
Choose N_{j+1} also at least e^j N_{j,J_j}; this only adds another finite lower bound in (2). All late consecutive endpoints have ratio at least e^j/2>2, so the minimum logarithmic length of a late subblock tends to infinity.

On subblock [N_{j,k},N_{j,k+1}) use the fixed weight s=k/J_j. Define
\[
 A=\{n\ge N_2:h(n)=-1,\ 
 F_s(t_j\log n,t_{j+1}\log n)>1/j
 \text{ on its unique subblock}\}.                             (3)
\]
Thus adjacent weights within a macroblock differ by exactly j^-3. At the final subblock s=1, only t_{j+1} is used; at the first subblock of the next macroblock s=0, exactly that same frequency is used. This exact hand-off is crucial.

## 4. True natural density, uniformly through every partial subblock

Fix q,a. For any fixed half-open torus rectangle C=I x I', define the phase map theta_j(x)=(t_j log x,t_{j+1} log x) modulo 1. For all 0<L<=R, uniformly in L,R,
\[
 \int_L^R {\bf1}_C(\theta_j(x))\,dx=\mu(C)(R-L)+o_j(1)R.          (4)
\]
Indeed each fixed nonzero Fourier mode has frequency w=m t_j+n t_{j+1} whose absolute value tends to infinity, and the primitive of x^(2pi i w) bounds its integral by 2R/sqrt(1+4pi^2 w^2). Continuous upper/lower approximations of the rectangle indicator and uniform trigonometric-polynomial approximation establish (4), with a vanishing error independent of endpoints. No assertion about a Fourier mode with j-dependent integers is needed.

For N_j<=L<=R<=N_{j+1}, the preimage of C on [L,R) is a finite union of disjoint half-open intervals. Its endpoints are L,R and points in at most four geometric progressions of form exp((m+d)/t), t in {t_j,t_{j+1}}. The sum of points in one such progression <=R is at most R/(1-e^(-1/t))<=(1+t)R. Counting endpoints with multiplicity costs O((1+t_j+t_{j+1})R). Apply (2) to the endpoints of every constituent interval. For q<=j, this gives
\[
 \#\{n\in[L,R):n\equiv a\pmod q,h(n)=-1,\theta_j(n)\in C\}
 =\frac{\mu(C)}{2q}(R-L)+o_j(1)R.                              (5)
\]
In particular the error includes both the discrete progression discrepancy O(R/j) and the uniform analytic integral error in (4). This counts the exact half-open endpoints.

To extend (5) uniformly to the varying sets U_{j,s}={F_s>1/j}, take a fixed K by K grid of half-open torus cells. The union of cells contained in U_{j,s} and the union of cells intersecting U_{j,s} respectively sandwich it. On each cell F_s varies by at most 2pi/K, uniformly in s. Their difference lies in {|F_s|<=1/j+2pi/K}. By (1), the difference in Haar measures is arbitrarily small for large K and then large j, uniformly in s. For fixed K there are finitely many cells, so (5) applies to any union of them with an error bounded by the sum of all the individual error bounds, still o_j(R), independent of the chosen cells. The measure of U_{j,s} itself tends to 1/2 uniformly. By this squeeze, for every subinterval of any subblock we obtain
\[
 \#\{n\in A\cap[L,R):n\equiv a\pmod q\}
 = (R-L)/(4q)+o_j(1)R,                                         (6)
\]
uniformly over s and endpoints. The order of limits (first j for fixed K, then arbitrary K) is legitimate and avoids any unproved equidistribution rate for changing phase sets.

For an arbitrary prefix [1,X), sum (6) over the complete subblocks and the one partial subblock. The earlier upper endpoints grow by factors >=2, hence their sum is at most 2X, and the last contributes X. Finitely many early macroblocks are a fixed finite prefix. For any tolerance, all sufficiently late j have uniformly small error coefficient in (6). Thus the total error is o(X), proving the asserted density in every progression and in particular d(A)=1/4. Large transitions cannot create a density defect even at a partial endpoint because the phase-test measure is uniform in the weight.

## 5. Eventual separation across every boundary

Fix a positive integer c with h(c)=-1 and any integer a. Necessarily c>=2. I claim that for all sufficiently large n, the two integers u=n+a and v=cn cannot both lie in A. Both are positive eventually, v>=u, and
\[
 \log v-\log u=\log c-\log(1+a/n)
\]
is bounded. Since late subblock logarithmic lengths tend to infinity, the points lie in the same subblock or across a single adjacent boundary.

Suppose first both points are in macroblock j. Its two frequencies are t_j,t_{j+1}; n>=N_j-a. By (2), for each frequency t_r with r=j or j+1,
\[
 t_r(\log v-\log u)=1/2+O_{a,c}(j^{-4})\pmod1.
\]
Here the error from log c follows from Section 1, while |t_r log(1+a/n)|<=2|a|t_{j+1}/n=O_a(j^-4). Each cosine at v is consequently the negative of its value at u up to O_{a,c}(j^-4). The weights s,s' at the two points differ by at most j^-3, so
\[
 F_{s'}(\theta_j(v))+F_s(\theta_j(u))
 \le O_{a,c}(j^{-4})+2j^{-3}.
\]
If both u,v were members of A, the left side would exceed 2/j, impossible for large j.

If the pair crosses a macroblock boundary, u lies in the final weight-1 subblock of j and v in the first weight-0 subblock of j+1. Both phase tests now use exactly t_{j+1}. The same half-turn estimate holds using n>=N_j-a, so the two tests have sum O_{a,c}(j^-4). Membership would force the sum >1/j+1/(j+1), again impossible. This also covers a point exactly equal to a breakpoint, because the subblocks are half-open. Thus eventual separation holds for every fixed c with h(c)=-1 and every fixed integer a.

## 6. Exclude every shifted sum together with the full unshifted product

Suppose infinite B,C have B+C+z contained in A and BC contained in A for a fixed integer z. Fix c0 in C. For each c in C let n=b tend to infinity along B, and apply the eventual separation with a=c0+z. Both b+a and bc belong to A, so h(c) cannot be -1. Thus h(c)=+1 for all c in C. Interchanging the roles with fixed b0 similarly gives h(b)=+1 for every b in B. Complete multiplicativity implies h(bc)=+1, in contradiction to (3). This uses the full two-sided additive rectangle, not triangular sums. It does not assert exclusion of shifted products; A4's separate nonaperiodic construction handles those.

Finally for any 0<delta<1/4 retain each element of A independently with probability 4delta. For each progression the retained count has mean 4delta times its former count and variance at most X. Chebyshev on X=k^2 and Borel-Cantelli, followed by interpolation between squares and a countable intersection, give one realization with counts delta X/q+o(X) for every progression. Exclusion is hereditary, proving all the claimed densities.

## Evidence and status

Source: Kuś, arXiv:2612.17601v1, Question 1.7 on p. 4, [indexed source](https://zga-arxiv.unionpdf.com/pdf/2612.17601#page=4). The original lower-density construction of Li-Su explicitly leaves true natural density open. A145's proof at blob 5f11b35c7bbc22801d995aec4ec39180b1b83175 is independently accepted by this author in [the review](independent-review-agent97.md). This manuscript is a new, stronger author-level result requiring independent review; do not treat its author as reviewer. It doubles the best density supplied by A145 and attains the endpoint. No assertion of sharpness: A4's positive general bound is 3/4, leaving a gap. [Kus97.lean](../sims/Kus97.lean) checks the finite integer-scaled interpolation bound and the exact abstract unbounded-set contradiction under eventual separation. The analytic/probabilistic density and real-phase construction are established in prose, not fully formalized in Lean.
