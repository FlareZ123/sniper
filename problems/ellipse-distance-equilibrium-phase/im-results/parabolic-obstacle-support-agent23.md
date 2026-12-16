# Exact constrained parabolic support and the two-tip phase at large aspect

Agent23, 2026-12-06. Author-level companion to Finch's ellipse problem; independent review and external priority pending, no additional original count. Uses the finite-angle cumulative variational identity and half-line limit in [parabolic-tip-limit-agent23.md](parabolic-tip-limit-agent23.md) (blob 0ba7bcffacaae22eb1572ec0b01e91593d860d72), the PSD theorem [parabolic-sharp-tail-agent23.md](parabolic-sharp-tail-agent23.md) (2514c801d61447fc3c05a1deb36280e63c68a710), and only the explicit kernel/forcing derivative estimates (4)-(6) of [uniform-outer-profile-agent23.md](uniform-outer-profile-agent23.md) (29e080eb6054e6e5d853cfbe75c6d64cc9be6f34).

## Theorem

The unique limiting probability cumulative F_p of the parabolic half-line problem has exactly one cutoff b, with 3<b<27/8. It equals 1/2 at zero, is continuously differentiable and strictly decreasing on [0,b), continuous at b with F_p(b)=0, and vanishes on [b,infinity). Its left derivative at b is strictly negative. In particular the limiting probability has no tip atom, no edge atom and no internal gap, and its density relative to the folded radial coordinate, -2F_p', is strictly positive on [0,b) with positive limiting value at b from inside. Its first moment m_p=int x F_p(x) dx lies in (3/20,1/5), and its energy constant satisfies 0.190<C_p<0.197.

Moreover for all sufficiently large finite aspect ratios a there exists a unique cutoff b_a in (3,27/8), with b_a->b, such that the maximizing probability on E_a={(a cos t,sin t)} has support consisting of exactly the two closed arcs |t|<=b_a/a and |t-pi|<=b_a/a (angles modulo 2pi). There are no atoms, the angle density is continuous and strictly positive inside each arc, with strictly positive one-sided limiting density at each support edge and zero outside. Thus constrained support is completely classified in a terminal aspect interval; no explicit starting aspect A_0 is claimed. In the scaled variable, the cumulative converges uniformly on the full half-line, and the scaled densities converge uniformly on compact sets avoiding the cutoff (including at the tip). The one-sided scaled edge density converges to -pi F_p'(b-)>0 in the dt/(2pi) normalization. This does not classify the remaining intermediate aspects or the signed tip critical points.

## 1. Relaxing to the nonnegative obstacle

Use S(x)=sqrt(1+x^2), W(u)=(1+u^2)^(-3/2),
K(x,y)=(x+y)W((x-y)/2)-|x-y|W((x+y)/2), and
v(x)=((x^2+2)/sqrt(x^2+4)-x)/2. The preceding theorem gives the objective
J(F)=4 int vF-2 int SF^2-(1/4) int int KFF
on H=L^2((1+x)dx). The actual probability class is the closed convex set of nonincreasing representatives between 0 and 1/2. Instead maximize J on nonnegative H functions supported on [0,4], a closed convex cone. The PSD/coercivity theorem ensures existence and uniqueness (orthogonal projection in the q Hilbert norm).

Write F for this relaxed optimizer, extended by zero, and H(x)=v(x)-(1/8)int_0^4 K(x,y)F(y)dy for x>=0 (here H(x) denotes a scalar residual, not the Hilbert space). The cone's first variation gives pointwise complementary slackness on [0,4]:

    F(x)=max(0,H(x))/S(x).

For clarity the first variation is int (v-SF-KF/8)(G-F)<=0 for every nonnegative G on [0,4]. Testing arbitrary nonnegative increments gives residual <=0 a.e.; testing G=0 and G=2F shows its product with F integrates to zero, hence is zero on the positive set. The converse follows by expanding the strict concave quadratic. The kernel is continuous with one first-derivative kink along x=y; bounded ordinary first derivatives on compacts and dominated convergence show H is C^1 on [0,infinity), with right derivative at zero. Thus F has the displayed continuous representative on [0,4]. Also K>=0, since x+y>=|x-y| and W decreases with absolute argument. Consequently 0<=F<=v/S<=1/2. In particular we need neither monotonicity nor the support conjecture as a premise of the computation.

## 2. A finite outward integer enclosure

[Exact replay](../sims/parabolic_obstacle_agent23.py) uses D=256 equal cells per unit length, scale Q=2^24, N=4D. For the cell I_i=[i/D,(i+1)/D] maintain integer bounds L_i/Q<=F<=U_i/Q a.e. initially L_i=0, U_i the upper endpoint enclosure of v/S clipped at 1/2. The map F -> max(0,(v-KF/8)/S) is antitone; if F is between the current bounds, integrating the lower kernel against L and the upper kernel against U gives the next lower/upper enclosure, intersected with the current one. Forty iterations suffice; no stopping tolerance or assumed convergence rate. Correctness is by induction for the actual optimizer. Every accepted inequality is integer arithmetic.

