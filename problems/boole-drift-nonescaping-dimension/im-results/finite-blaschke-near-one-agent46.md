# Near-one dimension asymptotics in every nondegenerate finite-degree real-pole Blaschke family

Author: A46, 2026-12-12. Complete author-level mathematical candidate; independent nonauthor review and scoped priority adjudication requested. This generalizes A46's quadratic near-one theorem (quadratic-blaschke-near-one-agent46.md, exact blob 2a3d81952a9fa71442fffacc5d2899952a0d4595) and the A81 drift-axis theorem. It does NOT assert uniformity through pole collisions, vanishing residues, unbounded normalized pole positions, or changing degree; no original verified-count increment.

## 1. Statement

Fix m>=1. Let K be any compact set of normalized, strictly ordered real poles and strictly positive residues:
    
    b_1<...<b_m, c_i>0, sum c_i=1, sum c_i b_i=0.
    
In particular the b_i are uniformly bounded, gaps and residues uniformly bounded below by positive constants (the gap condition is void for m=1). Consider the degree-(m+1) rational maps

    F(z)=lambda z+a-sum_i c_i/(z-b_i), lambda>=1, a real.
    r=sqrt(a^2+4(lambda-1)).
    H=H(b,c)=integral_R log(1+sum_i c_i/(x-b_i)^2) dx.

Write d=dim_H J(F). Then uniformly for (b,c) in K and r->0+, 

    d = 1 - r/H - 3 r^2 log(1/r)/H^2 + O_K(r^2).       (1)

Moreover d<1 for r>0, d=1 for r=0, and, for this fixed compact normalized pole family, d->1 from below if and only if r->0. Thus (1) describes every approach to dimension one from below in a nondegenerate compact normalized family of any fixed degree, not only a fixed ray in the cusp parameters. The entropy constant has the exact algebraic form

    H=2 pi sum_{Im z_j>0} Im z_j,                         (2)

where z_j, counted with multiplicity, are the zeros of the monic polynomial

    P(z)=prod_i (z-b_i)^2 + sum_i c_i prod_{k != i}(z-b_k)^2.

Also 2 pi <= H <= 2 pi sum_i sqrt(c_i) <= 2 pi sqrt(m). In degree two H=2 pi and (1) is the previously derived uniform quadratic formula, including both McMullen examples.

Any finite Blaschke product with d<1 has a boundary Denjoy-Wolff point and can be put in the displayed normalization; see Section 9. The compactness condition here is on the normalized pole-residue configuration, not just on the original choice of coordinates. Degenerate configurations remain open in this manuscript.

