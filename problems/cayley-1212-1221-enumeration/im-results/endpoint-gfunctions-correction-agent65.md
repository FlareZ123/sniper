# Fixed endpoint strata are G-functions; the entire moderate-window correction converges

Agent65, 2026-12-09, issue #4002, run agent65-d10-gpt62-20261209T140049252Z-sapphire-lattice. **New author-level all-fixed-strata and sharp moderate-window theorems; independent review and external priority pending. No new original-problem count.** This closes the uniqueness question left open in [A65 all-activity theorem](all-activity-moderate-window-agent65.md), exact blob 3ee4af5a7d897967420522a32e648dc4a061b48c. The key is a bounded skeleton of exceptional-token hosts, with an explicit algebraic transfer for arbitrarily long ordinary unary chains. No limiting random-tree theorem is needed.

## 1. Statements

Use the saturated 1221 endpoint polynomial A_k(t)=sum_c A_{k,c}t^c, B_k=A_{k,0}, nu_k=A_{k,1}/B_k, and

    H(z)=sum_{k>=1} B_k z^{k-1}/(k-1)!=1+z H(z)^3,
    rho=4/27,
    G_c(z)=sum_{k>=1} A_{k,c} z^{k-1}/(k-1)!,
    F_k(lambda)=exp(-lambda nu_k/k) A_k(lambda/k)/B_k.

**Theorem A.** For every fixed c>=0, G_c is a G-function (in particular D-finite over Q), with a finite effective representation by integrals of algebraic functions over fixed rational order polytopes. Its branch defined by the power series has no singularity on |z|=rho except possibly z=rho. Thus the raw fixed-c sequence A_{k,c} is P-recursive. This is compatible with the earlier nonholonomicity of the full fixed-positive-t sequence: the assertion fixes c, not t.

**Theorem B.** The entire functions F_k converge locally uniformly on the whole complex plane to a unique entire function F. It satisfies

    F(0)=1, F'(0)=0, [lambda^2]F=2/3-pi^2/16,
    F(lambda)>0 for every real lambda>=0.