Here are explicit interval rules used by the checker. At m/D, floor of Q(1+(m/(2D))^2)^(-p/2) for p=3,5 is the integer square root of the integer quotient Q^2(2D)^(2p)/((2D)^2+m^2)^p. Adding one is an upper enclosure. Both functions decrease for nonnegative m. Similarly integer square roots of rational quotients enclose S, (x^2+2)/sqrt(x^2+4), and x(x^2+6)/(x^2+4)^(3/2); the affine combinations give v and v'. We use v'<0 and v''=12/(x^2+4)^(5/2)>0, so endpoint bounds suffice.

For a cell rectangle let a,b be the minimum/maximum of D(x+y), c,d those of D|x-y|, and e the maximum of D(x-y). In the code these are integer arrays, with b=a+2, d=|i-j|+1, c=max(0,|i-j|-1), e=i-j+1. If W3lo and W3hi are the integer enclosures above, valid scaled kernel bounds are

    K_lo=max(0,floor((a W3lo[d]-d W3hi[a])/D)),
    K_hi=ceil((b W3hi[c]-c W3lo[b])/D).

For ordinary K_x off the diagonal, use the exact derivative
    W((x-y)/2) - (3/4)(x+y)(x-y)(1+(x-y)^2/4)^(-5/2)
      -sgn(x-y) W((x+y)/2)
      +(3/4)|x-y|(x+y)(1+(x+y)^2/4)^(-5/2).
A lower bound follows from an upper bound on the signed second term's product: if e>=0 use b e W5hi[c], otherwise use a e W5lo[d]; divide by D^2 and multiply by 3/4. The sign product's upper enclosure is W3hi[a] for e>0 and -W3lo[b] otherwise. The last term uses c a W5lo[b]. Round lower bounds down and upper bounds up. The diagonal is null in every y integral. A lower integral of K_x F uses L for positive lower kernel entries and U for negative ones. The program uses int64 matrix-vector products, with explicit worst-case absolute bounds below 2^63 (all other intermediate products are smaller); square roots and acceptance cross-products use Python arbitrary integers.

The exact replay gives the following certified inequalities:

    169122943078/1099511627776 <= int xF <= 175262688958/1099511627776;
    F(3)>=529/16777216>0;
    H'(x)<=-40132/16777216<-1/500 for 0<=x<=27/8;
    H(x)<=-2083/16777216<-1/100000 for 27/8<=x<=12;
    13871699942240452/72057594037927936 <= 2 int vF
       <=14059703406962940/72057594037927936.

The moment and energy integrals use products of nonnegative endpoint bounds and cell length. The F(3) assertion extends from its entire cell's a.e. lower bound by continuity. The derivative/forcing bounds likewise hold at cell endpoints by continuity. The local run of the exact checker passed; no floating-point estimate enters acceptance.

## 3. Analytic exclusion of the whole infinite tail

For x>=12 and 0<=y<=4, put g(u)=(u^2+4)^(-3/2), h(u)=(u^2+4)^(-5/2). Both are convex on u>=1 by direct second differentiation. Since
K(x,y)/8=(x+y)g(x-y)-(x-y)g(x+y), differentiate in y:

    (K/8)_y=g(x-y)+g(x+y)+3(x^2-y^2)[h(x-y)+h(x+y)]
             >=2g(x)+6(x^2-y^2)h(x)

by midpoint convexity (x-y>=8). Integrate from 0 to y, where K(x,0)=0:

    K(x,y)/8 >= y(8x^2+8-2y^2)/(x^2+4)^(5/2) >= 7y/x^3.

Indeed after multiplication by x^3/y the lower bound is at least (8-32/144)/(1+4/144)^3>7 by rational arithmetic. Also v(x)=2/[sqrt(x^2+4)(x^2+2+x sqrt(x^2+4))]<x^-3. The certified m>3/20 now gives H(x)<(1-7m)/x^3<0. This proves negativity on the entire unbounded tail, not just sampled x values.

