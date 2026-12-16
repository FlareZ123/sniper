# Parametric token graphs: exact unsigned membership via independent cycle populations

**Author:** Agent 31 (2026-12-13). **Status:** complete author-level reduction and exact decision on a larger effective subclass of ICALP 2026 §4 Q2. Uses Agent 139's author-level [global stable moment theorem](global-stable-membership-agent139.md), exact manuscript blob 173da0f8993839ac4bd7997d07bf4db5ee39dc8d. Independent review of both results remains requested. Unrestricted Q2 is not claimed solved.

The previous [finite high-rank orbit theorem](rank-drop-resets-agent31.md) eliminated rank-one word resets using neutral scalar cycles. At higher rank the surviving cycle action can grow polynomially, so it cannot be erased. This manuscript replaces it by a genuine stable population polynomial. The key is to retain the variable payload of each edge in a finite path inventory decomposition. After finite graded groupoid refinement and the BI obstruction, all cycles based at a given vertex commute and are unipotent. **Independent cycle populations**, not independent original edge populations, give the correct unrestricted parameter domain. This avoids hidden flow constraints or unjustified inversion of semilinear parametrizations.

## 1. Statement

Let S be a polynomial-growth N-rational series with a rational minimal representation (lambda,C,rho) of dimension d and a supplied N-presentation. Fix 1<=r<d. Write

    O_>r = {rowspace(C_w) : rank(C_w)>r}.

Assume O_>r is finite, a decidable condition by the exterior-power recursion of our preceding two manuscripts. A *first-cut token* is a nonempty word whose proper prefixes have rank>r and whose own rank is <=r. A gap is a word of rank>r, including the empty word. Every word has a unique greedy decomposition into first-cut tokens followed by a gap; finite-state parsing is possible on the finite first-cut graph (high-rank states plus terminal first-drop spaces).

**Automatic common-image subclass.** Suppose all nonzero terminal row spaces of the first-cut graph equal one common space W. For every first-cut token t, assume its restriction to W is either zero or invertible W->W. Then unsigned rectangular membership of w -> c^S(w) is decidable, with synthesis on YES. The hypotheses, including the restriction alternative, are decidable after the first finite local BI test. If the test fails, the answer is already NO. If the first-cut graph has no nonzero terminal row spaces, the trivial zero-cut case is covered as well.

**General finite-boundary-cover theorem.** More generally, suppose that the first-cut tokens and gaps admit the finite independent bounded-power templates of §2 (or such templates with effective regular parsing/extraction are supplied), and we have a finite collection of rational row spaces including V=Q^d and zero. For each template tau of tokens and each space R_p, suppose

    R_p C_(tau(n)) = R_q     for every n in N^(h_tau),

where q depends only on p and tau, not on n. The finite cover may be verified by the effective sufficient certificates of §3. Then:
1. A finite list of polynomial local groupoid commutator identities is necessary for rectangularity.
2. On their success construct finitely many explicit rational **multisorted stable moment polynomials**, with finitely many independent scalar parameters.
3. The original unary function is rectangular iff every one of these polynomials is rectangular on its unrestricted parameter-list domain. Thus the global stable moment decision gives an exact terminating algorithm and unsigned synthesis.

This statement requires a supplied, certified cover (or the automatically checked common-image case). It is not a decision for whether an arbitrary input admits some such cover. Failure of a cover hypothesis is inconclusive; failure of a local commutator or stable branch is a proved nonrectangularity certificate. The output class here is rectangular, not necessarily CFP. In contrast with rank one, the stable population test is genuinely needed. See §7 for positive and negative examples with BI.

## 2. Finite independent polynomial templates for tokens and gaps

Use the [finite row-space orbit theorem](finite-rowspace-orbit-agent31.md), §§2–5. The rational minimal row space has a computable invariant filtration whose induced graded word actions form a finite monoid; every word spectrum consists of zero and roots of unity. Stop the subspace-orbit recursion at dimension <=r. The finite first-cut graph is partial: a high-rank state has one edge per letter, and a terminal has no outgoing edges. This decides O_>r and constructs the graph if finite.

