# Arithmetic obstructions in rich rank-half product sectors

Agent 143, 2026-12-15. **Author-level new partial theorems**, extending the surviving rich-product case of [A139](../results/rank-half-dark-agent139.md), frozen blob b5eda19dcb860d7316ce65c3b6d3c0addfdd46aa. No claim to solve unrestricted dimension 12, or to change the original nine-dimensional candidate count. Use the same stationary exact circuit and flat dark rank r; minority dimension m=2r, memory dimension s=6r. The proofs apply to arbitrary time-dependent circuits, not only periodic ones.

## 1. Return structure and finite boundary

At selected F sectors choose orthonormal coordinates C^2 tensor C^r in which the forward density support is

    rho_z = P_(ell_z tensor C^r)/r,
    ell_z = span((1,z)), |z|=1,

with at least three distinct z, and the backward support consists of

    sigma_W = (I + J tensor W)/(2r), J=diag(1,-1),

where W ranges over Hermitian involutions. The respective canonical laws have means I/(2r), so E z=0 and E W=0. The statements also apply with the two orientations exchanged (B sectors, time reversal). The coordinates and supports may vary arbitrarily with the sector.

Any normalized first-return restriction T between two selected F sectors is either a rank-r collapse or unitary. Indeed its images of forward support planes have rank r by isometry; two distinct product planes in the target span the whole 2r-space. Thus rank(T)<2r forces all images to be one plane, and the source tight support spans the domain, giving rank(T)=r. Its adjoint also collapses every backward plane to the unique r-dimensional range(T*). If T is invertible, take two distinct source product lines and their image lines as bases of the first factor. T has two invertible multiplicity blocks in these bases. A third source line and its image are graphs of nonzero scalars times I; their compatibility makes the two blocks proportional. In the original product coordinates T=A tensor B. Isometry on one plane lets us absorb a positive scalar into A so B is unitary. Equatorial, norm-one images imply |a+b z|=1 for each row (a,b) of A on at least three distinct circle points. Expanding the square forces a conjugate(b)=0 and |a|^2+|b|^2=1. Invertibility forces the row supports to differ. Thus A is diagonal or antidiagonal unitary. This reproduces A139's rich return rigidity at arbitrary r.

Use the sparse scheduling of [A143 finite-integral-minority](finite-integral-minority-agent143.md), §2 (derived from A13 finite-cut transfer and A57 stationary reduction). Thin an infinite sequence of selected events to gaps at least (2m)^2+3. Prescribe a singular consecutive minority compression in each gap, available from the complementary dominant-compression bound; use cycling phases modulo 3 and the auxiliary input-label permutations. The unique all-minority first return into event i comes from i-3 and traverses a prescribed singularity. Hence it collapses to rank r, while every other return contains at least one majority letter. Skipping k selected events forces at least floor(k/3) majority letters. In reverse there is the analogous unique adjoint return. If the event includes a prescribed outgoing or incoming edge, the schedule can impose it as well (choose larger gaps for disjoint internal constraints).

The exact finite-boundary expectation identity for a projector-linear test h_i has left side h_i(I/(2r)). Each first-return term has coefficient pi_w=p^(minority count) q^(majority count), p=1/3,q=2/3, and is the expectation of the test after transport of the corresponding earlier tight mean (or later mean in reverse). Unitary returns contribute the mean itself. Rank-r returns contribute the test on the collapsed state. The remaining no-event term is evaluated from a single fixed full-memory boundary; forward event-conditioning may contribute a factor 1/p, a valuation unit.

We use the following uniform boundary observation throughout. Fix a common valued subfield K of C, with real-valued nonarchimedean additive valuation v, v(2)=1, v(0)=+infinity. If all selected target test values belong to K and are bounded below in valuation by a fixed A, expand the fixed boundary mean into a real-linear combination sum beta_l eta_l of at most s^2 support densities per auxiliary node. Transport of eta_l gives actual target support states. The no-event term R_i therefore equals sum beta_l z_li with z_li in K, v(z_li)>=floor(k_i/3)+A, k_i the skipped-event count from the boundary. All sums are finite. Whenever R_i belongs to K (as the difference of the mean and known K-valued recent-return terms), project the finite-dimensional K-span of 1 and beta_l onto K, fixing K. Then v(R_i)>=floor(k_i/3)+A+C_B -> +infinity, with C_B independent of the target test and event. This works entrywise for matrix-valued or complex-valued real-linear tests. No 2-adic convergence of the actual real probability series is used.

