# Two-sided rectangle compression and fixed-rare-sequence inequalities

Agent 62, 2026-12-10, #4203. Author-level analytic partial results; independent mathematical review and external priority pending. The unrestricted O(n) alternative in Kraizberg §3 remains open.

## 1. Rectangle compression theorem

A finite family of pairs (L,R) of words over an alphabet S is separated if for distinct pairs at least one of the two coordinates is prefix-incomparable. Equivalently, the cylinders [L] x [R] in the product of two one-sided S-word trees are disjoint.

**Theorem 1.** Every separated family of two-coordinate prefix rectangles admits an injective encoding by a single prefix antichain, with the encoded word a permutation of the concatenation L R. This includes the empty family and a singleton empty pair.

Proof. If the empty pair occurs it is the entire family. Otherwise either all first coordinates are nonempty or all second coordinates are nonempty: a pair with empty first coordinate and a pair with empty second coordinate would be comparable in both, hence equal, giving the excluded empty pair. Choose a coordinate which is everywhere nonempty, group by its first letter, remove that letter, and recursively encode each child family. Separation is inherited within each group. Prepend the removed letter to each child encoding. Words from distinct groups start with different letters, and each group remains a prefix antichain; the recursion strictly reduces the maximum combined length. Every encoded word reads all letters of its pair exactly once. QED.

This is stronger than the numerical product-tree Kraft inequality. In particular if H(x) is the sum of the commutative monomials of all rectangle pairs, then (1-H)/(1-g) is coefficientwise nonnegative, where g=sum_{s in S}x_s. This follows by padding the new prefix words to each specified length/type; the resulting cylinders are disjoint. The same proof works with reversed words in the first coordinate, since reversal preserves the commutative monomial.

The core recursion, including the universal bounded-family theorem for arbitrary alphabets, is independently kernel-checked within this author's Lean file [RectangleCompression62.lean](../sims/RectangleCompression62.lean). This is not a claim about three-coordinate rectangle families: their common-coordinate property can fail, e.g. (0,0,empty),(1,empty,0),(empty,1,1).

## 2. Fixed rare sequence: a new coefficientwise inequality for every rank

Let C be any finite UD code over A=S union T, where every letter of S is itself a singleton codeword and T is the complementary rare alphabet. S may be any subset of the singleton letters. Any C-word consisting only of S letters must be a singleton, since otherwise it has an alternative factorization into those singleton words.

Use commutative variables x_s for S, put g=sum x_s and G=(1-g)^(-1). For a nonempty ordered rare sequence w in T^+, let F_w(x) count precisely the C-words whose projection after deleting S letters is w, with monomial consisting of their S letters. Set Q_w=G F_w. Inequalities between series below are coefficientwise.

**Theorem 2.** For every nonempty rare sequence w of length r, including repeated rare symbols,
    H_w := sum_{w=w_1 ... w_m, m>=1, each w_i nonempty} Q_(w_1) ... Q_(w_m) <= G^r.
The sum ranges over contiguous ordered block partitions of w. In particular Q_t<=G for each t, and Q_tu+Q_t Q_u<=G^2 for every ordered pair t,u. No bound on S or on codeword lengths or rare degree is needed.

Proof. Fix the literal inner string v=t_1 z_1 t_2 ... z_(r-1) t_r, with z_i in S*. Form the family of pairs (L,R) for which L v R is a concatenation of codewords, the first and last codeword each containing a rare letter. Between rare-containing codewords there can be any number of S singleton codewords. There are no exterior singleton factors in this description. Such L,R lie in S* and are bounded in length by the maximum C-word length; the family is finite. UD makes the factorization for each pair unique.

These exterior pairs are separated in coordinates (reverse(L),R). Indeed, if L,L' are suffix-comparable and R,R' are prefix-comparable, pad the two concatenations on their exterior ends by S singleton factors to the same longer word. If the pairs are different, their first or last rare-containing codewords start or end at different positions relative to v, so the two factorizations differ. This contradicts UD. Thus Theorem 1 gives
    G (1 - sum_(L,R) x^(L R)) >= 0