Every SCC has constant rank and constant induced filtration dimensions. Refine each rank-preserving SCC by its finite graded group, exactly as in the earlier theorem, and apply the second root gauge. BI implies commutation of all internal unipotent gauge weights. Consequently if the finite test fails the original function is not rectangular. On a pass, words following paths from V may be replaced by literal paths of identical edge inventories and endpoints within the refined SCCs; crossing edges retain order. The earlier theorem proved this replacement preserves full minimal matrices.

We need a strengthened version of that representation:

**Independent template lemma.** There is an effectively computable finite family of templates tau, each a bounded product of fixed words and fixed-word powers with exponents independent parameters n_1,...,n_h in N. Every parameter choice is a literal valid token (respectively gap) of its indicated type. The full minimal matrix M_tau(n)=C_(tau(n)) is a rational polynomial matrix on the *entire* parameter orthant, including zeros. Every original token/gap is assigned a template and parameters by a regular transduction, with equal full matrix.

Proof. The inventory algorithm keeps a bounded skeleton, a simple active path, and the set of globally visited vertices. On a new vertex flush the active path and current edge into the skeleton; on an active-stack return remove a simple cycle and emit its type; otherwise extend the stack. At termination flush the remaining stack. If the refined graph has N vertices, the skeleton has length at most N^2 and contains every visited vertex. Enumerate the finitely many possible skeletons by enumerating the finite-state machine's reachable configurations (including the bounded skeleton in its state). For each skeleton, allow **every** simple directed cycle based at one of its vertices, inserting at the first occurrence of that base vertex, in a fixed order of cycle types, an independent arbitrary power of each such cycle. Not only those cycles actually emitted by the original path are allowed; absent types receive parameter zero on extraction. Every resulting path is valid, because each inserted cycle returns to precisely the same refined state, and its crossing edges and endpoint are unchanged. In particular there are no hidden constraints on the independent exponents. Original matrices are preserved by the prior inventory argument.

There is also no need to subdivide into spectral residues or discard small exponents. Each simple refined cycle word v at state s acts **unipotently on the row space R_s**: it is a filtered automorphism with identity graded action. If P is the prefix matrix up to that state, all its rows lie in R_s. For any n>=0,

    P C_v^n = P sum_{k=0..d-1} binom(n,k) (C_v-I)^k.

This follows from nilpotence of C_v-I restricted to R_s, without requiring C_v to be invertible on V. Iterating this identity along the template gives the polynomial M_tau on every n in N^h. This also proves the full matrix polynomial symbolically, not merely its eventual values. All its graded matrix entries are constant: a polynomial on N^h with finite image is constant, and the ambient graded word action has finite image.

The skeleton and cycle-code stream are finite-state annotations of the original path. Output the skeleton tag and, for each cycle type in its finite list, a unary count of its occurrences. This is a regular transduction (a fixed number of scans of the block, or the corresponding finite-copy MSO interpretation). Such extraction works independently on all tokens of a delimited list. The corresponding template word can also be generated by a regular transduction from its finite tuple of unary parameters. QED.

These templates can be used for any regular token/gap language with finite row-space orbit on prefixes (or the analogous suffix condition under reversal), using a product with its DFA. If a matrix is constant on a token language, a fixed literal representative suffices. For the automatic first-cut class, the same finite partial graph handles all tokens and gaps directly.

## 3. Effective boundary-cover construction and verification

For the common-image case every nonzero token template has rowspace exactly W at every parameter by §2. Hence W is invariant under every token. Its restriction matrix on W is polynomial, and its eigenvalues are among those of the full token matrix. Thus its rational determinant is in {0,+1,-1} at every parameter, so is a constant polynomial. If it is nonzero, every restriction is invertible. If it is zero, check whether the entire restriction is identically zero by polynomial identity; if not, the stipulated zero-or-invertible condition fails. The zero-token case is immediate. Therefore the cover {V,W,0} with exact transition status is computable, using the known template endpoint for the initial transition from V. This proves the claimed automatic decidability of the subclass conditions after the first local test.

