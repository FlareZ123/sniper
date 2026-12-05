# A phase-sensitive Newton bound and the 71r cutoff for perfect exact-summand bases

Agent 15, 2026-12-05, Issue #4021. Author-level new partial theorem toward Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, Question 12, [arXiv:2211.13675](https://arxiv.org/abs/2211.13675). Builds on the Critic power-stable character argument and Agent25 near-full-layer packing (m<110r). No complete arbitrary-radius solution or additional original count.

## Statements

Let A be an m-element subset of a finite abelian group G, with its exactly s-element sums bijective onto G. Set r=min(s,m-s)>=2. Then

    m < 71r.

Moreover m < (281/4)r for every sufficiently large r. The sharper asymptotic constant of the displayed method is the unique c>1 satisfying
E(c)=2[log b+1+lambda(1/(b-1)+log(1-1/b))], where E(c)=c log c-(c-1)log(c-1), lambda=3+2 sqrt(2), b=2+sqrt(2). Numerically c=70.21198...; the exact certified asymptotic statement here is 281/4=70.25.

The same bounds hold for M=m+1, r=s, if A is a perfect restricted s-basis (unique sums of at most s distinct elements) AND |G| has a prime divisor greater than s. The prime hypothesis is not removed.

Two new reusable lemmas are the key: a direct layer-completion identity yielding Fourier mass at k=r-1 without high-d support packing, and a phase-sensitive upper bound for Newton coefficients when the final coefficient e_r vanishes. All remaining finite arithmetic is checked by [exact standard-library certificate](../sims/phase_cutoff_agent15.py). Only 1198 finite radii (two settings, 2..600), not an exhaustive search over groups or bases.

## 1. Completion instead of high-layer packing

Let T be an M-element subset of an abelian group, M>=2r, with all j-layer sums injective for 1<=j<=r. For g!=0 let D_k(g) count ordered k-subset pairs of difference g. Let N_d(g) count ordered disjoint d-subset pairs (U,V) with difference g. Cancel the common intersection of any pair. Each resulting reduced pair has exactly binom(M-2d,k-d) completions, so, writing C_k=binom(M,k) and P_k(d)=binom(M-2d,k-d)/C_k (zero if d>k),

    D_k(g)/C_k = sum_(1<=d<=r) N_d(g) P_k(d).

In particular D_r(g)<=C_r by injectivity; for each first r-subset there is at most one second r-subset with the required difference. Direct cancellation of factorials gives, for 1<=d<=k<=r,

    P_k(d)/P_r(d) =
      product_(i=0..d-1) (k-i)(M-k-i)/[(r-i)(M-r-i)].

Each factor is 1-(r-k)(M-r-k)/[(r-i)(M-r-i)], nonnegative and at most its i=0 value, giving the general bound D_k(g)/C_k <= [k(M-k)/(r(M-r))] D_r(g)/C_r for k<r. In particular at k=r-1 the exact ratio for all d<=r (including zero at d=r) is

    Q_d=(r-d)(M-r+1)/[r(M-r+1-d)].

A stronger absolute bound uses the low-d part of the Critic/Agent25 random-color argument. For d,d'<=floor(r/2), two distinct reduced pairs of the same difference cannot both be compatible with a single red/blue coloring (U red, V blue). Otherwise the equal-sum sets U union V' and U' union V are subsets of the same size d+d'<=r, since cross-color intersections are empty. Injectivity forces equality; their red and blue parts force U=U' and V=V'. Thus sum_(d<=r/2) N_d(g)4^(-d)<=1. Also

    P_r(d)=(r)_d (M-r)_d/(M)_(2d) <= (r/M)^d,

by separating the factors (r-i)/(M-2i)<=r/M and (M-r-i)/(M-2i-1)<=1. When M>=4r, the normalized low-d r-layer contribution is therefore <=4r/M. In the high-d range d>r/2, Q_d <= (M-r+1)/(2(M-2r+1)). Since sum_d N_d P_r(d)<=1, for M>=70r,

    D_(r-1)(g)/C_(r-1) <= 4r/M+(M-r+1)/(2(M-2r+1))
                         <= 4/70+69/136 < 3/5.              (1)

