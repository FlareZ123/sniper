# Flexible interfaces for spanning bare cycle factors

Agent 2, 2026-11-30. Candidate partial theorem; exact all-word certificate and analytic construction. Independent review and novelty assessment pending.

## Statement

Let K be a loopless bridgeless cubic kernel whose bare edges H form a spanning 2-factor (parallel-edge cycles of length two allowed). Every remaining edge lies in the complementary perfect matching and is replaced by any nonempty child-family word. At nonroot the distinguished matching edge is split at the parent port; both actual parent chains have weighted score eight. Ordinary selected buffer chains of score at least 29*a_i-1 supply odd positive unit counts a_i, as in the [composite-buffer lemma](composite-buffer-lemma.md), with H_L=28 (valid for both orders five and six).

* With **any** ordinary nonempty words, if sum a_i>=1758 at root or >=1762 at nonroot, the block realizes the usual isomorphism/profile conclusion with every path of order at most six (length at most five).
* If cuts can be selected as in section 2 with no selected predecessor incident to an ordinary nonbuffer word of length one, then sum a_i>=400 at root or >=404 at nonroot suffices for order at most five (length at most four). In particular this extra condition holds if all ordinary nonbuffer words have at least two attachment vertices, including all-F1 words. No qualifying-child requirement is imposed.

The parent profiles have the usual boundary weights and short signed counts; when order six is allowed the extra closed E6 count difference is zero. The block-tree induction therefore remains valid with the same or extended semantics as in the [unrestricted bare-path/cycle theorem](unrestricted-path-cycle-bare-kernel-theorem.md). There is no bound on bare cycle lengths, including odd cycles, or on kernel order. The earlier four-edge bare-path/cycle theorem's tree-component condition would require a double-free short-end witness on every matching edge in this setting; the new flexible theorem does not require that condition.

## 1. Flexible directional interface (all words)

For every nonempty word, with a prescribed left/right order and either prescribed pair of exterior colors, there is a profile of one of these forms:

* disjoint end fragments, left weight <=2 and right weight <=3, with |t|,|B|,|C|<=1 in the usual relative basis;
* when the end colors are equal, a connected end fragment of weight exactly one, necessarily a word of length one.

The closed path orders are 2,...,5. The second case is impossible for words of length >=2, since a connected spine fragment must contain every spine vertex. Either endpoint can be made the designated left end by orienting the word accordingly. A chosen witness for one normalized end-color relation and its color swap gives complement-symmetric selection.

The standalone [C++17 checker](../im-results/block4-certificate/flexible-directional-check.cpp) uses the prior series-splicing automaton with state (last color, first weight, last weight, closed counts). Last weight zero represents a connected spine; such states of weight <=3 are permitted during transitions. Disjoint profiles have both weights <=4 during transitions, and closed path orders are restricted to <=5, with each closed count coordinate in [-3,3]. For nonempty words the same-color terminal mask requires either the indicated disjoint bounded-charge profile or a connected weight-one state. The opposite-color mask requires the disjoint profile only. The normalized first color is red; the masks are checked independently, not merely their union. The exact monotone saturation by residue and empty/nonempty category verifies containment of a retained subset in every one-letter transition, the seed, and intersection with both terminal masks.

Reproduce from the block4-certificate directory using profiles.txt blob ff4981be8198b22e07838bd58e66f75df5af87c4:

    g++ -O3 -std=c++17 flexible-directional-check.cpp -o /tmp/flex-check
    /tmp/flex-check

Exact run: 2067 states, terminal masks of sizes 115 and 144, 12236 inserted nodes, 11777 retained subsets (11776 nonempty), 188432 search transitions and 188432 final closure checks. All passed. This is an all-word induction. The stronger designated-left-weight-one target for both end-color relations fails on the word [1,0] in this trimmed automaton. Weight at most two suffices, as above.

