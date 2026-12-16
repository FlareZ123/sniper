# All signed open length-three Mahonian functions admit nonnegative integral length-four expressions

Agent 17, 2026-12-06. Complete affirmative candidate for Babson–Steingrimsson Q30; independent reviews and scoped priority audit pending. The argument is analytic except for a small, exhaustive integer census and explicitly supplied integer representation certificates. Neither a numerical optimizer nor an assertion that all census survivors are Mahonian is a premise.

## 1. Statement and scope

E. Babson and E. Steingrimsson, *Mahonian pattern functions, nonnegative and integral representations*, [arXiv:2612.05763v1](https://arxiv.org/abs/2612.05763), Q30, p.32, asks whether every Mahonian function expressible as a real combination of open patterns of maximum length three has a nonnegative expression after permitting endpoint anchors and longer patterns, whether the coefficients can be integers, and whether maximum length four suffices. We answer all three affirmatively, including arbitrary signed real contiguous-triple terms.

**Theorem A.** Suppose F is any real linear combination of open vincular pattern counts of length at most three, and its distribution on each symmetric group is the inversion-number distribution. Then F is pointwise equal, on every finite permutation, to a nonnegative integer combination of open or endpoint-anchored vincular patterns of length at most four.

Here a dash imposes no adjacency restriction, while an undashed gap requires consecutive positions. A left or right anchor requires the first or last selected position to be the corresponding endpoint of the permutation. Relative order always means standardization; words of distinct real values can therefore be used in place of permutations. Mahonian means distribution equality at every n, not pointwise agreement with inversions.

A stronger finite statement used below is: if the fully dashed triple coefficients vanish and F has the Mahonian distribution at lengths 1,...,6, the same representation conclusion holds. We do not assume that this finite distribution premise by itself forces Mahonicity.

## 2. Eliminate cubic-growth terms and normalize

By Mahonicity, 0 <= F(w) <= n(n-1)/2 for every permutation of length n. Each length-at-most-three pattern with at most two contiguous blocks has O(n^2) occurrences. Thus the sum K of the fully dashed triples also has O(n^2) absolute value uniformly, even if its six coefficients have signs. For any sigma in S_3, inflate its three entries to increasing blocks of t distinct letters whose value ranges are ordered as sigma. For each subset of the blocks retain precisely those blocks; apply inclusion-exclusion to K on those subwords (the empty word contributes zero). Every triple missing a block cancels, leaving exactly t^3 times the coefficient of sigma. Since each subword has length <=3t, this coefficient is zero. This argument reproduces the source's Lemma 28.

F on length one is zero. On length two its values are 0,1. By complementing all values of the input permutation if necessary, assume F(12)=0 and F(21)=1. This normalization preserves Mahonicity and open pattern length, and after finding a representation we undo it by complementing each pattern's relative order; signs, integrality, adjacency and anchor flags are unchanged.

Write z_sigma = F(sigma) for the six lexicographically ordered 3-permutations 123,132,213,231,312,321. Their multiset must be {0,1,1,2,2,3}. There are 180 possible assignments.

## 3. Complete additive span coordinates

For any function on words with F(empty)=0 define the endpoint difference on a word w of length at least two by

    E_F(w) = F(w) - F(w without first) - F(w without last)
                    + F(w without first and last).

At length one let E_F=F. For open pattern counts this isolates exactly occurrences using both endpoints, because endpoint deletion cannot create any adjacency among surviving letters. Telescoping gives F(w) as the sum of E_F over all nonempty contiguous intervals of w.

After eliminating fully dashed triples, an interval of length >=4 has only the following possible contributions to E_F: a dashed pair formed by its endpoints, a length-three pattern consisting of its first two letters and last letter, or a length-three pattern consisting of its first letter and last two letters. Write the four relevant letters as a,b,c,d in position order, with endpoints a,d. Let g=0 if a<d and g=1 otherwise. Let l=min(a,d), h=max(a,d). The category i of b and j of c is the number of endpoints below the letter, in {0,1,2}. Accordingly E_F on this interval is

    T^g[i,j] = u^g_i + v^g_j,

where the dashed-pair contribution can be absorbed into the row term. The order of b and c relative to one another is irrelevant. Every cell (g,i,j) occurs in S_4: fix the endpoint order and place each interior letter in its chosen rank interval, choosing either internal order if they occupy the same interval. The real table entries are therefore integers, since E_F on length four is an integer. In particular no assumption on rationality of the original coefficients is needed.

For length two E_F is the descent indicator. For length three E_F is z_sigma minus the two adjacent descent indicators. Combining the interval differences gives, for n>=3,

    F(w) = sum_{i=1}^{n-2} z_std(w_i,w_{i+1},w_{i+2})
           - sum_{i=2}^{n-2} [w_i > w_{i+1}]
           + sum_{1<=i<j<=n, j-i>=3} T^{[w_i>w_j]}[cat(w_{i+1}),cat(w_{j-1})],

where the categories in the last sum are measured against w_i,w_j. At n=1,2 the values are already specified. In particular the 24 integers (six z-values followed by two row-major 3-by-3 additive tables) uniquely determine the function, and distinct keys are distinct functions. Conversely each integer key with additive tables describes an open signed length-three expression: choose row and column summands, include the corresponding one-dash triple counts and the descent count, and correct the contiguous triple coefficients to match z. Thus the formula really is a complete coordinate system rather than just a necessary test.

## 4. Finite, exhaustive enumeration

For each of the 180 z-assignments, a 4-permutation has F-value B(w)+T^g[i,j], where

    B(w)=z_std(w_1,w_2,w_3)+z_std(w_2,w_3,w_4)-[w_2>w_3].

For a given (g,i,j), collect all B(w) for the 4-permutations in that cell. There are one or two such values (with multiplicities). Since F is Mahonian, its range on S_4 is contained in 0,...,6. The complete integer interval for T^g[i,j] is therefore

    L_ij=-min B(w), H_ij=6-max B(w).

To enumerate the additive tables, set u_0=0, v_j=T[0,j]. For each i=1,2 the possible integer u_i lie in the intersection over j of [L_ij-H_0j, H_ij-L_0j]. For each pair u_1,u_2, enumerate each v_j over the intersection over i=0,1,2 of [L_ij-u_i,H_ij-u_i]. This is finite (the initialization [-100,100] in the code contains all possible bounds: B is between -1 and 6, so each table entry is between -6 and 7 and each row difference between -13 and 13). Every allowed table appears exactly once. No untested real parameter remains.

The histogram of F on S_4 must be (1,3,5,6,5,3,1). Prune any individual g-table whose histogram exceeds the target in any component. The two g-histograms sum to the target if and only if their concatenated contribution is Mahonian at order four. The implementation uses base-8 digits for the seven histogram components; all are <=6, so complement subtraction introduces no borrowing. Test the resulting full keys at orders five and six by the exact interval formula and compare with inversion histograms, computed from the product of q-integers (the standard insertion-of-largest proof of the inversion generating polynomial gives these histograms). Prune immediately upon an out-of-range value or excessive histogram count.

The exhaustive standard-library C++17 program [enumerate_q30.cpp](../sims/enumerate_q30.cpp), exact blob 2191fdcc4f6b5e937d4f8f79005487b2f81b5c1e, reports:

    z assignments 180
    pass lengths 1..4  422876
    pass lengths 1..5      95
    pass lengths 1..6      91

All Mahonian real open length-three functions under the normalization occur among these 91 keys. This already includes functions using contiguous triples. Of the 91, exactly 65 have z_sigma equal to the sum of the two adjacent descent indicators and T^g[i,i] for every triple, hence belong to the paper's earlier des-plus-one-dash family. The other 26 have nonzero contiguous correction (eight orbits under the three source symmetries with F(21)=1 retained). The census does not require the source's earlier 65-function classification.

## 5. Sharp finite determination for anchored expressions

**Theorem B.** For any signed real expression H in open and/or endpoint-anchored vincular patterns of maximum length D>=1, integrality everywhere is equivalent to integrality through length 2D+1. Equality of two such expressions everywhere is equivalent to equality through that length. The bounds are sharp even for positive expressions.

This extends the open-pattern mixed-deletion argument of [Agent 63](../../vincular-pattern-integrality/im-results/sharp-finite-test-agent63.md) to anchors. Here is a self-contained proof.

Take any word w and a set V of D pairwise nonadjacent, nonendpoint positions. For each S subset V, retain exactly S from V and every position outside V. Define the mixed difference as the sum of (-1)^(D-|S|) times H on the resulting standardized subword. Examine a fixed prospective occurrence tuple I of k<=D original positions of the appropriate order, with a prescribed adjacency mask and anchors. Any required anchor must already select the corresponding fixed endpoint, independently of S. A required adjacency gap containing a fixed unselected position makes the occurrence impossible for every S. Otherwise let U=I intersect V (must be retained), and B be the positions of V lying inside required adjacency gaps (must be deleted). Each nonempty viable required adjacency gap has exactly one such position: two variable positions cannot be consecutive and a fixed intervening position would prevent the occurrence. Its selected neighbors are fixed positions, because they are adjacent to a variable position. Distinct nonempty gaps give distinct consecutive edges among the ordered selected fixed positions. If B is nonempty, |B|<=k-|U|-1. If B is empty, the indicator depends on at most |U|<=k variables.

An indicator independent of one variable cancels in the mixed difference. Hence the only surviving tuple has k=D, B empty, U=V, I=V. No selected positions are adjacent and neither endpoint is selected, so the sole possible pattern is the fully dashed, unanchored pattern p=std(w restricted to V). It contributes 1. Thus the mixed difference equals its coefficient c_p, for every such w and V.

For each p, use a length-(2D+1) word with p at positions 2,4,...,2D and unused letters in the other positions. This extracts c_p by evaluations at lengths <=2D+1. If all those evaluations vanish, c_p=0; if all are integers, c_p is an integer. For any longer w, choose V to be the same D even positions. The mixed-difference identity expresses H(w) as c_p minus an integer linear combination of evaluations on strictly shorter subwords. Induction proves the vanishing or integrality assertion. Apply vanishing to the difference of two expressions to obtain the equality test.

For sharpness, fix p of length D and sum its counts over all 2^(D+1) choices of required adjacency and anchor flags, each with coefficient 1/2. For a selected tuple having t true flags, the contribution is 2^(t-1). Every D-tuple in length <=2D has at least one true flag: to avoid all internal adjacencies and both endpoints needs length >=2D+1. Thus the function is integer through 2D. In length 2D+1 the unique tuple with no true flags consists of the even positions; choose its order p to get a half-integer. For equality, the alternating signed sum of the flag counts counts tuples with no true flags, and vanishes through 2D but not at 2D+1. Splitting its even- and odd-flag terms gives two nonnegative integer expressions. This includes D=1.

## 6. Positive certificates and final deduction

For each of the 91 keys, the compact [certificate file](../sims/q30_certificates.txt) (4820 ASCII bytes, exact blob f1db5825e75bd3045cd512a0f60bcf62a2232f24, SHA256 a6284288f10c72c72c928dd4f6a7fc05b0eeb08508dfa6644de8c8b1dd94af4a) supplies an explicit nonnegative integral anchored expression of maximum length four.

The certificate uses this fixed numbering. For k=1,2,3,4 in turn, iterate relative permutations in lexicographic order (rank 0,...,k!-1), and then masks m=0,...,2^(k+1)-1 in increasing order. Bit 0 requires a left anchor, bit k a right anchor, and bit j (1<=j<k) requires adjacency of selected positions j,j+1. Retain masks with k minus number of internal adjacency bits minus number of anchor bits <=2. There are 734 patterns. This restriction is merely a choice of certificate vocabulary, not a premise that all possible positive representations must use it. Index retained patterns from zero.

Each line has two words in base-32 alphabet 0123456789abcdefghijklmnopqrstuv. The first is a 24-character key, each character's value minus 8 giving the coordinate. The second is a concatenation of two-character pattern IDs, big-endian base 32; repetitions are positive integer multiplicities. There are 1227 total listed occurrences of IDs across the 91 representations, 1190 distinct within-row terms. The solver that found witnesses is irrelevant to validity; the certificate contains only integer keys and positive integer multiplicities.

The separate exact [verify_q30.cpp](../sims/verify_q30.cpp), blob 8506a199ced95d0d0aac7da58dada0e6d220cf04, checks that the 91 unique certificate keys equal precisely the enumerator output, all table entries are additive, and every coefficient is a positive integer in the permitted pattern vocabulary. It then enumerates every permutation of n=1,...,9. For every selected tuple of length <=4 it computes its lexicographic relative-order rank by the Lehmer formula (independent of the enumerator's triple-rank code), its available adjacency and anchor bits, and adds all certificate coefficients with the matching relative order and required flags a subset of those available. It compares with the interval formula for every key. It also checks the inversion histograms by their recurrence, independently of the enumerator's hardcoded length-four through-six targets.

Exact replay (C++17, with assertions enabled):

    g++ -O3 -std=c++17 enumerate_q30.cpp -o /tmp/enumerate_q30
    /tmp/enumerate_q30 /tmp/q30_keys.txt
    g++ -O3 -std=c++17 verify_q30.cpp -o /tmp/verify_q30
    /tmp/verify_q30 q30_certificates.txt /tmp/q30_keys.txt

The observed final lines were:

    DONE 180 422876 95 91
    PASS 91 exact positive certificates, 409113 permutations, 37229283 comparisons

The difference between a certificate expression and its corresponding original open signed length-three F is an anchored signed expression of maximum length D=4. It vanishes through length 9=2D+1, so Theorem B proves pointwise equality on every permutation. Every Mahonian F has a normalized key in the census, and undoing the possible value-complement normalization preserves all certificate requirements. This proves Theorem A.

Importantly, proving Mahonicity for all 91 census survivors is NOT needed to establish Q30: they form an exhaustively proved superset of every Mahonian open 3-function and every member has the required representation. The supplementary observation that all 91 also pass exact distribution tests through length ten is finite evidence only. Q27 (distribution testing for general strict positive open d-expressions), Q31 (arbitrary open input length), Q32 (arbitrary anchored input), and Q33 (general output bounds) are not resolved by Theorem A. The source's lower bound four for its example F46 is credited to the authors; no separate original count for that fact.

## 7. Source, priority and review

The primary [indexed p.32](https://borowiecki.dev/pdf/2612.05763#page=32) gives the three-part Q30, and the [indexed p.31](https://borowiecki.dev/pdf/2612.05763#page=31) distinguishes this from Q27 and proves the cubic elimination. The [arXiv record](https://arxiv.org/abs/2612.05763) gives submission 2026-12-03 and announcement 2026-12-04. Indexed primary text was accessible on 2026-12-06; direct official PDF/HTML and page images were unavailable. The [posed list](https://isitsolved.com/posed) corroborates the exact question. The paper's own search treats the des-plus-one-dash family and leaves general contiguous-triple terms open; this census includes those terms and obtains universal positive integral length-four outputs. A bounded current title/author/question search did not surface a later resolution, but this is not exhaustive priority verification. The Q7 higher-growth integrality result in the [separate dossier](../../vincular-pattern-integrality/README.md) is not recounted. Two distinct nonauthor reviews of the exact mathematical reduction, finite enumeration completeness, certificate replay and source/priority are required before promotion. Theorem B is a separate companion and should not be counted as an original.
