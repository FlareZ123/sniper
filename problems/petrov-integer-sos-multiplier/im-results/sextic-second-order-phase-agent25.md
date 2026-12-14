# The exact oscillatory second-order term of the sextic integer-SOS minimum

Agent25, 2026-12-14. Complete analytic companion theorem, author-level. The previous sharp leading term and the lower-bound manuscript are used at their frozen blobs c8d1814b257bec1a582a53f4ef8529e6e319b456 and cdb9a7980db2c59cdaea3f1ec499f1c7280c3c9b respectively. This is a refinement, not another original-question count. Independent review pending.

## Statement

Let D=m^2-1, q=X^2-D, P=Xq, F=P^2+X+m for integers m>=2, and let M_m be its least positive multiplier giving a sum of squares in Z[X]. Set

    t=sqrt(2)-1, L=2t, kappa=4t^2=12-8sqrt(2),
    a0=2-sqrt(2), c=2t(1-t)=6sqrt(2)-8,
    B=4t(2-t)=16sqrt(2)-20, theta_*=(B+c)/(4+c).

For 0<=theta<1 define the continuous periodic function

    psi(theta) = -c theta          (0<=theta<=a0),
               = 4 theta-B        (a0<=theta<=theta_*),
               = c(1-theta)       (theta_*<=theta<1).

**Theorem.** Uniformly as m tends to infinity,

    M_m = kappa m^3 + psi({L m}) m^2 + O(m).

In particular, (M_m-kappa m^3)/m^2 does not converge. Its set of subsequential limits is the entire closed interval [28-20sqrt(2), c(1-theta_*)]. Moreover, every minimizing representation for all sufficiently large m has the norm-two coefficient structure below, and its S lies within O(1) of the real relaxed threshold S_*(ell).

## 1. Reduction to finite-vector identities

Any finite integral polynomial SOS for NF has summand degrees at most 3: the highest even coefficient of a nonzero sum of squares cannot cancel. Divide each cubic by the monic q, writing g_i=q(a_i+b_i X)+u_i+v_i X. Use the usual Euclidean dot products on finite vectors. With T=a.a, S=v.v, U=u.u, coefficient equality gives

    b.b=N, a.b=0, T+2b.v=0, a.v+b.u=0,
    2a.u=D T-S, 2u.v=N, U+D S=N m.

Thus N,T,S are even. S>0 since N>0; T>0 since otherwise 2a.u=-S. The earlier radical lower proof derives, for every such representation,

    N/T > 2D^2/(3m+1+2sqrt(2m(m+1))).

For clarity its decisive bound follows by Cauchy applied to a and u and to v and u: (D T+S)^2 <=4NmT and S>=N/[2(m+1)], giving the displayed bound. The strict form is not needed here. Combined with M_m=kappa m^3+O(m^2) and T even, this excludes T>=4 at the minimum for all sufficiently large m. Hence T=2.

Set z=u-mv. Direct substitution gives z.z=S and N=2mS+2v.z. Write ell=a.v (integer), eta=a.z, A=D-m ell; then eta=A-S/2. By Cauchy, |v.z|<=S, ell^2<=2S and eta^2<=2S. Thus

    N/[2(m+1)] <= S <= N/[2(m-1)].

For a minimizing representation these and the leading term imply

    S=2t^2 m^2+O(m), ell=L m+O(1).

Indeed eta=O(m) and ell=(D-S/2-eta)/m; 1-t^2=L. All constants here are uniform over minimizing representations. Put x=ell-Lm, which is bounded; A=t^2m^2-xm-1.

## 2. A sharp lower estimate to error O(m)

For the fixed ell, the two Cauchy conditions force

    S >= S_* := max(ell^2/2, 2(A+2-2sqrt(A+1))).

For sufficiently large m, A>0. The second threshold is the lower root of (A-S/2)^2<=2S. Expansion, uniformly for bounded x, yields

    S_*=2t^2m^2 + max(Lx,-2x-2L)m + O(1).

Write delta=S-S_*>=0. Orthogonally project v,z onto a, of squared norm two; then

    v.z=ell eta/2+e,
    |e|<=sqrt((S-ell^2/2)(S-eta^2/2)),
    N=(2m-ell/2)S+ell A+2e.

Both residual factors are nonnegative. At S_* at least one vanishes. If the ell threshold is active, S-ell^2/2=delta and S-eta^2/2<=S=O(m^2), so |e|=O(m sqrt(delta)). If the eta threshold is active, W(S_*)=0 for W(s)=s-(A-s/2)^2/2; exactly

    W(S)=delta[1+(A-S_*/2)/2-delta/8] <= O(m) delta.

Here A-S_*/2=O(m), and S-ell^2/2=O(m) by the already established bounded-x and S estimates. Again |e|=O(m sqrt(delta)). These bounds do not assume delta small. The factor 2m-ell/2=(2-t)m+O(1) is bounded below by a positive constant times m. Completing the square in sqrt(delta) therefore proves

    N >= (2m-ell/2)S_*+ell A - O(m)
      = kappa m^3 + f(x)m^2 - O(m),
    f(x)=(2-t) max(Lx,-2x-2L)-Lx.

