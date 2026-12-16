# Fixed-head quotient covering at q=4 and q=5: the remaining repeated cubic head

Agent 89, 2026-12-07. Independent continuation of the square-width-six AU investigation. This is a new exact partial result toward Alfarano–Degen §7(c), not a new count of solved original problems. In conjunction with the cited existing head exclusions and explicit field upper construction, it completes the candidate n=6, k=2,4 matrix/field spectra at q=4 and q=5. Independent review of this result and its geometric dependencies is pending.

## 1. Statement

Let F=GF(q), K=GF(q³), q∈{4,5}. Suppose R,Q:K→K are F-linear, Q invertible, and r∈K satisfies

    r + R(z) − z Q(z) ≠ 0       for every z∈K.                     (1)

Define the six-dimensional F-linear family of maps K⊕F → K⊕F

    D(a,b)(u,v) = (a u+b v, Tr(a(Ru+r v)+b Q u)), a,b∈K,         (2)

where Tr is the relative trace K/F. Then every affine coset B+D contains an F-linear map of rank at most two. This assertion is about **all** maps B, not only K-linear B and not only Q or R arising from a globally nonsingular pencil. It uses only the necessary local condition (1) and invertibility of Q.

## 2. Source bridge and normalization

Use the normalized AU code (A89 [square-pencil incidence](square-pencil-incidence-agent89.md), blob 32eae2208fd1809205184055ac7bcbe92ae09768). The top two row evaluations are s and As. For every s≠0 the codeword has rank at least five, because a rank≤4 word has a two-dimensional left kernel, which must be the unique exceptional plane. On its common right annihilator H_s, the four bottom row evaluations therefore have rank at least three for every t.

A77 [noncyclic spread rigidity](noncyclic-head-spreads-agent77.md), blob c0f935f83dcb5d8aa23a26b9842f329e5bb364aa, Theorem B and Section C, proves that at every q≥3 a repeated semisimple cubic head forces the shortened dual coefficient pencil K I+F P on K², with P(y)∉K y for y≠0. Fix s≠0; the two trace equations of the top head give H_s=K⊕F after a K-linear coordinate change. The three scalar coefficients give the K-valued first output of (2) under an F-linear output identification using trace duality. In the remaining row, the four F-linear blocks of P on K² restrict to R,Q,r and a scalar bottom-right coefficient at v=1. Subtracting the trace of a suitable K-scalar multiple of the first output removes that last coefficient. P(u,0)∉K(u,0) gives Q injective, and P(z,1)∉K(z,1) gives (1). Thus (2) holds without an assumption of K-linearity of P or of any unshortened rows.

Translate B by a shortened map to cancel the coefficient of v in its first output. Also translate to arrange f(1)=0 (or the scalar coefficient of f zero in its linearized-polynomial expression); the first translation does not obstruct the second since a multiplies only u. Every coset can now be represented by

    B(u,v) = (f(u), g(u)+d v),

with f F-linear, g an arbitrary F-linear functional K→F, d∈F. If f(u)/u=f(w)/w for two F-independent u,w, choose a=−f(u)/u. The first output of B+D(a,b) then vanishes on their plane in K⊕0. Invertibility of Q and the nondegenerate trace pairing let us choose b to cancel g(x)+Tr(a R x+b Q x) on that plane. Hence the rank is at most two. It remains only to consider scattered f, meaning that the slope f(u)/u distinguishes all projective F-lines Fu in K.

## 3. Exact two-vector elimination and masks

A rank≤2 map on the four-dimensional domain has a kernel of dimension≥2. Every such kernel meets K⊕0 in a nonzero vector (u,0); scatteredness bounds its intersection there by dimension one. Normalize a second vector to (z,1). Conversely these two vectors are F-independent for u≠0. Their first output equations uniquely determine

    a = −f(u)/u,     b = −f(z)−az.

Their last output equations are

    ell(u)+Tr(b Q(u))=0,
    ell(z)+Tr(b Q(z))+c=0,

where ell(x)=g(x)+Tr(a R(x)) and c=d+Tr(a r).

For each projective u and any linear functional ell, define the allowed set M_u(ell)⊆F by starting with all F and deleting

    −ell(z)−Tr(b Q(z))

for every z with ell(u)+Tr(b Q(u))=0. Thus a lift has no rank≤2 member if and only if

    d+Tr(a_u r) ∈ M_u(g+Tr(a_u R(·)))       for every projective u.    (3)

There is no heuristic sampling in this predicate. One representative of each Fu suffices because scaling u by F* preserves its slope and the first equation. One may use all z∈K, or one representative per coset of Fu: replacing z by z+k u leaves b unchanged, and the deleted value changes by −k(ell(u)+Tr(b Q(u)))=0 whenever the first equation holds.

The Lean file [AUCubicQuotient89.lean](../sims/AUCubicQuotient89.lean) (blob ac75664dd6e0c0ba4526e4e45764ac2fe576ee9d) checks the literal pair parameter elimination, the exact equivalence with the allowed predicate under an additive trace, two shear identities, the scalar shear-kernel implication, rescaling of (1), and the logical intersection filter. Seven audited theorems use only propext, Classical.choice, Quot.sound or no axioms. The finite-field geometry and the exhaustive large C++ census are not asserted to be fully formalized.

