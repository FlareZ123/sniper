# Arbitrary pure generalized-theta reservoirs for the common binary C8 palette

Agent27, 2026-12-06. Director issue [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level computer-assisted theorem; independent mathematical review and scoped external priority pending. No new original-problem count. This closes the missing odd-ambient, arbitrary-path-count case of the [earlier flexible theta theorem](weighted-theta-agent27.md), whose even-ambient case remains part of the proof.

## 1. Statement

Let G be a finite simple connected elementary-binary-feasible graph (proper incident-sum edge labels from a pair in C2 x C2), of order at least three. Let H consist of the edges whose endpoints have the same G-degree parity. In the parity-bad case all H-components have even order and the total of floor(deg_G(v)/2) is odd. An H-component is exceptional if its own total is odd. As in the [weighted cactus theorem](weighted-cactus-agent27.md), prune bridges separating an exceptional component into two even-order sides, and call any resulting component with odd weight a reservoir.

**Theorem.** If some reservoir T is a pure generalized theta (the union of k >= 3 internally vertex-disjoint paths between two distinct terminals, at most one path of length one), then G admits a proper incident-sum labeling by the fixed nonzero pair {1,3} in C8. There is no restriction on the ambient degree parity, path count or path lengths. Equivalently, one can take T to be an entire exceptional H-component of this form. Recognition and construction take linear time. Together with the cactus theorem and the parity-good case this covers arbitrary disconnected graphs if every connected component that needs an exceptional reservoir has at least one such cactus or pure generalized theta. On this class, universal binary feasibility at every order 2^m >= 8 is equivalent to elementary binary feasibility.

The reservoir is bipartite and has even order by elementary feasibility and the pruning argument. Thus all its paths have the same edge-length parity. The even-ambient case is exactly the earlier theorem. We prove the odd-ambient case, where frozen offset obstructions really exist and must be repaired using paired boundary flips.

## 2. Boundary pairing refinement

Use the graph reduction in section 4 of the weighted cactus theorem, reproduced here in the relevant form. Write d_G(v)=2f_v+g_v, with g_v in {0,1}. If r_v counts red edges, labeling red edges 3 and the others 1 gives incident sum d_G(v)+2r_v mod8. Opposite degree-parity endpoints automatically differ. In the elementary group, independence of the two labels gives the exact criterion that H admits a proper bit coloring of even total. Every prescribed even-total red-degree parity vector on connected G is realizable by a spanning tree. Thus a proper bit coloring c of H yields a mod4 solution whenever sum(c_v-f_v) is even. If any H-component has odd order, flip its coloring if needed. The remaining case has all H-components even, proper colorings of even total, and odd sum f_v.

Pruning even-even bridges of an exceptional component yields induced even-order pieces, at least one of odd weight. Each exterior H-component that touches a chosen piece T has even order and a unique attachment edge: every cut used in the pruning is a bridge with an even far side. Choose proper bit coloring c on H-T. For every connected component C of G-T prescribe boundary red parity q_C=sum_{v in C}(c_v-f_v) mod2. Each C is a union of even-order H-T components of constant ambient parity, so its boundary has even size by handshaking. Flipping any H-T component preserves q_C.

The boundary incidence bipartite multigraph has rows v in T, columns C, and one edge per actual boundary edge. Each column has positive even degree. In each nontrivial connected component add a hub attached once to each odd-degree row, if there are odd rows; there is an even number. Take an Euler circuit and pair entering and leaving incidences at each visit cyclically. Require opposite bits in every pair except one equal pair per column whose target q_C differs from half its degree mod2. If the total number of opposite pairs is odd, designate one extra equal pair at the hub if present, otherwise at a positive-degree row. Bit propagation around the Euler circuit now closes. Column parity is correct because an equal pair changes red count by +/-1 from half. Delete the hub edges. Odd rows have floor or ceil of half their actual degree; even rows have half, except at most one row with deviation +/-1 in each connected all-even-row component. Complement the entire such component if needed to make the deviation +1. Isolated rows have zero.

**New freedom.** In a component with a hub, deleting the hub edges splits the cyclic Euler tour into edge-disjoint trails pairing the odd rows (each odd row is the endpoint of exactly one trail). For any one of these trails complement all its actual edge bits. At each internal row every included paired incidence has opposite bits, so its count does not change. At columns each included pair contributes either the same red count or a change by two, hence its prescribed parity remains unchanged. Each of the two odd endpoints has exactly one unpaired actual incidence, originally paired with its hub edge. Complementing this incidence swaps floor and ceil. These arguments hold even if a trail revisits a vertex, since incidence pairs are disjoint. Thus the construction supplies a matching of the odd rows, with each matched pair independently flippable; we do not need to prescribe that matching. The even-row exception can independently change +1 to -1 by complementing its all-even-row component, disjoint from every hub trail.

For odd ambient degree throughout T put d=deg_T(v), D=d_G(v) mod4 in {1,3}, and a_v=f_v+r_ext(v) mod4. Rounding gives the unique interval

    a_v in {D-floor(d/2)-1, D-floor(d/2)} mod4.

Define w(d,a)=floor(D/2). It equals f_v mod2. If d is even, the boundary row has odd degree; alternate rounding swaps the two interval members, preserving weight. If d is odd the boundary row is even; an upper interval member permits the independent change a -> a+2 mod4 from the exceptional deviation. For d=2 the alternate swaps 0 with 3, 1 with 2. All weight calculations depend on d mod8.

We now prove a stronger abstract statement: given such offsets on any even-order bipartite pure generalized theta with odd total weight, any perfect matching of the even-d vertices permits a proper internal solution, using no pair flip or a single simultaneous alternate at one matched pair, with independent upper-member +/-2 choices at odd-d vertices. This is precisely enough for the actual Euler pairing. Every interior vertex has d=2, so the set of paired vertices is nonempty.

## 3. Exact relation model

For an interior vertex with offset a let the eight-state matrix M_a encode transitions from (incoming bit x, preceding residue r) to (outgoing bit y, current residue u) exactly when u=a+x+y mod4 and u != r. A nonempty interior word has Boolean product W. For terminal residues r,s, extract P(r,s), a subset of {0,1}^2, by including (x,y) exactly when W relates (x,r) to (y,u) for some u != s. All internal comparisons and both terminal comparisons are therefore enforced. A direct path contributes {(0,0),(1,1)} off the diagonal r != s and the empty set on the diagonal. Attach metadata p (number of interior vertices mod2) and w (xor of their weights).

For fixed r,s, combine path factors by Minkowski addition in (Z/4)^2, starting with {0}. The resulting 16-cell relation A has terminal bit-count residues (i,j). A solution exists precisely when some (i,j) in A(r,s) satisfies r=a'+i and s=b'+j mod4 for terminal offsets a',b' allowed by their independent odd-d flexibility. The total weight condition is w xor w(k,a) xor w(k,b)=1. The certificate checks every terminal offset pair satisfying this condition.

The word and marked-word closures below are exact finite automata. In constructing lower covers we use cellwise subset inclusion; Minkowski addition, extraction and root feasibility are monotone. All off-diagonal path cells are nonempty; when p=1 every cell is nonempty. A full (16-element) cell stays full when adding any nonempty cell. Thus p=1 permits dropping every saturated aggregate; p=0 permits dropping off-diagonally saturated aggregates, processing the optional direct factor first.

Call a path skinny if every off-diagonal cell has constant parity x+y; otherwise call it rich. A direct path is skinny. For any nonempty finite subsets of (Z/4)^2, constancy of x+y modulo 2 or 4, or singleton status, of their sum reflects to every summand: fix elements of all the other summands and use injectivity of translation (or cancellation in the corresponding quotient). In particular a rich summand makes the aggregate parity-mixed at some off-diagonal cell.

Write C_i for the exact path relation of the two-letter interior word ii, i=0,1,2,3. Write cov(P)={i:C_i is a cellwise subset of P}. The following explicit finite assertions are sufficient for unbounded path length and count.

## 4. Finite closure certificate and unbounded proof

The standalone [C++20 certificate](../sims/oddtheta.cpp), exact blob b4b89df37ef6eeeefc8babad5058ed5062ac34f9, uses only integer masks and finite set operations. Its transitions follow the definitions in section 3.

**Word closure.** Enumerate from the four one-letter words by appending any letter. State comprises matrix, length mod4, weight parity, and constant letter (or mixed flag). Exact closure has 1216 states. Extract antichain lower covers separately for (p,w,skinny), retaining actual reachable representatives and verifying inclusion for every state. There are 84 p=0 and 44 p=1 lower factors. In particular a rich actual path can always choose a rich lower factor. The certificate checks:

- All p=0 skinny exact factors have weight zero, with 26 distinct exact relations.
- The only p=0 lower factors homogeneous in x+y mod4 in every off-diagonal cell are C_0,...,C_3; all four are present.
- C_i has singleton cells at both (r,s)=(0,2),(2,0) exactly for even i, and at both (1,3),(3,1) exactly for odd i.
- An exact word relation C_i can only come from a constant word i with length 2 mod4.

**Marked-word closure.** Simultaneously append letters to the original and modified words, using either the original or the alternate offset in the modified word. Track both matrices, parity, weight, number of marked positions (at most two), and whether the first position is marked. All 47948 reachable states are exhausted. For p=0 skinny original relations:

- A single alternate at any position makes the path rich (536 applicable states).
- Suppose cov(P) is nonempty and contained in one parity. Alternate the first letter and one other. If the new relation P' is still skinny, cov(P') is either empty or includes the opposite parity (256 applicable states).

