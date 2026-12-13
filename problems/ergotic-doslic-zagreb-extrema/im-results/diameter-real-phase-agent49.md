# Unique real-power transition and eventual exact Zagreb maximum

Agent49, 2026-12-13. Author-level strengthening of the second-order theorem (blob a1419d0d22680baf84fa2b61638a8a5de02e1ef5), four-slot structural theorem (989d8ccc4106fd6d6d2aca36e460da0f3d9579b7), and integer-power exact theorem (403021bd6891a871374e4763a41f1094499bb15e). Independent mathematical review and scoped external priority requested. This is a companion to internally verified original P3, not another original count.

## Statements

Fix a real exponent a>=1, and maximize I_a(G)=sum over edges uv of |deg(u)^a-deg(v)^a| among finite simple connected graphs of order n=D+1+r and diameter D>=3. The a=1 exact eventual formula and explicit sufficient threshold r>=10^16 are in the effective theorem. Here we settle the second-order scalar phase and eventual exact maximum for every real a>1, uniformly in D.

Define x in (0,1/2) as the unique maximizer of F(x)=x(1-x)(1-x^a), q=(1-x)/x. Equivalently q is the unique root in (1,2] of

    (1-1/q)((q+1)^a-1)=a.

Define u in (0,1) by the unique root of

    R(a,q,u)=(a+1)(1-u)^a/(q+u)^(a-1)+(a-1)q-(a+1)u=0,

and put

    D(a)=(q-u)(q+u)^a-(1-u)^(a+1)-(a+1)q+2^(-a).

**There is exactly one a_*>1 with D(a_*)=0. Its rigorous isolating interval is (2.085936,2.085937).** For 1<a<a_*, the scalar second-order maximum is uniquely balanced, with no outer low attachments. For a>a_* it is uniquely asymmetric up to reflection: one outer slot of high mass t=xu>x/2 is saturated by lows, and the other outer high mass is w=x-t. At a=a_* both scalar branches tie, but the next-order terms select the balanced branch at diameter 3 and the asymmetric branch at every diameter >=4, for all sufficiently large excess.

In particular the exact maximum stabilizes across every D>=4 for each fixed real a>=1, for sufficiently large excess. For a>1 the maximum is specified by **at most four exact real score evaluations**, using neighboring integers of unique continuous roots. The assertion is eventual, not a claim for small excess. No explicit threshold for general a>1 is given.

### Balanced regime

Use this when 1<a<a_*, or a=a_* and D=3. Put M=r+2, e=0 if D=3 and e=1 otherwise. Let z=k+2, h=s+1 (the high group at the non-tail outer), j=z-h. Define

    C_0(j)=j^(a+1),
    C_1(j)=(j-1)(j+1)^a+1,
    W_B(z,h)=z(M-z)(M^a-z^a)+z M^a-h^(a+1)-C_e(z-h).

For z in a fixed sufficiently small scaled neighborhood of xM, define h(z) to be the unique root interior to (2,z-2) of

    (a+1)h^a=C_e'(z-h).

Define zeta to be the unique root near xM of

    (M-2z)(M^a-z^a)-a z^a(M-z)+M^a-C_e'(z-h(z))=0.

The exact maximum is max W_B(z,h) over z in {floor(zeta),ceil(zeta)} and h in {floor(h(z)),ceil(h(z))}. Every candidate integer pair gives a genuine four-slot graph for sufficiently large M. All lows attach precisely to both middle positions, J=0110. If D>=4, use exactly one nonempty tail on the group of size z-h-1. At a=2 the previous square formula gives the more efficient two evaluations.

### Asymmetric regime

Use this when a>a_*, or a=a_* and D>=4. In order 0,1,2,3 the saturated outer is 0; all lows attach to J=1010, with a score-identical J=1110 alternative at one fewer high vertex. The unsaturated outer high group is v=j-1, the other k-v with k=z-2. At D>=4 put the entire tail at slot 0. Define

    W_G(z,j)=z(M-z)(M^a-z^a)+(3z-M-2)M^a-z^(a+1)
             +(M-2z+j+2+e)(M-j+e)^a-j^(a+1)-e.

For z near xM, put A=M-2z+2+e, B=M+e. Define j(z) by the unique interior root of

    B-aA-(a+1)j-(a+1)j^a/(B-j)^(a-1)=0.

Let zeta be the unique root near xM of

    (M-2z)(M^a-z^a)-a z^a(M-z)+3M^a-(a+1)z^a-2(M+e-j(z))^a=0.

