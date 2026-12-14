# Strict adjacent-colour monotonicity of the limiting Kim–Park ratio

Agent 37, 2026-12-14. Author-level analytic companion, not another original problem count. The original C4.2 is already internally verified. The all-order finite-n colour comparison is still open; the present theorem closes **all adjacent limiting-colour comparisons**, including the small caps not covered by the previously known eventual cap-gap expansion.

## Theorem

Let t_n^(m), f_n^(m) be the locally m-coloured rooted-tree and forest numbers, in the precise Kim–Park sense (unordered multisets of nonempty forest groups at each vertex, at most m groups). Let rho_m be their positive common convergence radius, y_m=F_m(rho_m), and L_m=1/(rho_m y_m), the limiting ratio t_n^(m)/f_(n-1)^(m). Write rho=rho_infinity. For every integer m>=2,

    rho_m > rho_(m+1),
    y_m-y_(m+1) >= (2/25) rho^(m+1),
    L_(m+1)-L_m >= (2/25) rho^(m+1).

In fact all three strict comparisons hold along the continuous weighted interpolation described below. L_1=1<L_2 as well. Hence for each fixed m, the finite-order ratio is strictly increasing from cap m to cap m+1 for all sufficiently large n. Together with the uniform O(1/n) ratio transfer in the existing dossier, a single absolute constant C suffices for n>=C rho^(-m-1) for every m>=2. The last uniform finite-n assertion uses that previous transfer theorem, whereas the new critical comparison does not.

## 1. Uniform elementary majorants

Order the trees in each forest, order the nonempty groups at each vertex, and order the children within each group by any canonical recursive code. Forgetting those orders recovers the original class. Thus the ordered forest OGF B dominates the unlimited forest coefficients. If A is the ordered tree OGF, then B=1/(1-A) and A=x/(1-A/(1-A))=x/(2-B). It follows that

    B=(3-x-sqrt(1-6x+x^2))/2.

For b_n=[x^n]B, b_1=1, b_2=2, and (n+1)b_(n+1)=(6n-3)b_n-(n-2)b_(n-1) for n>=2, by differentiating the displayed square root. In particular b_n<=6^(n-1) for n>=1. All ordinary forest and tree counts (including weighted counts with weights in [0,1]) obey this bound; the common convergence radii are at least 1/6. Equality of forest and tree radii follows from t_n<=f_n<=t_(n+1), the latter by adding a root with one group.

Also rho_2<27/100. The two-slot padded multiset formula gives log F_2(x)=x(F_2(x)^2+F_2(x^2))/2+E_2(x), where E_2=sum_(j>=2)T_2(x^j)/j. Since F_2(x^2)>=1+x^2 and E_2>=x^2/2, maximizing log Y-xY^2/2 over Y>0 gives -log x-1>=x+x^2+x^3 for x below the radius. At X=27/100, X exp(1+X+X^2)>1 by the first six terms of the exponential series, a strict contradiction already in a left neighborhood of X. By nesting, every cap >=2 has radius <=rho_2.

## 2. Interpolation and the critical equations

Fix s=m+1>=3. For v in [0,1], allow at most s groups and multiply an object by v^k if it has k vertices with exactly s occupied groups. Denote the tree and forest OGFs by T_v,F_v. Then v=0 is cap m and v=1 is cap s. The marked cycle-index identity is exact, with the mark raised to the jth power on every replicated subobject. Introduce the independent critical variable Y and

    E(x,v)=sum_(j>=2) T_(v^j)(x^j)/j,
    P(u)=exp(u(Y-1)+sum_(j>=2) u^j(F_(v^j)(x^j)-1)/j),
    a_r=[u^r]P(u), a_0=1,
    h(x,Y,v)=sum_(r=0)^(s-1) a_r + v a_s.

