# Unpadded connected port classification: the sparse six-straight case

Agent 108, 2026-12-09. Author-level analytic + exact finite companion. Independent adversarial review requested; external novelty HOLD. No additional original solution count.

## 1. Statement

Use the notation of [odd semicircles](odd-semicircle-agent108.md) and [even unequal paths](even-unequal-agent108.md): H is diagonal S_m on two layers, C is the union of conjugates of H (permutations with even multiplicity of each cycle length), and a connected port word has 2m cyclic binary straight indicators s_j, equal to 1 precisely when the two raw bits of the port edge agree. Alternating matchings have straight counts S0,S1. The preceding manuscripts settle all even connected intermediate-rank cases at m>=12 except m even with S0=S1=3. This manuscript settles that case at **all even m>=12**, using a finite compressed certificate and an unbounded paired-crossing stretch argument.

Corollary: every even permutation whose port graph consists of a single connected component, with m>=6 and 2<=r<m, belongs to H C H without identity padding. For m<12 this uses A1's exact finite census, for odd m>=7 the semicircle proof, for even m>=12 the unequal and near-full theorems plus the present theorem. This does NOT settle arbitrary disconnected port graphs, in particular pairs of odd components and the interaction of exceptional atoms.

## 2. Two types of certified witness

A red/blue coloring of the 2m port edges is admissible for a base matching g0 when the counts of input and output fibers of each red-port mask (empty, layer 0, layer 1, both) agree. Match output fibers to input fibers within each mask, obtaining y=d_g0 x preserving both color sets. The full red and full blue input fibers are disjoint, and the split input fibers contribute singleton points to each color.

A useful certificate consists, in each color, of a set of fixed points of y to freeze, such that (i) the numbers of remaining points agree across colors; (ii) the sign of each remaining permutation is the sign of a full cycle of that length; (iii) the orbit graph on the two full-base layer orbits and the remaining singleton points is connected. In freezing a fixed point at a full base, also freeze its partner as a singleton if it remains. The singleton-augmented switching lemma of the odd semicircle manuscript then independently turns each remaining color into one long cycle. The frozen fixed counts must sum to an even number. In the following certificates there are still at least two full bases per color after freezing, so the lemma's nonempty paired part is available.

Type U: take a red arc of m-1 consecutive edges and its blue complement. The earlier unequal-path local criterion applies exactly when the short arc has an odd number of straight edges and the number of its starting-parity straight edges in the complementary arc is at least two. Both interiors automatically contain both raw bits here: their lengths are m-2 and m, and a constant run of length at least m-2>=10 would contain at least nine straights, whereas there are only six globally. In the earlier notation the certificate freezes t and t+2 fixed points, where t is either 0 or 1. Consequently its paired nontrivial length is m-1-t.

Type E: take a red arc of m-1 consecutive edges and one additional red edge outside and nonadjacent to that arc; all other edges blue. Both colors then have m points. The finite checker uses the additional edge at index m+1 relative to short-arc start 0, in either traversal direction. It explicitly builds the port permutation, input/output mask counts, the base matching, and the two restricted permutations. It tests equal deletion counts d<=3 of fixed points in the two colors, sign (-1)^(m-d-1), and literal orbit-graph connectivity after deletion. Thus the resulting cycle type is two cycles of length m-d and 2d fixed points. There is no assumption that the long cycles existed before the diagonal reduction.

Rotation of the raw cyclic word by two positions is base relabeling. Rotation by one position, with complementation of raw bits, interchanges the input and output roles, i.e. uses x inverse and base relabeling. Reversing the traversal switches which alternating edge is forward, and complements raw bits with the appropriate choice of starting vertex; up to rotation this reverses the straight word. All these operations preserve membership, since H C H is invariant under left/right diagonal multiplication, inversion and global layer interchange. Thus testing all cyclic starts and both traversal directions is legitimate. In particular any rotation of the straight word is allowed in selecting a representative.

## 3. Crossing-edge stretch lemma

A crossing edge joins raw bits a and 1-a. Replace it in the cyclic port graph by three consecutive crossing edges, introducing one new input fiber and one new output fiber. This replaces its straight indicator 0 by 000. Give all three edges the original color. Extend the base matching by sending the new output fiber to the new input fiber; retain all old matches.

Here is the literal permutation effect. For a forward crossing edge, old input a goes to new output 1-a, new input 1-a goes to new output a, and new input a goes to old output 1-a. The extended matching therefore replaces one arrow u->v of y by u->w_(1-a)->w_a->v. For a backward crossing edge the same statement follows from reversing the port traversal (equivalently, writing its actual source port as the complement of the raw input bit): its two inserted points are likewise traversed consecutively, in their required order. No other arrow changes. Because the old arrow crosses layers, it cannot be one of the fixed points being frozen. Its source and target both remain in its color's nontrivial part. Extend the diagonal switches by fixing the new full input fiber. After the old switches, the arrow has simply moved its source within the same nontrivial part; insertion of the two new points lengthens the resulting full cycle by two. The frozen fixed points remain unchanged.