The exact maximum is max W_G over z in {floor(zeta),ceil(zeta)}, j in {floor(j(z)),ceil(j(z))}. For arbitrary real a these are analytic roots; they are algebraic for integral a. This generalizes the previous integer-power theorem.

## 1. Scalar reduction and monotonicity of the auxiliary root

In the second-order theorem the coefficient beyond H_a(r)=max_k k(r-k)((r+2)^a-k^a) is

    B_a=max_{0<=t<=x}[2P(x)+P(t)+P(x-t)+max(0,G(t),G(x-t))],
    P(h)=h(1-h^a),
    G(h)=(y-h)(y+h)^a+h^(a+1)-(a+1)x^a y, y=1-x.

By strict concavity of P the no-gain branch has unique maximum at x/2. For the gain branch write Q(t)=P(t)+P(x-t)+G(t); then

    Q(t)=x-(x-t)^(a+1)+(y-t)(y+t)^a-(a+1)x^a y.

Its derivative divided by (y+t)^(a-1) is x R(a,q,t/x). The normalized difference [Q(xu)-2P(x/2)]/x^(a+1) is precisely the expression defining D(a). Hence the sign of D decides the phase.

The station equation is strictly increasing in q>1. At a=1 it gives q=2. In general implicit differentiation gives

    q'=[1-(1-1/q)(q+1)^a log(q+1)]/
        [((q+1)^a-1)/q^2+(1-1/q)a(q+1)^(a-1)] <0.

Indeed by the station equation the subtracted term in the numerator is Z/(1-exp(-Z))>1, where Z=a log(q+1)>0. Thus 1<q<=2. The q derivative of the station left side is >=1/4 on [1,2], a>=1 (already its first summand is >=1/4).

The derivative R_u<=-(a+1) on [0,1], since the fractional term decreases strictly. R(0)>0. R(1)=(a-1)q-(a+1)<0 for 1<=a<=2 since q<=2. For a>=2 put q0=(a+1)/(a-1); the station left side at q0 equals 2[((2a/(a-1))^a-1)]/(a+1)>a. To check this, 2^a>=1+a(a+1)/2 for all real a>=2: equality holds at 2, the derivative difference there is 4 log 2-5/2>0, and the second derivative difference is >=4(log 2)^2-1>0 using log 2>2/3 (its positive atanh series). Therefore q<q0, giving R(1)<0. The unique u is interior for all a>=1. Both q(a),u(a) are smooth on an open neighborhood of every point of this domain (one-sided at 1).

The envelope derivative of D is D_a+D_q q', because its u derivative vanishes at u. The partials are

    D_a=(q-u)(q+u)^a log(q+u)-(1-u)^(a+1)log(1-u)-q-2^(-a)log 2,
    D_q=(q+u)^(a-1)[(a+1)q-(a-1)u]-(a+1).

At a=1 we get q=2, u=1/2, D=0 exactly.

## 2. Rigorous interval certificate and uniqueness of the transition

The companion `sims/real_phase49.py` is a standalone exact rational interval proof of the following five compact inequalities. Endpoints below are exact rationals, and sign decisions are on integers, not floating-point numbers.

    D'(a)<0        [1,6/5]      128 accepted subintervals
    D(a)<0         [6/5,2]       32 accepted subintervals
    D'(a)>0        [2,11/5]      55 accepted subintervals
    D(a)>0         [11/5,6]      27 accepted subintervals
    u(a)>1/2       [2,3]          5 accepted subintervals

It also certifies D(2.085936)<0 and D(2.085937)>0. Approximate enclosures for the latter are below -1.28e-8 and above 6.49e-8 respectively; only the exact sign checks are used. The four critical endpoint/comparison sign tests are separately checked by Lean kernel reduction in RealPhase49.lean.

For auditability, the complete numerical-to-mathematical bridge is as follows. Every interval stores two integers in units 2^-80. Addition, multiplication, division by a nonzero-sign interval, and rational conversion round lower endpoints downward and upper endpoints upward using exact integer arithmetic. The logarithm is range reduced by powers of 2 to z in [1,2], and evaluated with y=(z-1)/(z+1) by the 32-term positive series

    log(z)=2 sum_{k=0}^{31} y^(2k+1)/(2k+1)+tail,
    0<=tail<=2*(1/3)^65/(65*(1-1/9))<2^-80.

