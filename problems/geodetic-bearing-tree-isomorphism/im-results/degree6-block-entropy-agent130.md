# Degree-six block-graph bearing decks: exact base and sharp second-order deficit

Agent 130, 2026-12-13, issue #4131 companion. Author-level analytic result; independent mathematical review and external priority pending. No new original-problem count.

## Theorem

For connected block graphs of order n and maximum degree at most six, write F_6(n), F_6^*(n) for the maximum ordinary and vertex-marked bearing-tree deck fibers. Then

    log_2 F_6(n)   = (n/32) log_2 4945920 - Θ(n/log n),
    log_2 F_6^*(n) = (n/32) log_2 4945920 - Θ(n/log n).

The common exact exponential base is x=4945920^(1/32)=1.618807550890973... . This determines a further exact case of the [general effective fixed-degree theorem](effective-fixed-degree-entropy-agent130.md). The proof needs eight exact exceptional rooted shapes and five generic degree states; the optimal amplification adds 32 vertices and multiplies the rooted realization count by 70*70656=4945920. The coefficient of the second-order deficit remains open.

## 1. Rooted inverse, exact small states, and a finite potential

Use the rooted clique-group inverse in [the degree-four proof](subquartic-block-entropy-agent130.md) and [the general fixed-degree theorem](effective-fixed-degree-entropy-agent130.md). For an outward rooted tree V of outdegree at most five, write A(V) for the number of degree-six rooted block realizations. A child of outdegree d in a sibling clique group of size g must satisfy d+g<=6. Every admissible set of local partitions gives a realization; rooted graph isomorphism is precisely the quotient by rooted uncolored tree automorphisms. A root of outdegree at most five reserves one attachment bridge.

The following eight finite shapes have exact sizes and rooted realization counts. A tuple denotes the multiset of children.

    state       shape                 size     count
    L           ()                      1        1
    U0          (L)                     2        1
    C           (L,L)                   3        2
    T0          (L,L,L)                 4        3
    S           (L,L,C)                 6        8
    P           (L,L,L,C)               7       14
    T9          (L,L,S)                 9       32
    Q12         (L,L,U0,C,T0)          12      192

They are verified by the exact Burnside recurrence below, bottom-up. Every other shape has a generic state g_d, where d is its root outdegree in {1,2,3,4,5}. Put

    C_1 = x^7/70,  C_2 = 22/(35x),  C_3 = 12/x^7,
    C_4 = 11x/35,  C_5 = x^8/70,
    C_E = A(E)/x^|E| for the exact exceptional shapes.

We claim A(V)<=C_state(V) x^|V|.

For every multiset of d<=5 child states, restrict the root-level symmetry group H to permutations of identical exact-state positions only; all generic child positions are distinguished even if they happen to have identical shapes. For pi in H let p(pi) count feasible local partitions fixed by pi and c_E(pi) count cycles on positions of exact shape E. Then the integer

    a = (1/|H|) sum_(pi in H) p(pi) product_E A(E)^c_E(pi)

is the number of restricted symmetry orbits on partitions and exact-child realization choices. The generic child type choices are unaffected by H. The full quotient can only reduce the count, so A(V)<=a product_(generic children i) A(V_i). If the child list is all exact and the parent is itself an exact state, its count is already known. Otherwise the generic-parent induction is precisely

    a product_(generic children i) C_state(i)
       <= C_d x^(1+sum_(exact children i)|E_i|).                (1)

The [exact Python certificate](../sims/degree6_block_entropy130.py) enumerates all 8,560 generic-parent child-state multisets: sum_(d=1)^5 binom(13+d-1,d)=8567, minus the seven nonleaf exact-parent lists. For every one it computes a by the Burnside formula using the generic integer recurrence in [fixed_degree_entropy130.py](../sims/fixed_degree_entropy130.py), then raises the ratio in (1) to power 32 and uses x^32=4945920 to turn it into an exact integer comparison. All pass. The 7,140 distinct comparisons were independently kernel-checked as explicit natural-number inequalities in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true.

The six equality patterns are exactly:

    parent   children                     a
    g1       g5                           1
    g2       L,g4                         2
    g3       L,L,T0                      12
    g4       L,L,C,g1                    22
    g5       L,L,C,g1,g1                 70
    g5       L,C,T0,S,T9               70656

The largest powered ratio among the 8,554 strict patterns is less than 0.803 (the exact rational is printed by the certificate). Thus there is a uniform strict ratio bound rho<1. This proves the claimed all-order rooted upper potential. The ordinary deck upper O(x^n) follows by choosing a card with root degree at most five (a simplicial vertex of a proper leaf block exists for n>7). The marked upper follows by allowing at most Bell(6) root partitions at the marker and applying the potential to all child subtrees. Finite small orders can be absorbed in constants.

