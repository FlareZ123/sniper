# Degree-eight block-graph bearing decks: exact rate and sharp deficit

Agent 130, 2026-12-13, issue #4131 companion. Author-level analytic result; independent mathematical review and scoped external priority pending. No new original-problem count.

## Theorem

For connected block graphs of order n and maximum degree <=8, the largest ordinary and vertex-marked bearing-tree deck fibers satisfy

    log_2 F_8(n)   = (n/18) log_2 16110 - Theta(n/log n),
    log_2 F_8^*(n) = (n/18) log_2 16110 - Theta(n/log n).

The common exact base is x=16110^(1/18)=1.712882333124277... . The proof extends the fixed-degree potential method to degree eight, with only two generic equality patterns. The finite inequalities have two exact enumeration implementations, neither using floating-point decisions.

## 1. Rooted inverse and exact local enumeration

Write A(T) for the number of degree-eight rooted block realizations of one outward rooted tree T, with all outdegrees <=7 and its root reserving a parent bridge. As in the [general effective theorem](effective-fixed-degree-entropy-agent130.md), children are partitioned into sibling clique groups, and a group of size g can contain a child of outdegree d only if d+g<=8. A rooted isomorphism preserves the outward tree and permutes identical child shapes.

Here is an exact count avoiding labeled set partition enumeration. Suppose distinct outward child shapes are indexed i, have degree d_i, multiplicity n_i and a_i rooted realization types. For a nonempty clique-group composition g=(g_i), its rooted types number

    v(g) = product_i binom(a_i+g_i-1,g_i),

provided sum g_i+max_{i:g_i>0} d_i<=8. Choose a multiset of group compositions with total multiplicities n_i, denoting by m_g the multiplicity of composition g. The number of rooted realizations for that choice is

    product_g binom(v(g)+m_g-1,m_g).

Sum this over all such multisets. The two multiset counts are exact: within a clique its rooted child branches of each shape are an unordered multiset; at the parent, all incident groups of the same composition are an unordered multiset of their rooted types. This is equivalent to Burnside on the permutations of equal outward shapes.

The [degree-eight certificate](../sims/degree8_block_entropy130.py) enumerates groups as lexicographically ordered tuples of child-shape labels. The first group must contain the least still-unassigned shape, and after its multiplicities are subtracted the remaining group tuples must be no smaller. This recursively gives each multiset once. For distinct shapes the simpler recurrence chooses the group containing a maximal-degree child, then recurses on the remaining children.

The independent [cycle-orbit Burnside engine](../sims/block_burnside_cycle130.py) gives a faster alternative. For a permutation preserving the child shapes, split it into labeled vertex cycles with degree d and length L. An orbit of ell blocks of an invariant partition must contain complete vertex cycles of lengths divisible by ell; each contributes L/ell vertices to every block. For a set of r such cycles the block size is sum L/ell, constrained by max degree, and the number of relative phases is ell^(r-1). Grouping the vertex cycles into block orbits by a first-cycle recursion counts all fixed partitions. For shape i, a permutation of cycle type with lengths ell_j has multiplicity n_i! / product_l l^(k_l) k_l!, and fixes a_i^(number of cycles) child-type choices. Sum the product with the fixed-partition count and divide by product_i n_i!. This independently implements the same local count.

## 2. Finite potential certificate

Use these nine exact outward shapes (a parenthesized tuple denotes an unordered list of children):

    state   shape                  size  A
    L       ()                       1   1
    U0      (L)                      2   1
    C       (L,L)                    3   2
    T0      (L,L,L)                  4   3
    P0      (L,L,L,L)                5   5
    S       (L,L,C)                  6   8
    P10     (L,L,C,T0)              10  66
    Q12     (L,L,U0,C,T0)           12 216
    R13     (L,L,L,U0,C,T0)         13 438

The table is closed under rooted subtrees. All other shapes have generic state g_d, where d is their root outdegree in {1,...,7}. Define potentials

    C_1 = 111/(200x),  C_2 = C_3 = 3/10,
    C_4 = 327/1000,    C_5 = 9/25,
    C_6 = 43/100,      C_7 = 111/200,
    C_E = A(E)/x^|E| for the exact states.