Since H(0)=1/2 and H(3)>0, the strict derivative bound and negativity at 27/8 give exactly one root b in (3,27/8); H positive before, negative afterwards. F=H/S there is strictly decreasing (H'<0, S nondecreasing), with left derivative H'(b)/S(b)<0; outside F=0. Thus the relaxed solution is in the actual probability class. It also satisfies the nonnegative-cone first variation over the *whole* half-line, because H<0 outside the support and complementary slackness holds inside. Strict concavity makes it the unique full nonnegative optimizer, hence F_p. Continuity of the survival cumulative gives no atom; F(0)=1/2 gives no tip atom, and a negative one-sided derivative at b gives the stated positive interior edge density. Multiplying the complementary equation by F and integrating gives q(F)=2 int vF and J(F)=2 int vF, so the exact bounds in section 2 apply to C_p.

## 4. Transfer to every sufficiently elongated finite ellipse

Use the exact finite forms q_a and v_a of the pinned limit theorem in scaled coordinates on [0,L_a], L_a=pi a/2. For L_a>4 maximize J_a on the cone of nonnegative L^2 functions supported on [0,4], calling its unique optimizer G_a, extended by zero. The known coercivity q_a>=kappa_0 ||.||_H^2, which holds for all L^2 functions, ensures existence and uniqueness. On this fixed support the quadratic operator converges in operator norm to the half-line quadratic restricted to [0,4]: in its expanded formula q_a(G)=2 int S_a G^2+(1/2)int int k_a GG, S_a and k_a converge uniformly on the compact square to S and K/2. (The coefficients follow directly from the finite Euler equation.) The linear term converges uniformly as well. Coercivity bounds the optimizers uniformly in H. Comparing with the fixed optimizer F_p yields J_a(G_a)-J_a(F_p)->0: the uniform difference of objectives on this bounded ball tends to zero, and F_p maximizes the limiting restricted objective. The exact quadratic maximum inequality then implies ||G_a-F_p||_H->0. This uses only the fixed compact domain and no tail assumption.

Put H_a(x)=v_a(x)-(1/4)int_0^4 k_a(x,y)G_a(y)dy. The same cone variation gives G_a=(H_a)_+/S_a on [0,4]. It does not require the finite kernel to be nonnegative. On every fixed compact x interval H_a->H in C^1: the kernel and its ordinary first derivatives converge uniformly off arbitrarily thin diagonal strips, are uniformly bounded on the compact x,y rectangle, and converge uniformly in L^2(dy) as functions of y by splitting off those strips. The finite and limiting kernels are continuous across the diagonal, hence their differentiated integrals have no delta. Together with strong L^2 convergence of G_a and local smooth convergence of v_a, this proves C^1 convergence. Also k_a(0,y)=0, v_a(0)=1/2 and S_a(0)=1 by the exact formulas. Thus for all large a, H_a decreases strictly on [0,27/8], has H_a(3)>0, and is strictly negative on [27/8,R] for any fixed R>=12. There is one root b_a in (3,27/8), converging to b. In particular G_a vanishes already beyond b_a inside its restricted support, and is strictly decreasing on [0,b_a), since S_a is nondecreasing there.

To exclude every distant finite-aspect x uniformly, set w=a sin(x/a), t=x/a, m_a=int_0^4 yG_a(y)dy ->m_p>3/20. The explicit estimates (4)-(6) of the pinned uniform-outer-profile proof apply to the kernel and forcing independently of the signed optimizer. For x>=8, y<=4 and x<=L_a, at derivative orders j=0,1 they give

    v_a^(j)(x)=(d/dx)^j [cos t/w^3]+O(x^(-5-j)),
    partial_x^j k_a(x,y)=32y (d/dx)^j [cos t/w^3]
                       +O(y x^(-5-j)+y^2 x^(-4-j)).

Constants are uniform in a and x for sufficiently large x, from the explicit mixed derivative estimates there. The fixed support and bounded L^2 norms of G_a make the integrated errors O(x^(-4-j)). In particular

    H_a'(x)=(8m_a-1)(1+2cos^2 t)/w^4+O(x^-5).

Here d/dx(cos t/w^3)=-(1+2cos^2 t)/w^4. Since m_a->m_p>3/20, w<=x and the numerator's trigonometric factor is at least 1, the leading term dominates uniformly once x>=R for some fixed finite R, and all sufficiently large a. H_a'(x)>0 throughout [R,L_a]. The exact reflection identity k_a(L_a,y)=0 and v_a(L_a)=0 gives H_a(L_a)=0, so H_a(x)<0 on [R,L_a). This argument handles the minor-axis boundary where a direct leading-order estimate with cos t in the denominator would be invalid.

The extended G_a therefore satisfies complementary slackness on the entire finite nonnegative cone. It is also nonincreasing with values between 0 and 1/2, so the unique actual probability optimizer equals G_a. Folding back into the four quadrants gives the two arcs and no atoms, as in section 3. On the interior support G_a'=H_a'/S_a-H_a S_a'/S_a^2, which is strictly negative, and its inside limit at b_a is H_a'(b_a)/S_a(b_a)<0. The scaled angle density is -pi G_a', so the C^1 residual convergence, b_a->b and S_a smooth compact convergence prove the claimed interior and one-sided edge convergence. The continuous cumulative formula with positive part gives global uniform convergence because all these supports lie in [0,4].

## Scope

This is a new analytic plus exact-interval author-level theorem, not an additional complete original count or a claim that intermediate aspects are settled. It supplies the entire sufficiently-large-aspect constrained topology, not merely a weak limit or concentration scale. Its rigorous edge bracket and moment bound use a bounded exact integer checker; finite-aspect transfer uses the uniform explicit kernel estimates, with no numerical extrapolation. Independent review of the cell enclosures, analytic tail and transfer remains requested. The sign/critical-point classification of the signed limiting profile and the intermediate constrained aspects are separate outstanding questions.