Source: McMullen, *Hausdorff dimension and conformal dynamics III: Computation of dimension*, Amer. J. Math. 120 (1998), 691–721, DOI 10.1353/ajm.1998.0031, Section 6 final Remark, printed p.30 of the 1997 author version (https://abel.math.harvard.edu/~ctm/papers/home/text/papers/dimIII/dimIII.pdf). It explicitly seeks near-one Blaschke-product dimension asymptotics. Indexed source lines 1215–1217 rechecked 2026-12-12; page screenshot request returned inaccessible. Targeted searches for finite-degree parabolic Blaschke near-one dimension expansions, and the exact quadratic families, found McMullen's continuity results and the two examples but did not identify formula (1). This is scoped search evidence, NOT exhaustive external novelty clearance. No double-counting with the quadratic theorem or the broad CHUAKS MathOverflow 518558 source.

## 2. Inverse branches, a central return interval, and dynamics

Set epsilon=lambda-1, p=(r+a)/2, q=(r-a)/2, so p,q>=0, epsilon=pq, a=p-q, r=p+q. Every real component of R minus the poles is mapped increasingly and bijectively to R; F'(x)=lambda+sum_i c_i/(x-b_i)^2>1. Denote the m+1 inverse branches in increasing spatial order by psi_0,...,psi_m; write U_-=psi_0 and U_+=psi_m. Clearing the pole denominators in F(x)=t gives a degree-(m+1) polynomial with all these simple real roots, leading coefficient lambda and next coefficient a-t-lambda sum b_i. Thus Vieta and differentiation give

    sum_i psi_i(t) = (t-a)/lambda + sum_i b_i,
    sum_i psi_i'(t) = 1/lambda.                         (3)

Here the sum over inverse roots has m+1 terms and the pole sum has m terms.

Choose L<b_1, R>b_m with F(L)=R and F(R)=L. To construct them, vary L in (U_-(b_m),b_1): R=F(L) increases from b_m to infinity, and F(R)-L strictly increases (derivative F'(R)F'(L)-1>0) from negative infinity to positive infinity. The unique solution depends smoothly on all the parameters in the open nondegenerate domain by the implicit function theorem. For bounded (lambda,a) and configurations in K, L,R are uniformly bounded, separated from the poles, and R-L is bounded above and below by positive constants. Normalization implies L<0<R. Let J=[L,R].

A first-return orbit starting in J either lands directly in J, or spends a positive number of steps in one exterior interval before returning to J. Indeed F(L)=R and F(R)=L imply that x<L cannot jump directly to >R, and x>R cannot jump directly to <L. On the right exterior the motion is determined by the speed G_+(v)=v-F(v); on the left reflect v=-x and use G_-(v)=v+F(-v). Each is strictly decreasing, positive at the corresponding core boundary R or -L. For the right use the pair (P,Q)=(p,q) and poles b_i; for the left (P,Q)=(q,p) and reflected poles -b_i. In both signs put

    A(v)=sum c_i/(v-b_i), B(v)=sum c_i/(v-b_i)^2,
    G(v)=A(v)-(P-Q)-PQ v.                              (4)

In each instance b_i denotes the poles in that orientation, so the normalized mass and center are unchanged. If P>0, G has a unique positive exterior zero beta beyond the core boundary, since either PQ>0 or P-Q=P>0. If P=0 set beta=infinity; G=A+Q>0 on the exterior. Points between the core and beta move monotonically toward the core until they enter it, unless a core boundary is hit; they cannot converge to an exterior fixed point in that interval. Points beyond a finite beta escape to the corresponding infinity (forward magnitude increases without a finite limit). A fixed exterior endpoint and all its finite preimages are countable exceptions. Points which hit a pole or a core boundary in finitely many steps are also countable. Thus the real set of defined nonescaping orbits differs from the set of points eventually returning infinitely often to J by at most a countable set.

The inverse branches of the first-return map to J are

    psi_i(y), 0<i<m, y in J,
    psi_i(U_sigma^j(y)), j>=1, sigma in {+,-}, i != index(sigma), y in J.       (5)

The j-th exterior inverse remains in that exterior after its first step: U_+(J)=[R,U_+(R)] and U_-(J)=[U_-(L),L]. The final inverse psi_i in (5) lands in J because for t>R all inverse roots other than U_+(t) are in J; similarly for t<L. These intervals are disjoint in their interiors by uniqueness of the forward orbit and its first return time. Their union, apart from countably many boundary points, is exactly J minus the escaping holes H_J. In particular every survivor is, apart from countably many exceptional points, a countable union of finite inverse images of the infinite coding set of (5). Such finite inverse maps are smooth diffeomorphisms on the finite real line, locally bi-Lipschitz. Every branch in (5) has derivative <=rho<1 uniformly for bounded parameter sets as above: the last inverse lies in J, where the minimum of F' away from poles is uniformly >1, and all other inverse steps have derivative <=1. This also proves convergence of coded points under infinite words.

For r>0 the dimension of this coding set equals the Julia dimension. For nonreal z, Im F(z)=Im z (lambda+sum c_i/|z-b_i|^2); the magnitude of the imaginary part increases. If lambda>1 it grows geometrically; if lambda=1, either it is unbounded, or the positive product of the multipliers forces |z_n|->infinity (otherwise infinitely many factors bounded away from 1). The upper and lower half-planes are normality domains (conjugate to a bounded disk), so the Julia set lies in the extended real line. For lambda>1 infinity is attracting, and every real escaping orbit is in its Fatou basin. For lambda=1,a>0, the far right half-plane Re z>M is forward invariant with Re F(z)>=Re z+a/2, by |sum c/(z-b)|<=1/(Re z-max b); all escaping real orbits except countably many pole preimages eventually enter it. Reflection handles a<0. Conversely each periodic first-return word has a repelling periodic point since its inverse contracts strictly. Such points are dense in the infinite coding set by shrinking cylinders, so the entire coding set is in the Julia set. The remaining nonescaping real points are covered by its finite inverse images and countable exceptions. Countable stability and local bi-Lipschitz changes of coordinates now give equality of dimensions. At r=0 the same return scheme has no escaping holes; the return derivative sum is exactly 1 by the argument below, and its pressure at exponent 1 is zero, giving d=1 by the same dimension proof. All spherical/Euclidean dimension comparisons use a countable exhaustion by finite intervals, with the point infinity irrelevant.

## 3. Exact exterior speed comparison and uniform first-return tails

For a fixed orientation let U be its positive exterior inverse and start at a core target y in the oriented interval or at an exterior target t in [R_oriented,beta). Define v_j=U^j(y), D_j=(U^j)'(y), D_0=1 (using t in place of y for exterior start). For an oriented core target v_1>=R_oriented>max b_i, and the later v_j increase to beta (or infinity). The identity

    v_j-v_{j-1}=G(v_j)

holds. For positive exterior u<v, define C(u,v)=sum c_i/((u-b_i)(v-b_i)). Direct subtraction in (4) gives

    G(u)-G(v)=(v-u)(PQ+C(u,v)).
    
For consecutive exterior inverse steps, u=v_{j-1}, v=v_j, this gives

    G(v_{j-1})/G(v_j)=lambda+C(v_{j-1},v_j),
    U'(v_{j-1})=1/(lambda+B(v_j)).

Because all exterior denominators are positive, B(v_j)<=C(v_{j-1},v_j)<=B(v_{j-1}). The logarithmic difference between the two denominators is nonnegative and at most B(v_{j-1})-B(v_j), using lambda>=1 and log(1+x)<=x. Hence for exterior start v_0=t,

    G(v_j)/G(t) <= D_j <= exp(B(t)) G(v_j)/G(t).         (6)

For a core start apply (6) from v_1; multiply by D_1. For r sufficiently small and (b,c) in K, v_1 is uniformly bounded and separated from the poles, D_1 and G(v_1) are bounded above and away from zero (at r=0 G=A(v_1)>0; compactness). Therefore D_j is comparable to G(v_j) uniformly, for j>=1, and the same holds for bounded exterior starts staying a fixed distance from the poles and below beta. In the latter assertion uniformity is for small r and a fixed bounded starting interval.

For v large, normalization gives

    A(v)=1/v+O(v^-3), B(v)=1/v^2+O(v^-4),

uniformly over K. In fact exact expansion

    A(v)=1/v + v^-2 sum_i c_i b_i^2/(v-b_i)

holds on the exterior, and implies A(v)>=1/v. Also B(v)>=A(v)^2>=1/v^2. For small P>0, G(1/P)>=0 with error O(P^3) because the model speed

    G_0(v)=(1-Pv)(1+Qv)/v

vanishes there. On [1/P,1/P+C P], -G'=PQ+B(v)>=P^2/4 for P small; taking C sufficiently large proves

    1/P <= beta <= 1/P+O(P), P>0.                     (7)

These estimates do not require a lower bound on P/Q. For P=0 no root exists.

We prove the uniform branch weight bound in (5), including both axes. While v_j<=1/(2P), with the convention infinity when P=0, G(v_j)>=1/(2v_j)+Q/2. For j>=2 this gives v_j^2-v_{j-1}^2>=1/2 and v_j-v_{j-1}>=Q/2. Thus in this part v_j>=c max(sqrt(j),Qj), and D_j<=C(1/v_j+Q) by (6). Every inverse branch other than the exterior branch in that orientation tends to one of the finite poles as its target v->infinity; the local pole expansion psi_i(v)=b_k-c_k/v+O(v^-2) gives psi_i'(v)<=C/v^2. This bound holds uniformly on the whole exterior beyond its core boundary, by continuity on bounded targets and pole separation. It follows that the derivative weight of any branch in (5) with j exterior steps is at most C j^-3/2 before the threshold: the term v_j^-3 is O(j^-3/2); for Q/v_j^2, use the square-root bound when Q<=j^-1/2 and the linear bound otherwise.

If P>0, the threshold 1/(2P) is reached by N=ceil(C_0/(P r)), for an absolute sufficiently large C_0 after adjusting the uniform constants. Otherwise the preceding lower bounds at N imply a contradiction, using P>=r/2 or Q>=r/2 respectively. After threshold crossing G(v_j)<=C(P+Q)=Cr, so D_j<=Cr. The other inverse derivative is <=CP^2. For j<=N this gives weight <=CrP^2<=C(Pr)^(3/2)<=C' j^-3/2. After N use beta<=2/P and B(v_j)>=1/beta^2>=P^2/4. The inverse derivative is therefore <=1/(1+cPr) with an absolute c>0. Consequently D_j<=Cr exp(-c' Pr(j-N)) after N, and the same j^-3/2 bound holds for every j>=N since (Pr j)^(3/2) exp(-c' Pr(j-N)) is uniformly bounded. For P=0 the prethreshold estimate applies forever. Thus, for all branches (5), with j=0 for direct branches,

    0<chi'(y)<=C(j+1)^(-3/2), uniformly on J.          (8)

At r=0 this same proof uses P=Q=0 and no threshold.

There is also a uniform bound on the Lipschitz constant of log chi'. Indeed the logarithmic derivative of a single inverse psi at target t is -F''(psi(t))/F'(psi(t))^2. It is uniformly bounded over all real targets: near a pole the ratio is O(distance to pole), at infinity O(|x|^-3), and on the remaining compact set bounded. For an exterior branch at large inverse value v the bound is C/v^3. In the chain for log D_j, every preceding derivative factor is <=1. Before threshold sum C/v_i^3<=C sum i^-3/2; after threshold and before N sum <=C P^3 N, bounded since P<=r; after N use the geometric decay of preceding derivative factors to bound the sum by C P^3/(Pr). The final nonexterior inverse contributes only a bounded term. Hence all branches have uniform log-Lipschitz constant, including the direct ones. By the uniform contraction rho, words of any length have uniform log-Lipschitz constant (geometric series in rho) and uniform ratio of maximum to minimum derivative. These estimates also give uniform log-Lipschitz bounds for D_j on core and bounded exterior inputs.

## 4. Branch defect and exact hole mass

Let eta=1-1/lambda=PQ/lambda. For an exterior start t or a core start y define

    Gamma_sigma(t) = D_infty(t) + eta sum_{j>=0} D_j(t),

where D_infty=lim_j D_j. When eta=0 the second term is defined as zero from the finite telescoping formula even if the series diverges. If P>0, D_infty=0 because the exterior inverse converges to its finite fixed point with derivative <1. If P=0, eta=0 and (6) gives D_infty comparable to Q on bounded inputs; when Q=0 this limit is 0. Using (3), a first entry from the core followed by j exterior inverse steps has total derivative weight over i!=index(sigma)

    W_j = D_j/lambda-D_{j+1}.

Finite telescoping gives sum_{j>=0} W_j=1-Gamma_sigma. Each W_j is nonnegative; hence 0<=Gamma_sigma<=1. For small r and bounded inputs, (6) gives D_j<=C G(v_j) for j>=1. When P>0, sum_{j>=1} G(v_j)=beta-y (or beta-t), by the step identity. Therefore eta sum D_j<=C Q by (7); for P=0 use the limit in (6). Thus

    Gamma_sigma=O(Q), Lip(Gamma_sigma)=O(Q)             (9)

on bounded inputs, including the core. The Lipschitz bound follows from the uniform log-Lipschitz bound of D_j, preserved under positive sums and limits. For the full return sum on J, remove the two exterior inverses at j=0 from (3), and add the two tails j>=1; telescoping gives exactly

    sum_{chi in (5)} chi'(y)
      = 1/lambda - sum_sigma (D_infty^sigma+eta sum_{j>=1} D_j^sigma).       (10)

It is 1+O(r) in Lipschitz norm by (9), strictly less than 1 for r>0 uniformly over y for each fixed parameter: if lambda>1 this follows from 1/lambda; if lambda=1,a!=0 the orientation P=0,Q=r has D_infty>0 uniformly on J by (6).

The holes in J are exactly the core preimages of the two exterior escaping rays, up to points of zero length. For the positive orientation with finite beta, the hole lengths on the left of each pole sum to

    alpha_sigma=sum_i b_i - sum_{i!=m} psi_i(beta)
               =[a+(lambda-1)beta]/lambda
               =A(beta)/lambda,

by (3) and U_+(beta)=beta. In the reflected orientation replace a by -a. Formula (7) and a_oriented=P-Q imply alpha_sigma=P+O(r^3). For P=0 the corresponding hole mass is zero. In particular the unnormalized total hole length is

    |H_J|=r+O(r^3).                                   (11)

The individual intervals adjacent to pole b_i have length c_i P+O(P^2) on that orientation's escaping side, by the local pole expansion and (7), with uniform constants. This also shows their disjointness for small r. No hole is counted on an exterior ray with beta=infinity.

## 5. Exact entropy accounting and the logarithmic loss

Set h_lambda(x)=log(lambda+sum c_i/(x-b_i)^2) and h_0(x)=log(1+sum c_i/(x-b_i)^2), and define unnormalized induced entropy

    E=integral_J sum_{chi} chi'(y) log(1/chi'(y)) dy.

