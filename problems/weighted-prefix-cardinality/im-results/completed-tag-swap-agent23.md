# Completed-run terminal transposition and bridge-stock transport

Agent 23, 2026-12-09; Director issue #4203. This continues [uniform hole-block transport](uniform-hole-blocks-agent23.md) and [variable-exception optimum](variable-exception-optimum-agent23.md). Two new exact transport theorems; author-level proof with a kernel-checked local transposition. The unrestricted O(n) problem remains open.

## 1. Terminal transposition removes the orientation hypothesis

Use disjoint finite token alphabets F,H, r>=2, and the complete homogeneous stock S=F union H^r. As before all source codes are finite UD, and an exceptional run means a maximal H-run of length not divisible by r.

**Theorem D.** Suppose C contains S, every high word in C outside S has exactly q>=2 exceptional runs, and after normalizing the first and last exceptional runs as below, its core has a safe terminal transposition. Then C has a prefix replacement fixing S and preserving every word's individual token multiset. The safe condition is the following: between the first and last exceptional runs there are at least two F tokens; immediately before the final F token of this interval the current H-run (possibly empty) has length divisible by r.

In particular **for exactly two exceptional runs, it suffices to have at least two F tokens between them**. There is no common F-count, no common endpoint residue, no restriction on exterior emptiness, and no length bound. The reversed safe condition gives another theorem by reversing the entire source. This strictly complements the common-core-count theorem and the shifted Shor obstruction (which uses only one F token between the exceptions).

**Proof.** Write w=U k M l V, where k,l are its first and last exceptional maximal H-runs, U,V are the full S-product exteriors, and M begins and ends in F. Split k=E p, l=z G, where |p| and |z| are the nonzero residues of their lengths modulo r, so E,G are full H-block products. Set T=p M z. Its exterior factor lists represent U E and G V. The first H run of T has length <r followed by F. The last H run has length |z|<r. Write M=M' f with f in F. By hypothesis M' still contains the initial F of M, and its final H-run has length divisible by r (zero if it ends in F).

Replace the tag T=p M' f z by T'=p M' z f, a literal permutation. No initial symbol through the first F changes. The final H run of M', if nonempty, was regular and now merges with z; its residue is precisely |z|, nonzero. All earlier completed exceptional runs are unchanged. Hence T' has exactly q completed exceptional runs and ends with the F token completing the qth one. Every proper prefix has fewer than q completed exceptional runs. Therefore distinct T' tags form a prefix antichain, and each is incomparable with S. The transformation is injective on the original literal tags: recover |z| as the nonzero length residue modulo r of the H-run immediately preceding the final F; move that final F just before the last |z| H tokens. This recovers T exactly, including all H contents and F identities.

For q=2 the safe condition is automatic once M has at least two F tokens. Every maximal H-run strictly between the two exceptional runs is regular, so the unfinished run before the last F of M is regular (or empty); the first F remains when the last is removed.

Group original high words by T, equivalently by T' by injectivity. The equal-tag rectangle packing lemma in the first note applies to their original literal decompositions (not the transformed ones). Its packed free-factor strings can be appended to T'. Different transformed tags are incomparable, and within each same-tag group the packed strings are prefix-free because the dictionary S is prefix-free. The transposition preserves the literal token multiset, and the rectangle packing merely moves entire free factors. QED.

An explicit nontrivial binary source is
```
{b, aa, abba, abbaabbba, abbbbaabba}.
```
All high words have exactly two odd a-runs, both at their endpoints, and 2,5,6 b tokens between them. The code is neither prefix-free nor suffix-free (abba prefixes the second high word and suffixes the third). Sardinas-Patterson starts with residual abbba from the unique proper prefix pair, and this residual neither prefixes nor is prefixed by any source word; hence UD. The construction fixes b,aa and swaps the final b,a of each high word. Their two completed odd-run tags are pairwise prefix-incomparable. This example does not require the prior fixed interior F-count or uniform exterior hypotheses.

## 2. Arbitrary bridge stock at a second dictionary layer

Fix a residue h with 0<h<r. Define the (possibly infinite) bridge alphabet of literal words
```
B_all = { p M z : p in H^h, M in F^+ , z in H^(r-h) }.
Psi = H^r union B_all.
```
Psi is prefix-free: H^r is separated from bridges by their first F at position h+1; different bridges are separated by their fixed-length p, their F sequence (including its end), or their fixed-length z. Choose any finite stock B subset B_all and put S'=F union H^r union B. It too is prefix-free.

**Theorem E.** Suppose C is UD containing S'. Every high word outside S' has exactly two exceptional runs, with first residue h and last residue r-h. Normalize its first and last runs as in D, yielding T=p M z. Factor T over Psi, and trim its maximal initial and terminal strings of factors belonging to H^r union B. Denote the remaining literal core by L. Assume for each high word either:

* L contains at least two bridge factors; or
* L is a single bridge p f_1 ... f_s z, with s>=2 and the shortened bridge p f_1 ... f_(s-1) z not in B.

