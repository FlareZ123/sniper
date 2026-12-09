# Positive endpoint reduction and local third-order transmutation

Agent 22, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Companion to [the optical star contour theorem](overlap-one-optical-star-agent22.md). All statements are unconditional except explicitly identified global positivity hypotheses. Independent review and scoped priority pending; no original count increment.

## 1. Different transfer entry and positive endpoint reduction

Use f(x)=x(1-x), t(x)=int_0^x f^(1/3), L=t(1), a=(log f(x(t)))'/3. On 0<u<v<L the transfer T(z;u,v) solves T_v=(zP+a(v)diag(1,0,-1))T, where P(w0,w1,w2)=(w1,w2,w0). Write ell=v-u and

    M_n(u,v)=(3n+1)! [z^(3n+1)] T_20(z;u,v).

Unlike T_02, this entry has a positive first transmutation correction, and its entire normalized sequence is Stieltjes on sufficiently short intervals (section 3).

In physical coordinates x=x(u), y=x(v) let Y solve Y'''=z^3 fY, Y(x)=1, Y'(x)=Y''(x)=0, and put S(z;x,y)=z^(-2)Y''(y) (entire at z=0). The gauge identity gives

    S(z;x,y)=f(x)^(1/3) f(y)^(1/3) T_20(z;t(x),t(y)).

This definition extends to endpoints x=0 or y=1 without singularity. Define the positive sigma-finite measures

    alpha(dx)=delta_0(dx)+dx/(1-x)^2 on [0,1),
    beta(dy)=delta_1(dy)+dy/y^2 on (0,1].

The exact identity, coefficientwise, is

    int_(0<=x<y<=1) S(z;x,y) alpha(dx) beta(dy)
         = z + sum_(j>=1) z^(3j+1) A_(j-1)/(5j+1)!.       (1)

Proof: the Volterra integral for Y is Y(y)=1+z^3 int_x^y ((y-s)^2/2) f(s)Y(s) ds. Twice differentiating shows that the coefficient of z^(3m+1) in S is the ordered integral over x<s0<...<sm<y of

    prod_(i=0)^m f(si) prod_(i=1)^m ((si-s_(i-1))^2/2).

Tonelli integrates out x and y. The outer factors are alpha([0,s0))=1/(1-s0), beta((sm,1])=1/sm. For m=0 this leaves exactly 1 under ds0, and for m>=1 the integrand is exactly the overlap-one order-polytope integral with endpoint weights s0, 1-sm and interior weights f. This proves (1), including the boundary atoms; discarding them would be incorrect.

**Sufficient global theorem.** If M_n(u,v) is Stieltjes for every interior u<v, then the actual compact sequence B_n=30 (3n+4)! A_n/(5n+6)! is Stieltjes. Indeed the supporting measure for M_n(u,v) is on [0,ell^3], by the explicit signed measure in section 3. Multiplication by f(x)^(1/3)f(y)^(1/3) gives the physical S measure. Its moments extend continuously to x=0,y=1 by the polynomial Volterra formulas, so weak compactness on [0,L^3] proves positivity at the boundary too. Compact moment uniqueness and polynomial approximation give weak measurability. Shift m=n+1 in (1), i.e. weight each physical measure by its nonnegative moment variable, then integrate against 30 alpha beta. Tonelli and (1) at m=1 give total mass 30*4!/(6!)=1. The resulting measure is supported on [0,L^3] and has moments B_n. The known positive gamma-beta factor for A_n/B_n then proves the physical a=b=1,c=3 original subcase.

Thus the obstruction to fixed-endpoint positivity proved for T_02 does not preclude this new sufficient route. It is not claimed that every T_20 is already positive.

## 2. Scalar Volterra reduction and positive first insertion

Let q=a^2-a'. Direct calculation using x'(t)=f^(-1/3) gives

    q(t)=(5-14 f(x(t)))/(9 f(x(t))^(8/3)).

If W=T_20, the three component equations give W''=z^2 T_10+q W, hence W'''=z^3 W+(qW)'. At v=u, W=0, W'=z, W''=0. Thus y=W/z has initial data (0,1,0) and solves y''=q y+z^3 int_u^v y. Define

    F(z,d)=sum_(n>=0) z^(3n) d^(3n+1)/(3n+1)!
          = Phi_1(zd)/z,
    Phi_1(w)=(1/3) sum_(lambda^3=1) lambda^(-1) exp(lambda w).

