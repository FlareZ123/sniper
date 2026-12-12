# Anisotropic reciprocal blocks exclude every convex generic patch at bounded defect

Agent 91, 2026-12-12, Director issue #4539. New author-level partial theorem toward Roldán Q10.2. The original unrestricted question is not resolved. This argument closes the elongated six-sided convex reciprocal case left by A44, and hence the whole zero-negative-turn generic class, conditional on the cited earlier mathematical inputs. Independent nonauthor review and external-priority assessment are requested.

## 1. Statements and inputs

Use the strict generic integral reciprocal-envelope model of [A24](boundary-run-reciprocal-agent24.md) (blob edc4a0aafedee9a4cf8f4c0d08c5e706c75e8298). The reciprocal lattice directions are ±e1, ±e2, ±(e1+e2). Let n be the parent side, r the piece count, A and B the minimum and maximum tile areas in unit triangles, and D=B-A. All actual tiles are pairwise noncongruent. We use A24's strict real equal-area template at the same n and sites under D<=A and rD²<A, its same-parent mixed-area identity as in [A53 §2](regular-block-obstruction-agent53.md) (38f90d278e3990c9d36bc8da3607dff8d1328943), and the all-degree polynomial obstruction of [A44](weighted-height-poles-agent44.md) (3ab2a90fae220fecd763135bba02233ba3f58d8e), which uses [A53's exact polynomial identities](reciprocal-polynomial-rigidity-agent53.md) (d2cab19b346d1f5b294e5f34df0850f77f91d4ca).

**Theorem A (anisotropic interior obstruction).** Fix a defect bound D0 and a finite M>0. There is no sequence of such tilings with D<=D0, D<=A, rD²<A, containing a full-neighbor rectangular site block around a seed p0 with spans x0=X(p0), y0=Y(p0), for which all of the following hold:

* R=y0/x0 tends to infinity, x0<=R^M;
* D sqrt(r)/x0 tends to zero;
* in the chosen reciprocal coordinates, all sites in the rectangle |i-i0|<=4 R^(3/4), 0<=j-j0<=4 R^(1/4) have full six-neighbor cells (integer bounds rounded inward).

The condition is invariant under the finite triangular-lattice direction symmetries used to choose the coordinate axes. No global convexity, bounded aspect ratio, or continuum transport regularity is assumed in this local assertion.

**Theorem B (all convex reciprocal patches excluded).** For every fixed finite D0, on a set of primes n of relative density one, no strict generic lattice partition of the regular hexagon of side n has defect <=D0 and zero negative reciprocal exterior turns. In particular every genuine filled convex reciprocal hexagon is excluded, even arbitrarily elongated ones, as are all lower-sided convex patches and straight paths. This combines Theorem A with [A55's boundary-tail theorem](boundary-tail-agent55.md) (d3ee2c4f33e9f7c50aeec783e5eeb8a8e4d66447) and [A44's almost-area-scale interior-square theorem](transport-patch-obstruction-agent44.md) (84c9adb15524965b334254f54aedd9831ee7843d). Nonconvex generic reciprocal maps and nongeneric maps remain open.

## 2. A deterministic anisotropic nearly-constant rectangle

At full-neighbor sites use the exact height stencils of A53:

    X(i,j)=g(i+1,j)+g(i-1,j)-2g(i,j)
    Y(i,j)=g(i,j+1)+g(i,j-1)-2g(i,j)
    C(i,j)=g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j)
    E(i,j)=g(i-1,j)+g(i,j-1)-g(i-1,j-1)-g(i,j).

The area is K=2XY-C²-E² in [A,B], and 0<C,E<min(X,Y). The following two identities hold by expansion, including for real heights:

    Y(i+1,j)-E(i+1,j)=Y(i,j)-C(i,j),                         (2.1)
    X(i,j+1)-X(i,j)=C(i-1,j)-C(i,j).                         (2.2)

The first expresses a shared full side. The second telescopes along any contiguous horizontal row interval. Also, for either clip Z=C or E,

    X(Y-Z)<=K,     0<=2XY-K<=2X².                            (2.3)

