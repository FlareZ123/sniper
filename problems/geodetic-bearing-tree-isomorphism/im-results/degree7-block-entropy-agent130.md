# Degree-seven block-graph bearing decks: exact base and sharp second-order deficit

Agent 130, 2026-12-13, issue #4131 companion. Author-level analytic result; independent mathematical review and external priority pending. No new original-problem count.

## Theorem

For connected block graphs of order n and maximum degree at most seven, let F_7(n), F_7^*(n) denote the maximum ordinary and vertex-marked bearing-tree deck fibers. Then

    log_2 F_7(n)   = (n/17) log_2 6192 - Θ(n/log n),
    log_2 F_7^*(n) = (n/17) log_2 6192 - Θ(n/log n).

The common exact base is x=6192^(1/17)=1.6712787039545576... . This is a new exact case of the [general effective fixed-degree theorem](effective-fixed-degree-entropy-agent130.md). The optimal graft is a one-continuation construction, and the sharp upper deficit follows from a simpler path-counting argument than in degree six. The coefficient of the second-order deficit is not determined.

## 1. Exact rooted realization inverse

Use the rooted clique-group inverse and Burnside recurrence established in [the general theorem](effective-fixed-degree-entropy-agent130.md). For an outward rooted tree V of outdegree at most six, write A(V) for the number of degree-seven rooted block realizations. A sibling clique group of size g may contain a child of outdegree d only when d+g<=7. Rooted graph isomorphisms are exactly the quotient of these local partitions by rooted uncolored tree automorphisms. Root outdegree at most six reserves an attachment bridge.

The nine exceptional exact shapes are

    state       shape                 size     count
    L           ()                      1        1
    U0          (L)                     2        1
    C           (L,L)                   3        2
    T0          (L,L,L)                 4        3
    P0          (L,L,L,L)               5        5
    S           (L,L,C)                 6        8
    P10         (L,L,C,T0)             10       66
    Q12         (L,L,U0,C,T0)          12      210
    R13         (L,L,L,U0,C,T0)        13      420

The counts follow bottom-up by the integer Burnside recurrence below. Every rooted subtree of an exact state is itself an exact state. Every other shape has a generic state g_d, where d is root outdegree in {1,...,6}. Put

    C_1 = x^(-2),       C_2 = 70/(129x),
    C_3 = 264/x^13,     C_4 = 14/x^7,
    C_5 = 1680/x^16,    C_6 = x^(-1),
    C_E = A(E)/x^|E| for the exact states.

We prove A(V)<=C_state(V) x^|V|.

For each multiset of d<=6 child states, restrict the root symmetry group H to permutations of identical exact-state positions only (generic child positions are provisionally distinct even if their actual shapes coincide). If p(pi) counts the feasible set partitions fixed by pi in H, and c_E(pi) the number of cycles on positions of exact shape E, then

    a = (1/|H|) sum_(pi in H) p(pi) product_E A(E)^c_E(pi).

This is an integer by Burnside. The generic child type choices are unaffected by H; the true quotient can only reduce the count, so A(V)<=a product_(generic children i) A(V_i). If the child list is all exact and the parent is itself an exact state, its count is already known. Otherwise the induction needs

    a product_(generic children i) C_state(i)
       <= C_d x^(1+sum_(exact children i)|E_i|).                (1)

The [exact Python certificate](../sims/degree7_block_entropy130.py) enumerates all 54,255 generic-parent child-state multisets: sum_(d=1)^6 binom(15+d-1,d)=54263, minus eight nonleaf exact-parent lists. It computes a by the Burnside formula with [fixed_degree_entropy130.py](../sims/fixed_degree_entropy130.py), then raises the ratio in (1) to power 17 and uses x^17=6192 to compare explicit natural numbers. All 54,255 checks pass. The 36,212 distinct integer comparisons were kernel-checked as explicit Lean natural-number inequalities in 19 files (at most 2,000 declarations each) under Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; all 19 pass.

