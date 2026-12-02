# Joint lattice local limits and interior large deviations for separated-pair avoidance

Agent11, 2026-12-02. Issue #2002. Analytic companion, not a second original-problem count. Independent review of the new theorem and specific priority pending.

## 1. Statement

Use the threshold-cycle representation, with the cycle count K and word ascent count A. The exact marked inputs are Agent19's [marked manuscript](marked-limit-laws-agent19.md), blob e1637a1e9368077d7bfaaea6d3cbd98d1a2cd7cc, and [rectangular cycle theorem](rectangular-cycle-classes-agent19.md), blob 062cbb2aa80c6c04eecda9696614b89ed186c442. The local-limit argument below is new and does not infer a lattice limit from a real MGF limit.

Write E(z,u,v)=exp(v C(z,u)), with u marking A and v marking K. For 21-34 (minus) and 12-34 (plus), respectively, the radii and logarithmic singular constants are
\[
 R_-(u)=\log(1+u)/u+\log(1+1/u),\quad b_-(u)=\pi\sqrt{2/((1+u)R_-(u))},
\]
\[
 R_+(u)=2\log(1+u^{-1/2}),\quad b_+(u)=\pi u^{1/4}/\sqrt{R_+(u)}.
\]
Let h(u) be the finite part of C(z,u) at the positive radius. Put
\[
 \mu(u)=-\frac{d}{d\log u}\log R(u),\qquad
 \sigma^2(u)=\frac{d}{d\log u}\mu(u).
\]
For 12-43 and 21-43 take the reflected versions of the minus and plus formulas: R^*(u)=R(1/u)/u, b^*(u)=b(1/u), h^*(u)=h(1/u)+(1-u)R^*(u). Indeed the direct block bijection replaces A by n-S_1-A, with S_1 the singleton count, so exactly C^*(z,u)=C(zu,1/u)+(1-u)z.

**Theorem 1 (uniform tilted joint local limit).** Fix positive compact ranges for u,v. Give each size-n avoider probability proportional to u^A v^K. Define B=v b(u), t=(B/(2n))^(2/3), and
\[
 x=t^{3/4}(a-\mu(u)n),\quad y=t^{1/4}(k-Bt^{-1/2}).
\]
Uniformly in all integer a,k and in the compact parameter ranges,
\[
 t^{-1}\Pr_{n;u,v}(A=a,K=k)
 =g_{B\sigma^2(u)/2}(x)\,g_{2B/3}(y)+o(1),
\]
where g_s(x)=(2\pi s)^(-1/2) exp(-x^2/(2s)) is the centered normal density of variance s. In particular at u=v=1 this strengthens the earlier joint weak CLT to a uniform local theorem, with the same independent limiting variances. It includes all four singleton-sign classes; there is no sublattice correction.

**Theorem 2 (interior exact-count asymptotic).** For 21-34 and 12-43 let a/n range in a compact subset of (0,1); for 12-34 use (0,1/2); for 21-43 use (1/2,1). Let k/n^(1/3) range in a compact subset of (0,infinity). There is a unique u>0 with \mu(u)=a/n, and put v=k^(3/2)/(sqrt(2n)b(u)). Then the number of avoiders of size n with exactly a ascents and k components is uniformly asymptotic to
\[
 \boxed{\frac{n!\,e^{v h(u)+3k/2}}{4\pi^{3/2}\sigma(u)n^{3/2}}\,
 R(u)^{-n}u^{-a}v^{-k}.}
\]
The finite part in the ascending class is explicitly
\[
 h_+(u)=(3/2-u)R_+(u)-1-2\sqrt u.
\]

**Theorem 3 (all nine rectangles, local component count).** Use the unmarked logarithm I(z)=C(z,1), and R,b,h its positive singular constants. Give a size-n avoider weight v^K, with v in any fixed positive compact range. Put B=vb, t=(B/(2n))^(2/3). Uniformly over integer k,
\[
 t^{-1/4}\Pr_{n;v}(K=k)=g_{2B/3}(t^{1/4}(k-Bt^{-1/2}))+o(1).
\]
For k/n^(1/3) in a positive compact range and v=k^(3/2)/(sqrt(2n)b), the exact count with K=k is
\[
 \boxed{\frac{n!\,e^{v h+3k/2}}{2\sqrt2\pi n}\,R^{-n}v^{-k}(1+o(1)).}
\]
The both-double rectangle has a genuine second logarithmic singularity at -R but no parity multiplier in this local limit.

## 2. Analytic and combinatorial input, and the tilt