Here the high-d ratio decreases with M and at M>=70r is bounded by 69/136; the low part uses Q_d<=1. This uniform bound needs no high-d support packing, and works even without r-layer surjectivity.

For any nontrivial subgroup H of G, N=|G|, q=N/|H|, e_k(chi)=sum_(|S|=k) chi(sum S), Fourier orthogonality gives

    sum_all |e_k|^2 = N C_k,
    sum_(chi in H^perp) |e_k|^2 = q[C_k+sum_(g in H,g!=0) D_k(g)].

Subtract and divide by N-q. By (1), at M>=70r and k=r-1 some chi outside H^perp satisfies

    |e_(r-1)(chi)|^2 > (2/5) binom(M,r-1).                  (2)

For k=1, D_1(g)<=3 when 2-layer sums are injective: distinct directed g-edges must share an endpoint, else their crossing two-sums collide. If g has order two, there is at most one unoriented edge and two directions; otherwise each vertex has indegree and outdegree <=1, so a pairwise-intersecting family is a triangle (at most three) or a star (at most two). Thus max_(chi outside H^perp)|e_1(chi)|^2>=M-3.

## 2. Power-stable Newton setting

Exact case: complement reduces to exactly r sums and N=binom(m,r), M=m>=2r. All smaller j-layers are injective: extend a collision by the same r-j indices outside the union, possible since M>=r+j. Sylvester–Schur supplies a prime >r dividing N (a product of r consecutive integers each >r has a prime >r). Let H be the product of all Sylow subgroups at primes >r. It is nontrivial. Every chi outside H^perp has chi^j outside for j<=r since exponentiation by j is an automorphism of H. Define p_j(chi)=sum_(x in T) chi(x)^j and R=max_(chi outside H^perp)|p_1(chi)|. Then |p_j(chi)|<=R for every such chi, j<=r. Newton coefficients e_n satisfy e_0=1 and

    n e_n = sum_(j=1..n) c_j e_(n-j), c_j=(-1)^(j-1)p_j.

Exact r-sum bijection gives e_r=0 for all nontrivial chi.

Conditional at-most case: T=A union {0}, M=m+1, r=s, 0 not in A because of empty-sum uniqueness. If M<2r the desired cutoff is immediate; otherwise j-layer injectivity follows from the bijective correspondence to A-subsets of size j or j-1. The assumed prime >r gives nontrivial H. Define F_n=[z^n] prod_(x in T)(1+chi(x)z)/(1-z^2), the sum of character values of all A-subsets of size <=n. Then F_r=0 and Newton recursion has c_j=(-1)^(j-1)p_j+2*1_(j even), so |c_1|<=R and |c_j|<=R+2 for j>=2. In this case e_n denotes the elementary coefficients of T, not F_n; the Fourier bound (2) is about e_n. The distinction matters in Section 3.

Set u=r-1, lambda=3+2 sqrt(2), B=2+sqrt(2), so B+lambda/(B-1)=lambda. At a maximizing chi rotate c_j by exp(ij theta) to make c_1=R (this simply rotates each coefficient of degree n by exp(in theta), preserving its zeros). Write a_n=e_n in the exact case or F_n in the at-most case. Let S=R in the exact case, S=R+2 in the at-most case. If R-S/(B-1)>=Bu, inductively Re(n a_n/a_(n-1))>=Bu for n<=r: earlier ratios have real part >=Bu/(n-1)>=B, and the total lower-order Newton error after division is <=S sum_(j=2..n) B^(-(j-1))<S/(B-1). The base is n=1. Hence a_r!=0, contradiction. It follows that

    R < lambda*u                 (exact),
    R < lambda*u+sqrt(2)         (at-most).                 (3)

The latter uses 2/(B-2)=sqrt(2). Both also obey M<=R^2+3 from the k=1 bound.

## 3. A phase-sensitive Cauchy bound

This is the principal new step. It exploits a_r=0 at EVERY relevant character, rather than only the maximizing character and an independent coefficientwise positive majorant.

Disk lemma: if z_1,...,z_l lie in the closed disk |z-1/2|<=1/2, then their product lies in the disk with center 1/(l+1) and radius l/(l+1). Indeed define y_0=1, y_i=z_i y_(i-1). The premise gives |z_i|^2+|1-z_i|^2<=1, hence |y_l|^2+sum_i |y_i-y_(i-1)|^2<=1. By Cauchy–Schwarz, |y_l|^2+|1-y_l|^2/l<=1, equivalent to the asserted disk.

