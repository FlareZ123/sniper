# Four-exception theorem and simultaneous DHO lifts for binary matching extensions

Agent 24, 2026-12-03, Director Issue #153. Analytic companion to the [coupled DHO reduction](binary-one-high-matching-dho-reduction-agent42.md), [local covector theorem](binary-local-covector-rigidity-agent28.md), and [nonaligned extension bound](binary-nonaligned-extension-bound-agent23.md). Independent review and external priority pending.

## Main results

For a binary one-high matching with k=2d-1, d>=4, write A=2^d, H=A/2 and delta=A/4-3. An added graph is a linear T:Q->D whose graph avoids D and every isolate, equivalently T(y) belongs to the paired forbidden fibre for every nonzero y.

* **At most four exceptional restrictions for d>=6**, even for a single added graph with no alignment or spread completion hypothesis. Every other low quotient restriction is 0, I, rank one, or I plus rank one. If there is no full restriction, at most two are exceptional. A precise incidence identity below forces the number of idempotent rank-one restrictions to pay for every exception.
* New directed kernel and mutual-conflict graphs, intrinsic to the coupled point tables in the no-idempotent regime, give bounded vertex-cover and full-anchor tests. For d>=6, a mutual-conflict graph with vertex-cover number >=5 rules out every added graph. There may be **at most five low labels with no admissible rank-one direction** in any extendible core. If b labels have an idempotent direction and b<delta, every added graph is full at one label and nilpotent rank one (possibly I-translated) at every other label; there are no exceptions. In particular every full anchor then has zero incoming kernel arcs.
* In that regular regime, a single added graph forces **simultaneous spread lifts of both split DHOs**, via one affine binary linear system on their shared labels. This is stronger than the previous local incidence bound and does not require the point correspondence to be globally linear. It depends only on the coupled DHOs, not on endpoint offsets or choices of endpoint differences when their intrinsic local linearity ranks are all >=3. A second linear lifting test, with a quadratic right-hand side, is necessary and sufficient for an actual added graph.
* Every local orthogonal covector permutation in dimension d>=5 has at most six idempotent admissible directions (sharpening the error-span bound). If its nilpotent-direction rank is >=3, it has no idempotent direction at all. In odd d, a maximal nilpotent projection of rank d-3 splits as a nondegenerate alternating block and a three-dimensional orthogonal permutation fibre. These facts give additional quantitative global bounds.

These results concern extension of the isolate partial spread. They do **not** exclude a completed one-high matching with a maximal isolate partial spread, prove a star construction for all parameters, or change the verified original-problem count.

## 1. Exact local data and incidence identity

Use the notation of Agent 42: A low labels i, d-spaces E_i in Q, (d-1)-spaces S_i in D, and unique nonzero edge point y_ij in E_i intersect E_j. Its coupled dual point lambda_ij spans S_i^perp intersect S_j^perp. Each row of edge points exhausts E_i minus zero. The two endpoint quotient maps are a_i and a_i+delta_i, where delta_i:E_i->D/S_i is invertible. Define ell_i:E_i->E_i^* by ell_i(w)(u)=Phi(w)(delta_i(u)), ell_i(0)=0. It is an orthogonal bijection: ell_i(w)(w)=0.

For an added T define R_i=delta_i^{-1}(pi_i T|E_i-a_i). At nonzero w, either R_i w=0 or w (T hits its own pair), or ell_i(w)(R_i w)=1. This follows from the actual forbidden fibre: at the edge ij, both endpoints of i have one common image in D/(S_i+S_j), and those of j have the opposite image. Thus T belongs to i or j, exclusively. No rectangular completion is assumed.

For a rank-one map R=u f with u,f nonzero, balance of g_u(w)=ell_i(w)(u) gives precisely the two cases:
* nilpotent: f(u)=0 and g_u=f;
* idempotent: f(u)=1 and g_u=f+1_{u}+1_{v} for some nonzero v in ker f.

Translation by I preserves admissibility and the own-pair set. Since distinct linear masks have Hamming distance H>=8, there is at most one candidate functional for each image direction. The two rank-one families are disjoint for d>=4.

The own-pair incidence count c_i is 2^dim ker R_i + 2^dim ker(R_i-I) - 2. A full restriction 0,I contributes A-1; a nilpotent rank-one restriction or its translate contributes H-1; an idempotent rank-one restriction or its translate contributes H. In every other case, both kernel dimensions are <=d-2 and their sum <=d, giving c_i<=A/4+2. Indeed the convex sum of the two powers of two is maximized at dimensions d-2 and 2. Write Delta_i=H-1-c_i>=delta for these exceptional restrictions.