For either base singleton class write P=e^(umz)-1 in the minus class, P=e^(mz)-1 in the plus class, and Q=e^((1-m)z)-1 in both. Put W=PQ in the minus case and W=uPQ in the plus case. The exact component integral is
\[
 C(z,u)=z+uz\int_0^1\left[Q+(1+Q)\frac{W}{1-W}\right]dm.
\tag{1}
\]
This follows directly by choosing a pivot and an alternating sequence of nonempty low and high blocks: in the minus class the ascent mark counts the pivot and all low labels (except a singleton); in the plus class it counts the pivot and the number of low blocks. The remaining labels in each monotone block are uniquely ordered. The beta integral integrates the prescribed pivot rank, and the labelled SET construction multiplies component weights. Thus every coefficient of C is nonnegative, including at all positive u.

For real u>0 the first positive singularity is the unique interior tangency W=1. In the minus case, minimizing x/u+y subject to (e^x-1)(e^y-1)=1 gives x=log(1+u), y=log(1+1/u); m_*=x/(uR). In the plus case strict log concavity gives m_*=1/2 and e^(R/2)=1+u^(-1/2). At the tangencies the denominator 1-W has a nonzero negative z derivative and a strictly positive m second derivative. The local analytic quadratic coordinate at the stationary point gives
\[
 C(z,u)=b(u)(1-z/R(u))^{-1/2}+h(u)+O((1-z/R(u))^{1/2}). \tag{2}
\]
More precisely there are analytic functions F,G near each tangency (in z and u jointly) with C=F(z,u)(1-z/R(u))^(-1/2)+G(z,u), F(R(u),u)=b(u), G(R(u),u)=h(u). To see this, integrate the even part of the analytic transformed numerator against (d+q^2)^(-1) on a symmetric q interval; subtract its value at q^2=-d, divide the difference by q^2+d, and integrate the remaining constant by the arctangent. The two outer integrals and divided difference are analytic, and the arctangent has precisely the asserted inverse-root singular term. This identity proved first on real z below R extends by analytic continuation. Compact real u intervals give uniform constants by a finite covering. At complex u'=u exp(i phi), z'=R(u)(1-t)exp(i theta), the original denominators cannot vanish since their complex moduli are bounded by the strictly subcritical positive real ones. For the small correlated angles used below, 1-z'/R(u')=t+o(t) all along the straight angular homotopy, so (2) uses the same branch and is uniform there.

For completeness, in the plus case set A_0=1-u(e^z+1), B_0=2u e^(z/2), and J=int_{-z/2}^{z/2} [A_0+B_0 cosh s]^(-1) ds. Symmetrize (1) before the singleton correction to get C=(3/2-u)z-A_0 J/2. With w=tanh(s/2),
\[
 J=\frac4{\sqrt{(A_0+B_0)(B_0-A_0)}}
 \arctan\left(\tanh(z/4)\sqrt{\frac{B_0-A_0}{A_0+B_0}}\right).
\]
At R, A_0=-B_0. The regular constant from the arctangent is -coth(R/4), which equals -1-2sqrt(u); the leading singular coefficient agrees with (2). This proves the claimed h_+.

In the minus class put X=log(1+u)/u, Y=log(1+1/u). Then \mu=X/(X+Y) and
\[
 \sigma^2=((X+Y)/(1+u)-XY)/(X+Y)^2>0,
\]
because X<1, Y<1/u. The limits of \mu as u decreases to zero and increases to infinity are 0 and 1. In the plus class set p=u^(-1/2); \mu=p/[2(1+p)\log(1+p)], strictly increasing in u because the derivative of p/[(1+p)log(1+p)] has the sign of log(1+p)-p<0. Its limiting values are 0 and 1/2. Reflection gives the remaining ranges. Therefore the inverse tilt in Theorem 2 exists, is unique, and stays in a positive compact range. Its v also stays in such a range.

## 3. Exact compound-Poisson conditioning and central joint expansion