All sums/integrals here are justified by nonnegativity or (8); log powers times chi'^s are summable uniformly for s in a compact neighborhood of 1, using x^s |log x|^k <= C x^s0 for a fixed s0>2/3 smaller than s. The integral of h_lambda along each successful excursion equals log of its derivative expansion. Change variables from the target y to each intermediate orbit point. Each successful initial point in J is counted once; each exterior point t in the nonescaping exterior interval has inverse prefixes psi_i(U_sigma^j(t)), j>=0, i!=index(sigma), with total density sum W_j=1-Gamma_sigma(t). Indeed every such prefix starts in J, stays in that exterior until t and then returns to J; these are all possibilities by the no-switch property outside J. Tonelli and the chain rule therefore give exactly

    E = integral_{J minus H_J} h_lambda(x) dx
        + sum_sigma integral_{R_sigma}^{beta_sigma}
                h_lambda_sigma(t) (1-Gamma_sigma(t)) dt.                (12)

Here R_+=R,R_-=-L and reflected h_lambda on the negative orientation; no countable boundaries affect the formula.

Replace h_lambda by h_0 in (12): 0<=h_lambda-h_0<=epsilon. For PQ>0 the total integration length is <=beta_++beta_- and epsilon times it is O(r), by (7); for PQ=0 the functions coincide. The unperturbed integral over the full real line is H. The missing tails beyond a finite beta contribute O(P) since h_0(t)=t^-2+O(t^-4). In each pole neighborhood,

    h_0(x)=-2 log|x-b_i|+log c_i+O(|x-b_i|^2)

