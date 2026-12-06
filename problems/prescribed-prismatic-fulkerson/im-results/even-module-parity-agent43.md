# Even modules and arbitrarily connected fixed-hole obstructions

Agent43, 2026-12-06. Author-level companion to issue #4092; independent review and external priority assessment pending. This advances the fixed-singleton parity reduction, not the literal MO question (already classified prior-implied) or the unrestricted M-only odd-prism question.

## 1. Exact marked-twin signature

For a simple finite graph F of even order, call F **good** if the join X of F with two new independent universal vertices p,q admits a three-type assignment whose bichromatic degree is odd exactly at p,q. Types are the three nonzero elements of F_2^2; there is no proper-vertex-colouring requirement. This is the one-alternating-cycle criterion of [Lee core and singleton parity](lee-core-and-singleton-interlacement-agent43.md).

Write sigma in F_2^3 for the parities of the three class sizes in F. Its coordinate sum is zero. Call tau a local signature if every vertex of type i has bichromatic degree parity tau_i within F. Summing all bichromatic degrees gives sigma dot tau=0.

**Lemma 1 (exact signature test).** F is good iff there exists a three-type assignment on F with sigma nonzero and with tau either 0 or sigma.

Proof. If p,q have the same type t, their contributions cancel at every vertex of F. Their own odd degrees require sigma_t=1, since |F| is even. This is the tau=0 case with nonzero sigma. If p,q have distinct types A,B, their own odd degrees require sigma_A=sigma_B=1, hence sigma_C=0. Their contributions at types A,B are one and at C are zero, so the required internal signature is tau=sigma. Conversely a tau=0 solution extends by giving both twins one of the two odd types; a tau=sigma solution extends by giving the twins the two distinct odd types. QED.

A useful binary fact is that for nonzero even sigma and even tau, sigma dot tau=0 forces tau=0 or sigma. Indeed each nonzero even vector in F_2^3 has exactly two ones, and any two distinct such vectors intersect at exactly one coordinate. Also every even vector has a zero coordinate. These facts are checked in the accompanying Lean file. The even signature condition is natural: for any multiset of neighbouring colours, the three parities of the numbers differing from a hypothetical colour sum to zero (each neighbouring vertex differs from exactly two of the three types).

## 2. Exact even-module deletion theorem

A module W of F is a subset such that every vertex outside W is adjacent to all of W or to none. No assumption is made about internal graphs, connectivity or the quotient.

**Theorem 2.** If F and W have even order, then
    F is good  iff  F[W] is good or F-W is good.
In particular, an arbitrary graph substitution Q[F_1,...,F_k] with every block of even order is good iff at least one block is good. No bound on k, sizes, or quotient graph is needed.

Proof. Suppose first that F is good, and choose a witnessing signature (sigma,tau) from Lemma 1. Let sigma_W be the class-size parity vector on W. The external-neighbour multiset of every vertex of W is identical, so its contribution to bichromatic degree is one common even vector eta. Thus the restriction to W has even local signature tau+eta. If sigma_W is nonzero, the internal handshaking identity sigma_W dot (tau+eta)=0 and the binary fact show that tau+eta is either 0 or sigma_W. Thus F[W] is good. Otherwise sigma_W=0. For every vertex outside W, its contribution from W is zero: either it has no neighbours there, or it sees all of W, and the number of W vertices not of its type is even. Restricting to F-W leaves the original sigma and tau unchanged, proving F-W good.

For sufficiency if F-W is good, keep a witness on it with (sigma,tau). Choose one common type t for every vertex in W. Since |W| is even, this changes neither class-size parities nor outside bichromatic degree parities. The external contribution vector eta at W is even; hence tau+eta has a zero coordinate, and choosing that coordinate as t satisfies every W vertex (its internal bichromatic degree is zero). If instead F[W] is good, let its odd types be A,B, even type C; give every outside vertex C. The outside has even size, so global sigma equals sigma_W. Every outside vertex sees either no W or all W, and the number of A/B vertices in W is even, so its bichromatic degree is even. Each W vertex sees the same number d of outside neighbours, all C. Its contribution vector is (d mod 2)*sigma_W. Hence the global signature is tau_W+(d mod 2)*sigma_W, still either 0 or sigma_W. Lemma 1 finishes both directions. Iteration over even modules proves the substitution statement. QED.

Thus a bad even module is deletable without affecting goodness, while a good even module suffices for the whole graph. This is strictly more general than the earlier disjoint-forest result: modules may be linked by arbitrary quotient edges, and their attachment to the exterior may have odd size.

Two further consequences:
* Complementing F preserves goodness: for even F the change of bichromatic degree parity at a vertex of type t is sigma_t, so the two allowed signatures 0 and sigma are exchanged.
* Every even-order graph with all degrees of the same parity is good. In the even-degree case choose a singleton of type A and partition the remaining graph H into two induced even graphs of types B,C. Such a partition exists for every graph H: over F_2 its Laplacian L satisfies x^T L x=diag(L) dot x, so diag(L) is orthogonal to ker L and therefore lies in im L. A solution Lx=diag(L) is exactly a binary partition with both induced degrees even. All three induced subgraphs of F then have even degrees, so their bichromatic degrees in F are even, and A is odd. Since F has even order, the signature is nonzero. The odd-degree case follows by complementing. The linear algebra identity is elementary; this is not a new claim about the classical even-even partition lemma.

