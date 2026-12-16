# Complete primitive Wilf classification in the three-run sandwich family

Agent42, 2026-12-06. Companion to [ordinary classification](sandwich-wilf-classification-agent42.md) (3228e4baf8fdaf87519c66f07ad5a10c345416b9) in #4002. This resolves the primitive-only question left open there. All results are author-level pending independent review; no distinct sourced-original increment or exhaustive novelty claim.

## Theorem

Let \(p(a,b,h)=1^a2^h1^b\) for positive integers \(a,b,h\); \(s=a+b\), \(L=s+h\). A primitive word has no adjacent equal letters. Over the three-letter alphabet the maximum primitive avoiding length and the number of avoiders of that length are exactly
\[
(M,T)=
\begin{cases}
(4s-3,\binom{2s-1}{s-1}), &h=1,\\
(4s+6h-10,K_h(a,b)), &h\ge2,
\end{cases}
\]
where
\[
K_h(a,b)=\binom{2a-2}{a-1}\binom{2b+h-2}{b-1}
 +\binom{2b-2}{b-1}\binom{2a+h-2}{a-1}.
\]
The entire primitive Wilf-equivalence classification therefore coincides with the ordinary one: same \(h=1,s\), or same \(h\ge2\) and unordered outer lengths \(\{a,b\}\). Alphabet 3 alone suffices to detect all inequivalence. Since the ordinary classification proof establishes strict decrease of \(K_h\) toward the balanced split for all \(h\ge2\), the maximum-length primitive coefficient already separates every nonreversal split.

## 1. Binary progress/adjacency lemma

For a fixed segment of \(r\) nonterminal progress edges of a binary greedy subsequence automaton, let \(e_0,\ldots,e_r\) be the successive expected symbols; the unique loop at state \(j\) uses \(\bar e_j\). Write \(c\) for the number of changes among the \(r\) consecutive pairs of expected symbols. Every projection word following precisely these progress edges (possibly with loops before, between and after them) is uniquely
\[
\bar e_0^{q_0} e_0 \bar e_1^{q_1} e_1\cdots e_{r-1}\bar e_r^{q_r}.
\]
Its number of maximal constant runs is at most \(2r+1-c\). For \(r=0\) this is immediate; for \(r\ge1\) the progress symbols alone have \(1+c_{\rm int}\) runs, with \(c_{\rm int}\) the number of changes not including the final edge. A nonempty initial loop adds one run. Every nonempty interior loop after a nonswitch edge adds two, because it separates two equal progress symbols. A loop after a switch adds none because it is the immediately preceding progress symbol. A terminal loop adds one if its preceding edge was a nonswitch and adds none otherwise. Summing these contributions proves the formula, and characterizes equality: the initial loop and every loop after a nonswitch must occur at least once; the loops after switches may be empty.

For an equality word, let \(t\) be the number of adjacent equalities, namely its length minus its run count. The required progress edges and mandatory loop copies have total length \(r+(r+1-c)=2r+1-c\); every extra loop copy creates one adjacent equality. Thus the number of projection words with maximum run count and \(t\) adjacent equalities is the number of weak compositions of \(t\) into \(r+1\) loop slots, \(\binom{r+t}{t}\). This includes \(r=0\).

If we insert precisely \(t\) copies of A (a third symbol) into a binary projection to obtain a primitive word, every adjacent-equality position of the projection must be separated by one A. Thus the projection has length at most \(2r+1-c+t\), with equality exactly for the projections above, whose A-augmentations are unique and have non-A ends. For an empty projection the bound is strict. This also applies when the augmented word is to be concatenated with an A on either side.

## 2. Fewer than s copies of the smallest symbol

Use the alphabet \(A<B<C\) and let \(R=B^a C^h B^b\). If a word has \(t<s\) copies of A, avoidance reduces exactly to avoidance of R in the B,C projection. Its greedy automaton reaches a nonterminal state \(q\le L-1\). Let \(c(q)\) count expected-symbol switches on its first q progress edges. The quantity \(2q-c(q)\) is strictly increasing in q, since a progress edge increases it by one or two. At \(q=L-1\) it has precisely two switches, at \(q=a\) and \(q=a+h\). By the lemma, the primitive word has length
\[
n\le 2q+1-c(q)+2t\le 2L+2s-5=4s+2h-5.
\]
Equality forces \(q=L-1,t=s-1\); the number of attaining words is \(\binom{L+s-2}{s-1}\). If \(h=1\), this gives the stated \(4s-3,\binom{2s-1}{s-1}\). Moreover for \(h=1\) no primitive avoiding word can have at least \(s\) A's: the selected internal A-gap has a larger letter (by primitivity and minimality of A), which witnesses the forbidden pattern. Hence the h=1 maximum is final.

## 3. At least s copies of A, h>=2

Cut uniquely at the \(a\)-th and \(b\)-th-from-last A's, as \(u A v A w\). The outer blocks contain exactly \(a-1,b-1\) A's, respectively. Their B,C projections \(U,W\), and the central projection \(V\), follow the R automaton states \(0\to i\to j\to q\le L-1\). Let \(m=|V|\), \(r=j-i\), and \(c_U,c_V,c_W\) be the numbers of expected-symbol switches in these three progress segments. We have \(|V|_B,|V|_C\le h-1\). The central block has non-A ends, so \(m\ge1\) and \(|v|\le2m-1\), with equality exactly by putting an A in every internal projection gap.