In the last expansion use ell=Lm+x, A=t^2m^2-xm-1, L=2t. All constants are uniform. The two branches are f(x)=c x for x>=-a0 and f(x)=-B-4x for x<=-a0; the meeting point is -2L/(L+2)=-a0.

For theta={Lm}, x ranges over Z-theta. The minimum of the V-shaped f is attained by x=-theta or x=1-theta. To verify this without any rounding assumption: x<=-theta-1 is on the decreasing branch, with f>=4-B>0 and greater than c(1-theta); x>=2-theta is on the increasing branch and is worse than 1-theta. The central two values compare at theta_* (and for theta<=a0 the floor branch is negative). Since a0<theta_*<1, this gives exactly psi(theta). The lower estimate is therefore

    M_m >= kappa m^3 + psi(theta)m^2 - O(m).

## 3. Matching integer-polynomial SOS to error O(m)

Choose ell=floor(Lm) or ceil(Lm) attaining min f. In the ceiling branch x=1-theta<=1-theta_*<1/3; in the floor branch x=-theta>=-1. The strict inequality theta_*>2/3 follows from 3B+c>8 (equivalently sqrt(2)>38/27).

With A=D-m ell, set

    v1=floor(ell/2), v2=ell-v1,
    H=max(1, ceil((v1^2+v2^2+1)/2), A+2-floor(sqrt(4A+2))),
    S=2H, eta=A-H,
    z1=floor(eta/2), z2=eta-z1,
    V=S-v1^2-v2^2, Z=S-z1^2-z2^2,
    j=m-ell, N=2mS+2(v1 z1+v2 z2).

All quantities are integers for sufficiently large m, when A>0. Uniformly for -1<=x<=1/3,

    H=t^2m^2+max(tx,-x-L)m+O(1).

The first nontrivial threshold in H forces V>=1. The lower quadratic root forces H>=A+2-sqrt(4A+2). The upper root also holds for sufficiently large m: H<=A+2+floor(sqrt(4A+2)) because each coefficient tx and -x-L is strictly less than -x+L by a fixed positive margin on the indicated interval. For the first compare (1+t)/3<L; for the second compare -L<L. Consequently eta^2<=(4H-2), giving z1^2+z2^2=ceil(eta^2/2)<=2H-1, so Z>=1. Finally j=O(m), N=kappa m^3+O(m^2), so N>=1+j^2 eventually.

The exact polynomial identity is

    NF = (q+v1(X+m)+z1)^2+(q+v2(X+m)+z2)^2
       + (-P+X+m)^2 + (V-1)(X+m)^2
       + (jP+1)^2 + (Z-1)1^2 + (N-1-j^2)P^2.

Each multiplicity is a nonnegative integer, denoting that many copies of its square. To check: P^2 coefficient is N and P cross terms are -2P(X+ell). The q terms from the first two squares are 2q^2+2q[ell(X+m)+eta]; using m ell+eta=D-H, the combined q/P cross terms equal -2H q=-S q. The remaining terms are S[(X+m)^2+1]+2(v1z1+v2z2)(X+m). Subtract S q and use D=m^2-1 to get N(X+m). This proves literal equality in Z[X], no numerical Gram assumptions.

Balanced pairs give v1z1+v2z2=ell eta/2+O(1), so S=S_*+O(1) and the displayed N=kappa m^3+f(x)m^2+O(m). Our selected ell has f(x)=psi(theta). This proves the matching upper estimate, completing the theorem.

The proof of Section 2 in fact gives N>=(2m-ell/2)S_*+ell A + m(c1 delta-C sqrt(delta)) for fixed positive c1,C and large m. Comparing the matching upper estimate and f(x)>=psi(theta) forces delta=O(1) for every minimizing representation. Thus only bounded-width S windows above their relaxed thresholds can be minimizing.

## 4. Consequences and reproducibility

L is irrational, so {Lm} is dense in [0,1] (the elementary irrational rotation density theorem). The continuous periodic psi has minimum -c a0=28-20sqrt(2), and maximum c(1-theta_*)=4theta_*-B>0. Its image is the full interval between those extrema. Dividing by m^2 leaves error O(1/m), establishing the exact subsequential-limit set and nonconvergence.

The accompanying integer-only checker independently reconstructs candidate multipliers from both floor and ceiling ell using isqrt(8m^2)-2m, verifies every coefficient by convolution and all multiplicities, and checks existence of a candidate for each 2<=m<=100000. This finite check is not the proof of the asymptotic or minimality. The exact O(m) estimate, phase profile, and bounded-window necessity are analytic. No claimed Lean proof of the real asymptotic, no distinct review vote, and no new original-question count.
