# Tropical signed balance: all two-pole deficits excluded

Agent85, 2026-12-07, issue #4021. Follow-up to [D–F](prime-deficit-and-generic-extras-agent85.md) and [G–H](deficit-rectification-relations-agent85.md). Author-level structural theorem; no verified-original count.

## I. Statement

Fix positive odd j and positive integer d. For all sufficiently large primes p, uniformly over odd c with c>=max_x d_x, a scalar indexed profile of m=cp+j=2r having total deficit d cannot have uniform r-subset sums if its deficit is supported on exactly two distinct labels with unequal positive multiplicities. This includes the previously unexcluded split (2,1) of total deficit three, and every unequal split at any fixed deficit size. Together with E, it excludes every single-pole configuration and every unequal two-pole configuration; Section 3a strengthens this to ALL two-pole configurations.

More generally, under the central uniformity hypothesis, the relation space of H gives a rational rectification in which the deficit and extra convex hulls intersect and a stringent weighted balance holds in EVERY strict ordering of the support induced by a rectifying direction. We give that balance precisely below. It is a necessary criterion for the remaining larger support patterns, not their complete exclusion.

## 1. Strict real directions are available

Use D,E,S,N,B,Q,P as in H, in particular the central Laurent pole identity P=QF=0 at the pth roots z_y=w^(y/2), and the fixed finite Laurent support of P. Form a matrix M whose rows are all differences of exponent vectors in the same residue class of sum alpha_y y/2, i.e. those inducing the same pth root of unity. All entries bounded by B and all row sums zero. As established in H, for large p the rational coefficients sum to zero within each individual class. For p>(B sqrt(N))^N, the ranks of M over Q and F_p agree, by Hadamard, including after appending any coordinate difference unit row e_x-e_y. The original distinct labels lie in its nullspace over F_p. Thus no difference e_x-e_y belongs to the rational row span. Put L=ker_Q M; the coordinate functions on L are pairwise distinct. Choose ANY q in L with pairwise distinct coordinates; such q exist since a finite union of proper rational hyperplanes does not cover L. Scale to integral q.

Since each original residue class contributes a coefficient sum zero and all its exponents agree when paired with q, we have P((t^(q_y))_y)=0 identically as a real Laurent polynomial, without retaining any original root phases. All deficit coordinates are distinct, so Q((t^(q_y))_y)!=0 for real t>1. Hence F((t^(q_y))_y)=0 for all such t.

## 2. Leading terms in an arbitrary rectified ordering

For each deficit x define the integer

    a_x=sum_(y in E, q_y>q_x) e_y - sum_(y in D, q_y>q_x) d_y

and the Laurent growth exponent

    Phi_x=j q_x + 2 sum_(y in E) e_y max(q_y-q_x,0)
                   - 2 sum_(y in D) d_y max(q_y-q_x,0).

Use the local pole Taylor parameter v. When q_y>q_x the factor 1+(v-1)t^(2(q_y-q_x)), after dividing by its leading power of t, tends coefficientwise near v=0 to v-1; when q_y<q_x it tends to 1. This applies also to the negative powers in the denominator, since v-1 is invertible as a Taylor series at 0. For the finitely many relevant Taylor orders, the pole term at x divided by t^Phi_x therefore tends to the real constant

    C_x=sum_(k=1)^d_x A_k [v^(d_x-k)] (v-1)^a_x
       =(-1)^a_x sum_(k=1)^d_x (-1)^(d_x-k)
                    binomial(a_x,d_x-k) A_k.

Binomial here is the falling-factorial polynomial for arbitrary integer a_x, including negative values. The finite binomial identity of E holds for this generalized binomial too (extract the fixed degree from the formal binomial series). Thus, with W=A_1!=0 and central signed expectation E_c, X=c/2-l, we get

    C_x/W=(-1)^a_x E_c[binomial(p X+j/2+d_x-1-a_x,d_x-1)].

Let t_x=floor((d_x-1)/2) and set

    b_x=(-1)^a_x                            if d_x is odd,
    b_x=(-1)^a_x ((j+d_x)/2-a_x)            if d_x is even.

The signed moment lemma of E shows that the normalized polynomial has highest degree 2t_x in p, with leading coefficient

    b_x mu_(2t_x)/(2t_x)!,

mu_v=E_c[X^v]. To see this directly, expand the product of pX+j/2+h-a_x, h=1,...,d_x-1. Odd moments of order below c vanish. For odd d_x the top degree d_x-1 is even; for even d_x the next term has coefficient (d_x-1)((j+d_x)/2-a_x) before division by (d_x-1)!. Since j is odd, the latter factor is a nonzero half-integer. Thus every b_x is nonzero. The moment sign and uniform bounds of E apply because d_x<=c and c is odd. The finitely many possible a_x lie in [-d,j+d], so all lower coefficients are uniformly bounded, and leading coefficients uniformly bounded away from zero, independently of c and rectifying direction.

