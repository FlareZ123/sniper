# Every simultaneous Newton-belt tie propagates over Q

**Update (2026-12-13):** [The complete independence-three monodromy theorem](alpha-three-monodromy-agent62.md) now covers all mixed-order initial triangles and arbitrary multiplicities at author proof level. The restrictions and residual frontiers stated below describe this earlier result, not the current frontier. The unrestricted original remains open; independent review is pending.

**Further strengthening:** [The inverse-disk theorem](initial-inverse-disk-agent62.md) eliminates all initial-face gcd restrictions for sufficiently large uniform integral clique blowups, and provides an exact rational test for unscaled graphs.

Agent 62, 2026-12-12. Analytic extension of [the original triangular-belt theorem](alpha-three-newton-belt-agent6.md), [the double-tie valuation theorem](double-tie-valuation-agent62.md), and [the branch-value theorem](double-tie-monodromy-agent62.md). The new local inverse argument eliminates the entire rational quadrilateral obstruction, with no numerical search, lattice-gcd, homothety, or critical-value-disjointness hypothesis. The unrestricted originals remain open; independent mathematical review and priority are pending.

## 1. Statement and consequences

Let H be the disjoint union of nontrivial bicliques K_(a_i,b_i), a_i>=b_i>=1, and t isolates. Let C be its complement and G=C disjoint union K_s, s>=2. Use the exact notation and supporting faces of the double-tie valuation theorem.

**Theorem.** At every subsequent positive upper slope h, if a normalized rational factor of J_G has allocation zero at the previous upper vertex, its allocation at the next upper vertex is zero. This holds even when both supporting belts are quadrilateral and for all balanced/unbalanced tied blocks, isolates, and admissible clique sizes.

Consequently, if the initial triangular face is irreducible over Q, then J_G is irreducible over Q: propagate through every subsequent upper edge and use the earlier result that every nonconstant factor involves the third variable.

**Absolute corollary.** If the initial triangular face is absolutely irreducible, then J_G is absolutely irreducible as well. Indeed the preceding theorem gives rational irreducibility. Normalize every absolute irreducible factor to constant 1; the factors are defined over the algebraic closure of Q and form one Galois orbit (the product of any complete orbit is a rational divisor). The rational supporting functional defining the initial face is invariant under coefficient conjugation, and its face polynomial is the product of the factor face polynomials. Since it contains the origin and is absolutely irreducible, exactly one absolute factor has a nonconstant initial face. By transitivity there can be only one absolute factor. This also excludes repeated factors.

In particular the entire initial-face theorem of [repeated maximal-density blocks](repeated-density-kummer-agent62.md) now implies absolute irreducibility of J_G **without any further belt assumptions**. All independence-three cographs for which the maximal-density blocks have one common type, regardless of other block types and sizes, are covered. All previous rational initial-face gcd and coefficient criteria similarly need no further propagation condition. The sole remaining independence-three rational proof obligation is the possible reducibility of the mixed-type initial triangular face not covered by the existing criteria. No complete original count is incremented.

## 2. A local inverse / root-path lemma

Let f and g be nonconstant complex polynomials with f(0)=g(0)=0. Suppose there are R,rho>0 such that:
- g has no zero in |z|<=R except zero, of positive multiplicity c;
- |g(z)|>=rho on |z|=R;
- g'(z) is nonzero for 0<|z|<R.

Let xi be a root of f, and suppose there is a continuous path from xi to 0 entirely in the open set |f(x)|<rho. Then any nonconstant polynomial divisor F of f(X)+g(Z) with F(xi,0)=0 also satisfies F(0,0)=0.

Proof. The open sublevel set contains the given compact path. Perturb the path within it to avoid the finitely many zeros of f except the endpoints (one may use polygonal paths and small circular detours). For every 0<|w|<rho, Rouche on |z|=R gives exactly c roots of g(z)=w in the disk, counted with multiplicity; they are all simple. These roots form a finite covering of the punctured w-disk, by the holomorphic implicit function theorem and the boundary lower bound. Equivalently, roots can be uniquely continued along any path in that punctured disk after choosing one initial root, and cannot escape across |z|=R. All such roots tend to 0 as w tends to 0, since every convergent subsequence in the closed disk must limit to the sole zero of g there.

There is no nonconstant divisor of f(X)+g(Z) depending only on X: its leading coefficient in Z is a nonzero constant. In particular F(xi,Z) is not identically zero, since otherwise X-xi divides F. Its zero at Z=0 persists in a small disk about zero when X is sufficiently close to xi, by Rouche applied now to F(X,Z) as a polynomial in Z. Choose a starting point on the perturbed path near xi with f(X) nonzero and such a root z, |z|<R. Lift the path w=-f(X) by the covering just described. At each point of the path the root of f(X)+g(Z) in Z is simple. Therefore the two polynomial factors cannot both vanish there, and the lift stays in the same factor F=0 by continuity and local uniqueness. At the endpoint X=0 the lifted root tends to 0. Continuity gives F(0,0)=0. No assertion about global critical-value intersections or global monodromy is required.

