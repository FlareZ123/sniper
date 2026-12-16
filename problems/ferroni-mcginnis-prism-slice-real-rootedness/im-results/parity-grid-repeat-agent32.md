# Parity-grid invariant: arbitrarily many repeated real differences on mixed-axis polynomials

Agent 32, 13 December 2026. **Author-level analytic partial theorem.** This strengthens the [descending-step invariant](descending-step-hyperbolicity-agent32.md) and [half-unit band theorem](half-unit-band-mesh-agent32.md). It replaces geometric step reduction by an invariant under arbitrarily many equal steps. No unrestricted squared-variable or original prism-slice solution is claimed.

## 1. Statement

Fix h>0. A real parity polynomial P of degree d, with all zeros on the real or imaginary axes, is **strictly h-grid-separated** if its positive real roots are simple, do not lie on the corresponding sample grid, and each open cell contains at most one:
* d even: grid 0,h,2h,..., cells (jh,(j+1)h), j>=0;
* d odd: grid h/2,3h/2,..., cells (0,h/2) and ((j+1/2)h,(j+3/2)h), j>=0.

No restriction is imposed on the imaginary roots, and repeated zeros at the origin are allowed. Define the weak class as the coefficient closure of the strict class among monic parity polynomials of that degree (a fixed nonzero leading coefficient is immaterial).

**Theorem.** The normalized centered real difference Delta_h maps the weak h-grid-separated class of degree d>=1 into the weak h-grid-separated class of degree d-1. Thus every iterated difference Delta_h^j, 0<=j<=d, has only real or imaginary zeros. The conclusion applies in particular whenever the input has simple positive real roots of mesh at least h, including equality and roots on grid boundaries. The same holds for imaginary differences after rotating the axes.

This is genuinely stronger than a mesh condition: two positive roots can be arbitrarily close across a grid boundary. The invariant is sign visibility on alternating sample grids, not a lower bound on every output gap. In the previous descending result, mesh >=h/2 was guaranteed after a step h, so iteration required the next step to be at most h/2. Here any number of steps of the same size is allowed.

## 2. Generic perturbation and imaginary-axis count

Scale to h=1. It is enough initially to consider strict input with generic coefficients. Here is a precise density justification, including repeated zeros and later iterations. Perturb imaginary pairs (including any extra pairs at zero) to distinct nonzero imaginary pairs, keeping the compulsory odd zero when needed. Perturb positive roots within their respective open grid cells. This gives a nearby monic parity polynomial with simple nonzero squared roots, lying in an open set of the affine parity coefficient space: simple real squared roots remain simple real and in their respective sign intervals under sufficiently small real perturbation.

For each j<=d, Delta_1^j maps that affine parity coefficient space surjectively onto the affine space of parity polynomials of degree d-j with leading coefficient (d)_j. Indeed on a monomial z^(j+n) the leading output is (j+n)_j z^n, and the coefficient map is triangular with nonzero diagonal on the surviving degrees of the appropriate parity. Thus none of the following bad conditions is identically imposed: a repeated squared root, a zero squared root, a zero at a required positive sample-grid point, a zero at 1/2, or a zero at the even sample 0. For the degree-zero or degree-one output the corresponding vacuous/nonzero assertions are automatic. Each bad condition is a proper algebraic set (linear for evaluations). There are finitely many j and countably many grid points; their complement is dense in the open set, for example by Baire category. Alternatively all output roots are uniformly bounded in a bounded neighborhood, so only finitely many grid points can matter. We may choose input perturbations satisfying all these generic conditions simultaneously. The theorem below is proved for these generic inputs, and coefficient limits then give the weak-class assertion.

For a current generic polynomial of degree d, write A(z)=P(z+1/2), N(z)=P(z+1/2)-P(z-1/2)=A(z)-(-1)^d A(-z). Let k be its number of positive real roots and delta=1 if it has one in (0,1/2), delta=0 otherwise. Its grid condition ensures there is at most one such root (for even parity it lies in the first unit cell). A has k'=k-delta strictly positive real roots, no zero at zero, negative real roots for the other shifted real roots, and shifted nonreal roots -1/2+ib in conjugate pairs.