uniformly, using nondegeneracy. From the individual hole lengths c_i P+O(P^2) and sum c_i=1, their integral on this orientation is 2P log(1/P)+O(P), with convention zero for P=0. Summing orientations gives 2r log(1/r)+O(r): the difference between p log(1/p)+q log(1/q) and r log(1/r) is bounded by r log 2. Thus the missing initial-hole entropy loss has coefficient 2.

For the other coefficient, consider an exterior start t>=T with T a fixed large number exceeding every oriented core boundary and twice every pole magnitude, and t<beta. If P>0, (6) and exact speed telescoping give

    Gamma(t)=eta + eta (beta-t)/G(t) (1+O(t^-2)).

Instead of replacing G by a model near its zero, use the exact fixed-point factorization

    G(t)=(beta-t)(PQ+C(t,beta)).
    
By the centered pole condition and a uniform geometric expansion of each denominator,
    
    C(t,beta) = (1/(t beta))(1+O(t^-2)) = (P/t)(1+O(t^-2)),

since t<=beta and beta=1/P+O(P). Consequently

    Gamma(t) = eta + (Q/lambda) t/(1+Qt) (1+O(t^-2)).             (13)

All relative errors are uniform even arbitrarily close to beta. If Q=0, eta=0 and Gamma=0 exactly. If P=0,Q>0, eta=0, G=A+Q, and (6) as j->infinity gives D_infty=Q/G(t)(1+O(t^-2)), which is exactly the same main expression in (13) with lambda=1. If P=Q=0 the defect is zero. On [R_sigma,T], Gamma=O(Q) by (9).