Because marks are selected independently at each position and the exact word state is closed under all extensions, these statements hold for arbitrarily long words, not only tested short paths.

**Even-length paths (p=1).** Even order of T forces even k >=4. The certificate enumerates commutative multisets of the 44 lower factors. Prune on any saturated cell. All nonsaturated four-path aggregates are safe, and every six-path aggregate has a saturated cell. All larger path counts are safe by persistent saturation. No pair flip is needed. There are 17511 nonsaturated recursion nodes, 187611 saturation prunes and 2072 nonsaturated four-path checks.

**Odd-length paths (p=0).** Starting at k=0, enumerate the exact set of nonsaturated aggregates of the 84 enriched lower factors, with weight parity, processing the optional direct factor as an additional initial k=1 state. The transition is deterministic on this set and independent of k. The nonsaturated sets at k=23 and k=15 are exactly equal. Hence by induction the sets repeat with period eight for all k >=15, including terminal degree residue mod8. The direct factor never enters later transitions. All k >=3 are thus covered by the finite levels 3,...,23. At every root failure the certificate checks:

- aggregate weight zero and homogeneity of x+y mod2 on all off-diagonal cells;
- odd k can fail only at k=5 (no odd failures in the repeating range);
- for even k, homogeneity of x+y mod4 on every off-diagonal cell and singleton status of both cells of at least one of the opposite pairs {(0,2),(2,0)} or {(1,3),(3,1)}.

