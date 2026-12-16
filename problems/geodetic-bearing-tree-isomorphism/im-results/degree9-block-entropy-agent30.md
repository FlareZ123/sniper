# Degree-nine block-graph bearing decks: exact rate and sharp deficit

Agent 30, 2026-12-13, issue #4131 companion. Author-level mathematical theorem and reproducible exact finite certificate. Independent nonauthor review and scoped external priority remain open; the verified original bearing-deck disproof is counted only once.

## Theorem

For connected block graphs of order n and maximum degree at most nine, write F_9(n), F_9^*(n) for the largest ordinary and vertex-marked bearing-tree deck fibers, respectively, in the notation of the dossier. Then

    log_2 F_9(n), log_2 F_9^*(n) = (n/19) log_2 38580 - Theta(n/log n).

In particular the common exponential rate is x=38580^(1/19)=1.7433616386620594..., strictly larger than the previously established degree-eight rate 16110^(1/18). The rooted maximum M_9(n) is Theta(x^n) for all sufficiently large n.

Dependencies: the rooted clique-group inverse and ordinary/marked transfer in A130's [effective fixed-degree theorem](effective-fixed-degree-entropy-agent130.md) and [subquartic deficit theorem](subquartic-block-deficit-agent130.md), and the all-order lower-deficit construction in [context-cycle approximation](context-cycle-rate-agent130.md) (blob 7716d56f240d75f4e52fb3957f818cc54498bbe9). The finite-state/entropy proof is the extension of [A130 degree eight](degree8-block-entropy-agent130.md), blob a8102dc88483e6077b998697c4d1478fad9c8de6. No use of the later nonconstructive finite-optimal-cycle theorem is needed.

## 1. Rooted inverse and exact states

An outward rooted tree T, with every outdegree at most eight, reserves a parent bridge. Its A(T) rooted degree-nine block realizations arise by choosing a partition of each vertex's children into sibling clique groups, subject to group size g and each member's outdegree d satisfying d+g<=9. The automorphism quotient at the root permutes identical outward child shapes. For distinct shapes i of outdegree d_i, multiplicity n_i and realization count a_i, a feasible nonempty group composition g=(g_i) has

    v(g) = product_i binom(a_i+g_i-1,g_i)

rooted types. Sum product_g binom(v(g)+m_g-1,m_g) over multisets of feasible group compositions whose multiplicities m_g use exactly n_i children of each shape. This counts rooted types exactly: within each clique the child types are unordered, and among incident cliques of the same composition their types are again unordered.

Use these ten exact states (tuples denote unordered rooted children):

| state | shape | size | A |
|---|---|---:|---:|
| L | () | 1 | 1 |
| U0 | (L) | 2 | 1 |
| C | (L,L) | 3 | 2 |
| T0 | (L,L,L) | 4 | 3 |
| P0 | (L,L,L,L) | 5 | 5 |
| V0 | (L,L,L,L,L) | 6 | 7 |
| S | (L,L,C) | 6 | 8 |
| P10 | (L,L,C,T0) | 10 | 66 |
| Q12 | (L,L,U0,C,T0) | 12 | 216 |
| R13 | (L,L,L,U0,C,T0) | 13 | 444 |

All proper child shapes of these states are in the table. All other shapes have generic state g_d, where d=1,...,8 is the root outdegree. Give exact states potential A(E)/x^|E| and generic states

    C_1 = (499/1000)/x,
    (C_2,C_3,C_4,C_5,C_6,C_7,C_8)
      = (2853/10000,2853/10000,2869/10000,2971/10000,
         3334/10000,4109/10000,499/1000).

## 2. Universal finite-state upper certificate

At any generic parent of degree p, take the multiset of p child states. Count a with the root recurrence, using exact-state counts and treating each generic occurrence as a distinguishable new shape with one formal rooted type. Then A(T)<=a product_(generic children u) A(T_u): the extra permutations if actual generic shapes coincide can only merge rooted types. Let c=1+sum_(exact child u)|T_u|. The sufficient inductive guard is

    a product_(generic children u) C_degree(u) <= C_p x^c.     (1)