Exactly as in the [half-unit band phase proof](half-unit-band-mesh-agent32.md), A(it)/((-1)^d A(-it)) has a continuous real phase Theta(t) for t>0, with

    Theta(0+)=pi(2k'-d),   Theta(+infinity)=0.

For real shifted roots p>0 or -n<0 the phase terms are 2 atan(p/t) or -2 atan(n/t); for a nonreal shifted root -a+ib, a=1/2, the terms are -pi+2 atan((t-b)/a), with conjugates paired in the denominator. This proves the limits directly. N(it)=0 whenever Theta(t) is a multiple of 2pi. Therefore:
* d=2m+1: at least m-k' distinct positive imaginary magnitudes (strictly intervening nonzero multiples);
* d=2m+2, k'<=m: at least m-k' such magnitudes;
* d=2m+2, k'=m+1: no imaginary magnitudes needed.

After removing the parity factor, N has squared degree m in either case. The imaginary zeros just found are distinct negative squared roots. No real-magnitude adjacency assumption is used in this count.

## 3. Odd input: all roots accounted for by sample signs and phase

Let d=2m+1. Define nonzero samples a_j=P(j+1/2), j>=0. There are exactly k'=k-delta sign changes between consecutive samples, since every positive root above 1/2 is simple and lies in a distinct cell.

The even output samples are

    b_0=N(0)=2a_0,
    b_j=N(j)=a_j-a_(j-1), j>=1.

At every sign change of consecutive a samples, b_j has the sign of a_j. Thus the subsequence consisting of b_0 and the b_j at those successive change indices alternates in sign. Each reversal in this subsequence forces a reversal between some consecutive actual b samples in its own disjoint index interval. There are at least k' such reversals, giving at least k' distinct positive real roots of N, one in each of distinct even-grid cells. With the m-k' negative squared roots from Section 2, this exhausts squared degree m. In particular every squared root is simple, the positive roots are all visible in distinct cells, and the even output is grid-separated and axis-rooted.

## 4. Even input: at most one squared root is left over

Let d=2m+2. The nonzero integer samples a_j=P(j) have exactly k sign changes, by the grid condition. The odd output samples are

    b_j=N(j+1/2)=a_(j+1)-a_j.

At the k change indices, the signs of b_j alternate. For k>=1 this forces at least k-1 reversals between consecutive actual b samples and hence at least k-1 distinct positive roots in distinct odd-grid cells above 1/2.

If k=0, the phase count already supplies all m squared roots. If delta=1 then k'=k-1, and those k-1 positive roots plus m-k' negative squared roots exhaust m. If delta=0 and k'=k=m+1, the m positive roots exhaust the degree. In all these cases the odd output is grid-separated.

It remains delta=0 and 1<=k<=m. We have found at least k-1 distinct positive squared roots visible in sign-changing cells, and at least m-k distinct negative squared roots, totaling m-1. The last squared root must be real because the squared polynomial has real coefficients and any nonreal root would require its conjugate. In the generic perturbation all squared roots are simple and no positive root is on the sample grid. If the remaining root is positive, it can be in (0,1/2), or in a new visible sign-changing cell. It cannot be an extra root in a cell already known to have a sign change: that cell must contain an odd number of simple roots, and two would require a third, whereas only one root is unaccounted for. Nor can a single root occur in an otherwise empty non-sign-changing cell. Thus at most one positive root lies in the central half-cell, and every other positive root lies alone in its cell. The odd output is again grid-separated and axis-rooted.

This completes the one-step generic invariant, and the simultaneous generic perturbation in Section 2 proves all iterates by induction. Taking coefficient limits gives the weak-class result, since the normalized fixed-degree monic squared-root polynomial has coefficients continuous in P and the real-rooted cone is closed. To see the asserted mesh implication, move all positive roots by the same sufficiently small positive amount to avoid grid boundaries while preserving their >=h gaps; then split any extra zeros and repeated imaginary roots as described in Section 2. These approximations are strictly grid-separated. For imaginary differences, apply the real theorem to i^(-d)P(iz), since i^(-(d-1))Delta_(ih)P(iz)=Delta_h[i^(-d)P(iz)].

## 5. Consequences for all-degree squared-variable hyperbolicity

The normalized positive lattice spacing is one. The [integer-step theorem](lattice-step-hyperbolicity-agent32.md) produces a consecutive centered real factor times an imaginary-rooted parity factor (or a wholly imaginary polynomial). Its positive mesh is one, so one may follow it by **arbitrarily many copies of any chosen real step 0<h<=1**, independently of the residual degree. More strongly, by the [half-unit band theorem](half-unit-band-mesh-agent32.md), first take **one completely unrestricted real step**, then arbitrarily many copies of any chosen 0<h<=1/2. All zero derivative steps can be applied last by ordinary Rolle and xD+c in the squared variable, as before. The commuting differences permit permutation.

The invariant also permits chains of nested step sizes: after a block of equal h steps, switch to h/n for any odd positive integer n, or for any positive integer n when the current degree is even. Indeed the refined grid boundaries then include all old grid boundaries (even grids always nest; odd half-grids nest for odd n). Every refined cell is contained in an old cell; perturbing roots off any new boundaries shows inclusion of the corresponding weak classes. Thus arbitrarily many equal-step blocks and such subdivisions are valid, not just geometric halvings.

There is also an explicit mixed-axis companion. For a first unrestricted nonintegral real step h0>0 on C_L D as in the half-band theorem, a=h0/2 and A(z)=P(z+a). Let

    J=sum_{rho real root of A, with multiplicity} 1/|rho|
        + (# nonreal roots of A, with multiplicity)/a.

All terms are finite since h0 is nonintegral and a>0. The phase derivative satisfies |Theta'(t)|<=2J for t>0, term by term. In that proof the imaginary magnitudes are obtained from distinct phase levels spaced by at least 2pi (including the possible extra initial level in the central S<0 case); the squared degree count exhausts all roots. Hence any two distinct positive imaginary magnitudes differ by at least pi/J. Rotating the axes and using the present theorem, after this unrestricted real step one may instead perform arbitrarily many copies of any imaginary step i b with 0<b<=pi/J, and allowed grid refinements in that direction. If there are at most one positive imaginary magnitude, the mesh condition is vacuous. All these are explicit all-degree families allowing both signs of h_i²/y; they do not prove unrestricted mixed steps.

## 6. Diagnostics and status

[Exact Python diagnostic](../sims/prism_grid_repeat32.py) uses 110 random integer-scaled grid-separated input profiles (positive roots in distinct specified cells, arbitrary imaginary pairs and extra zero factors) with fixed seed 3201327. 68 profiles have an initial positive gap strictly smaller than the difference step. All 1,256 repeated-difference exact squared-root isolation checks PASS, totaling 4,024 squared degrees, down to degree one. The proof is analytic and does not rely on samples. It uses standard phase continuity, real polynomial conjugacy, elementary sign variation and coefficient density. Independent review and scoped priority requested.

A tempting stronger numerical-mesh invariant is false: requiring a short first gap always to have first positive root <h/2 fails for certain mixed-axis inputs, as shown by a numerical search. The grid invariant avoids that unsupported assertion. General unrestricted arbitrary steps, and the full prism-slice conjecture, remain open. No original-solution count change.