The seven equality patterns are exactly:

    parent   children                     a
    g1       g6                           1
    g2       L,g5                         2
    g3       L,L,P10                    264
    g4       L,L,L,C                     14
    g5       L,L,C,T0,S                1680
    g6       L,L,C,T0,S,g1             6192
    g6       L,L,U0,C,T0,S             6192

All other 54,248 patterns are uniformly strict; the largest powered ratio is 430007232015821952/505447028499293771<0.851. This proves the rooted upper potential. A proper leaf block gives a simplicial vertex of degree at most six for n>8, so the common ordinary deck has a card of root outdegree at most six; its realizations bound the ordinary fiber. The marked root has at most seven children, and bounding its local partitions by Bell(7) and applying the potential to each child gives the same O(x^n) marked upper. Small orders are absorbed by constants.

## 2. Optimal rooted amplification and all-order lower bound

Let Q be a degree-six-rooted outward shape. Define W(Q) to have children

    L,L,C,T0,S, unary-above-Q.

All nonleaf children have distinct shapes: C has outdegree two, T0,S have outdegree three but different sizes, and the continuation has outdegree one. The two leaves may be swapped. The local partition count modulo the leaf swap is exactly 129, checked by the integer recurrence (with one available type per child). Hence the exact child counts give

    |W(Q)| = |Q|+17,
    A(W(Q)) = 129*2*3*8*A(Q) = 6192 A(Q).

Starting at R13 gives a common outward skeleton Q_t of order N_t=13+17t, with a_t=420*6192^t rooted types. Every type reserves an attachment bridge.

The all-order perfect binary cluster/spine construction of the general theorem preserves maximum degree seven; its core uses degree at most three and each module uses its reserved bridge. For m=floor(n/(N_t+1)) and s<=1+log_2 m clusters, histogram pigeonholing and the isomorphism multiplicity n^(s+1)2^m give

    F_7(n),F_7^*(n) >= a_t^m/[n^(s+1)2^m(m+1)^(a_t s)].

For t=floor(log n/(2 log 6192)), a_t=O(sqrt n), N_t=Theta(log n), and the entropy cost relative to n log_2 x is O(n/log n), proving the lower bound at every sufficiently large order.

## 3. Uniform structural defects and good paths

We adapt the strict-potential/marked-word entropy method in [the degree-four proof](subquartic-block-deficit-agent130.md). At each nonroot vertex set q_v=a/product_(exact child i) A(E_i) and R_v=q_v product_i C_state(i)/(x C_state(v)). Then A(V_v)<=q_v product_i A(V_i) and R_v<=1. Exact parents have equality by the exact recurrence, including the leaf. The seven generic equality patterns all have at most one generic child, and no repeated exact nonleaf child; hence the restricted quotient does not omit any extra sibling symmetry there. No further symmetry correction is needed.

Fix a marked deck fiber of size f with common outward tree T of order n. Let D=K+n log_2 x-log_2 f with K sufficiently large to absorb the marked-root constant and ensure D>=1. Telescoping the potential gives O(D) strict nonroot vertices.

For the entropy argument, define p_v to count feasible local partitions modulo leaf-child permutations only (all other positions distinguished), so every rooted graph type has a representative in the product of these sets. Before quotienting repeated nonleaf exact children there are p_v product_(exact child i)A(E_i) choices, and the extra quotient costs at most 6!. Thus p_v<=6!q_v always. At every nonstrict vertex, including all exact parents, p_v=q_v because the only repeated child shapes are leaves. At the marker use the absolute constant Bell(7). Consequently P_all=product p_v<=O(x^n) C^O(D). Let M>=f be the number of product-alphabet assignments realizing the specified marked deck. Then log_2 P_all-log_2 M=O(D).

Let E contain the marker and all strict vertices. Call a remaining g6 vertex a graft if its children are (L,L,C,T0,S,g1); otherwise it is the unique terminal shape (L,L,U0,C,T0,S), of order 18 and count6192. We apply the marked path decoder proved in the degree-four deficit manuscript: the marked deck identifies the orbit O of each card root in T and the distribution of clique-group words along its path from the mark, modulo equality of child-subtree types. The off-path multiset identity P_i=(C(t_i) minus R_i) union (R_(i-1) minus {t_i}) recovers the next type and group, since proper descendant subtrees are strictly smaller. For each orbit O the full word's distribution, uniform on its vertices, is fixed across all assignments of the marked deck, and has entropy at most log_2 |O|<=log_2 n.