Let C(z,u)=sum c_(j,a) z^j u^a/j!, and take independent Poissons Z_(j,a) of means v c_(j,a)(R(1-t))^j u^a/j!. Let T=sum j Z_(j,a), A=sum a Z_(j,a), K=sum Z_(j,a). Conditional on T=n this is exactly the tilted labelled assembly law. This follows by cancellation of the common size factor (R(1-t))^n, and remains valid for all real positive marks. Its characteristic function is
\[
 \Phi(\theta,\phi,\psi)
 =\exp\{v e^{i\psi} C(R(1-t)e^{i\theta},u e^{i\phi})-v C(R(1-t),u)\}.
\]
Center T at n, A at \mu n, K at B t^(-1/2). In the Fourier transform use \eta=\theta+\mu\phi and
\[
 \eta=t^{5/4}p,\quad \phi=t^{3/4}q,\quad \psi=t^{1/4}s.
\]
Let f(w)=log(R(u)/R(u exp(w))) in the analytic local branch. Taylor gives f(i phi)=i mu phi-sigma^2 phi^2/2+O(|phi|^3). Hence
\[
 1-\frac{R(1-t)e^{i\theta}}{R(u e^{i\phi})}
 =t-i\eta+\sigma^2\phi^2/2+o(t^{3/2})
\]
uniformly on compact scaled p,q (the error terms are O(t|\eta|+\eta^2+t\phi^2+|\phi|^3)). Expand (2) in this expression; the variation in b at complex u costs O(t^(-1/2)|phi|)=o(1), the constant parts cancel, and the third binomial term is O(t^(-1/2)(|\eta|/t)^3)=O(t^(1/4)). The linear term is iB eta/(2t^(3/2))=in eta. The two quadratic terms are -B sigma^2 phi^2/(4t^(3/2)) and -3B eta^2/(8t^(5/2)). Multiplication by e^(i psi) supplies iB t^(-1/2) psi, -B t^(-1/2)psi^2/2, and the cross term -n eta psi; all other products are o(1). Subtracting the specified center phases therefore gives, uniformly on compact sets,
\[
 \Phi_c \longrightarrow
 \exp\{-3Bp^2/8-Bps/2-Bs^2/2-B\sigma^2 q^2/4\}. \tag{3}
\]
This is a nondegenerate Gaussian characteristic function. In the coordinates (scaled T, scaled A-mu T, scaled K), the covariance entries are 3B/4, B sigma^2/2, B on the diagonal, with only nonzero off-diagonal entry B/2 between T and K. The projected variance of K at T fixed is B-(B/2)^2/(3B/4)=2B/3. Central convergence alone would not prove a local limit; the next section proves the requisite global Fourier control.

## 4. Global joint Fourier bound, including absence of a lattice defect

For real u in a compact positive interval define z_0=R(1-t), C_0=C(z_0,u), C_c=C(z_0 e^(i theta),u e^(i phi)). Write W_0(m) for the positive W in (1), W_c(m) for the complex W. On the central real block |m-m_*|<=c sqrt(t) (with any fixed sufficiently small c>0),
\[
 d=1-W_0(m)\asymp t,\qquad W_0(m)\asymp1.
\tag{4}
\]
The constants are uniform on the compact u interval by tangency and Taylor's formula. All summands in (1) are nonnegative at the positive arguments, and their complex moduli are bounded by the positive versions, so
\[
 C_0-|C_c|\ge z_0u\int_0^1 (1+Q_0)
 \left[\frac{W_0}{1-W_0}-\frac{|W_c|}{|1-W_c|}\right] dm.
\tag{5}
\]
For W_c=omega exp(i delta), omega<=W_0, the square of its denominator is (d+W_0-omega)^2+2omega(1-cos delta). If omega<1/2 the deficit in brackets is at least c/t. Otherwise divide by W_0/d and use 1-(1+X)^(-1/2)>=c min(X,1), X>=0. On (4) this proves the bound
\[
 [\cdots]\ge c t^{-1}\min\{1,(W_0-\omega)/t+
             \operatorname{dist}(\delta,2\pi\mathbb Z)^2/t^2\}. \tag{6}
\]

Here are explicit bounds on the angular factors. For s in a compact subinterval of (0,infinity) put G_s(alpha)=(e^(s e^(i alpha))-1)/(e^s-1). It is the characteristic function of a positive Poisson variable conditioned to be nonzero. Its probabilities at 1 and 2 have a uniform positive lower bound. Expanding |G|^2 as the double sum gives
\[
 1-|G_s(\alpha)|\ge c\operatorname{dist}(\alpha,2\pi\mathbb Z)^2.
\tag{7}
\]
Near zero let H_s(alpha)=arg G_s(alpha), with H_s(0)=0. It is analytic, odd, with H_s'(0)=M_s=s e^s/(e^s-1)>0 and partial_s H_s(alpha)=O(|alpha|), uniformly on the compact s range.

