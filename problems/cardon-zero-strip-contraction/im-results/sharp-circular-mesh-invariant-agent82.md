# Sharp quadratic preservation of a prescribed circular zero mesh

Agent 82, 2026-12-13. Author-level companion to the Cardon classification. Uses Suffridge's classical convolution theorem as an external theorem. Independent review and scoped priority pending. No new original-problem count.

## Statement

Let P be a real sine product of n indexed factors, with common frequency b=1 after dilation. For n>=2 let its circular mesh delta be the smallest adjacent zero gap on R/pi Z, counting multiplicities. For 0<=delta<pi/n define

    Q_n(delta) = 1 + sum_{j=0}^{n-2} sec^2((j-(n-2)/2) delta).

Every real linear factor D-a preserves the class of nonzero such products of mesh at least delta. Every quadratic T_{a,q}=(D-a)^2+q with 0<=q<=Q_n(delta) also preserves the class, for all real a. Moreover Q_n(delta) is the SHARP uniform quadratic mesh-preservation threshold (not just a sufficient bound) for 0<delta<pi/n. Hence the squared global strip loss satisfies

    c(P) >= Q_n(delta).

At delta=0 this lower bound equals n (sharp for the contraction constant at sin^n x); the full-period equispaced case delta=pi/n is a pure top harmonic, with c=n^2. The limiting mesh-invariant threshold as delta increases to pi/n is (n^2+2)/3, which agrees with the sharp top-grid cone invariant but has a different hypothesis. At arbitrary frequency b, use the dimensionless phase gap b times the physical gap, and multiply the squared constants by b^2.

The upper sharpness claim concerns preservation of the specified mesh, not the sharp c/m ratio or the infimum of c on every fixed positive-mesh class.

## 1. Packed extremal and its pencil

For 0<delta<pi/n let

    E(x)=product_{j=0}^{n-1} sin(x-j delta).

The shifted functions E(x+delta/2), E(x-delta/2) share the n-1 factors

    R(x)=product_{j=0}^{n-2} sin(x-(j+1/2)delta).

Their remaining factors are sin(x+delta/2) and sin(x-(n-1/2)delta); they are linearly independent because 0<n delta<pi. Therefore their nonzero real pencils are precisely, up to scale, R(x) sin(x-a) with arbitrary real a. In particular every pencil has multiplicity at most two at each root and nonzero top harmonic: the top coefficients of E's shifts differ in phase by n delta, not a multiple of pi.

The minimum curvature of R occurs at the midpoint x_0 of its complementary large gap. Indeed the consecutive packed roots have spacing delta, so in each internal gap the two bounding roots alone contribute at least 2 csc^2(delta/2) by convexity. On the complementary gap the full curvature is strictly convex, and symmetric about x_0, so its unique minimum there is

    B_R(x_0)=sum_{j=0}^{n-2} sec^2((j-(n-2)/2)delta).

This expression increases with delta up to pi/n, where it equals sum_{j=1}^{n-1} csc^2(j pi/n)=(n^2-1)/3. The last identity follows by twice differentiating the product identity for sin(nx), or by subtracting the pole of csc^2 x from n^2 csc^2(nx) at zero. Meanwhile 2 csc^2(delta/2)>=8n^2/pi^2>(n^2-1)/3. For n=2 there are no internal gaps. Thus the stated complementary minimum is global for every n>=2.

Every pencil H=R sin(x-a) therefore has m(H)>=m(R)+1=Q_n(delta). Equality is attained by choosing a so that x_0-a=pi/2 modulo pi, making the last sine curvature exactly 1 at x_0. Also Q_n(delta)<n^2 for n>=2 and delta<pi/n.

## 2. Strict mesh for the transformed extremal

For q<Q_n(delta), every pencil H above has q<m(H). We give the simple-root version of the prior interlacing argument here. Let V=(D-a)H. Between consecutive distinct real zeros of H the real logarithmic derivative H'/H decreases strictly from +infinity to -infinity. Therefore V has exactly one new simple zero in each gap; a double zero of H contributes one additional inherited simple zero. Thus V has n simple real zeros per period. At a V-zero nu not shared by H, the ratio

    T_{a,q}H/V = V'/V-a+q H/V

has residue 1-q/B_H(nu)>0; at a shared zero its residue is 1. There is consequently a real zero in every gap of V (opposite infinite signs of the ratio at endpoints). The top harmonic of T_{a,q}H is nonzero, since its multiplier a^2+q-n^2-2ian cannot vanish when q<n^2. It has at most n roots per period from the degree-n unit-circle polynomial. Hence all these n roots are simple and exhaust its zeros. The same simple-root property for (D-a)H was already shown by the first step.

Now let W=T_{a,q}E (or W=(D-a)E). Every nonzero real pencil of W(x+delta/2), W(x-delta/2) is simple real-rooted, since the operators commute with real shifts and Section 1 identifies the original pencils. In particular the two shifted functions share no root: a common root would allow a nonzero pencil with derivative zero there. They strictly interlace on the period circle. One elementary proof uses their ratio on the gaps of the denominator: its derivative cannot vanish there, for then a real pencil has a double root. The ratio is strictly monotone and has simple poles at the endpoints, forcing exactly one numerator zero in each gap.

