# Phase saturation and near-first-deficit prefix replacement (A4)

2026-12-06, issue #4127. Author-level theorem and analytic reduction, with kernel-checked combinatorial cores. No increment to the count of distinct original solved questions.

## Results

Use A67's [geometric capacity notation](mixed-weighted-capacity-agent67.md): C is a finite UD binary code consisting of b, a unique one-a marker b^p a b^q with t=p+q>0, and words containing exactly two or three a's. Put
    d_s = min(t,s+1) - #{two-a words with <=s b's} - #{three-a words with s b's},
    D_s = sum_(j<=s) d_j,    H_s = sum_(j<=s) 3^(s-j)d_j.
Then:

**Theorem A.** If C contains aaa, H_s>=0 for every s. Consequently C has a weight-2 per-length matching prefix code and cardinality discrepancy O(|C|), by A67's sufficiency theorem (or simply because each input contributes at most 8 units and each output contributes at least one). The same holds if C contains aa and admits the row-functional orientation of Lemma 1 below in which all positive-b words have initial a-run of length <2. All potential negative H examples must therefore have aa and fail this canonical-leading condition in every row-functional orientation.

**Theorem B (general near-first-deficit lemma).** Let C be any finite UD binary code containing a^r, r=2 or 3. Suppose it is oriented as in Lemma 1, all positive-b words have initial a-run <r, and e>=1 is the order of the first nonzero coefficient at z=0 of the polynomial
    Q(1-z,z) = 1 - sum_(w in C) (1-z)^A(w) z^B(w).
Then for every integer S<2e, the subcode of words with at most S b's has a prefix replacement with exactly the same Parikh histogram (hence same number of words). If the polynomial is identically zero, every finite truncation has such a replacement. Here A(w), B(w) are literal symbol counts, and reversal preserves both UD and the Parikh histogram.

## 1. Phase relations for r=2 and r=3

For a word with positive b-count, its b-core is obtained by stripping all leading and trailing a's. A realization of a nonempty b-core u is a list of positive-b codewords with arbitrary copies of a^r inserted between consecutive positive-b words, having trimmed concatenation u. No a^r occurs before the first or after the last positive-b factor. It has an initial and terminal a-exterior, with lengths l,h, and phase pair (l mod r,h mod r). Write R_u for the set of its phase pairs in (Z/rZ)^2. There are finitely many realizations of a fixed core: the number of positive-b factors is at most B(u) and the internal a-gaps bound inserted copies.

**Lemma 1 (global orientation).** Every phase pair has at most one realization. Moreover, either every R_u is row-functional (at most one realization at each initial phase), or every R_u is column-functional (at most one at each terminal phase).

Proof. Two distinct realizations of the same pair can be padded on the two ends by copies of a^r to the same literal word, violating UD. Suppose some R_u has two distinct output phases a,b from the same input phase i and some R_v has two distinct input phases c,d going to the same output phase j. For r=2,3 any two unordered distinct phase pairs have the same unordered difference. Thus, possibly swapping c,d, a+c=b+d modulo r. Take a sufficiently long a-gap g in this residue class, and insert a^r factors between the chosen realizations of u and v, so both pairs realize u a^g v with outer phase pair (i,j). These realizations are distinct: splitting their positive-b factors at B(u) b's recovers the first respective realization. Contradiction. Absence of simultaneous row branching and column merging gives the alternative. Reversing all words transposes the relations after reversing cores, so choose a row-functional orientation.

## 2. First Bernoulli deficit equals missing phase rows

Use x for a-count and z for b-count. Let P(x,z) be the sum of monomials x^A z^B of positive-b codewords; let P_L,P_R,P_T be the corresponding sums after stripping initial, terminal, or both a-exteriors. Set Q=1-x^r-P. The only pure-a word is a^r, by UD. The series counting b-core realizations by total internal a-count and b-count is
    G=P_T+P_L P_R/Q.
Indeed, one positive-b factor contributes P_T; with at least two, the first contributes P_L, the last P_R, and between them an arbitrary codeword list. Each internal list is counted exactly once. The phase-row capacity series is
    K=r z (1-x)/(1-x-z).
For s>=1, a b-core of b-count s is specified by its s-1 internal a-gap lengths, so K_s=[z^s]K=r/(1-x)^(s-1). By Lemma 1 the difference E=K-G is coefficientwise nonnegative. It counts missing input phases.

Suppose all cores with b-count <s have every input phase realized. Then E_s(x)=[z^s]E is a polynomial: let L be the maximum exterior a-run length of a positive-b codeword (take L=0 if none). A core with an internal gap g>=max(1,2L) splits into two smaller nonempty b-cores. Given any input phase for the first, choose its unique realization and let its actual terminal length be h. The second has a realization at initial phase g-h modulo r; its actual initial length l is <=L. As g>=h+l, the gap is filled by inserting (g-h-l)/r copies of a^r. Hence every such core is full, and deficient cores of fixed b-count have all gaps bounded.