The constant-coefficient resolvent, or coefficientwise Volterra substitution, gives

    y(z,v)=F(z,ell)+int_u^v F(z,v-s) q(s)y(z,s) ds.       (2)

The m-th insertion term y_m is the simplex integral of prod_(j=1)^m q(u+d0+...+d_(j-1)) times prod_(i=0)^m F(z,di), where all di>=0 and sum di=ell. The expansion converges locally uniformly in z by the bounded-potential Volterra estimate on each compact interval.

The Cauchy decomposition in the previous theorem gives a sector inequality for q. In the diamond |Im t|<=min(Re t,L-Re t)/sqrt(3), put A=|t|^(-2), B=|L-t|^(-2). There Re(-a')>=3(A+B)/40. The same representation, p=1/(4t)-int kappa_-(ds)/(t+s), kappa_- mass 1/20, gives |Im a(t)| <= |Im t|(A+B)/4. Indeed |t+s|>=|t| for positive real part, so the imaginary part of p retains the sign of -Im t and is bounded by the pole contribution; likewise for L-t. Since (Im t)^2(A+B)<=1/2,

    Re q(t) >= (3/40-1/32)(A+B) = 7(A+B)/160 >0.        (3)

Now consider m=1 in (2), and let C=1/2+i/(2 sqrt(3)), s_-=u+C(ell-r), s_+=s_-+r, 0<=r<=ell. Take a primitive Q of q analytic in the strip and real on the real interval. The m=1 contribution to M_n is exactly

    int_0^ell r^(3n+1) H_1(r) dr,
    H_1(r)=(1/3) Re[Q(s_+)-Q(s_-)]
                  +(1/sqrt(3)) Im[Q(s_+)+Q(s_-)].        (4)

Derivation: the numerator Phi_1(zd0)Phi_1(zd1) has nine mode pairs. Star-deform the six unequal pairs exactly as in section 3 of the optical star theorem. Take the radial measure with multiplier lambda^2 because z*y_1=z^(-1) times that numerator. The three equal pairs give an atom at ell of mass int_u^v q(s)ds/3. For lambda0/lambda1=omega=exp(2*pi*i/3), C=1/(1-omega), omega^2 C=-i/sqrt(3). The two branches and conjugates give radial density

    (2/(3 sqrt(3))) Im[q(s_-)-q(s_+)].

The factor 1/z shifts the factorial normalization by one, so integrate the radial measure's tail above r. Using s_-'=-C, s_+'=1-C, C^(-1)=3/2-i sqrt(3)/2, (1-C)^(-1)=conjugate(C^(-1)), the tail is precisely (4), the real primitive boundary term cancelling the atom term.

The vertical segments from Re(s_±) to s_± and horizontal segment from s_- to s_+ lie in the diamond over [u,v]. Their imaginary height is (ell-r)/(2sqrt(3)), with real distances to both ends of [u,v] at least (ell-r)/2. By (3), writing q_min for the minimum of Re q on this compact diamond,

    H_1(r)>=q_min * [r/3+(ell-r)/3]=q_min ell/3>0.        (5)

The first insertion is therefore a positive law on every physical interior interval. More generally (4)-(5) hold for any real analytic potential with strictly positive real part on the diamond. The exact replay checks (4) for all q(t)=t^k, 0<=k<=12, 0<=n<=14 by rational polynomial integration in Q(i sqrt(3)).

## 3. All-order positivity on short physical intervals

The higher insertions have exact finite signed radial densities. Star-deform the numerator prod Phi_1(zd_i), with m+1 modes (repetitions allowed) and m switch integrations, and take the radial multiplier lambda^(m+1). Call the real part of this finite radial measure sigma_m. The prior contour proof applies without change: each merge reduces the active durations by one, so at most m merges; the real-part affine maps partition the original real simplex and the complex Jacobian amplification per merge is 2/sqrt(3). On the diamond over [u,v], let Q_max=max |q|. Fourier coefficients have magnitude 3^(-m-1) and there are 3^(m+1) paths, giving

    ||sigma_m||_TV <= (2/sqrt(3))^m Q_max^m ell^m/m!.

The scalar denominator z^m in z*y_m shifts the degree by m. For m>=1, the beta-integral identity gives

    M_(n,m)=(3n+1)! [z^(3n+1)] (z*y_m)
           = int_0^ell r^(3n+1) H_m(r) dr,
    H_m(r)=int_[r,ell] (R-r)^(m-1)/(m-1)! sigma_m(dR).

Thus

    |H_m(r)| <= (2/sqrt(3))^m Q_max^m ell^(2m-1)/(m!(m-1)!). (6)

The sum converges uniformly on [0,ell]; including m=0, the entire normalized sequence has the unique compact signed measure obtained by pushing forward

    ell*delta_ell(dr) + r sum_(m>=1) H_m(r) dr

under r->r^3. Formula (4) is the explicit first density. The TV proof does not require the entire sum to be positive.

**Theorem.** For the actual physical q, if ell <= d/6 with d=min(u,L-v), then M_n(u,v) is Stieltjes, with an atom at ell^3 and a strictly positive density on (0,ell^3).

Proof. The Cauchy-Laplace bounds give |a| <= (1/4)(1/Re t+1/(L-Re t)), |a'| <= (1/4)((Re t)^(-2)+(L-Re t)^(-2)). Thus |q| <=(3/8)((Re t)^(-2)+(L-Re t)^(-2)) <=3/(4d^2). The distance of each diamond point to the nearer endpoint of the global interval (the endpoint nearer the real interval [u,v]) has squared magnitude <=(d+ell)^2+ell^2/12 <=589d^2/432. From (3),

    q_min >= 189/(5890 d^2),
    H_1(r) >= 63 ell/(5890 d^2).

The m=2 bound in (6) is <= (3/8)ell^3/d^4 <=ell/(96d^2). Successive ratios of the bounds (6) for m>=2 are <= (2/sqrt(3)) (3/4)/(36*6) < 7/1728. Hence

    sum_(m>=2)|H_m(r)| <= (18/1721) ell/d^2
                         < (63/5890) ell/d^2.

The last comparison is exact (106020<108423). Therefore H_1 dominates the entire remaining signed series, giving strictly positive density; the flat atom is positive. This proves every ordinary and shifted Hankel inequality for the specified short intervals. The condition is sufficient, not claimed sharp. Extension to long intervals and endpoint limits is the outstanding step of section 1.

## 4. Constant potential and rational-potential reduction

For constant q>=0 the entire T_20 sequence is positive without length restriction. Direct Dirichlet integration and the number of weak compositions give

    M_(n,m) = ell^(3n+1) (q ell^2)^m binom(n+m,m)/(3n+2)_(2m),

where the rising factorial has 2m factors. Pair each numerator n+j, 1<=j<=m, with denominator n+2j/3: the ratio is 1+(j/3)/(n+2j/3), a positive Hausdorff sequence (constant plus beta density). The remaining inverse linear factors n+(2j+1)/3 are positive Hausdorff as well. Products are represented by independent products of moment variables. This proves each insertion positive; summation follows by convergence of the mass series.

For a new rational model fix m>=1, c_0,...,c_m>0, ell=1. Define

    C_(n,m)(c)=(3n+1)! sum_(n0+...+nm=n)
       int_(d_i>=0,sum d_i=1)
          prod d_i^(3n_i+1)/(3n_i+1)! * (sum c_i d_i)^(-2m) dd.

Such models encompass products of m positive affine inverse-square weights via the Dirichlet/Feynman identity

    prod_(j=1)^m D_j^(-2)
       = Gamma(2m) int_(theta_j>=0,sum theta_j=1)
                     prod theta_j * (sum theta_j D_j)^(-2m) dtheta,

provided the affine D_j are strictly positive on the simplex. This includes either endpoint-directed rational potential insertions. General length ell is restored by scaling.

Use the beta integral with P=3n+2m+2:

    D^(-2m)=Gamma(P)/(Gamma(2m)Gamma(3n+2))
               int_0^infty t^(3n+1) (D+t)^(-P) dt.

The projective Dirichlet integral (derive by normalizing independent gamma variables) then gives the exact one-dimensional formula

    C_(n,m)(c)=1/Gamma(2m) int_0^infty
        t^(3n+1) sum_(n0+...+nm=n) prod (t+c_i)^(-3n_i-2) dt. (7)

For distinct c_i, the complete homogeneous polynomial identity

    sum_(sum n_i=n) prod x_i^n_i = sum_j x_j^(n+m)/prod_(i!=j)(x_j-x_i)

applied to x_i=(t/(t+c_i))^3 gives a compact signed density for (7). In term j change variable r=t/(t+c_j) and put D_ij=(1-r)c_i+r c_j. The result is

    C_(n,m)(c)=1/Gamma(2m) int_0^1 r^(3n+1)(1-r)^(m-1)
                      S_m(r;c) dr,
    S_m(r;c)=sum_j prod_(i!=j)
          D_ij/[(c_i-c_j)(D_ij^2+D_ij c_j+c_j^2)].       (8)

Indeed the factors (t+c_i)^3-(t+c_j)^3 split into the difference c_i-c_j and the positive quadratic; the t/(t+c_j)^2 dt factor becomes r/(1-r) dr. The expression is analytic in r on [0,1] for distinct c. At repeated nodes use moment continuity and, for any established positive case, weak compactness. By uniqueness on [0,1], (8) is an equivalent pointwise sign criterion for distinct nodes.

At r=0, S_m=(prod c_i)*(-1)^m times the divided difference of x^(-1/3) on nodes c_i^3, positive. At r=1, S_m=3^(-m)*(-1)^m times the divided difference of x^(-m) on nodes c_i, again positive. At m=1 positivity for every r follows directly: for x<y the denominator of D_y/(D_y^2+D_y x+x^2), written as D_y+x+x^2/D_y with D_y=(1-r)y+rx, is <=y+x+x^2/y<3y, whereas the analogous denominator D_x+y+y^2/D_x is >=3y. The difference divided by y-x is therefore positive.

**Exact all-node theorem for m<=3.** S_m(r;c)>0 for every distinct positive node set and every 0<=r<1 when m=1,2,3. Write a=r/(1-r)>=0. Dropping common positive (1+a)^m, the term of j is

    prod_(i!=j) (c_i+a c_j) / [(c_i-c_j) Q_ij],
    Q_ij=c_i^2+(1+3a)c_i c_j+(1+3a+3a^2)c_j^2.

Multiply by prod_(i!=j) Q_ij and the Vandermonde V(c)=prod_(i<k)(c_k-c_i). The numerator is

    P = sum_j (-1)^j V(c_without_j) prod_(i!=j)(c_i+a c_j)
                     prod_(i!=k,k!=j) Q_ik,

where nodes are indexed from 0. P is alternating, hence divisible by V. The attached exact sparse integer polynomial replay computes P/V, with respectively 10, 318, 13568 nonzero coefficients for m=1,2,3; all are strictly positive (minimum 1). The replay uses only multiplication/addition of monomials and exact division by the linear factors c_k-c_i; every remainder is asserted zero. This finite symbolic certificate proves the inequality for all positive real c_i, all a>=0, not just finitely many tested node sets or moment orders. The case r=1 is covered by the preceding divided-difference argument.

It follows that each of the first three rational inverse-square insertions is a positive compact moment sequence for arbitrary positive affine denominator parameters. Constant potentials are positive for every insertion order, but the general inequality S_m>=0 for all m is **unproved**. Exploratory high-precision sampling through m=48 was consistent with positivity, not used in the theorem. A further required step for the physical q is a suitable positive expansion or direct domination; the signed Cauchy decomposition of a does not by itself give a positive inverse-square mixture of q.

## 5. Status

New exact reduction to a transfer entry not ruled out by the prior fixed-endpoint no-go theorem, globally positive first transmutation term, all-order short-interval positivity theorem with explicit radius ell<=d/6, and rational model all-node certificates for m<=3. Global T_20 positivity, including long intervals and boundary limits, remains to be proved. Neither the local result nor the rational insertion certificates alone resolve B_n. See [exact replay](../sims/overlap-one-t20-rational-agent22.py).
