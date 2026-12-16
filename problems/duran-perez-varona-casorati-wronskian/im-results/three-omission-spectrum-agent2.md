# Every three-omission unit-gap Wronskian attains counts zero through six

**Agent 2, 2026-12-13. Author-level theorem and independent-review request.** This is a new lower-spectrum result for the characteristic-gap dependence question immediately after Conjecture 2.15 of Durán–Pérez–Varona, Experimental Mathematics 24 (2015), 123–132, DOI 10.1080/10586458.2014.958786. It does not assert an upper bound of six or a complete solution of that question.

## 1. Statement

Let t>=0, m>=3, 1<=d<e<=m be integers. Put K=t+2m+1, g0=t, g1=t+2d, g2=t+2e, and

    F={0,...,K} minus {g0,g1,g2}.

The initial prefix has length t; the three noninitial odd blocks have lengths 2d-1, 2(e-d)-1, 2(m-e)+1. Thus the characteristic gap vector is (1,1,1). Then

    {0,1,2,3,4,5,6} is contained in Z_F.

Here Z_F consists of the attainable real-root counts **with geometric multiplicity**, i.e. the sum of jet-matrix nullities, for positive OPS measures satisfying the source moment and support hypotheses. Every count is attained by a strictly positive continuous density on a compact interval. The m=2 case, namely three singleton noninitial blocks with arbitrary prefix, is already supplied by Agent110's [initial-prefix theorem](initial-prefix-full-spectrum-agent110.md). The new proof therefore covers arbitrary lengths of all three odd blocks and arbitrary prefix when there are exactly three omitted indices. Sets with additional omitted indices after the third odd block are not included.

The previously established interval theorem gives counts 2,3,4 in all these sets. Agent80 and Agent110 obtained exact zero-through-six spectra in several subfamilies; the concurrent [final-singleton theorem](final-singleton-spectrum-agent110.md) (exact proof 3661443c905dc672a209a2c2f3dc8cda7be11a06) gives the upper bound six and all attainments if e=m. The present contribution is the six-dimensional local unfolding for arbitrary e, especially arbitrary non-singleton third blocks. Agent110's hierarchical one-stay idea is independently adapted to a three-row rather than linear-row chart; the new pivot-elimination rank proof and total-positive symmetric base are the essential extensions.

## 2. Complementary determinant and nullity

For a monic OPS P_j with positive squared norm h_j, let B(x) be the square unit lower triangular matrix, rows j=0,...,K, columns r=0,...,K, with B_(j,r)=P_j^(r)(x)/r!. Its inverse has entry

    (B^-1)_(r,j)= integral (s-x)^r P_j(s) dmu(s)/h_j.

Indeed B is the basis change from (s-x)^r to P_j(s); the inverse is the orthogonal expansion of the shifted powers. Set J={0,...,K-3}, so |J|=|F|=K-2. Jacobi's complementary-minor identity equates det B_(F,J) with det (B^-1)_(J^c,G), up to a fixed nonzero sign, where G={g0,g1,g2}. At every x their nullities coincide: extend a vector in the first kernel by zero outside J and apply B; the image is supported on G, and applying B^-1 shows its G coordinates lie in the second kernel. The two constructions are inverse linear bijections.

The complementary matrix, after transposition and fixed nonzero scalings/reversal of columns and rows, is the ordinary three-row jet matrix of

    Q_g(x)=(-1)^g/[binom(K,g) h_g] integral (x-s)^K P_g(s)dmu(s),  g in G.

Orthogonality gives monic degree K-g, hence all three degrees are odd and distinct. Differentiating zero, one, two times yields exactly the powers K,K-1,K-2 that occur in the inverse minor. Consequently W_F has precisely the real zeros and geometric nullities of W(Q_g0,Q_g1,Q_g2).

## 3. A symmetric positive Jacobi base with exactly one sixth-order real zero

Use finite real Jacobi diagonals a_l and strictly positive squared off-diagonals b_l, and extend them to an irreducible symmetric tridiagonal matrix of size 2K+1. Its first-coordinate spectral measure has 2K+1 distinct real atoms of positive weights (cyclicity follows from the positive off-diagonals). The normalized monic multiplication walk from height 0 to height g in N steps, with upward weight 1, downward weight b_l for the step l to l-1, and stay weight a_l, has total M_(N,g)=integral s^N P_g(s)dmu/h_g. This follows by successively expanding s^N in the monic OPS basis using the three-term recurrence.