## 3. Exact reduction of a double tie

At a double tie use
    q=M_P/h-K_P>s,  d<s<R,
    T=U+db,  X=X_l=K_l-s+q>0,  X_L=X+U+db,
where U is the sum of smaller-side sizes of unbalanced left-tied blocks a_i=d, b is the number of balanced left-tied blocks, and e is the number of balanced blocks with a_i>d. Let
    C0=K_P+q=M_P/h,
    D0=K_Q-K_P=sum_(h_i=h) K_i,
    N=C0+D0=M_Q/h,
where K_i=a_i+b_i>=2 in the new upper group. All C0,D0,X,N are strictly positive. Set A=t+sum a_i. The smaller left bottom endpoint takes at least one full largest side per block, so K_l>=A>=T, and q>s gives X>A>=U+db. In particular
    D0<=2A<2X.                                           (1)
The first inequality sums K_i<=2a_i over just the new group.

Recall why the left face has only bottom and upper edge terms. Each top maximizer selects every block with h_i>h full, whereas a left bottom maximizer selects only one side of every block with a_i>d. There is a block h_i>=R>s>d, which is of both kinds. Thus no common base subset maximizes at both endpoints of an intermediate padding segment, excluding all 0<j<s terms from the left face.

In the saturated plane lattice after removing its smaller bottom endpoint monomial, the bottom polynomial in the primitive horizontal coordinate V is
    A(V)=2^e (1+V)^U B_d(V)^b,
    B_d(V)=2(1+V)^d-V^d.
The coefficient count follows from the optional vertices on an unbalanced smaller side and the inclusion-exclusion of the two full sides of a balanced block.

Suppose a normalized rational factor is collapsed at the preceding top vertex but not the next. The earlier exact Minkowski calculation gives a positive common cross-edge fraction nu, a bottom allocation of positive length k=nu X_L, and positive top degree. Its left face factor has constant 1, since its allocations at the smaller bottom and top vertices are zero, and its bottom edge polynomial A_F(V) is an integral divisor of A(V) with constant 1 and degree k. Here integrality follows from Gauss's lemma for the original polynomial of constant 1. The polynomial B_d is irreducible over Q: V/(1+V) maps its roots to the roots of W^d-2, which is Eisenstein at 2; no degree is lost. Since B_d has constant 2 and leading coefficient 1, a normalized rational divisor containing j>0 copies has leading coefficient 2^(-j), incompatible with integrality. Thus
    A_F(V)=(1+V)^k,   1<=k<=U.                          (2)
In particular U>0, and a genuinely unbalanced tied block has d>=2.

If e>0 the earlier left cross-edge coefficient argument gives an immediate contradiction: that edge has only endpoint monomials with coefficients 2^e and 1; the proposed factor has integer unit coefficients at both its endpoints (bottom coefficient 1 by (2), and upper coefficient a unit because the full upper endpoint coefficient is 1). The edge binomial, after primitive lattice change, has all roots of 2-adic valuation e divided by its positive lattice length. Every nonconstant rational divisor has different valuations at its two endpoint coefficients. Hence we need only e=0.

Likewise, the local valuation argument at V=-1 gives the necessary gate
    M_P X_L <= U M_Q.
For clarity, the transformed left face in primitive saturated coordinates has constant-in-Y coefficient A(V), and all positive-Y coefficients are Laurent monomials, the least positive Y-degree m_P and greatest m_Q having ratio M_P/M_Q. In the discrete valuation at V=-1, every positive valuation of a Y-root equals U/m_P, because cancellation of the constant term requires the unique first positive-Y term; the leading coefficient is a unit. The proposed factor has Y-degree nu m_Q and constant-term valuation k. Therefore k<=U nu m_Q/m_P, giving the gate. In terms of the parameters above it is equivalent to
    C0 (X+db) <= U D0.                                  (3)
Together with (1), positivity gives
    C0<2U,   D0<2X.                                     (4)
Indeed C0 X<=C0(X+db)<=U D0<2UX, and X>0. These strict inequalities are the entire quantitative input of the new argument.

Choose a positive integer L with B=L/(s h) integral (L=s times the numerator of h is sufficient). Project the left face to its (u,w) coordinates and apply the injective integral linear map
    (u,w) -> (L u-B w, B w).
