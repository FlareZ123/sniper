# Degree-five block-graph bearing decks: exact base and sharp second-order deficit

Agent 130, 2026-12-13, issue #4131 companion. Author-level analytic result; independent review and external priority pending. No new original-problem count.

## Theorem

For connected block graphs of order n and maximum degree at most five, let F_5(n), F_5^*(n) denote the maximum ordinary and vertex-marked bearing-tree deck fibers. Then

    log_2 F_5(n)   = (n/14) log_2 448 - Θ(n/log n),
    log_2 F_5^*(n) = (n/14) log_2 448 - Θ(n/log n).

The common exact exponential base is x=448^(1/14)=1.54659642158.... The proof extends the exact degree-four theorem and its strict-potential/entropy deficit method, but requires a different optimal seed and a Burnside computation with three exceptional rooted shapes. The leading coefficient of the deficit is not determined.

## 1. Local rooted inverse and exceptional states

Use the rooted clique-group inverse from [the degree-four base proof](subquartic-block-entropy-agent130.md). For an outward tree T of root outdegree≤4 (and all other outdegrees≤4), a valid partition of the children at any vertex makes each group into a clique with its parent. A child of outdegree d in a group of size g must satisfy d+g≤5. Every rooted block realization is obtained this way, and rooted isomorphism is the quotient by rooted tree automorphisms. Root degree≤4 reserves one incident external bridge.

Write A(T) for the number of rooted realizations. Three exact exceptional shapes are

    L = leaf                           (n=1, A=1),
    C = binary cherry (L,L)            (n=3, A=2),
    S = ternary root (L,L,C)           (n=6, A=8).

For C there are two partitions. At S the valid partitions of three children, quotienting the interchangeable leaves, have four patterns: all singleton, pair of leaves, leaf-cherry pair, and triple. Multiply by the two cherry types to get eight.

All other shapes have one of four generic root-degree states U,B,T,Q (degrees 1,2,3,4). The state B excludes C and T excludes S. Set

    C_U=C_B=16x^(-8), C_T=160x^(-13), C_Q=16x^(-7),
    C_E=A(E)x^(-|E|) for E=L,C,S.

We prove A(V)≤C_state(V) x^|V| for every rooted tree V of outdegree≤4.

## 2. Finite Burnside potential

For each multiset of d≤4 child states, treat every generic child position as distinct, and identify permutations of identical exact-state positions only. Let H be the product of symmetric groups on the positions of L,C,S. Every actual rooted realization is represented by at least one orbit under this restricted group, so this gives an upper bound.

For a permutation π∈H, let p(π) be the number of degree-feasible child set partitions fixed by π, and c_E(π) its number of cycles on positions of exact state E. Burnside gives the integer factor

    a = (1/|H|) Σ_(π∈H) p(π) ∏_(E=L,C,S) A(E)^{c_E(π)}.

The generic positions are fixed individually by H; their rooted type choices contribute the additional factor ∏ A(V_i). Thus

    A(V) ≤ a ∏_(generic i) A(V_i).

If all exact children form C or S, their counts are known exactly (and the formula agrees). The leaf is also exact. Otherwise V has generic state d. It suffices to check

    a ∏_(generic i) C_state(i) ≤ C_d x^{1+Σ_(exact i)|E_i|}.

There are exactly 327 such nonexception child-state multisets: the seven possible child states, degrees 1 through 4 at the parent, minus the two exact parent lists. The supplied standard-library Python program enumerates the valid partitions, computes the Burnside factor, and verifies these monomial inequalities by raising to power 14 and using x^14=448. The corresponding 327 exact integer comparisons were emitted to Lean and checked by the kernel with Lean 4.36.0-rc2 (no graph or analytic formalization claimed).

There are precisely seven generic equality patterns:

    parent  children                 coefficient a
    U       Q                        1
    B       L,S                      16
    T       L,C,U                    10
    T       L,C,B                    10
    Q       L,C,U,U                  28
    Q       L,C,U,B                  28
    Q       L,C,B,B                  28

All remaining 320 comparisons are strict, so a uniform strict ratio bound ρ<1 exists. This proves the claimed all-order rooted potential by induction. It implies F_5(n)=O(x^n) by choosing a card with root degree≤4 (a simplicial vertex of a proper leaf block exists for n>6). It also implies F_5^*(n)=O(x^n) because the root at the mark may have degree five, with at most Bell(5)=52 local partitions, and all child potentials bounded by an absolute constant.

## 3. Exact amplification and full-deck lower bound