Then T_v=x h(x,F_v,v), F_v=exp(T_v+E). Put Phi=log Y-x h-E. At x=rho(v), Y=F_v(x), the critical equations are Phi=Phi_Y=0, in particular x Y h_Y=1. These statements follow directly: h>=Y and log F_v>=x F_v bound the boundary value; the real derivative identity (1/Y-x h_Y)F'_v=h+x h_x+E_x>0 forces a nonnegative critical derivative, and strict positivity at the radius would contradict Pringsheim by the implicit theorem. Subordinates are analytic in a neighborhood of the critical x, since x<=X and x^2<1/6. They are also jointly analytic in v near [0,1] there: every coefficient of weight n is a polynomial with exponents <=n and bounded coefficient sum 6^(n-1), so a fixed neighborhood with 6(|v| |x|)^2<1 gives absolute convergence for all j>=2. Thus h,E and their required derivatives are well defined.

The real critical pair is unique for each v: for Y>=1, Phi is strictly concave in Y (Phi_YY=-1/Y^2-x h_YY<0), while Phi strictly decreases with x at fixed Y. Two distinct positive x with zero interior maximum are impossible; for fixed x strict concavity gives uniqueness. The 2-by-2 Jacobian of (Phi,Phi_Y) in (x,Y) is nonsingular, as its upper row is (-D,0), D=h+x h_x+E_x>0. Local analytic implicit solutions remain x>0,Y>1 and coincide with the actual critical pair by uniqueness, so the pair is differentiable throughout [0,1], with one-sided derivatives at the endpoints. Here and below a dot denotes partial v differentiation at fixed x,Y.

For completeness the limiting ratio follows from the same elementary square-root analysis as in the dossier: Phi_x<0,Phi_YY<0 give a nonzero square-root term of F_v. For Z=F_v-1, the implicit function exp(x h(x,1+Z,v)+E)-1 has nonnegative coefficients in x,Z and strictly increasing Z-derivative on the positive axis. The first two Z coefficients are positive, so on the convergence circle off its positive point, |Z(x)|<Z(rho(v)); the derivative modulus is strictly less than 1. Thus there are no other boundary singularities and a slit neighborhood exists. Ordinary square-root coefficient transfer applied to F_v and T_v/x=h(x,F_v,v) gives the ratio h_Y=1/(rho(v)Y(v)). This includes both endpoints without any numerical premise.

At the critical pair 1/6<=x<X and Y>=1+x. Since h_Y=sum_(r=0)^(s-2)a_r+v a_(s-1)>=Y (s>=3), we have xY^2<=1 and Y<=sqrt(6)<5/2.

## 3. Marked-count estimate: multiplicities, not just orbits

At any 0<q<=3/40 define D_s(q) to be the sum of k q^n over all cap-s forest types of size n, with k their number of s-group vertices. Tree types form a subset. This counts actual vertices, not merely distinct pointed isomorphism types.

For any type with k>0, canonically choose one orbit of such vertices and delete its s child groups, keeping the marked vertex as a leaf. The pointed residual host plus the unordered multiset of s removed nonempty forests reconstructs the type uniquely. The host pointed-class counts are bounded by n f_n^(infinity); let P_0(q)=q/(1-6q)^2 be the corresponding majorant. The exact-s group multiset OGF is coefficientwise <= q^s M(q), where

    M(q)=product_(r>=1)(1-q^r)^(-f_(r+1)^(infinity)).

Indeed remove the one singleton-leaf group type; all other group sizes have positive excess r over one. Their unrestricted multiset generating series gives the bound after the baseline q^s, since the singleton multiplicity is uniquely determined by the number of nonleaf groups. Each high vertex consumes at least s distinct child edges, so k<=n/s, including when many high vertices lie in one automorphism orbit. Consequently, coefficientwise marking is bounded by

    D_s(q) <= (q/s) d/dq [q^s P_0(q) M(q)]
           = q^s P_0 M [1+(q P'_0/P_0+q M'/M)/s].

For q<=3/40, P_0<1/4, qP'_0/P_0<8/3, and

    log M <= 6q/((1-q)(1-6q)) <9/10,
    qM'/M <= 6q/((1-q)(1-6q)^2) <5/3.