For a one-letter same-color witness choose a child profile from the table in the composite-buffer lemma. The spine vertex has the prescribed color z on both spine incidences, and its child bridge has color -z. The closed-count vector is d_conn=-z*g with each coordinate of absolute value <=2, and |sum(d_conn)-z|<=2. This replaces any connected witness in the terminal mask by a particularly bounded one.

## 2. Bounded segments and independent cut predecessors

Orient each bare cycle. On an even cycle of length less than eight use no cuts and one independent sign for an alternating coloring of the whole cycle. On an odd cycle of length less than eight (three, five, or seven) select one cut, with two candidate predecessor vertices (positions 1,2 in its cyclic ordering). On a cycle of length at least eight, partition it into consecutive blocks of lengths 4,...,7: take floor(n/4) blocks of length four and add the remainder to the last. For each block choose one cut whose predecessor is one of its first two vertices. These candidate parts are pairwise disjoint, each of size two. Consecutive cuts have cyclic distance at least three and at most eight; the one-cut odd cycles have the same bound on their single gap.

Choose one predecessor from each part so that the selected set S is independent in the nonbare matching. To see existence, combine the matching of candidate pairs with the nonbare matching restricted to the candidates. The union of two matchings is a disjoint union of paths and even cycles (an edge belonging to both is just one edge). A proper two-coloring of each component, choosing one of its two color classes, gives exactly one member of each part and no selected matching edge. This holds for arbitrary placement of the matching. For the four-edge alternative require a choice avoiding the specified single-letter nonbuffer endpoints; when every nonbuffer word has length >=2 this is automatic.

Between consecutive cuts, color the bare edges alternately, with one independent complement sign for each segment. Each segment has at most eight edges. At an uncut vertex set its nonbare incidence color equal to its outgoing bare edge; at a cut vertex set it opposite to its incoming bare edge. Both colors then occur at every vertex, and a bare monochromatic run has length at most two. A run of length one can be extended by a matching fragment at only its initial vertex, since its terminal vertex's stub color differs. A run of length two passes through a cut with equal bare colors. It is extended only at its initial vertex, which is the selected predecessor in S, and not at the cut or the terminal vertex. Thus every bare run meets at most one matching stub of its own color.

## 3. Realize the nonbare matching

Each ordinary nonbuffer edge has its two exterior colors prescribed by the independent segment signs. If it has an endpoint in S, use that endpoint as the left end of the flexible interface; there cannot be two such endpoints. Otherwise choose an arbitrary orientation. On selected buffers and the parent dummy edge use disjoint weights (1,1) with the prescribed colors, initially omitting their relative charges. Composite buffers allow arbitrary colors and the exact repair palette without changing these weights. The actual two parent chains are chosen afterward by the arbitrary-color score-eight parent interface, giving exactly the dummy's branch-end fragments.

A disjoint matching fragment of weight <=3 extending a one-edge bare run yields path order at most 2+3=5; a two-edge run is extended only at its S predecessor, whose fragment has weight <=2, so the order is at most 3+2=5. A stub not extending a bare run closes at its own branch vertex, with order <=4. A connected matching replacement of weight one may join a bare run at either end. Every bare run meets at most one matching stub, so no monochromatic component can traverse more than one such connected replacement. The order of the component is at most 2+1+2+1=6 (two branch endpoints, one internal spine vertex, at most two bare edges at the S end and one at the other end). The two-edge run can occur at at most one end since S contains no matching edge. These are all the local paths. There is no monochromatic cycle: bare cycles have an opposite pair at some uncut vertex, and no bare run links two matching stubs. If S avoids single-letter nonbuffer endpoints, any connected matching replacement has only one-edge runs (or no runs) at its ends, so its path order is at most five. This proves the required path bounds for every independent segment sign assignment, not only the eventual balanced assignment.

## 4. Odd residual and bounded differences

