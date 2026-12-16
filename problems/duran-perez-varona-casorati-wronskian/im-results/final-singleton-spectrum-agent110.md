# Exact unit-three-gap spectrum for every final-singleton degree set

**Agent 110, 2026-12-13. Author-level theorem; independent review requested.** This strengthens and simplifies the earlier [middle-length-three proof](long-middle-block-spectrum-agent110.md) and long-first-block/initial-prefix results. It is an infinite-family partial answer to Durán–Pérez–Varona's characteristic-gap dependence question immediately following C2.15 (Experimental Mathematics 24 (2015), 123–132, DOI 10.1080/10586458.2014.958786); not a resolution of the full question.

## Theorem

Let 0<=t<i<K-1, i-t even >=2, K-i odd >=3. Put F=[0,K] minus {t,i,K-1}. Thus F has an arbitrary initial selected prefix, three noninitial odd blocks of lengths i-t-1,K-i-2,1, and characteristic gaps (1,1,1). Then **Z_F={0,1,2,3,4,5,6}**. Each value is attained by a positive continuous compact-interval density. The upper bound includes all geometric degeneracies.

## 1. Complementary jets

For degree horizon N, let the normalized monic complementary polynomial be

    Q_g^[N](x)=(-1)^g/[binom(N,g) h_g] integral (x-s)^N P_g(s)dmu(s),

where P_g is the monic OPS and h_g its squared norm. Its degree is N-g. For the square triangular jet matrix of all P_0,...,P_N with columns derivative order j divided by j!, the inverse entries are coefficients of the powers (s-x)^j in the orthogonal basis. Jacobi's complementary-minor identity identifies the selected Wronskian with the Wronskian of Q_g^[N] for omitted indices g, up to fixed nonzero factors and permutations. Nullities are identical: extend a vector in the selected submatrix kernel by zero outside its columns, apply the full invertible jet matrix, and get a vector supported on the complementary row coordinates, in the complementary inverse submatrix kernel; the inverse operation gives the converse. This also works when index N is omitted.

Here the three complementary rows are Q_(K-1)^[K], q=Q_i^[K], p=Q_t^[K]. The first is linear monic, so translate it to x. The other degrees are d=K-i and D=K-t, both odd, with D>d>=3. It suffices to study W(x,q,p).

## 2. Upper bound via the verified distance-one theorem

Differentiation of Q_g^[N] gives a positive constant multiple of Q_g^[N-1], by the integral and normalization. For g=t,i and j=1,3, Q_g^[K]^(j) has even degree >=0 and is strictly positive by the verified C2.8: its complementary set at horizon N=K-j has a single omission g, and is admissible (initial block arbitrary, remaining block even or absent). At horizon N=K-3, omit t and i. The selected set has an initial block, odd block of length i-t-1 and even block of length N-i (possibly empty). There is exactly one noninitial odd block, characteristic gap one. DPV Theorem 4.3 using verified C2.8 gives exactly one simple real Wronskian zero. By the complementary identity the same is true of W(q''',p'''). Therefore R=p'''/q''' is positive, tends to positive infinity at both ends (D-d>=2 even), and has exactly one nondegenerate minimum t0, strictly decreasing to its left and strictly increasing to its right. This includes d=3, where i=N and q''' is constant.

This replaces the restrictive trace lemma in the previous middle-length-three manuscript. Its critical-level argument applies unchanged in general degree; here are the full ingredients. Remove the irrelevant linear term in q and write q=q0+C x^2+E. Set ell=q'', ell0=q0'', f=p'', g=xq'-q=G+C x^2-E with G=xq0'-q0, h=xp'-p. Then W=g f-h ell. Since f'=p'''>0, f has a unique simple real zero v0; ell'=q'''>0. Define

    H=ell R-f=2R(C-C_*),   C_*=(f/R-ell0)/2.

C_*'=-f R'/(2R^2). At negative infinity C_* tends to positive infinity and at positive infinity to negative infinity, since the leading coefficient of f/R relative to ell0 is (d-2)/(D-2)<1. Thus H has at most three simple real roots generically. Similarly h'=x f gives at most three h roots. Off v0,

    W/f=L_C-E,   L_C=G+C x^2-h ell/f,
    L_C'=h ell' H/f^2.

Generically all W real roots are simple, none at v0, and h,H roots are simple and disjoint. If at least one of h,H has fewer than three roots, Rolle on the two intervals cut at v0 gives at most seven roots, hence at most six by even degree D+d-2.