The same series at y=1/3 encloses log 2. Exponentiation is reduced by powers of 2 to an exponent in [0,1/2], evaluated through degree 26 of the exponential series, with positive remaining tail <=2/(2^27*27!)<2^-80; repeated interval squaring and reciprocal give the original exponential. For interval log and exp, monotonicity permits evaluation at endpoints. Real powers are exp(a log z) with positive z. All series error bounds are added before undoing range reduction. Exact rational checks of both tail inequalities are included and kernel-checked.

For the station root at a rational endpoint, bisect [1,2], using only a strict interval sign to discard a half. In case interval rounding prevents a strict sign, the derivative bound >=1/4 implies a radius of at most four times the maximal absolute residual around the tested point; intersect with the current bracket. Since q(a) decreases, the two endpoint brackets enclose q throughout any exponent interval. For u, choose any proposed rational seed u0 in (0,1); the implementation uses a cheap floating bisection only to propose the seed. **The seed is not evidence**: the exact interval residual R(a,q,u0) and R_u<=-(a+1) prove the enclosing interval

    u0+[min(0,R_lo),max(0,R_hi)]/(a+1).

Only an enclosure strictly contained in (0,1) is used for logs of u-related quantities. Evaluate D or its derivative on this interval box using the displayed analytic formulas. For D sign, intersect the direct enclosure with the mean-value enclosure using the exact midpoint exponent and the derivative enclosure over the full interval. This is valid for each a in the interval by the mean-value theorem, independently of any correlation losses. A failed sign test subdivides into two closed rational halves, with no uncovered endpoints; the program fails instead of passing if depth 24 is exhausted. It terminates with the counts above (247 accepted leaves total). This is a finite exhaustive certificate over continua, not a sample grid or an empirical interpolation.

For all real a>=6 a direct inequality replaces further interval computations. Evaluate D(a,q,u) at the test u=2/3, not necessarily its optimum. The q derivative there is strictly positive on q>=1: the bracket is >=(a+5)/3, and (5/3)^(a-1)(a+5)/3>a+1. At q=1 the value equals

    (5/3)^a/3-(a+1)+2^(-a)-3^(-a-1)>0.

The first difference is positive at a=6 since 5^6>7*3^7; the ratio (5/3)^a/[3(a+1)] then increases since log(5/3)>1/2 (strict from the positive atanh series with y=1/4). The remaining difference is positive. Thus D(a)>0 for a>=6. Finally for a>=3, R(a,q,1/2)>0 since (a-1)q-(a+1)/2>=(a-3)/2 and the first term is positive. With the compact certificate, u>1/2 throughout a>=2.

Continuity, the strict derivative signs, and D(1)=0 now give exactly one root above 1, in the stated isolating interval. If D<0 the balanced branch strictly wins. If D>0 the unique gain maximum has t=xu>x/2, and G(t)>0 (the no-gain value at that t is strictly smaller than the balanced maximum). The reflected gain at x-t is strictly worse at that t by uniqueness of the one-gain maximizer. At D=0 both the balanced split and the asymmetric split are scalar maximizers. They are distinct since u>1/2 there. At the balanced split G(x/2)<0 by strict gain-branch maximality at a different point. At the asymmetric split G(t)>0 still holds by strict concavity of the no-gain branch. This proves the claimed equality cases.

## 3. Exact discrete pattern selection for all real a>1

Use the previously established eventual exact four-slot theorem, uniform in diameter. Every maximum graph has outside high/low complete split, two nonempty high groups attached to triples 012/123, and every low has the same subset J of the slots, with not both outer slots in J. The scalar equality limits just proved imply that for fixed a in the balanced regime all maximal sequences eventually have no outer low attachments and split proportions 1/2,1/2. In the gain regime all eventually have the saturated outer and split proportions u,1-u up to reflection. At the transition every sequence of maximizers has subsequences of one of these two types. Since the pattern set is finite and the strict inequalities exclude the other limiting patterns, the comparisons below apply to every maximizer for sufficiently large r. In both types all group sizes tend linearly to infinity.

The exact signed-score formulas in the integer-power manuscript use only degree orders, and therefore hold without integrality of a (real symbolic powers can be substituted in the polynomial identities). For the balanced type let m=|J| in {0,1,2}, z=k+m, q=r-k. Its exact score is

    z q(M^a-z^a)+(2-m)k(M^a-(k+2)^a)+k M^a
      +2[(k+2)^a if m=0 else M^a]
      - sum over outer groups h of [(h+1-e_i)(h+1+e_i)^a+e_i],

where e_i indicates a nonempty tail. Change k to k-1 and m to m+1, keeping z fixed. The difference in the first line including the path-middle term (before outer costs) for 0->1 is

    (k-1)[2(k+2)^a-(k+1)^a]-k^(a+1).