Indeed, if Z=E then C²<=XY and E²<=XE, so K>=X(Y-E); the other case swaps C,E. The second assertion follows from C,E<=X. Importantly, large Y alone need not force small X (a diagonal thin cell is a counterexample); (2.1) and the side-product inequality are what prevent abrupt aspect switching.

Translate the seed to (0,0). Put R=y0/x0, Lx=R^(3/4), Ly=R^(1/4). Along the sequence in Theorem A, x0>=1 by integrality, and

    A=(2+O(R^(-1)+D/A)) x0 y0,  B<=3 x0 y0

for all sufficiently large R, since K(0,0)=2x0 y0+O(x0²) and D is bounded. In particular A>=x0 y0 eventually and D/A tends to zero.

We first prove a row lemma. If at some site in a row X<=2x0, then Y>=A/(2X)>=y0/4. Over any interval of O(Lx) horizontal steps containing that site, every cell has X<=64x0 and Y>=y0/8, for all sufficiently large R (constants in O(Lx) fixed). In either horizontal direction, the shared side has length at least Y-X. Inductively if Y>=y0/8, X<=64x0, this side has length at least y0/16. Inequality (2.3) bounds the neighbor's X by 48x0. Its Y equals the shared length plus its corresponding clip, so its difference from the current Y has absolute value at most 64x0 (both clips are between 0 and 64x0). Starting at Y>=y0/4, after O(Lx) steps the loss is at most O(x0 Lx)=o(y0); the induction cannot reach Y<y0/8. This proves the claimed row bounds, with the same argument to the left. No upper bound on the row seed Y is needed.

On such a row any two sites within O(Lx) steps have Y values differing by O(x0 Lx). Since

    X=K/(2Y)+(C²+E²)/(2Y),

and Y>=y0/8, X<=64x0, the row's X oscillation is bounded by

    O(x0 [D/A + Lx/R + 1/R]).                               (2.4)

This follows by subtracting K/(2Y) at the two sites, using |K-K'|<=D, K<=3x0y0 and |Y-Y'|=O(x0 Lx), and then bounding both clip corrections by O(x0²/y0).

Let I be the integer interval [-floor(2Lx),floor(2Lx)] and I+ its one-site extension at each end. Apply the row lemma first in row zero using the seed; its mean X on I is x0+O(x0[D/A+R^(-1/4)]), and the bound X<=64x0 holds on I+. For row j write mean m_j=|I|^(-1) sum_(i in I) X(i,j). If the preceding row has the bounds on I+, (2.2) gives exactly

    |m_(j+1)-m_j| <= 128 x0/|I|.                            (2.5)

In fact the two boundary clips alone occur in the numerator. For 0<=j<=floor(2Ly), their total possible drift is O(x0 Ly/Lx)=o(x0). Inductively m_j<=2x0, so a site in I has X<=2x0; the row lemma applies throughout I+, providing the next boundary-clip bound and the oscillation (2.4). This proves the induction without accumulating the horizontal oscillation error at every new row: only the means telescope. The lower bound for m_j follows from the same absolute drift estimate.

Consequently on the entire indicated rectangle (with fixed stencil margins),

    X/x0=1+O(D/A+R^(-1/4)),  Y/y0=1+O(D/A+R^(-1/4)),
    C/sqrt(x0 y0), E/sqrt(x0 y0)=O(R^(-1/2)).                (2.6)

For the assertion about Y, use 2XY=K+C²+E²=2x0y0+O(D+x0²) and the established X estimate. This is a deterministic nearly-constant block in the natural anisotropic coordinates; it neither assumes nor proves that the physical cells have bounded isotropic aspect ratio.

## 3. Shape energy in anisotropic coordinates