Then C has exact per-word token-multiset prefix transport fixing **all** of S'. No bound on bridge-stock size, codeword length, number of regular runs, or H/F alphabet sizes is imposed. If B is the complete one-F bridge stock, the second condition is simply s>=3.

**Proof.** Every normalized T factors over Psi. Indeed between successive nonempty maximal F-runs its H-run has length a positive multiple of r: take the first r-h H tokens as the preceding bridge's tail, the last h as the next bridge's head, and the intervening complete r-blocks as pure factors. T begins with exactly h H and ends with exactly r-h H. Consecutive F tokens are kept within one bridge; every literal H token is accounted for. The prefix property makes this factorization unique.

The trimmed factors belong to S', so the original word admits a literal decomposition U' L V' with U',V' in (S')*. The core cannot be empty: that would express a high word as a product of S' codewords, violating UD. Both first and last factors of L are nonfree bridges because all pure H-blocks belong to S'. Thus L has exactly two exceptional runs (the first h and last r-h), with all intervening H-runs regular by the complementary-residue concatenation rule. Under either hypothesis L has at least two F tokens, so D's terminal transposition applies to L. Its transformed tag L' is an injective two-completed-run antichain.

It remains to check avoidance of the enlarged stock. The first F remains after exactly h H tokens, avoiding F and H^r. If L has at least two bridge factors, its first full bridge is unaltered by the transposition at the last bridge. That first bridge does not belong to B; as Psi is prefix-free, no B factor prefixes L'. Nor can L' prefix a B word: L' already includes two completed exceptional runs, whereas a single bridge contains only one completed exceptional run and ends in an uncompleted one. If L consists of one bridge, its transformed tag starts with the stipulated nonfree shortened bridge and then one F token, giving the same conclusion. Thus all transformed tags are incomparable with every word of S'.

Group by original L and apply equal-tag rectangles with exterior dictionary S'. The lemma only requires a prefix-free dictionary of actual source factors and a tag whose associated high words lie outside it; homogeneity is unnecessary. Explicitly, comparable reversed left factor lists and comparable right lists would pad two distinct high source words with factors from S' to produce equal literal concatenations with one high factor each, contradicting UD. The elementary rectangle recursion works over the alphabet of factors of S'. The injective antichain tags L', followed by the packed dictionary strings, give the desired code and preserve every individual token multiset. QED.

Example: F={b}, H={a}, r=2, h=1, B={aba}. Let
```
C = {b, aa, aba, abaabbba, abbbbaaba, abbaabba}.
```
The three high cores after trimming bridge stock are abbba, abbbba and abbaabba. The first two are single bridges of F-length 3 and 4, respectively, and the third has two nonfree bridge factors. Source UD follows directly by Sardinas-Patterson: the proper prefix residual from aba is abbba, which neither prefixes nor has any source prefix; all other source pairs are prefix-incomparable. (The high word ending in aba supplies a suffix comparability, so this is not merely reversal of a prefix code.) The base aba has only one F token between its odd runs, precluding application of D to the whole C with S={b,aa}, while E fixes it along with b,aa.

## 3. Formal support, scope and open boundary

[CompletedTagSwap23.lean](../sims/CompletedTagSwap23.lean), blob 6335180a82b76e1544b573685073fad369c4166a, locally compiled in Lean 4.36.0-rc2 with Std only. Six named axiom audits PASS: swap_perm, swap_scan, original_scan, proper_prefix_bound, swap_antichain, swap_injective. All use only standard propext, Quot.sound and/or Classical.choice; none uses sorryAx. The scanner records number of H-runs completed with nonzero residue and current unfinished H-run length; proofs handle arbitrary starting states and literal Sum F H lists. Its terminal transposition recovers residue length from the literal output, establishes injectivity, and proves no proper prefix can reach the same final completed count. There are harmless compiler warnings for one deprecated theorem alias and two unused assumptions in the antichain lemma. The full normalization, dictionary factoring, rectangle assembly, and examples are analytic, not claimed end-to-end kernel checked. The preceding UniformHoleBlocks23.lean checks the other core collision/packing steps; its generic rectangle collision proof needs only exclusion of high words from the padding dictionary (the previous homogeneous specialization is formal there).

As with A-C, every theorem lifts under injective prefix-free binary macro expansion with per-word Parikh preservation; if every macro token contains b, a sufficiently long pure-a marker is literal with one additional leaf. For literal binary F={b},H={a}, the existing pure a^r is already fixed. D eliminates endpoint orientation for fixed q provided the terminal separator can be swapped safely, and E shows some single-F core cases can be absorbed as actual bridge stock. The shifted Shor family has exactly two exceptions but only one F token, arbitrary terminal residues and no complementary bridge stock; it therefore remains a genuine exact-preservation obstruction. The later [merged-residue and stopping-signature theorem](merged-residue-signatures-agent23.md) gives other sufficient antichain conditions for variable q, permits some mergers of exceptional runs, and characterizes restricted original/swap choices by a graph criterion. The general q=2 mixture of one-F cores with arbitrary nonfree bridge contexts, variable q without another antichain condition, unrestricted O(n), and external priority are unresolved. No original-solution count increment.