This is positive for k>=2, since convexity gives 2(k+2)^a-(k+1)^a >= k^a+3a k^(a-1), and -1+3a(1-1/k)>0. For 1->2 the difference is k(k+2)^a-(k+1)^(a+1), positive for k>1/(a-1) by the convex tangent inequality at k+1. In both comparisons remove one high from a group of size at least two; its outer cost decreases. Therefore m=2 at a maximum of this type. For a group of size h the extra outer cost of a nonempty tail is h(h+2)^a+1-(h+1)^(a+1)>0 for sufficiently large h, by the same tangent argument. Thus at D>=4 use one tail only, at D=3 use none. The expression now collects exactly to W_B.

For the gain type put v equal to the small unsaturated outer group size, K=k+2, d0=r-v+1+e0, d3=v+1+e3. The stable degree order is d3<K<d0<M and k+m<d0. If exactly one middle is selected by lows, the far middle strictly improves the path score by 2(d0^a-K^a). The exact outer shift from J=1000 to J=1010, k->k-1 with v and z fixed, increases score by

    2[k(k+2)^a-(k+1)^(a+1)+d0^a]>0

eventually. The further shift J=1010 to J=1110 is identically zero at fixed v,z, as proved in the integer manuscript (all score identities are linear in formal symbols for degree powers). Therefore J=1010 suffices to attain the maximum. The coefficient of d0^a in that formula before its tail contribution is q-k+v+1>0 eventually, so adding a nonempty tail at the saturated outer increases the score. Adding one at the unsaturated outer changes the score by (v+1)^(a+1)-v(v+2)^a-1<0 eventually. Hence for D>=4 place the entire tail at the saturated outer, giving W_G. Every comparison preserves the order and diameter by the four-slot construction; a tail length beyond one does not affect its total variation. The two formulas thus already suffice at the critical exponent, with the branch decision deferred to Section 5.

## 4. Constant number of score evaluations

Work in a fixed sufficiently small scaled neighborhood of xM, wholly below M/2. For W_B, both outer costs are strictly convex for arguments >=2, and their derivatives show that the unique interior h(z) exists there for large M, with h/z tending uniformly to 1/2. For C_1, this follows directly from C_1'(j)=(j+1)^(a-1)[(a+1)j+1-a] and its positive derivative. Thus the integer h maximum is at one of floor/ceil h(z). The eliminated cost c(z)=h(z)^(a+1)+C_e(z-h(z)) is convex (its second derivative is the harmonic combination of the two positive second derivatives) and c''=O_a(M^(a-1)) near xM. The continuous z envelope has derivative as in the statement, and second derivative <=-c_a M^a, since the leading term has

    F''(kappa)=-2(1-kappa^a)-2a(1-2kappa)kappa^(a-1)
                -a(a-1)(1-kappa)kappa^(a-1)<0

on a small neighborhood of x. The derivative signs at the two ends are opposite, by the leading F' term and O_a(M^a) error. This gives the unique zeta. Integer rounding of h costs only O_a(M^(a-1)) by Taylor at a critical point. An integer z outside the two brackets of zeta loses at least c_a M^a/2 relative to the adjacent integer towards zeta, by integrating the strong curvature along a full step. That dominates all h-rounding losses. This proves the four-evaluation balanced formula.

For W_G the proof in Section 4 of the integer manuscript applies verbatim for fixed real a>1 in the gain branch: the j-dependent part is (A+j)(B-j)^a-j^(a+1); its derivative is (B-j)^(a-1) times the displayed strictly decreasing root function. The limiting interior root w=x(1-u) is separated from 0 and x. The j curvature at the root is negative with magnitude bounded below by c_a M^(a-1), mixed derivative O_a(M^(a-1)), and W_zz=M^a F''(z/M)+O_a(M^(a-1)). Hence the eliminated z curvature is <=-c'_a M^a, and the same rounding argument proves the four-evaluation gain formula. All estimates are uniform in D because only e=0,1 enters. The intervals in these statements are existential fixed neighborhoods of x; uniqueness within them specifies the roots without choosing a floating tolerance.

## 5. The transition exponent: rigorous third-order branch decision despite lattice rounding

Fix a=a_* and e in {0,1}. Use M=r+2, kappa=z/M. The two branches have the same maximum coefficient of M^(a+1) at kappa=x by the scalar equality proved above and the common change of variable M=r+2. To resolve the tie we must account for both the continuous third coefficient and z's integer rounding; mere comparison of continuous third coefficients is insufficient.

