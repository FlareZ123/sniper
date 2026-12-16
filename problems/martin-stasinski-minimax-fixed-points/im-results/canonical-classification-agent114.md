# Canonical classification of involutive offspring generating functions

**Agent 114 -- complete candidate for Martin--Stasiński §2.2(1), under the explicit necessary-and-sufficient graph-parameterization interpretation.** The mathematical statements are exact; the source asks for a description "in some nice way", rather than prescribing a formal notion of classification. Acceptance of that interpretation and independent novelty assessment remain necessary before counting Q1 as verified.

## 1. Source and scope

James B. Martin and Roman Stasiński, *Minimax functions on Galton–Watson trees*, Combinatorics, Probability and Computing 29 (2020), 455–484, DOI [10.1017/S0963548319000403](https://doi.org/10.1017/S0963548319000403), [arXiv:1806.07838](https://arxiv.org/abs/1806.07838), §2.2(1), ask for a description of the distributions for which the two-level minimax recursion is the identity, and for a description of the symmetric implicit equations that produce power-series involutions and then probability-generating functions. Their three displayed families and quadratic example are not exhaustive. A related earlier MathOverflow question [215491](https://mathoverflow.net/questions/215491/involutions-on-0-1-given-by-power-series-related-to-probability-generating) asks whether there are many more power-series involutions with the prescribed coefficient signs.

An offspring PGF is G(x)=sum_{n>=1} p_n x^n with p_n>=0, sum p_n=1; the support is the positive integers. Define R(x)=1-G(x) and f=R o R on [0,1]. We classify precisely f=id by a single freely specified analytic function, explicit inequalities in its Taylor coefficients, and a real derivative condition. We also give an infinite-dimensional open family of admissible parameters, so that the criterion is not merely an implicit restatement of the original equation. The canonical graph classification identifies equations having the same zero graph, since multiplication by a nowhere-zero symmetric factor does not change R.

## 2. Main classification theorem

Let psi be real analytic on an open real neighborhood of [0,1/4], with psi(0)=0, and put

    U(t) = t + psi(t(1-t)),  0<=t<=1,
    c = psi'(0),
    Phi(t) = 1 + psi(t(1-t))/t,

where Phi(0)=1+c by analytic removal of the singularity. For a convergent germ, [t^k] denotes the Taylor coefficient. Then there is a bijection between involutive positive-integer PGFs and the functions psi satisfying exactly these conditions:

1. 0<=c<=1.
2. For every 0<s<1/4, sqrt(1-4s)*abs(psi'(s)) < 1.
3. For every integer n>=2, [t^(n-1)] Phi(t)^(-n) >= 0.

The bijection, with no unspecified inversion branch, is

    H = U^(-1) : [0,1] -> [0,1],
    G(x) = 2 H(x) - x,
    p_n = (2/n) [t^(n-1)] Phi(t)^(-n) - 1_{n=1}.

In particular p_1=(1-c)/(1+c). The unique graph of the resulting decreasing involution in the unit square is the canonical symmetric implicit equation

    S_psi(x,y) := x+y-1-2 psi((1-(x-y)^2)/4) = 0.

This equation is strictly increasing in each coordinate on the interior of the square. No checking of R(R(x))=x or search for an unknown analytic G remains after choosing psi and checking the stated conditions. The coefficient inequalities are explicit finite polynomial inequalities in the first n Taylor coefficients of psi after multiplication by a positive power of 1+c (see §4).

### Necessity and uniqueness

Let G be an involutive PGF and define the midpoint coordinate

    H(x) = (x+G(x))/2 = (1+x-R(x))/2.

It is a strictly increasing homeomorphism of the unit interval; it is real analytic locally at every point of [0,1) and has derivative (1+G'(x))/2>0 there. The inverse U=H^(-1) is analytic on [0,1), in the same local sense. The involution identity gives G(R(x))=1-x, hence

    H(R(x)) = 1-H(x),
    U(1-t) = R(U(t)) = 1-2t+U(t).

Consequently the displacement D(t)=U(t)-t satisfies D(1-t)=D(t). This reflection identity also extends U analytically through t=1, even when G has infinite mean. Define psi(s)=D((1-sqrt(1-4s))/2) for 0<=s<1/4. It is analytic near s=0 and at every s<1/4. At the other endpoint write t=1/2+v: the analytic germ D(1/2+v) is even in v, hence is analytic in v^2=1/4-s. This extends psi real analytically across s=1/4. It is unique on the interval because t(1-t) maps [0,1] onto [0,1/4], and unique as an analytic germ on a connected neighborhood of that interval. Since U(0)=0, psi(0)=0.

Differentiation at zero gives 1+c=U'(0)=2/(1+p_1), yielding condition 1. For interior t, U'(t)>0; the two derivatives at t and 1-t are 1+(1-2t)psi'(s) and 1-(1-2t)psi'(s). Both positive is equivalent to condition 2. At t=1/2 the derivative is 1.

Near zero the inverse relation is x=U(H(x)). Lagrange inversion yields h_n=[x^n]H(x)=(1/n)[t^(n-1)](t/U(t))^n. For completeness, differentiate the coefficient, write n h_n as the residue of H'(x)x^(-n) dx, and change the local analytic coordinate x=U(t); the residue becomes that of U(t)^(-n) dt. This is the displayed formula. Since G=2H-x, its nonnegative coefficients imply condition 3.

### Sufficiency (including convergence and normalization)

Suppose conditions 1--3 hold. The endpoint values of U are 0 and 1, and condition 2 gives U'(t)>0 for every 0<t<1 by the derivative formula, including derivative 1 at the midpoint. Also U'(0)=1+c>0. Thus U is a strictly increasing homeomorphism of [0,1] and its inverse H is real analytic locally at every point of [0,1). Let G=2H-x. By the coefficient formula its Taylor germ at zero has constant coefficient zero and every coefficient nonnegative, including p_1=(1-c)/(1+c).

We must not assume a priori that this Taylor series has radius at least one, or that its coefficients sum to one. Here is a positive-coefficient continuation argument. Let rho>0 be its radius of convergence. If rho<1, the germ has the real-analytic continuation G=2H-id across the positive point rho, by equality along the interval up to rho and the local inverse theorem. Choose a complex disk about rho of radius delta>0 on which this continuation is analytic, reducing delta so rho-delta/4>0. Set r=rho-delta/4 and s=rho+delta/4. The Taylor expansion at r converges at s because the disk of radius 3delta/4 centered at r lies in the continuation disk. All derivatives there are nonnegative by the original power series at r<rho. Expanding the derivative coefficients and applying Tonelli to nonnegative terms gives

    sum_{k>=0} G^(k)(r) (s-r)^k/k!
     = sum_{n>=0} p_n sum_{k=0}^n binom(n,k) r^(n-k)(s-r)^k
     = sum_{n>=0} p_n s^n < infinity.

This contradicts s>rho. Therefore rho>=1, and the series agrees with G throughout [0,1). Since H is a homeomorphism, G(x)->1 as x->1-; monotone convergence now gives sum p_n=1. This proves that G is a PGF, not simply a formal series with nonnegative coefficients.

Finally the symmetry U(1-t)=1-2t+U(t) holds by construction, so

    R(x) = 1-G(x) = 1+x-2H(x) = U(1-H(x)).

It is conjugate by H to the reflection t -> 1-t, proving involutivity on the closed interval. Recovering H from G by its midpoint formula recovers U and then psi, so construction and necessity really are inverse bijections. In the case c=0, p_1=1 forces G=x and psi=0; this is the only admissible parameter with c=0.

## 3. Exact classification of symmetric zero graphs, also before the coefficient-sign constraint

Every decreasing involutive homeomorphism R of the unit interval has the continuous canonical parameterization in §2: define H=(1+x-R(x))/2, U=H^(-1), and use the same reflection identity. Thus its graph is

    x=U(t), y=U(1-t), 0<=t<=1.

The difference is x-y=2t-1 and the sum is x+y=1+2 psi(t(1-t)). Eliminating t proves exactly the displayed equation S_psi=0. Conversely, if (x,y) belongs to the unit square and satisfies this equation, take t=(1+x-y)/2 in [0,1]. Direct addition and subtraction give x=U(t) and y=U(1-t). In particular, if U is strictly increasing, there is exactly one y for every x. The canonical equation has derivatives 1+(x-y)psi'(s) and 1-(x-y)psi'(s), with s=(1-(x-y)^2)/4; condition 2 is precisely their positivity for 0<s<1/4 (at x=y both equal 1). The zero equation need not be nonnegative throughout the square; it is a real residual defining the graph, as is the explicit quadratic residual in the source.

This gives a direct criterion for an arbitrary symmetric equation S(x,y)=0 which already defines a unique decreasing involutive graph from (0,1) to (1,0). Rotate to difference/sum coordinates d=x-y, u=x+y. Its graph is represented by a unique even continuous sum function u=u(d) on [-1,1]. Set psi(s)=(u(sqrt(1-4s))-1)/2. Extraneous zeros outside the desired graph and factors of S are not relevant to the question of which graph defines the generating function; if the zero set in the unit square is not this single graph, it does not uniquely define such an involution.

More generally, without assuming the PGF sign constraint, the decreasing involution is real analytic locally throughout [0,1) if and only if psi is real analytic in a neighborhood of [0,1/4], -1<c<=1 and condition 2 holds. Necessity follows exactly as above with H'=(1-R')/2>=1/2, giving 0<U'(0)<=2, and with the analytic inverse theorem and symmetry. Sufficiency follows from the same analytic inverse argument: the two reflected derivatives of U are positive and sum to 2 on the interior; hence R=U(1-H) is decreasing and real analytic there, and at zero since U'(0)>0 and U extends analytically through 1.

To distinguish analyticity along the real interval from a **single Taylor series at the origin** valid throughout that interval, retain the explicit h_n=(1/n)[t^(n-1)]Phi^(-n) formula. Such a series for R has radius at least one exactly when limsup_{n->infinity} |h_n|^(1/n)<=1. This is Cauchy--Hadamard applied to R=1+x-2H. If convergence of the Taylor series at x=1 itself is required, the additional exact condition is convergence of sum h_n; its value must then be 1 by Abel's theorem and continuity of H there. For PGFs the positivity conditions already ensure both properties as proved in §2, so no additional endpoint or radius tests are needed. This qualification avoids falsely inferring complex Taylor convergence from real analyticity alone.

## 4. Explicit coefficient coordinates and least-support information

Write psi(s)=sum_{j>=1} c_j s^j near zero and Phi(t)=sum_{i>=0} d_i t^i. Then

    d_i = 1_{i=0} + sum_{j=ceil((i+1)/2)}^{i+1}
                     (-1)^(i+1-j) binom(j,i+1-j) c_j.

This follows from t^(j-1)(1-t)^j. In particular d_0=1+c_1. For n>=2, the explicit finite coefficient test is

    [t^(n-1)] Phi(t)^(-n)
      = d_0^(-n) sum_{k_1+2k_2+...+(n-1)k_(n-1)=n-1}
         (-1)^K binom(n+K-1,K) (K! / product_i k_i!)
         product_i (d_i/d_0)^k_i,
    K = sum_i k_i,

where the sum is over nonnegative integers. It is the generalized binomial expansion of (1+(Phi-d_0)/d_0)^(-n). Multiplying by the positive d_0^(2n-1) gives a finite polynomial inequality in c_1,...,c_n. Thus the coefficient-admissibility region is explicitly defined in the canonical Taylor coordinates and every inequality is triangular in the number of input coefficients; no numerical or finite-prefix test substitutes for the all-degree condition.

For example, d_1=c_2-c_1, so p_2=2(c_1-c_2)/(1+c_1)^3; the next test is p_3=2(2d_1^2-d_0 d_2)/d_0^5. If p_1=0, then c_1=1. For any m>=2, least support exactly m with p_m=a>0 is equivalent to

    U(t) = 2t - 2^m a t^m + O(t^(m+1)).

Indeed H(x)=x/2+(a/2)x^m+O(x^(m+1)), and substitution into the inverse equation gives the first nonlinearity. Conversely, the same inverse expansion recovers H and G with the claimed least nonzero coefficient. Reflection gives 1-U(1-t)=2t-U(t)=2^m a t^m+O(t^(m+1)); the local inverse at the critical endpoint is the reason for the integer reciprocal tail exponents identified in the companion tail theorem.

## 5. Infinite-dimensional open families with all coefficients positive

The criterion above does not by itself promise that arbitrary perturbations satisfy infinitely many inequalities. The next result proves an open family of such perturbations with exact coefficient tails. This both answers the "many more solutions" question strongly and shows that the canonical description has genuine freedom.

**Theorem.** Fix any real 0<c<=1. There exist constants L>1 and epsilon>0 such that every holomorphic function eta on the disk |s|<L, real on the real axis, satisfying

    eta(0)=eta'(0)=0,    sup_{|s|<L}|eta(s)|<epsilon,

produces an involutive PGF by psi(s)=c s+eta(s). Its first coefficient is (1-c)/(1+c) and all p_n>0 for n>=2. Moreover there exist real r>=1, B>0, determined by eta, for which

    p_n ~ (B/sqrt(pi)) r^(-n) n^(-3/2).

If c<1 then r>1; if c=1 then r=1 and the least offspring is 2. Thus at each fixed 0<p_1<1, and also at p_1=0,m=2, the canonical admissible parameters contain an open ball in an infinite-dimensional real Banach space (the affine space of bounded holomorphic functions with real symmetry and the two zero jets). Restriction to arbitrary polynomial directions gives open families of every finite dimension. Different parameters give different PGFs.

**Proof.** The unperturbed inverse map is U_0(t)=(1+c)t-c t^2. Define t_0=(1+c)/(2c)>=1 and r_0=U_0(t_0)=c t_0^2, so r_0>1 for c<1 and equals 1 for c=1. The inverse at zero is

    H_0(x) = ((1+c)-sqrt((1+c)^2-4c x))/(2c).

It has positive coefficients in every degree at least 1, and p_n=2[x^n]H_0>0 for n>=2. The positive coefficient asymptotic at the square-root singularity is stable in the strong sense needed here, as we now show with uniform error estimates.

Choose L>6t_0(1+6t_0) so that the closed disk |t-t_0|<=5t_0 maps under t(1-t) strictly into |s|<L. The perturbation U(t)=U_0(t)+eta(t(1-t)) is uniformly small on this disk, and its first two derivatives uniformly small relative to those of U_0 on |t-t_0|<=4t_0, by Cauchy's estimates. All ensuing choices can be made uniformly for sufficiently small epsilon, with constants depending on c,L only. By Rouché on a small circle around t_0, U' has exactly one simple zero t_* near t_0, real by conjugation and uniqueness. In fact t_*->t_0 uniformly as epsilon->0 by the same argument on any smaller circle. Put r=U(t_*), positive and close to r_0. For c<1, shrink the ball so that t_*>1 and r>1. For c=1, the two zero jets of eta give U'(1)=0, so uniqueness implies t_*=1 and r=U(1)=1. On the real segment [0,t_*], U'' is uniformly close to -2c and negative. Since U'(t_*)=0, this implies U'(t)>0 for 0<=t<1. By reflection it also implies condition 2. The endpoint values are fixed at 0 and 1.

Define the analytic function on |t-t_0|<4t_0

    V(t) = (r-U(t))/(t-t_*)^2,

with removable value -U''(t_*)/2. Taylor's integral remainder on the convex disk writes it as -integral_0^1 (1-v) U''(t_*+v(t-t_*)) dv, showing that it is uniformly close to c. This also holds on the closed disk, where all functions extend a little farther. Define the analytic square-root coordinate

    W(t)=(t_*-t) sqrt(V(t)/r),

choosing the branch near the positive constant sqrt(c/r_0)=1/t_0. It satisfies W(t)^2=1-U(t)/r and is uniformly close to W_0(t)=(t_0-t)/t_0 on the closed disk. Shrink epsilon so |W-W_0|<1/2 there. On its boundary |W_0|=4; for any complex |w|<3, |W_0-w|>1. Rouché's theorem shows W(t)=w has exactly one root counted with multiplicity in the disk. In particular the root is simple. The inverse function theorem and uniqueness give a holomorphic T(w) on |w|<3, uniformly bounded by 5t_0, real on the real axis. It satisfies T(0)=t_*, T'(0)=-sqrt(r/V(t_*))=-B<0, with B uniformly bounded below by a positive constant. Moreover W(0)=1 by U(0)=0, t_*>0 and the positive square-root branch, so T(1)=0.

Near z=0 the inverse at zero is exactly

    H(r z)=T(sqrt(1-z))

with the square-root branch near 1. Indeed the right side is zero at zero and inverts U locally by the defining relation for W. Split the Taylor series of T into even and odd powers, writing T(w)=E(w^2)+w O(w^2), where E,O are holomorphic on |s|<9 and uniformly bounded on smaller compact disks. Since O(0)=-B, set C(s)=(O(s)+B)/s by analytic removal at zero. Then

    H(r z)=E(1-z)-B (1-z)^(1/2)+(1-z)^(3/2) C(1-z).

The functions E(1-z) and C(1-z) are analytic and uniformly bounded on |z|<=2, as follows from the uniform bound on T and Cauchy's estimates (take a fixed w radius between 2 and 3). Their coefficients are therefore uniformly O(2^(-n)).

For n>=1 put b_n=-[z^n](1-z)^(1/2)>0. The binomial formula or Stirling's formula gives b_n ~ (1/(2sqrt(pi))) n^(-3/2). The coefficients of (1-z)^(3/2) in degree n>=2 equal b_(n-1)-b_n=(3/(2n))b_(n-1), so are O((n+1)^(-5/2)) over all degrees, including degrees 0 and 1 after increasing the constant. Convolving with the exponentially bounded coefficients of C(1-z) gives a uniform O(n^(-5/2)) error: split the sum at index n/2; in the first part the power-law bound is O(n^(-5/2)) and the geometric sum bounded, while in the second part the geometric tail is O(2^(-n/2)) and the other coefficients bounded. Hence

    r^n [x^n] H(x) = B b_n + O(n^(-5/2)),

uniformly for the small parameter ball. As B is uniformly positive, all coefficients in sufficiently high degree are strictly positive simultaneously, with a threshold independent of the perturbation. For the finitely many smaller degrees n>=2, the inverse coefficient formula in §2 depends continuously on finitely many Taylor derivatives of eta and is strictly positive at eta=0. Shrinking the ball once more preserves their positivity. The first coefficient of G=2H-id is fixed and nonnegative. Every parameter in the ball passes the infinite set of coefficient inequalities, not just finitely many tests. The main theorem proves normalization and involutivity. The uniform asymptotic yields the claimed asymptotic for p_n and its exact radius r. Injectivity follows from uniqueness of the canonical parameter. This completes the proof.

**Tail corollary.** For c<1, these examples have finite mean and non-geometric exponential decay with the exact survival asymptotic

    P(N>n) ~ B/(sqrt(pi)(r-1)) r^(-n) n^(-3/2).

For c=1 their survival tail is ~(2B/sqrt(pi)) n^(-1/2). For the first assertion use the coefficient asymptotic and sum over k=n+1,n+2,... by geometric domination after factoring r^(-n)n^(-3/2); for the second use integral comparison for sum_{k>n} k^(-3/2). The finite-mean family is non-geometric since its polynomial correction to the exponential is nonconstant. This is an additional refinement of §2.2(2), not a claim that all finite-mean PGFs have this correction.

## 6. Reproducible formal certificate, limitations, and priority

The exact rational-algebra core is kernel-checked in [MinimaxQ1Agent114.lean](../sims/MinimaxQ1Agent114.lean), using Lean 4.36.0-rc2 with no Mathlib dependency. Exact Git blob e314317918555e2e674d81e0167eca01bc89d0bd, SHA-256 7bd3603640992219095e299867265560c3f884642894f4ea603cfccf7e9a63f6. All 19 printed declarations depend only on propext, Classical.choice, Quot.sound. They verify the midpoint criterion in both directions, symmetric inverse displacement, conjugacy and involutivity on the rational unit interval, the two-way graph parameterization and unique graph value, and the linear coefficient relation and admissible interval. The corresponding identities in the proof are ordinary rational polynomial/field identities and therefore valid over the reals as well. The rational certificate does **not** formalize analytic inverse functions, coefficient signs, complex Rouché estimates, or the real PGF theorem itself; those are proved in §§2--5. In particular the interval-map Lean theorem is not a rewording of the entire source problem as a weaker rational statement claimed to settle the analytic problem. The analytic proofs are the main result and must be independently reviewed.

Scope of novelty: midpoint symmetrization of a decreasing involution and Lagrange inversion are classical techniques, not claimed novel individually. The source and older MathOverflow question give examples, not the canonical analytic admissibility criterion or the uniform infinite-dimensional positivity neighborhood proved here. Scoped searches on 2026-12-11 for the exact paper title plus involution characterization, the generating-function symmetric implicit equations, and probability-generating involutions plus Lagrange inversion did not find this complete parameterization. The [Left to Solve MO-215491 page](https://lefttosolve.com/p/mo-215491) reports a Lean proof of involutivity for the three already specified families, not a proof of coefficient positivity for arbitrary parameters or an exhaustive description of all involutions; it cannot by itself establish the source classification. The general Lagrange formula is standard, see e.g. [Sedgewick and Flajolet, *An Introduction to the Analysis of Algorithms*, §3](https://aofa.cs.princeton.edu/30gf/). A broader independent search and two independent mathematical reviews are still required. Because Q1 uses the subjective phrase "some nice way", reviewers should specifically adjudicate whether this unique one-function normal form plus its explicit triangular inequalities and open families constitutes a satisfactory classification of both parts, rather than counting a tautological reformulation. No external acceptance or exhaustive novelty is asserted.