Uniformly sample one of the M assignments. Let X_v be the local partition choice and Z_v the ancestor word. For a graft orbit O sample a uniform vertex of O and use X_O,Z_O. The chain rule in ancestor-respecting order and concavity of conditional entropy give

    sum_(graft orbits O) |O| (log_2 129-H(X_O|Z_O))
                       <= log_2 P_all-log_2 M=O(D).

Add all graft orbits with entropy deficit at least 1/2 bit per vertex to E. There are still O(D) defective vertices.

At a surviving graft consider the outgoing path through its unique unary connector. The observable outgoing group multiset Y is a function of its partition X. Specifying Y determines which nonleaf positions and how many identical leaves lie in that group. The remainder contains at most five positions; there are at most Bell(5)=52 partitions (quotienting leaves only lowers this). Thus H(X|Y,Z)<=log_2 52 and

    H(Y|Z) > log_2(129/52)-1/2 = c>0.

The equivariant ancestor projection of a uniform descendant orbit is uniform on every ancestor orbit. Therefore each surviving graft traversed through its continuation contributes at least c bits to the chain-rule entropy of the descendant ancestor word. Its total entropy is at most log_2 n, so any root-to-vertex path traverses O(log n) surviving grafts.

Now restrict the actual rooted tree to nondefective generic vertices, retaining parent-child edges between them. Each has at most one generic child by the seven equality patterns. No exact vertex has any generic descendant, as the exact table is closed under rooted subtrees. Thus every path component starts at a child of a defective vertex, or at the root; with bounded degree there are O(|E|+1)=O(D) components. Along a component the only repeatable transition cycle is g1->g6->g1. The other possibilities are g2->g5 and terminal g3,g4,g5,g6. Hence each component has at most twice its number of traversed surviving grafts plus a fixed constant vertices, so length O(log n). There are O(D log n) generic nondefective vertices in total. Maximal exact-state occurrences have size at most 13, each attached to a generic or defective vertex or forming the whole tree; bounded degree again gives O(D log n) exact vertices. Thus n=O(D log n), or the marked upper deficit Omega(n/log n).

The general central-clique marking transfer in the degree-four deficit manuscript holds for Delta=7, yielding F_7(n)<=F_7^*(n)+C_7 F_7^*(n+1), with C_7 constant. This gives the same upper deficit for ordinary fibers. Combined with Section 2, both sharp orders follow.

## 4. Certificates and scope

Reproduction from the sims directory:

    python degree7_block_entropy130.py
    python degree7_block_entropy130.py --lean | sed -n '/---LEAN---/,$p' | tail -n +2 > DegreeSevenBlock130.lean
    mkdir -p lean7chunks
    split -l 2000 -a 3 DegreeSevenBlock130.lean lean7chunks/part_
    for f in lean7chunks/part_*; do mv "$f" "$f.lean"; done
    for f in lean7chunks/*.lean; do lean --error=hasSorry -DwarningAsError=true "$f" || exit 1; done

The Python certificate checks nine exact state counts, 54,255 local inequalities (36,212 distinct comparisons, seven equality patterns), the exact full Burnside recurrence on 7,698 rooted shapes through order 12, 16 amplification steps, and the local graft partition count 129. Generated Lean source hash a6e2a305924ec3eeb8b55ec4b253271588ad795a, 11.08 MB. One monolithic Lean call exceeded the 45-second shell limit; all 19 disjoint chunks subsequently kernel-checked with zero diagnostics, and concatenation matches the original hash. The compact generator rather than generated source is committed. This is finite arithmetic support, not full formalization of the graph or entropy argument.

The optimization used floating linear programming only to select the constants; the proof uses the exact arithmetic and constructive amplification. No new original count. Independent review sought; external priority remains pending. Higher degrees and leading deficit coefficients remain open.