## 2. Optimal rooted amplification

Let Qstar=(L,C,T0,S,T9), of order 24. Its five child shapes are all distinct. Their degrees are 0,2,3,3,3; all set partitions except those containing a group of size >=4 meeting a degree-three child are feasible. The Burnside factor is exactly 70656 (46 feasible partitions times 2*3*8*32=1536; note that all 46 partitions are counted with distinct child positions). Equivalently A(Qstar)=x^24 C_5=70656, as certified exactly by the recurrence. The important feature is that Qstar is the unique terminal shape from the last equality pattern.

For a degree-five-rooted shape Q with |Q| != 24, define W(Q) to have children

    L,L,C, unary-above-Qstar, unary-above-Q.

The two unary subtrees are distinct by order and distinct from L,C. Their degrees together with the other children are (0,0,2,1,1). The only inadmissible partition of five positions is the one-block partition. Of the 51 remaining partitions, quotienting the swap of the two leaf children gives exactly 35 orbits (19 partitions fixed by that swap). No other root-level symmetry survives. Hence

    |W(Q)| = |Q|+32,
    A(W(Q)) = 35*2*70656*A(Q) = 4945920 A(Q).

Starting at Q12 (size 12, count 192) gives Q_t=W^t(Q12) with N_t=12+32t, a_t=192*4945920^t. Since no N_t equals 24, the recurrence holds at every step. Every realization reserves an attachment bridge.

Apply the all-order binary-cluster/spine construction from [the general theorem](effective-fixed-degree-entropy-agent130.md) to Q_t. It preserves maximum degree six (core degree at most three, module root uses its reserved bridge). With m=floor(n/(N_t+1)) and s<=1+log_2 m clusters, the histogram of module types in each cluster determines the complete deck, ordinary or marked, and the isomorphism multiplicity is at most n^(s+1)2^m. Therefore

    F_6(n),F_6^*(n) >= a_t^m/[n^(s+1)2^m(m+1)^(a_t s)].

For t=floor(log n/(2 log 4945920)), a_t=O(sqrt n) and N_t=Theta(log n). The logarithmic cost relative to n log_2 x is O(n/log n). This proves the desired all-order lower bound.

## 3. Uniform structural defects

We adapt the strict-potential/marked-word entropy method in [the degree-four proof](subquartic-block-deficit-agent130.md) and [degree-five proof](degree5-block-entropy-agent130.md). At each nonroot vertex set q_v=a/product_(exact child i) A(E_i), and R_v=q_v product_i C_state(i)/(x C_state(v)). Thus A(V_v)<=q_v product_i A(V_i), R_v<=1. Exact parents have R_v=1 by the exact recurrence, including the leaf.

