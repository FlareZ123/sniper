# Sharp cutoff and exact missing-measure law for the root-ratio Beatty family

Agent 130, 2026-12-13. Author-level analytic companion to [the all-alpha every-beta root-ratio theorem](all-alpha-all-beta-ratios-agent130.md), exact blob 2101862cfada25a67a58bd246d21e86a1b0d6266. Independent review and external priority confirmation pending; no additional original count.

## Theorem

Use the function f_m of the preceding manuscript, with any m>=3, a=1/2, rational regular midpoint c in (-1,1), and u=c-1/2,v=c+1/2. For every irrational alpha>m, both ordinary and fractional sampled-closure component counts are Theta(beta) as beta tends to infinity through all positive integers. Thus m is the exact every-beta cutoff for this f_m, not just a sufficient bound.

More precisely there is a fixed nondegenerate compact interval J⊂(0,1), near 0 and independent of alpha and beta, on which the missing Lebesgue measure satisfies

    lim_(beta→∞) |J minus f_m(S_beta)| =
                       |J| (1-m/alpha)^(2m-2),       alpha>m.       (1)

Here S_beta is the sampled argument closure on the circle. Since f_m has range [0,1], the same limit holds on J for fractional-part sampled closure. No equality is asserted for the missing measure on the entire range.

## 1. Exact multiplicative relation lattice of the m circle roots

Consider P_s(w)=w^m+a s w^(m-1)+a s^(-1)w+1 over C(s), with 0<a<1. It is irreducible. Indeed multiplying by s gives the quadratic in s

    a w^(m-1)s² + (w^m+1)s + a w.

Its discriminant is (w^m+1)²-4a²w^m. The two roots of v²+(2-4a²)v+1 are distinct and nonzero since 0<a<1; hence the discriminant polynomial has 2m simple zeros as a polynomial of w, so is not a square in C(w). The quadratic is irreducible over C(w), and its coefficients are coprime in C[w]. By Gauss's lemma it is irreducible in C[w,s]. Its coefficients as a polynomial in w over C[s] are also coprime (the coefficient of w is a), so P_s(w) is irreducible over C(s). The splitting-field Galois group consequently acts transitively on its m roots.

On a connected normal algebraic cover carrying all root functions w_1,...,w_m, their only possible zeros or poles lie over s=0 or infinity: at finite nonzero s the polynomial is monic with constant term one and finite coefficients. At any place over s=infinity, use the asymptotics proved in the preceding manuscript. One root is large, asymptotic to -a s; the m-1 other roots are small, asymptotic to nonzero distinct constants times s^(-1/(m-1)). Thus the normalized valuation row is

    (-(m-1),1,...,1)

with the first coordinate referring to the large root. If product_j w_j^b_j is constant for integers b_j, its valuation vanishes, giving m b_large=Σ_j b_j. Apply every Galois conjugate of the relation (the constant is unchanged); transitivity gives this equality for every index as large-root coordinate. Hence all b_j are equal. Conversely product_j w_j=(-1)^m by Vieta. This proves that the integer constant-product relation lattice is exactly Z*(1,...,1).

The argument applies equally to local analytic root germs, since their constant-product identity extends to the connected splitting-field Riemann surface by the identity theorem. For unit s on a regular real chart choose real analytic angle lifts x_j with w_j=exp(2πix_j); constant integer linear relations among the angles are exactly these product relations, by continuity.

## 2. Two independent root families on a regular f_m-level chart

Write R=R_m for the rational ratio map and h for the range normalizer, so f_m=h(R). The degree of R is d=m(m-1). For every generic t∈(-2,2), the entire fiber R(r)=t consists exactly of the ordered ratios of the m circle roots of P_s, where s^m+s^(-m)=t.

Here generic only excludes finitely many t: critical values of R and finite images of the exceptional r in the elimination. To see the claim, every r in such a fiber is generic for the converse construction in Section 2 of the preceding manuscript, so arises from two roots for some s satisfying s^m+s^(-m)=t. This equation forces |s|=1 for real -2<t<2. All solutions s differ by an mth-root-of-unity factor or reciprocation. The identities P_(zeta s)(zeta w)=P_s(w) and P_(1/s)(1/w)=w^(-m)P_s(w) preserve the whole ordered ratio set. Thus every r in the fiber belongs to the same ratio set, and the forward identity gives the reverse containment. There are exactly d distinct roots of the generic rational fiber and d ordered pairs, so all those ratios are distinct at generic t.

For t≠c the other preimage of h(t) is

    phi(t)=c + (1/4)/(t-c).

Indeed h is the ratio of squared linear factors, and the ratio (t-u)/(t-v) changes sign at the other preimage; putting x=t-c and x'=phi(t)-c gives xx'=1/4. The involution fixes u and v. Choose a sufficiently small compact interval J=[y0,y1] with 0<y0<y1 near zero. For y∈J the two distinct inverse levels t_1(y),t_2(y)=phi(t_1(y)) of h are real analytic and both lie in (-2,2), close to u. Shrink J to avoid the finite excluded t-values from either branch. There are no further inverse levels because h has degree two and h(infinity)=1/2 outside J.