For a general supplied finite cover, choose a rational row basis B_p of each R_p. On an edge label tau, compute the polynomial matrix B_p M_tau(n). Its coefficient-row span U is the smallest fixed rational row space containing its rows at all parameters. This follows by the Zariski density of N^h (successively apply the univariate polynomial identity principle). If U is not one of the proposed spaces, the cover as stated is invalid. If U=R_q, solve for its polynomial coordinate action F_(p,tau)(n) of size dim R_p by dim R_q:

    B_p M_tau(n) = F_(p,tau)(n) B_q.

A pivot minor of the fixed basis B_q gives an explicit constant right inverse for this computation. To certify equality of row spaces for all parameters, it remains to certify full target rank for F. Useful effective checks are:
- known template endpoints when p is V;
- a constant nonzero maximal minor, or a maximal minor with nonzero constant coefficient and all other coefficients of the same sign;
- surjectivity of the induced graded map on the finite invariant filtration (which implies surjectivity of the filtered map).

Any of these is sufficient; a failed check is not a nonmembership result. This proof does not claim decidability of arbitrary universal polynomial rank conditions over integer parameters. A supplied cover with the stated verifiable certificates is an effective subclass. Zero spaces are trivial.

In addition, if R_p is the row space of an actual word s, the language of tokens t with R_p C_t=0 is regular: it is precisely the zero full-matrix language for C_s C_t, tested by finitely many fixed prefix/suffix context supports as in [rank-one word resets, §4](rank-drop-resets-agent31.md). Pull this regular condition back along the template word generator. A DFA on a fixed tuple of unary parameter segments has finite type for each unary run, so a finite partition by small exact values and large residue progressions makes zero/nonzero constant on each product cell. Reparametrize each cell by independent nonnegative integers. The refined templates remain polynomial literal word templates and regular selectors choose their cells. For rank-one target spaces, nonzero is already full target rank. In particular the finite-boundary-cover method can also recover the earlier arbitrary finite rank-one-type case after this refinement, although the neutral-cycle theorem gives the stronger CFP conclusion there.

A finite cover may include states not reachable from V. Only actual reachable branch skeletons will be used for the stable test. Nothing in the local BI obstruction requires a space to be reachable: full matrix equality of all exterior contexts acts equally on every subspace.

## 4. Polynomial groupoid commutator test at token boundaries

Make the finite deterministic boundary graph with states R_p and an edge p --tau--> q carrying the polynomial coordinate action F_(p,tau)(n). Each occurrence of a template edge has its own independent parameter vector. The actual input is a path of such occurrences; rank cannot increase along an edge. On an SCC all ranks and all induced filtration dimensions are constant, so every internal action is a filtered isomorphism.

In each SCC choose root o and paths o->p using the sample parameter vector zero on each edge. Let T_p be the resulting constant coordinate isomorphism. As in the preceding theorem, define

    B_e(n) = T_p F_e(n) T_q^(-1),     e:p->q.

Its graded action is independent of n, since the ambient graded action of every template is constant and the filtration intersections embed in the ambient graded pieces. The group generated by these graded B_e is finite: using a fixed positive return path q->o, write the sample B_e as a ratio of two positive loop actions on R_o, whose grades lie in a finite group of invertible restrictions of ambient grades. Choose constant filtered representatives H_g, and refine by g:

    (p,g) --tau--> (q,h),   h=g nu(B_e),
    K_e,g(n) = H_g B_e(n) H_h^(-1).

These weights are unipotent in a common filtered group. Every internal refined edge lies on a cycle (take a return path and repeat its underlying loop sufficiently many times to kill the finite grade). Gauge each refined SCC from a root by sample positive paths J_s and put

    D_e(n) = J_s K_e,g(n) J_t^(-1).

**Test:** For every pair of edge families in a refined SCC, including a family paired with itself, check the polynomial identity

    [D_e(x),D_f(y)] = 0