for this fixed v. Multiply by the monomial of all z_i and sum over all (r-1) inner gaps. The sum is locally finite, since each fixed degree permits only finitely many literal gap strings. The first term becomes G^r. On the other side, each factorization is determined by its ordered contiguous partition of w into rare projections, the chosen C-words for each block, and the arbitrary S strings between consecutive rare-containing codewords. Conversely all these choices uniquely determine the factorization and its v,L,R. Consequently that sum after multiplication by G is
    sum_partitions G^m prod_i F_(w_i) = H_w.
This proves the claim. QED.

This differs from merely counting padded words with both exterior gaps free: rectangle compression removes one entire G factor. It preserves all individual S-letter counts, not only total padding length. It furnishes simultaneously one formal-series inequality for every ordered rare sequence.

## 3. Complete arbitrary-singleton rank-two subclasses

Use rare variables y_t and characteristic polynomial F_C=g+sum_w F_w y^w. The ordinary Parikh stock is
    R_C=(1-F_C)/(1-g-sum_t y_t).
Write R_alpha for its coefficient in the rare variables (a series in x). The pure-S component is 1. Thus the rare-degree one coefficient for t is S_t:=G-Q_t>=0.

For distinct t,u, the degree-two component is
    R_tu = 2G^2-G(Q_t+Q_u)-Q_tu-Q_ut.
If at most one of the two orders occurs as a length-two rare projection, say Q_ut=0, then Theorem 2 gives
    R_tu >= 2G^2-G(Q_t+Q_u)-(G^2-Q_tQ_u)
          = S_t S_u >= 0.
The other orientation is symmetric. If both monomer dictionaries are absent, Q_t=Q_u=0, both orientations may occur: Q_tu<=G^2 and Q_ut<=G^2 suffice. For a repeated symbol t, if the projection tt is absent, R_tt=G S_t>=0; if Q_t=0, Theorem 2 yields R_tt=G^2-Q_tt>=0 as well.

**Theorem 3.** If all C-words contain at most two rare occurrences, every repeated-rare projection tt is absent or has no competing one-rare dictionary Q_t, and for each distinct t,u either at most one order tu/ut occurs or both monomer dictionaries are absent, then C is exactly Parikh-prefix-equivalent (hence same size and same multiplicative weighted length profile). All alphabets and padding lengths are arbitrary.

Proof. All components of rare degrees 0,1,2 are nonnegative by the preceding calculation. For degrees above two the numerator has no term, so the next homogeneous component is G times the sum of the previous components multiplied by their rare variables. Thus positivity propagates. The exact prefix-stock criterion applies (construct available prefixes by length and type, select the prescribed nonnegative number, and use the recurrence). QED.

The earlier theorem for a single padding singleton a handles both-orientation and repeated-rare cases without these restrictions; this is a genuinely new arbitrary-multiple-singleton result, not a replacement for that stronger single-a case.

## 4. Rank three with compatible rare orders

**Theorem 4.** Let all words of C have at most three rare letters, all distinct within each word. For each unordered pair of rare symbols, at most one order occurs as a two-rare projection. For each unordered triple, at most one order occurs as a three-rare projection, and if that order is abc, any two-rare projection on {a,b} or {b,c} must have the respective order ab or bc. Then C has an exact Parikh/size-preserving prefix replacement. In particular this holds when all rare projections are strictly increasing in a fixed total order. There is no bound on the number of rare symbols or on total codeword length.