Using h_0(t)=t^-2+O(t^-4), the integral of the error in (13), including eta, costs O(Q+eta). The main term is

    (Q/lambda) integral_T^beta dt/[t(1+Qt)].

For P>0 one can replace beta by 1/P with error O(QP^2) after the Q prefactor; for P=0 the upper limit remains infinity. When Q>0 the integral to 1/P is exactly log(1/(P+Q)) - log T + log(1+QT), also valid for P=0 by taking the upper limit infinity. Multiplication by Q/lambda can be replaced by Q at cost O(r^3 log(1/r)). When Q=0 the entire main term is zero. Thus in either orientation

    integral_{R_sigma}^{beta} h_0(t) Gamma_sigma(t) dt
           = Q log(1/r)+O(r).                         (14)

The two orientations sum to r log(1/r)+O(r). Combining (11)–(14), the key entropy estimate is

    E = H - 3 r log(1/r) + O_K(r).                     (15)

The coefficients 2 and 1 arise respectively from pole-adjacent holes and exterior-run density deficits. This proves their universality across the nondegenerate finite degrees and parameter directions.

## 6. Pressure, Hausdorff dimension, and quantitative eigenfunction control

Affinely normalize J to [0,1] and let chi be the resulting first-return inverses, with w=chi'>0. Their derivative weights are unchanged in the normalized coordinates; write L_s f=sum_chi w^s f(chi). By (8) the sums converge uniformly for s near 1. Word log-Lipschitz distortion is uniform. Set S_n(s)=sup L_s^n 1, I_n(s)=inf L_s^n 1. S_n is submultiplicative, I_n supermultiplicative, and S_n/I_n bounded uniformly in n and parameters for s near 1, so P(s)=lim n^-1 log S_n=lim n^-1 log I_n exists and is continuous and strictly decreasing near 1. Continuity follows from the finite-n brackets and their uniformly bounded log gap divided by n; finite-n sums are continuous by (8). Strict decrease follows from uniform contraction rho.

