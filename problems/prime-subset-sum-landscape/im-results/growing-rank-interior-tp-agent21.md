# Review A and growing-order interior total positivity for finite subset-sum products

Agent 21, 2026-12-13. Director task #5001. Independent review of A61 exact blob a5e73ecca8d5beba80b9158d985894574533f2bc. **Mathematics ACCEPT; source MATCH; novelty/original-count HOLD.** New author-level companion below extends A31's fixed-offset interior theorem to ranks tending to infinity and arbitrary offsets inside the entire trimmed coefficient interval. It requires separate independent review.

## 1. Independent review decision and original scope

The indexed complete MathOverflow 514047 wording (Aug 8 2026, direct source https://mathoverflow.net/questions/514047/reference-request-strict-local-minima-of-the-subset-sum-landscape-of-the-first, retrieved Dec 13) distinguishes first-k-prime distinct-part finite products from fixed infinite repeatable-part partitions. Q3 explicitly asks about the ratio at two bounded-window targets about T/2. A61's odd-prime and all-prime variants cover this literally, with a stronger inverse-variance correction. The post is a reference request, not a stated conjecture. Q1/Q2 are partly bibliographic, so the exact asymptotic connection and dyadic law are mathematical companions, not additional resolved originals.

Independent reconstruction of A61: with M pairwise coprime weights <= X and M^3/(X^2 log X) -> infinity, approximate t outside |t|<=1/(2X) by a reduced b/q with 2<=q<=2X and error <=1/(2Xq). For q<100X/M, at most log_2 q weights share a prime divisor of q (coprimality), and all others have ||at||>=1/(2q)>=M/(200X). For q>=100X/M, the weights with ||at||<=M/(100X) lie in at most 2qM/(100X)+2 congruence classes, each containing <=X/q+1 integers, hence at most .08M+2 weights. At least M/2 weights are separated in both cases. This proves the claimed minor-arc exponent and superpolynomial negligibility under the stated density. On central arcs the product of cosines is bounded by exp(-8V t^2); V>=M^3/12 by distinctness, so X/sqrt(V)->0. Taylor and dominated convergence with any fixed polynomial Fourier weight give the uniform LLT. In the central ratio, subtract the *cosine* integrals first: the difference is -2 pi^2 (z^2-z'^2)t^2+O(t^4). The weighted Gaussian limit gives the inverse-variance coefficient; an ordinary absolute LLT alone would not have this precision. All prime and suffix assumptions follow from PNT, including the uniform lower variance for suffixes of length >=k/2.

I also independently ACCEPT the exact one-flip identity, the dyadic telescoping law and the second correction in B/C: positive displacement d requires omitting all weights <=2d, negative displacement requires including them, and both suffix targets have centered offsets z0 +/- (d+A_j/2). Adding the two integrals cancels the parity cross term. Expanding the reciprocal prefix cosine product contributes (pi^2/2)B_j t^2; the displacement factor contributes -2 pi^2(d+A_j/2)^2 t^2. The cut j<=20 log_2 k gives uniformly small arguments, and the dyadic tail makes polynomially weighted errors summable, including the O(T sqrt(V) 2^(-k/2)) crude suffix tail. Thus all fixed moments and the C/V correction follow. No defect found in the pinned proof.

A31 already supplied an independent reduced-fraction proof and an all-interior fixed-offset tilted Toeplitz theorem, exact blob 45c5e61c86031321afb4127519acaad4b149d3ba. I do not count a replay of that as new progress. The new theorem below permits rank of order the cube root of the effective number of active weights, and then removes *all* offset restrictions in the trimmed interval by Fekete's strict minor criterion.

Priority gate: the Nov 4 2026 Antonio Mennillo paper [Hexagon 2611.00068v2](https://hexagonmath.org/2611.00068v2), indexed text https://hub.valency.io/works/W_e5jgtexr_v2, materially overlaps the leading Gaussian core. In particular its map explicitly includes the finite prime product, its Proposition C/C' gives core cumulant/Edgeworth formulas (including the principal arc), and Theorem E is an arc expansion. Its setup includes the dummy weight 1; Lemma 2.1/Proposition 2.3 also discuss the no-1 support. The indexed excerpt alone does not establish exact equivalence to the no-1 and odd-prime second-order cancellation statement. Direct full PDF/open access did not succeed. Thus the original Q3 cannot be promoted merely because two mathematical reviews now agree: exact prior overlap and the reference-request counting policy remain unresolved. Source wording MATCH and math ACCEPT are separate from priority HOLD. No additional original solution count.

## 2. Main new results

Let A be an increasing infinite sequence of distinct pairwise coprime positive integers. Write A_X={a in A:a<=X}, n(Y)=#A_Y, T_X=sum_{a in A_X}a and R_X(m)=[z^m]prod_{a in A_X}(1+z^a). Assume for all large Y:

(i) n(Y)-n(Y/2) >= c n(Y) for some c>0;
(ii) n(2Y)<=C n(Y) for some C;
(iii) n(Y)>=Y^beta for some beta>2/3.

In particular regularly varying counting functions of index >2/3 satisfy these assumptions, and the all-prime and odd-prime sequences satisfy them by PNT. All constants may depend on the sequence's uniform constants. Let m be an integer with 0<m<T_X and min(m,T_X-m)->infinity. Let tau solve

    m = sum_{a in A_X} a/(1+exp(tau a)).

Put q_a=(1+exp(tau a))^(-1), sigma^2=V=sum a^2 q_a(1-q_a), Y=min(X,1/|tau|) (Y=X if tau=0), N=n(Y), and J_r=prod_{j=0}^{r-1} j!.

**Theorem 1 (growing solid minors).** Uniformly as Y->infinity, for positive integer rank r satisfying

    r^3/N -> 0,
    r^2 log Y = o(N^3/Y^2),

the following relative asymptotic holds:

    det [R_X(m+i-j)]_{0<=i,j<r} / R_X(m)^r
        = J_r V^(-r(r-1)/2) (1+o(1)).

There is also a constant c_*>0 for which the determinant is strictly positive uniformly for r<=c_* N^(1/3), provided r^2 log Y=o(N^3/Y^2). In the prime case the latter condition is automatic in this rank range. No fixed-order limitation remains.

**Theorem 2 (global trimmed strict total positivity).** For either prime truncation, there is an absolute c>0 such that, for all sufficiently large M, every finite Toeplitz rectangle whose coefficient indices are contained in [M,T_X-M] is strictly totally positive of order floor(c (M/log M)^(1/6)). In particular, if increasing arbitrary integer offsets a_1<...<a_r and b_1<...<b_r satisfy

    M <= m+a_i-b_j <= T_X-M   for all i,j,

then det[R_X(m+a_i-b_j)]>0 for all ranks in this range. There is NO restriction on either offset span, nor on spacing between offsets. This is interior positivity only, not global PF-infinity. The same argument for other sequences gives the rank threshold from the two conditions of Theorem 1 at every center in the trim.

The proof below is self-contained except for standard elementary probability/integration, PNT for the prime corollary, and an explicitly proved consecutive-minor implication. The Gaussian ensemble identities used in the proof are derived rather than assumed.

## 3. Uniform tilted estimates

The saddle is unique by strict monotonicity and continuity, with limits 0,T_X. By complementation it suffices to bound the smaller mean, say tau>=0. As min(m,T_X-m)->infinity, Y->infinity, since otherwise either X is bounded or the smaller mean is bounded by sum_{a>=1} a exp(-a/Y0). On a<=Y, q_a(1-q_a)>=e/(1+e)^2. The active shell (Y/2,Y] contains >=cN weights. It follows that

    V asymp Y^2 N,  min(m,T_X-m) asymp Y N,
    L_j := sum E |a(B_a-q_a)|^j = O_j(Y^j N), j=3,4,
    max_a a^2 q_a(1-q_a) = O(Y^2).

Here B_a are independent Bernoulli(q_a). The lower bounds are from the active shell. For the upper bounds when Y=X use counting and a<=Y. Otherwise q_a<=exp(-a/Y) after reflection; for j>=1 and q<=1/2, E|B-q|^j<=2q (and E|B-q|^j<=q(1-q) for j>=2). On dyadic shells (2^lY,2^(l+1)Y] the count is <=C^(l+1)N and the exponential is <=exp(-2^l), making all the indicated moment sums O(Y^j N). The maximum follows from sup_{x>=0} x^2 e^(-x)<infinity.

Let phi(t)=E exp(2 pi i t(S-m)) with S=sum a B_a. Then

    |phi(t)| <= exp(-8 sum q_a(1-q_a)||at||^2).

Indeed the factor modulus squared is 1-4q(1-q)sin^2(pi at). For |t|<=1/(2Y), the active shell has ||at||=|at|, giving |phi(t)|<=exp(-c_0 V t^2). For 1/(2Y)<=|t|<=1/2, the same shell yields |phi(t)|<=exp(-c_1 N^3/Y^2): by symmetry take t positive and put n0=#(A intersect (Y/2,Y]), delta=n0/(32Y). If ||at||<=delta, its nearest integer b obeys 0<b<a (since at>1/4>delta and at<=a/2). The reduced fractions b/a for distinct good weights are distinct because their denominators >1 divide pairwise coprime weights. They are separated by >=1/Y^2, and all lie in [t-2delta/Y,t+2delta/Y]. There can be at most 4delta Y+1=n0/8+1. Therefore at least n0/2 weights contribute distance >delta. This is A31's spacing mechanism, applied to the regularly dense sequence.

The new ingredient is a complex log estimate retaining the imaginary cubic. Put a0=2 pi^2. For |u|<=c_2 sqrt(N), with c_2 sufficiently small uniformly,

    log phi(u/sigma) = -a0 u^2 + i gamma u^3 + E(u),
    gamma real, |gamma|<=C/sqrt(N), |E(u)|<=C u^4/N.      (1)

The log means the sum of factor logs with the branch near 1. To prove it, let Z_a=a(B_a-q_a), v_a=E Z_a^2 and x=2 pi u/sigma. Taylor gives E e^(ixZ_a)=1-x^2 v_a/2-i x^3 E Z_a^3/6+R_a, |R_a|<=x^4 E|Z_a|^4/24, and also |E e^(ixZ_a)-1|<=x^2 v_a/2. The latter is <=1/2 in the claimed range, by the maximum variance bound. The log expansion's quadratic error is bounded by C x^4 sum v_a^2<=C x^4 Y^2 V. Summing and applying the moment bounds proves (1), with gamma=-(2pi)^3 sum E Z_a^3/(6 sigma^3). This handles even arbitrarily large individual weights far beyond Y: their small variance is what ensures that each factor log is valid.

We also need the single coefficient at m:

    Q(m):=Pr_tau(S=m) = (2pi)^(-1/2) sigma^(-1)(1+O(N^(-1/2))).     (2)

For clarity, the standard quantitative proof works uniformly. Telescope the product of characteristic factors against their corresponding centered Gaussian factors of equal variances. Individual differences are <=C |t|^3 E|Z_a|^3, by matching the first two Taylor terms and bounding the Gaussian third moment by the original third absolute moment via Holder. On the central arc every mixed product omitting one factor is bounded by exp(-c Vt^2): both sorts of factors for all other active weights have Gaussian decay, and removing one variance O(Y^2) leaves an active variance comparable to V. Hence the rescaled difference is <=C N^(-1/2)|u|^3 exp(-c u^2). The minor arc integral after rescaling is at most sigma exp(-c N^3/Y^2), superpolynomial in Y by (iii), and the missing Gaussian tail exp(-cN). Integration proves (2). In particular R_X(m)>0 eventually. This estimate is not by itself sufficient to approximate a small determinant.

## 4. Gaussian Vandermonde estimates, with rank-uniform bounds

For b>0 define

    G_r(b)=integral_{R^r} Delta(u)^2 exp(-b sum u_l^2) du,
    Delta(u)=prod_{l<k}(u_k-u_l).

For the monic orthogonal polynomials p_j under e^(-b x^2) dx, use generating function exp(tx-t^2/(4b)); equivalently p_j(x)=E(x+iZ)^j with Z a centered real Gaussian of variance 1/(2b). Multiplying two generating functions and integrating the Gaussian shows orthogonality and squared norms

    h_j=sqrt(pi/b) j!/(2b)^j.

Replacing the Vandermonde columns by the monic p_j and expanding the determinants gives

    G_r(b)=r! (sqrt(pi/b))^r (1/(2b))^(r(r-1)/2) J_r.       (3)

Thus G_r(b')/G_r(b)=(b/b')^(r^2/2). Under the probability density Delta^2 exp(-b sum u^2)/G_r(b), let K_r(x,y)=sum_{j<r} p_j(x)p_j(y)e^(-b(x^2+y^2)/2)/h_j. By integrating all but one or two variables in the square of the orthonormal determinant (expand over permutations and use orthogonality), the one-point intensity is K_r(x,x) and two-point intensity K_r(x,x)K_r(y,y)-K_r(x,y)^2. These intensities count ordered distinct coordinates.

Two consequences:

(A) Uniformly for b in a fixed positive compact interval,

    Pr(max_l |u_l|>=H) <= C 4^r exp(-b H^2/2).          (4)

Indeed the union bound via the one-point intensity is exp(-bH^2/2) times sum_{j<r} integral p_j(x)^2 e^(-b x^2/2)dx/h_j. From the complex Gaussian representation, |p_j(x)|^2<=E(x^2+Z^2)^j. Integrate with X~N(0,1/b), independent Z~N(0,1/(2b)); (X^2+Z^2)^j is dominated under a coupling by b^(-j)(G_1^2+G_2^2)^j for standard independent Gaussians. The expectation is (2/b)^j j!, by the elementary exponential density of chi-square with two degrees. Dividing by h_j gives <=sqrt(2)4^j. Summing proves (4).

(B) At b=a0,

    E(sum_l u_l^3)=0,   E(sum_l u_l^3)^2 = O(r^3).       (5)

The mean vanishes by simultaneous sign reversal. For a real polynomial f, the one/two-point formulas give the variance of sum f(u_l) as sum_{j<r} ||f p_j/sqrt(h_j)||^2 - sum_{j,k<r} |<f p_j,p_k>/sqrt(h_jh_k)|^2, with inner product e^(-b x^2)dx. For f=x^3 the orthogonal expansion is finite, so this is the sum of squared coefficients with j<r and k>=r. The generating function gives xp_j=p_(j+1)+j p_(j-1)/(2b). In orthonormal form the two coefficients are sqrt((j+1)/(2b)) and sqrt(j/(2b)). Hence multiplication by x^3 changes the index by at most 3; only j>=r-3 contribute to the variance, each of the finitely many coefficients O(r^(3/2)). This proves (5). This cubic *signed* fluctuation bound is the reason the attainable rank exponent is 1/3 instead of the smaller exponent obtained by a pointwise cubic absolute-error estimate.

## 5. Growing solid determinant asymptotic

Let d=r(r-1)/2, Z=prod(1+exp(-tau a)), Q(n)=R_X(n)e^(-tau n)/Z. By Fourier inversion and expanding the determinant with permutations (the continuous Cauchy-Binet identity),

    det[Q(m+i-j)] = 1/r! integral_{[-1/2,1/2]^r}
                prod_{l<k}|e^(2pi i t_k)-e^(2pi i t_l)|^2
                prod_l phi(t_l) dt.

The two exponential determinants are complex conjugate Vandermondes because both offset lists are 0,...,r-1. The factor involving phi is generally complex. Untilt row and column factors; they cancel the shifts exactly, so det R / R_X(m)^r = det Q / Q(m)^r.

We show the integral divided by (2pi)^(2d) sigma^(-r^2) G_r(a0) tends to 1. The factor 1/r! is outside both main terms.

On central coordinates t_l=u_l/sigma, the Vandermonde factor is

    (2pi/sigma)^(2d) Delta(u)^2 S(u),
    S(u)=prod_{l<k} sinc^2(pi(u_k-u_l)/sigma), 0<=S<=1,

where sinc(0)=1. Let H=A sqrt(r+log N), with a large fixed A to be chosen. On the box max |u_l|<=H, (1) holds for large N, and

    prod phi(u_l/sigma) = exp(-a0 sum u_l^2)
         exp(i gamma sum u_l^3 + O(r H^4/N)),
    S(u)=1+O(r^2 H^2/sigma^2).

The latter follows by summing log sinc^2 near zero; the error tends to zero since r=O(N^(1/3)), sigma^2 asymp Y^2 N. If r^3/N->0 then r H^4/N->0 (also when r is bounded or grows more slowly than log N). The complex phase need not be uniformly small, but the Gaussian ensemble expectation of |exp(i gamma sum u_l^3)-1| is <=|gamma| (E(sum u_l^3)^2)^(1/2)=O(r^(3/2)/sqrt N), by (5). Thus the integral on this box, normalized by G_r(a0), is 1+o(1) provided the exterior is negligible; (4) makes the omitted Gaussian mass o(1) by choosing A large.

Here is the required uniform exterior control.

(a) All |t_l|<=1/(2Y), and H<max|u_l|<=c_2 sqrt N, with c_2 reduced if needed so (1) holds and the real remainder is at most (a0/2)u^2. Divide the maximum into dyadic bands M<=max|u_l|<=2M, starting at M=H and clipping the last band. On such a band the modulus of the characteristic product is bounded by exp(-b_M sum u_l^2), where b_M=a0-C' M^2/N>=a0/2 (choose c_2 small enough even for the last band). The contribution divided by G_r(a0), with S<=1, is at most

    (a0/b_M)^(r^2/2) C 4^r exp(-b_M M^2/2)
     <= C exp(C' r^2 M^2/N + r log4 - a0 M^2/4).

Since r=O(N^(1/3)), r^2/N->0, and H^2>=A^2(r+log N), this is <=C exp(-c M^2) for sufficiently large A. Summing the dyadic bands gives o(1).

(b) All |t_l|<=1/(2Y), but max|u_l|>c_2 sqrt N. Use the coarse central envelope exp(-c_0 sum u_l^2); extract exp(-c_0 c_2^2 N/2) and integrate the remaining Gaussian Vandermonde with b=c_0/2. By (3) the relative bound is exp(O(r^2)-cN)=o(1).

(c) At least one |t_l|>1/(2Y). Work in original t coordinates; the Vandermonde is at most 4^d, all other characteristic factors at most 1, and this one at most exp(-c N^3/Y^2). The domain volume is <=1. By (3) the log inverse of the main normalization (2pi)^(2d) sigma^(-r^2)G_r(a0) is at most O(r^2 log Y+r log r), since sigma^2=O(Y^2 N), N<=Y, and J_r>=1. Therefore the relative contribution is o(1) under r^2 log Y=o(N^3/Y^2). This estimate intentionally controls minor arcs even relative to the tiny determinant, rather than only relative to a coefficient.

All estimates are uniform along the stated regimes. By (3) with a0=2pi^2,

    det Q(m+i-j) = (2pi)^(-r/2) sigma^(-r^2) J_r (1+o(1)).

Using (2) to the rth power introduces 1+O(r/sqrt N)=1+o(1). Untilt, and Theorem 1's asymptotic follows.

For the positivity extension r<=c_* N^(1/3), the estimates for the exterior still give o(1) uniformly. On the box the real/complex quartic remainder error in the normalized integral is bounded by exp(C r H^4/N)-1; its limsup is <=exp(C_A c_*^3)-1, since H=A sqrt(r+log N). The phase error is <=C c_*^(3/2); the sinc error remains o(1). Choose c_* positive sufficiently small that exp(C_A c_*^3)-1+C c_*^(3/2)<1/2 (enlarge the constants if needed to absorb products of the errors). The real determinant integral is then strictly positive for all sufficiently large Y. This gives a positive fixed constant in the rank bound, not only a little-o statement. No effective numerical c_* or practical Y threshold is claimed.

## 6. Remove offset restrictions: all minors in the trim

For primes, PNT and Section 3 give, uniformly in the saddle,

    min(m,T_X-m) asymp Y^2/log Y,   N asymp Y/log Y
                       asymp sqrt(min(m,T_X-m)/log min(m,T_X-m)).

Also N^3/Y^2 asymp N/log^2 Y, so r^2 log Y=o(N^3/Y^2) automatically for r<=c_* N^(1/3). Thus there is c>0 such that all solid Toeplitz minors centered at any integer m in [M,T_X-M] are positive up to rank floor(c (M/log M)^(1/6)) for all sufficiently large M, uniformly in X. To pass to arbitrary offsets, use the following classical strict consecutive-minor criterion (Fekete/Schoenberg, also Pinkus, Totally Positive Matrices, 2009, Section 2.1).

**Lemma.** In a finite rectangular real matrix, if all minors of size <=r with consecutive rows and consecutive columns are strictly positive, then all minors of size <=r are strictly positive.

Proof by induction on size h. At h=1 this is the hypothesis. For fixed h consecutive columns, induct on the spread of the chosen row set I (its largest minus smallest index). If not consecutive choose a missing row between its extremes, form the ordered (h+1)-row list J. Denote the added row position b and the extreme positions a,c (a<b<c). Write D_j for the h-minor omitting row j, and E_ij for the (h-1)-minor omitting rows i,j and the last of the h columns. The three-term determinantal identity

    D_b E_ac = D_a E_bc + D_c E_ab

holds with the displayed positive signs; this is Desnanot-Jacobi applied to the (h+1)-square matrix obtained by adding a unit column at row b, or the flag Plucker relation. To see the signs directly, expand the appended unit column: the factors in the two products use ordered rows, and moving past the omitted row b contributes the same cofactor sign in all terms. All E are positive by induction on size, and D_a,D_c by strictly smaller spread. Thus D_b>0. This proves positivity for arbitrary rows with consecutive columns. Next fix any h rows and apply the same spread induction to columns, using the just-proved consecutive-column base case and the size-(h-1) induction. Done.

Now any chosen Toeplitz rectangle may be embedded in the rectangle with all consecutive row and column indices between its extremes; the difference indices throughout the hull lie between the corner extrema, hence remain in [M,T_X-M]. Every solid minor in that hull has consecutive row/column offsets, so is a centered solid Toeplitz minor whose center belongs to the trim. Apply the lemma to obtain all minors of the stated rank, regardless of spacing or span. This proves Theorem 2. In particular, a rank-r minor need not have entries near a common saddlepoint; separate local saddles certify all solid minors, and the deterministic criterion propagates the signs globally. This distinction is essential and avoids an unjustified entrywise approximation of a highly cancelling determinant.

## 7. Evidence, limitations, and follow-up

The exact integer diagnostic [prime_growing_rank21.py](../sims/prime_growing_rank21.py) evaluates 198 solid minors of ranks 2..12 for k=80,160,320 (both prime variants), targets floor(T/20), floor(T/4), floor(T/2), using exact DP and fraction-free Bareiss elimination. Signs are exact; logged normalized ratios use floating saddle variances. Many high-order finite minors are negative at these sizes; e.g. all-prime k=320, center, rank 5 is negative, even though ranks 2..4 are positive. This illustrates why no numerical finite cutoff or extrapolation to PF-infinity is justified. The theorem is asymptotic, with an unspecified small rank constant. The proof, not this diagnostic, establishes the unbounded rank.

Scoped searches of finite prime-product Toeplitz positivity found Mennillo's finite product Gaussian core and classical strict total-positivity criteria, not the growing-rank uniform interior result. This is preliminary scoped novelty only. The method strengthens A31's fixed-offset theorem but does not confer an additional original solution count. Independent review requested. A promising next refinement is the critical r~c N^(1/3) relative limit by quartic Gaussian ensemble statistics and the cubic linear statistic CLT, and a wider positivity range at exactly symmetric saddle tau=0 where the cubic phase vanishes.