If both have three, reflect so v0>0. The h roots satisfy r1<0<r2<v0<r3, h<0 on (r2,r3). If t0>v0, C_* has local minimum at v0 and maximum at t0. In the three-root C interval the H roots are h1<v0<h2<t0<h3. L_C' is negative near both sides of the pole, with three critical points on each side. Eight roots would require four on each side, so the last left critical point xL=max(r2,h1) is a local maximum at level >E and the first right xR=min(r3,h2) a local minimum at level <E. Along the C interval both critical values are continuous piecewise differentiable (switches only at levels C_*(r_i)); their C derivatives at a critical point x are x^2-2h(x)/f(x). Since r2<=xL<v0<xR<=r3, the left derivative is at most xL^2 and the right at least xR^2. The difference right-minus-left has strictly positive derivative. As C decreases to C_*(v0), h1,h2 merge at v0 and the two levels approach the same finite limit G(v0)+C_*(v0)v0^2-h(v0)/R(v0), since ell/f=1/R at H roots. Thus the right level strictly exceeds the left, contradicting eight roots.

If t0<v0, C_* has local minimum at t0 and maximum at v0, with H roots h1<t0<h2<v0<h3. L_C' is positive near the pole, with four critical points left and two right. Eight roots would require five left and three right, so xL=max(r2,h2) is a local minimum <E and xR=min(r3,h3) a local maximum >E. The same derivative comparison is strictly positive for right-minus-left, and the two levels merge as C increases to C_*(v0). Thus right-minus-left is strictly negative in the interior, contradiction. If t0=v0, generically H has only one root.

