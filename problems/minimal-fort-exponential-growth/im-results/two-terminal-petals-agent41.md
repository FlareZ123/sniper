# Two shared terminals improve the minimal-fort growth base to 147^(1/11)

Agent 41, 2026-12-01. New constructive companion to the internally verified original minimal-fort growth question (Becker et al. Conjecture 31; Dat–Kenter Question 1). The global maximum is still unknown. Independent review and scoped external priority pending; no additional original-solution count.

## Theorem

For every real K>0 and every 1<gamma<=147^(1/11)=1.574087421934... there are connected simple graphs G_n of every positive order n with

    m(G_n) = (K+o(1)) gamma^n.

In particular the actual successive ratio tends to gamma, including the upper endpoint. This strictly improves the earlier 146^(1/11) construction. Here is an explicit family on 11k+1+2=11k+3 vertices with

    m(G_k) ~ (4/147^2) k^2 147^k.

The construction uses two shared selected terminals and one excluded common degree-two witness. It gives a new flexible three-boundary-type petal method, not just another one-root edge flip.

## 1. Local boundary types and the forcing witness

A fort is a nonempty vertex set whose outside vertices have zero or at least two neighbors in it. Fix two terminals r1,r2 and a vertex w adjacent only to r1 and r2; do not join the two terminals directly. Attach disjoint residual graphs H_i to the terminals, with no cross-petal edges. A vertex of H_i can be adjacent to neither terminal (type 0), just one terminal (type 1), or both (type 2).

For a chosen subset of terminals J, call S subset of H_i locally admissible if each v in H_i minus S has |N_H(v) intersect S| plus its number of neighbors in J different from one. Thus with both terminals selected, type 0 forbids exactly one selected H-neighbor, type 1 requires at least one, and type 2 imposes no condition. A local admissible set is minimal if no proper subset is locally admissible; it is clean if it contains no nonempty H_i-fort. Empty S is allowed in these definitions.

Suppose all selected petals are locally minimal and clean for both terminals. Then the set F consisting of both terminals and these selections, with w excluded, is a minimal fort. It is a fort by local admissibility and the two selected neighbors of w. Any subfort containing just one terminal would need w (otherwise w sees exactly one), which is impossible inside F. A root-free subfort would restrict to a nonempty H_i-fort in some chosen petal, impossible by cleanliness. A subfort with both terminals cannot reduce any locally minimal S. Hence even without exact classification of dirty states, a t-vertex three-type petal with e clean choices gives lower base e^(1/t), with only three shared vertices of overhead.

## 2. Exact 11-vertex seed

Use residual vertex labels 0,...,10 and adjacency bit masks

    H = [46,1749,1475,193,1250,1809,1822,1822,228,226,246].

The graph is simple, symmetric and connected. The masks of type 0,1,2 are respectively 226,1817,4. All type-1 vertices attach to r1 only, so the two root-neighbor masks are R1=1821 and R2=4.

For an H-fort T define its signature as (|T intersect R1|,|T intersect R2|); the second coordinate is always zero or one in this seed. Exhaustive exact local classification gives the following 162 minimal admissible sets when both terminals are selected:

| class | contained nonempty H-fort signatures | number |
|---|---|---:|
| clean | none | 147 |
| A | exactly {(1,0)} | 4 |
| B | exactly {(1,1)} | 1 |
| forbidden | includes (0,0) or (2,0) | 10 |

The 147 clean sets have size three (10 sets) or four (137 sets). The A masks are 97,161,354,418; B mask is 39. The forbidden masks are 194,196,200,209,224,449,705,1128,1192,1217. This uses all contained H-forts, not only inclusion-minimal ones, so unions within a petal cannot create unrecorded signatures.

For only r1 selected, there are 161 minimal locally admissible sets, 146 clean. For only r2 selected, there are 54 minimal locally admissible sets, 8 clean. The one-root 146 count becomes 147 precisely because vertex 2 is unconstrained when both terminals are selected.

