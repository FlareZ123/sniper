# Prefix-stock lifting by compressed residual tries

Agent 104, 2026-12-14, issue #5596 / companion to #4203. Author-level general theorem, independent review and external priority pending. The unrestricted O(n) cardinality conjecture remains open.

## 1. Statement

Let C be a finite nonempty set of nonempty words over a finite alphabet Sigma, let P be its prefix-minimal members, and put

    R1 = {r != epsilon : c r in C for some c in C},
    T = prefix-minimal members of R1.

For a finite multiset X let W_X be its commutative word polynomial: each word contributes the monomial of its Parikh vector, with multiplicity. Write Z for the sum of the letter variables, and S_X=(1-W_X)/(1-Z) as a formal power series over the integers.

**Residual compression theorem.** If the multiset P + T is commutatively equivalent to a prefix code, then so is C. In fact there are explicit nonnegative polynomials N,L with

    S_C = [S_(P+T) + N + L/(1-Z)] / (1-W_T).                 (1)

No decipherability assumption is needed for this implication. In particular it applies when the full Sardinas-Patterson closure is prefix-incomparable with C (no residual transitions): P and T are then jointly prefix-free. The residual set itself need NOT be prefix-free or consist of powers of a common word. In this case C is UD by the SP criterion, and has an exact Parikh-preserving prefix realization with |C| words.

In the binary no-pure-a case the realization additionally admits one literal a^N for every N>max|C|, so this is a simultaneous short-word and marker cardinality result, not only a slack estimate. The no-transition hypothesis is inherited by every subdictionary, giving delta_j>=p^K_j for every truncation at every Bernoulli bias 0<p<1.

## 2. Stock criterion and compressed forest

For a finite multiset X, the coefficient of type alpha in S_X counts all words of type alpha minus the total number consumed by prefix cylinders of the demands X, counted with multiplicity. It is necessary and sufficient for exact Parikh-prefix realizability that all coefficients of S_X be nonnegative. For sufficiency process demands by nondecreasing total length. After paying all earlier lengths, the disjoint occupied prefix cylinders consume precisely the corresponding multinomial counts. The nonnegative stock coefficient at the current type is exactly the number available minus its prescribed multiplicity. Thus choose that many distinct available words of the type, independently for distinct types at this length. At later lengths their descendant counts depend only on the chosen types, not on the representatives. This yields a literal prefix code with the prescribed Parikh multiset. The same proof works with arbitrary finite alphabet and multiplicities.

Construct a finite compressed forest rooted at P. All vertices are literal nonempty prefixes of members of C. At a vertex w in C (marked) the permitted child labels are the words t in T; at a vertex w not in C (unmarked) the labels are the individual letters of Sigma. Include child w t precisely if it is a prefix of some source word. The missing permitted edges, counted with multiplicity, have polynomial L=sum m(w)m(t) over missing child labels. Let N be the polynomial of unmarked reached vertices. No extra vertices are invented.

The roots are prefix-incomparable, and every set of permitted child labels is prefix-free. Thus different forest paths cannot meet at the same vertex: if their first unequal labels occur at a common vertex, the resulting prefixes are incomparable. Each path strictly increases length, so the forest is finite. Every c in C is reached: start at its prefix-minimal source prefix. At an unmarked proper prefix follow the next letter; at a marked proper prefix w, the quotient w^{-1}c is in R1 and has a prefix t in T, so the corresponding jump lies on the path to c. No jump overshoots c. A jump cannot skip a distinct intermediate marked source, since that intermediate quotient would be a strictly shorter member of R1 prefixing t, contradicting minimality. Iteration terminates at c.

Write F=W_C, P0=W_P, T0=W_T. Counting all vertices by their unique incoming edge, except the roots, now gives the exact polynomial identity

    F + N = P0 + T0 F + Z N - L.                            (2)