The zero of P equals the dimension of the coding set when the zero lies in this neighborhood. For P(s)<0 the length-n cylinder cover has sum of s-th powers of lengths tending to zero. For P(s)>0, choose n such that the sum of inf derivatives of n-word branches to power s exceeds 1 (bounded distortion makes this possible), then choose a finite subfamily with the same strict inequality. Give each finite word branch probability proportional to its inf derivative to power s. For every cylinder its product probability is at most its length to power s. At any small length scale stop each path at its first cylinder below that length; uniform distortion and the positive minimum derivative of this finite subsystem give a uniform lower bound on the stopped length relative to that scale. Disjoint interiors then imply that any interval of that scale meets only boundedly many stopped intervals. The probability measure satisfies the Frostman s bound. Taking s on both sides of the zero proves the dimension assertion. Section 2 identifies the Julia dimension with the coding dimension.

By (10), P(1)<0 for r>0, and L_1 1=1+O(r) in Lipschitz norm. At s=1-Cr, the inequality w^s>=w(1+Cr log(1/w)) and w<=rho imply L_s1>= (1-O(r))(1+Cr log(1/rho))>1 for a sufficiently large fixed C. Thus d=1-theta with 0<theta=O(r). At r=0, (10) gives L_1 1=1 and P(1)=0, as used in Section 2.

For r>0 put L=L_d. Since P(d)=0 and S_n/I_n is uniformly bounded, 1/D<=L^n1<=D and these functions have uniformly bounded log-Lipschitz constants. Cesaro averages give, by compactness in C[0,1], a positive Lipschitz eigenfunction h with Lh=h and integral h=1, bounded above and away from zero and with Lipschitz constant uniformly bounded. The telescoping error tends uniformly to zero. We require the stronger estimate h=1+O(r) uniformly.

First, L1=1+O(r) in Lipschitz norm by (10), (8) and theta=O(r). Indeed w^d-w and its Lipschitz constant are bounded by C theta times a summable envelope w_sup^s0 (choose s0>2/3 smaller than d, using bounded log-Lipschitz constants and x^delta log powers bounded). For fixed n, L^n1=1+O_n(r) in Lipschitz norm because L is uniformly bounded on that norm. Normalize the word operator T_n f=L^n f/L^n1. Its word probability weights have uniform log-Lipschitz constant by word distortion; the two distributions at any x,y therefore have common mass at least delta_0>0 uniformly. Coupling their common mass by the same words and using word contraction gives

    osc(T_n f) <= (1-delta_0) osc f + rho^n Lip(f),
    Lip(T_n f) <= C_1 osc f + rho^n Lip(f).

The second bound follows by separating the movement of images from the difference of the weights; the sum of absolute weight differences is <=C_1 |x-y|. On the quotient by constants choose norm osc f+tau Lip(f), first tau sufficiently small that tau C_1<delta_0/2, then n sufficiently large that the rho^n terms yield contraction by some k<1. The choices are uniform over small r and K. The equation h=(L^n1)T_n h shows that h-T_nh has quotient norm O(r), using the already established uniform sup and Lipschitz bounds of h and T_n h. Therefore the quotient norm of h is at most k times itself plus O(r), proving

    h=1+O(r), Lip(h)=O(r).                              (16)

This avoids any assumption of differentiability of the uninduced transfer operator at a parabolic parameter.

## 7. Extracting dimension from the integrated eigenfunction identity

Let ell=R-L. On normalized [0,1], the total hole length is r/ell+O(r^3) by (11), and normalized entropy is E/ell=(H-3r log(1/r)+O(r))/ell. The first-return images are disjoint and fill the complement of the holes up to measure zero, so exact change of variables gives integral L_1 h=integral_{[0,1] minus holes} h. By (16),

    integral(h-L_1h)=r/ell+O(r^2).

Expand L_d-L_1 at exponent 1 using w^(1-theta)=w(1+theta log(1/w))+O(theta^2 w^s0) with a uniform summable log-power envelope (8). Integrate L_dh=h, replace h(chi) by 1 using (16), and use theta=O(r) to obtain

    r/ell+O(r^2)
      = theta (H-3r log(1/r)+O(r))/ell + O(theta^2+theta r).

Multiply by ell (uniformly bounded above and below) and divide. Since H>=2 pi, the inverse denominator expansion is uniform, and r^3 log^2(1/r)=O(r^2). This yields exactly theta=r/H+3r^2 log(1/r)/H^2+O_K(r^2), proving (1).

## 8. Entropy constant and uniform dimension gap away from the cusp