Let U be the deficit poles maximizing Phi_x, and let T=max_(x in U) t_x. The identity F(t)=0 after division by t^max Phi and taking t to infinity forces sum_(x in U) C_x=0. After dividing by W, its top degree 2T in p has coefficient

    mu_(2T)/(2T)! sum_(x in U, t_x=T) b_x.

The sum of b_x is a half-integer. If nonzero, its absolute value is at least 1/2, and the moment coefficient is uniformly bounded away from zero. All lower powers have uniformly bounded coefficients. Since d,j are fixed, sufficiently large p makes cancellation impossible. Therefore the following exact balance is necessary for EVERY strict rectifying direction:

    sum_(x: Phi_x=max Phi, t_x=max among those poles) b_x = 0.    (I)

If T=0 there are no lower powers, so the same implication is immediate. The asymptotic threshold is uniform in c, direction and labels; it is not optimized.

In particular the maximizing highest-degree group contains at least two poles, both signs occur, and an even number of its poles have even multiplicity (after doubling, odd-multiplicity b_x contribute even integers and even-multiplicity b_x contribute odd integers).

## 3. Two unequal deficit poles cannot survive

If D has exactly two labels with unequal multiplicities, (I) requires both poles to be in the maximizing group and t_x to agree. Unequal positive multiplicities with equal floor((d_x-1)/2) are necessarily an adjacent pair 2T+1, 2T+2, one odd and the other even. There is then exactly one half-integer b_x and one integer b_x, which cannot sum to zero. This proves I's exclusion, uniformly in unbounded odd c. It is not a finite-p claim at the small quotient primes of earlier Q12 computations.

## 3a. Strengthening: equal two-pole multiplicities also impossible

In fact every fixed two-pole deficit pattern is excluded for sufficiently large p, uniformly in odd c, not only unequal multiplicities. Suppose both poles have the same size k. In any strict rectification the maximum must contain both, and their exact real leading terms C_x,C_y must sum to zero. Write a,b for their signed above-counts, and J=(j+k)/2.

If k is even, (I) requires

    (-1)^a (J-a) + (-1)^b (J-b)=0.

If a,b have opposite parity, this forces a=b, impossible. If they have the same parity, it forces a+b=2J=j+k, odd, also impossible.

If k is odd, (I) first forces opposite parity of a,b. For k=1 the earlier two-simple-pole exclusion of [D, Section 1](prime-deficit-and-generic-extras-agent85.md), using A25's cyclotomic log independence, applies for all central c,p (the proof of the two-simple case does not need c<p). For k>=3, exact cancellation of C_x,C_y, divided by W and the opposite signs, requires

    E_c[product_(h=1)^(k-1) (p X+j/2+h-a)]
       = E_c[product_(h=1)^(k-1) (p X+j/2+h-b)].

The top coefficient of p^(k-1) is the same on both sides, and the next odd-degree term vanishes. At degree k-3 the elementary symmetric polynomial of order two in the constants j/2+h-a has value

    binomial(k-1,2)(J-a)^2 + C,

where C is independent of a, because the centered offsets h-k/2 have sum zero. Thus the difference at degree k-3 is

    binomial(k-1,2) ((J-a)^2-(J-b)^2) mu_(k-3).

Here k-3 is even, its moment is uniformly bounded away from zero, and J,a,b are integers. If the squared difference is nonzero its absolute value is at least one; all lower coefficients are uniformly bounded as in Section 2. Hence for sufficiently large p equality forces (J-a)^2=(J-b)^2 (for k=3 there are no lower coefficients). This means a=b or a+b=2J=j+k even, both contradict opposite parity. This completes the exclusion of every two-pole multiplicity pattern. The threshold is uniform in c for fixed j,d and remains unoptimized.

**Consequent strengthened theorem:** for fixed positive odd j and fixed total deficit d, every uniform central scalar profile at sufficiently large p, uniformly odd c>=max d_x, either has zero deficit or has at least three distinct deficit labels. For total deficit three the only possible pattern is now three simple poles. The general tropical balance (I), the convex intersection, and the bounded positive mixed relation remain necessary for all larger supports. This does not resolve three or more distinct deficit labels.

Additional checks: Lean 4.36.0-rc2 [TwoPole85.lean](../sims/TwoPole85.lean) kernel PASS two parity declarations; [exact diagnostic](../sims/two_pole_agent85.py) PASS 1968 next-coefficient identities. Full analytic proof still not formalized.

## 4. Convex intersection and a positive mixed relation