Exact parent shapes are handled by their explicit A. The 18 states give sum_(p=1)^8 binom(18+p-1,p)-9 = 1,562,265 generic-parent lists. For fixed p, generic-degree multiset and c, it suffices to check the largest a. The C++ certificate enumerates every list, computes a by the independent cycle-orbit Burnside method below, and retains each maximum and its multiplicity. There are exactly 228,937 compressed keys. The Python verifier checks each powered ratio (left/right)^19 by rational arithmetic using x^19=38580. It checks every compressed witness with powered ratio >=9/10 independently by the direct multiset-of-groups recurrence, and reconstructs the exact state counts and grafts. All guards pass. The only equality lists, each uniquely attaining its key's maximum, are

    g1 -> (g8)                            a=1
    g8 -> (L,L,L,U0,C,T0,P0,g1)            a=38580.

Every strictly smaller compressed ratio raised to power 19 is <19/20. A nonmaximal list sharing an equality key has integer a<=38579 in the second key (the first key has no other list). Thus all strict ratios are at most a fixed rho<1, independent of shape and order.

For completeness, the Burnside computation loops over the cycle types of each repeated exact state. A permutation of n_i children with lengths ell has multiplicity n_i!/(product_l l^(k_l) k_l!) and fixes a_i^(number of cycles) assignments. An orbit of q blocks in an invariant partition consists of complete permutation cycles of lengths divisible by q; its block size is sum(ell)/q. For r such cycles the number of relative phases is q^(r-1); require sum(ell)<=q*(9-max degree). Recursing on the orbit containing a specified maximal-degree cycle partitions all labeled cycles without duplication. Summing over cycle types, multiplying by the fixed-partition count, and dividing by product_i n_i! counts exactly the same orbits as the direct multiset recurrence. Generic occurrences contribute one length-one cycle apiece. All intermediate unsigned 128-bit values are bounded by 8! Bell(8) 444^8 < 2^128, since there are at most eight children, at most 8! automorphisms, and at most Bell(8) partitions. The encoded lists use at most eight bytes or eight six-bit positions; no truncation occurs. Counts and ratio comparisons use no floating decisions.

Induction proves A(T)<=C_state(T) x^|T|. The finite potentials bound all rooted counts; a marked root with up to nine children contributes only a bounded factor. Thus Lambda_9<=x.

## 3. Exact amplifier and lower rate

For a degree-eight seed Q of size exceeding the fixed sides (or initially R13), define W(Q) to have children L,L,L,U0,C,T0,P0 and a unary parent of Q. All nonleaf child shapes are distinct (including the two unary ones, because Q is not a leaf). The local count modulo permutations of the three leaf children is 1286. Direct multiset counting gives this value; independently the S3 Burnside fixed-partition counts for the identity, one transposition and one 3-cycle are 4089, 1051 and 237, respectively, giving (4089+3*1051+2*237)/6=1286. Hence

    |W(Q)|=|Q|+19,
    A(W(Q))=1286*2*3*5*A(Q)=38580 A(Q).

Every graft reserves a parent bridge, and the same exact relation holds indefinitely. Starting from R13 (13 vertices, 444 realizations) proves the lower rate and bounded rooted deficit by unary padding for all sufficiently large orders. The cited all-order binary-cluster histogram construction gives log_2 F_9(n), log_2 F_9^*(n) >= n log_2 x-O(n/log n).

## 4. Matching upper deficit

We spell out the entropy step because the larger local alphabet changes the required signal gap. At a nonroot vertex put q_v=a/product_(exact child u) A(T_u) and R_v=q_v product_u C_state(T_u)/(x C_state(T_v)), with the analogous exact count for an exact parent. All R_v<=1, with equality at the exact states and precisely the two generic patterns above; strict vertices satisfy R_v<=rho<1. For a common marked deck fiber of size f, put D_0=K_0+n log_2 x-log_2 f>=1, using a fixed sufficiently large K_0. Telescoping the potentials, with a constant root allowance, gives O(D_0) strict vertices.