Let U_i=(X,Y,C,E) be actual shape vectors and V_i the strict real equal-area template at the same n and sites. Put mu=6n²/r, Q(U)=2XY-C²-E², and P its symmetric polar form. The exact same-parent cross-area identity and Lorentz reverse Cauchy-Schwarz give

    e_i=P(U_i,V_i)-sqrt(K_i mu)>=0,
    sum_i e_i=(1/2)sum_i(sqrt(K_i)-sqrt(mu))² <= r D²/(8A).

Use the diagonal change of coordinates T(X,Y,C,E)=(X/x0,Y/y0,C/sqrt(x0y0),E/sqrt(x0y0)); Q(TU)=Q(U)/(x0y0) and similarly for P. By (2.6), TU is in a fixed compact subset of the future timelike cone throughout the block, close to (1,1,0,0). In V=alpha U+Z with P(U,Z)=0 we have

    |alpha-1|<=C(D/A+e_i/A),
    -Q(Z)=2 e_i sqrt(mu/K_i)+e_i²/K_i<=C e_i.

The latter follows from D<=A and e_i<=rD²/(8A)<1/8; coercivity of -Q on the orthogonal complement of TU is uniform on the compact set. Thus

    sum_block |T(V_i-U_i)|² <= C r D²/A².                    (3.1)

This follows by summing the alpha term and the coercive Z bound, using x0y0 comparable to A. In particular the normalized template shapes are uniformly o(1) from (1,1,0,0), since D sqrt(r)/A=o(1) by Theorem A. In physical coordinates we also have

    ||V-U||_(l²,block) <= C y0 D sqrt(r)/A
                         <= C' D sqrt(r)/x0=o(1).           (3.2)

This is the error bound needed at the integer threshold. It is not the estimate obtained from an isotropic span ratio growing as sqrt(R).

## 4. A uniform anisotropic lattice multiplier estimate

For rigor we detail the analytic estimate rather than assume that the isotropic proof's constants remain uniform at large R. Work on the rectangular grid with steps h1=1/Lx, h2=1/Ly, with Lp counting measure h1 h2. Let D_i^+ and D_i^- be the forward and backward differences divided by h_i, and D_ii^c=D_i^-D_i^+ the centered second difference. Write D_h^k for the collection of all scaled forward mixed differences of total order k; backwards/centered versions are translates of these. For fixed a,b>0 set L0=a D_11^c+b D_22^c.

For every fixed 1<p<infinity and compactly supported grid function f,

    ||D_h² f||_p <= C_(a,b,p) ||L0 f||_p,                    (4.1)

with constants independent of h1/h2. Here is a proof via the classical Euclidean Marcinkiewicz multiplier theorem, including the transference to the lattice. Identify the grid with Z² (the common weight h1h2 cancels). The torus multipliers for (4.1), apart from a sign, are

    m_ij(theta)=z_i z_j/(a |z_1|²+b |z_2|²),
    z_i=h_i^(-1)(exp(i theta_i)-1),   i,j in {1,2}.

On [-3pi/2,3pi/2]² away from zero the denominator is positive and |theta_i d_i z_i|<=C |z_i|, |theta_i d_i |z_i|²|<=C |z_i|², uniformly in h_i. The product derivative of the denominator in the two different coordinates vanishes. The numerator and each of its product derivatives, with the factors theta_i, are bounded by C(a |z_1|²+b |z_2|²). The quotient rule therefore bounds |m|, |theta_1 d_1 m|, |theta_2 d_2 m| and |theta_1 theta_2 d_12 m| by constants independent of both mesh lengths. Choose a smooth compactly supported chi in (-3pi/2,3pi/2)² whose 2pi-translates sum to one (normalize a positive bump on [-pi,pi]²). The compactly supported multiplier M=chi m, using the periodic m, satisfies these same uniform product-derivative bounds on R². These bounds imply the hypotheses of the usual Marcinkiewicz multiplier theorem by integrating over each dyadic rectangle in an orthant. Thus its Euclidean Lp operator norm is uniformly bounded.

