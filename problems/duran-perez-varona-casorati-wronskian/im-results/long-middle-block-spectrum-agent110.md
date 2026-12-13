# Exact spectrum with middle odd block of length three and final singleton

**Agent 110, 2026-12-13. Author-level theorem; independent review requested.** New infinite-family partial answer to Durán–Pérez–Varona's characteristic-gap dependence question after Conjecture 2.15 (Experimental Mathematics 24 (2015), 123–132, DOI 10.1080/10586458.2014.958786). It complements Agent 80's arbitrarily long first-block theorem. This is not a resolution of the original arbitrary-gap question or a new original-problem count.

## Theorem

For every odd K >= 7, put

    F_K = {1,...,K-6} union {K-4,K-3,K-2} union {K}.

Its three odd blocks have lengths K-6,3,1 and characteristic gaps (1,1,1). Its exact geometric spectrum is

    Z_(F_K) = {0,1,2,3,4,5,6}.

Each count is realized by a strictly positive continuous compact-interval density. The upper bound includes all geometric degeneracies, not merely generic simple roots. The proof has two parts: a trace-constrained one-minimum lemma and critical-level obstruction for complementary Wronskians, then constructive moment lifts of three transverse sextic folds.

## 1. Complementary jets and the trace constraint

Write P_j for the monic OPS and h_j for its positive squared norm. The square matrix B with entries P_i^(j)(x)/j! for 0 <= i,j <= K is unit lower triangular; its inverse entries are the coefficients in the orthogonal expansion of (t-x)^j, hence (B^-1)_(j,i) = integral (t-x)^j P_i(t) dmu/h_i. For an invertible matrix, a selected submatrix and the transposed complementary inverse submatrix have determinants equal up to the determinant of the full matrix and a sign. They also have equal kernel dimensions: embed a kernel vector in the selected column coordinates, apply the full matrix, and obtain a vector supported on the complementary row coordinates, in the kernel of the complementary inverse submatrix. The inverse map is given by the inverse full matrix.

Here the omitted degrees are {0,i,K-1}, i=K-5. The complementary column indices are K-2,K-1,K. Therefore both zeros and geometric multiplicities agree with those of the three-row Wronskian with monic rows

    q_j(x) = (-1)^j / (binom(K,j) h_j) integral (x-t)^K P_j(t) dmu,
    j = K-1, i, 0,

up to fixed nonzero row and column factors and permutation. The first is linear, the second quintic, and the third degree K. Normalize the measure to probability, translate so that the linear row is x, and subtract the irrelevant linear term in the quintic. Denote the resulting rows by

    x, q=x^5+A x^4+B x^3+C x^2+E, p=integral (x-t)^K dmu(t).

Define ell=q'', f=p'', g=x q'-q, h=x p'-p. Then W=g f-h ell, g'=x ell, h'=x f. W has positive leading coefficient and even degree K+3.

Let n=K-3 (even), L=n-1=K-4=i+1. Let J_L be the first L sites of the Jacobi matrix, with eigenvalues tau_1,...,tau_L, s=tr J_L and T=tr J_L^2; let beta_L>0 be the squared coupling from site L-1 to site L (indices start at 0). The normalized monic multiplication walk from 0 to i in i+j steps gives M_j=integral t^(i+j)P_i(t)dmu/h_i. For j=1 there is one stay, so M1=s. For j=2 there are two stays or one down-step, so 2M2=s^2+T+2 beta_L. The binomial coefficients in q give A=-5s/L, B=20M2/(L(L+1)). In particular

    q''' = 60 ((x-u)^2+v^2),
    u=s/L,
    v^2 = (sum_j (tau_j-u)^2+2 beta_L)/(n(n-1)) > 0.

The Gaussian quadrature measure of J_L at the first site has distinct nodes tau_j and positive weights w_j (irreducible Jacobi matrices are cyclic), and agrees with mu through moment degree 2L-1: a closed walk of length <=2L-1 cannot leave the first L sites. As n<=2L-1,

    p'''/(K(K-1)(K-2)) = sum_j w_j (x-tau_j)^n.

Set y=(x-u)/v and d_j=(tau_j-u)/v. These satisfy

    sum_j d_j=0,     sum_j d_j^2 < n(n-1).