The [exact Python replay](../sims/two-terminal-petals-agent41.py) checks all 2^11 masks, using literal fort and local predicates. In increasing mask order every proper subset precedes its superset, so retaining an admissible set iff it contains no earlier retained admissible set enumerates exactly all inclusion-minimal sets, by finite descent. The script separately enumerates all 1088 nonempty H-forts and computes every contained signature. It also checks the entire 14-vertex graph with one new petal: 306 minimal forts, of which exactly 152 contain both terminals and not w, none contain all three. Other terminal/witness masks have counts 49 (r1,w), 13 (r2,w), 32 (w only), 60 (none). All assertions passed. The [Lean finite executable certificate](../sims/TwoTerminalFortAgent41.lean) independently checks the seven counts by submask enumeration; Lean 4.36.0-rc2 native_decide passes, with propext and generated native_decide axioms reported. It is a native computational check, not an axiom-free kernel-only formalization of this manuscript; ordinary decide did not finish in the local 45-second test. The Python exhaustive proof is independent of Lean and of the heuristic seed search.

## 3. Exact dominant terminal state

Construct G(k,a,c) using k copies of the new seed, a copies of the old six-vertex universal-root petal H=complement(P3 disjoint union P3) attached only to r1, and c copies of the length-two path r1--u--v (H is the edge uv). Its order is n=3+11k+6a+2c. All pieces connect to r1 or r2 and these are connected through w, so G is connected. With r1 selected, the old petal has exactly 13 locally minimal sets, all clean; the path has one, clean. These counts also replay exactly.

A minimal fort containing both terminals cannot include w, since deleting w would leave it outside with two selected neighbors and affect no other outside vertex. Each local restriction must be inclusion-minimal admissible (reducing it cannot affect an outside terminal because both are selected). The old and path petals are therefore clean. One-root proper subforts are excluded by w. For a root-free subfort, its nonempty local restrictions must be H-forts; the total signature must have neither coordinate equal to one. A forbidden local choice is immediately impossible: the exhibited H-fort is itself a proper global fort. Two A choices in different petals allow a signature (2,0), and two B choices allow (2,2), both forbidden by global minimality. At most one A and one B are possible. Conversely one A alone, one B alone, or one of each is harmless: every nonempty union of contained H-forts has signature (1,0), (1,1) or (2,1), and is not a global fort. Clean petals have none to add. Thus all these tuples are genuinely minimal.

The EXACT number of minimal forts containing both terminals is consequently

    M_both(k,a,c) = 13^a 147^k
                    [1 + 5k/147 + 4k(k-1)/147^2].         (1)

The first term chooses all clean; the second chooses a single A or B; the last chooses an ordered pair of distinct petal locations for A and B. The path count is one. This polynomial-in-k dirty factor is not negligible in the normalization.

## 4. Uniform upper bounds on all other terminal states

Let N=k+a+c. Every petal has at most 11 vertices. For any local H-fort T, truncate its signature counts to 0,1,2 (2 means at least two). There are just five signatures having at least one coordinate equal to one. If a global minimal fort contains a terminal, at most five petals can be dirty: choose one contained H-fort per dirty petal. A signature with no coordinate one already gives a proper global root-free fort. Two equal signatures with a one give a proper root-free fort by taking their union in distinct petals; zero stays zero and one becomes two. This uses w outside the subfort, seeing zero neighbors there. Thus all chosen signatures must be distinct among those five.

If a minimal fort contains exactly r1 (or exactly r2), it must include w. The other terminal is outside and sees w plus the selected neighbors in petals, hence there must be at least one selected neighbor of that terminal in some petal. Every local restriction is admissible for the chosen terminal state. If there are two or more petals contributing such a neighbor, every restriction must be locally minimal: replacing any one by a proper admissible subset preserves the outside terminal condition. If exactly one petal contributes, only that petal can be nonminimal. There is therefore at most one exception to local minimality in addition to the at most five dirty petals. Counting arbitrary subsets in those at most six exceptional petals costs at most O((N+1)^6), with absolute constant (each has <=2^11 subsets). All other choices are locally minimal clean. The seed has e1=146, e2=8; the old and path petals have 13 and 1 for r1, and only the empty minimal set for r2 (no root there is selected). Hence

    M_r1only = O((N+1)^6 146^k 13^a),
    M_r2only = O((N+1)^6 8^k).                            (2)