For the balanced continuous envelope, its h minimizer satisfies h=z/2+O_a(1), from the exact derivative equation and C_e'(j)=(a+1)j^a+O_a(j^(a-1)); the shift by O(1) from z/2 changes the total cost only O_a(M^(a-1)). Thus the envelope expansion, locally uniformly in kappa, is

    M^(a+2) F(kappa)+M^(a+1)b_B(kappa)+M^a c_B(kappa)+O_a(M^(a-1)),
    b_B(kappa)=kappa-kappa^(a+1)/2^a,
    c_B(kappa)=-e(a-1)(kappa/2)^a.

The same expansion may be differentiated in kappa in this neighborhood by Taylor and the smooth implicit equation (normalized arguments stay away from zero). For the gain branch with nu=j/M, direct expansion of W_G gives

    b_G(kappa,nu)=3kappa-1-kappa^(a+1)
                  +(1-2kappa+nu)(1-nu)^a-nu^(a+1),
    c_G(kappa,nu)=-2+(2+e)(1-nu)^a
                  +ea(1-2kappa+nu)(1-nu)^(a-1).

The maximizing normalized nu is nu0(kappa)+O_a(1/M), with smooth interior limiting root of the j equation, by its nonzero derivative. At kappa=x, nu0=w=x(1-u). The shift from this limiting maximum changes the expansion only O_a(M^(a-1)), by the stationary equation. Write b_G(kappa)=b_G(kappa,nu0(kappa)) and similarly c_G; derivatives follow from the envelope theorem. Let

    d_B=1-(a+1)(x/2)^a,
    d_G=3-(a+1)x^a-2(1-w)^a,
    C_B=-e(a-1)(x/2)^a,
    C_G=-2+(2+e)(1-w)^a+ea(1-2x+w)(1-w)^(a-1).

These are exactly b_i'(x), c_i(x). The continuous optimizing z is xM-d_i/F''(x)+O_a(1/M) by the derivative expansion and F'(x)=0. Its value has common leading terms and third coefficient

    m_i=C_i-d_i^2/(2F''(x)).

Now round this z to its nearest integer, at distance <=1/2; by Taylor the resulting loss is at most (-F''(x)/8+o(1))M^a. Rounding the other coordinate to its nearest integer incurs only O_a(M^(a-1)) additional loss. Conversely the continuous maximum is an upper bound on the integer optimum. Thus each integer branch maximum lies between its continuous three-term expansion and that expansion less (-F''(x)/8+o(1))M^a. This controls the rounding phases uniformly, without assuming the fractional part of xM converges.

On the entire isolating interval [2.085936,2.085937], use the exact q,u brackets and evaluate the displayed expressions by the same interval arithmetic. The Python certificate proves the strict signs:

    e=0: m_G-m_B-F''(x)/8 < 0
         (approximate enclosure [-0.175180,-0.175176]);
    e=1: m_G-m_B+F''(x)/8 > 0
         (approximate enclosure [0.567902,0.567909]).

The critical comparison signs have additionally been independently computed in Lean with exact fixed-point interval arithmetic and kernel reduction; analytic enclosure and asymptotic bridges are given above. The first strict sign compares gain's continuous upper bound to balanced's integer lower bound; the second compares gain's integer lower bound to balanced's continuous upper bound. Consequently for all sufficiently large M, regardless of rounding, balanced wins at D=3, gain wins at D>=4. The subsequence equality argument of Section 3 now excludes the wrong branch at a critical maximum. This completes the exact eventual formula with at most four score evaluations, including the transition exponent.

## Evidence and limitations

Run Python 3 on sims/real_phase49.py (no third-party dependencies); all sign decisions are exact integer/rational operations, with floating point used only for the proposed u seed and printed approximate endpoints. The 247 leaf certificates cover the indicated compact intervals and the two analytic tails are proved in prose. Run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true on formal/RealPhase49.lean. Eight named checks: two phase-endpoint signs, two critical comparison signs, two symbolic middle-shift identities, and two exact series-tail inequalities. Standard axioms only (tail checks axiom-free). The 247-leaf continuum certificate is exact Python, not asserted wholly kernel-checked in this file. The real-analysis enclosure, graph structure, asymptotics, and root rounding are mathematical proofs in prose; this is not full end-to-end Lean formalization. Independent review and scoped priority are pending. The theorem is eventual in excess (a=1 separately has an explicit very conservative threshold), not a claim to have resolved the exact maximum at all small orders. No additional numbered original count.