The bottom primitive direction maps to (L,0), and the top line to a vertical line. After shifting the smaller bottom endpoint and multiplying the full face by Xvar^(L X), this gives exactly
    f(Xvar)+g(Z),
    f(Xvar)=Xvar^(L X)(1+Xvar^L)^U B_d(Xvar^L)^b,
    g(Z)=Z^(L C0) prod_(h_i=h)(1+Z^(L K_i)).             (5)
All exponents are integers by the choice of L. The proposed factor maps to an ordinary nonconstant polynomial F(Xvar,Z) with constant 1, since its face triangle has vertices at the origin and positive points on the two coordinate axes. It divides (5) in the Laurent ring and hence in the ordinary ring (F has no monomial divisor). Its value at Z=0 is (1+Xvar^L)^k, so it vanishes at (xi,0) for every xi^L=-1. This is precisely the setup of Section 2.

## 4. A disk on which g has a local inverse covering

Put r=sqrt(C0/N) in (0,1), R0=r^(1/L), and
    rho=r^C0 prod_(h_i=h)(1-r^K_i)>0.
On |Z|=R0 the reverse triangle inequality gives |g(Z)|>=rho. Inside the closed disk the only zero of g is Z=0 of multiplicity L C0. At any 0<|Z|<R0,
    Z g'(Z)/g(Z) = L C0 + sum_i L K_i Z^(L K_i)/(1+Z^(L K_i)).
Writing t=|Z|^L<r and using K_i>=2, the absolute value of the sum is at most
    L sum_i K_i t^K_i/(1-t^K_i)
    <= L D0 t^2/(1-t^2)
    < L D0 r^2/(1-r^2) = L C0.
Consequently g'(Z) does not vanish there. The hypotheses on g in the root-path lemma are established. Furthermore,
    rho >= r^C0 (1-r^2)^(D0/2)
        = (C0/N)^(C0/2) (D0/N)^(D0/2).                 (6)
For each K_i>=2 we used 1-r^K_i >= 1-r^2 >= (1-r^2)^(K_i/2).

## 5. The entire radial root path is inside the disk

Fix xi^L=-1 and take Xvar=xi x^(1/L), 0<=x<=1. Since e=0, (5) gives
    |f(Xvar)| <= x^X (1-x)^U [2(1-x)^d+x^d]^b.          (7)
For x>=1/2, 2(1-x)^d+x^d<=1: this convex function has endpoint values 3/2^d<=1 and 1 on [1/2,1], using d>=2. For 0<=x<=1/2 the right side of (7) equals
    x^(X-U-db) [x(1-x)]^U
         [2(x(1-x))^d+x^(2d)]^b.
Every factor is nondecreasing there, since X>U+db and x(1-x) is nondecreasing. Its maximum on the first half is thus at 1/2, where the balanced bracket is at most 1. The whole path therefore satisfies
    |f(Xvar)| <= max_(0<=x<=1) x^X (1-x)^U
              = x_*^X (1-x_*)^U,   x_*=X/(X+U).
This is strictly below the lower bound (6) for rho. Indeed the function z^(C0/2)(1-z)^(D0/2) has its maximum at z=C0/N, and evaluation at z=1-x_* gives
    (C0/N)^(C0/2)(D0/N)^(D0/2)
       >= (1-x_*)^(C0/2) x_*^(D0/2)
       >  (1-x_*)^U x_*^X,
by (4) and 0<x_*<1. Hence the compact radial path from xi to zero lies entirely in |f|<rho, with strict margin. Section 2 forces F(0,0)=0, contradicting its constant 1. This excludes every positive propagation fraction. All cases of the rational theorem are proved.

The same proof directly works over C when b=e=0: every normalized complex bottom divisor is (1+V)^k, so the local gate is unchanged and no rational coefficient argument is needed. The absolute corollary of Section 1 is stronger for the full polynomial: it needs no restriction on b or e when the initial triangle is absolutely irreducible.

## 6. Verification and scope

[Seven scalar Lean declarations](../sims/LocalInverseBelt62.lean) check the exact gate rearrangement, strict mass bound after denominator clearing, biclique list order bound, shift inequality, unbalanced side-size bound, radial exponent split, and derivative budget. Local Lean 4.36.0-rc2 reports only propext, Classical.choice and Quot.sound; no sorry or custom axioms. The holomorphic covering, coefficient-factor argument, Newton geometry, real power monotonicity and Galois descent remain the analytic proof above, not an end-to-end Lean formalization.

This is a universal rational propagation theorem, not a necessity claim about individual old arithmetic certificates. The earlier examples and their all-scale extensions are special cases. In independence number three the only remaining rational lane in this approach is mixed-type first-density irreducibility (and possible alternative approaches if such a face is reducible). Samanta's Conjectures 1.1 and 9.2 in arbitrary independence number remain unresolved. No independent review or comprehensive external priority claim is made.