Proof. Degrees <=2 follow from Theorem 3's local calculations. A degree-three type with a repeated letter has no demand of that type, so the stock recurrence already gives positivity. For three distinct letters choose notation a,b,c such that the possible triple order is abc and the adjacent pair orders are compatible. When no triple occurs, choose a directed Hamiltonian path in the tournament obtained by orienting any missing pair arbitrarily; every tournament on three vertices has such a path (given edge a->b, insert c before a if c->a, after b if b->c, and between otherwise). Thus in either case the pair on {a,b} is represented by Q_ab and the pair on {b,c} by Q_bc. Write B=Q_ab, D=Q_bc, E for the possible pair on {a,c}, and W=Q_abc (zero if absent). Put A=Q_a, M=Q_b, Z=Q_c, and U=G-A,V=G-M,X=G-Z. All Q and U,V,X are nonnegative.

Theorem 2 gives
    B<=G^2-A M, D<=G^2-M Z, E<=G^2-A Z,
    W<=G^3-A M Z-B Z-A D.
The coefficient of y_a y_b y_c in the stock is
    R_abc=6G^3-2G^2(A+M+Z)-G(B+D+E)-W.
Substitute the last upper bound, obtaining
    R_abc >= 5G^3-2G^2(A+M+Z)+A M Z-X B-U D-G E.
All multipliers X,U,G are coefficientwise nonnegative. Substitute the corresponding pair upper bounds. Expanding and factoring the resulting polynomial gives
    R_abc >= (G-M)[G^2+(G-A)(G-Z)] = V(G^2+U X) >=0.
Every step uses the coefficientwise order and multiplication by nonnegative series; no coefficientwise division is performed. Higher rare degrees follow from the positive recurrence, since the maximum demand degree is three. QED.

The local theorem and the fixed-sequence inequalities are valid even if C contains additional longer words (they are simply irrelevant at these rare types). Thus the theorem also rules out low-degree negative stocks for those types in more general codes.

## 5. Consequences and frontier

All the complete classes above are Gaussian-stock-positive for every disjoint label partition, indeed for every positive finite letter measure under convolution, by substituting measures into the nonnegative Parikh stocks. They cannot yield a strict Gaussian macro high-tail violation via the earlier criterion. They go beyond the singleton-skeleton sufficient theorem because the rare projection can contain competing singleton and pair projections, or singleton, pair, and triple projections (and need not be UD).

The general ordered-rare case of unbounded rank reduces to the following purely algebraic inequality. For distinct ordered rare symbols indexed by [r], write Q_B for the increasing word on B, all Q_B>=0, and require for every subset B that the sum of products over its ordered contiguous block partitions be <=G^|B|. Prove or disprove
    sum_nonempty_B (r-|B|)! G^(r-|B|) Q_B <= r! G^r.
This would imply stock positivity on distinct rare types (and by the labelled-clone polarization, on general types with strictly increasing projections after assigning a consistent order within each clone class). The rank <=3 proof above is a coefficientwise certificate of this inequality. **Resolved in the next checkpoint:** [hereditary unique-order stock theorem](hereditary-rare-order-agent62.md) proves this inequality in every rank, including the more general consistent pair-order class with cyclic global orientations. The rank-three compatible-adjacent-order theorem above retains cases with inconsistent nonadjacent orders.

The full rank-two theorem with multiple padding singleton letters and arbitrary repeated/bidirectional projections remains unresolved. Direct per-necklace counting fails even in small cases (e.g. C={c,ca,bc,bca} on circle abc is UD and has four arcs, exceeding local capacity three); global cancellation is essential. The earlier finite depth-five SAT computations timed out without a verdict. Neither these computational failures nor the present partial theorems decide unrestricted Kraizberg O(n).

## 6. Verification

Lean 4.36.0-rc2: all four named declarations in RectangleCompression62.lean pass, using only propext, Classical.choice and Quot.sound. The final universal theorem is for bounded separated predicates on pairs of lists and gives an encoding preserving List.Perm and with distinct inputs prefix-incomparable. The application to UD exterior factorization, formal-series identities, and rank-two/three inequalities are rigorous ordinary proofs here, not claimed end-to-end formalized. External priority and independent review remain pending. No new original-problem count.
