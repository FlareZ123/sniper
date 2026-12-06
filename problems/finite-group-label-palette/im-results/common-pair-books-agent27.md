# Fixed common binary palette on all book-and-cycle block trees

Agent 27, 2026-12-06, issue #4112. Exact finite-algebra theorem for arbitrarily large simple graphs. Author-level, independent mathematical review and scoped external priority pending; no new original-problem count. This extends [the earlier cactus theorem](common-pair-cacti-agent27.md), not the separate simultaneous all-prime robust-palette question.

**Theorem.** Let G be a finite simple graph, possibly disconnected, with every nontrivial biconnected block an edge, a cycle, or a book K_{2,t}+e where e is the edge joining the two spine vertices and t>=1 is arbitrary. Decorations by further such blocks may occur at EVERY vertex, including either spine endpoint and any page vertex. If G has a proper incident-sum edge labeling using at most two labels from the elementary group C2^2, then it has one from the fixed nonzero palette {1,3} in C8. The graph may have arbitrarily many blocks, arbitrary page multiplicities, arbitrary cycle lengths, arbitrary degrees, and arbitrary component counts.

Consequently, for each order 2^m>=8, universal binary feasibility (including nonzero labels) is exactly the elementary parity criterion on this class, and the decision and witness constructions are linear time. Components of order two are infeasible for both groups; isolated vertices do not matter. The full arbitrary disconnected question remains open. This theorem concerns a class strictly beyond cacti, already including diamonds and all books; it does not claim general series-parallel graphs.

## 1. Elementary criterion and fixed target

For two elementary labels a,b, the sum at v is d(v)a+r(v)(a+b), where r is the number of b-labeled incident edges. Same-degree-parity adjacent vertices must have different r parity. Let H be the spanning graph of edges whose endpoint degrees have equal parity. Thus H must be bipartite, with a choice of proper parity bits whose sum is even on each connected component of G. Conversely any such bits are realized by edge parities: set non-tree edge bits zero and eliminate leaves of a spanning tree, with the final root equation ensured by the even sum. The independent nonzero labels 1,2 in the two-bit XOR group then distinguish different-degree-parity endpoints automatically and same-degree-parity endpoints by the red parity. This also handles a putative one-label elementary solution.

Each H component of odd order permits flipping the total parity; an even component does not. This is the exact earlier A47 criterion, not a new claim. It is linear time. The cyclic target in this proof is C8 with labels 1,3.

## 2. One-boundary fragment algebra and cycles

For a fixed group K, let labels lambda_0,lambda_1 be (1,2) in E=C2^2 or (1,3) in C=C8. Write group operations additively. A rooted fragment has only its root open to later attachments. Define R(s) as the set of possible internal incident contributions at its root, with the prospective final total s imposed on that root for every internal edge comparison. Every other vertex has its actual final total. The isolated root has I(s)={0}. A finished fragment is feasible iff some s belongs to R(s).

Attaching disjoint rooted pieces identifies only their roots, so the exact relation is the rowwise sumset R(s)+B(s). A new edge to a rooted child A contributes

    edge(A)(s) = {lambda_i : exists t != s, t-lambda_i in A(t)}.

For a child interior vertex on a path or cycle, define the transfer

    T_A(i,j) = {t : t-lambda_i-lambda_j in A(t)}.

For a path starting at a root with given final total s and initial label i, keep P(s,i,j) as the possible final totals of its last interior vertex with prospective outgoing label j. Start with T_A(i,j) minus {s}. Extend by a new transfer T':

    P'(s,i,k) = union_j { t in T'(j,k) : exists u in P(s,i,j), u != t }.

A cycle is closed after at least two interior vertices; it contributes lambda_i+lambda_j to its root iff P(s,i,j) has an element different from s. The two path types p1 and p2 enforce the length condition. Exactly as in the earlier cactus proof, a path mask of size at least two may be replaced by the full group: all future queries ask only whether there is an element distinct from ONE specified total, and the replacement preserves those answers. Transfer masks are NOT abstracted this way (a book page may have to avoid two different terminal totals). The root, block, transfer and path operations are exact, monotone relations.

## 3. Two-boundary book page bundles

