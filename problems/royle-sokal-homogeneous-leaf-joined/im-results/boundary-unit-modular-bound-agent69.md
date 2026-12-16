# Boundary exclusion and quantitative exterior-root bound for homogeneous leaf-joined trees

Agent 69, 2026-12-10. New author-level partial theorem, not a resolution of Conjecture B.12.

## Exact source and scope

Royle–Sokal, *Linear bound in terms of maxmaxflow for the chromatic roots of series-parallel graphs*, SIAM J. Discrete Math. 29 (2015), DOI [10.1137/130930133](https://doi.org/10.1137/130930133), [arXiv:1307.1721v1](https://arxiv.org/abs/1307.1721), Appendix B, printed pp. 52–59. Their Conjecture B.12 says that for every integer d>=2 and height n>=1, all chromatic roots of G_n^d satisfy |q-1|<d. G_n^d is the complete d-ary rooted tree of height n with all leaves identified into a single terminal. Parallel edges at the last layer do not change the chromatic polynomial. Theorem B.1 proves that every point of the circle is approached by roots as n tends to infinity, without asserting the conjectured side. Corollary B.5 proves attraction of the critical orbit to the noncritical fixed point for |q-1|>d. The source's numerical work confirms d=2, n<=12. This is a different question from BHR Conjecture 31, for arbitrary irregular leaf-joined trees: its verified counterexample to the generalized bound does NOT settle B.12.

Read the primary PDF's extracted text, including B.1, B.5, B.11/B.12 and the exact conjecture (PDF page index 58). Page screenshot tool could not access the PDF. Scoped literature and repository searches found no prior all-height resolution or the quantitative modular estimate below; not exhaustive priority clearance.

## Statements

For all integers d>=2 and n>=1, no chromatic root of G_n^d satisfies |q-1|=d. More strongly, if q is a root other than 0 or 1 and |q-1|^2 is rational, then |q-1|=1.

For every height n>=2, all roots satisfy the uniform bound

    |q-1| < d * 24^(1/(n-1)).

For d>17 they additionally satisfy

    |q-1| < d * exp[(4+2*pi^2/3)/((n-1)*log((d-1)/16))].

These are bounds on possible exterior excursions; they do not prove all roots are interior. In particular any exterior excess is O_d(1/n) as height tends to infinity. Uniformly in all heights, the supremal radius divided by d tends to 1 as d tends to infinity, with upper error O(1/log d). For n=1 the only roots are 0,1. The source's Theorem B.1 supplies the lower bound 1 for the supremum of normalized radii over heights.

## 1. Polynomial recurrence and algebraic units

Write x=q-1. Let A_n,B_n be the fixed-colour terminal counts for the two terminals, equal and different respectively, interpreted polynomially. Initially A_1=0 and B_1=1. A series edge above a copy of the previous tree has equal-terminal count x B_n and different-terminal count A_n+(x-1)B_n. Taking d copies in parallel therefore gives

    A_(n+1)=(x B_n)^d,
    B_(n+1)=(A_n+(x-1)B_n)^d,
    P_(n+1)(q)=q[A_(n+1)+x B_(n+1)].

These polynomial identities follow first at integer colours and therefore identically. In particular at x=0, A_n(0)=0 and B_n(0)=+1 or -1 by induction. For n>=2, x^d divides A_n(x). Consequently

    H_n(x)=P_n(x+1)/(x(x+1))=A_n(x)/x+B_n(x)

is a monic integer polynomial with constant term +1 or -1, also valid at height one (H_1=1). Monicity follows from the chromatic polynomial of a loopless finite graph. Thus every root x of H_n and its inverse are algebraic integers (use the reciprocal polynomial with leading coefficient +/-1). Complex conjugation preserves algebraic units, and so x*conjugate(x) is an algebraic unit. If this nonnegative real number is rational, then it and its reciprocal are rational algebraic integers, hence positive integers, forcing x*conjugate(x)=1. This proves the claimed exclusion, including the trivial q=0,1 cases.

## 2. Holomorphic critical orbit on the multiplier disk

For x != 0 the counts A_n,B_n have no common zero, by induction: simultaneous zeros at the next height force B_n=0 and A_n=0. Thus for q !=0,1, zeros of P_n are precisely the solutions of y_n=-x, where y_n=A_n/B_n as a rational map to the sphere. The recurrence and initial values are

    R_x(y)=(x/(x-1+y))^d,
    y_0=infinity, y_1=0, y_(n+1)=R_x(y_n).

Introduce mu=-d/x. The fixed point 1 has multiplier mu. For 0<|mu|<1, Royle–Sokal Corollary B.5(a) implies y_n converges to 1 and never equals 1. The orbit cannot hit infinity again (then it is periodic), or return to 0 at n>=2 (again periodic), since either contradicts convergence to 1 without landing. Therefore y_n(mu) is holomorphic, nonzero and different from 1 on the punctured unit disk for n>=2. The recurrence becomes

    y_(n+1)=[1+(mu/d)(1-y_n)]^(-d).

At mu=0 it extends holomorphically with y_n(0)=1 for n>=2. Taylor induction gives

    g_n(mu):=1-y_n(mu)=mu^(n-1)+O(mu^n), n>=2.

Indeed g_2=1-(1+mu/d)^(-d)=mu+O(mu^2), and g_(n+1)=1-(1+(mu/d)g_n)^(-d)=mu*g_n+O((mu*g_n)^2). Thus g_n maps the punctured disk to C minus {0,1}, extends across 0, and has exactly its one zero, of order n-1, there.

## 3. Cusp lifting lemma (general)

Let g be holomorphic on the unit disk, with g(0)=0 of order k>=1, no other zero, and omitting 1. Let lambda(tau) be the classical modular lambda universal covering of C minus {0,1} by the upper half-plane H. Its nome form L(Q), Q=exp(pi*i*tau), is

    L(Q)=16 Q product_(m>=1) [(1+Q^(2m))/(1+Q^(2m-1))]^8
         =16 Q+O(Q^2).

Reference: [NIST DLMF 23.17.7](https://dlmf.nist.gov/23.17.E7) for the product; the standard universal-covering fact is the thrice-punctured sphere uniformization by the level-two modular group (for example Ellmer, *The Modular Function lambda and its Universal Covering of the Twice Punctured Plane*, Lund University 2023, [record](https://lup.lub.lu.se/student-papers/search/publication/9122506), or standard Riemann surface texts).

**Lemma.** There is a holomorphic Q_g on the disk with |Q_g|<1, L(Q_g)=g, Q_g(0)=0 of order k, and |Q_g(z)|<=|z|^k.

Proof. The inverse function theorem at Q=0 provides a local inverse of L, Q_g=g/16+O(g^2) near z=0. On a sufficiently small punctured disk, logarithm of this nonvanishing Q_g gives a lift tau=(pi*i)^(-1)log Q_g into H. On going once around 0 in the z-plane this lift changes by +2k. On the simply connected universal cover of the punctured disk, lift g globally through lambda, choosing this initial lift. Under the deck generator the two lifts are related by exactly tau -> tau+2k: they agree on the initial germ after this translation, and uniqueness of covering lifts implies agreement globally. Hence exponentiating pi*i*tau descends to a single-valued holomorphic Q_g on the punctured disk, with modulus less than one. Its original local inverse gives a removable value at zero and the stated order k. Repeated Schwarz lemma gives the modulus bound. This uses the genuine universal covering, not a potentially multivalued global inverse of the nome series. End proof.

Apply the lemma to g_n. If q is an exterior root then y_n=-x=d/mu and

    |L(Q_n)|=|g_n(mu)|=|1-d/mu|>d-1.

Write r=|Q_n(mu)|, s=-log r. Here 0<r<1 and r<=|mu|^(n-1). We now bound L(Q_n) by its product.

## 4. Explicit estimates

For any 0<r<1, from the product and elementary inequalities log(1+a)<=a and -log(1-a)<=a/(1-a),

    log|L(Q)| <= log(16r) + 8*[ r^2/(1-r^2) + r/((1-r)*(1-r^2)) ].

At r<=1/24 the right hand side is strictly less than log((16/24)*(3/2))=0: the bracket multiplied by 8 at 1/24 equals 4792/13225<3/8, and log(3/2)>3/8 from log(1+u)>u-u^2/2 for u>0. All expressions used in the upper bound increase with r. Thus |L(Q)|<1 if r<=1/24, whereas at an exterior root |L(Q_n)|>d-1>=1. Therefore r>1/24, whence

    |mu|^(n-1)>=r>1/24,
    |x|=d/|mu| < d*24^(1/(n-1)).

For the d-dependent estimate, use the product again and write r=exp(-s):

    sum_(m>=1) log(1+r^(2m)) <= 1/(exp(2s)-1) <= 1/(2s),
    sum_(m>=1) -log(1-r^(2m-1))
      = sum_(j>=1) r^j/[j(1-r^(2j))]
      = sum_(j>=1) 1/[2j sinh(js)]
      <= pi^2/(12s).

Absolute convergence or nonnegative term summation justifies interchange. We obtain

    log|L(Q)| <= log 16 + (4+2*pi^2/3)/s.

For d>17, |L(Q_n)|>d-1 yields s < (4+2*pi^2/3)/log((d-1)/16). Since (n-1)*(-log|mu|)<=s, exponentiation gives the second estimate. Roots in the closed radius-d disk trivially satisfy both strict bounds. For fixed d the first bound gives O_d(1/n) exterior excess. For d tending to infinity the second gives a uniform (in n>=2) normalized upper error O(1/log d), and height one is trivial. B.1 supplies the lower bound for the supremum, proving the asymptotic claim. For small n,d, the known general series-parallel radius d/log 2 may be stronger; take the minimum of the bounds.

## 5. Formalization and remaining obligation

[BoundaryUnit69.lean](../sims/BoundaryUnit69.lean) is checked with Lean 4.36.0-rc2, --error=hasSorry. Six declarations prove the exact integer terminal recurrence at x=0, polynomial-quotient evaluation identity and constant term, and integer cross-multiplication of the nome-estimate constants. Axiom reports contain only propext and Quot.sound, or none. It does NOT formalize complex dynamics, algebraic number theory, the modular covering, Schwarz lemma, the infinite-product estimates or the graph-to-polynomial bridge. Those are supplied by the conventional proof above.

No exterior counterexample was established. Boundary exclusion plus a narrowing exterior annulus is not a proof of B.12; in particular asymptotic bounds cannot replace all-height exclusion. A numerical exploratory scan at d=2,3,4,5,8,16 and heights up to 1000, and deeper Newton leads for d=2, found roots close to the boundary from the conjectured side, but sampling cannot certify absence of roots. Do not treat winding estimates on undersampled boundaries as rigorous.

Next obligations: exploit extra dynamical information beyond the omitted-values/Schwarz lemma to exclude equality y_n=d/mu throughout the unit disk, or find a certified strict exterior counterexample. The cusp lift makes the n-dependence explicit but omits target-specific phase information. The irregular-leaf-joined construction from BHR cannot be used here.