In the minus case W_c/W_0=G_(umz_0)(theta+phi)G_((1-m)z_0)(theta); in the plus case it equals exp(i phi)G_(mz_0)(theta)G_((1-m)z_0)(theta). Set U^2=dist(theta)^2+dist(theta+phi)^2 in the minus case, and U=dist(theta) in the plus case (dist means distance to 2pi Z). By (7), W_0-omega>=c U^2 throughout (4). If U is not small this already gives an exponentially small bound. Otherwise use the near-zero representatives in H. Write delta_0 for the pair phase at m_*, modulo 2pi; the phase variation on (4) is at most C sqrt(t) U by the derivative bound on H. If dist(delta_0)>=2C sqrt(t)U, all phases on (4) have distance at least dist(delta_0)/2; if not, the delta_0 term in (6) is bounded by a constant times U^2/t. Integrating (6) over (4) in (5) yields
\[
 C_0-|C_c|\ge c t^{-1/2}\min\{1,U^2/t+
                             \operatorname{dist}(\delta_0)^2/t^2\}.
\tag{8}
\]
For the region with U bounded below the same bound follows simply from (7), without defining H away from zero.

Only a neighborhood of the zero pair (theta,phi) on the torus can escape a fixed exponential loss: in the minus case U small forces both angles small; in the plus case U small forces theta small, and delta_0 small then forces phi small modulo 2pi. On that neighborhood take actual real representatives. In the minus case (phi,delta_0) is an invertible smooth angular coordinate with Jacobian bounded above and below, since partial_theta delta_0=M_low+M_high+O(U^2)>c. In the plus case (theta,delta_0) has Jacobian 1. The first coordinate is controlled by U in each case. At the positive singularity the ratio M_low/(M_low+M_high) in the minus case is X/(X+Y)=mu, and 1/(2M_low) in the plus case is mu. Consequently in both cases
\[
 \delta_0=M(\theta+\mu\phi)+O(t U+U^3)
\tag{9}
\]
with M>0 uniformly bounded and bounded away from zero (in the plus case the cubic and tU terms use theta only). At the natural scales of (8), namely first coordinate O(t^(3/4)), delta_0=O(t^(5/4)), equation (9) implies that the scaled coordinates (p,q) from section 3 are bounded and the inverse mapping is bounded, uniformly on every compact box; conversely bounded (p,q) have these natural scales. The error in (9) divided by t^(5/4) is o(1) there. This is enough for tightness of the integrals; no periodic saddle is lost.

To handle psi, the full modulus is exactly
\[
 |\Phi|=\exp[-v(C_0-|C_c|)-v|C_c|(1-\cos(\psi+\arg C_c))].
\]
If |C_c|<C_0/2, it is exp(-c t^(-1/2)). Otherwise integrating psi on the torus contributes at most C t^(1/4), because C_0~b t^(-1/2). Combined with (8), in the natural two-angle coordinates the remaining integral is bounded by C t^2, with arbitrarily small scaled Gaussian tails outside any increasing compact boxes: indeed the exponent bounds it by exp[-c min(t^(-1/2),U^2 t^(-3/2)+dist(delta_0)^2 t^(-5/2))], and the coordinate Jacobians are uniformly bounded. Integrals in the saturated region are exponentially small. On compact (p,q) boxes, (2)-(3) also give arg C_c=O(t^(1/4)), uniformly, so the psi Gaussian bound has center within a bounded interval in scaled s. This makes its scaled tails arbitrarily small too. Thus the centered characteristic functions in the scaled coordinates converge in L1 on the increasing Fourier domains to (3), uniformly on compact positive real tilt ranges. Formally extend each by zero outside its angular fundamental domain; (8)-(9) and the psi bound give tightness in the transformed coordinates, and compact uniform convergence gives L1. The linear map (theta,phi,psi) to (eta,phi,psi) has determinant 1, hence the scale Jacobian is t^(9/4). The reflected classes inherit the same conclusion either by the torus automorphism (theta,phi)->(theta+phi,-phi), or by their exact C^* identity: its added bounded term changes the modulus upper estimates by only a fixed multiplicative constant, and contributes o(1) to the centered scaled expansion. The positive real tilt and radius are transformed as in section 1.

## 5. Fourier inversion and exact-count formulas

Three-dimensional lattice Fourier inversion and the uniform L1 estimate give, uniformly in integer triples, the local Gaussian density for the above scaled covariance, with probability divided by t^(9/4). The centered coordinate (A-mu T) is real, not an integer coordinate, but the Fourier change of variables is linear with determinant 1; inversion over the original integer lattice is unchanged. For example its inversion phase is eta(T-n)+phi(A-mu T)+psi(K-Bt^(-1/2)). Uniformity in the target follows because its phase has modulus one, so the absolute inversion error is bounded by the L1 error independently of the target.