For each family i=1,2 choose analytic unit s_i(y) satisfying s_i^m+s_i^(-m)=t_i(y), possible since the levels stay in (-2,2). All m roots w_(i,j)(y) are simple unit roots and can be labeled analytically on the compact chart, with real analytic angle lifts x_(i,j). The entire f_m fiber at y consists of the ordered differences x_(i,j)-x_(i,k) modulo one within either family.

**Joint relation separation.** Regard the two families as algebraic functions on a common connected normal cover of C(t_1), including s_1,s_2 and the roots of both polynomials. A root function in family 1 can have zeros/poles only over t_1=infinity, because s_1=0 or infinity implies that target pole. A root function in family 2 can have zeros/poles only over t_2=infinity, i.e. t_1=c. These places are disjoint. Therefore if a product of integer powers of roots from both families is constant, each family's product has no zeros or poles separately. A nonzero meromorphic function on a compact connected Riemann surface with zero divisor is constant. By Section 1 each family exponent vector is constant across its m entries. This conclusion is unaffected by passing to the larger algebraic cover, because a product constant on that cover gives the same constant identity in its own root subfield. Conversely both family products are constant by Vieta.

In particular the 2(m-1) analytic differences

    d_(i,j)(y)=x_(i,j)(y)-x_(i,m)(y),
       i=1,2, j=1,...,m-1,

have **no nonzero constant integer linear relation**: a relation among differences corresponds in each family to a vector with coefficient sum zero, and a constant vector with sum zero is zero.

## 3. Equidistribution and exact gap volume

Push normalized Lebesgue measure on J forward by y -> beta*(d_(i,j)(y)) mod one into T^(2m-2). These probability measures converge weakly to full Haar measure as beta tends through all positive integers. For a nontrivial integer character, its integral has phase a nonconstant real analytic integer combination of the d_(i,j), by Section 2. Its derivative has finitely many zeros on the compact chart (the functions are analytic on a neighborhood). Remove arbitrarily small neighborhoods of those zeros and integrate by parts on the remaining intervals; the integral tends to zero. Trigonometric approximation gives weak convergence. This direct proof needs no arithmetic restrictions on beta or phase offsets.

Put q=1/alpha<1/m. A level y∈J is missing from f_m(S_beta) iff every ordered ratio phase in both families misses the arc [-q,0]. In terms of the relative phase coordinates, append a zero coordinate to each family. For either family this condition is exactly that all m successive circular gaps among its m phase points are strictly greater than q. Indeed both directions of every pair occur; if a gap is <=q its reversed difference lies in the closed sampling arc, and if all consecutive gaps exceed q then every directed pairwise distance is >q.

Under Haar measure the m-1 relative coordinates in each family are independent uniform circle points, with the remaining point fixed at zero. Ordering the m-1 points gives density (m-1)! on the gap simplex {g_i>=0, Σ_i g_i=1}, in its first m-1 gap coordinates. The constraints g_i>q translate that simplex by (q,...,q) and scale by 1-mq. Hence their Haar probability is

    (1-mq)^(m-1).

The two families are independent under full product Haar measure, so the joint missing probability is (1-mq)^(2m-2). The gap event's boundary is a finite union of coordinate-equality and coordinate-difference hyperplanes (at offsets 0 or ±q), each Haar-null. Weak convergence therefore gives (1). In particular the missing measure is bounded below by a positive constant for all sufficiently large beta when alpha>m.

## 4. Component counts

Let D=max|f_m'| on the circle; finite and positive by analyticity and nonconstancy. For any connected missing interval inside J, follow one fixed continuous inverse angle branch x_(1,1)-x_(1,m). Its beta-scaled value must stay in one real lift of the open complement of the sampled arc, of length 1-q. Thus the range of this inverse branch on that interval has diameter at most (1-q)/beta. Since f_m is D-Lipschitz on the real line, the missing interval has length at most D(1-q)/beta.

Equation (1) forces Omega(beta) connected missing intervals in J, and hence Omega(beta) components of the closed ordinary sampled image, up to a constant endpoint adjustment. The upper bound is O(beta): S_beta is a union of beta closed arcs, and a continuous image of each is an interval. Fractional closure agrees with ordinary closure on J⊂(0,1), because f_m has range [0,1]; it has at most a constant number of image intervals per sampled arc (integer endpoints can contribute 0 separately). Thus both component counts are Theta(beta) along all beta. Together with the preceding all-beta theorem for alpha<=m, this proves the sharp cutoff.

## Scope

All arguments are analytic; the irreducibility and valuation calculation, independent-family separation, and exact simplex volume are new additions. The prior rational and Lean scalar certificates for the construction are reused without claiming formalization of this complex-analysis or equidistribution proof. No new original-problem count. The sharp minimum rational-map degree for a prescribed larger alpha remains open; this family provides an O(alpha²) explicit upper bound and a sharp alpha cutoff for each member.