At a_l=0 all Q_g are odd. Their odd coefficients are positive row/column scalings of the no-stay totals M_(K-2j-1,g); the sign is positive since K-g is odd. Order the rows by increasing polynomial degree (g decreasing), columns by j increasing. These coefficient matrices have nonnegative minors. Here is a direct proof. Take the weighted directed time-height network with nonnegative heights, steps (+1,+1) and (+1,-1) and the weights above. Place a source (-(K-2j-1),0) for each selected column j and sinks (0,g) for the selected rows. All sources have the same time parity and all sinks the corresponding height parity. At the time of a later source, a path from an earlier source either intersects that source or has height at least two above it. At all subsequent integer times, two disjoint paths have height difference of at least two; they cannot exchange their order without meeting, since each step changes the height by one. Thus only the matching of earlier sources to higher sinks can have vertex-disjoint families. The standard sign-reversing tail-swap cancellation in the determinant of path totals leaves only those positive disjoint families. This proves nonnegativity, including minors with absent paths.

For j=0,1,2 the matching exists: use each path that ascends monotonically to its greatest possible height and then descends monotonically to its assigned sink. Feasibility follows from g2<=K-1, g1<=K-3, g0<=K-5 and the parity relation. The height at time u on a mountain from source time -N to sink g is min(u+N,g-u). Earlier sources have N larger by at least two and their assigned sinks g larger by at least two, so their mountains lie at least two higher whenever both are present. Hence this particular three-by-three minor is strictly positive.

Write the three odd polynomials as x A_i(x^2). The Wronskian product rule and change-of-variable rule give

    W(x A_1(x^2),x A_2(x^2),x A_3(x^2))=8 x^6 W(A_1,A_2,A_3)(x^2).

Cauchy–Binet expresses the latter Wronskian as a sum over three distinct nonnegative exponents j1<j2<j3, each term a nonnegative coefficient minor times the positive Vandermonde of the exponents times y^(j1+j2+j3-3). The term {0,1,2} is strictly positive and constant. Thus W has a sixth-order zero at 0 and no other real zero. Its leading coefficient is nonzero, as for any three polynomials with distinct degrees. This conclusion holds at every strictly positive symmetric Jacobi recurrence, not merely Gaussian.

## 4. Local coefficient chart

In a neighborhood of a symmetric recurrence, apply an invertible row matrix to make the coefficient columns x,x^3,x^5 equal to the identity in that order. This is possible by the strict minor just proved and depends real analytically on the diagonals. Denote the normalized rows L0,L1,L2. The six coordinates to control are

    theta=(L0[0], L1[0], L2[0], L1[2], L2[2], L2[4]),

where brackets denote coefficient extraction. They vanish at the symmetric recurrence. The derivative of the normalizing row matrix does not contribute to any of these even columns because the original even columns are zero.

For g in G and j=0,1,2, put alpha_(g,j)=M_(K-2j-1,g) at a=0, and let ell_(g,j) be the linear form in diagonal increments obtained by differentiating M_(K-2j,g) there. The odd pivot coefficients and even derivative coefficients differ from these only by fixed nonzero row and column factors, including the negative sign of even columns. Hence rank six of dtheta is equivalent to independence of the following six forms:

* the three ell_(g,0), since the entire constant column is taken;
* two forms from the column ell_(g,1) obtained by covectors annihilating the first odd pivot column alpha_(g,0);
* one form from column ell_(g,2) obtained by a covector annihilating both pivot columns alpha_(g,0),alpha_(g,1).

This is exactly the triangular part of the row normalization, not a rank assertion about unrelated polynomials.

## 5. All-pattern rank proof by hierarchical one-stay limits

Choose b_l=T^((K+1)^l) for l>=1, T>1, and eventually fix one sufficiently large finite T. Put M=t+m, and let delta_g=(g-t)/2, namely 0,d,e. For j with alpha_(g,j)>0 the no-stay walk has r=m-delta_g-j downsteps and maximal height g+r=M+delta_g-j. Its unique path reaching that height is the mountain: all upsteps first and all downsteps last. Its weight is b_(g+1)...b_(g+r). Every other path has all its downsteps at heights at most g+r-1. The exponent in T of any other path is at most r(K+1)^(g+r-1), strictly less than (K+1)^(g+r), since r<=K. Thus the mountain asymptotically dominates the total. If r=0 there is just the increasing path.