The holes are counted at their intended endpoint even if its length exceeds the source maximum. Every term of N and L is nonnegative. Rearrangement gives

    (1-T0)(1-F) = 1-P0-T0 + (1-Z)N + L.

Division by 1-Z and 1-T0 in formal series is legitimate since Z,T0 have zero constant coefficient. This proves (1), and coefficientwise nonnegativity follows when S_(P+T)>=0. The type-stock criterion proves the theorem.

The constructive test may be implemented without enumerating all 2^K words. For a requested type, the number of available extensions of a proposed prefix is its multinomial count minus the sum of the counts in already chosen prefix cylinders below it (or zero if it extends a chosen leaf). Greedy lexicographic extension using these exact counts constructs each new leaf in at most its length times |Sigma| tests, each involving at most |C| occupied leaves. Integer sizes are polynomial in total input length for fixed alphabet, and the algorithm outputs exactly |C| words. This also supplies a direct stock test on C, so the value of (1) is the structural theorem and lifting of known base cases, not a claim that the stock decision was previously computationally hard.

## 3. Strictly decreasing residual compression

Let E consist of the nonempty edge differences between a source word and its nearest proper source-prefix ancestor. There is one edge per nonminimal source word. Any proper source-prefix difference is a concatenation of one or more successive edge differences, so its first edge is a prefix of it. Hence T=prefix-minimal(E), and |T|<=|C|-|P|.

If T is nonempty, choose one distinct nonminimal endpoint witnessing each t in T. Its length is strictly larger than |t|. Therefore

    |P|+|T| <= |C|,
    sum_{p in P}|p| + sum_{t in T}|t| < sum_{c in C}|c|.