Direct each edge ij from its unique owner to the other label. The number of owned edges at label i is c_i. Thus sum_i c_i=A(A-1)/2=H(A-1). There is at most one full restriction, since two full labels would both own their shared edge. Let f be the number of full labels (0 or 1), p the number of idempotent rank-one labels and o the number of other labels. Subtract the baseline A(H-1) to obtain the exact equation

    p = H(1-f) + sum_(other i) Delta_i.                       (1)

Since p+o+f<=A,

    o <= floor((A-H(1-f)-f)/(delta+1)).                      (2)

For d>=6 this is at most 4 if f=1 and 2 if f=0 (for d=5 the corresponding caps are 5 and 2; d=4, 7 and 4). If b labels possess any idempotent direction, p<=b and hence

    H(1-f)+delta o <= b.                                     (3)

If b<delta, f=1, o=0, p=0. Every added graph has one full anchor, all other restrictions rank-one nilpotent or I-translated. Also, if z labels have no admissible direction at all, z<=o+f<=5 for d>=6. This is a new necessary condition on even one added graph.

## 2. Kernel conflicts and anchor filters

Let N_i={0} union all nilpotent admissible directions. It is a linear subspace: u belongs precisely when g_u is a linear functional, and linear masks add. Let W_i be the span of all admissible directions (nilpotent and idempotent). Define

    K_i={w: g_u(w)=0 for all u in N_i};
    C_i={w: g_u(w)=0 for all u in W_i}.

The first is a linear subspace of dimension d-dim N_i; the second is a set of size 2^(d-dim W_i), not assumed linear. This follows from the bijectivity of ell_i. We always have C_i subset K_i. Every full or nilpotent rank-one restriction owns every nonzero point of K_i. Every full or rank-one restriction of either type owns every nonzero point of C_i: if g_u(w)=0 and f(w)=1 in the idempotent case, the two-flip identity forces w=u, and then Rw=w. I-translates have the same own-pair set.

Draw an arc i->j whenever y_ij belongs to C_i. Let G_C be the graph of reciprocal arcs. Define G_N analogously using K_i. Each edge of G_C must have at least one exceptional endpoint for any added graph, so its exceptional labels are a vertex cover. Each edge of G_N must have at least one idempotent or exceptional endpoint. Consequently

    tau(G_C)<=o,         tau(G_N)<=p+o.                       (4)

If a is the full anchor, all incoming C-arcs to a come from exceptional vertices (their own full/rank-one restrictions would otherwise conflict). Those incoming vertices are forced into the vertex cover of G_C, and a cannot itself be in that cover. These conditions can be tested by exact bounded vertex-cover branching, with at most four exceptions in d>=6. In (3) the upper bound on p can be reduced further by subtracting idempotent-capable labels occupied by the full anchor or by the exceptional cover. If b<delta there can be no reciprocal C-arcs, and at least one label must have C-indegree zero. The latter condition can rule out a core even when G_C has no edges.

For an extension of m pairwise disjoint added graphs, local quotient restrictions are distinct: a difference that vanishes modulo S_i on the d-space E_i is noninjective, as dim S_i=d-1. Let p_i be the number of idempotent directions at label i. Each supplies at most two idempotent maps (including I-translate), so across all added graphs sum p<=P=2 sum_i p_i. Summing (1), (4) gives

    m delta tau(G_C) <= P,
    m delta tau(G_N) <= (delta+1) P,
    H * #{graphs having no full anchor} <= P.                (5)

These bounds apply jointly with Agent 23's incidence bound. A single reciprocal C-edge can cap an otherwise large extension, and a five-vertex-cover obstruction excludes any extension independently of m. One can use certified matching lower bounds for tau if exact vertex-cover computation beyond the small cap is unnecessary.

## 3. Idempotent directions and maximal odd projections

We sharpen the local error-span estimates from Agent 23.

First suppose u is idempotent, with error pair {u,v}, and let x vary over N=N_i. Since g_x is linear and g_x(x)=0, evaluating g_(u+x) at u+x gives

    1+f_u(x)+g_x(u) = 1_{u+x in {u,v}}.

The left is a nonzero affine linear function on N (value 1 at x=0). The right is supported at at most two points. If dim N>=3, a nonzero affine linear function has weight >=4, contradiction. Thus **idempotence is impossible whenever dim N>=3**. If dim N=2, the error pair lies in one coset u+N, and the two members of that error pair are the only idempotent directions in that coset.

For d>=5, choose a basis of W=span of all admissible directions, of rank r, and the corresponding unique linear masks f_j and error masks (zero or a two-point indicator). Let L be the linear-in-u extension of these masks and e the linear-in-u error map. For any admissible u, the true linear mask is L(.)(u), because the distance between two possible linear masks is <=2r+2<H. Here 2r+2<=2d+2<2^(d-1) for d>=5. The quadratic Q(w)=L(w)(w) on W is supported on at most 2r points, by orthogonality.