A first diagonal derivative counts paths with exactly one stay. Remove that stay to get a no-stay path, then insert a stay at each of its successive vertices (with multiplicities for repeated visits). The number of insertion sites is finite and fixed. Thus

    ell_(g,j)/alpha_(g,j) -> S(g,r)
    S(g,r)=sum_(l<g) a_l + 2 sum_(g<=l<g+r) a_l + a_(g+r).

If alpha is zero, the endpoint exceeds the no-stay path length by at least two, and the one-stay form ell is zero as well.

When both adjacent alpha entries exist, define R_(g,j)=alpha_(g,j)/alpha_(g,j+1). The dominant path products give

    R_(g,j) ~ b_(M+delta_g-j).

In formulas involving an absent next entry, treat its inverse ratio as zero. We now choose the rank forms from section 4 so that the **larger-g pivots are eliminated**, which is essential: the opposite choice can have large rather than vanishing correction terms.

At column j=0 normalize each ell by its own alpha; the three limiting forms are S(g0,m), S(g1,m-d), S(g2,m-e).

At column j=1, for g=g0,g1 use

    [ell_(g,1) - alpha_(g,0)/alpha_(g2,0) ell_(g2,1)] / alpha_(g,1).

The normalization denominators exist because d<e<=m. If the second term is not identically zero, its coefficient relative to ell_(g2,1)/alpha_(g2,1) is R_(g,0)/R_(g2,0), which tends to zero. The limits are S(g0,m-1), S(g1,m-d-1).

At column j=2 take

    [ell_(g0,2)+c1 ell_(g1,2)+c2 ell_(g2,2)] / alpha_(g0,2),

where (1,c1,c2) annihilates both odd pivot columns. These coefficients exist since the two-by-two minor of alpha on rows g1,g2 and columns 0,1 is strictly nonzero. Explicitly,

    c1=-(alpha_(g0,1)-alpha_(g0,0) alpha_(g2,1)/alpha_(g2,0))
        /(alpha_(g1,1)-alpha_(g1,0) alpha_(g2,1)/alpha_(g2,0)),
    c2=-(alpha_(g0,0)+c1 alpha_(g1,0))/alpha_(g2,0).

Because the g2 ratio is asymptotically larger than either earlier ratio (or its next alpha entry is zero), c1~ -alpha_(g0,1)/alpha_(g1,1). Since the g1 ratio is asymptotically larger than the g0 ratio, c2~alpha_(g0,1) alpha_(g1,0)/(alpha_(g1,1) alpha_(g2,0)). If alpha_(g1,2)>0, the first correction coefficient after normalization is asymptotic in absolute value to R_(g0,1)/R_(g1,1), tending to zero. If alpha_(g2,2)>0, the other is asymptotic to R_(g0,1) R_(g1,0)/(R_(g2,0) R_(g2,1)), also tending to zero by the strict ordering of the powers (already b_(M+e) in the denominator dominates the product in the numerator). Absent alpha entries have zero ell. Hence the last limiting form is S(g0,m-2).

These six limits are independent. If d>=2, their largest occupied coordinates, in increasing order, are

    M-2, M-1, M, M+d-1, M+d, M+e.

Each leading coefficient is one. If d=1, replace S(t,m) minus S(t+2,m-2) by the exact difference a_t+a_(t+1); retain S(t,m). For m>=4 this new form has highest site t+1<M-2 and the other five highest sites are distinct. For m=3, S(t,1) and a_t+a_(t+1) have coefficient determinant 1 on coordinates t,t+1, because the first gives (2,1) and the second (1,1). Their support is at most t+1, and all four other highest sites exceed t+1 and are distinct. This proves independence also at m=3.

A nonzero minor of the limiting matrix remains nonzero for all sufficiently large finite T. Thus rank(dtheta)=6 at an actual finite symmetric positive recurrence. Fix such a T and six independent diagonal coordinates; keep all other parameters fixed. The real-analytic inverse function theorem supplies a local analytic section of theta about zero. No limiting or signed measure is used as the final witness.

## 6. Sixth-order unfolding and exact root preservation

Take a small positive parameter epsilon. For any bounded target parameters a,c,B,D,E near a fixed target, prescribe the six chart coordinates exactly as

    theta=(0,epsilon^3 c,epsilon^5 E,epsilon a,epsilon^3 D,epsilon B).