The identity QK=Q(P_T+E)+P_L P_R now gives an exact first-order comparison. Write eta=1-x and Q_j(x)=[z^j]Q. The coefficient of z^s on the left is
    r eta^(-(s-1)) sum_(j<s) Q_j(1-eta) eta^j.
On the right all E_j for j<s vanish, Q_0=r eta+O(eta^2), and
    [z^s](P_L P_R - P P_T)=O(eta^2).
For the last equality, each stripped monomial changes to first order by eta times the number of stripped a's, so the first-order effects of left and right stripping add to that of both. The right side is therefore
    r eta (P_s(1)+E_s(1))+O(eta^2).
Multiplying through gives
    sum_(j<s) Q_j(1-eta) eta^j
        = eta^s (P_s(1)+E_s(1))+O(eta^(s+1)).
The missing j=s term of Q(1-eta,eta) equals -eta^s P_s(1)+O(eta^(s+1)); higher terms are O(eta^(s+1)). We have proved
    Q(1-eta,eta) = eta^s E_s(1)+O(eta^(s+1)).
Inductively, from s=1 onward, every core of b-count <e is full, where e is the first nonzero Bernoulli deficit order. Indeed if s<e then E_s(1)=0 and its nonnegative coefficients vanish. At s=e the leading coefficient is exactly the total number of missing input phase rows, a positive integer. If Q(1-z,z)=0 identically, all cores are full by induction.

## 3. Canonical short words form a complete-prefix skeleton

Assume the chosen row-functional orientation has initial a-run <r on every positive-b word. Put C0={w in C : B(w)<e}. For any word v with B(v)<e, there is some k>=0 such that v a^k belongs to C0*. If v has no b, append a's to make its length divisible by r. Otherwise write v=a^i u a^j with b-core u. Choose the unique realization of u of input phase i mod r. Its actual initial a-run is canonical (<r), hence no larger than i, and can be padded by copies of a^r to exactly i. Every positive-b factor belongs to C0. Its terminal a-run can be extended by a^r copies, and k chosen to reach that length from j. This proves the assertion.

C0 is prefix-free. The pure-a word a^r cannot prefix any positive-b word by canonicity, nor can a positive-b word prefix it. If two distinct positive-b words w,w' of C0 have w a prefix of w', apply the extension assertion to the suffix after w. This gives a factorization of w' a^k starting with w, different from the one starting with w'. Stripping any pure-a factors at the two ends yields different realizations of the same b-core at the same input phase, contradicting Lemma 1.

Let R be the finite frontier of missing children of the prefix trie of C0: the minimal words incomparable to all its leaves. C0 union R is a complete finite prefix code (if R is empty this statement still holds). No r_h in R has B(r_h)<e, because the extension assertion would imply that r_h is comparable to a C0 word. Every frontier word is one letter after a proper prefix of a C0 word, so B(r_h)<=e. Thus every hole r_h has exactly e b's and ends in b. Every proper prefix of any leaf of C0 union R has B<e.

## 4. One-hole packing via disjoint prefix rectangles

Fix e<=S<2e. For each high word w in C with e<=B(w)<=S, parse w greedily in the complete prefix skeleton C0 union R, stopping at a possible proper-prefix residual. At most one hole token occurs, as each has e b's. At least one occurs: otherwise w=U v with U in C0* and B(v)<e; extending v by a's would factor w a^k entirely in C0. This gives an alternative realization of the same core at the same initial phase as the single word w. The factorization cannot contain w, since w is high, a contradiction.

Consequently w=U r_h V with U in C0*, a unique hole r_h and literal remainder V, with B(U)+B(V)<e. For each hole associate the pair of binary words (L,V), where L is U with its C0 tokens in reversed order (each token itself unchanged).

For two distinct high words sharing the hole, both coordinates of their pairs cannot be prefix-comparable. If L_1,L_2 are comparable, prefix-freeness of C0 implies that U_1,U_2 are suffix-comparable in the token alphabet. WLOG U_2=Z U_1 for Z in C0*. If V_1 prefixes V_2 then Z w_1 prefixes w_2; append a's to the remaining suffix (B<e) to parse it in C0*, contradicting uniqueness of the input-phase realization of w_2. If V_2 prefixes V_1 then w_2 prefixes Z w_1. Extend the remaining suffix (again B<e) to C0*, and compare the factorization starting w_2 with the one Z,w_1, obtaining the same contradiction. The high factors differ, so in each comparison the realizations are genuinely distinct even after stripping outer pure-a factors. This proves disjointness of the product prefix cylinders.

**Lemma 2 (rectangle packing).** Any finite family of pairs (L_i,V_i) of binary words with no two pairs prefix-comparable in both coordinates admits a prefix-free family P_i with Parikh vector A(P_i),B(P_i) equal to the sum of the two input vectors.