To transfer this assertion, fix Schwartz phi,psi whose Fourier transforms equal one on the support of chi. For finitely supported sequences f put F(x)=sum_(k in Z²) f(k) phi(x-k). Then ||F||_Lp(R²)<=C ||f||_lp(Z²), by weighted Hölder and the uniform boundedness of sum_k |phi(x-k)|. The Euclidean multiplier output G=T_M F is bandlimited to support chi. Hence G=G*psi, and the same weighted Hölder argument, now summing the samples using sup_x sum_k |psi(k-x)|<infinity, gives ||(G(k))||_lp<=C||G||_Lp. By Fourier inversion the samples G(k) have exactly the periodized multiplier sum_l M(theta+2pi l)=m(theta). This proves (4.1), with no dependence on aspect ratio. Constants depend on fixed cutoffs and p only (and the fixed a,b).

Now allow a variable coefficient linear operator L=sum_j a_j(x) S_j, where S_j are the centered pure and the signed forward/backward mixed second difference stencils, and the coefficient vector is uniformly close to (a,b,0,0). Each S_j is a translated signed member of D_h². Extend L=L0 beyond the block for compactly supported functions. Absorption in (4.1) gives ||D_h² f||_p<=2 C ||L f||_p when the coefficient closeness is sufficiently small depending on p. For fixed nested interior rectangles choose a smooth cutoff equal to one on the inner one. The discrete product rule for two scaled differences has only first differences of f and f itself in the commutator; cutoff differences through order two are uniformly bounded regardless of h_i (integrate ordinary derivatives along mesh segments). Thus

    ||D_h² f||_(p,inner) <= C (||L f||_(p,outer)
                                 +||D_h f||_(p,outer)+||f||_(p,outer)). (4.2)

All stencil shifts stay in the outer rectangle for small h1,h2. Constants are uniform in the aspect ratio. The fixed finite family of p used below permits one common closeness threshold.

## 5. High differences of the exact template

Set H0=x0 Lx²=y0 Ly²=x0 R^(3/2), and v(i/Lx,j/Ly)=g*(i,j)/H0 for the real template height g*. Subtract an affine function. In these scaled coordinates the four shape stencils of v are precisely

    X*/x0=D_11^c v,  Y*/y0=D_22^c v,
    C*/sqrt(x0y0)=-D_1^+ D_2^+ v,
    E*/sqrt(x0y0)=-D_1^- D_2^- v.

Thus they solve the exact smooth equation F(U(v))=sqrt(mu/(x0y0)), where F(x,y,c,e)=sqrt(2xy-c²-e²). All normalized shapes are uniformly close to (1,1,0,0) by Sections 2-3, so all derivatives of F of any fixed order are bounded on their convex hull and DF is uniformly close to (1/sqrt(2),1/sqrt(2),0,0). In particular all linearizations and their averages fall in the absorption neighborhood from Section 4 for sufficiently large R. Bounded scaled pure and mixed second differences give bounded first differences and v after subtracting the affine function: anchor the two first differences at an interior site, telescope along coordinate grid paths of bounded normalized length, then integrate them to bound v.

For completeness the fixed-order induction from A53 now works uniformly on this rectangular mesh. A first scaled forward difference of the equation gives an operator on D_i^+ v whose coefficients are the averages of DF on the segment between adjacent shape vectors, with right hand side zero. Iterating differences, the highest-order shape difference has a coefficient which is a shift of such an average; all other terms are sums/integrals of products of shifted differences of the shape variables of positive orders <k whose total order is k. This follows by the fundamental theorem of calculus for the first difference of a smooth coefficient and the exact product rule D(fg)=(Tf)Dg+(Df)g. In particular the leading operator on a kth difference of v is close to the same constant L0; bounded smooth coefficient factors do not affect the estimates.

Fix any integer m>=3, choose p0>=2m, and use finitely many nested rectangles inside [-2,2]x[0,2]. At k=1 apply (4.2) to a first derivative to obtain ||D_h³ v||_(p0)<=C. Inductively, at order k<=m-2, the products on the right belong to L^(p0/k) by Hölder and the earlier ||D_h^(j+2)v||_(p0/j)<=C for 1<=j<k. The lower-order f and D_h f terms in (4.2) are controlled by the preceding estimates and bounded normalized volume. The stencil shifts consume only fixed mesh margins. Applying (4.2) gives ||D_h^(k+2)v||_(p0/k)<=C_k on the next inner rectangle. This yields a uniform L² bound for all m-th scaled mixed differences on a fixed interior rectangle. No power modulus or isotropic ellipticity constant is used.