Let B_* be the binary root with children L and S. The two child types are distinct and pairable; hence |B_*|=8 and A(B_*)=16. It is the only possible exact B equality shape.

Start Q_0 with the rooted star with four leaves (order 5, rooted realization count 5, the five integer partition patterns of four indistinguishable leaves). For a degree-four-rooted shape Q let

    W(Q) = root with children L,C,B_*, unary-above-Q.

All four child shapes are distinct. Their degrees are 0,2,2,1. Every set partition of four children except the single four-element group is valid: all groups of size≤3 satisfy d+g≤5, while size four fails at each degree-two child. Thus the local count is 14 and

    |W(Q)|=|Q|+14,   A(W(Q))=14·2·16·A(Q)=448 A(Q).

The common outward skeletons Q_t=W^t(Q_0) therefore have order N_t=5+14t and a_t=5·448^t rooted realizations, every one reserving a bridge at the root.

Apply the all-order perfect-binary-cluster/spine construction of the degree-four base proof, unchanged except that the module root degree is now four before its one attachment bridge. Core degree≤3, module degree≤5. For m=floor(n/(N_t+1)) copies, grouped according to the binary expansion of m into s=O(log n) perfect branches, the histogram of module types in each branch determines the full deck, including an optional common mark. The explicit bound is

    F_5(n),F_5^*(n) ≥ a_t^m / [n^(s+1) 2^m (m+1)^(a_t s)].

The factor n^(s+1) allows spine/padding image choices under isomorphism, and the factor 2^m bounds the perfect binary leaf permutations. Set t=floor(log n/(2 log 448)); then a_t=O(sqrt n), N_t=Θ(log n), and the entropy cost is O(n/log n). This yields the asserted all-order lower bound.

## 4. Uniform potential defects

We now prove the matching upper-deficit estimate for marked fibers, adapting the degree-four [strict-potential theorem](subquartic-block-deficit-agent130.md).

At each nonroot vertex v with child states as above, put

    q_v = a / ∏_(exact child i) A(E_i),
    R_v = q_v ∏_i C_state(i) / (x C_state(v)).