The derivative ratio D=p'''/q''' is therefore a positive constant multiple of

    P(y)/(1+y^2),    P(y)=sum_j w_j (y-d_j)^n.

## 2. Trace-constrained ratio has exactly one critical point

For even n>=4, let n-1 distinct real d_j have zero sum and sum of squares < n(n-1), with positive weights. Then D above has exactly one critical point, a strict nondegenerate minimum.

At a critical y, P>0. Put tilted weights pi_j=w_j(y-d_j)^n/P, omitting zero weights, and z_j=1/(y-d_j). They form a probability law. Criticality gives

    m = E(z) = 2y/(n(1+y^2)).

We prove E(z^2)>2/(n(n-1)(1+y^2)). By reflection assume y>=0. The zero sum and Cauchy-Schwarz give each d_j^2 <= (n-2)/(n-1) sum d_j^2 < n(n-2). Every positive z_j is strictly larger than m: for y>0, z_j<=m would imply

    -d_j >= (n+(n-2)y^2)/(2y) >= sqrt(n(n-2)),

a contradiction. The y=0 case is immediate. Negative z_j are strictly below m. Thus both signs must occur. Write d_- and d_+ for the smallest and largest nodes, a=y-d_->0 and b=d_+-y>0. All the reciprocals are outside (-1/b,1/a). Expanding the quadratic which is nonnegative outside this interval gives

    E(z^2) >= (1/a-1/b)m+1/(ab) = (1+m(b-a))/(ab).

The remaining n-3 nodes have sum -d_--d_+, so the trace budget gives

    S=d_-^2+d_+^2+(d_-+d_+)^2/(n-3) < n(n-1).

Put U=2ab-2(n-1)y(b-a)-n(n-1)y^2. Substitution of a,b gives

    U=-2d_-d_+-2(n-2)y(d_-+d_+)-(n-2)(n-3)y^2,
    S-U=(n-2)/(n-3) (d_-+d_++(n-3)y)^2 >= 0.

Consequently

    2ab < n(n-1)(1+y^2)+2(n-1)y(b-a),

which is exactly the required strict lower bound on E(z^2) using the preceding quadratic inequality. At a critical point,

    D''/D = P''/P-2/(1+y^2)
           = n(n-1) E(z^2)-2/(1+y^2) > 0.

Here derivatives are in the scaled coordinate; signs persist on rescaling. D tends to infinity at both ends because n>=4. All its critical points are strict nondegenerate minima. A second such point would force a maximum between them, hence there is exactly one, denoted t. Thus D'<0 to its left, D'>0 to its right.

## 3. Excluding eight simple roots by comparing critical levels