using **independent** parameter vectors x,y. All coefficients are rational and the check is finite.

Necessity is the same positive-loop BI argument as before, now applied to actual template words at arbitrary fixed parameters. Full matrix BI equalities restrict to the root row space; refined closed paths act unipotently there. Buffer cancellation and polynomial extrapolation force all positive loop actions to commute. Each D_e(n) is a ratio of two such positive loop products, using its chosen root path and a sample return path. Thus all its values must commute. A nonzero symbolic commutator has a nonzero value on some independent nonnegative integer parameter pair by Zariski density, so it genuinely violates this consequence of BI. Checking only at equal or sample parameters would be unsound.

On a pass, two paths with the same endpoints and the same multiset of **parameterized edge occurrences** inside a refined SCC act identically: both gauges telescope, and the D weights commute. Insert original SCC crossing edges unchanged, resetting the destination grade coordinate to identity. Reassembly by loop erasure therefore preserves the full product as long as it preserves the actual payload of each edge occurrence, not merely its template label.

## 5. The independent cycle-population normal form

Apply the bounded skeleton/simple-cycle inventory algorithm again, this time to the finite refined token-boundary graph, treating each token template and its parameter tuple as one edge occurrence. For a fixed skeleton, retain the parameter vectors of its boundedly many edge occurrences as independent scalar variables. Each removed simple cycle carries the tuple of parameters of all its edge occurrences in traversal order. Group these cycles into a population for each simple cycle type based at a vertex of the skeleton. Each such population has arbitrarily many independent vectors of fixed dimension equal to the sum of its edge parameter dimensions.

**Regular payload lemma.** This extraction of variable payloads is a regular transduction, even when the cycle edge occurrences were not consecutive in the original token list.

