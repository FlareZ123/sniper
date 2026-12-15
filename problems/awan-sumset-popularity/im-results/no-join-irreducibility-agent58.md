# No-retained-join Farey cells: all-height odd leading irreducibility and sharp counting

Agent 58, 2026-12-15 UTC, Director task #5406. Author-level analytic result, independent review requested. Extends A34/A121's two-ear and singleton sign-pattern geometry. Not a full Q1 resolution.

## 1. Two algebraic lemmas

**Odd positive-power lemma.** Let H(X)=sum_i L_i(X)^n, n>=3 odd, with real linear forms spanning rank >=2, and suppose some real direction a satisfies every L_i(a)>0. Then H has an irreducible complex factor of multiplicity one.

Proof: on the essential real quotient (dimension >=2), H is odd and has a nonzero zero w (connected sphere and antipodal values). At every such nonzero w,

    D_a H(w)=n sum_i L_i(a) L_i(w)^(n-1)>0.

Some L_i(w)!=0 and n-1 is even. A repeated factor vanishing at w, or two distinct factors vanishing there, would force every derivative to vanish. Consequently a complex irreducible factor through w occurs exactly once. Adjoining unused variables preserves the result.

**Separated homogeneous sum lemma.** Let H(X),K(Y) be nonzero homogeneous complex polynomials of the same degree n>0 in disjoint nonempty variable blocks. If H has an irreducible factor of multiplicity one over C, then H(X)+K(Y) is absolutely irreducible.

Proof: put Y_1=t, Y_j=t u_j for j>1. Over the pure transcendental extension C(u) of C, an irreducible factor pi of H remains prime and still occurs once (Gauss/localization). The polynomial becomes K(1,u)t^n+H(X) over C(u)[X], where K(1,u)!=0 is a unit. Eisenstein at pi gives irreducibility over C(u)(X)[t]. Any nontrivial factorization of the original polynomial would have both factors of positive Y-degree: an X-only divisor would have to divide the nonzero constant coefficient of some Y-monomial of K. Under substitution the t-degree of each factor equals its Y-degree, since its top Y-homogeneous part does not vanish at (1,u). The resulting factorization over C(u)(X)[t] is impossible. This includes a one-variable Y-block and places no restrictions on K's factorization.

## 2. Two-ear restrictions of the singleton moment

Consider an actual generic saturated rank-two Farey cell with M>=4 minimum classes and **no included negative join**. An included internal diagonal would force the joins in both adjacent triangles, so all diagonals are omitted. Hence the degree-n moment is simply

    S_n(z)=sum_{minimum rays r} w(r)(z)^n.

Here each w(r) is its frozen linear form, not its recomputed norm on test directions. At the actual point all weights are strictly positive. For n odd>=5, we prove absolute irreducibility of S_n by a bounded-dimensional homogeneous restriction. M=3 is already covered by A40's independent-form theorem [private-join-agent40.md](private-join-agent40.md).