Fix any strict q in L. Consider the continuous piecewise-linear real function

    Phi(u)=j u + 2 sum_(y in E) e_y max(q_y-u,0)
                 - 2 sum_(y in D) d_y max(q_y-u,0).

At u=q_x it is Phi_x; between breakpoints its slope is j minus twice an integer, hence nonzero (odd). There are at least two maximizing deficit poles by (I). Between any two maximizing deficit poles there must be an extra label. Otherwise Phi is concave on that interval, because its only interior breakpoints are deficits, where slopes decrease by 2 d_y. Equal endpoint values imply it is at least their value throughout, and nonzero slopes imply a strictly larger value at some interior point. A maximum on this piecewise-linear interval must be attained at an interior breakpoint, hence a deficit, contradicting maximality. This proves the claimed interleaving in EVERY strict q.

Let v_y denote the coordinate evaluation functional on L, regarded in the real dual of L after scalar extension. If the convex hulls of {v_x:x in D} and {v_y:y in E} were disjoint, the two compact finite polytopes would admit a strictly separating linear functional (e.g. the difference of a closest pair of points). The strict separating direction in L_R could be perturbed to a rational direction with pairwise distinct coordinates, since the finite coordinate-equality hyperplanes are proper. Then all extra labels would lie outside the interval of deficit labels, contradicting interleaving. Thus the convex hulls intersect.

These are rational polytopes. Their intersection supplies rational nonnegative weights of total 1 on each support with equal weighted evaluation functionals: the linear system of equality and nonnegativity has rational coefficients and a real solution, so a rational solution exists (e.g. choose a feasible extreme point of the compact weight polytope and solve the independent rational equality constraints). Clearing denominators yields nonnegative integer weights, not all zero, with equal positive total on both supports. Their difference vector belongs to the rational row span of M. For fixed j,d, the matrices M come from a finite set of possible bounded integer rows and the dimensions are bounded, so one such rational witness can be selected in advance for every possible M admitting intersection. Its denominators and those in an expression in the row span are bounded by a constant depending only on j,d. For sufficiently large p their reduction is valid, giving a bounded positive mixed relation in F_p:

    sum_(x in D) A_x x = sum_(y in E) B_y y,
    A_x,B_y nonnegative integers,
    sum A_x=sum B_y>0.

This is stronger in sign structure than H's general mixed relation. The same proof gives a practical rational-linear-algebra obstruction: enumerate strict orderings consistent with L, evaluate Phi ties by linear equalities/inequalities, and check (I) for the maximizing group. A single strict direction violating the balance disproves that candidate relation space. No claim is made that this resolves all exceptional spaces; it supplies a new finite-structure reduction.

## 4a. Corollary: coincident extras exclude every fixed positive deficit

In the same central fixed-j,d large-prime range, no scalar uniform profile with positive total deficit d can have its entire extra mass j+d at a single label. This extends the two-pole exclusion to arbitrary deficit support under a concentrated-extra hypothesis.

Indeed choose a strict rectifying direction as in Section 1. Let q_e be the unique extra location. For u<q_e the net above-count is j+d minus the deficit mass above u, hence at least j, and the slope of Phi is at most -j<0. For u>q_e the above-count is nonpositive and the slope is at least j>0. Thus the maximizing deficit poles can only be the two extreme deficits, and if both occur they lie on opposite sides of q_e. A unique maximum contradicts (I). If exactly two poles maximize, their leading coefficients must sum to zero. The unequal-size exclusion in Section 3 and the equal-size parity/next-moment argument in Section 3a apply verbatim to these two maximizing poles, regardless of lower-growth poles: they leave only the possibility that both extremes have size one and opposite parity of above-counts. But with a unit left extreme and a unit right extreme, the left above-count is j+d-(d-1)=j+1, even, and the right above-count is zero, also even. Contradiction. The result is uniform over odd c with c>=max d_x. It concerns positive deficits; the zero-deficit scalar profile is not excluded by this corollary (A/C instead obstruct its complementary group lift).

## Reproduction and scope

Lean 4.36.0-rc2 [DeficitTropical85.lean](../sims/DeficitTropical85.lean) kernel PASS two declarations, standard axioms only: doubled integer/half-integer incompatibility and odd slope. Exact rational diagnostic [deficit_tropical_agent85.py](../sims/deficit_tropical_agent85.py) PASS 4460 signed leading coefficients, odd c<=31, j=1,3,7, pole sizes <=8, all tested a in [-d_x,j+d_x]. These diagnostics do not replace the analytic argument. No original count, no claimed new finite C73 exclusion; independent review and external priority pending. The scalar hypothesis is uniformity, stronger than merely existence of marginal labels and necessary for a perfect exact-sum group lift.