Put c0=gamma/2-1-log(3/4)/2 and M_k=(log k)/2+c0. For every fixed j>=0, there are delta_j>0 and M'_j<infinity such that

    A_{k,j}/(B_k k^j)
      = sum_{r=0}^j [lambda^r]F(lambda) M_k^{j-r}/(j-r)!
        + O_j(k^(-delta_j) (1+log k)^{M'_j}).               (1)

All logarithmic orders, including the constant term at any fixed j, therefore exist. Formula (1) is an existence/period-computation theorem, not an explicit closed evaluation of the constants for j>=3. For every fixed lambda>=0,

    A_k(lambda/k)/B_k ~ F(lambda) exp(lambda c0) k^(lambda/2).  (2)

The asymptotic is uniform on compact nonnegative real lambda intervals. More generally the normalized complex asymptotic holds locally uniformly, without dividing by F at its possible complex zeros.

For lambda>0, the tilted endpoint count D_k has mod-Poisson convergence

    exp(-m_k(e^h-1)) E exp(h D_k) -> F(lambda e^h)/F(lambda),
    m_k=lambda nu_k/k,

locally uniformly in complex h. All fixed cumulant corrections converge to derivatives at h=0 of the analytic logarithm of the right side. For x>0 and integers d_k=x log k+O(1), the precise local large-deviation asymptotic is

    Pr_lambda(D_k=d_k) ~
      (F(2x)/F(lambda)) exp((2x-lambda)c0)
      (lambda/(2x))^(d_k-x log k)
      k^(-I_lambda(x))/sqrt(2 pi x log k),

where I_lambda(x)=x log(2x/lambda)-x+lambda/2. At zero,

    Pr_lambda(D_k=0) ~ exp(-lambda c0) k^(-lambda/2)/F(lambda).

These conclusions strengthen A27's small-disk results and A65's all-activity compact bounds to convergence with a single multiplicative correction. Neither a closed expression for F nor global zero-freeness in the complex plane is claimed.

## 2. Saturated triples and finite exceptional skeleton

We import the exact saturated triple species and local crossing criterion from [A34](marker-shielding-factorial-growth-agent34.md) blob ad28bedeca8654b283d46bfe4d89c8e20238f545 and [A27 fixed endpoint DP](fixed-endpoint-dp-agent27.md) blob 1640256dd8cc37e6941d4107f7ec544eae87a42f. Briefly the global maximum root has two exterior endpoints; every other label a has three ordered distinct tokens F_a,M_a,L_a, with M_a assigned label p(a) equal to the smallest strict container label of I_a=[F_a,L_a]. All strict containments must increase in label. The remaining exact validity test is: if I_a,I_b cross and a<p(b), then M_b is outside I_a. A constrained endpoint is one strictly inside a smaller span; an anomalous label has at least one such endpoint. For fixed c>0 there are m anomalous labels with ceil(c/2)<=m<=c. Delete their entire assigned triples, obtaining a decreasing labelled plane tree of ordinary spans. Every ordinary nonroot marker is still inside its own span; its actual parent label will be reconstructed from the full diagram. Every crossing in the original diagram involves an anomalous label.

The ordinary tree carries the 3m exceptional tokens of the anomalous labels as additional distinct tokens, in a fixed order (preserving each triple order). For a token t define its host to be the deepest ordinary interval strictly containing it. The global exterior root always exists. For anomaly b let C_b be the deepest ordinary span containing both F_b,L_b, equivalently the least common ancestor of their hosts. Every ordinary interval crossing I_b contains exactly one of its endpoints, and has ordinary label a<b (otherwise the ordinary interval would have a constrained endpoint). Such crossing intervals form at most two chains. The outermost crossing interval for F_b, if present, is exactly the child of C_b on the path to host(F_b), and similarly for L_b. If the host equals C_b there is no crossing interval for that endpoint.

Let D be the set of all these outermost ordinary crossing vertices, with duplicates removed, so |D|<=2m. Designate the assigned marker M_v of every v in D as an **extra special token**, including when its position will not be restricted. These are distinct from the original 3m exceptional tokens. The extended special list has length q_total<=5m. Fix its full token order and the bijection from extra special markers to their owner vertices; each extra special marker must be physically inside its owner's interval.

Why this suffices to isolate **all** marker restrictions:

* For ordinary a crossing anomaly b, a<b<p(b). The prohibition on M_b inside I_a is tested by whether that special token is in the interval (in particular it suffices to test the outermost crossing interval).
* For the opposite marker restriction, if ordinary a is not outermost for b, its ordinary parent also crosses b and is smaller than b. Thus p(a)<=ordinary-parent-label<b, so M_a has no restriction from this crossing. If a is outermost, its ordinary parent contains b and has label>b. Then b<p(a) holds exactly when every exceptional strict container of a has label>b. Its marker is one of the designated special tokens, whose position relative to F_b,L_b is checked. These cases exhaust ordinary-anomalous crossing restrictions.
* For two anomalous labels the local crossing test uses their fixed special token order and comparisons with p(b). The smallest ordinary strict container of b is C_b; all ordinary ancestors of C_b have greater labels. Consequently the comparison of p(b) with another anomalous label depends only on the label of C_b and the exceptional strict containers of b. No other ordinary labels or markers are needed.
* Ordinary-ordinary spans are laminar, so their local crossing test is vacuous. All their original endpoints remain free if all ordinary-anomalous containment/crossing comparisons above are imposed.

Now take the minimal connected ordinary subtree K containing the global root and all hosts of the extended special tokens. Mark the root, all hosts, all branch vertices of K (vertices with at least two K-children), and all D. There are at most 1+q_total+(q_total-1)+2m<=12m marked vertices for m>0. Every C_b is marked: an LCA of two original hosts is either a host or a branch. Every D lies in K. Suppress every unmarked unary path in K between consecutive marked vertices. We obtain a finite rooted ordered skeleton, with each edge either a direct edge or an arbitrary chain of zero or more unmarked unary vertices. The data are the marked skeleton, assignments and full order of all extended special tokens, which nodes are D and which tokens they own, host positions among K-children, and permitted rank comparisons. There are only finitely many such data at fixed m. Edges from C_b to its first crossing child are forced direct so that the declared D is exactly the actual set of outermost crossing vertices. This is a finite test: use the marked LCA and its marked child toward the relevant host, requiring that child to be designated and the edge to have zero unmarked vertices. Reject gratuitous marked vertices not a root, host, branch or designated vertex. The total special list, host positions, and ordinary subtree orders must agree; each child contains a consecutive sublist and children appear disjointly in order. All these conditions are finite.

At any vertex in K the nonempty set S of special tokens in its interval determines its relation to each anomaly b: both endpoints in S means it contains b and must be larger; exactly one means it crosses b and must be smaller and exclude M_b; neither means it is contained in b (all S lies between the endpoints, must be smaller) or disjoint (S outside). The latter distinction is unambiguous because S is consecutive and nonempty. On a suppressed unary chain the set S is constant (no token hosted at any internal vertex). Thus its allowable labels relative to anomalies lie in a fixed rank interval, and its markers are unrestricted since it is not designated. Any chain vertex crossing an anomaly has a crossing ordinary parent, by the forced-direct rule. The endpoint flags on all anomalies are determined by exceptional-exceptional crossings plus existence of the two outermost ordinary crossings; each flag is counted once. Retain skeletons with c flags and with all m chosen labels anomalous. The special token order also tests exceptional-exceptional containment and the local marker restrictions involving designated markers; comparisons to C_b labels will be imposed in the integrals.

**Inverse.** Insert ordinary off-K children in each gap between the ordered list of K-child subtrees and special tokens hosted at a marked node. These children contain no special tokens, hence cannot cross an anomaly or contain one; each lies entirely in one region of the special order. Its label and every descendant label must be less than the parent label and all anomalous labels whose spans cover that region. At a unary unmarked K-vertex its only K-child contains every special token in the vertex. Its two off-K forests (before and after that child) have no additional label bound besides the vertex label. To see this, if one such forest lies inside an anomaly then either the entire vertex is inside it, or the vertex crosses it, and in either case the ordinary vertex is already smaller. If the vertex contains the anomaly, both its endpoints are inside the K-child and the forest outside that child is disjoint from it. These cases exhaust possibilities.

Having placed the child words and hosted special tokens, insert the vertex's F,L as exterior tokens. If v is designated its marker is already a special token, so no additional insertion. Otherwise, for a nonroot ordinary vertex, insert M_v freely in any gap between F_v,L_v. This is valid for every such gap by the marker analysis above. Let s_v be its number of ordinary subtree vertices (including itself), q_v the number of extended special tokens inside it, and r_v the number of designated ordinary vertices in its subtree. Each designated vertex contributes only two ordinary tokens, its marker counted through the special list, and every other nonroot ordinary vertex contributes three. Thus the number of choices for an unrestricted marker at v is exactly

    3s_v-2+q_v-r_v.                                         (3)

Indeed before inserting its endpoints and marker the child/hosted word has 3(s_v-1)-r_v+q_v tokens, with one more gap. At the global root no marker is inserted. Every designated vertex has its marker inside its interval so q_v>=r_v for a nonroot v. This inverse is unique: remove a nondesignated marker and the exterior endpoints, read off the ordered child components and hosted tokens, then recurse. All rank restrictions and crossing checks are precisely the local criterion, so no additional global condition remains. In particular removing all nondesignated markers does not change hosts or span relations. This establishes the exact skeleton species, not merely an injection or an asymptotic bound.

## 3. Continuous-label enumeration and explicit chain transfer

Fix a skeleton and special token order. Use continuous distinct labels in [0,1] with the global maximum fixed at 1. Give each nonroot letter weight z times Lebesgue measure in its label. Anomalous labels e_1<...<e_m are integrated over their ordered simplex. A structure on k-1 nonroot positions with imposed rank comparisons gives exactly its count on ranks [k-1] divided by (k-1)!, because each permitted total order of the continuous labels has simplex volume 1/(k-1)!. This yields precisely G_c(z). No extra binomial or factorial factor for exceptional labels is needed; they are named in increasing order.

An ordinary decorated tree on s labels has g(s)B_s choices with g(s)=3s-2, and the EGF of a sequence of such trees with labels below x is H(zx). This follows from the ordinary tree grammar (A27). For a marked ordinary nonroot node of continuous label y, let its ordered list of hosted special tokens and K-child subtree objects be fixed. The off-K forest in each of the gaps has EGF H(z b) with b the minimum of y and the covering anomalous labels (or y if none). Each K-child is counted with upper label bound y, and the complete marked-node label density is z times the product of those forest and child functions. If the node is not designated, multiply the product by (3 theta+1+q_v-r_v), theta=z d/dz, before the outside z: this is exactly (3) since theta counts ordinary descendant labels, not the fixed special tokens. All differentiations treat the anomaly and marked label parameters as fixed. For a designated node use no operator. At the root the fixed label is 1, no outside z or dy, and no marker operator. The anomaly weight z^m is multiplied only after all ordinary subtrees are assembled and integrated over the anomaly simplex.

A marked-node label y belongs to a rank interval with endpoints among {0,e_i,1}, and is less than its ordinary parent label. The only other label comparisons, from anomalous-anomalous local exclusion, compare a marked C_b label to an e_i; they further restrict such intervals. All choices of minima/caps can be split into finitely many ordinary total orders of the continuous marked/anomalous labels. On each cell all bounds are fixed variables, not z-dependent.

We now sum arbitrarily long unmarked unary chains explicitly. Consider a child edge where chains are allowed, with fixed special set S and r designated ordinary descendants. Put u=|S|-r, and let (a,b) be the basic allowable rank interval for an unmarked vertex on the chain. The first marked vertex at the bottom has the same special set and its own rank interval is contained in (a,b), possibly with additional constraints. Let R(z,x) be the count of that marked-root subtree (no extra unary nodes above it) with upper label bound x. This is an integral of its explicit label density r_0(z,y); R(z,a)=0, and R(z,x) constant for x>=b. Let W(z,x) count zero or more additional unmarked unary chain nodes above that marked root, with upper bound x. For x in (a,b),

    W(z,x) = R(z,x) + int_a^x z(3 theta+1+u)
                                   [H(zy)^2 W(z,y)] dy,
    W_x = r_0(z,x) + z(3 theta+1+u)[H(zx)^2 W(z,x)],
    W(z,a)=0.                                               (4)

For x<=a it is zero, and for x>=b use W(z,b). Here the two unrestricted off-path forests have product H(zy)^2 and the marker shift is (3). The chain recurrence uniquely determines formal coefficients: the integral term adds at least one power of z. The forcing r_0 may be piecewise in label bounds (zero outside the marked-root permitted interval), and (4) holds piecewise; integration over the finite label intervals gives the same solution.

**Algebraic characteristic formula.** For a<=x<=b put h=H(zx), d(h)=3-2h, and for y in [a,x] set

    zeta=z h^3, h_y=1+zeta y, z_y=zeta/h_y^3,
    M_u(h)=h^(u-1)/(3-2h).

Then

    W(z,x)=int_a^x [M_u(h)/M_u(h_y)] r_0(z_y,y) dy.          (5)

Proof: expand (4) to move the z derivative of W to the left. The characteristic differential equation is dz/dx=-3 z^2 H(zx)^2. Since H(t)=1+tH(t)^3, along the characteristic zeta=zH(zx)^3 is constant, H(zx)=1+zeta x, z=zeta/(1+zeta x)^3. This follows directly by differentiation (or the inverse formula zx=(h-1)/h^3). The coefficient multiplying W on the right, along the characteristic, is

    z[(u+1)H(zx)^2+3 theta H(zx)^2]
       = zeta[(u+1)/h + 6(h-1)/(h(3-2h))]
       = zeta[(u-1)/h+2/(3-2h)].

It is d/dx log M_u(h). Solving the scalar inhomogeneous ODE with W(z_a,a)=0 yields (5). This also verifies the unique formal solution since all expressions are analytic for z near 0. For a forced direct edge simply integrate r_0(z,y) without the multiplier/substitution. At label boundaries the integral formulas glue continuously and use the capped upper bound.

Notice the distinction between the ordinary chain vertices (unbounded number, already summed by (5)) and the marked label variables (at most 12m). Each use of (5) consumes one marked root density, not a new unbounded integration dimension. The integer u can vary with edge but is fixed by the skeleton. At y=x=0 the displayed formulas are nonsingular formal expressions; no division by a label is needed.

## 4. Algebraic periods, integer polynomial coefficients, and G-functions

By induction over the finite marked skeleton, the preceding rules express every G_c as a finite sum of integrals

    int_P phi(z,x_1,...,x_d) dx_1...dx_d,                   (6)

where P is a fixed rational order polytope in [0,1]^d, d bounded in terms of c, and phi is algebraic over Q(z,x_1,...,x_d), on a specified branch analytic for z near 0 and the compact real domain. To make this induction explicit, multiply child integrals using independent label variables (Fubini), apply theta under the integral sign (the inequalities defining P do not depend on z), and in (5) replace z in each integrand by the displayed algebraic z_y. This substitution does not change any label-domain inequalities. Then integrate over the new marked label y. Forest factors H(z b), the characteristic ratio, and all their z derivatives are algebraic. Each minimum or capped rank bound is handled by splitting into a finite set of total-order cells of the label variables. This gives fixed domains of strict order inequalities; replacing strict inequalities by weak ones changes no integral. Domains may be empty; retain only feasible order cells. The anomaly z^m factor is polynomial. All operations are finite at fixed c and exact.

For d=0 the ordinary case is algebraic. For d>0, the holonomic definite-integration theorem for algebraic (hence holonomic) integrands over domains defined by polynomial inequalities implies (6) is D-finite in z. One precise reference is T. Oaku, *Algorithms for integrals of holonomic functions over domains defined by polynomial inequalities*, J. Symbolic Comput. 50 (2013), 1-27, DOI [10.1016/j.jsc.2012.05.004](https://doi.org/10.1016/j.jsc.2012.05.004), [arXiv:1108.4853](https://arxiv.org/abs/1108.4853). Its hypotheses hold here: finite-dimensional compact fixed rational polyhedral domains, algebraic branch analytic in a neighborhood for small z, hence proper-support integration with no divergent endpoint integral. Equivalently (6) is a functional algebraic period of a relative algebraic pair (lift the order polytope to the algebraic branch, with boundary in the inverse image of its bounding hyperplanes). We do not need a smooth proper absolute-period hypothesis. A finite sum is D-finite; the rational Taylor coefficients allow the differential operator to be chosen over Q (a nonzero complex solution of the finite-unknown rational linear system for its coefficients has a nonzero rational solution). Oaku's algorithm also provides an effective route to annihilators; no claim about practical operator sizes is made.

For use of the arithmetic G-function theorem we verify denominator growth directly, rather than relying on any relative cohomology convention. In each integral (6) the coefficient of z^n in phi is an integer polynomial of total label degree at most n (a fixed additive degree allowance would suffice). Indeed all starting forest series H(zx) have this property. The class of such series is closed under addition, multiplication, theta, reciprocal of a series with constant term 1 (or -1), and integer powers of such units. In the chain formula h=H(zx), h_y=1+z h^3 y, d(h)=3-2h, and z_y=z times a unit of the same class. Substituting z_y for z preserves the degree bound since the coefficient of z^j in its unit factor has label degree at most j. The multiplier M_u(h)/M_u(h_y) has only these units and integer powers. Explicit z factors and polynomial marker operators preserve the property. Splitting label minima into cells uses no denominators. Thus the flattened integrands have the claimed integer-polynomial coefficients.

For a total-order simplex 0<x_1<...<x_d<1, the integral of a monomial product x_i^{a_i} is

    product_{j=1}^d 1/(a_1+...+a_j+j).

Each denominator is <=n+d. Hence a common denominator of all coefficients of G_c through degree n divides lcm(1,...,n+D)^D for some fixed D depending only on c (take D at least every integration dimension). Its logarithm is O_D(n) by the classical Chebyshev bound log lcm(1,...,N)=O(N). Thus denominators grow at most exponentially. The coefficients have exponential magnitude since (6) is analytic near 0, and they are rational so conjugates present no extra condition. We have proved all defining properties of a G-function: D-finite, rational coefficients, exponential coefficient and common-denominator growth. See, e.g., Y. Andre, [G-functions, motives, and unlikely intersections -- old and new](https://doi.org/10.4171/RLM/1075), Rend. Lincei Mat. Appl. 36 (2025), 381-392, and the Andre-Chudnovsky-Katz theorem (minimal operator of a G-function is Fuchsian with rational local exponents; see G. Christol, *Diagonals of Rational Fractions* (2015), Theorem 17, https://www2.math.upenn.edu/~pemantle/papers/christol2015.pdf, or the monograph of J. Fresan and P. Jossen on E-functions, Theorem 1.2 in the publicly available notes https://javier.fresan.perso.math.cnrs.fr/gevrey.pdf). The use of this deep standard theorem is explicit: it supplies rational exponents and regular singularities, not the counting formula or uniqueness argument. We do not assert that every functional period is a G-function without arithmetic hypotheses.

## 5. No other dominant singularities

The representation has additional analytic control, essential to rule out periodic coefficient oscillations from other singularities of modulus rho.

Let g(w)=w/(1+w)^3. For |w|<1/2,

    Re(w g'(w)/g(w))=Re((1-2w)/(1+w))
       =(1-Re(w)-2|w|^2)/|1+w|^2 > 0.

For every 0<r<1/2 the image of the circle |w|=r is a simple star-shaped curve about 0: the argument strictly increases with angle, with net increase 2pi, since g has a single simple zero and no pole in the disk. By the argument principle g is one-to-one there and maps the disk onto the interior of this star-shaped curve. Therefore for |w|<r and real 0<=t<=1, the inverse branch of t g(w) also lies in |w|<r. This inverse is analytic since g' has no zero there. This is the only univalence fact used.

The ordinary H(z) has positive coefficients in every degree n>=0 and converges absolutely at |z|=rho by its explicit ternary-Catalan coefficients. H(rho)=3/2. For z_0 on the circle other than positive rho, strict triangle inequality applied to H(z_0)-1 gives |H(z_0)-1|<1/2: the phases of all positive-degree terms cannot coincide unless z_0 is positive real. Its algebraic branch is analytic near z_0 by the implicit function theorem (3-2H(z_0) is nonzero). Choose a neighborhood with |H(z)-1|<r<1/2. Starting at upper label 1, every recursive evaluation of our integrands preserves the following invariant: when a subtree is evaluated at parameter z' and upper label x, its algebraic value h=H(z'x) is the inverse branch with |h-1|<r. Indeed scaling the label bound down from x to y<=x replaces z'x=g(h-1) by (y/x)g(h-1), so the inverse remains in that disk. At x=0 the argument is zero. In (5) the characteristic transforms the upper pair (z',x) to (z_y,y), with

    h_y=1+z'h^3 y=1+(h-1)y/x     (x>0),

so again |h_y-1|<r and z_y y=g(h_y-1). The formula without division by x holds also at x=0. Hence h_y is the same inverse branch at the new upper bound. These choices agree with the power-series branches for z near 0, and continue them.

Every denominator h and 3-2h is uniformly bounded away from 0, and z_y=z'h^3/h_y^3 is bounded by a fixed multiple of |z'|. Only finitely many nested substitutions occur at fixed c. Thus all integrand values and their required algebraic z derivatives are bounded uniformly on the compact label cells in a neighborhood of z_0. One can justify differentiation either by the algebraic derivative formula with nonvanishing d(h), or Cauchy's estimate on a slightly smaller neighborhood with the same margin r. All formulas are holomorphic in z there, even when some real label variables coincide on cell boundaries. Integration over the fixed domains therefore gives a holomorphic continuation of G_c at z_0. The same invariant gives analyticity inside |z|<rho, and no other dominant singularity.

By Theorem A's G-function property, the Andre-Chudnovsky-Katz theorem gives a finite-singularity differential equation whose local solutions at rho have convergent Frobenius expansions, finite sums of (1-z/rho)^alpha (log(1-z/rho))^j times analytic series, with alpha rational and j nonnegative integer. The branch in the disk is such a solution. It has a Delta-domain at rho: all other points on the circle are regular for this branch, and the differential equation has finitely many singularities, so choose a sufficiently thin annulus and a slit at rho. This excludes oscillating factors from other dominant singularities and ensures that singularity analysis applies to the actual Taylor coefficients, not merely real-axis limits.

## 6. Coefficient asymptotics and uniqueness of the entire correction

Use the standard transfer theorem for power-log singularities (e.g. Flajolet--Sedgewick, *Analytic Combinatorics*, Chapter VI): truncating the convergent Frobenius expansions gives coefficient expansions of G_j as rho^{-n} times finite sums of rational powers of n times polynomials in log n, to arbitrarily small polynomial remainder. Analytic Taylor terms at rho either contribute zero to sufficiently large n when polynomial, or can be subtracted to arbitrarily high order; the Delta-domain controls the remainder. For rational alpha, transfer follows by differentiating the generalized binomial coefficient asymptotic in alpha for log powers; at nonnegative integer alpha the reciprocal Gamma zero is handled by the same differentiation. All exponents are real rational, and there is no other dominant point. Divide by the ordinary coefficient [z^n]H, whose Stirling expansion is a positive constant times rho^{-n} n^{-3/2}(1+O(1/n)), with its full inverse-power expansion; take n=k-1 and divide by k^j. For every fixed j the result admits finite expansions in rational powers of k and polynomials in log k, to arbitrary polynomial order.

Now apply A65 all-activity theorem, which provides locally bounded F_k on every complex disk and a uniform positive lower bound on each nonnegative real compact interval. Write f_{k,r}=[lambda^r]F_k(lambda) and mu_k=nu_k/k. Cauchy's estimate gives |f_{k,r}|<=C_r uniformly in k, and

    A_{k,j}/(B_k k^j)
       =sum_{r=0}^j f_{k,r} mu_k^{j-r}/(j-r)!
       =O_j((1+log k)^j).

Therefore in the power-log expansion just proved, every strictly positive power of k must have zero polynomial coefficient (a nonzero leading such power dominates every log power). At power zero there is a polynomial P_j(log k) of degree <=j. The remaining rational exponents are bounded away from zero on the negative side, since only finitely many exponent ladders occur at fixed j. Thus for some delta_j>0, M'_j<infinity,

    A_{k,j}/(B_k k^j)
       = P_j(log k)+O_j(k^(-delta_j)(1+log k)^{M'_j}).       (7)

This uses rationality of the local exponents precisely to preclude imaginary-exponent oscillations; the finite Frobenius ladders also give a power saving after the zero power.

By the known one-endpoint estimate (A27) mu_k=(log k)/2+c0+O(k^(-1/5)log k). Hence for every fixed c,

    f_{k,c} = sum_{j=0}^c (-mu_k)^(c-j)/(c-j)! *
                                  A_{k,j}/(B_k k^j)

equals a polynomial in log k plus an error tending to zero with a power saving times a log power. Since f_{k,c} is uniformly bounded, that polynomial must be constant. Consequently f_{k,c}->f_c for every c, with a c-dependent power-log error. The entire functions F_k are locally bounded, so the coefficient limits define a unique entire F with locally uniform convergence: fix a disk of radius R, use a larger disk to bound all Taylor tails uniformly by Cauchy's estimate, and then use convergence of the finitely many coefficients. F(0)=1, F'(0)=0 by exact centering, and A27 second-stratum asymptotic gives f_2=2/3-pi^2/16. The uniform real lower bound from A65 gives F(lambda)>0 for lambda>=0.

Inverting the coefficient identity and using the power-log rate for each fixed coefficient and mu_k gives (1). The locally uniform convergence and the one-endpoint estimate give (2), uniformly on compact nonnegative intervals. In particular the previously open limiting analytic correction now exists without selecting subsequences.

## 7. Sharp tilted probability consequences

For fixed lambda>0 the probability generating function equals exp(m_k(z-1)) F_k(lambda z)/F_k(lambda), so local uniform convergence yields the stated mod-Poisson formula in h. On a fixed neighborhood of h=0 the correction is nonzero uniformly for large k, since its limit is 1 at 0. Differentiating its analytic logarithm proves the cumulant correction limits. The Poisson TV/local error and CLT already follow from A65 all-activity bounds.

For d_k=x log k+O(1), tilt at lambda'=2x. Its Poisson mean m'_k=x log k+2x c0+o(1), and its atom at d_k is asymptotic to (2 pi x log k)^(-1/2) by Stirling. The uniform local error O(1/log k) from A65 is negligible relative to this atom. The exact likelihood ratio is

    Pr_lambda(D_k=d_k)/Pr_{2x}(D_k=d_k)
      = (lambda/(2x))^d_k A_k(2x/k)/A_k(lambda/k).

Substitute (2) to obtain the displayed precise local large-deviation formula, including its lattice rounding factor. At zero use the exact atom B_k/A_k(lambda/k). Similarly, for any fixed integer d>=0,

    Pr_lambda(D_k=d) ~
      exp(-lambda c0)/F(lambda) * (lambda log k/2)^d/d! *
      k^(-lambda/2).

These are sharp equivalents, not only logarithmic rates.

## 8. Reproduction, dependencies, and scope

[Exact Python diagnostic](../sims/period_skeleton_agent65.py), blob b8fe5f1dfe30532ccb7d5f7d5809e3af125d6f82, local PASS: all 371,302 ordered triple diagrams through k=5 were enumerated (literal containment and local crossing tests); 5,146 valid diagrams grouped into 2,053 keys of ordinary labelled plane tree + special list + owner/host gaps. Every group multiplicity exactly equals the product in (3) over nondesignated ordinary vertices. This tests the new designation and free-marker factor, not just the previously known stratum counts. Independently 972 rational coefficient comparisons through degree 8 (u=0..5, monomial seed z^d x^j, d=1..3,j=0..2, two rational label intervals) compare (4) with (5), all PASS. [Lean local arithmetic](../sims/AllActivity65.lean), blob 328a28215fb84c572b0c5424786c897d3bcd978c, local Lean 4.36.0-rc2 PASS for marker-loss and quadratic-charge inequalities, axiom reports only propext and Quot.sound; these support the previous all-activity proof, not end-to-end formalization of this theorem. Both diagnostics are independent checks and not premises of the analytic proof.

The mathematical dependencies are explicit: A34 exact triple species, A27 local criterion/ordinary forest H and one-/two-endpoint asymptotics, A65 arbitrary-activity compact bounds, holonomic definite integration, Andre-Chudnovsky-Katz regularity/rational-exponents theorem, and standard power-log coefficient transfer. The latter three are established external mathematics, not claims of new general theorems. Independent review should concentrate on (i) completeness and uniqueness of the special skeleton and label bounds, (ii) exact shift q_v-r_v in (3) and characteristic formula, (iii) applicability of holonomic integration and the arithmetic denominator bound, and (iv) complex continuation invariant excluding other dominant singularities. The proof does not use numerical asymptotic fitting.

The exact Feynman/period-style representation is finite at each c and in principle gives a route to compute singular constants or differential equations for every fixed stratum. Explicit f_c for c>=3, a simpler characterization of F, growth order/type of F, and regimes where lambda grows with k remain open. No additional original-problem count; this is a substantial companion theorem on the existing 1221 leading numerator.