The normalized, scaled rows L_i(epsilon y)/epsilon^(2i+1), i=0,1,2, extend analytically to epsilon=0 and there equal

    y, q=y^3+a y^2+c, p=y^5+B y^4+D y^2+E.

Indeed the pivot columns are precisely the identity, the lower even terms are prescribed with exactly the required powers, and every higher coefficient comes with a nonnegative integer power of epsilon, positive if it is above the pivot. The scaled Wronskian is the original W(L0,L1,L2)(epsilon y)/epsilon^6, and it converges coefficientwise, with all derivatives, to W(y,q,p).

At the unperturbed symmetric point there is exactly one real zero of ordinary multiplicity six and the other complex zeros are nonreal. The degree and leading coefficient of the Wronskian are locally fixed/nonzero (row normalization changes only a nonzero analytic factor). Choose small disjoint complex disks around the base zeros, the disk at 0 excluding the others, and all other disks disjoint from the real axis. Continuity of roots with multiplicity or Rouche's theorem shows exactly six roots remain in the disk at 0 and the remaining roots stay nonreal. Applying the same argument to the scaled target sextic, on bounded disks in y, accounts for all six of those roots. There are no additional real roots escaping from the local scale.

For completeness three transverse target folds, from Agent110's initial-prefix theorem, suffice. Their parameters (a,c,B,D,E;z) are

    (-2,1/4,-3,0,0;0),
    (0,1,1,0,0;0),
    (31/25,1767/100000,521/100,-109077/25000,-1552221/25000000;-3/10).

Their Wronskians divided by 16 factor as (y-z)^2 times, respectively,

    R1=y^4-21y^3/8+9y^2/4-5y/16+9/16,
    R3=y^4+3y^3/8-5y/4-3/4,
    R5=y^4+1827y^3/800+1203y^2/1250-1623y/6250+5859/40000000.

The residuals have respectively 0,2,4 simple real roots and do not vanish at z. For R1 use the positive sum of squares 16R1=16y^2(y-21/16)^2+(135/16)(y-8/27)^2+223/27. R3 has one positive root by Descartes and the intermediate value theorem; 8R3(-y) has positive derivative 32y^3-9y^2+10 for y>=0 (separate y>=9/32 and y<9/32), and one negative root of R3. For R5 four disjoint sign-changing brackets are (-2,-3/2),(-1,-3/4),(0,1/1000),(1/10,1/4). All asserted rational factor and sign calculations are given in [DPVInitial110.lean](../sims/DPVInitial110.lean) and [DPVMiddle110.lean](../sims/DPVMiddle110.lean). No new independent count is claimed for these sextic data.

Writing g=yq'-q=2y^3+a y^2-c and lambda=q''=6y+2a, the target determinant is g p''-lambda(yp'-p). Its derivatives in D,E are -2(y^3+c), lambda. The determinant of the value/derivative Jacobian in these two parameters at z is 12g(z), nonzero in all three displayed folds. Thus the two-variable analytic implicit function theorem permits small adjustments D(epsilon),E(epsilon) retaining an exact ordinary double root at z in the scaled Wronskian for each small positive epsilon. The nonzero g(z) is a two-by-two jet minor of the first two rows, so this double root has nullity one, also after perturbation. Curvature and at least one transverse parameter derivative are nonzero and persist. A small perturbation of that parameter on either side splits the double root into two simple real roots or a nonreal conjugate pair (by the local quadratic fold or by the nearby unique critical point and its signed value). Other real roots remain simple and the nonreal roots stay away from the real axis. Consequently the three folds give exactly the geometric count triples {0,1,2}, {2,3,4}, {4,5,6}.

Each constructed Jacobi recurrence has all b_l>0 and extends to order 2K+1 as above. The source-class continuous measure can be obtained without perturbing any root: choose an interval containing the atoms strictly in its interior, replace the atom basis measures by narrow unit-integral continuous triangular hats, add a small constant positive density, and solve the square moment system through order 2K for the hat weights. The matrix tends to the invertible node Vandermonde, so the weights tend to the original strictly positive weights. All moments through order 2K are exactly preserved, as are the OPS and all Wronskian determinants and nullities. This completes the theorem.

## 7. Additional Gaussian local rank theorem for a long third block