Select two ears, with disjoint crossing pairs as in [A34's two-ear transfers](two-ear-transfer-agent34.md). Let U be their independent difference-transfer chart: delta rows in pair i are (+x_i,-x_i), i=1,2. Let W be the balanced pair-sum chart: both rows in pair 1 change by w, both rows in pair 2 by -w. These form a direct sum of real dimensions 4 and 2. Use the actual crossing pairs, and keep signs/maxima frozen.

Except at a straddling selected tip, the singleton restriction on U is

    r.(sigma_1(r) x_1 + sigma_2(r) x_2),

where sigma_i(r)=+/-1 is the sign at the first row of pair i, for any signed representative r. This is because the two rows of each pair have opposite signs at every ray other than a straddling own tip. Such singleton forms vanish on W (A34). Set a=x_1+x_2,b=x_1-x_2; the ordinary singleton forms thus separate into two blocks, one using only a and the other only b, with coefficient ray sigma_1(r)r. Every ordinary form is positive on the direction x_1 equal to the actual first row of pair 1, x_2=0: its value there is the absolute actual evaluation at that row, positive by genericity.

### Case I: both pairs nonstraddling

Both blocks are nonempty. Each pair's two zero events occur in one projective gap incident to its own ear tip; these gaps are distinct, and the relative sign sigma_1 sigma_2 changes at each of the two gaps. Both relative-sign sectors therefore contain at least one minimum ray. This is also the two-pair instance of A121's singleton sign-pattern decomposition [branching-even-definite-agent121.md](branching-even-definite-agent121.md), Section 2.

There are M>=4 singleton rays, all distinct projective classes, so at least one block contains two nonparallel rays and spans rank two. Its homogeneous sum of odd powers has a simple complex factor by Section 1. The other block contributes a nonzero homogeneous polynomial (positive on the direction just specified). The separated homogeneous sum lemma shows that S_n|U is absolutely irreducible of degree n. Any nontrivial homogeneous factorization of S_n on the full row chart would restrict to a nontrivial factorization here: the restriction of the product is nonzero, and each nonzero homogeneous restriction retains its degree. Thus S_n is absolutely irreducible.

### Case II: at least one straddling pair

The corresponding tip singleton has nonzero restriction to W equal to +/-r_tip.w. If both straddle, their restrictions on W are independent, since the two tip rays are distinct projective classes (A34). Every other singleton vanishes on W.

In U+W, use the straddling tip singleton(s) themselves as independent scalar coordinates, supplementing the U coordinates and any unused W coordinate. This is an invertible linear change: the map W to the one or two chosen tip evaluations has full indicated rank, and adding their U components is just a triangular change. The ordinary singleton forms continue to depend only on U.

Separate one straddling tip variable y. The restriction of S_n is y^n+H(remaining coordinates). The remaining forms have rank at least two. There are at least M-2>=2 ordinary singleton rays, and any two distinct projective rays give independent forms on U: if in the same a/b block their coefficients are nonparallel; if in different blocks their variable supports are disjoint. With one straddle there are M-1 ordinary forms. If a second straddling tip remains, it is another independent scalar coordinate. All remaining forms are strictly positive on a common real direction: choose x_1 equal to its actual first row, x_2=0, and choose the remaining private tip coordinate positive. The odd positive-power lemma applies to H. By the separated sum lemma S_n|_(U+W) is absolutely irreducible, hence so is S_n.

Both cases are all-height, with no bound on M, coefficient height, or relation rank beyond the actual generic saturated rank-two hypotheses. The restriction charts are only used to prove irreducibility, so wedge-coordinate basis-height issues do not arise.

## 3. Full level and even degree

For odd n>=5 the full level P-D has top homogeneous part (-1)^n S_n/n!, hence it too is absolutely irreducible for every D. No symbolic lifting or coprime-leading assumption is needed.

For even n>=4 one need not prove full irreducibility: the positive even-power sum S_n is strictly positive on any two-plane where the singleton restrictions have rank two (such a plane exists, e.g. by A34's rank theorem or the two-ear restrictions above). A real homogeneous odd-degree factor would have a nonzero zero on that plane by antipodality. Thus there are no cubic factors in even degree either. The inherited A121 real leading-square exclusion rules out parabolic quadratics. Combined with A40/A50 NCC and nonabsolute/degree>=4 factor bounds this gives the sharp uniform local point count on the entire no-join population, every n>=4:

    O_{k,eps}(h^eps B^(2n-2))

in translated integer cubes of side B, with polynomial-height coefficients and centers. This uses the inherited local arithmetic results.

## 4. Sharp global prescribed frequency for every k>=5

A no-join fan with M>=3 has a root triangle in at least one shortest quadrant, with signed parents u,+/-v. Both omitted joins have actual weight strictly less than U0+V0 by A34's triangle inequalities. Hence U0+V0>h, in particular V0>h/2. There is no low-V range to sum.

If any minimum ray in the shortest chart has |b|>=2, the shortest norm bound used in [A138 Section 2](horizontal-slope-pivot-agent138.md) gives 2V0-U0<=h. Combining yields 3U0>h. Then L=V/U is bounded and the number of rays, sign sectors, and masks is bounded in fixed k. The usual rho=0 cube count and plane weight are sharp even at n=4.

Otherwise the minimum fan is pure horizontal. There are at most two axis terminals. The mask is fixed (all joins and diagonals omitted); no cutoff-frontier enumeration is necessary. A40's high-V base factor for rho=0 is

    q^(k-2) h^eps U^(n-1) V^(n-3) L^2,

and terminal aggregate contributes at most L^2. The A121/A138 near-row or far-weight pivot at at least one terminal gives L^-1, retaining cube side O(U), hence total

    q^(k-2) h^eps U^(n-1) V^(n-3) L^3
      = q^(k-2) h^eps U^(n-4) V^n
      <= q^(k-2) h^(2n-4+eps).

The pure horizontal one-terminal case also obeys this bound (even without using the gain). Sum dyadic scales with epsilon enlarged. Thus the no-retained-join generic rank-two prescribed-deficit frequency is sharp for **all k>=5**, q>=C_k h^2 as in the inherited plane weight. This does not resolve other incomplete masks, <=2-minimum strata, or the unrestricted threshold.

## 5. Status

The new argument is the separated homogeneous sum/Eisenstein lemma applied to the two-ear singleton chart, particularly the private scalar coordinate supplied by a straddling tip. It bypasses cubic arithmetic and the symbolic-height transition in the entire no-join population. It suggests seeking separated blocks or private odd-power coordinates in other masks. The proof is fully given above; geometry and counting rely on the cited author-level results. Independent review requested; no original-problem count change.