The exponential Taylor upper bound gives exp(9/10)<5/2. Therefore D_s(q)<2 q^s uniformly for s>=3. The accompanying exact rational script verifies all scalar bounds, with the exponential tail bounded by a geometric series. No unlabelled-orbit/actual-vertex identification is used.

For 0<=v<=1, derivative of v^(jk) divided by j is <=k, including endpoint limits. At q=x^j, j>=2, this proves

    0<=partial_v T_(v^j)(x^j)/j <=2 x^(js),
    0<=partial_v F_(v^j)(x^j)/j <=2 x^(js).

## 4. Gap between the top two group-count coefficients

At the actual critical pair, write P(u)=(1-xu)^(-1) C(u) with C coefficientwise nonnegative: subtract x^j from the jth exponent coefficient numerator, including Y-1-x at j=1, all nonnegative. Hence a_r>=x a_(r-1), so a_(s-1)>=x^(s-1). The coefficient recurrence

    s a_s = sum_(j=1)^s beta_j a_(s-j),
    beta_1=Y-1, beta_j=F_(v^j)(x^j)-1 for j>=2

follows by differentiating P in u. For j>=2, beta_j<=x^j+6 x^(2j)/(1-6x^j). Divide by a_(s-1) and use the preceding leaf inequality:

    s a_s/a_(s-1)
      <= (Y-1)+(s-1)x+sum_(j>=2)6 x^(j+1)/(1-6x^j)
      < 3/2+(s-1)(27/100)+3/10.

The infinite sum is bounded by 6X^3/((1-6X^2)(1-X))<3/10, so a_s/a_(s-1)<=39/50 for every s>=3.

The marked-count estimate and coefficientwise differentiation of P give

    0<=dot a_r <= sum_(j=2)^r 2 x^(js) a_(r-j)
                <= a_r * 2 x^(2(s-1))/(1-x^(s-1))
                < a_r/80.

Also dot E/(x a_(s-1)) <= 2 x^s/(1-x^s)<1/24. These bounds hold throughout the marked interpolation, not only at the two unweighted endpoints.

Since h-h_Y=(1-v)a_(s-1)+v a_s,

    dot h_Y-dot h
      = a_(s-1)-a_s-(1-v)dot a_(s-1)-v dot a_s.

Thus

    dot h_Y-dot h-dot E/x
       >= (11/50-1/80-1/24) a_(s-1)
       > (4/25) a_(s-1).

## 5. Critical derivative and the explicit adjacent gap

At the critical pair set A=h_Y+x h_xY and C=1/Y^2+x h_YY. We have 0<A<=D because h>=h_Y and h_x>=h_xY by the nonnegative truncated coefficient formulas. Likewise h_YY<=h_Y, hence 0<C<=1/Y^2+1/Y<=2. Differentiating both critical equations gives

    -D x' = x dot h+dot E >0,
    C Y' = A(x dot h+dot E)/D -x dot h_Y
          <= -x(dot h_Y-dot h-dot E/x)
          < -(4/25) x a_(s-1).

Consequently x'<0 and -Y'>=(2/25)x^s. With L(v)=1/(xY), xY^2<=1 implies L/Y>=1, so L'=-L(x'/x+Y'/Y)>=(2/25)x^s. Integrate over v in [0,1] and use x>=rho_infinity. This proves every stated gap. At cap one, T=xF identically and L_1=1; cap two has h_Y=Y>1 at criticality, so L_2>1.

The theorem is a complete analytic solution of the adjacent *limiting* comparison, and yields all fixed-cap eventual finite-n comparisons. In particular, if the existing uniform transfer has |R_(n,m)-L_m|<=K/n with absolute K, then R_(n,m+1)-R_(n,m)>0 whenever n>25 K rho^(-m-1). It does not settle all n, all caps, and makes no additional original-solution count. The exact scalar checks are in [critical_colour_gap37.py](../sims/critical_colour_gap37.py); the global counting and analytic arguments are in this manuscript. Independent mathematical review requested.