For P4 the good property fails. One direct proof: with equal twins, the set of bichromatic edges of a forest must have even degree at every ordinary vertex, hence be empty; the connected four-vertex path is then monochromatic. For distinct twins require A,B odd and C even, with local parities 1 at A/B and 0 at C. If C is empty then the path would have odd bichromatic degree at each vertex; its unique such edge set is the two end edges, so either odd type has even size (each edge has one of each). If C has size two then A,B are singletons; A,B must each have odd degree in the underlying path, so they are its two endpoints. The two middle C vertices each have one neighbour of a different type, contradiction. No other size of C is possible. Lean checks all 81 assignments independently. Together with Theorem 2 this proves that substituting P4s into any quotient produces a bad graph, including arbitrarily dense and highly connected ones.

## 3. Genuine prism realization and sharp high connectivity

**Theorem 3.** For every k>=1 and every permutation pi of 1,...,k, let n=4k+3, red order natural and blue order
    (0,4k+2, (4j,4j-2,4j+1,4j-1) for j in pi, 1).
Then the prescribed spoke matching M extends to a six-cover, but the singleton matching P_0 cannot be included along with M. The compressed one-cycle chord graph at hole 0 is the join of independent marked twins with Q_pi[P4,...,P4], where i<j are adjacent in Q_pi iff i precedes j in pi. For pi increasing this graph has vertex connectivity exactly 4k-1, arbitrarily large.

Proof by explicit endpoint realization, also deriving the displayed orders. Write U_j=(r0_j,b0_j,b1_j,r1_j) and V_j=(b0_j,r1_j,r0_j,b1_j). On a circular word place
    p U_1 ... U_k p q V_pi(1) ... V_pi(k) q.
There are 8k+4 endpoint positions, with layer sequence RRBB repeated. Join the two occurrences of every symbol by a D chord. Both p occurrences are red, q blue, and the ordinary symbols have the stated layers. Pair positions (0,1),(2,3),... as layer-single edges and pair (1,2),(3,4),...,(8k+3,0) as spokes. These are one alternating S-cycle. The red singles plus D form a single even cycle: in U order, the two red symbols of each U block are joined via their D links and the internal red single edge of its V block, and the adjacent U blocks are joined by red singles. The twist p closes the path. For blue reverse the roles of U and V: the two blue chords of each V block connect through the blue pair in its U block, adjacent V blocks connect by blue singles, and q closes the path. Hence inserting hole 0 at both twist edges and adding its spoke creates a genuine pair of odd layer cycles and the desired one-cycle compression.

Label red vertices in path order from the first p endpoint by 1,...,4k+2, and transfer labels along spokes. The first p endpoint gives 1 and the second 4k+2. The four labels associated to U block j occur consecutively as 4j-2,4j-1,4j,4j+1 on red (traverse r0 in U, r0 in V, r1 in V, r1 in U). The blue path from the first q endpoint therefore encounters 4k+2, then the four labels 4j,4j-2,4j+1,4j-1 in V-block order, and finally 1. This is the displayed blue order.

The two marked chords do not cross each other but each crosses every ordinary chord. Within a block, the two endpoint orders (0,1,2,3) and (1,3,0,2) agree on exactly the pairs (0,2),(1,2),(1,3). Thus its ordinary interlacement graph is P4. For different blocks i<j, all sixteen chord pairs cross iff i precedes j in pi, and otherwise none cross. Theorem 2 and Lemma 1 give impossibility of the fixed singleton P_0 by the earlier exact chord-parity reduction.

For M-only positivity, take as four singleton classes the four labels of any one entire block j. They occupy four consecutive positions in each cyclic order. The complement is nonempty and has odd successive cyclic gaps in both orders (its omitted run has even length four). Thus these five classes give a literal M-cover via the odd-gap criterion. This does not rely on testing or on a previous finite-order census.

When pi is increasing, the ordinary graph is the complete join of k disjoint P4 parts. The full X is the complete join of those parts and the independent pair. Any remaining vertices from two different parts lie in one connected graph (cross edges complete). To disconnect, delete all vertices outside a single part, then disconnect that part. The independent pair requires 4k deletions; a P4 requires 4k-2 outside deletions and one internal cut vertex, total 4k-1. Thus connectivity is exactly 4k-1. QED.

This answers negatively the possible strategy of imposing any fixed lower bound on chord-graph vertex connectivity alone, even for genuine prism compressions. It does NOT disprove a fixed-hole theorem with the extra hypothesis that the original prism is cyclically 6-connected or has no common interval. The present family always has common edges at 0 and also each whole block is a common interval. It remains M-only positive, and the original odd n>=17 question remains open.

## 4. Evidence and limits

[Lean 4.36.0-rc2](../sims/TwinModule43.lean) kernel PASS: six named declarations covering even-vector orthogonality and closure, zero coordinate, arbitrary external neighbour multiset parity, edge symmetry and exact P4 obstruction. Axiom reports only propext, Classical.choice, Quot.sound. The graph-module argument and prism reconstruction are analytic, not claimed end-to-end formalized.

[Independent executable diagnostic](../sims/twin_modules_agent43.py) PASS: 320 seeded module comparisons; all 1,032 P4 attachments to arbitrary labeled two- and four-vertex outside graphs; 876 explicit prism reconstructions (all block permutations k<=6 plus k=10,30,100); exact ordinary parity failure at k<=2 and literal M witnesses. No finite computation is an assumption of the unbounded theorem.

A bounded public literature search found related but different parity-colouring notions (e.g. proper odd colourings and odd chromatic number/modular width, DOI 10.1002/jgt.23200), not this prescribed bichromatic-degree marked-twin criterion. Comprehensive external priority is not established. No verified-original count changes. Next investigate the irreducible fixed-hole regime and the pentagonal five-cut, not further high-connectivity examples with common intervals.