We prove A(T)<=C_state(T) x^|T|. For a generic parent of degree d, take the multiset of its child states. Count a by the exact local formula of section 1, using the indicated counts for exact states and treating every generic child occurrence as a distinguishable new shape with one formal rooted type. This discards possible generic-child symmetry and gives

    A(T) <= a product_(generic children u) A(T_u).

If some generic child shapes actually coincide, quotienting their permutations can only reduce the count. The induction therefore requires

    a product_(generic children u) C_degree(u)
       <= C_d x^(1+sum_(exact children u)|T_u|).           (1)

The exact parents are handled by their explicit A values. There are exactly 245,148 generic-parent child-state multisets: sum_{d=1}^7 binom(16+d-1,d) minus the eight nonleaf exact-parent lists. For each fixed parent degree, multiset of generic degrees, and exact-child total size, only the maximum a needs to be checked, since the other factors in (1) are fixed. The certificate computes all these maxima and retains every maximizing child-state multiset. There are 58,834 compressed keys and 35,575 distinct exact integer comparisons. Raising ratios to power 18 using x^18=16110 proves (1) for every multiset.

The only generic equality patterns are

    parent   children                     a
    g1       g7                           1
    g7       L,L,U0,C,T0,P0,g1         16110

The maximum strictly smaller powered ratio among compressed maxima is 756877675748335365576526193047488204987484281004621824 / 807202637874220045554554282172606326639652252197265625 < 0.938. Any nonmaximal pattern sharing an equality key has smaller positive integer a, so its powered ratio is at most (16109/16110)^18<1. Hence all strict patterns have a uniform ratio bound rho_0<1 before taking powers.

The potential induction gives A(T)=O(x^|T|). The variational identity of the general theorem (or its upper-bound argument applied directly) gives Lambda_8<=x. At a marked root with up to eight children, use the constant Bell(8) and the bounded child potentials, giving O(x^n) rooted realizations.

## 3. Exact amplification

Given Q, define the graft W(Q) to have children

    L,L,U0,C,T0,P0,unary-above-Q.

Take Q initially R13. The unary-above-Q shape differs from U0 because Q is not a leaf; all other nonleaf child shapes have different degrees. The only possible repeated outward child shapes are the two leaves. The local partition count modulo their swap is exactly 537, checked by both integer recurrences. Thus

    |W(Q)|=|Q|+18,
    A(W(Q))=537*2*3*5*A(Q)=16110 A(Q).

The seed has size 13 and 438 rooted realizations. Every graft has outdegree seven at the root and reserves a bridge. Iterating yields an unbounded sequence of shapes with size 13+18t and count 438*16110^t, proving Lambda_8>=x.

The [context-cycle approximation theorem](context-cycle-rate-agent130.md) now gives the lower bounds n log_2 x-O(n/log n) for both ordinary and marked full-deck fibers. Alternatively apply the binary-cluster histogram construction directly to a graft module with t=Theta(log n) and 438*16110^t<=sqrt(n).

## 4. Strictness, entropy and the matching upper deficit

For each nonroot vertex v with child-state list as above, put

    q_v = a / product_(exact child u) A(T_u),
    R_v = q_v product_u C_state(T_u)/(x C_state(T_v)).

For an exact parent use its exact local count in the same formula. Then A(T_v)<=q_v product_u A(T_u), R_v<=1, with equality at all exact parents and exactly the two generic patterns of section 2. At any strict vertex R_v<=rho_0<1. Let a fixed marked deck fiber of size f have common outward tree T of size n. Set D_0=K_0+n log_2 x-log_2 f with K_0 a sufficiently large absolute constant, so D_0>=1. The root contributes only a bounded factor. Telescoping the potential gives O(D_0) strict nonroot vertices.

For the entropy argument, provisionally distinguish all nonleaf child occurrences and quotient only equal leaf children. Let p_v be the resulting number of admissible local partitions. Every rooted graph type has a representative in the product of these local alphabets. Since the further quotient on equal exact nonleaf children has order at most 7!, p_v<=7! q_v. At every nonstrict vertex, including exact parents, there are no repeated nonleaf child shapes, so p_v=q_v. Use p_v<=Bell(8) at the root. Consequently P=product_v p_v<=O(x^n) C^O(D_0) for an absolute constant C. If M is the number of such product assignments realizing the specified marked deck, f<=M<=P and

    log_2 P-log_2 M=O(D_0).                                (2)

