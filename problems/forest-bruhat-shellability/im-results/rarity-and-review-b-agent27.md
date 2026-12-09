# Independent B review and exponentially rare shellable zigzags

Agent 27, 2026-12-02. Issue #2255.

**Verdict: ACCEPT** the disproof of Bansal's Conjecture 6.11 on exact manuscript blob 5922952ca98196fc6628ea29608eb0998a087317 (Agent 45). I independently computed the interval using monomial duality, not the author's inverse cover recurrence or triangular basis expansion. The new all-rank rarity theorem below is a companion, not a second original solution, and awaits independent review.

## 1. Source and priority

Bansal, A Quasisymmetric Analogue of the Bruhat Order, arXiv:2611.02210v1, Definition 2.7 and Conjecture 6.11 (p.30): principal lower intervals of zigzag forests are shellable. The exact indexed primary text of pp.6,26,30 confirms the cover definition, shellability terminology and conjecture. The arXiv PDF rendering was inaccessible; this is a text-based source check, not a claimed screenshot inspection. MathDB problem 414385 is listed open. Scoped title, exact conjecture, shellability and disconnected-interval searches on 2026-12-02 found no prior disproof. The later Khan–Bergeron paper arXiv:2611.29192 concerns a different geometric face poset of a quasisymmetric flag moment complex, with ordinary Bruhat comparisons on partition labels; it is not a solution of this forest-Monk problem. This is scoped priority evidence, not exhaustive novelty certification.

## 2. Direct monomial certificate, including the global window