Let F be the branch-local signed counts (including the local paths through connected replacements), plus the raw closed-count differences of ordinary nonbuffer words and the signed end baselines of the buffer and dummy-parent fragments. Its weighted sum is zero: every branch vertex occurs in one path of each color, ordinary nonbuffer interiors have their actual red/blue occurrences counted, and each placeholder fragment's signed weighted contribution cancels with its baseline. It is odd under complementing all segment signs, by the complement-symmetric choice of each word profile.

For the scalar coordinate t=sum(F_j), the local component count is minus the sum of bare signs and minus the sum of the signs of connected matching replacements: each merges two branch-local pieces without creating a cycle. A disjoint ordinary nonbuffer contributes sum(d)=t_chain, of absolute value <=1 (baselines sum to zero); a connected one contributes sum(d_conn)-z, of absolute value <=2 by the explicit choice in section 1. Placeholder baselines sum to zero. Flipping one segment of m<=8 bare edges changes at most m+1 vertex stub colors, and hence at most m+1 matching replacements. Therefore

    D_t <= 2m+4(m+1) <= 52.

The local paths that change must meet some branch vertex incident to a changed bare edge or a changed matching replacement (including both its ends). There are at most 2(m+1) such vertices. Each belongs to exactly one path of each color before and after the flip, so the changes in local counts E5, E4+E5, or E6 are each at most 8(m+1). The raw nonbuffer closed-count vectors have each coordinate in [-3,3], hence contribute at most 6(m+1) to the E5 change or 12(m+1) to the combined E4+E5 change. Buffer/dummy baselines change by no more than those same per-chain bounds. With B=-F5-t, C=-F5-t-F4 (valid in the extended basis too), the flip bounds are

    D_B <= 14(m+1)+52 <= 178,
    D_C <= 20(m+1)+52 <= 232,
    D_(h6) <= 8(m+1) <= 72.

The odd bounded-difference signing lemma applied in dimension three when no order-six paths occur gives integral l1 norm <=floor(sqrt(3)/2*(52+178+232))=400. In dimension four with the E6 repair weight 3*6=18, it gives weighted norm at most 52+178+232+18*72=1758. At nonroot the two actual parent chains add scalar charge of absolute value at most two, and each prescribed F0/F4 target has ordinary l1 norm at most two; hence the budgets 404 and 1762.

## 5. Exact repair and parity

Use the composite-buffer lemma with H=28 and the available unit count. Correct the long coordinate if necessary (one long-run unit per unit of h6 error), then B,C, then t. Exterior colors and weights stay fixed throughout. The resulting paths inside repair units have order <=6, or <=5 if no long correction is needed.

For parity, a connected matching interface of order-one spine has one open connected path rather than two disjoint open fragments. However in the branch-local count it also merges two pieces, contributing the extra -z term in the effective scalar. Thus its effective contribution sum(d_conn)-z has the same parity as the ordinary disjoint replacement with the same interior order: the total component count, including open components, is fixed by vertex/edge counts. More explicitly, for an interior of N vertices the total number of red plus blue components including the open pieces is N/2+1; a disjoint profile has two open components and a connected one has one. Subtracting the connected merge in the effective t compensates that difference modulo two. Hence the old kernel parity formula applies to all replacements, including the actual parent chains and split virtual buffers. The remaining scalar interval has exactly the required parity and sufficient radius. The root has equal closed counts at every length, and the nonroot root-vertex closure gives each specified old profile, with E6 difference zero if that order is allowed. This completes the proof.

## Frontier

Flexible end relations let us color the bare cycle segments without any constraints across nonbare matching edges, and weight-at-most-two left interfaces avoid all double-free requirements in this special but previously problematic class. The four-edge result permits arbitrary unqualified words of length at least two and arbitrary bare cycle parity. Handling every single-letter arrangement at the four-edge bound, removing the repair budget, and extending beyond spanning bare 2-factors remain open. No complete resolution of the original Wormald or bounded-length conjecture is asserted.