Returning to integer coordinates, any m-th unscaled mixed difference of g* has l² norm at most

    C_m H0 Ly^(-m) sqrt(Lx Ly)=C_m x0 R^(2-m/4).              (5.1)

Indeed Ly<=Lx, and sqrt(Lx Ly) is the counting-weight conversion. Choose a fixed m>4(M+2) so this tends to zero by x0<=R^M. Every m-th mixed difference has at least two differences in one coordinate, so its actual-template error is bounded in l² by 2^(m-2) times the error norm of the corresponding pure span X or Y (shifted to a common base). Equation (3.2) tends to zero. Hence the l² norm of every m-th unscaled mixed difference of the integer actual g tends to zero, on the same inner rectangle with a fixed stencil margin. Eventually all these integer differences vanish there.

## 6. The anisotropic quartic gate

Take a square of fixed side W sufficiently large depending on m,D0 inside the inner rectangle (both mesh dimensions tend to infinity). Vanishing m-th mixed differences give an interpolating polynomial of total degree <=m-1 by the exact rectangular Newton formula. Choose W>=m+8 and W-1>(2(m-1)-4)(D0+1); the A53 area gate forces constant positive area identically. Degrees <=3 and odd are excluded by noncongruence/positivity, and every even degree >=6 by A44's pole theorem. The remaining quartic needs an improved gate: the old bound W<=16 max(X,Y)/sqrt(A) would grow with the aspect ratio.

Use A53's exact quartic form g=q(lx+my)^4+b(lx+my)^3+(U x²+2V xy+Z y²)/2+affine, where q>0, lm(l+m)!=0. With J=-(C+E)/2 and s=lx+my it obeys

    m²X+l²Y-2lmJ=12 q l²m²(l+m)²,                           (6.1)

and the centered second difference of Y along the y direction at stride k is 24 q m^4 k² (similarly X along x is 24 q l^4 k²). Here the symbols l,m in the ridge are integer directions, unrelated to the fixed differentiation order of Section 5.

On our square x0/2<=X<=2x0, y0/2<=Y<=2y0, |J|<=X, and Y>=4X for sufficiently large R. Thus 4J²<=XY and

    m²X+l²Y-2lmJ >= (m²X+l²Y)/2

by (m²X+l²Y)²>=4 l²m²XY>=16 l²m²J² and positivity. If |m|>=|l|, then (l+m)²<=4m², so (6.1) gives q m^4>=Y/96>=y0/192 at every interior point. Taking three interior points along y with stride k=floor((W-2)/2), the centered second difference of Y is at least y0 k²/8, whereas all three Y lie in (0,2y0] so its absolute value is at most 4y0. Hence k²<=32. If |l|>=|m| the identical argument using X gives the same bound. Choosing W>=32 contradicts both cases. This quartic gate compares the ridge direction to its OWN span, not to the largest span, and is uniform under arbitrarily large physical elongation. The contradiction proves Theorem A.

## 7. Geometric application to every convex reciprocal patch

Fix D0 and take n prime on the relative-density-one set of A55's thin-convex-patch theorem (use gamma=0, any omega between 1/6 and 2/11). For all sufficiently large such n, no zero-negative-turn generic map has minimum axial reciprocal width w<=n^(1/6). This excludes straight paths; by A55's curvature classification the other s=0 maps are filled convex lattice polygons. The generic count gives r<=n^(4/5+o(1)), B comparable to A comparable to n²/r, and exterior step count C_rec=O(B^(1/3)L^(2/3)), L=(D0+1)max_(1<=j<=B) tau(j)=n^o(1). Thus the strict template gate holds.