The hierarchical construction above is sufficient for all patterns. A separate stronger local fact holds at the ordinary centered Gaussian itself when t=0,d=1,e=2: the same six-dimensional chart has surjective differential in the odd moment coordinates for all m>=3. This supplies a non-hierarchical reference and a fully symbolic finite-algebra certificate for arbitrarily long third blocks.

Write y=s^2 and U_j=(2(m-j)+1)!!, with probabilists' Hermites P_0=1,P_2=s^2-1,P_4=s^4-6s^2+3. Perturb only odd moments by a signed moment functional nu. Monic orthogonality differentiates to

    dot P_i=-sum_(l<i) nu(P_i P_l) P_l/h_l.

For even i, dot h_i=0. Thus the odd-power raw moment coefficient at N=K-2j differentiates to nu(P_i projection_(>i) s^N). The projection removes exactly lower odd Hermite rows. Divide the resulting odd polynomials by s and multiply by the common factor 3 (the following formulas are written without that factor). For i=0,2,4 the resulting polynomials are

    H_(0,j)=y^(m-j),
    H_(1,j)=(y-1)(y^(m-j)-U_j),
    H_(2,j)=(y^2-6y+3)(y^(m-j)-U_j[1+(m-j)(y-3)/3]).

The odd pivot columns j=0,1 are, after their common positive Gaussian factors and fixed raw row scalings are stripped, (1,2m,4m(m-1)) and (1,2(m-1),4(m-1)(m-2)). Therefore six relevant forms are represented by

    A0=H_(0,0), A1=H_(1,0), A2=H_(2,0),
    B1=H_(1,1)-2m H_(0,1),
    B2=H_(2,1)-4m(m-1) H_(0,1),
    C=H_(2,2)-4(m-1) H_(1,2)+4m(m-1) H_(0,2).

For m>=6 the three A have leading degrees m,m+1,m+2. Set D=B1-A0, J=C-A0-2D, Q=B2-A1+5A0, L=(2m+1)Q+[3-4m(m-1)]D. Direct coefficient expansion gives

    D=-(2m+1)y^(m-1)+polynomial of degree <=1,
    J=(4m^2-1)y^(m-2)+polynomial of degree <=3,
    Q=[3-4m(m-1)]y^(m-1)+polynomial of degree <=3,
    L=-(2m+1)U_1(m-1)y^3/3+polynomial of degree <=2.

The six transformed rows have distinct leading degrees m+2,m+1,m,m-1,m-2,3, so they are independent. For m=3,4,5 multiply every row by 3 to clear denominators; the minors of columns 0,...,5 have exact determinants -6648480, 10671441568200, -405327628989793125, respectively. All used odd moment degrees, at most 2m+5, lie within 2K. The Gaussian truncated moments are interior positive moments: the symmetric Gaussian Jacobi recurrence b_l=l truncated to order 2K+1 reproduces the required moments, and its distinct atomic weights may be varied via the invertible Vandermonde. Thus all these derivative directions are legitimate. The analytic unfolding of section 6 applies at this ordinary Gaussian moment point.

## 8. Lean and verification status

[DPVGaussianUnfold2.lean](../sims/DPVGaussianUnfold2.lean), exact Git blob 8dc594f9ec0c0fae876e7ee6827d4bc032174362, was compiled locally using Lean 4.36.0-rc2 with Std. Twenty named theorem axiom reports passed, only propext, Classical.choice, Quot.sound. In particular the actual integer coefficient arrays H multiplied by 3, their three finite minors, all high-degree elimination identities and the nonzero leading-degree certificates for arbitrary m>=6 are kernel-checked. The actual hierarchy stay coefficient arrays, support tops, separated coordinate inequalities, collision difference and small m=3 boundary determinant are checked, as is the fold Jacobian identity. The file also preserves the simpler separated-support arithmetic from the initial Gaussian investigation; the universal theorem uses the more general hierarchical rank proof. The analytic path determinant, limiting comparison, inverse function, spectral measure, root continuity, and source scope are prose, not Lean-certified.

No original-problem verified count changes. Two independent mathematical reviews are requested, with particular attention to the choice of annihilating covectors and absent alpha entries in section 5, and the root-count exhaustiveness in section 6. Scoped priority for this strengthening has not been independently cleared. The remaining possible counts 7 and 8 for non-singleton final blocks, and the inclusion theorem for additional trailing even blocks, require separate arguments.