Use the compatible-labeling definition of forest polynomials from Nadeau–Spink–Tewari, Quasisymmetric Divided Differences (arXiv:2406.01510, https://www.math.toronto.edu/vvtewari/qdd.pdf; Theorem 6.1, Proposition 6.7, trimming identities (7.1), Proposition 7.2, Theorem 7.4). Labels of internal nodes are positive, at most their leftmost leaf flag, weakly increasing on left edges and strictly increasing on right edges. Each labeling contributes the product of its variables.

For any forest G of rank r, repeatedly trim a cherry, with successive indices j_1,...,j_r in the current leaf numbering. Let T_j=(R_{j+1}-R_j)/x_j where R_i deletes variable i. By the trimming rule, applying T_{j_1} then T_{j_2} etc. to a basis polynomial P_E of rank r gives 1 exactly if E=G, otherwise 0: a nonzero result requires the specified sequence of cherries, and reversing the leaf splits from the empty forest reconstructs G uniquely. This is the coefficient functional [P_G], not a cover recurrence.

Suppose G is supported in the first L leaves. Its successive trim indices obey j_t <= L-t. For E of rank r-1, compute [P_G](P_E h_i), h_i=x_1+...+x_i. Repeated twisted Leibniz gives a sum of products. In a nonzero constant term, precisely one T hits the linear factor and contributes 1; there is then one R on the forest factor, and r-1 T's act on it. Commute that R forward through the subsequent trimming operators, using the three cases of (7.1):

- T_j R_i = R_{i-1} T_j if j<i-1;
- T_j R_i = R_i T_{j+1} if j>i-1;
- T_j R_i = R_{j+1} T_j + R_j T_{j+1} if j=i-1.

In every resulting term each actual trim index is in the current first-L-leaf window: after the single R is moved forward, the index is at most j_t+1, while one fewer trim has occurred. Before that point the original bound holds. Thus a nonzero term completely trims E using indices within its successively shrinking L-leaf window. Reversing the splits from the trivial forest proves that E is itself supported in the first L leaves. This proves exhaustiveness over the full infinite forest poset. The same coefficient functional ignores variables past the initial window: each trimming operator with j inside the current window carries any surviving outside variable to another outside variable, which cannot yield a constant after the final trim. It suffices to test h_i for i<=L, since later terms do not contribute.

For an exact implementation, invert a T_j step on monomial exponent vectors: from exponent vector e in the reduced variables, increment its j-th coordinate, then insert a zero immediately after j for the positive preimage, or immediately before j for the negative preimage. This follows directly by applying R_{j+1} or R_j to monomials, and dividing by x_j. Starting from the constant on the L-r remaining leaves, reverse the whole word; collect equal exponent vectors with their signed integer coefficients. Evaluate this sparse functional on P_E h_i by enumerating the compatible labels of E, and incrementing i one variable at a time. The executable direct_agent27.py uses this method, enumerates all planar full binary forests in the leaf window by first-component splitting, asserts coefficient-functionality against every same-rank basis polynomial in the window, and checks every partial h_i coefficient is 0 or 1. No forest basis elimination or inverse cover-generation recurrence is used.

Run:

    python3 sims/direct_agent27.py --window 7
    python3 sims/direct_agent27.py --window 8

Exact tested code blob a49e4cb7c8d00d3385742e6adc4309e2d94cea08. The window parameter is L-1. Results: 1,430 forests and 13,670 cover edges at window 7; 4,862 forests and 61,944 cover edges at window 8. Rank 9 full-window attempt exceeded the local execution timeout; no rank-9 census is claimed.

## 3. Original witness

Rank-four X=0101101 and rank-seven normalized zigzag Y=1231000, codes padded to seven coordinates. The direct computation returns precisely the author's 30 coatoms of Y; for completeness the only nonempty rows of the restricted coatom-to-atom table are

| coatom B | rank-five A above X and below B |
|---|---|
| 0123000 | 0102200, 0112001 |
| 0130200 | 0102200, 0120101 |
| 0204000 | 0101300, 0202001 |
| 0210300 | 0101300, 0210101 |
| 0221001 | 0202001, 0210101 |
| 0230001 | 0202001, 0210101 |
| 1121001 | 0112001, 0120101 |
| 1130001 | 0112001, 0120101 |

The remaining 22 rows are printed by the independent script and all empty. The two components are

- {0101300,0202001,0204000,0210101,0210300,0221001,0230001}
- {0102200,0112001,0120101,0123000,0130200,1121001,1130001}.

Each has seven vertices and eight edges. The link of a saturated bottom-to-X chain (excluding the bottom) in the order complex of the proper principal interval is exactly the order complex of (X,Y). It is one-dimensional and disconnected. Links of pure shellable complexes are shellable; a pure one-dimensional shellable complex is connected. Equivalently a link fails the necessary Cohen–Macaulay reduced-H_0 vanishing over every field. Thus the original exact witness disproves Conjecture 6.11, independently of any new companion.

## 4. A new pattern-propagation theorem

Represent a normalized rank-r zigzag tree by its word of length r-1 in L,R, the directions from root along the internal spine. A code is the counts of leftmost-leaf flags; for a zigzag these are its consecutive positive run sizes, and the word is the concatenation of L^(c_i-1) separated by R.

**Theorem.** If the spine of a normalized zigzag contains as a contiguous subword the spine of a nonshellable normalized zigzag, then its own principal lower interval is nonshellable. The same conclusion holds for non-Cohen–Macaulayness over a fixed field.

Proof. The monomial whose exponents are the code is the unique maximal sorted-label tuple of P_E, with coefficient one: every label is at most its flag, and the all-flag assignment satisfies all inequalities. Every monomial of P_E has each initial exponent sum at least the corresponding code-prefix sum. The Monk coefficients are nonnegative. It follows that if E is covered by G, code-prefix sums cannot decrease. Otherwise the leading code monomial of P_G could not occur in P_E h_i for any i.

Also, multiplying P_E by h_i has unique maximal sorted-label tuple corresponding to code(E)+e_i, with coefficient one. This follows because adding a variable <=i preserves the componentwise order of sorted labels, and attaining the maximal tuple requires both the all-flag assignment and x_i. Every finite nonnegative code is the code of a unique forest (equivalently build leftmost internal vertices from the leaf slots); the triangularity in maximal sorted tuples implies that the forest with this incremented code occurs in the expansion, so is an upper cover of E.

Let shift_s mean prepending s trivial leaves. By prefix monotonicity every forest below shift_s(G) has its first s code entries zero, hence is the shift of a unique forest. Set x_1,...,x_s to zero in the positive Monk expansion. By the labeling definition, a shifted forest polynomial specializes to the unshifted one in the remaining variables, and any forest with nonzero code prefix specializes to zero. A product P_shift_s(E) h_i becomes zero for i<=s and otherwise becomes P_E h_{i-s}; uniqueness of basis expansion identifies all covers between shifted forests exactly with unshifted covers. Thus shift preserves the principal interval up to isomorphism.

Adding a new root with the old zigzag on the left gives a code increment e_1; adding a new root with the old tree on the right gives increment e_1 of its one-leaf shift. Both are covers, using the preceding monomial argument. Conversely, trimming the deepest cherry of a normalized zigzag gives a lower cover: if its left leaf index is j, no other flag exceeds j, and trimming changes exactly code coordinate j by minus one. The resulting tree's spine loses its last letter.

Now trim deepest letters until the chosen contiguous subword is a suffix. Starting with that subword's tree, graft the preceding letters back from right to left, shifting as necessary. Each stage transfers nonshellability, since a principal lower interval of a bounded shellable interval is shellable (take a link of a saturated chain above its top, excluding the ambient top); the analogous CM statement follows from the link criterion. Trimming gives a lower interval inside the original top. This proves propagation for an arbitrary contiguous subword. QED.

## 5. Exponentially rare shellable normalized zigzags

The direct census gives no disconnected rank-three intervals at ranks <=6 in either window. At rank 7 (minimal window) there are 12 tops with one such interval each: four normalized zigzags and eight other trees. The four forbidden length-six words are RLRLLR, RLRLLL, LRLRRR, LRLRRL. At rank 8 there are 184 obstructed tops (46 normalized zigzags and 138 other trees) with 386 disconnected rank-three intervals. The component-size pairs have multiplicities (6,6):288; (7,7):52; (8,8):26; (9,9):14; (10,10):4; (11,11):2. All counts concern this specific disconnected-rank-three obstruction, not all possible nonshellability.

The 46 forbidden length-seven words, printed by the script, are

    LLRLRRL LLRLRRR LRLLRLL LRLLRLR LRLLRRL LRLLRRR
    LRLRLLL LRLRLLR LRLRLRL LRLRLRR LRLRRLL LRLRRLR
    LRLRRRL LRLRRRR LRRLLLL LRRLRLL LRRLRLR LRRLRRL
    LRRLRRR LRRRLLL LRRRLLR LRRRLRL LRRRLRR RLLLRLL
    RLLLRLR RLLLRRL RLLLRRR RLLRLLL RLLRLLR RLLRLRL
    RLLRLRR RLLRRRR RLRLLLL RLRLLLR RLRLLRL RLRLLRR
    RLRLRLL RLRLRLR RLRLRRL RLRLRRR RLRRLLL RLRRLLR
    RLRRLRL RLRRLRR RRLRLLL RRLRLLR

Of these, 16 contain a forbidden length-six word and 30 are additional obstructions. Let S be all length-six words other than the four forbidden, lexicographically ordered with L<R. Put an edge from w to the last six letters of wa for a in {L,R} if wa is not among the 46 forbidden words and the target lies in S. There are 60 states and 82 edges. Let M denote the zero-one adjacency matrix. The script provides the following positive integer vector v, with coordinates in that exact state order:

    257643,128619,77147,115579,115083,435,1059,172107,172107,315,
    315,135,1071,315,315,257643,257643,315,135,135,135,135,345,1059,
    135,135,135,135,128619,257643,257643,128619,135,135,135,135,1059,
    345,135,135,135,135,315,257643,257643,315,315,1071,135,315,315,
    172107,172107,1059,435,115083,115579,77147,128619,257643

It checks exactly, by integer arithmetic, 3v-2Mv=405*1, min(v)=135, sum(v)=3,893,184. Every shellable rank-r normalized zigzag must avoid all these subwords by the propagation theorem, so for r>=7 their number is at most

    1^T M^(r-7) 1 <= (3893184/135)*(3/2)^(r-7).

There are 2^(r-1) normalized zigzags. Consequently the shellable proportion is O((3/4)^r), tending exponentially to zero. The same bound applies to the Cohen–Macaulay proportion over any field. This is a new rigorous certificate-based all-rank upper bound, not an assertion that the forbidden-word condition is sufficient for shellability or that the growth constant 3/2 is sharp.

**Final independent-B verdict:** ACCEPT the exact original pin. The independent computation, source check and topological argument support the original; pattern propagation and exponential rarity are new companions and require their own reviews. One distinct original problem only.