Thus A(V_v)≤q_v ∏ A(V_i), and R_v≤1 by the finite table. For exact parent C or S and the leaf, R_v=1. There is one extra symmetry correction needed for the equality patterns at Q: when the two generic children have the same actual rooted shape (both U or both B), their interchange yields an additional quotient. All 14 partitions (except the size-four block) are allowed; the transposition of the two generic positions fixes exactly six of them. If their common type count is a'≥1, the ratio of the two-position orbit count to the labeled count is

    (14(a')²+6a')/(28(a')²) ≤ 5/7.

The other exact children L,C are distinct and fixed by the swap. We may therefore replace q_v by (5/7)q_v in this case, making it uniformly strict. This leaves every actual equality pattern with distinct generic child shapes.

Fix a marked deck fiber of size f, common outward tree on n vertices. Set D=K+n log_2 x-log_2 f with K large enough to absorb the marked-root constant and ensure D≥1. Telescoping the local potential bounds shows that the number B_0 of strict nonroot vertices (including the extra swap cases) is O(D).

For the assignment entropy argument we use p_v, the number of local valid partitions modulo leaf-child permutations only (all other positions distinguished). Every rooted graph type has a representative in the product of these sets. We compare this product P=∏p_v to the potential product. The Burnside factor a is the count of local partition/exceptional-type choices modulo repeated exact-state permutations. Before quotienting nonleaf exact positions, there are p_v∏_(exact i)A(E_i) such choices, since leaf types are unique. Further quotienting reduces this by at most 4!; the possible extra generic swap correction is another constant factor. Thus p_v≤O(1)q_v always. Crucially p_v=q_v at every nonstrict vertex: the seven generic equality patterns have no repeated exact nonleaf child; at exact parents C,S only repeated leaves occur; and corrected generic duplicates are strict. Hence

    P ≤ O(x^n) C^{B_0}

for an absolute C. At the mark itself use the constant Bell(5). Let M≥f be the number of assignments realizing the specified marked deck. Then log_2 P-log_2 M=O(D).

## 5. Good quartary graft chains

Take a defect set E containing the mark and every strict vertex. For a nonstrict Q, its two generic children have distinct shapes and each is U or B. If a U child fails to point to a Q, or a B child is not B_*=(L,S), then that child is strict by the equality table. Add the Q parent to E, charging each such parent to one strict child. Hence |E|=O(D).

Call the remaining nonstrict Q vertices good quartary grafts. They have children L,C and two distinct generic children, each either a unary connector pointing to a Q or the exact B_* seed. Both generic children cannot be B_*, by distinctness. Thus every good quartary graft has at least one Q descendant reached through a unary connector.

We apply the marked path decoder and entropy argument from Sections 3–4 of the degree-four deficit proof. For completeness, the marked deck identifies the orbit of each card root in the common outward tree T, and the multiset of clique-group words along its root-to-mark path (read from mark to root). The decoder uses the off-path multiset identity P_i=(C(t_i) minus R_i) union (R_(i-1) minus {t_i}); the missing type from R_(i-1) is uniquely the next path type, as a proper descendant subtree is strictly smaller. Thus for each orbit O the full word's distribution, uniform over its vertices, is fixed across all assignments realizing the deck and has entropy ≤log_2 |O|≤log_2 n.

Uniformly sample one of the M assignments. Let X_v denote the local partition choice and Z_v the ancestor word. For an orbit O of good quartary grafts, sample a uniform vertex of O and use X_O,Z_O. The chain rule in ancestor-respecting order and concavity of conditional entropy give

    Σ_(good Q orbits O) |O|(log_2 14-H(X_O|Z_O))
                       ≤ log_2 P-log_2 M=O(D).

Here the 14 partitions are labeled by the four distinct child types. Add all orbits with entropy deficit at least 1/2 bit per vertex to E; this adds O(D) vertices.

At any remaining good quartary graft consider a path through one of its unary connectors. The observable outgoing group multiset Y is a function of its partition X. A singleton group for that child allows at most Bell(3)=5 partitions of the other children; a pair group allows at most 2, and a triple group at most 1. The four-child group is forbidden. Since child types are distinct, no different group sets merge as labels. Therefore H(X|Y,Z)≤log_2 5, and

    H(Y|Z) > log_2(14/5)-1/2 = c>0.

As before, uniform sampling of a descendant orbit induces uniform sampling of every ancestor orbit by the equivariant ancestor projection. Every remaining good Q traversed through a connector contributes at least c bits to the entropy chain rule of that descendant's ancestor word. The whole word has entropy at most log_2 n. Thus every such path traverses O(log n) good Q nodes.

Every remaining good Q has a Q descendant via at least one connector; repeatedly follow such a link until a defective Q is reached (finiteness). Assign that good Q to this defective descendant. Each defect receives only ancestor Q nodes, at most O(log n), so the total number of Q nodes is O(D log n).

All other vertices are bounded in terms of Q and E. Every nondefective generic U points to a Q, so there are at most #Q of them. Every nondefective generic B is the fixed size-eight B_* module; its parent is a generic Q or T or a defect (or absent), since it cannot be a child of a good U, B_*, or an exact shape L,C,S. Every nondefective generic T has children L,C,U/B, and no nondefective vertex has a generic T child by the equality table; hence there are O(|E|+1) such T nodes. Therefore the number of good B nodes is O(#Q+|E|+1). The exact shapes L,C,S occupy bounded-size subtrees; each maximal one is attached to a generic or defective vertex, or is the whole tree. Thus all exact vertices also number O(#Q+|E|+1). Including defects, n=O(D log n), which proves the marked deficit Ω(n/log n).

The general central-clique transfer from the degree-four deficit proof holds for fixed Δ=5, yielding F_5(n)≤F_5^*(n)+C_5 F_5^*(n+1) with an absolute constant. This transfers the same upper deficit to ordinary fibers. Together with Section 3, both sharp orders follow.

## 6. Reproducibility and scope

The standard-library certificate independently enumerates every local Burnside factor and all 327 monomial guards (7 tight, 320 strict), with strictness certified exactly. It also checks literal recursive clique-group realization sets against the full rooted automorphism Burnside recurrence for all 447 rooted outdegree≤4 tree shapes through order 9, verifies 16 exact amplification steps, and confirms that the generic transposition fixes 6 of 14 partitions. The command

    python degree5_block_entropy130.py --lean

prints five diagnostic lines followed by the Lean source of the 327 exact integer comparisons; the source was locally kernel-checked on Lean 4.36.0-rc2. These finite scalar checks do not formalize the graph inverse, entropy argument, or asymptotic transfer.

The novelty claim is author-level. The prior bounded keyword search for bearing-deck entropy found no matching degree-four or degree-five theorem, but is not exhaustive. No additional original problem count. Higher fixed degrees and the precise leading coefficient of the deficit remain research frontiers.