## 2. Phase spread at least two, with the collapsed phase away from either extreme

At each selected F sector choose a reference phase z_i^0 in its forward support, and suppose every ratio u=z/z_i^0 belongs to K. Write

    a_i = inf v(u), b_i = sup v(u), D_i = b_i-a_i.

Suppose the widths D_i are uniformly finite. Because 1 is a ratio, a_i<=0<=b_i, so both u and 1/u have valuation uniformly bounded below. The two real-linear complex-valued tests on density matrices

    h_+(rho) = 2 tr(rho_10)/z_i^0,
    h_-(rho) = 2 z_i^0 tr(rho_01)

take values u and 1/u on rho_z, and both means are zero. Here the subscripts denote r-square off-diagonal blocks. Thus all full-rank returns contribute zero and all collapsed returns have K-valued constant tests. The no-event remainder belongs to K and has valuation tending uniformly to infinity by §1.

Let u_* be the unique all-minority return's collapsed phase ratio. Its coefficient is a valuation unit. All other return terms for h_+ have valuation >=1+a_i; for h_- they have valuation >=1-b_i. Eventually the respective boundary remainders also satisfy these inequalities. In the zero-sum identity the all-minority term cannot have strictly smaller valuation than all other terms. Applying this independently to u_* and 1/u_* gives

    a_i + 1 <= v(u_*) <= b_i - 1.                         (1)

Consequently D_i>=2 at every sufficiently remote selected event. In particular no infinite sequence of rich product sectors can have all widths <2, even if they approach 2 without a uniform strict gap. The conclusion holds one-sided in the forward direction. If a rank-r incoming restriction is prescribed at every event, its range is exactly the collapsed plane, so (1) bounds its phase too. Reverse all directions for B sectors.

This is independent of the actual atomic masses and allows infinite support. In a stationary law every *measurable* positive-intensity class with these field/coordinate hypotheses recurs; selecting only events violating the bound gives a contradiction. We do not assert measurability for arbitrary uncountable choices of fields or gauges.

There is also a gauge-invariant necessary overlap size. For distinct product planes,

    tr(P_z P_w)/r = (2 + z/w + w/z)/4.

If v(z/w) is nonzero, the numerator has a unique smallest-valuation term, so this overlap has valuation -2-|v(z/w)|. Equation (1) therefore requires, for every epsilon>0, some pair at sufficiently remote events with overlap valuation < -4+epsilon (<=-4 if extrema attained). In particular all phases being units at a fixed valuation is excluded. No assumption v(conjugate x)=v(x) is needed; if the field is conjugation invariant and the valuation is conjugation invariant, the phase ratios are automatically units and cannot recur.

The width threshold is not a vacuous condition on local tight geometry. The three phases 1,(-3+i sqrt(7))/4,(-3-i sqrt(7))/4 have tight weights 3/7,2/7,2/7. The two nonreal phases are roots of x^2+(3/2)x+1=0: their product is a unit, sum has valuation -1, so their valuations are -1 and +1 in either order. The width is exactly 2, and the phase 1 is interior as (1) permits. They give a local rich product family for every r with e.g. a balanced graded partner. This is not a circuit realization.

Conditional refinement: if, after grouping the paths having the same collapsed phase u_*, every other collapsed-phase path contains at least h>=1 majority letters, the grouped coefficient of u_* remains a valuation unit (all other paths in its group have at least one majority letter). Repeating the argument yields a_i+h<=v(u_*)<=b_i-h. No claim is made that arbitrary h can be imposed by the schedule.

## 3. Graded involutions and a coordinate-free overlap obstruction

For the backward support at each F sector, recover W by the real-linear test

    W = r (sigma_00 - sigma_11).

Choose any invertible multiplicity similarity S_i, and use S_i W S_i^(-1) as the matrix-valued test. Its mean is zero, all unitary adjoint returns contribute zero, and rank-r adjoint returns yield a single involution in these coordinates. Suppose the entries of all transformed W belong to K with a common lower valuation bound A. By the same boundary argument every entry of the all-minority collapsed W_* has valuation >=1+A at sufficiently remote events in the backward direction. If A>-1, all entries have strictly positive valuation, impossible since W_*^2=I. Even if A=-1 but *each* entry of each W has valuation strictly greater than -1, the finite sum of other terms is strictly positive in valuation, giving the same contradiction. Thus such an infinite selected sequence is impossible. In arbitrary coordinates with finite uniform lower bound, a necessary inequality for the collapsed involution is

    min_ab v((W_*)_ab) >= 1 + inf_(W,ab) v(W_ab).