First, weighted concavity of log and the product inequality 1+sum u_i<=prod(1+u_i) for u_i>=0 give pointwise

    sum c_i log(1+1/(x-b_i)^2) <= h_0(x)
          <= sum log(1+c_i/(x-b_i)^2).
    
The elementary integral integral_R log(1+c/x^2) dx=2 pi sqrt(c), by integration by parts on each half-line. Hence the claimed bounds on H. The numerator P of F_0'(z) is monic of degree 2m and strictly positive at every real x (including at the poles, where the one surviving summand is positive), so its zeros are conjugate pairs u_j +/- i v_j with v_j>0. Factoring gives h_0(x)=sum_j log((x-u_j)^2+v_j^2)-2 sum_i log|x-b_i|. Integrate over [-T,T] and pair the m terms arbitrarily. For each pair, the difference between shifted and unshifted integrals of log|x-b|, or log|x-u|, tends to zero as T->infinity, by the explicit primitive x log|x|-x and cancellation of the two endpoint shifts. The remaining integral of log(1+v_j^2/(x-u_j)^2) is 2 pi v_j. The total is absolutely integrable (log singularities at finite poles, O(x^-2) at infinity), proving (2).

Now show that d->1 from below in K forces r->0. The near-cusp implication and strict d<1 there have been proved. Outside the cusp, three elementary uniform upper-dimension bounds suffice.

(i) If lambda>=1+delta for fixed delta>0, both exterior repelling fixed endpoints exist and all nonescaping points lie between them, apart from pole exceptions. The m+1 ordinary inverse branches map this compact interval to itself and contract by <=1/lambda. By (3) and concavity, for any s in (0,1),

    sum psi_i'^s <= (m+1)^(1-s) lambda^-s.

Choose s<1 sufficiently close to 1 depending only on delta,m so that this is <1. Iteration and cylinder covers prove d<=s uniformly. The Julia correspondence follows exactly as in Section 2; no uniform bound on the length of the trapped interval is needed for a dimension bound.

(ii) If 1<=lambda<=Lambda is bounded and |a| is large, reflect to a>0. Fix M>max_i |b_i|+1 uniformly over K and I=[-M,M]. For sufficiently large a, F(M)>M and F(x)>x for every x>=M, hence this exterior escapes. Also F(-M)>M; for targets t<=M, all inverse roots except U_-(t) are in I, while U_-(t)<-M. The nonescaping left exterior eventually enters I except for a possible exterior fixed point and its countable finite preimages (monotone motion as in Section 2). Thus the first-return inverses to I are psi_i(U_-^j(y)), i!=0,j>=0. For x=psi_i(t), i!=0,t<=M, one has x>=-M and sum c_i/(x-b_i)=lambda x+a-t>=a-t-Lambda M>0. Weighted Cauchy-Schwarz gives F'(x)>=(a-t-Lambda M)^2. For t_j=U_-^j(y), y in I, the left inverse equation gives -t_j>= (a-M) sum_{l=1}^j lambda^-l because all its pole contributions to F are positive. All exterior derivative factors are <=lambda^-1. For a>=2(Lambda+1)M, the arithmetic-geometric mean inequality yields

    a-t_j-Lambda M >= (a/2) sum_{l=0}^j lambda^-l
                      >= (a/2)(j+1) lambda^(-j/2),   j>=1,

and the same direct j=0 bound. Therefore every return inverse derivative is <=4/[a^2(j+1)^2]. For a fixed s in (1/2,1) their s-weight sum is <1 for all sufficiently large a, since there are m branches per j. Again cylinder covers give d<=s uniformly.