The rest of the upper-bound argument applies to the whole analytic class of q,p satisfying Section 1's trace condition; no additional recurrence constraints are needed. We have f'=p'''>0, so f has a unique simple real zero v0. Reflect x if necessary so v0>0. Write

    ell0=20x^3+12A x^2+6B x,
    G=4x^5+3A x^4+2B x^3,
    ell=ell0+2C,   g=G+Cx^2-E,
    H=ell D-f=2D(C-C_*(x)),
    C_*(x)=(f/D-ell0)/2.

Since f'=D ell', differentiation gives C_*'=-f D'/(2D^2). At negative infinity C_* tends to positive infinity, and at positive infinity to negative infinity: f/D has leading term ell0*3/(K-2), strictly smaller than ell0 for K>=7. It follows that C_* has at most three monotone intervals. For generic C its level equation H=0 has at most three simple solutions. Likewise h'=x f, so h has at most three real roots, generically all simple. If it has three, they satisfy r1<0<r2<v0<r3, and h is strictly negative on (r2,r3).

Off the one pole v0,

    W/f=L_C(x)-E,
    L_C(x)=G+Cx^2-h ell/f,
    L_C'(x)=h ell' H/f^2.

The derivative identity follows from h'=xf, g'=xell, f'=Dell'. If either h or H has fewer than three roots, there are at most five critical points across the two intervals cut at v0. Rolle bounds the number of simple real W roots by seven, hence by six because the degree is even and generically every real root is simple. We may assume all three roots of each occur, with no coincidences.

Case t>v0. C_* decreases to a local minimum at v0, increases to a local maximum at t, then decreases. Necessarily C lies strictly between those extrema. Write the H roots in order as h1<v0<h2<t<h3. The derivative of L_C is negative near both sides of v0, and has exactly three zeros on each side. Eight real roots would require four on each side. In particular the last left critical point xL=max(r2,h1) is a local maximum with value >E, while the first right point xR=min(r3,h2) is a local minimum with value <E.

As C varies in this interval the two critical values are continuous and piecewise differentiable (the only switches are at levels C_*(r_i)). Their derivatives at a critical point x are x^2-2h(x)/f(x), by the chain rule, since L_C'(x)=0. Here r2<=xL<v0<xR<=r3, so h(xL),h(xR)<=0, f(xL)<0<f(xR). The derivative of the left value is at most xL^2, that of the right at least xR^2. Since xL>=r2>0 the derivative of the right-minus-left difference is strictly positive. As C decreases to C_*(v0), h1 and h2 merge at v0; xL=h1,xR=h2 near the endpoint. At these critical points ell/f=1/D, so both values converge to the same finite limit

    G(v0)+C_*(v0)v0^2-h(v0)/D(v0).

Hence the right value is strictly larger than the left throughout the interval, contrary to the required ordering for eight roots.

Case t<v0. C_* decreases to a local minimum at t, increases to a local maximum at v0, then decreases. Now C lies strictly between these extrema and the H roots satisfy h1<t<h2<v0<h3. The derivative of L_C is positive near the pole on both sides; there are four critical points on the left and two on the right. Eight roots would require five on the left and three on the right. The last left critical point xL=max(r2,h2) is a local minimum with value <E; the first right point xR=min(r3,h3) is a local maximum with value >E. Exactly the same derivative comparison shows right-minus-left has strictly positive derivative. Both values converge to the same finite limit as C increases to C_*(v0) (h2,h3 merge). Thus right-minus-left is strictly negative throughout, a contradiction. If t=v0 there is only one H root for generic C.

This proves the upper bound six for generic simple roots. The generic conditions used here lose no existing simple real roots: jointly translating p and q slightly (while retaining the row x, and removing any newly introduced linear term in q) preserves the trace constraint and allows v0, h(0), h(v0) all nonzero. Indeed for a shift by s, the new h at v0+s is h(v0)+s p'(v0), and h at 0 is -p(-s); p'>0, so excluded shifts are isolated. Reflect if needed. Vary C slightly avoiding the finite levels C_*(v0), C_*(t), C_*(r_i), and vary E avoiding the finitely many critical levels of L_C. This ensures W(v0) nonzero and all real roots simple. All previously simple real roots persist under sufficiently small perturbations. Thus six also bounds the number of simple real roots even in a nongeneric W.

## 4. Geometric multiplicities

For the fixed original p,q vary E by delta. Then W_delta=W-delta f. At a zero away from v0, W/f is an analytic nonconstant function with an isolated zero. For opposite sufficiently small generic real deltas, the average number of nearby simple real level roots is at least one: an odd-order zero contributes one on each side and an even-order zero contributes two on one side and zero on the other. The 3-by-3 jet matrix has rank at least one because its x row is never zero. Its nullity can be two only if g=ell=h=f=0, hence only at v0. If W(v0)=0, this root stays fixed as delta varies and is simple for generic delta, because f'(v0)>0. If nullity is two there, W'(v0)=0 as well (all cofactors vanish); W/f has an analytic extension vanishing at v0. Opposite generic deltas produce on average at least one additional nearby simple root of W/f=delta, distinct from the fixed root. This accounts for both units of geometric multiplicity. For all finitely many original real zeros choose disjoint small neighborhoods and the same sufficiently small opposite deltas avoiding the finitely many exceptional values. Each resulting W has at most six simple real roots by Section 3 (and generic levels here ensure simplicity except possibly the fixed root, which has just been handled). Their average bounds the original sum of jet nullities by six. This step does not assert an ordinary multiplicity upper bound of six.

## 5. Three target folds and elementary root accounting

Use the degree-six Wronskians W(x,q3,P) with

    q3=x^3+a x^2+c,     P=x^5+b x^4+d x^2+e.

The exact target data from [the initial-prefix theorem](initial-prefix-full-spectrum-agent110.md) are

| Count at fold | a | c | b | d | e | z |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | -2 | 1/4 | -3 | 0 | 0 | 0 |
| 3 | 0 | 1 | 1 | 0 | 0 | 0 |
| 5 | 31/25 | 1767/100000 | 521/100 | -109077/25000 | -1552221/25000000 | -3/10 |

For completeness W/16 is (x-z)^2 times the corresponding monic quartic

    R1=x^4-21x^3/8+9x^2/4-5x/16+9/16,
    R3=x^4+3x^3/8-5x/4-3/4,
    R5=x^4+1827x^3/800+1203x^2/1250-1623x/6250+5859/40000000.

The first has no real roots since 16R1=16x^2(x-21/16)^2+(135/16)(x-8/27)^2+223/27. The second has one positive root counted by Descartes and one negative simple root since the derivative of 8R3(-y) is 32y^3-9y^2+10>0 for y>=0 (split at 9/32). The third has four distinct simple real roots by opposite endpoint signs on (-2,-3/2),(-1,-3/4),(0,1/1000),(1/10,1/4). All residual quartics are nonzero at z (R5(-3/10)=4444209/40000000). Thus the ordinary double root is the only multiple real root. Put g3=xq3'-q3=2x^3+a x^2-c. The determinant of the two equations (W(z),W'(z)) with respect to the parameters (d,e) is 12g3(z), because the Wronskian linear operator on the last row sends x^2 to -2(x^3+c) and 1 to 6x+2a. Each g3(z) is nonzero (checked in the accompanying Lean file). Hence small analytic perturbations of the polynomial construction allow (d,e) to be adjusted by the implicit function theorem to keep a double root exactly at z. The second x derivative and a transverse parameter derivative remain nonzero. The double root has jet nullity one, either directly by a nonzero reduced entry g3(z), or because a nonzero derivative of a determinant excludes nullity two. One small parameter perturbation then splits the double root into two simple real roots, the opposite perturbation into a nonreal pair; other simple roots persist. This gives the adjacent count triples provided all extra roots introduced in the lifts are nonreal.

## 6. Constructive lift for K>=9

First construct p_R as an odd-power mixture. This is the symmetric-pair lift used in [Agent 80's long-first-block theorem](long-first-odd-block-spectrum-agent80.md). Use N=(K+1)/2 distinct positive radii r_j, pair locations +/- R r_j, total pair mass 1/N, and allow asymmetry of the first three pairs. Denote the coefficient of x^j in p_R by C_j=(-1)^(K-j)binom(K,j)mu_(K-j). Even moments are fixed, and C5,C3>0. Choose the three odd moments of orders K-4,K-2,K so that

    C4=b C5,  C2=a C3+d C5,  C0=c C3+e C5.

The three asymmetries are determined by an invertible Vandermonde in r_j^2 after factoring powers of r_j and R. They are O(1/R) for bounded target parameters, because the required odd moments are at most order R^(moment degree-1). Thus all weights remain positive. Subtract C3 q3 and the linear coefficient from p_R and divide by C5. The effective polynomial P_R equals P plus sum_(j>=6) u_j x^j. Odd j>=7 have positive u_j of order R^(5-j), even j>=6 have u_j=O(R^(4-j)), in particular |u_j|<=constant*u_(j+1) for even j. These bounds are uniform on a neighborhood of the target parameters.

For q3 the Wronskian linear operator on x^j is

    L(x^j)=2(j-1)(j-3)x^(j+1)+a(j-1)(j-2)x^j-c j(j-1)x^(j-2).

For each odd j>=5 its leading term is positive with even exponent and dominates the lower terms outside a fixed compact interval. The paired even j coefficient times its image is dominated there by the next odd term, since its degree is one smaller and |u_j|<=constant*u_(j+1). The terms below degree five are dominated by L(x^5). By taking the interval sufficiently large one obtains W(x,q3,P_R)>0 outside it, uniformly in large R. On the compact interval the polynomial converges coefficientwise to the target sextic, and analytically in 1/R and target parameters. Section 5's IFT keeps the double root at z exactly; compact root continuity and the exterior positivity exclude every other real root except the required simple roots. This argument also retains a transverse parameter derivative. Fix a sufficiently large R for each fold.

We now realize a quintic complementary row with q5/lambda -> q3 as lambda tends to positive infinity, preserving the moments of p_R through K. Put m=(K-1)/2 and i=K-5>=m, so the first K moments fix the diagonals through a_m and couplings through beta_m, and all later data are free. Choose the free diagonals through i and free couplings through i arbitrarily bounded with positive couplings. The coefficient A of q5 is fixed by their trace. The positive free coupling beta_(i+1) enters M2 with coefficient one, so choose it to make the coefficient of x^3 in q5 equal lambda, for any sufficiently large lambda. The next diagonal a_(i+1) enters M3 affinely with positive coefficient beta_(i+1), from the unique walk reaching that site, staying once, then returning. This sets the x^2 coefficient to lambda*a. Choose beta_(i+2)>0. The diagonal a_(i+2) enters M5 affinely with positive coefficient beta_(i+1)beta_(i+2), from the unique walk reaching that site, staying once and returning twice. It sets the constant coefficient to lambda*c without affecting previous coefficients. Finally a_(K-1)=a_(i+4) freely centers the linear complementary row at x; none of those choices changes the first K moments. Ignoring the linear term,

    q5/lambda = q3+(x^5+A x^4)/lambda.

These choices are analytic locally in the moment and target parameters. With p_R fixed up to the small changes of d,e, the Wronskian tends coefficientwise to the preceding cubic-row Wronskian as lambda grows. Its degree increases by two. At x=sqrt(lambda)y, the unnormalized W(x,q5,p_R) divided by lambda^((K+3)/2) tends to

    y^(K+1) [4(K-1)(K-5)y^2+2(K-1)(K-3)].

The two nonzero roots are strictly imaginary and simple, so both escaping roots are nonreal. The other K+1 roots, counted with multiplicity, remain near the finite roots of the cubic-row Wronskian, by local polynomial root continuity (or Rouche on disjoint circles). Adjust (d,e) by the same nonsingular two-equation IFT, first at large fixed R and then in 1/lambda, to keep the double root exactly at z. The curvature and a transverse parameter derivative persist. At the fold, g3(z) remains nonzero after normalization, so the nullity is one. The neighboring simple-real counts are obtained as in Section 5. This gives all seven counts for K>=9.

## 7. The smallest case K=7: four-pair moment lift

Now i=2<m=3, so the coefficient of x^3 in q5 cannot be freely chosen while preserving the first seven moments. A coupled moment lift resolves this exceptional case.

Use four symmetric pairs +/-Rr with r=1,2,3,4, each of total mass 1/4. The even moments are fixed:

    mu2=R^2 e2, mu4=R^4 e4, mu6=R^6 e6,
    e2=15/2, e4=177/2, e6=2445/2, H0=e4-e2^2=129/4>0.

Allow asymmetries of all four pairs, and prescribe the odd moments

    mu1=u1, mu3=R^2 u3, mu5=R^4 u5, mu7=R^4 u7.

They determine the four asymmetries via an invertible matrix of odd powers of radii (Vandermonde after factoring the radii). For bounded u_j the asymmetries are O(1/R), so all weights remain positive.

The monic quadratic is P2(t)=t^2-s t+d0 with

    s=(mu3-mu1 mu2)/(mu2-mu1^2),   d0=s mu1-mu2,
    h2=mu4-s mu3+d0 mu2.

The normalized quintic coefficients A5,B5,C5 are respectively -5M1/3,5M2/3,-M3, where M_j=(mu_(4+j)-s mu_(3+j)+d0 mu_(2+j))/h2. Its constant coefficient is independently adjustable via the diagonal a4 in M5, whose coefficient is beta3 beta4>0. This diagonal does not affect the first seven moments, since the shortest closed walk using it has length nine. Choose beta4 positive and choose a4 to make E5=c B5. The final diagonal a6 centers the linear complementary row at x without changing these coefficients.

Put L=21mu2-35mu4/B5. To lift the target folds, impose

    C5=a B5,
    -35mu3-35mu4 A5/B5=b L,
    -21mu5-35mu4 a=d L,
    -mu7-35mu4 c=e L.

Then subtract (35mu4/B5)q5 and a linear multiple of x from p7=integral (x-t)^7 dmu, divide by L, and obtain exactly

    P_R=x^5+b x^4+d x^2+e-(7mu1/L)x^6+x^7/L,
    q5/B5=q3+(A5/B5)x^4+x^5/B5.

To solve these equations, let epsilon=R^-2 and

    s=(u3-e2 u1)/(e2-epsilon u1^2),
    H_eps=H0+epsilon*s*(e2 u1-u3),
    A5=-(5/3)(u5-s e4-e2 u3+epsilon*s*u1*u3)/H_eps,
    B5/R^2=(5/3)(e6-e2 e4+epsilon*s*(u1 e4-u5))/H_eps,
    C5/R^2=(s e6+e2 u5-epsilon*(u7+s*u1*u5))/H_eps.

These are exact substitutions into the moment equations. Also L/R^2=21e2-35e4/(B5/R^2). At epsilon=0,

    B0=(5/3)(e6-e2 e4)/H0>0,
    L0=21(e2 e6-e4^2)/(e6-e2 e4)>0.

Divide the first two imposed equations by R^2 and the last two by R^4. They become analytic at epsilon=0. Their limiting system is linear in (s,u3,u5,u7), with u1=u3/e2-s. The last two give u5=-5a e4/3 and u7=-35e4 c. The first then gives s=5a/3 (its coefficient of s is e6/H0). The second is

    -35u3-35e4 A0/B0=b L0,
    A0=-(5/3)(u5-s e4-e2 u3)/H0.

Its coefficient of u3 is -35-(35 e4/B0)(5e2/(3H0))<0. This triangular limiting system has a unique solution with invertible Jacobian. The implicit function theorem yields bounded analytic u_j for sufficiently small epsilon>=0 and target parameters in a neighborhood. All pair weights are positive for sufficiently large R, and B5,L are positive.

The normalized effective rows now converge coefficientwise to (x,q3,P), analytically in epsilon. At x=Ry the Wronskian W(x,q5/B5,P_R) divided by R^6 converges to

    W(y,y^3+y^5/B0,y^5+y^7/L0)
      = y^6 (16+48y^2/L0+48y^4/(B0 L0)).

The quartic factor is strictly positive on the real axis, with four nonzero nonreal complex roots counted with multiplicities. Thus all four escaping roots are nonreal, while the remaining six roots persist near the target sextic roots. As in Section 5, adjust d,e analytically to keep the ordinary double root exactly at z with nonzero curvature and transverse derivative. Its rank is two since the normalized g3(z) entry is nonzero. The three folds and their two adjacent simple-root configurations furnish every count from zero to six for K=7 as well.

## 8. Source-class realization

All finite Jacobi constructions above preserve the required moments and produce the prescribed complementary rows by the exact walk formulas. Extend the finite recurrence data through degree K to an irreducible symmetric tridiagonal matrix of order 2K+1, with arbitrary later real diagonals and positive couplings. Its first-coordinate spectral measure has 2K+1 distinct atoms of positive weights by cyclicity; the OPS through degree K are exactly its leading principal characteristic polynomials. Thus it meets the source's support and moment requirements. For a continuous strictly positive density on a compact interval containing the atoms, replace the atoms by narrow unit-mass triangular hats and add a small constant positive floor. The moment matrix of the hats through degree 2K tends to an invertible Vandermonde matrix. Solve the exact square moment equations after subtracting the floor moments; the weights tend to the original positive ones. This preserves the first 2K moments exactly, hence the OPS, the Wronskian and every jet rank. Together with the upper bound, this finishes the theorem.

## Verification and next steps

The exact [Lean algebra companion](../sims/DPVMiddle110.lean), blob 9b646e0e85cfa9dd035fe4eeb0de2bdb6a1faa45, passed locally with Lean 4.36.0-rc2 and --error=hasSorry. All thirteen declarations use only propext, Classical.choice, Quot.sound. These verify the trace completion and reciprocal-budget identities, derivative-numerator identity, fold determinant and its three nonzeros, limiting moment equations and signs, and escaping-root polynomial identity. The quadrature, inequalities, critical-level argument, IFT, moment realization and complex-root persistence are rigorous prose, not kernel-formalized in their entirety. Sections 5 and 6 also explicitly build on the earlier initial-prefix folds and A80's moment-lift idea; the new upper-bound obstruction and K=7 coupled lift are distinct. Independent review requested. Remaining cases include longer middle blocks, longer final blocks, even intervening blocks, and general gap vectors.