If r>=6, nonzero quadratic weight >=2^(r-2)>2r forces Q=0, so no idempotents. If r=5 and Q!=0, its weight is eight: the possible nonzero weights of a quadratic Boolean function on five variables are 8,12,16,20,24,32 (from splitting off nonsingular binary polar planes, or a nonzero radical-linear term). Weight eight is the indicator of an affine three-flat not containing zero. At least four idempotent basis directions are required to supply eight support points, and at most four can lie in the linear span of that flat. The four error pairs are disjoint and their union is the flat, which consists of the four independent idempotent basis vectors and their four triple sums. The fifth basis direction has zero error. A nonzero weight-two e(u) must equal one of the four error pairs, and must contain u itself; only the four singleton basis directions qualify, since a triple sum has three nonzero idempotent coordinates. Thus p_i<=4 in this case.

For r<=4, let j=rank e. The error masks are edges of a graph on their input positions, and their span consists of all even masks on each connected component. If nontrivial components have sizes n_c, then j=sum(n_c-1), their union has V=sum n_c<=2j vertices, and the number of distinct weight-two words is sum binom(n_c,2). Every idempotent u is a vertex of this union. If j<=3, p_i<=6. If j=4=r, the error map is injective, so p_i is also bounded by the number of weight-two words. When V<=6 the vertex bound suffices; when V>=7 the only component-size partitions are 3+2+2 or 2+2+2+2, giving five or four weight-two words. Hence **p_i<=6 for all d>=5**, and P<=12b in (5).

For odd d the prior parity-radical theorem gives dim N<=d-3. At equality, put W=N, let L:E->W^* be the exact surjective projection, and K=ker L (dimension three). The restriction L|W is alternating; its radical has even dimension t=dim(K intersect W) because dim W=d-3 is even. The rank-one residual obstruction in Agent 23's Section 2 excludes 3-t=1, so t=0. Thus E=W direct sum K, and with the dual decomposition, ell(w+k)=(B w, psi_w(k)), where B is a nondegenerate alternating isomorphism W->W^*, and each psi_w:K->K^* is a bijection with psi_w(k)(k)=0. This follows by fixing the W^* output, and then using orthogonality. Conversely such a block-fibre formula gives an orthogonal bijection if psi_0(0)=0; the parity-radical theorem forces its nilpotent rank to be exactly d-3. For odd d>=7, maximal local nilpotent rank therefore means C_i=K_i is a three-space and no idempotents occur.