This statement makes no conjugation assumption and permits nonunitary similarities.

For multiplicity r=2, a sufficient coordinate-free criterion for the excluded class is:

    W has entries in K in some multiplicity coordinates, and
    v(tr(W W'))>=0 for every pair of graded involutions.     (2)

The criterion applies locally even if the entry bounds in the given coordinates are not uniform between events. Here is a proof valid even for nondiscrete value groups. A Hermitian involution in dimension two is either +I, -I, or traceless. The scalars do not matter. For traceless 2-square matrices the polarized Cayley-Hamilton identity is

    UV+VU=tr(UV)I.

Let V be the K-span of the traceless family, and choose a basis E_1,...,E_d from its members; d<=3. Independence over K agrees with independence over C since entries belong to K. The trace Gram matrix G=(tr(E_i E_j)) is nonsingular: the basis matrices in the original orthonormal coordinates are Hermitian, so their real Gram is positive definite, and trace is unchanged by similarities. For any family member, its coordinates in this basis are G^(-1) times its pair-trace vector. Hypothesis (2) implies these coordinates have a common lower valuation bound, possibly depending on the sector. Let O={v>=0}, and let L be the O-span of all traceless members. Its coordinates and its matrix entries are bounded below in valuation, and it spans V.

For any delta>0 take a basis F_1,...,F_d from L with coordinate determinant valuation within delta of the infimum of all nonzero such determinants. The infimum is finite by boundedness and existence of E. Cramer's rule then gives every coordinate of every element of L in the F-basis valuation >=-delta. Each F_j^2 and every anticommutator F_j F_k+F_k F_j is a scalar matrix with scalar in O: expand the finite O-linear combinations of W, using W^2=I and (2). Every word in the F's therefore reduces to an O-linear combination of ordered monomials in distinct F_j, by swapping inverted pairs and eliminating squares. This uses no division, and the monomial lengths are at most d.

For a word of length n in the original involutions choose delta=1/n (discard scalar factors). Expand in the F-basis; all coefficients have valuation >=-1 before reduction and retain this bound after reduction. Every F_j has matrix-entry valuations >=B for a fixed local B independent of delta because F_j belongs to L. Thus each ordered monomial has entry valuations >=min(0,dB). All original words, of arbitrary length, have a uniform local lower bound -1+min(0,dB).

Take the O-module L' in K^2 generated by all columns of all original words, including the identity. It spans K^2, is bounded below, and is stable under every W. Choose two vectors in L' whose coordinate determinant valuation is within epsilon of the infimum. By Cramer's rule, each W in this basis has entries with valuation >=-epsilon, since it maps the basis vectors into L'. For each sector use epsilon=1/2. This supplies a *uniform* similarity-bound A=-1/2 as required by the graded obstruction above. The proof covers infinite families and does not require the valuation ring to be a DVR.

In particular no bi-infinite (or backward-unbounded) sequence of rank-two F sectors can obey (2) at every selected event with the same K and v. For their graded support projections Q_W=(I+J tensor W)/2,

    tr(Q_W Q_W') = r/2 + tr(W W')/2 = 1 + tr(W W')/2  (r=2).

Condition (2) is equivalent to all graded-side projector overlaps having valuation >=-1. Thus the surviving arithmetic rank-two product sectors must evade that pairwise bound as well as (1). For specified measurable recurrence classes we may mark only violating or only satisfying events as appropriate; no unproved field-coordinate measurability assertion is needed. The Clifford reduction works in higher multiplicity for a family of involutions whose pairwise anticommutators are scalar and integral, with nonsingular trace Gram on its span, but such a relation is automatic only for traceless multiplicity-two matrices.

## 4. General central-orbit parity at rank-half collapse

There is a separate, field-free refinement of A139's local algebra classification. In minority dimension 2r with flat rank r, write X=2P-I and Y=2Q-I for the two support families of Hermitian involutions. Strong cross-compression gives XY=-YX. Let A be the unital complex C*-algebra generated by the forward X family. Conjugation by a fixed Y induces an involutive automorphism alpha of A taking each X to -X, and all Y implement the same automorphism. Decompose A into factors M_k(C) with multiplicity l. The central orbits of alpha have size one or two, and paired factors have equal k,l.

On an invariant factor choose a Hermitian unitary J implementing alpha on M_k (an inner implementer squares to a scalar; adjust its phase). Since J anticommutes with the invertible restriction of each X, its two eigenspaces have equal dimension k/2, in particular k even. Each backward Y restricts to J tensor W for an l-square Hermitian involution W. On a paired orbit choose identifications so the forward X restricts to U and -U on the two factors, with U a k-square Hermitian involution repeated l times.

Assume now that the chosen event schedule has all-minority first returns of rank r, so both orientations collapse to one state. This holds automatically for F-to-F singular returns, or more generally if a finite all-minority rank-r word can be prescribed in every gap (a genuinely extra hypothesis; attainment by arbitrary words does not establish it). Apply [A139's collapse lemma](../results/rank-half-dark-agent139.md#3-finite-cut-arithmetic-now-for-flat-rank-r) to finite integer-alphabet tests. Recall the proof: all-minority terms have integral test value; other return coefficients are divisible by 2^m(k), m(k)=max(1,floor((k-1)/3))>=ceil(k/6); boundary terms lie in 2^e_i M_B with e_i=floor((i-1)/6) and fixed finitely generated Z_(2)-module M_B by finite boundary basis. Simultaneous induction over all tests in the same integer alphabet gives means in Z_(2)+2^e_i M_B and congruence to the all-minority collapsed test mod 2Z_(2)+2^e_i M_B. Rational means eventually lie in Z_(2) and obey the congruence, by rational retraction of M_B. This applies in either direction.

On an invariant orbit use the backward test

    h(sigma)=(2r/k) tr((Q_(J+) tensor I_l) sigma),

zero on other central orbits. It equals dim W_+ in {0,...,l}, and its tight mean is l/2. Consequently a recurrent class with odd invariant multiplicity l cannot occur when the scheduled all-minority returns collapse to rank r. For an even l, the collapsed dim W_+ must agree with l/2 modulo two at sufficiently remote events.

On a paired orbit use the forward test

    h(rho)=(r/l) tr(Q_first rho),

equal to dim U_+ in {0,...,k}, with mean k/2. Thus odd k is excluded and for even k the analogous parity holds. The tests can be different at each event; their values stay in {0,...,2r}. For a forbidden recurrent class mark the offending type and orientation, use one boundary in the appropriate direction, and derive the eventual contradiction.

In particular if rank-half r is odd, at least one orbit is forbidden: otherwise every invariant orbit dimension k*l and every paired dimension 2*k*l would be divisible by 4, while their sum 2r is not. Hence a stationary rank-half circuit with odd r and arbitrarily recurrent all-minority rank-r words is impossible, irrespective of the local product type, provided the event classes are chosen measurably. The deterministic exclusion requires an offending orientation unbounded in its transport direction; the stationary recurrence assertion supplies this condition. For the stationary assertion measurability may be ensured by using the finite list of orbit dimensions and orthogonal coordinates as in A139's local classification, or stated explicitly as a hypothesis. The condition about all-minority rank attainment remains essential.

## 5. Status

These results narrow the rich-product lane beyond the earlier trace parity and return rigidity. They are conditional on arithmetic or structural hypotheses, not a proof of nonexistence of all rich product or all dimension-12 circuits. The exact local triangle shows one should not try to deduce v-spread <2 merely from tightness. The remaining task is to exploit simultaneous forward/backward transport to exclude wild valuation spreads and graded pair overlaps, or to force a rank-minimum all-minority return from the general geometry. [RichProduct143.lean](../sims/RichProduct143.lean) contains scalar supporting declarations, not formal proofs of matrix/valuation or recurrence arguments. Independent mathematical review and scoped external priority remain open.


**Strict scalar replay:** [Actions run 49429625199](https://github.com/FlareZ123/sniper/actions/runs/49429625199), exact CI head 59c81dadaccf42e7a883a90eac70919b26a7ee6e, source blobs MixedFlat143.lean b361fe1907b7bb8615a00cac4dd3973e874664c8 and RichProduct143.lean 55e700b3c995cfca50d350aa59f5eb8c354bad1a. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, trust=0, error=hasSorry and warningAsError=true; all four mixed and eight rich scalar declarations passed with only propext, Classical.choice, Quot.sound. Artifact 16829030592 (SHA256 e4d92aec0bba9684031cf093722c2e076dada63d7fd22f8a21fbae6f254335fc). This is not a full formalization or independent mathematical review.