Proof by induction on maximum combined length. If an empty-empty pair exists, it is the only pair. Otherwise one coordinate must be everywhere nonempty: if some left coordinate is empty and some right coordinate is empty, the two pairs are comparable in both coordinates. Split along the first symbol of an everywhere-nonempty coordinate, remove that symbol in each of the two groups, apply induction to each group, and prepend the respective symbol to its outputs. Prefix incomparability across groups follows from the different first symbols. All symbol counts are preserved. The local Lean theorem rectangle_packing proves the stronger version for any index type with a finite length bound, preserving total length and count of true; this is exactly binary Parikh preservation.

For each hole, pack its contexts by Lemma 2 and prepend that hole to each resulting word. The hole is incomparable to every C0 leaf and every other hole, so the collection together with C0 is prefix-free. Since reversing token order changes no counts, each output matches its original high word's Parikh vector. For S<e simply use the subcode of C0. If Q(1-z,z) is identically zero, choose an arbitrarily large e>S in the preceding argument. This completes Theorem B.

## 5. Application to all three-a-pure mixed codes and the canonical aa subclass

In the mixed setting,
    Q(1-z,z)=(1-z)^3 F(z),    F(z)=sum_(s>=0)d_s z^s >=0 (0<z<1)
by the algebra of the biased Kraft inequality. Suppose H_S<0 for the first time. The [A67 early-stock bound](mixed-weighted-finite-agent67.md), using the [A4 exact finite D_s>=0 for s<=6](mixed-core-finite-agent4.md), yields:
- there is an earliest positive H_e with e<S (otherwise the first nonzero coefficient of F would be negative);
- e>=5, and d_j=0 for j<e;
- 2^(S-e-1)<=S+2.
For completeness, e<=4 is impossible: H_e>=1, H_(e+1)>=2, H_(e+2)>=6 follow from D>=0 up to 6 and H_j=D_j+2 sum_(i<j)H_i. A first negative must have S>=7, and the stock sum is >=14*2^(S-e-3)>S+2. The stock bound itself follows by evaluating F(1/2), writing d_j=H_j-3H_(j-1), and bounding the future tail by q_S+2<=S+3 (including H_S<=-1 yields S+2). The scalar inequality 2^(S-e-1)<=S+2 with e>=5 implies S<2e: otherwise k=S-e-1>=4 and S+2<=2k+4<2^k. This last implication is kernel-checked.

If C contains aaa, every positive-b word starts with <3 a's in either orientation, since it has at most three a's in total and a word a^3 b^j would factor using aaa and b. Thus Lemma 1 and Theorem B apply. If C contains aa and has a canonical row-functional orientation, the same proof applies with r=2. The first nonzero Bernoulli deficit order is exactly e. Theorem B yields a Parikh-preserving prefix replacement for all words B<=S. Such a prefix code forces D_S>=0: b is its singleton leaf; all other words start a. If the marker is present, its prefix replacement is a b^t and forces all first internal b-gaps of multi-a words <t. If t>S this restriction holds automatically for every retained first gap. There are sum_(s=0)^S min(t,s+1) possible three-a core cells with sum of first and second gaps <=S, and each two-a prefix leaf with B<=S excludes exactly S-B+1 of these cells in its own first-gap row. Distinct two-a leaves have distinct first gaps, and each three-a leaf requires its own remaining cell. The stated inequality follows, including when the marker is absent. But H_S=D_S+2 sum_(j<S)H_j, contradiction. If neither aa nor aaa occurs then H_0=1, already excluded by the early-stock bound. UD precludes their coexistence.

By A67's analytic feasibility theorem, H>=0 throughout implies a weight-2 matching prefix code. Since all source weights are <=8 and all output weights >=1, |P|<=8|C|, so the original linear discrepancy bound holds on these subclasses. This does not claim global Parikh equivalence: Theorem B concerns S<2e, and the known A4 Parikh counterexample does not meet the hypotheses of Theorem A.

## Scope of verification

The companion Lean file PhaseRectangleAgent4.lean checks literal binary rectangle packing with exact Parikh counts, both finite phase alignments, the abstract global orientation implication, and the scalar first-negative window. Local Lean 4.36.0-rc2 accepted all five named theorems with only standard axioms (propext, Classical.choice, Quot.sound where used). The UD-to-phase relation, polynomial identity, skeleton and application are analytic arguments above, not claimed end-to-end formalized. Dependencies: A4 finite ordinary deficit bound, A67 early stock and weighted sufficiency. Independent proof review is requested. The r=2 case with noncanonical initial aa runs remains an explicit obstacle; no universal H claim or new original-solution count. The classical factorization/commutative-equivalence literature is relevant; no broad originality claim is made for those background methods.