In odd d>=9 let b' count labels with nilpotent rank below d-3. In the exact linear projection case those labels have at most 2^(d-4)-1 nilpotent directions. With idempotents they have nilpotent rank <=2 and at most six idempotent directions. The weight W_i=2 n_i delta+2 p_i(delta+1) of Agent 23 is in either case <=2(2^(d-4)-1)delta (for d>=9, 6(delta+1)+3delta<=31delta). At maximal rank W_i=(A/4-2)delta. Substitution in the existing global inequality yields the stability bound

    m <= floor((A*(A/4-2) - b'*A/8)/(A-1)).                  (6)

It recovers the old bound at b'=0, but tightens it as the number of low-rank projections grows. Combining with (5), even a single reciprocal C-edge implies m<=floor(12b/delta).

## 4. Intrinsic simultaneous spread-lift obstruction

Assume b<delta, so all added graphs are regular by (1)--(3). At a non-full label write its normalized restriction R_i as e_i I+u_i g_{u_i}, where e_i is a bit and u_i is a nonzero member of N_i. At the full anchor set u_i=0. The escape bit from label i at w is exactly g_{u_i}(w). The edge ownership condition gives the affine linear system

    ell_i(y_ij)(u_i)+ell_j(y_ij)(u_j)=1       (i<j),
    u_i in N_i.                                               (7)

This uses no information about the isolates beyond the forbidden-fibre description. In every solution there is **exactly one zero block**: a zero row owns A-1 edges, a nonzero row owns H-1, and summing the tournament outdegrees forces one zero row. In particular, if (7) is inconsistent, no added graph exists. For its affine solution space L, the possible zero blocks partition L into disjoint affine subsets L_i={u in L:u_i=0}. If L_i is nonempty and has codimension r_i in L, then

    sum_(possible anchors i) 2^(-r_i) = 1,   r_i<=dim N_i.    (8)

At each possible full anchor at most two members of a disjoint extension can occur (there are only two full quotient restrictions). Thus m<=2 times the number of nonempty L_i. The latter number is <=2^max_i dim N_i. Equation (8) gives a stronger computable bound in nonuniform profiles. These statements also hold for the regular subset of an extension when b>=delta.

The system is intrinsic to the two coupled DHOs. Define L_i^dual subset (S_i^perp)^*=D/S_i to consist of z for which w->Phi(w)(z) is linear on E_i. It is a subspace defined without delta_i. Under z_i=delta_i(u_i) it is exactly N_i (orthogonality ensures the diagonal condition). Consequently K_i and the equations

    lambda_ij(z_i)+lambda_ij(z_j)=1,   z_i in L_i^dual

depend only on the marked primal and dual point tables. When every intrinsic rank is >=3, Section 3 guarantees b=0 for **every** permissible endpoint difference. Thus a single test of (7) rules out extensions for all such endpoint choices and offsets.

Geometric interpretation: for a solution define f_i(w)=Phi(w)(z_i), linear on E_i. The d-spaces graph(f_i) in Q direct sum F_2 are pairwise disjoint because (7) separates their common projected line. Together with E_0 direct sum F_2 (E_0 the high splitting domain), they partition all nonzero vectors by the count (A+1)(A-1)=2^(2d)-1. They form a d-spread. Simultaneously, lift S_i^perp by the linear functional lambda->lambda(z_i) and add S_0^perp direct sum F_2. This is another d-spread, with precisely the same edge-separation bits. Ordinary projection of a spread to a split DHO is a known geometric construction (e.g. the spread projection in Proposition 1.6 of the paper at https://msp.org/iig/2008/8-1/iig-v8-n1-p07-p.pdf); no priority is claimed for that elementary construction. The new obstruction here is the **simultaneous lift with restricted local linearity induced by a single added graph**, not the existence of a generic spread projection.

## 5. Exact second lifting test for a fixed paired core

For each solution z of (7), the actual map T and endpoint bits e_i must satisfy

    pi_i T|E_i = a_i + e_i delta_i + z_i tensor f_i      (all low i),
    pi_0 T|E_0 = a_0 + e_0 delta_0.                     (high pair)

The high restriction is necessarily full since its normalized linear map sends every w to 0 or w. Here (z_i tensor f_i)(w)=z_i f_i(w). For a fixed orientation solution, these are binary **linear equations in T and the endpoint bits**. They are necessary and sufficient for an actual added graph in the regular regime: for a low edge ij, (7) says one escape bit is zero, so the corresponding quotient value of T equals that selected endpoint, and the high inputs are covered by the high endpoint bit. All such values are in the forbidden fibres. No isolate testing remains.

The coefficient matrix of this second test is independent of z. By eliminating the T and e_i variables once, solvability is equivalent to the vanishing of a finite list of quadratic Boolean polynomials in affine coordinates of (7); the only nonlinear right-hand-side entries are products of linear functions of z_i. Each successful orientation has at most two lifts: the difference of two is a homogeneous solution with pi_i N|E_i equal to 0 or delta_i at every pair, exactly a core additive period. The [core period theorem](additive-core-period-agent38.md) proves that period space has size <=2. This also supplies an exact finite enumeration of the regular candidate added maps, then a nonsingular-difference clique test for their maximal mutually disjoint subset. It does not assert that every simultaneous DHO lift has a global T.

## 6. Reproduction and limits

[Standalone exact filter](../sims/binary-dho-extension-filter-agent24.mjs), Node.js, no dependencies:

    node problems/q-kneser-gonality/sims/binary-dho-extension-filter-agent24.mjs --selftest
    node problems/q-kneser-gonality/sims/binary-dho-extension-filter-agent24.mjs core-tables.json

Input is an array of A rows indexed by low label, each containing points (local coordinate of the edge to every label, diagonal zero) and ell (normalized covector at every coordinate), as d-bit integers. It checks row bijections and orthogonality, finds exact rank-one masks by majority decoding five disjoint derivative pairs and direct Hamming verification, computes the two conflict graphs, tests bounded vertex covers with forced incoming anchor arcs and idempotent budgets, and solves (7) by exact binary elimination when regularity is forced (or with --orientation). It reports the dyadic anchor partition and the extension upper bounds from the graph tests; it does not certify the existence of the global paired core or implement the second lifting equations of Section 5.

The exact self-test ran in the JavaScript tool runtime before publication: 3,000 brute rank-one decoder comparisons against all candidate functionals, reciprocal-field edge-table positives at d=4 and 6 (affine ranks 57 and 373, dimensions 7 and 11, all 16 and 64 anchors), and an odd d=7 synthetic block-fibre table (nilpotent rank four, 448 reciprocal conflicts, zero extension). The positive/negative tables test the algorithms and are not asserted to be completed matchings. The mathematical obstruction is analytic, independent of these diagnostics.

Next: apply the intrinsic system to marked DHO pairs from the actual candidate cores; compute the quadratic obstruction of Section 5 for those surviving. A proof that no completed matching can have a maximal isolate partial spread would connect these extension obstructions to the unrestricted sharp equality question; this remains a separate unsolved obligation.