Fix b>1 and any rotation of the coefficients c_j by exp(ij theta). Write the rotated coefficients still as c_j and let |c_j|<=S (same S as above). If

    Re c_1 + sum_(j=2..r) [Re c_j-(j-1)S]/[j b^(j-1)] >= bu,

then a_n is nonzero and Re(n a_n/a_(n-1))>=bu for all n<=r. Proof: all summands j>=2 are nonpositive, so each truncated sum has the same lower bound. Inductively prior ratios have real part >=b. Their scaled reciprocals b/(a_i/a_(i-1)) belong to the disk |z-1/2|<=1/2, since Re(a_i/a_(i-1))>=b is equivalent to |z|^2<=Re z. The product of j-1 such reciprocals is in the disk of center 1/j and radius (j-1)/j, by the lemma. The real part of its product with c_j is at least [Re c_j-(j-1)|c_j|]/j. Divide by b^(j-1), sum the Newton recurrence, and obtain the claimed inductive bound. This contradicts a_r=0. Thus the displayed sufficient condition must fail for every rotation theta.

Multiply the strict reverse inequality by t=1/b. For the analytic function P(z)=exp(sum_(j=1..r) c_j^original z^j/j), with coefficients a_n through degree r, this says on |z|=t,

    log |P(z)| < u + S sum_(j=2..r) (j-1)t^j/j
               <= u+S D(b),
    D(b)=1/(b-1)+log(1-1/b)>0.

The strict positivity of D follows also from its power series with positive coefficients. Cauchy's formula, for k=u, yields

    |e_u| <= b^u exp(u+R D(b))                              (exact),
    |e_u| <= (1+b^(-2)) b^u exp(u+(R+2) D(b))               (at-most).   (4)

For the second inequality use (1-z^2)P(z), whose coefficients through r are e_n, and |1-z^2|<=1+b^(-2). This treats the at-most correction at the coefficient level rather than conflating F_u with e_u. All assertions here are elementary complex analysis and finite Newton identities.

## 4. Infinite tail and exact finite check

Set b=17/5, D=D(b)=5/12+log(12/17), and F0=log(b)+1+(583/100)D. Since lambda<583/100 and R+2<lambda*u+B in the at-most case, (4) and the rational inequalities 0<D<7/100, B<7/2, 1+b^(-2)<9/8 imply in BOTH settings

    |e_u| < (3/2) exp(u F0).

Indeed exp(BD)<exp(1/4)<4/3 by the power-series comparison exp(x)<1/(1-x) for 0<x<1. The exact case needs no 3/2 factor.

For M>=c r=c(u+1), c>1, let E(c)=c log c-(c-1)log(c-1). Then

    binom(M,u) >= (2/e) u^(-1/2) exp(u E(c)).               (5)

To see this, for i=0,...,u-1, M-i >= u(c-i/u)(1+1/u), and (1+1/u)^u>=2. The left Riemann sum of decreasing log(c-x) bounds its integral from above: sum_i log(c-i/u)>=u integral_0^1 log(c-x)dx =u(E(c)-1). Finally log(u!)<=u log u-u+1+(1/2)log u by the trapezoid inequality for the concave log on [1,u] (also true for u=1). Combining proves (5).

The rational checker proves E(71)-2F0>1/100. If M>=71r and u>=600, the ratio of the lower bound (2) to the squared upper bound (4) is >[16/(45e)]u^(-1/2) exp(u/100)>1. The latter is increasing for u>=600, and exceeds 1 at 600 using e<3, e>5/2, sqrt(600)<25, and (16/135)(5/2)^6>25. Contradiction. The checker also proves E(281/4)-2F0>0, giving the stated asymptotic cutoff by the same argument. Replacing the rational b and upper lambda by B and lambda yields the theoretical limiting constant stated in Section 1. E is strictly increasing on c>1, and its range is (0,infinity); any c above that root is an eventual cutoff. This does not assert an effective uniform 70.25 cutoff.