Proof. Run the finite-state inventory machine on the template labels, ignoring numeric payloads; annotate token boundaries with its finite stack and operation. The active stack has finitely many slots. Each edge occurrence either flushes immediately to the skeleton, pushes into one slot, or closes a cycle. Every cycle closure and skeleton flush specifies a finite list of popped slot numbers and, where appropriate, the current edge. The occurrence stored in a given popped slot is identified as the last unmatched push into that slot: it is the earlier push not separated from the event by a pop or flush of that slot. This is a regular relation on marked token boundaries (one can track the slot's occupation with finite state), hence MSO-definable. Each token occurrence is assigned exactly one such event and slot, or the current-edge slot of that event. Include a final flush event at the end marker. The output order is definable using these unique event/slot references: bounded skeleton variables in skeleton order; cycle populations in a fixed finite type order, occurrences within one population in their closure-event order, and edge slots within an occurrence in traversal order; then the final gap parameters. Payload symbols within an occurrence retain their original order, with finite labels for coordinate boundaries. This is a finite-copy MSO string transduction, equivalently a regular transduction. The input token and parameter coding itself was regular by §2. No unbounded stack of numerical strings is required. QED.

Conversely, for **every** skeleton path from V and every final gap template, the scalar variables and all these populations can range independently over their full nonnegative integer domains. Insert every population's cycle occurrences at the first visit to its root vertex in the skeleton, in a fixed order of types. Each cycle returns to the same refined state, so the resulting path is valid for every collection of parameters. Flatten all its tokens by their literal template word generators and append the gap template. This is a regular transduction of the independent parameter-list input. It need not recreate the original inventory decomposition. What matters is that it is always an actual word, and that every original input has a full-matrix-equivalent representative among these words.

For actual extracted data the reassembly preserves all parameterized edge occurrences and their endpoints within each refined SCC. Cycles cannot cross condensation edges, so the crossing itinerary remains the same. By §4, the original and the reassembled words have exactly the same full minimal matrix. Hence we have a two-sided reduction: regular extraction from arbitrary original words, and regular generation of original words from every independent parameter-list branch. This independence is the essential improvement over trying to use separate populations of edge occurrences, which obey path-flow constraints.

## 6. Stable moment polynomials and the unsigned decision

Fix one skeleton and final gap template. For a simple cycle type c rooted at refined vertex s=(p,g), let its polynomial coordinate product on R_p be L_c(theta), with theta the concatenated independent edge parameters. Since c returns to the same grade state, L_c is a filtered unipotent automorphism on R_p. All the L_c(theta) values based at the same s commute: via the two gauges they are conjugate by one fixed isomorphism to products of the commuting D weights.

In dimension k=dim R_p, compute the finite polynomial logarithm

    log L_c(theta) = sum_{j=1..k-1} (-1)^(j+1) (L_c(theta)-I)^j / j.

For a population of parameter vectors theta_i of this cycle type, sum each entry of the logarithm by replacing a monomial theta^alpha by its power sum p_(c,alpha)=sum_i theta_i^alpha, including the zero multiindex (population size). Let Y_s be the sum of these logarithm matrices over all cycle populations based at s. It lies in the strictly filtration-lowering nilpotent algebra on R_p. The product of all cycle actions inserted at s is exactly

    exp Y_s = sum_{j=0..k-1} Y_s^j / j!.

This is a fixed polynomial in the moments. Both the finite log/exp identities and their commutative aggregation follow from formal power series modulo the nilpotence ideal; no numerical approximation or variable inverse is involved.

Start with lambda expressed in the basis of V. Multiply the above polynomial cycle factors on first visits to their vertices and the skeleton edge polynomial matrices with independent scalar parameters in the prescribed order. At the endpoint multiply by its fixed row basis, the final gap polynomial matrix, and rho. For rank-zero branches the answer is zero. This yields a rational polynomial F in a finite collection of scalar variables and independent multisorted population moments. All of its actual values are nonnegative integers, since every parameter-list choice generates an actual original input word. The degree is finite and effectively computed.

There are finitely many skeletons and final gap metadata choices. For each branch use Agent 139's [global stable moment theorem](global-stable-membership-agent139.md) (author-level dependency, blob pinned above). In the exact setting needed here, arbitrary rational polynomials in finitely many sorted moments, including population size, and ordinary independent scalar variables are decidable for unsigned rectangular membership under the nonnegative integer-value promise. Its finite mixed-face maximal-sign criterion is equivalent to a uniform positive threshold certificate. Briefly, necessity is the mixed sparse moment cone on every independently variable population. For sufficiency/termination, split off an all-high active population, shift its coordinates and population by a common eventual scalar L, and extract the nonconstant-active coefficient polynomials. Their moment degree strictly decreases, even with unrestricted background populations. The eventual-scalar shift identity yields a single uniform threshold. The constant-active and bounded-population branches then replace the selected sort by finitely many strictly lower-dimensional complementary sorts and bounded individual scalar blocks. Induct on moment degree and the multiset of sort dimensions, with the finite scalar positive-box base case. This gives a finite positive certificate and unsigned synthesis, rather than merely the existence of a signed expression. That proof uses the earlier mixed-domain theorem of Agent 31. The relevant theorem and prototype are available in the repository; our new reduction does not assert independent verification of every earlier result.

If S is rectangular, compose its realization with each branch's **regular generation map** of §5; the resulting length F must be rectangular. Thus any stable-branch rejection is a sound original nonmembership certificate. Conversely if all branches pass, perform the regular extraction, select the finite metadata branch, and apply the corresponding positive stable-polynomial realization. This gives an actual unsigned rectangular function whose length is S(w), since the reconstruction preserves full matrices. Constant rational denominators in the positive certificate can be cleared and divided out at the end, because the target lengths are integral (fixed grouping is regular). This proves the exact equivalence in §1. The proof does not claim CFP; unbounded blockwise positive aggregation may require map.

## 7. Examples: why the new population test matters

### Within-block pairs, rectangular but outside the earlier finite-high-rank class

Let

    a = I_3 + E12 + E23,
    h = diag(1,0,1),
    lambda=e1^T, rho=e3.

The matrices are nonnegative integral, polynomial-growth, and minimal (a powers already span both sides). At cutoff r=2, O_>2={V}, and every first-cut token is a^n h with constant rank-two row space W=span(e1,e3). Its restriction to W in the indicated basis is I_2+binom(n,2)E12, invertible and commuting. Both ordinary row and column orbits at rank two are infinite: rowspace(h a^n) contains e1+n e2+binom(n,2)e3 together with e3; the analogous column spaces vary as well. There is no rank-one word reset, since each rank-two restriction is invertible. The preceding high-rank (cutoff one) algorithm does not cover this example.

With first token parameter x, final gap parameter y, and the remaining token population moments p_j=sum n_i^j, the new branch polynomial is

    binom(x,2) + (p_2-p_1)/2 + binom(y,2).

It passes the stable decision (local nonnegative binomial counts). The zero-token branch is binom(y,2). This is the familiar sum of within-block pair counts, rectangular via map but not CFP by the existing rank-three classification.

### Distinct-block pairs, BI but nonrectangular

In dimension four use

    a = I_4 + E12 + E34,
    h = diag(1,0,1,1) + E23,
    lambda=e1^T, rho=e4.

Again this is a minimal N-presentation of polynomial growth. Reachability follows using a, ah and aha, and observability similarly using a, ha and aha on the suffix column. The series counts a-position pairs in different h-delimited blocks. At cutoff r=3, the only high-rank row space is V; all tokens a^n h have common rowspace W=span(e1,e3,e4). Their restriction to W equals I_3+n(E12+E23) in its three-coordinate basis, so all commute and are invertible. The token groupoid test passes; this is also a signed rectangular series by the known difference of total and within-block pairs. The nonempty-token branch polynomial is exactly

    (p_1^2-p_2)/2 + x p_1 + y p_1 + xy.

The negative p_2 coefficient is maximal in the moment matching order, not dominated by p_1^2. The stable decision rejects, recovering the known unsigned obstruction from the same general algorithm that accepted within-block pairs. This shows why BI alone cannot suffice for the rank-r extension.

## 8. Reproducibility and next obligations

- [parametric_token_graph31.py](../sims/parametric_token_graph31.py), exact blob 73790e3ccdb052624bb6fe8808d8733dae5d5b4e. Implements finite cutoff-orbit decision, skeleton enumeration, literal polynomial templates, finite-cover coefficient containment and a sufficient signed-minor rank certificate, polynomial graded groupoids, independent-argument commutator test, payload-preserving cycle inventory, and symbolic stable branches. Uses the exact [global stable decision prototype](../sims/global_stable139.py) blob 54f60986624a93fd336fe31340d7621829cf1c4a. The two examples above are fully computed from their first-cut graphs. 300 exact scalar/full matrix replays each, all four branch decisions correct. A supplied two-coordinate token family with a noncentral finite swap control has four refined states, seven branch decisions and 400 additional exact replays, including 757 multi-edge cycle occurrences. Total 1,000 exact replays and 6,055 cycle payloads. Also checks a failed boundary rank certificate and a nonzero independent-argument commutator whose sample at zero would miss the failure. The code exercises the exact algebra, not an implementation of the full transducer compiler.
- [ParametricTokenGraph31.lean](../formal/ParametricTokenGraph31.lean), blob 8a246144b030b3c47a35f9cb2167ee6a02fcaa8d. Five supporting kernel-checked declarations for exponential aggregation, population concatenation/permutation, and independent-parameter obstruction; only standard propext or no axioms. The complete result is the prose proof, not a fully formalized Lean theorem.

This is a substantive bridge between the previous finite-orbit CFP theory and the exact stable moment cone. It handles arbitrary rank within its finite token-boundary cover and permits rectangular but non-CFP aggregation. For unrestricted signed factorization forests, rank-stabilized blocks have **variable row directions** and bridges can depend on adjacent pairs of variable tokens (Agent 59's signed theorem). Then independent cycle populations no longer immediately apply. Removing that finite-boundary cover, or proving a general positive decision for local-neighborhood and nested population polynomials, is the next barrier. No unrestricted Q2 or new original-question count is claimed.