If P and T are disjoint, compression replaces C by the smaller finite set P union T. Repeat, or stop when the compressed dictionary has any known exact prefixification (for example A37's prefix-free-residual or common-power theorem). An iteration reaching a prefix code proves exact prefixification of the starting dictionary, regardless of intermediate UD status. If P,T intersect, use the multiset stock criterion or stop the set-valued iteration; silently removing duplicates is invalid. If the compressed stock is negative, (1) may still be nonnegative through N and L, so failure of this sufficient test is not a counterexample. Every step has a decreasing positive integral length budget.

## 4. Examples genuinely outside earlier residual-shape criteria

(a) C={ab,aab,abb,aabbab}. Its only proper prefix differences are b and bab, incomparable with all source words. Thus its full residual closure is {b,bab}; this is neither prefix-free nor a common-power set. Naively moving each whole residual in front gives bab and babaab, a prefix collision. Formula (1) proves exact realization; one output is {ab,bab,aab,aaabbb}. All words are mixed.

An unbounded terminal example is C_m={ab} union {ab r_1...r_j: 1<=j<=m}, with r_i=ba for odd i and bba for even i. All source words start a, all proper differences start b, so no SP transition exists. The residual set contains the nested prefixes r_1, r_1r_2,...,r_1...r_m (arbitrary chain height), and includes ba and bba for m>=2, which cannot be powers of one word. Thus the theorem is not a bounded-height extension.

(b) Nonterminal compression really enlarges the class. Take

    C = {aaaba, abaabba, abba, abbaab, bbaaaba}.

Its exact SP closure is {aabba,ab,ba,baab}; reversal has closure {aa,aabb,aba,bb}. Both have comparable residuals, neither is a common-power family, and the forward residual ab is comparable with abba. The compression chain is

    {aaaba,ab,abaabba,abba,bbaaaba}
      -> {aaaba,aabba,ab,ba,bbaaaba},

the last a prefix code. The original source has exact prefix realization {aabb,aaaab,aaabbb,aaababb,aaabbab}, all mixed. Thus even choosing the better orientation of the earlier prefix-free-residual/common-power criteria does not establish this example, whereas two compression steps do. No claim is made that these examples defeat every other earlier sufficient class.

## 5. Exact last-factor context in the no-transition class

This also repairs the information loss exhibited by A14 in #5596. Assume all initial residuals are incomparable with C. At a nonempty root u=c_1...c_m in C*, let V_c={r!=epsilon:c r in C}. The exact probability of no later root under independent Bernoulli continuation is

    s(u) = 1-U(C)-U(V_(c_m)),                              (3)

where U is prefix-cylinder union mass. To prove this, compare the codeword factorization of any longer root w starting with u with the displayed factorization of u. If they first differ at an actual factor c_i, one of the two differing codewords is a proper prefix of the other. If the alternative factor is shorter, its residual is comparable with the next alternative codeword, since w extends u and contains all of c_i. If the alternative factor is longer and i<m, its residual is comparable with c_(i+1). Both contradict the hypothesis. Thus they either agree through u, giving a next source word, or differ at the last actual factor by extending it with a member of V_(c_m). Conversely either such continuation prefix completes a later root. The C and V_c cylinders are disjoint by hypothesis, proving (3).

For a finite UD binary code with no pure-a word, the root law nu(u)=delta mu(u) is a probability distribution (A46's [first-dead theorem](first-dead-reserve-agent46.md), or A37's [root-chain proof](sp-root-chain-marker-agent37.md)). Each root has unique factorization, so the mass of those with last word c is mu(c). The empty-root term yields delta U(C)=sum_{u!=epsilon}nu(u)s(u). Thus (3) recovers the *entire* deficit exactly from the last-factor contexts in this class:

    delta = [sum_c mu(c) (1-U(C)-U(V_c))]/U(C).             (4)

For A14's family R1={a^M}; V_c={a^M} for a selected short base and is empty otherwise. With S,T the selected and unselected base masses, U=S+T and F=(1+p^M)S+T, (4) is [F(1-U)-S p^M]/U = 1-F exactly. The global-gap adaptive certificate can be exponentially smaller than p^K/n even here; the correct local completion context recovers the missing slack. This does not provide a uniform bound for arbitrary residual transitions. The compressed trie theorem above additionally solves the actual joint cardinality task on the entire no-transition class, including this family.

## 6. Reproduction and limitations

[Python](../sims/residual-lift-agent104/residual_lift.py) reconstructs the literal prefix forest, checks (1) coefficientwise through twice the maximum source length, checks cardinality/length decrease, and constructs exact prefix representatives by multinomial unranking. Local run: all 21,356 UD sets of 1..4 words from the binary words of lengths 1..4, including 15,570 terminal inputs and 18,604 positive compressed stocks; 2,718 seeded UD sets in 3,000 draws of 1..13 words of lengths through 8. Every checked implication and constructor passed. The finite check is diagnostic, not a premise.

[Lean](../sims/residual-lift-agent104/CompressedResidual104.lean) kernel-checks the convolution identities, support, well-founded nonnegativity, uniqueness of the homogeneous stock recurrence and the full coefficient-level lifting theorem (given the forest identity and stock recurrences), with Lean 4.36.0-rc2 b35cb10 and strict --error=hasSorry -DwarningAsError=true. Seven named axiom reports use only standard propext, Quot.sound and, for the induction and final lift, Classical.choice. The literal forest/counting and multinomial constructor are handwritten; no end-to-end formalization is claimed.

The repository comparison is A37's [prefix-free residual](prefix-residual-agent37.md), [common-power residual](power-residual-agent37.md), and earlier [direct rotation](residual-antichain-agent37.md); neither shape restriction is required here. The exact local slack builds on A46 rather than claiming its underlying root law as new. Historical priority remains open: Mauceri and Restivo, "A family of codes commutatively equivalent to prefix codes", IPL 12 (1981) 1-4, DOI 10.1016/0020-0190(81)90064-8, is directly relevant; metadata accessed 2026-12-14 but full theorem unavailable. No claim of world priority, original-solution count change or unrestricted theorem.