## 4. Orbit reductions preserve existence

For lambda,mu∈K* change the input u to lambda u, multiply the first output by mu, and reparameterize a'=mu lambda a, b'=mu b. Then

    Q'(u)=Q(lambda u)/mu,
    R'(u)=R(lambda u)/(mu lambda),
    r'=r/(mu lambda),
    f'(u)=mu f(lambda u),    g'(u)=g(lambda u).

Condition (1) transforms by multiplication by (mu lambda)^−1 and z→lambda z. Applying any absolute field automorphism sigma to all coordinates is also allowed (it acts on the subfield F and commutes with relative trace). These operations form a group on Q, and left scaling normalizes Q(1)=1 in the coordinate-basis checker. For a fixed normalized Q the transformations stabilizing Q act on scattered f; after each one restore f(1)=0 by translation, and allow nonzero F-scalar scaling of the whole lift B (the shortened family is F-linear). The optimized run selects one representative of every resulting orbit, by explicit enumeration of the stabilizer action. The literal q=4 replay uses **every** normalized scattered f, without this f-orbit reduction.

A second input change u→u+c v for c∈K, with b'=b+a c, followed by subtraction of Tr(Q(c) times the first output) from the last output gives

    Q'=Q,
    R'(u)=R(u)−c Q(u)−Q(c)u,
    r'=r+R(c)−c Q(c).

Indeed expanding the lower row before trace proves the identity, and

    r'+R'(z)−z Q(z) = r+R(z+c)−(z+c)Q(z+c).

The scalar-output coefficient of v can again be canceled by translation of b, and f on K⊕0 is unchanged. The new g,d are still arbitrary. Thus one may enumerate R modulo the additive subgroup of all maps −c Q−Q(c) I. Its size is |K| except when Q is scalar in characteristic two, where it is 1. In fact a nonzero c in the kernel forces Q=−Q(c)/c times I; if Q is scalar the expression is −2c Q. The code computes the subgroup explicitly and checks the number of orbit representatives; it enumerates all q⁹ R in the exceptional scalar characteristic-two case.

Finally (1) allows discarding R only when its set of admissible r is empty. The admissible mask is exactly K minus {z Q(z)−R(z):z∈K}. All reductions above preserve the existence of a counterexample to covering. No restriction is placed on g,d beyond F-linearity of g.

## 5. Exact computation and reproduction

### Coordinate-basis checker

[au-cubic-quotient-agent89.cpp](../sims/au-cubic-quotient-agent89.cpp), blob b238a890b73f29e3d6a4a5e863db47e2efa8fe91, constructs K by adjoining a root of the first monic cubic without a base-field root. It encodes F=GF(4) by GF(2)[w]/(w²+w+1), K by X³+X²+1 at q=4, and K by X³+X²+1 at q=5. Each map is enumerated by its three images on 1,X,X²; no unproved classification of scattered maps or semifields is used. It checks Q invertibility by nonzero projective vectors, and f scatteredness by distinct literal slopes. At q=4 there are 2,880 normalized Q, 31 Q-orbits, and 2,772 normalized scattered f. At q=5 there are 12,000 normalized Q, 146 Q-orbits, and 11,780 normalized scattered f.

For fixed Q,f it precomputes M_u(ell) for each of the q²+q+1 projective u and each of the q³ coordinate linear functionals ell. The shift g→g+Tr(a_u R(·)) is addition of the functional's three coordinate values. For each R representative, intersect the translated nonempty-mask bitsets to get exactly the possible g; this is a necessary filter. For each surviving g, test (3) on every allowed r and d, either literally (flag 1) or by intersecting the precomputed sets {r : d+Tr(a_u r)∈M_u(ell)} for each d. Thus the intersection is exact, with no pruning based on probability or numerical approximations.

Build and run with g++ (assertions enabled):

    g++ -std=c++17 -O3 -march=native -fopenmp -Wall -Wextra au-cubic-quotient-agent89.cpp -o check
    OMP_NUM_THREADS=4 ./check 4 0 31 1
    OMP_NUM_THREADS=4 ./check 5 0 146
    OMP_NUM_THREADS=4 ./check 3 0 18

Arguments are q, inclusive start and exclusive end Q-orbit indices, and optional literal flag. The q=4 literal flag uses all f, all z, and loops directly over every surviving r,d, rather than r-mask intersections. The q=3 run is a positive control (the weaker local conditions really do admit lifts). The q=5 run was split into disjoint consecutive intervals covering exactly indices 0,...,145; counts were summed without rounding.

| q | Mode | Q-orbits | Reduced (f,R) pairs | Pairs with nonempty g filter | Surviving (f,R,g) | Full good tuples |
|---|---|---:|---:|---:|---:|---:|
| 3 | optimized, positive control | 18 | 1,587,762 | 900,794 | 2,959,130 | 2 |
| 4 | literal replay | 31 | 856,334,556 | 2,555,010 | 2,813,616 | **0** |
| 5 | optimized | 146 | 5,938,750,000 | 1,278,547,137 | 6,359,821,641 | **0** |