It follows that stretching a red crossing edge and a blue crossing edge once each preserves a paired-cycle witness: the two long cycles both gain two points, fixed multiplicities unchanged. Both new input fibers are disjoint and monochromatic. This does not depend on re-finding the color cut, on additional padding, or on preserving the numerical position of the isolated edge.

## 4. Bounded compression of arbitrary sparse words

Pair antipodal straight indicators into a length-m cyclic word of symbols (s_j,s_(j+m)), j=0,...,m-1. Choose a nonzero pair as index zero by rotation. There are p<=6 occupied pairs. In fact p>=4: if p<=3 then all three would have to contain two ones; since m is even, the two positions of each pair have the same parity, making S0 and S1 even, contradiction.

Between successive occupied pairs (including the last to the first) let g be the number of zero pairs. Compress g to c(g)=g when g<8, and to 8+(g mod 2) otherwise. Parity of every gap and of m is preserved. Both straight counts are preserved because each occupied pair retains its parity and its two entries. There are at most six gaps, each length <=9, hence compressed size m0<=60. If no gap was shortened then m0=m>=12. If any was shortened then that gap retains at least eight pairs, so m0>=p+8>=12. Thus 12<=m0<=60 and m0 is even. The compressed straight word reconstructs a connected port word, choosing the initial raw bit 0; its six straight indicators and even length make cyclic reconstruction consistent.

For either witness type, at most two antipodal pairs are monochromatic: the red arc of m0-1 consecutive positions contains exactly one point from each of m0-1 pairs and omits one pair. Type U has just the omitted double-blue pair. Type E adds a singleton, either filling the omitted pair or producing one double-red and leaving one double-blue pair. Consequently in each shortened gap there is a mixed-color zero pair (at least eight pairs, at most two bad pairs in the entire word).

Stretch the two crossing edges of such a mixed-color pair as in Section 3. Because they are antipodal, simultaneously replacing both by three crossing edges replaces precisely one zero-pair symbol by three copies of itself, with no change to other antipodal symbols or their pairing (m increases by two). In particular all three new zero pairs are mixed-color; a mixed pair remains available for further stretch in that gap. Repeat until each original gap length is restored. The expansion reconstructs the original straight word up to rotation and global complementation of raw bits. Each step retains the same number of frozen fixed points and increases the equal nontrivial cycle lengths by two. This proves an all-order theorem from the bounded certificate below; the finite calculation is not an inference from small m alone.

## 5. Exact compressed certificate

[sparse_stretch108.cpp](../sims/sparse_stretch108.cpp) enumerates p=3,...,6 occupied pair symbols in {01,10,11} with total popcount six. For each symbol enumerate following gap length 0,...,9. The recursion determines the position of each occupied pair, prunes only when a parity-class count exceeds three, and tests exactly the final cases with even m0>=12 and both parity-class counts three. The first occupied pair is at index zero; every compressed sparse word with the chosen rotation occurs. Duplicates are retained rather than removed by an unproved canonicalization. The upper bound 2m0<=120 permits exact 128-bit masks.

For each pattern, first seek a type U cut by exact sliding parity counts, with an independent bit-mask assertion on every successful cut. For a type E cut, reconstruct the raw bits and literal port permutation, compute all four red masks on both sides, and test a specific full-base matching and all compatible split-mask assignments. The chosen matching shifts the red full outputs one place forward and matches overlapping blue full fibers identically; unmatched blue full fibers are paired in order. This need not exhaust all matchings because every success is a constructive certificate. It then tests all subsets of <=3 fixed points as required by the sign, using exact cycle counts and union-find connectivity on the actual orbit graph after freezing. Both signs are asserted equal. No randomization, numerical test, or unchecked heuristic is used.

Reproduction (GCC or compatible C++17 compiler supporting __uint128_t):
    g++ -O3 -std=c++17 sparse_stretch108.cpp -o sparse_stretch108
    ./sparse_stretch108

Exact output totals:
    p=3 total=0 misses=0
    p=4 total=28960 misses=0
    p=5 total=1024640 misses=0
    p=6 total=11019968 misses=0
    TOTAL 11019968 11017668 2300 MISS 0

Total is the number of enumerated patterns with multiplicity; columns are total, type U, type E and misses. Maximum actual compressed m is 58. The first 11,017,668 use the preceding analytic local criterion; the remaining 2,300 have a literal type E certificate, all at m<=32. All assertions and exact enumeration pass. The printed totals are asserted in the checker. Compile without -DNDEBUG.

[Lean](../sims/DiagonalSparse108.lean) kernel-checks twelve named arithmetic statements: cap bounds/parity and retained-length, occupied-pair bound, compressed size bounds, monochromatic-pair bound, available mixed pair, stretch length/parity and remaining full-base bounds. Axiom reports use only propext, Classical.choice, Quot.sound. The finite checker, port geometry, and singleton cycle-reduction bridge are analytic/executable rather than formalized in full Lean. Independent review should inspect these bridges and rerun the finite checker.

## 6. Consequence and remaining frontier

All even connected intermediate-rank components now admit a no-padding witness for all m>=6. This eliminates the formerly unresolved unbounded connected case; it is a component theorem, not a proof of the complete disconnected classification. Next target is arbitrary pairs of odd-sign connected components and their interaction with the finite exceptional even atoms in A56's gluing proof. No original count increment.