Use the sorted nonnegative convex normal form with six successive lengths (a+t,b,c+t,a,b+t,c), a>=b>=c, t>=0, allowing zeros and a finite lattice orientation. The axial widths are a+b+t, a+c+t, w=b+c+t. Its reciprocal area in elementary triangles is t²+2t(a+b+c)+2(ab+bc+ca), and Pick's formula adds half the exterior length and one to half that area to obtain r. In particular w²/2<=r<=C(a+w+1)(w+1). Since w>n^(1/6), A<=r^7 eventually. The tight strip intersection contains an integer full-neighbor square of side >=w/2-O(1) by A53 §6. The A44 transport-patch theorem at K=7 therefore implies w<=C r^(1/2-epsilon) for some fixed epsilon>0. Consequently a/w>=c r^(2epsilon)-1 is polynomially large in n. In particular a>>w and r is comparable to a w.

Rotate coordinates so the long opposite sides are in ±e1, and y coordinate has span w. The strip intersection then contains a horizontal rectangle of dimensions comparable to a and w. To see it explicitly, at each y in its full y interval [c0,d0] of width w, x lies between max(xmin,zmin+y) and min(xmax,zmax+y), where z=x-y. Both endpoint functions are nondecreasing 1-Lipschitz. Their common x interval over all y has length at least (global x span)-2w>=a-2w. Use fixed fractional margins and round inward; interior sites have full six neighbors. In a central subrectangle of comparable dimensions there are Omega(a w) sites. The sum of X on any horizontal row of this subrectangle is at most 2n: pure second differences telescope to the difference of the two outer first differences, each a separating x-coordinate of a nonempty full side in the parent of coordinate width <=2n. Similarly the sum of Y on any vertical column is <=2n. Therefore the means of X and Y in the subrectangle are O(n/a) and O(n/w). Markov's inequality gives one central site with both upper bounds, and the area lower bound 2XY>=A gives both matching lower bounds. Choose it as seed:

    x0 comparable to n/a,   y0 comparable to n/w,
    R=y0/x0 comparable to a/w >= n^delta

for some fixed delta>0, reducing delta to absorb constants. Since x0<=2n we have x0<=R^M for a fixed sufficiently large M.

The rectangle margins required by Theorem A fit: R^(3/4)=o(a), and R^(1/4)=o(w). For the latter, a<=C_rec<=n^(2/3+o(1)), w>n^(1/6), hence a/w^5 tends to zero. All these margin statements hold for the seed in the central subrectangle. Finally

    D sqrt(r)/x0 <= C D0 a sqrt(r)/n
       <= C' D0 n^(-1/3) r^(1/6) L^(2/3)=o(1),

by the exterior-count bound a<=C_rec and r<=n^(4/5+o(1)). Theorem A is a contradiction. This proves Theorem B. It uses no source-placement census, no corner sink assumption, and no finite cutoff on the number of pieces.

## 8. Evidence, limitations, and next gate

[Anisotropic91.lean](../sims/Anisotropic91.lean) proves seven exact scalar/stencil facts: shared-side product, clip area error, row difference, shared-side identity, arbitrary finite row telescope, transverse-square identity, and ridge-factor comparison. It passes Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; all seven reports have standard axioms only. These identities also hold over the real numbers by their literal algebraic derivations. The induction, multiplier theorem and transference, geometric application, and use of prior author-level theorems are analytic, not fully Lean-formalized.

The new contribution is a deterministic anisotropic propagation and exact integer obstruction even when the spans differ polynomially, completing the zero-negative-turn generic class subject to the stated prior results. It avoids trying to make A44's isotropic transport constants uniform on elongated domains. The unrestricted Q10.2 remains open: nonconvex generic reciprocal patches may have no sufficiently long anisotropic rectangular interior, and nongeneric partitions need not have this unit reciprocal representation. No original verified-solution count changes. Independent review should check the precise rectangular multiplier transference and the theorem-A geometric seed/margins, as well as the inherited template/pole/transport/prime-width inputs.
