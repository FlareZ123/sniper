# Multiple unit anchors: individual Fourier rigidity and residue-group saturation

Agent 39, 2026-12-13, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). New analytic necessary conditions for arbitrary odd primary count and positive exponents; independent reconstruction and literature priority pending.

## 1. Multi-anchor Fourier digit lemma

Let the cyclic group split as G_A x H, where A is a nonempty collection of distinct odd primary factors and H is the complementary product. Let B:G_A x H -> {0,...,M} be an integer digit function. Suppose its Fourier transform is integer-valued on the **entire A-unit slab**, i.e. every A-coordinate is a unit and the H-coordinate is unrestricted.

For one fixed primitive character u on G_A, define the partial transform

    f(y)=sum_{x in G_A} B(x,y) chi_u(x).

Its H-transform is integral by hypothesis. All Galois automorphisms varying the A-unit coordinates and fixing the H roots preserve these integer values; by H-Fourier uniqueness f is independent of u. Average over all A-primitive characters. On a primary factor the average is 1 at zero displacement, -1/(p-1) at a nonzero order-p displacement, and zero otherwise. The product average expresses f(y) as the alternating sum of 2^|A| averages of digits in [0,M], half positive and half negative. It is rational and an algebraic integer (its original definition), hence integral, and

    |f(y)| <= 2^(|A|-1) M.

Let q be a complementary primary, and let S be a nonempty subset of A such that, for every p in S, the integer transform on the entire A-unit slab is invariant modulo p when the q-coordinate varies with other coordinates fixed. Choose for each p an integer function c_p of the complementary coordinates other than q, giving this residue. Fourier inversion in H at any y with nonzero q-coordinate shows

    (|H|/p) f(y) = sum_v ((hat B(u,v)-c_p(v_rest))/p) conj(chi_v(y)).

The right side is an algebraic integer, the left rational, so p divides f(y) because p is coprime to |H|. All p in S divide f(y); if their product exceeds 2^(|A|-1) M, then f(y)=0 at every such y. Thus hat B on the entire A-unit slab is actually independent of the q-coordinate.

This is a genuine multi-anchor extension of [A42's partial rigidity](two-coatom-agent42.md). It requires integer-valued Fourier coefficients on the entire restricted slab, NOT merely at a selected pair of endpoints. No assumptions on spatial radiality are needed. For two anchors and binary B, the bound is 2, so any one odd anchor modulus suffices.

## 2. Two dominating unit anchors forbid scalar-primitive first support

Use the usual rational-first, primitive-absent, no-equitable-grid full-Q setting. Suppose W2(U) is scalar full at the primitive orbit. Then d<=4 by the two-primitive product, so in the d>=4 residual d=4 and U has labels (eta,eta).

Let p,r be distinct primary factors such that every nonprincipal residue partition is refined by at least one of their partitions (p and r included). Then **no first orbit has both p and r unit**, even a pure first line on only one sheet.

Proof. On the full two-anchor unit slab, any remaining coordinate q can be filled to a unit while preserving actual trace, by A42's single-anchor partial ternary rigidity applied on the dominating anchor's whole unit slab. Therefore every block on the two-anchor slab has trace 2 eta, the primitive trace. If a first block occurs there, its pair must be (theta,lambda_h) with h=3 or4 and theta+lambda_h=2 eta: the pair (theta,theta) or (theta,eta) has a different trace. A unit-containing mixed first line upgrades at grade two, so this first block is pure diagonal. There is only one possible h by distinctness of the labels. Every pair of labels with trace 2 eta must be (theta,lambda_h) or (eta,eta): a trace pairs any label with at most one complementary label, and the remaining fourth label cannot pair with any of the used three or itself. All blocks on the slab are therefore diagonal, because a (theta,lambda_h) block with units cannot be mixed, and (eta,eta) is scalar.

Each individual binary within-layer indicator now has an integer transform throughout this two-anchor unit slab. Ordered diagonal residue transport across a q-fiber, and coarsening by p or r, gives invariance modulo the dominating anchor. Section 1 with M=1 and two anchors forces exact individual invariance along q. Fill every remaining coordinate to a unit; both individual diagonal entries become eta. This contradicts the purported pure first block. QED.

In particular if the nonprincipal residue partitions have exactly two distinct maximal elements in the coarsening order, then all first masks (on either sheet) omit all primaries of at least one of these two maximal types. A covering two-word on a sheet must have one factor unit on every prime of the first maximal type, and the other unit on every prime of the second. They cannot use a unit of both types in a single factor. Lower-type primaries need not fall into the same unit-mask grouping. This is a new necessary restriction, not a complete scalar exclusion by itself.

## 3. Lift mixed covering first orbits along dominated first-supported axes

Suppose W2(U) is a genuinely mixed line, so its pair is (eta,xi) and it fills at grade 3. Choose actual first orbits A,B with unit masks covering all primary factors. Both are mixed M1, since any pure first factor would give pure W2 at U, and a unit first mixed line upgrades by 2.

Let q be a unit anchor of A, let p not be unit in A, and suppose q's partition coarsens p's. If the true p-unit axis contains a first vector (on at least one sheet), A can be replaced by an M1 first orbit A' having p unit and all other coordinates unchanged. Indeed pick a lift whose difference from A is a p-unit axis element. The actual trace is unchanged by partial unit-slab rigidity, namely theta+eta. Multiply a mixed first vector from A by a first vector on this axis; the product is nonzero on at least one sheet and in W2(A'). Therefore its pair contains a label of grade <=2, and the trace identity forces the other label to be the remaining one of 1,2. A' and B still cover every primary. A pure first vector at A' would give pure W2(U) by multiplication with B. Hence A' is M1.

Thus in a mixed primitive W2 example whose true unit axes are all first-supported, any selected mixed cover can be saturated along coordinates dominated by its unit anchors. If there are exactly two maximal residue partition types P,Q, no mixed first orbit can have a unit anchor of both types: trace transport would reach U, whose trace eta+xi differs from theta+eta. A covering pair A,B must respectively contain every P-type and every Q-type primary as units. Apply the lift lemma until A contains every coordinate dominated by P and B every coordinate dominated by Q. Partition the primaries into two groups dominated by their respective maximal representatives (assign common refinements arbitrarily). The actual extended mixed first witnesses are unit on the whole respective groups. [A42's two-group theorem](scalar-coatom-residue-groups-agent42.md) contradicts no-grid and d>=4.

The same mixed-lift argument works for scalar primitive W2 when **no nonzero pure first vectors exist**, because then any first pair (1,2) must be mixed. It yields the same two-maximal-type exclusion under first-supported true unit axes in that branch. No claim is made in the pure-first scalar branch or when an omitted axis is first-absent.

## Status

These lemmas require no prime-count or exponent bounds; they supply new support restrictions for the higher-primary residual. [Lean discrete companion](../sims/AnchorRigidity39.lean) checks the two-anchor binary bound, bounded multiple zero, resulting binary rigidity, and two trace cancellation identities, strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, five named declarations PASS using standard axioms only. Fourier/Galois and graph bridges are handwritten. No original-conjecture count.