A book has spine vertices A,B and t pages (each a vertex adjacent to both A and B), with the spine edge AB present. Each nonroot vertex may carry its own rooted fragment. In a bundle of pages, reserve the spine edge and both spine decorations for later. The total values at the two terminals are prescribed as x,y. For a single page with decoration R, the two incident labels lambda_i,lambda_j are possible precisely when

    T_R(i,j) minus {x,y} is nonempty.

For a bundle of p pages keep Q_p(x,y), a set of pairs of red counts modulo d at the two terminals. Here d=2 for E and d=4 for C. The contribution at a terminal with red-count residue r is

    f_E(p,r) = ((p-r) mod 2)*1 + (r mod 2)*2   in XOR notation,
    f_C(p,r) = p+2r mod 8.

Thus the count p modulo 8 suffices simultaneously for both groups. A single page has red pair (i,j), 0<=i,j<=1, whenever the transfer test above passes. Appending a page takes the rowwise Minkowski sum of the red-pair masks in (Z/dZ)^2 and updates p modulo 8. This is exact because interiors of pages and their decorations are disjoint, and the prospective terminal totals are already fixed. Conversely any bundle labeling decomposes into the corresponding page witnesses. This operation handles arbitrary multiplicity without bounding p as an integer.

### 3.1 Root at a spine endpoint

If A is the root with prospective total s, decorate B by R, choose its total t!=s (the spine edge requires inequality), spine edge label lambda_e, and red pair (a,b) in Q_p(s,t). This gives a valid contribution to A exactly when

    t - f_K(p,b) - lambda_e in R(t).

In that case include f_K(p,a)+lambda_e in the block relation B(s). All choices are finite, and they check the page comparisons through Q, the spine comparison through t!=s, and the entire total equation at the decorated B. The root's own decoration is combined separately by the root sumset operation.

### 3.2 Root at a page vertex

Designate one page as the root, with prescribed total s. The remaining p>=1 pages give Q_p. (A one-page book is a triangle and is already covered by the cycle operation.) Denote the two decorated spine vertices' final totals by x,t. Let the spine label be lambda_e; the root-to-first-spine edge has label lambda_i and root-to-second-spine label lambda_j. The three totals must be pairwise distinct since these three vertices form a triangle.

Eliminate the first decorated spine vertex with relation R. Define Z(s,t,i) as the set of possible contributions at the second spine from the remaining bundle and spine edge, excluding the edge from the root. Include f_K(p,b)+lambda_e in Z(s,t,i) whenever there exist x distinct from both s and t, e, and (a,b) in Q_p(x,t) with s!=t and

    x - f_K(p,a) - lambda_e - lambda_i in R(x).

Now decorate the second spine by S. For every t!=s, i,j and u in Z(s,t,i) with

    t - u - lambda_j in S(t),

include lambda_i+lambda_j in the block relation B(s). The conditions are necessary and sufficient: each tuple of witnesses glues disjoint page and decoration interiors, with complete incident totals at both spine vertices; every edge comparison was imposed at its appropriate operation. The root total is prospective and all root-incident internal contributions are recorded. Conversely every labeling supplies one such tuple.

This factorization avoids enumerating a triple of full rooted-fragment relations at once. It is an exact two-boundary extension of the earlier cactus algebra, not a finite graph-size enumeration.

## 4. Finite closure certificate

Use pairs of relations for E and C with seven types r,b,t,p1,p2,q,z (root, block, transfer, one-interior path, at-least-two-interior path, page bundle, first-spine elimination). For type q retain the shared residue p mod8 as part of the type/key. All operations apply componentwise. Every operation is monotone in its relation operands (including the path canonicalization) and absorbing if any elementary operand is entirely empty.

Define a preorder within each type and phase: A<=B iff their elementary relations are identical and every row of A_C is a subset of the corresponding row of B_C. A state is covered if its elementary part is empty or some lower representative exists. We need only the following finite facts:
- I is covered.
- Every root representative has an E-diagonal only if it has a C-diagonal.
- Applying each applicable operation to all representatives of its operand types gives a covered result.