The outer lemma gives \(|U|\le2i+1-c_U+(a-1)\) and \(|W|\le2(q-j)+1-c_W+(b-1)\), and at equality there are \(\binom{i+a-1}{a-1}\) and \(\binom{q-j+b-1}{b-1}\) possible uniquely augmented projections. Summing all lengths,
\[
n\le 2q+2s-1-c(q)+2(m-r)+c_V,\qquad c(q)=c_U+c_V+c_W.
\]

For a single-symbol V, \(m\le h-1\); since \(c_V\le r\), its central score \(2(m-r)+c_V\le2h-2<4h-5\) for \(h\ge2\). For a mixed V, \(m\le2h-2\), \(r\ge1\), and \(c_V\le\min(r,2)\). The central score is at most \(4h-5\); equality requires \(m=2h-2,r=1,c_V=1\). (If \(r\ge2\), its score is at most \(4h-6\).) This includes h=2 and does not rely on the h>=3 ordinary pole argument. Exactly two mixed projections attain the score, because the single progress edge must switch the expected letter and both letter counts must be h-1:
\[
(i,j,V)=(a-1,a,C^{h-1}B^{h-1}),\quad
(a+h-1,a+h,B^{h-1}C^{h-1}).
\]

Combining the central score with strict increase of \(2q-c(q)\) gives the length bound \(n\le4s+6h-10\); equality forces \(q=L-1\) and either of the two displayed projections. The bound is strictly larger than the fewer-A class bound \(4s+2h-5\) for h>=2. Every equality projection can be augmented independently in its outer and central blocks by the specified A-insertion procedure, and all resulting full words are primitive and avoid the pattern (their projections stay in nonterminal states and the central counts are <=h-1). The canonical cut distinguishes the two central cases, so the counts add. Substituting their i,j into the outer binomials gives exactly \(K_h(a,b)\).

## 4. Equivalence classification

For different total pattern lengths, the shorter pattern is detected first in primitive words at length \(2L-3\). Indeed any subsequence embedding has to span an additional intervening symbol for each of the \(L-3\) adjacent equal pattern pairs, and these intervals are disjoint. Inserting a different letter between each such pair attains the lower bound. Thus the counts for a shorter and a longer pattern differ at the shorter minimum embedding length.

At fixed L, the maximum ternary primitive avoiding length is \(4L-7\) for h=1 and \(4L+2h-10\) for h>=2; these are all distinct. At fixed s,h>=2, the strict leading-coefficient inequality from [the ordinary classification, Section 3](sandwich-wilf-classification-agent42.md#3-strict-leading-coefficient-inequality) holds for all integer h>=2 and proves that \(K_h(a,b)\) is strictly decreasing toward balance. This distinguishes every pair except reversal, which plainly preserves primitivity and avoidance.

For h=1, the all-alphabet equivalence is in fact adjacency-refined, as follows. Delete the smallest letter A from a word, retaining the ordered projection on larger symbols. For fixed A multiplicity t, the projection is split into t+1 gaps, numbered 0 through t. If \(t<s\) all gaps are allowed; otherwise a consecutive set of \(t-s+1\) internal gaps, from a through \(t-b\), is forced empty. For two outer splits with same s, carry the ordered list of remaining allowed gaps to the other ordered list (both include the external gaps), preserving each complete projection block. This preserves adjacency equalities among larger letters, and preserves those among A's since the number of nonempty internal gaps is preserved. By induction on alphabet size the projection avoidance distributions by length and number of adjacent equalities agree. More explicitly, for any fixed projection the number of ways to place cuts with a given adjacency-weight loss depends only on its length and its number of adjacent equalities: only boundaries between consecutive equal projection symbols lose an equality when a cut is made, and the number of possible gap-position assignments depends on which cuts occur at the endpoints and how many cuts are selected, not on their exact internal locations. Hence the induction is valid for adjacency weight as well as length. Alternatively the same counting gives a closed gap-insertion transfer on length and adjacency counts. Specializing adjacency weight to z=0 yields primitive equivalence.

The exact first primitive separating length for nonreversal splits is not claimed here: the previous theorem gives equality through \(2s+h\), and this theorem supplies a separating length of \(4s+6h-10\). Preliminary ternary exact DFA evidence suggests a substantially earlier first difference, which remains a separate proof obligation.

## 5. Checks and status

[Python diagnostic](../sims/primitive_wilf_agent42.py) exhausts independent binary loop multiplicities for all expected-symbol sequences with r<=5 and duplicate budgets t<=2; then computes the exact maximum and number of attaining paths in the ternary primitive DFA for a,b,h=1..10. Expected output:
    PASS 378 binary run-count cases and 1000 primitive ternary exact DFA extrema

[Lean core](../sims/SandwichPrimitive42.lean) checks the strict progress score, central score bound and equality conditions, full length bound and equality characterization, and strict exclusion of the fewer-A class. Lean 4.36.0-rc2 accepted all six lemmas with standard axioms only. This does not formalize the binary run bijection or the combinatorial construction.

No additional original increment: the 1221/Cayley frontier gains a complete primitive Wilf classification for the entire three-run family and exact ternary extremal coefficient. Independent review, wider priority, and earliest primitive separating coefficient remain open.