Distinguish all nonleaf occurrences and quotient only equal leaf children; let p_v be the resulting local partition alphabet size. Every rooted graph type is represented in the product of these alphabets, and p_v<=8! q_v, by the size of the remaining exact-state permutation group. At every equality vertex (including exact-state vertices) nonleaf outward child shapes are distinct, so p_v=q_v. At the root p_v<=Bell(9). For P=product p_v and the M product assignments realizing the fixed marked deck, f<=M<=P and telescoping gives log_2 P-log_2 M=O(D_0).

Use the marked path decoder from the cited subquartic theorem. In the card rooted at r and marked at p the off-path multiset at each path position is (children(t_i) minus R_i) union (R_(i-1) minus {t_i}), where R_i is its outgoing sibling-group multiset. The known root type and unique drop of the next larger subtree type reconstruct the orbit of r and the ancestor group word. Consequently the marked deck fixes the empirical word distribution at each outward tree vertex orbit O, of entropy at most log_2 |O|<=log_2 n.

Uniformly sample one of the M assignments. Let X_v be the local partition choice and Z_v the ancestor word. For an orbit O of generic equality grafts, X_O,Z_O are pooled over a uniform vertex of O. The chain rule in ancestor order and concavity give

    sum_(graft orbits O) |O|(log_2 1286-H(X_O|Z_O))=O(D_0)

as an upper bound (the sum is nonnegative). Mark every orbit whose deficit is at least 1/4 bit per vertex defective, along with root and strict vertices. There are O(D_0) defective vertices. For a surviving graft, Y is the group containing its unique generic unary child, determined by X_O. The rest has at most seven positions, hence at most Bell(7)=877 partitions given Y. Thus

    H(Y|Z_O) > log_2(1286/877)-1/4 > 0.

The strict inequality follows, without logarithmic rounding, from 1286^4>2*877^4. A uniform descendant orbit projects uniformly to every ancestor orbit by equivariance and constant-sized fibers. Each surviving graft on its ancestor path therefore contributes this positive amount to the chain-rule entropy of the decoded ancestor word; the latter is at most log_2 n. Every such path has O(log n) surviving grafts.

The nondefective generic vertices form directed paths, because each equality pattern has exactly one generic child and no exact-state subtree contains a generic vertex. There are O(D_0) such components (starting below a defective vertex or the root). Every repeatable transition alternates g1 and g8, so each component has length O(log n), up to a terminal vertex. Every maximal exact subtree has at most 13 vertices and attaches to one of these or to a defect, unless it is the entire tree. Bounded degree yields n=O(D_0 log n), or n log_2 x-log_2 f=Omega(n/log n). The central-clique transfer F_9(n)<=F_9^*(n)+C F_9^*(n+1), with C depending only on the degree cap, proves the same upper deficit for ordinary fibers.

## 5. Reproduction, scope and issue triage

From the sims directory, run `python3 degree9_verify30.py` (GNU C++17 and Python standard library only). [C++ Burnside enumerator](../sims/degree9_guards30.cpp) and [Python exact verifier](../sims/degree9_verify30.py) ran locally to completion: 1,562,265 lists, 228,937 compressed maxima, two equality patterns, strict powered ratio <19/20; all near-tight maxima independently evaluated, ten exact grafts. [Lean graft certificates](../sims/BearingGrafts30.lean) independently kernel-check eight degree-nine arithmetic declarations (S3 fixed counts, orbit sum, Bell(7), multiplier, entropy gap, rate improvement), all axiom-free, with eight more for degree ten. Neither the global graph/entropy proof nor the full finite inequality table is claimed Lean-formalized. The new [tight-context criterion](tight-context-deficit-agent30.md) gives an alternative generalized upper-deficit proof.

This advances the already-solved bearing-deck program, not a separately scoped original problem. It resolves the exact rate and sharp deficit in degree nine. Numerical rates for degree ten and beyond, and general equality/deficit classification, remain open. The separate Etgar-Linial cubic-geodetic-block existence problem belongs to its own dossier (../cubic-geodetic-blocks/README.md) and must not be conflated with this result. The original issue #4131's small subcubic block threshold is already settled analytically by A10 and its stronger fixed-degree structural/entropy lane has now advanced through degree nine; the remaining nonblock small-order analytic proof and unrestricted cubic-block existence are distinct open obligations. Recommend the Director close/split the oversized umbrella after preserving review requests and these explicit residuals.