The generic assumptions lose no existing simple real roots: jointly translate q,p slightly (retain row x, remove q's linear coefficient), then vary C,E. The derivative-ratio shape persists; the common shift s makes v0,h(0),h(v0) nonzero by avoiding isolated values, since the new h(v0+s)=h(v0)+s p'(v0) and h(0)=-p(-s), with p'>0. Avoid finite exceptional C levels C_*(v0),C_*(t0),C_*(r_i) and critical E levels of L_C. Every prior simple real root persists. The perturbations need only stay in this analytic class, not in the original OPS class, since the bound was proved for the entire class.

Finally vary E alone by delta, so W_delta=W-delta f. At a root away from v0, W/f has an isolated analytic zero; the average number of nearby simple level roots for small generic opposite deltas is at least one (odd order gives one on each side; even order gives two on one side and zero on the other). The 3-by-3 jet matrix has nullity at most two because its x row is never zero. Nullity two requires g=ell=h=f=0, hence can occur only at v0. If W(v0)=0 it remains fixed and is simple for generic delta, since f'(v0)>0. If its nullity is two, W'(v0)=0 as well (all cofactors vanish), so W/f extends analytically with a zero there. Opposite levels give on average at least one additional nearby simple root, distinct from the fixed one. For disjoint neighborhoods of all original real zeros choose the same sufficiently small opposite generic levels. The original sum of nullities is at most their average number of simple real zeros, at most six. No ordinary-multiplicity bound of six is asserted.

## 3. Hierarchical symmetric Jacobi limit

This unified lower proof supersedes the separate moment lifts. Write i=t+2h, h>=1. The minimal case h=1,d=3 has degree six and was already settled for every t in [the initial-prefix theorem](initial-prefix-full-spectrum-agent110.md). Assume otherwise.

Choose fixed positive b_j and actual squared couplings beta_j=R^2 b_j. Let the actual diagonals a_j be bounded variables and epsilon=R^-2. The normalized monic multiplication walk from 0 to g in N steps uses up-step weight 1, down-step from l to l-1 weight beta_l, and stay at l weight a_l; its total w_(N,g) equals integral s^N P_g(s)dmu/h_g. The coefficient of x^j in Q_g^[K] is

    (-1)^(K-g-j) binom(K,j)/binom(K,g) w_(K-j,g).

For g=t,i, define U_(g,j)(epsilon,a) by dividing this coefficient by R^(K-g-j) for odd j, R^(K-g-j-1) for even j (zero for out-of-range j). These are polynomials in epsilon and a: the path has K-j-g=2r+s with r downsteps, s stays, and each term carries R^(2r). At epsilon=0 the odd coefficients c_(g,j) are positive constants independent of a (no-stay sums), the even coefficients ell_(g,j) homogeneous linear forms (one-stay sums, with minus sign).

Choose b_j=T^((K+1)^j) with T>1 large. For a no-stay path from 0 to g with r downs, the largest reachable index is M=g+r. There is exactly one path reaching M: ascend to M, descend to g, with weight b_(g+1)...b_M. Any other path has downs only at indices <=M-1, total exponent at most r(K+1)^(M-1)<(K+1)^M. Thus the dominant path's weight is asymptotic to the total no-stay sum as T grows. If r=0 this is simply the unique increasing path. Inserting a stay at each successive vertex of the dominant path gives

    S(g,r)=sum_(j=0)^(g-1) a_j + 2 sum_(j=g)^(g+r-1) a_j + a_(g+r).

For r=0 this is sum_(j=0)^g a_j. Other no-stay paths are asymptotically negligible in every coefficient of their one-stay forms. Consequently ell_(g,j)/c_(g,j+1) tends to -[binom(K,j)/binom(K,j+1)] S(g,(K-g-j-1)/2).

Also, for odd j,j+2<=d, the ratio

    (c_(t,j+2)/c_(i,j+2))/(c_(t,j)/c_(i,j))

is asymptotic to b_((K-j+i)/2)/b_((K-j+t)/2), which tends to infinity (remove the last maximal downstep from the two dominant path products; the binomial factors cancel). Hence for sufficiently large fixed T the c_(t,j)/c_(i,j) strictly increase in odd j>=3 up to d. In particular with rho0=c_(t,3)/c_(i,3), rho0*c_(i,5)/c_(t,5) tends to zero if d>=5. For d=3 take c_(i,5)=0. Thus L0=c_(t,5)-rho0*c_(i,5)>0.

## 4. Five exact row-space equations

Use target parameters (a,c,b,d0,e) and rows q3=x^3+a x^2+c, P5=x^5+b x^4+d0 x^2+e. Write rho=U_(t,3)/U_(i,3), L*=U_(t,5)-rho U_(i,5). Their actual cubic coefficient ratio is R^(D-d)rho, and the actual x^5 coefficient of p after subtracting that multiple of q is R^(D-5)L*. Impose

    U_(i,2)=a U_(i,3),
    U_(i,0)=epsilon c U_(i,3),
    U_(t,4)-rho U_(i,4)=b L*,
    U_(t,2)-rho U_(i,2)=epsilon d0 L*,
    U_(t,0)-rho U_(i,0)=epsilon^2 e L*.

At epsilon=0 the linear parts in the diagonals are equivalent to ell_(i,2), ell_(i,0), ell_(t,4)-rho0 ell_(i,4), ell_(t,2), ell_(t,0). They have rank five for sufficiently large finite T. To see it, normalize each individual form by its next odd coefficient and the mixed fourth-coefficient form by L0. In the hierarchical limit the latter is just the normalized t-row form: the coefficient of the i-row form vanishes since rho0*c_(i,5)/c_(t,5)->0 (or i,5 is absent). Up to nonzero binomial ratios the five limits are S forms. Put M=(K+t-1)/2. The three t-row forms have highest vertex M-2,M-1,M, corresponding to coefficients 4,2,0; the two i-row forms have highest vertex M+h-1,M+h, corresponding to 2,0. For h>=2 all five highest vertices differ, so the forms are independent. If h=1 the i-row coefficient-2 form and t-row coefficient-0 form share highest vertex M. Subtract them: their difference is -a_t-a_(t+1) (the i-row path visits these vertices once, the t-row path twice). The remaining i-row coefficient-0 and t-row coefficient-0,2 forms have highest vertices M+1,M,M-1. For d>=7 the t-row coefficient-4 form has highest vertex M-2>t+1, so it too is independent of the difference. For d=5 its highest vertex equals t+1 and its coefficients at t,t+1 are 2,1 rather than proportional to 1,1. Thus rank five except h=1,d=3, already covered by the initial-prefix theorem.

Fix T sufficiently large for both rank and ordered ratios. Choose five diagonal coordinates giving an invertible minor and set other relevant diagonals to zero. At epsilon=0 the affine system solves uniquely for every target; the real-analytic IFT gives bounded analytic diagonals near epsilon=0 and the target. All couplings are positive. Choose the last diagonal a_(K-1) independently as minus the sum of earlier diagonals to center Q_(K-1)^[K] at x. It cannot enter the p,q equations, because a walk of length <=K ending at g<=i<=K-3 cannot have a stay above floor((K+g-1)/2)<=K-2.

Use invertible row operations: divide q by its cubic coefficient, remove its linear term, and call it q_R. Subtract the actual cubic coefficient ratio times q from p, divide by the remaining quintic coefficient, remove its linear term, and call it P_R. The five equations give exactly q3 in degrees <=3, P5 in degrees <=5. Higher odd and even coefficients of q_R contain factors R^(3-j),R^(2-j) respectively; those of P_R contain R^(5-j),R^(4-j). Thus the effective rows converge coefficientwise, analytically in epsilon, to the target.

## 5. All extra roots escape off the real axis

On the R scale the limits of q_R(Ry)/R^3 and P_R(Ry)/R^5 are

    Q_inf=sum_(odd j>=3) c_(i,j)/c_(i,3) y^j,
    P_inf=sum_(odd j>=5) [c_(t,j)-rho0 c_(i,j)]/L0 y^j.

Their indicated coefficients Q_j,P_j are positive, with P_3=0, Q_j=0 for j>d. P_j/Q_j is strictly increasing for odd j<=d. Every pair j<l of odd exponents >=3 contributes to W(y,Q_inf,P_inf) the term

    (Q_j P_l-Q_l P_j)(j-1)(l-1)(l-j) y^(j+l-2).

These are nonnegative coefficients of even powers, the pair j=3,l=5 is strictly positive and the highest pair j=d,l=D strictly positive. Hence W(y,Q_inf,P_inf)=y^6 times a polynomial in y^2 with nonnegative coefficients, positive constant and positive leading coefficient. All D+d-8 nonzero complex roots (with multiplicity) are nonreal. The actual W(x,q_R,P_R) at x=Ry divided by R^6 converges to this polynomial by derivative-column scaling. Disjoint disks around its nonzero roots away from the real axis contain exactly D+d-8 roots for large R by Rouche. The other six roots converge on the finite x scale to the target sextic, by the same local root continuity. These counts exhaust degree D+d-2.

## 6. Three transverse sextic folds

The exact [initial-prefix theorem](initial-prefix-full-spectrum-agent110.md) supplies the following targets:

| Fold count | a | c | b | d0 | e | z |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | -2 | 1/4 | -3 | 0 | 0 | 0 |
| 3 | 0 | 1 | 1 | 0 | 0 | 0 |
| 5 | 31/25 | 1767/100000 | 521/100 | -109077/25000 | -1552221/25000000 | -3/10 |

Their Wronskians divided by 16 factor as (x-z)^2 times residual quartics

    R1=x^4-21x^3/8+9x^2/4-5x/16+9/16,
    R3=x^4+3x^3/8-5x/4-3/4,
    R5=x^4+1827x^3/800+1203x^2/1250-1623x/6250+5859/40000000.

They have respectively 0,2,4 simple real roots and do not vanish at z: R1 positive by completed squares 16R1=16x^2(x-21/16)^2+(135/16)(x-8/27)^2+223/27; R3 by Descartes and the positive derivative of 8R3(-y) for y>=0; R5 by four sign-changing brackets (-2,-3/2),(-1,-3/4),(0,1/1000),(1/10,1/4). The Jacobian of (W(z),W'(z)) in (d0,e) is 12g3(z), g3=2x^3+a x^2-c (the linear operator sends x^2 to -2(x^3+c) and 1 to 6x+2a), nonzero at all three folds. These algebraic facts are checked in the existing [DPVInitial110.lean](../sims/DPVInitial110.lean) and [DPVMiddle110.lean](../sims/DPVMiddle110.lean).

By IFT adjust d0,e slightly for each small epsilon>0 to keep an exact ordinary double root at z. Curvature and a transverse parameter derivative persist. Its jet nullity is one by the nonzero g3(z) entry, or by the nonzero determinant derivative. The residual simple roots persist and all extra roots are nonreal by Section 5. One small transverse perturbation splits the double root into two simple real roots, the opposite perturbation into a conjugate pair. The three triples of geometric counts are {0,1,2}, {2,3,4}, {4,5,6}.

Extend the positive recurrence to an irreducible symmetric tridiagonal matrix of order 2K+1. The spectral measure at the cyclic first basis vector has 2K+1 distinct positive-weight atoms and gives the prescribed OPS. To meet the continuous positive-density source class, replace each atom by a narrow unit-mass triangular hat and add a small constant floor on an interval containing them. Solve the square moment system through order 2K; its matrix tends to the invertible node Vandermonde and its weights to the original positive ones. Every determinant and rank is preserved exactly. This completes the proof.

## Status

The upper proof uses only complementary minors and verified distance-one results; the lower proof supplies a single positive-recurrence interpolation for arbitrary first/middle lengths and prefix. The analytic rank argument and IFT are prose; exact fold algebra has the existing strict Lean certificates. Longer final odd blocks and sets with additional gaps in even/trailing blocks are not covered by the upper proof. No original-problem count increment. Independent review requested.