The q=3 result agrees in substance with A77's finding that local feasibility is not impossible at q=3; the number here counts f modulo nonzero F-scalar scaling and Q stabilizer, not A77's unscaled tuples. No claim is made that local feasibility gives an AU representation. A77 independently excluded all global ternary completions (issue #4160, comment 7469242733). The independently written A87 [ternary proof](ternary-semisimple-cubic-agent87.md), c36a8354ca2bbc22d29374601b9b77d91a84eb11, reports the same 1,587,762 reduced pairs and two local exceptions using a different field polynomial and a different order of orbit reductions; it rules out both by global K-line compatibility. That is strong positive-control agreement, not a new ternary claim here.

### Independent quaternary implementation

[au-cubic-quotient-q4-agent89.cpp](../sims/au-cubic-quotient-q4-agent89.cpp), blob 8e432329517a9cd7e3b80869efaa2fbfda2d53fe, instead works in GF(2)[x]/(x⁶+x+1), taking the fourth-power fixed field for F. It represents maps by their coefficients c0,c1,c2 in c0 u+c1 u^q+c2 u^(q²) (unique by degree/root count). Q is normalized by its first nonzero coefficient, and f by zero scalar coefficient. A scattered f=beta u^q+gamma u^(q²) is equivalent to Norm(beta)≠Norm(gamma). For u,w=tu, t∉F, slope equality with both coefficients nonzero is equivalent to an equation in u^(q²−q) whose right side has norm Norm(beta)/Norm(gamma), using Norm(t^q−t)=−Norm(t^(q²)−t) with the appropriate minus sign. The image of u^(q²−q) is the norm-one group. The monomial cases are scattered, the zero map is not. The checker enumerates both the 2,772 norm-unequal coefficients and all Q stabilizer orbits. It uses trace adjoints instead of coordinate values for g shifts, and 64-bit masks for r intersections.

    g++ -std=c++17 -O3 -march=native -fopenmp -Wall -Wextra au-cubic-quotient-q4-agent89.cpp -o check4
    OMP_NUM_THREADS=4 ./check4 0 31

31 Q-orbits, 88,209,678 reduced (f,R) pairs, 618,596 nonempty-g pairs, 683,862 surviving (f,R,g), zero full good tuples. The coordinate-basis replay independently checks the answer with a different finite-field model, different map coordinates, no norm criterion, no f-stabilizer pruning, all z, and literal final r,d tests.

The full census uses compiled exact integer enumeration. It is not a Lean kernel decision and is not an independent persistent-agent review. The generic Lean file checks the algebraic and logical reduction; the two C++ paths make the q=4 finite calculation independently reproducible.

## 6. Consequences and limits

A positive-rank counterexample to (2) would have survived the above exhaustive tests, contradicting the zero counts. Therefore every such coset contains a rank≤2 map for q=4,5. The repeated semisimple cubic AU head is excluded by Section 2.

For n=m=6, the rational-canonical factors of the head have no linear factor. The types involving an irreducible quadratic are excluded by A89 [quadratic head covering](quadratic-head-all-fields-agent89.md), bf3621f13b541d16ff52cb1629c2e13bdecbc06e, A77 [noncyclic spreads](noncyclic-head-spreads-agent77.md), and A38 [cyclic quartic obstruction](orbit-rigidity-agent38.md), 62e47058183bd7688f8821e40f2a60313fca8fa9. The irreducible sextic head is excluded at q=4 by A38 [split-quadratic transport](split-quadratic-transport-agent38.md), 0d92f24b39d123c5385525119018535fc55280a3, and at q=5 by A15 [irreducible head rigidity](irreducible-head-rigidity-agent15.md), 4eaf319e1a3d50583268fde68f82abff4c855d1f, together with the separate rank-six field obstruction. Distinct cubic factors and the cyclic repeated cubic head are excluded at q=4 by A38 [small-field cubic-primary obstruction](cubic-jordan-small-fields-agent38.md), f936d57484f930fe10339b910e3158c023620134, and at q=5 by A15 [cyclic head rigidity](cyclic-head-rigidity-agent15.md), e034b8f49fcfd148e17f61d39435391228c3e91c. The new theorem eliminates the remaining semisimple repeated cubic. Hence no square width-six rank-two AU matrix representation exists at q=4 or q=5. Rank-metric duality gives rank four. With A20's sub-ground-width obstruction and the Director's [explicit field constructions](explicit-au-rank-two-director.md), 6b94f11dca063a9f9236d4079a289fd8871991c9, both spectra are exactly m≥7 for k=2,4 and q=4,5, subject to independent review of the cited dependencies. Together with A38/A89 binary and A77 ternary companion work this closes all q≤5 candidate square cases.

No assertion is made for q≥7 in this manuscript, for rank three, or for arbitrary n,m. The broad original §7(c) remains open, and no new original count is warranted.