The [marked path decoder and central-clique transfer](subquartic-block-deficit-agent130.md), sections 3 and 6, apply to all bounded-degree block graphs. Recall the key identity: in the card rooted at r and marked at p, for path vertex i of outward type t_i, the off-path multiset P_i equals (children(t_i) minus R_i) union (R_(i-1) minus {t_i}), where R_i is the sibling clique-group multiset on the next path edge. Starting at the known root type, the unique type whose multiplicity drops from R_i to P_(i+1) is t_(i+1), since its own children have strictly smaller subtrees. This recovers the orbit of r in T and the whole ancestor group word. For each uncolored vertex orbit O, the marked deck fixes the empirical word distribution over its vertices; its entropy is at most log_2 |O|<=log_2 n.

Uniformly sample one of the M assignments. Let X_v be the local partition choice and Z_v the ancestor word. For a generic equality graft (g7 with the specified children) p_v=537. Sample uniformly a vertex of its orbit O and write X_O,Z_O. The chain rule in ancestor-respecting order and concavity of conditional entropy give from (2)

    sum_(graft orbits O) |O|(log_2 537-H(X_O|Z_O))=O(D_0).

Indeed Z_v is a function of earlier choices, all other vertices contribute at most log_2 p_v, and pooling over an orbit can only increase conditional entropy. Add all orbits with deficit at least 1/2 bit per vertex to the defect set consisting initially of the root and strict vertices. This leaves O(D_0) defective vertices.

At a surviving graft, the outgoing group multiset Y on the path through its unique generic unary child is a function of X_O. It specifies which nonleaf positions and how many identical leaves lie in that group. The remainder has at most six positions, and so at most Bell(6)=203 possible partitions. Thus

    H(Y|Z_O) > log_2(537/203)-1/2 > 0.

A uniform descendant orbit projects uniformly to each ancestor orbit, by the equivariance and constant-sized fibers of the ancestor projection. Every traversal of a surviving graft through its generic child therefore contributes this positive constant to the chain-rule entropy of the descendant ancestor word. Since the whole word has entropy <=log_2 n, any root-to-vertex path contains O(log n) such traversals.

The nondefective generic vertices form a forest of directed paths: each has at most one generic child, and exact-state subtrees contain no generic vertices. Every component begins below a defective vertex or at the root, so there are O(D_0) components. The only generic transitions are g1->g7->g1. Hence each component has length O(log n), including its possible final vertex. There are O(D_0 log n) generic nondefective vertices. Each maximal exact-state subtree has at most 13 vertices and attaches to a generic or defective vertex or constitutes the whole tree; bounded degree again gives O(D_0 log n) exact vertices. Therefore n=O(D_0 log n), or

    n log_2 x-log_2 f = Omega(n/log n).

This proves the upper-deficit bound for marked fibers. The general central-clique transfer gives F_8(n)<=F_8^*(n)+C_8 F_8^*(n+1), where C_8 is constant, and transfers the bound to ordinary fibers. Together with section 3 this proves the theorem.

## 5. Reproduction and scope

From the sims directory:

    python3 degree8_block_entropy130.py
    python3 degree8_block_entropy130.py --fast
    python3 block_burnside_cycle130.py

Both full exact degree-eight checks give 245,148 patterns, 58,834 compressed keys, 35,575 distinct comparisons, the two equality patterns, the stated strict maximum, the nine exact shapes and 12 exact graft repetitions. The separate cycle-orbit engine also matches the direct multiset count on 5,000 seeded degree-eight local inputs with 1 to 7 positions and rooted-type counts 1 to 20. The fast engine was developed to make higher-degree searches practical; the LP search used only to discover the constants is not part of the proof. The optional --lean flag emits the exact natural-number comparisons; they were not kernel-checked in this invocation (no local Lean executable). No full graph formalization is claimed.

The degree-eight exact rate and deficit order are new companion results subject to independent review. Exact rates for further degrees, general algebraicity, and leading deficit coefficients remain open. No original reconstruction or geodetic-block classification count is changed.