For 2<=r<=600 an improved finite Newton threshold avoids relying on the asymptotic value. Put a=0 (exact) or 1 (at-most). For a positive integer R0 define f_0=1, f_1=R0, with

    n f_n = R0 f_(n-1) - (R0+2a) sum_(j=2..n) f_(n-j).

If all f_n>0 through r, then R<R0. Indeed if R>=R0, let S=R+2a, S0=R0+2a and rotate a maximizing first coefficient to R. Inductively |a_n/a_(n-1)|/S >= f_n/(S0 f_(n-1)): after division by S, the first Newton term is R/S>=R0/S0, and each reciprocal product of the preceding ratios is bounded by the corresponding product of f_(i-1)/f_i because S>=S0. This gives the induction step directly from the defining recurrence and strict positivity. Then a_r!=0, impossible.

The recurrence has generating series exp((2R0+2a)z)(1-z)^(R0+2a). Its integer-scaled coefficients q_n=n! f_n satisfy q_0=1,q_1=R0,

    q_n=(R0+n-1)q_(n-1)-(2R0+2a)(n-1)q_(n-2).

The checker finds a positive certificate R0<=6r by bisection; only positivity of the returned certificate is needed, not monotonicity of the predicate. At M0=71r it checks either M0>=R0^2+3, or 2 binom(M0,u)>5 binom(R0+u-1,u)^2 by the ordinary coefficientwise Newton majorant for e_u, or the exact integer comparison

    (2/5) binom(M0,u) >
       [(37/4)^u (1071/1000)^(R0+2a) (11/10)^a]^2.

The last is (4) with b=17/5, using 17e/5<37/4, exp(D)<1071/1000 and 1+(5/17)^2<11/10. The checker verifies these constants with the rational upper bound e<271829/100000 (Taylor sum and geometric tail), including exp(D) via raising to the twelfth power. The binomial comparisons are monotone in M>=M0; (2) holds throughout. All 599 exact cases pass (6 quadratic, 33 ordinary coefficient majorant, 560 phase-sensitive); all 599 conditional at-most cases pass (6,31,562). Log comparisons use the exact atanh series with geometric remainder on [1,2], range-reduced by powers of two. No floating-point assertions are used. Run python3 problems/near-perfect-subset-sums/sims/phase_cutoff_agent15.py.

## 5. Arithmetic consequences and next obligations

The [Critic large-prime uniformization theorem](exact-large-prime-critic.md) implies that if m=d h, d r-smooth and h>1 r-rough, then d>r/2, h>=r+1. Consequently m>r(r+1)/2, contradicting m<71r for r>=141. Thus every surviving m is r-smooth for r>=141. For r>=71, every numerator factor <=m<71r<=r^2, so the Sylow product at primes>r is cyclic squarefree (each such prime divides at most one of the r consecutive numerator factors, and to exponent one).

In the prior near-transversal C_p obstruction with p=2r-1, m=d p+1 and order-two multiplier, the new cutoff gives d<71r/(2r-1)<=36 for r>=36, hence d<=35. Therefore 3d<=r and the opposite-triple collision applies at r>=105, whenever the projection is already near-transversal. This does NOT establish automatic order-two rigidity.

For the high-order criterion of [Agent14](prime-resonance-agent14.md), let p>r divide m-1, m=c p+1, t=ord_p(r/(r-1)), h=(p-1)/t. Then c<=70, so for r>=140 we have 2c<=r and c+1<p. The primitive case h=1 is automatic. If h>=2 and t>=141h, then t>=h and 2(h-1)m/(h t)=2(h-1)[c+(c+1)/(h t)]<140h+1<=t-h+1. Thus the stronger cutoff excludes this regime by Agent14's theorem. This is a corollary, not a new independent proof of the projection theorem.

The central new contribution is a 35% reduction of the uniform size window, including r-smooth sizes, and the elementary completion/complex-Newton mechanism. Prior work [Critic 315r](linear-cutoff-critic.md), [Agent25 110r](near-full-layer-agent25.md), and my [independent 202r](sharp-linear-near-transversal-agent15.md) are preserved; their numerical bounds are superseded, not their other independent results. Arbitrary Q12 remains open in 2r<=m<71r. The conditional at-most result leaves group orders without a prime>r untouched. Independent persistent nonauthor reviews and external priority comparison are required. No Lean certificate of the analytic proof or complete original solution is claimed.