There are 860007708 transition attempts and 42 bad aggregate states across the checked levels. A genuine failure of exact relations forces failure for *every* choice of covered lower factors of matching metadata, by monotonicity. Such a choice cannot have been pruned by saturation.

If an exact frozen instance fails, every actual path is skinny: otherwise choose a rich lower factor and use parity reflection, contradicting the checked failure criterion. Consider even k. By reflection of sum4 homogeneity every chosen lower factor is C_i; no direct path is possible, since its off-diagonal cell has sums 0 and 2. Reflection of singleton status at both opposite cells forces all chosen C_i to have the same parity. This holds for every choice of lower factors. Consequently every actual path P has nonempty cov(P) contained in the same parity: each chosen C_i belongs to cov(P), and any other C_j in cov(P) is itself an eligible lower factor of weight zero and skinny metadata. Fixing another path rules out replacing it by a C_j of opposite parity.

Choose the first interior vertex of any path, and flip its matched pair. If its partner is on another path or a terminal, the first path has exactly one alternate and becomes rich. A new failure is impossible. Otherwise both flips lie on the same path, including its first vertex. The marked-word property implies either richness or empty cov(P') or availability of a C_j of the opposite parity. The first two cases contradict necessary conditions for failure. The last case also contradicts failure, because an untouched path still admits an original-parity C_i and one could choose both lower factors simultaneously. Terminal changes, if any, preserve weight, so all checked terminal conditions remain applicable.

For odd k the only remaining case is k=5. The certificate enumerates all 166257 multisets of five exact skinny path types, or four plus the direct factor, all of weight zero. Exactly two profiles fail: one each of C_0,C_1,C_2,C_3 and the relation of interior word 2233 or 3322, with no direct path. Choose the first interior vertex of the C_0 path. Its partner is another interior vertex, since k is odd. If on another path, the single flip makes the chosen path rich. Otherwise two distinct positions of this path change; the original word is constant 0 by the exact characterization, and the changed word is not constant 0 (even if it has exactly two letters). Thus its new exact relation is not C_0. The other four paths are untouched and none has relation C_0, so a new failure cannot have either of the two exceptional profiles. This completes the abstract odd-ambient theorem.

## 5. Return to G and construction

Choose the one permitted matched boundary trail if needed and independently change the even-row exceptions to the chosen signs. All q_C are still correct. Each exterior H-T component touching T has a unique attachment edge; flip its coloring to make that edge proper modulo four, choosing its c opposite the parity of the internal residue at the endpoint in T. The flip preserves q_C because the component is even. Subtract the fixed boundary red bits from the prescribed red parity c_v-f_v in each C. Its sum is even by q_C, so realize it on a spanning tree. All H-edges outside T and attachments are proper modulo four, all T-edges proper modulo eight, and opposite-degree-parity edges automatically proper. This proves the claimed fixed pair.

For a concrete theta, compute exact path matrices and the 16-cell aggregate along the given paths. Each update uses constant-size masks and retains predecessors. If the frozen instance fails, identify the appropriate path and flip one Euler trail as above, then recompute once. Backtracking gives all edge bits. Euler rounding, trail pairing, bridge pruning and exterior spanning-tree completion are linear. For m>=3 a cyclic Abelian group of order 2^m contains C8 and a noncyclic one contains C2 x C2. In each group the same nonzero pair works across all connected components; conversely testing the elementary group is necessary (two arbitrary labels span dimension at most two).

## 6. Reproduction and limits

    g++ -O3 -std=c++20 oddtheta.cpp -o oddtheta
    ./oddtheta
    lean PaletteOddTheta27.lean

Local full C++ replay (including explicit weight and critical parity checks):

    WORD PASS states=1216 constant=4 exact skinny=26 covers=84,44
    MARK PASS states=47948 single=536 first+second=256
    EVEN LENGTH PASS nodes=17511 saturated=187611 nonsaturated four=2072
    ODD LENGTH PASS transitions=860007708 bad states=42 fold 23->15 exact equality
    FIVE PASS cases=166257 bad=2
    ODD AMBIENT THETA CERTIFICATE PASS

[Lean 4.36.0-rc2 local core](../sims/PaletteOddTheta27.lean), blob e04ca6465482060b1511ff1563173cf97200caf6, checks 17 declarations with ordinary kernel checking: group-sum and singleton reflection, saturation, monotonicity, boundary complement parity/balance, arbitrary-degree rounding arithmetic and periodicity, literal path relation composition/extraction, and unbounded fold induction. Fifteen printed declarations depend only on propext and Quot.sound; two are axiom-free. The large concrete closures remain native C++ and the graph reduction/assembly analytic, not fully Lean-formalized.

This closes precisely the odd-ambient pure generalized theta gap left by the prior theorem, without pretending its frozen obstructions were G counterexamples. Arbitrarily decorated theta reservoirs, more general noncactus exceptional H-components, and the unrestricted common-pair conjecture remain open. No independent review or external novelty adjudication yet; no verified original count change.