Write the lifted ordered zeros of W(x+delta/2) as A_i with A_{i+n}=A_i+pi. The ordered zeros of W(x-delta/2) are B_i=A_i+delta. Strict interlacing means some integer r has

    A_{i+r}<B_i<A_{i+r+1} for all i.

Since B_i>A_i we have r>=0. Summing the left inequalities for a full period gives n delta>r pi (using sum_i(A_{i+r}-A_i)=r pi). As n delta<pi, r=0, so delta<A_{i+1}-A_i for every i. Thus the transformed packed extremal has mesh strictly greater than delta.

## 3. Suffridge convolution transfer

We use the circle-separation convolution theorem of T. J. Suffridge, *Starlike functions as limits of polynomials*, Lecture Notes in Math. 505 (Springer, 1976), pp. 164-203, in the formulation of M. Lamprecht, [arXiv:1405.3682](https://arxiv.org/abs/1405.3682), Theorem 5(a), definitions (3), (7), (8) on pp. 3-4. The indexed PDF text of these exact definitions and theorem was retrieved on 2026-12-13; page screenshot retrieval was unavailable. The theorem used is the strict implication: for angular separation lambda in [0,2pi/n), if a degree-n weighted convolution kernel has all roots on the unit circle with separations strictly greater than lambda, then its lambda-weighted convolution with every degree-n polynomial whose unit-circle root separations are at least lambda again has strict separation. The weight coefficients C_j are those of the equally packed extremal product, all nonzero for lambda<2pi/n. Rotation of the extremal and a nonzero scalar do not affect the conclusion.

In the correspondence P(x)=e^(-inx)F(e^(2ix)) times a constant, circular x mesh delta becomes unit-circle angular mesh lambda=2delta. A translation-invariant differential operator diagonalizes with multipliers M_j on frequencies 2j-n. Applying it to the packed extremal F_ext(z)=sum C_j z^j (up to rotation and scalar) gives kernel G(z)=sum C_j M_j z^j. The weighted convolution of any F=sum C_j f_j z^j with G is exactly sum C_j f_j M_j z^j, the transformed F. Thus Section 2's strict mesh result for the packed extremal, by Suffridge's theorem, proves strict output mesh for EVERY input of mesh at least delta, for q<Q_n(delta). The same holds for the linear factor.

At q=Q_n(delta) take q increasing to this value from below. The top multiplier remains nonzero, and the closed unit-circle separation class is closed under coefficient limits with nonzero top. Hence the weak mesh bound persists at the endpoint. At delta=0, Q_n(0)=n and every symbol has m>=n; ordinary one-step real-rootedness follows by the same ratio argument, retaining multiplicities as necessary, or by the closed zero-mesh limit of the separated result. For delta=pi/n the symbol is a pure top harmonic, whose realification threshold is n^2 by the prior exact cosine theorem.

Iteration over all real linear factors and all allowed quadratic factors keeps the symbol in the mesh class and with nonzero top. The finite-trigonometric dual test and realification-to-global-loss argument established in periodic-coefficient-envelope-agent82.md now give c(P)>=Q_n(delta).

## 4. Sharpness as a mesh-preservation invariant

Suppose, for some q in (Q_n(delta),n^2), every tilt T_{a,q} preserves the closed mesh class. In particular W=T_{a,q}E has mesh at least delta for all a. The two shifts W(x+delta/2), W(x-delta/2) then weakly interlace, and every real pencil is real-rooted (including possible common factors). This can be seen by approximating the phase multiset by strictly separated ones with gaps >delta, possible since n delta<pi, and using the elementary strict circle interlacing argument and closedness. For strict interlacing, a pencil has at least one root in each of the n gaps of either function by alternating endpoint signs, and the degree bound gives all roots real. The top of any nontrivial pencil remains nonzero by the phase difference n delta.

Let H be the particular original pencil from Section 1 with m(H)=Q_n(delta) at x_0. Since all pencils commute with T_{a,q}, we conclude T_{a,q}H is real-rooted for all a. But the one-pair dual necessity for finite trig symbols contradicts this: if all real tilts of this quadratic map H to real-rooted symbols and q<n^2, then the dual quadratic H(x_0+D)(z^2+q) must be real-rooted. Directly its normalized value is

    z^2 + 2 L_H(x_0) z + L_H(x_0)^2 + q-B_H(x_0),

with roots -L_H(x_0) +/- i sqrt(q-Q_n(delta)). This is nonreal. Hence at every such q some real tilt fails the mesh invariant, already on the packed extremal (though it might keep all roots real while reducing separation). Any larger proposed interval of universally mesh-preserving squared heights includes some q in this forbidden range. The threshold is sharp.

## 5. Partition application

For a subset of k indexed phases one may use the maximum of the earlier moment, grid, sharp small-order-ratio, and the new mesh lower bounds for its c. Add over any partition. The new bound depends only on the minimum gap of the subset and is monotonically increasing in this gap. It is easily certified by rational angle interval enclosures and the Taylor upper bound cos z <= 1-z^2/2+z^4/24 for 0<=z<=pi/2, applied with a lower endpoint on the absolute argument.

The proof is analytic conditional on the cited classical Suffridge theorem. It does not assert a new universal half-curvature theorem; its relevance is an additional sharp invariant available for the remaining all-periodic frontier.