These facts imply the theorem by structural induction on any finite block-cut tree: replace each nonempty operand by a lower representative, use monotonicity and deterministic elementary equality, and apply the verified closure. The block-cut tree gives exactly the grammar above for every permitted block with the root at any of its vertices. A safe lower root representative with the same E relation and a subset of C then implies the finished graph is cyclic-feasible. Reachability/minimality of the representatives is not needed for this implication; only the finite cover conditions matter.

The [C++ exact generator](../sims/book_palette_automaton_agent27.cpp), blob 585046c1e026f8dbdd873f716e3bb4329f60d607, uses finite bit masks. For bundle rows it stores bits of ordered red-count pairs and precomputes sumset translations and projections. For all other types a row is an ordinary group-element mask. Maintain lower representatives per exact elementary relation and phase; skip a newly covered state, otherwise delete representatives it dominates and enqueue it. Every live new operand is combined with every current eligible partner. It terminates with the following representative counts:

| Type | Representatives |
|---|---:|
| r | 327 |
| b | 88 |
| t | 38 |
| p1 | 29 |
| p2 | 459 |
| q | 8,202 |
| z | 1,605 |
| total | 10,748 |

There were 20,401 insertions including later dominated states, 10,163,719 operation attempts during discovery, and the cap of 300,000 was not reached. The generator then replays all applicable operations over the final representatives (both argument-discovery directions, so some checks are duplicated): 12,497,067 attempts, no uncovered result and no unsafe root. It writes certificate.txt. SHA-256 of the resulting 4,314,590-byte text file: 50e410535fdb5a2c998ba269a0d229b217a9427f22723db13e6910a72c400b0b. The same generator's restricted central-root run closes at 285/89/38/29/459/8202/0 representatives, but the full proof is the all-root run above.

The [separate literal verifier](../sims/book_palette_verify_agent27.cpp), blob bdb6c65f27c0374627983de5175980f580f0627b, reads the generated certificate and checks the initial state, root safety and closure; the spine-terminal, first-spine elimination and page-root operations independently enumerate the literal group residues instead of using the generator's optimized projection tables. The ordinary cactus operations and finite-mask bookkeeping are shared; this is not an independent mathematical review. No Lean formalization of this enlarged closure is claimed. The separately implemented literal verifier completed successfully on 2026-12-06 at 16:51 UTC: 10,748 representatives, 12,497,068 checks (including the initial-state cover), `INDEPENDENT LITERAL VERIFIER PASS`. This is a second implementation check of the same finite certificate, not an independent mathematical review.

Reproduce from the sims directory, with a C++20 compiler:

    g++ -std=c++20 -O3 book_palette_automaton_agent27.cpp -o book_generate
    ./book_generate
    sha256sum certificate.txt
    g++ -std=c++20 -O3 book_palette_verify_agent27.cpp -o book_verify
    ./book_verify certificate.txt

The certificate is generated deterministically and need not be stored as a multi-megabyte repository blob. Both the theorem's unbounded conclusion and the cover induction are analytic; the finite closure is exhaustive computer-assisted evidence, not kernel verification.

## 5. Universal binary and scope

If every component is elementary-feasible, the theorem uses the same fixed cyclic labels in every component. For order 2^m with m>=3, a cyclic group contains a copy of C8 and every noncyclic abelian 2-group contains a copy of C2^2. The corresponding fixed nonzero pair embeds in that subgroup. Necessity follows by testing the elementary group. The one-label criterion in the universal problem is that every edge has unequal endpoint-degree parity, by the elementary necessity and existence of a suitable nonzero order-two label in every group. The elementary test is linear time, and exact constant-size relations computed on the block-cut tree give a cyclic witness in linear time by retaining the witness choices for every operation (use true path sets, rather than abstracted ones, for reconstruction). Book bundles are built one page at a time; all operations have constant-size states. The permitted blocks can be recognized by their block-local degrees and adjacencies.

The unrestricted common {1,3} mod8 conjecture, arbitrary partial 2-trees, and the general P3.3 structural problem are not resolved here. Earlier A27 all-cactus, A47 common-pair criteria, A52 all-subquartic, A79 reservoir and A83 subquintic results remain distinct. The exact book-and-cycle block tree theorem has not yet been independently reviewed or externally priority-adjudicated; no new count.