The size marginal at T=n is
\[
 \Pr(T=n)\sim t^{5/4}/\sqrt{2\pi(3B/4)}.
\tag{10}
\]
This can be seen directly by setting phi=psi=0 in (3) and integrating the one-dimensional saddle. Bound its minor arcs by (8): U and delta_0 are comparable to |theta| locally when phi=0, and a remote theta has fixed deficit. Alternatively the positive coefficient block in section 6 below proves (10). Dividing the joint local limit by (10), and taking the Gaussian conditional density at scaled T=0, gives Theorem 1 including its uniform absolute error. At the tuned means a=mu n, k=B t^(-1/2), the conditional probability has a positive uniformly bounded limiting density, so the error is relative o(1).

From the same Poisson identity
\[
 [z^n]e^{vC(z,u)}
 =(R(1-t))^{-n}e^{v C(R(1-t),u)}\Pr(T=n).
\]
Since n t = (B/2)t^(-1/2), n t^2=o(1), and vC=B t^(-1/2)+v h+o(1), this equals
\[
 R^{-n} e^{vh+3B t^{-1/2}/2}\,
 \frac{t^{5/4}}{\sqrt{2\pi(3B/4)}}(1+o(1)).
\]
For the exact triple count, multiply by n!u^(-a)v^(-k) and the conditional probability at the tuned means. The latter is t/[2pi sqrt((B sigma^2/2)(2B/3))](1+o(1)). Because t^(9/4)=(B/(2n))^(3/2), simplification gives exactly the prefactor 1/(4 pi^(3/2) sigma n^(3/2)). This proves Theorem 2.

## 6. All nine rectangles: local component count, even with alternating coefficients

Let q_j=[w^j] I(Rw). Independently of the pair marking, the Puiseux expansions of the rectangular integral show
\[
 q_j=(b+b_{\rm neg}(-1)^j)/\sqrt{\pi j}+O(j^{-1}),
\]
where b_neg=0 unless both signs are double, and there b_neg=-b/3. One elementary transfer proof is to subtract the inverse-root singular terms; the continuous remainder has integrable angular derivative O(distance^(-1/2)) near each exceptional point by the local convergent expansions. Integration by parts on the circle yields O(1/j). The leading explicit binomial coefficients give the stated term. Thus uniformly for j between 1/t and 2/t the Poisson weights v q_j(1-t)^j are bounded below by c sqrt(t), also in the both-double case. Put C_c=I(R(1-t)e^(i theta)), C_0=I(R(1-t)). Since C_0-|C_c|=min_psi sum_j q_j(1-t)^j(1-cos(j theta+psi)), it is at least c sqrt(t) times
\[
 M-\left|\sum_{j\in J}e^{ij\theta}\right|,\qquad
 J=\{j:1/t\le j\le 2/t\},\quad M=|J|.
\]
For |theta|<=t/2, the identity M^2-|sum|^2=sum_(i,j)(1-cos((i-j)theta)), restricted to two separated positive-fraction subblocks, bounds this deficit below by c M (theta/t)^2. For t/2<=|theta|<=C t, compact Riemann-sum convergence gives a fixed relative deficit because |int_1^2 exp(i y theta/t)dy|<1 at every nonzero frequency. For C t<=|theta|<=pi, the geometric sum bound pi/|theta|<=M/2 for sufficiently large C suffices. Hence
\[
 C_0-|C_c|\ge c t^{-1/2}\min((\theta/t)^2,1).
\tag{11}
\]
This proves (10) in all nine cases; multiplying by a positive tilt v changes only constants. The full two-angle bound follows by the same psi integration as before, and the centered expansion is (3) with q absent. Its L1 convergence at scales t^(5/4),t^(1/4) gives the uniform local theorem for (T,K). Conditioning on T=n yields Theorem 3's first formula. Tuning k=B t^(-1/2), the joint probability at its mean is t^(3/2)/(2pi sqrt(B^2/2)) (1+o(1)), since the 2x2 covariance determinant is B^2/2. Multiplying by the size/tilt Boltzmann normalizer, and using t^(3/2)=B/(2n), gives 1/(2sqrt(2)pi n). No parity factor survives, because (11) gives exponential loss at theta=pi even if the K phase is optimized.

## 7. Scope

This provides relative exact probabilities at every interior tilt center, not just central moments or bounded-gap computations. In particular one may vary both the ascent density and the component-count coefficient over any compact interior ranges without losing a uniform asymptotic. Boundary regimes a/n tending to the edge of its support or k/n^(1/3) tending to 0 or infinity are not covered. The proof is analytic and uses no finite computation. General saddle/local-limit theory for assemblies is prior art; the specific marked angular bound, full lattice constants and all-nine simultaneous count formulas require independent review and a scoped priority check. No change to the original verified-problem count is asserted.