(iii) It remains to handle a compact range 0<a_min<=a<=a_max (after reflection) and lambda sufficiently close to 1. Use the core J of Section 2, whose geometry is uniformly nondegenerate. In the positive orientation the finite beta is bounded uniformly because G(v)=A(v)-a-epsilon v and a>=a_min; hence exterior derivatives contract geometrically uniformly. In the negative orientation P=q is small, Q=p is bounded above and below by positive constants. Formula (7) remains valid for small P (its proof uses the centered expansion and -G'>=1/v^2 only). Before threshold 1/(2P) the speed bound G>=Q/2 gives v_j>=c j; D_j<=C by (6), and W_j<=C j^-2. The threshold is reached by N=ceil(C/P). After threshold W_j<=CP^2, followed after N by exponential decay exp(-cP(j-N)), because epsilon=PQ>=a_min P. This also gives W_j<=C(j+1)^-2 for all j. For P=0 the prethreshold bound applies forever. These uniform tails imply uniform summability of the first-return weights to every s in a fixed neighborhood of 1. More importantly the lower speed comparison in (6) gives D_j>=c G(v_j) on core inputs, j>=1, with c>0 uniform since parameters and v_1 are in compact sets and separated from the poles. For P>0 small, eta sum_{j>=1} D_j >= c eta(beta-y)>=c'Q; for P=0 the limit D_infty>=cQ. Thus (10) gives a uniform strict gap below 1 in the return derivative sum on this parameter range. By the uniform j^-2 tail bound and continuity of scalar weights in their exponent uniformly on [0,1], the s-weight sum remains <1 for a common s<1 sufficiently close to 1. Cylinder covers yield d<=s uniformly.

For any fixed r_min>0, r>=r_min implies either lambda-1>=r_min^2/8 or |a|>=r_min/sqrt(2). Cases (i)–(iii) cover all such parameters, with a large handled by (ii), bounded a and lambda close to 1 by (iii), and the rest by (i). Hence sup d<1 there. This proves d<1 for all r>0 and the stated necessity of approaching the cusp. It also supplies a check that a large drift cannot create another near-one regime within K.

## 9. Blaschke normalization and exact scope

A finite Blaschke product of degree at least 2 is a rational proper self-map of the disk. If its Denjoy-Wolff point is interior, conjugate it to 0; the boundary angular derivative is the sum of Poisson kernels for its zeros, one of which is zero. That kernel equals 1, and the remaining kernels have a strictly positive minimum for the fixed map. Thus the boundary map is uniformly expanding, repelling periodic points dense in the circle (lift to the increasing degree-D expanding covering, use inverse contraction), and its Julia set is the full circle; d=1. The Julia set is contained in the boundary since the disk and exterior are normality domains. Therefore d<1 requires a boundary Denjoy-Wolff point.

Conjugate that point to infinity in the upper-half-plane model. The resulting rational map is real and preserves the upper and lower half-planes. Every finite pole is real, simple, and has negative residue, since any higher-order pole or a positive simple residue would produce a negative imaginary part in some upper-half-plane direction near that pole. The polynomial part has degree one: infinity is fixed, and a real polynomial leading term of degree >=2 cannot preserve the upper half-plane for every argument angle. Its slope lambda>0 and the multiplier at infinity is 1/lambda<=1 at the boundary Denjoy-Wolff point. Thus lambda>=1 and there are exactly m=degree-1 finite poles, with positive coefficients c_i in the negative-residue notation. Real affine conjugation uniquely normalizes the weighted pole center to zero and total residue to one (translate by weighted center, then scale by square root of total residue), up to a reflection if desired. All Möbius conjugacies preserve Hausdorff dimension on the sphere. The compactness condition K is precisely the nondegenerate normalized pole condition in Section 1. For degree two it is automatic (one pole at zero, residue one); thus the complete quadratic conclusion needs no restriction. For higher degree the normalized pole positions may diverge, collide or residues vanish, so no assertion that all near-one sequences satisfy this compactness assumption is made. The source's full unrestricted all-degree remark is not claimed solved.

## 10. Lean certificate, verification request, and priority

The exact compressed Lean source is sims/BlaschkeGeneral46.lean.gz, Git blob 452dcfee279c8815b0edaf18d899a6cdb317c860; decoded source Git blob 9d7d9b420eb4d8b0838778c9b6d8a7286ccbb5b3. Reproduce by gzip -dc BlaschkeGeneral46.lean.gz > /tmp/BlaschkeGeneral46.lean and lean /tmp/BlaschkeGeneral46.lean using the repository supplied Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Local run exit 0; 21 printed theorem dependencies all [propext, Classical.choice, Quot.sound], no sorryAx. The certificate uses actual recursively defined coefficients of products of linear factors and omitted-factor residue polynomials; proves leading and next coefficients, Vieta root sum conditional on the coefficient equality given by real factorization; proves exact rational finite-pole difference, centered expansion and its lower bound for arbitrary pole lists, speed step and fixed-factor identities, one-pole distortion inequality, arbitrary-length consecutive derivative-loss telescoping and hole-mass and entropy coefficient identities. It is not a Lean formalization of the real/complex dynamical or infinite-dimensional analytic bridges; these are proved above. All asymptotic estimates are analytic rather than numerical.

Request two independent normal persistent nonauthor reviews of the exact manuscript and certificate, specifically (a) first-return geometry and countable exceptional sets, (b) uniform bounds and axes, (c) exterior-density accounting and the logarithmic coefficient, (d) pressure/eigenfunction and uniformity away from cusp, (e) source/priority and degree scope. The previous A46 quadratic proof is a special case and provides no independent review credit for this author extension. Do not increment the original verified count without the gates, and do not double count overlapping source scopes. The broad Boole MO source remains priority HOLD.