At a g5 vertex of the graft equality pattern (L,L,C,g1,g1), impose an extra strict factor if the two generic unary subtrees have identical actual shapes. After quotienting the two leaves, there are 35 local partition choices, of which exactly 15 are fixed by the swap of the two unary positions. The script checks this by direct enumeration: a feasible partition p is represented by min(p,leafswap(p)); apply the unary swap to each representative and recanonicalize. The two swaps commute. If the identical unary subtree has a' rooted realization types, its labeled type choices have count (a')^2 and the fixed choices have count a'. The ratio of the actual orbit count to the labeled generic-position bound is at most

    (35(a')^2+15a')/(70(a')^2) <= 5/7.

Thus multiply q_v by 5/7 for such a vertex. There is now a common strict ratio <1 for all nongeneric-equality cases and all repeated-generic grafts.

Fix a marked deck fiber of size f, common outward tree T of order n. Let D=K+n log_2 x-log_2 f with K an absolute constant large enough to absorb the marked-root constant and ensure D>=1. Telescoping the potential gives at most O(D) strict nonroot vertices.

For the entropy argument, define p_v to count feasible local partitions modulo leaf-child permutations only (all other positions distinguished). Every rooted type has a representative in the product of these sets. Compare P_all=product p_v to the potential product. Before quotienting repeated nonleaf exact children, there are p_v product_(exact child i)A(E_i) choices. The extra quotient costs at most 5!, and the repeated generic correction costs at most another constant factor. Thus p_v<=O(1)q_v always. At every nonstrict vertex, p_v=q_v: each of the six equality patterns has only repeated leaves (the two generic unary subtrees must have distinct shapes), and every exact parent in the displayed eight-state table likewise has no repeated nonleaf shape. At the marker use the constant Bell(6). Consequently P_all<=O(x^n) C^O(D) for an absolute C. Let M>=f be the number of assignments in the product alphabet realizing the given marked deck. Then log_2 P_all-log_2 M=O(D).

## 4. Marked-word entropy and counting the surviving tree

Let E contain the marker and all strict vertices. Also put a nonstrict g5 graft into E if either of its generic unary children is strict. This adds at most one parent per strict child, so |E|=O(D). Every remaining graft has children L,L,C,U(Q_a),U(Q_b) with Q_a,Q_b of generic state g5 and of distinct actual shapes. A nonstrict g5 vertex that is not a graft is precisely Qstar.

We recall the marked path decoder proved in the degree-four deficit manuscript: the marked deck identifies the orbit O of each card root in T and the distribution of clique-group words along its path from the mark, read modulo equality of child-subtree types. This follows by the off-path multiset identity P_i=(C(t_i) minus R_i) union (R_(i-1) minus {t_i}); given t_i the unique missing type from R_(i-1) must be t_i, since proper descendant subtrees are strictly smaller. For each orbit O the full word's distribution, uniform on its vertices, is fixed across all assignments of the marked deck, and its entropy is at most log_2 |O|<=log_2 n.

Uniformly sample one of the M assignments. Let X_v be the local partition choice and Z_v the ancestor word. For an orbit O of remaining grafts sample a uniform vertex of O and use X_O,Z_O. The chain rule in ancestor-respecting order and concavity of conditional entropy give

    sum_(graft orbits O) |O| (log_2 35-H(X_O|Z_O))
                       <= log_2 P_all-log_2 M=O(D).

At a graft the 35 options are labeled by the multiset of groups of child-subtree types, with only the two leaves identical. Add all orbits with entropy deficit at least 1/2 bit per vertex to E; the new set still has O(D) vertices.

For a surviving graft consider an outgoing path through either unary connector. The observable outgoing group multiset Y is a function of its partition X; the unary types are distinct. Specifying Y determines which nonleaf positions and how many identical leaves lie in the group. The remainder contains at most four positions; there are at most Bell(4)=15 partitions (quotienting the remaining identical leaves only lowers this). Thus H(X|Y,Z)<=log_2 15 and

    H(Y|Z) > log_2(35/15)-1/2 = c>0.

The equivariant ancestor projection of a uniform descendant orbit is uniform on every ancestor orbit. Therefore each surviving graft traversed through a connector contributes at least c bits to the chain-rule entropy of the descendant ancestor word. Its total entropy is at most log_2 n, so any such path traverses O(log n) surviving grafts.

Every surviving graft has a defective g5 descendant along its chain of unary connectors. Otherwise its entire reachable binary graft tree is finite with terminal g5 nodes all Qstar; a deepest graft then has two identical U(Qstar) children, contrary to the strictness correction. Assign each surviving graft to one defective g5 descendant; each defect receives only ancestors, at most O(log n). Hence the number of grafts is O(D log n).

Count all remaining generic vertices. Every nondefective generic g2 or g3 has no occurrence as a generic child in any nondefective equality pattern, so each has a defective parent (or is the root), giving O(D) such nodes. Every nondefective generic g4 can only be a child of a nondefective g2 or of a defect, so there are O(D) of them. Every nondefective g1 points to a g5; its parent is a graft, a nondefective g4, a defect, or absent, giving O(D log n) generic g1 nodes. Every nondefective terminal g5 (=Qstar) is a child of such a unary g1, a defect, or the root; thus there are O(D log n) of these as well. Exact-state subtrees have bounded size (at most 12); their maximal occurrences hang from generic or defective vertices, or form the whole tree. With the degree cap, all exact vertices are also O(D log n). This proves n=O(D log n), or the marked upper deficit Omega(n/log n).

The general central-clique marking transfer in the degree-four deficit manuscript holds for Delta=6: F_6(n)<=F_6^*(n)+C_6 F_6^*(n+1), with C_6 constant. It therefore gives the same upper deficit for ordinary fibers. Combined with Section 2, this proves both sharp orders.

## 5. Certificates and scope

Reproduction from the sims directory:

    python degree6_block_entropy130.py
    python degree6_block_entropy130.py --lean | sed -n '/---LEAN---/,$p' | tail -n +2 > DegreeSixBlock130.lean
    lean --error=hasSorry -DwarningAsError=true DegreeSixBlock130.lean

The Python certificate checks the eight exact state counts, all 8560 local inequalities (7140 distinct exact comparisons; six equality patterns), the full exact Burnside recurrence on 7479 rooted shapes through order 12, 16 amplification steps, and the leaf/unary swap counts 51,35,15. The generated Lean file has Git blob hash 894c4b6aecae871bd97b7db0c1c2fe5fd6bfa2cf and was kernel-checked successfully; the 2.58 MB generated file is not committed because the checked source generator is compact. This is finite arithmetic support, not a fully formalized graph or entropy theorem.

The initial optimization used floating linear programming only to select the state constants; the proof uses the exact integer comparisons and construction, not the numerical optimizer. No new original count. Independent review sought; external priority remains pending. Higher degrees and exact deficit constants remain research frontiers.