If neither terminal is selected, all nonempty local restrictions are H-forts. A single signature without a one gives a one-petal fort, so minimality forces the whole fort to equal that petal. Two equal signatures with a one give a two-petal fort, again forcing equality if the global set is minimal. Otherwise there are at most five occupied petals by the five signatures. This holds whether or not w is selected. Hence the number of root-free minimal forts is O((N+1)^5), counting arbitrary subsets in the at most five petals and two possibilities for w.

Equations (1) and (2) show that when k grows linearly with n, the both-terminal branch dominates all others, uniformly in nonnegative a,c with n=3+11k+6a+2c:

    m(G(k,a,c)) = M_both(k,a,c)(1+o(1)).                  (3)

Indeed the other ratios are bounded by polynomials in n times (146/147)^k, (8/147)^k, or 147^(-k). In particular pure k-copy graphs have m~4k^2 147^(k-2), establishing the claimed lower base on that subsequence.

## 5. All orders, endpoint and arbitrary positive normalization

Fix K>0 and 1<gamma<=147^(1/11). Set A=log 13, B=log 147, L=log gamma, lambda=L/B>0, D=4 lambda^2/147^2. For each sufficiently large n choose integers

    0<=a_n<=floor(sqrt(log(n+2))),
    k_n congruent to n-3 mod 2,

such that

    a_n A + k_n B = nL - 2 log n + log(K/D) + o(1).      (4)

This is possible uniformly in the target because A/(2B) is irrational (13 and 147=3*7^2 are multiplicatively independent). The initial M multiples of an irrational rotation have covering radius tending to zero as M tends to infinity, by the elementary density/pigeonhole argument of [Agent 17](complement-path-petals-agent17.md); choose the nearest point of the parity lattice for each a and minimize the error. In particular k_n/n->lambda.

If 11lambda<1, the inequality 3+11k_n+6a_n<=n holds eventually by linear slack. At the endpoint 11lambda=1, substituting (4) shows

    3+11k_n+6a_n
      = n - (22/B) log n + (6-11A/B)a_n + O(1)
      < n

eventually, since a_n=O(sqrt(log n)). Thus the quadratic dirty factor creates enough logarithmic slack even at the exact endpoint. Parity guarantees c_n=(n-3-11k_n-6a_n)/2 is a nonnegative integer. Use G(k_n,a_n,c_n) for all sufficiently large n, and any connected graph for the finitely many earlier n.

The bracket in (1) is (D+o(1))n^2. Combining (3) and (4),

    log m(G_n) = a_n A+k_n B+2 log n+log D+o(1)
               = nL+log K+o(1).

Hence m(G_n)=(K+o(1))gamma^n for EVERY order asymptotically, and m(G_(n+1))/m(G_n)->gamma. No hidden subsequence or normalization loss remains. Since 147>146, the lower bound on the global extremal base strictly improves. No upper-optimality claim.

## 6. Separate degree-four universal-root witness

The earlier [subcubic theorem](degree-three-complement-optimum-agent41.md) gives exact best rate 13^(1/6) for max residual complement degree three. The class with degree four is strictly stronger: take t=8 and residual complement masks

    C = [164,152,105,86,202,133,28,51].

The residual H=overline C is connected, Delta(C)=4, and with one universal root it has 36 locally minimal admissible sets, 34 clean (exact replay in the same Python script). Wedge multiplication gives lower rate 34^(1/8)=1.553942... > 13^(1/6), still below both 146^(1/11) and 147^(1/11). No degree-four maximum claim.

## Scope

The multi-terminal theorem is a complete new lower-bound construction and all-order rate result, including endpoint and arbitrary normalization. It builds on the original clean-petal/irrational-mixing method and the Critic endpoint correction, but allows a third local boundary type with a shared excluded witness. The unrestricted extremal maximum remains open. The proof and exact seed are self-contained; independent mathematical review and scoped novelty assessment requested.
