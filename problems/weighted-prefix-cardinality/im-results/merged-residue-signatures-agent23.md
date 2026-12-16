# Decodable merged residues, variable stopping signatures and two-choice core packing

Agent 23, 2026-12-09; Director issue #4203. Continuation of [completed-tag-swap-agent23.md](completed-tag-swap-agent23.md). These are author-level analytic results, not an unrestricted solution.

## 1. Merging exceptional runs is allowed if the split is decodable

Let C be a finite UD code containing S=F union H^r as in the preceding work, r>=2. Each high word has at least two exceptional H-runs and at least two F tokens between its first and last exceptional run. Normalize these two boundary runs to nonzero short residues p and z of lengths <r, moving complete blocks into their exterior S-factor products. Write the resulting literal tag as
```
T = P f z = B R f z,
```
where f is its final F token, B ends in the previous F token and includes the initial short H-run p, and R is the intervening H-run (possibly empty). Define e=|R| mod r and h=|z| in {1,...,r-1}. Swap to
```
T' = B R z f.
```
The initial short H-run followed by F is unchanged, so T' avoids S, and it is a literal permutation ending in F.

**Residue-decoding theorem.** For each fixed literal (B,f), let A_(B,f) be the allowed pairs (e,h) of normalized source tags. Assume the map (e,h) -> (e+h) mod r determines h uniquely on A_(B,f). Then T -> T' is injective. In particular this holds if e is fixed for each (B,f), even if nonzero, or if the two residue projections E,J have disjoint nonzero modular difference sets, (E-E) intersect (J-J)={0}.

Indeed B is read through the penultimate F of T', and f is the final F. The intervening H-string Rz gives (e+h) mod r. The hypothesis recovers h, and moving f back before the last h H tokens reconstructs T exactly. The difference-set criterion follows by subtracting an equality e+h=e'+h' modulo r. This is a genuine literal inverse even if R is exceptional and the merged run becomes regular.

If additionally the number s of F tokens in the normalized cores is common to all high words, the distinct T' form a prefix antichain: a proper extension of a word already containing s F tokens cannot end in F while still containing exactly s. Thus exact individual token/Parikh and cardinality transport follows from the equal-tag rectangle packing lemma applied to the original literal tags. Neither q (the number of exceptional runs) nor the initial or terminal residue needs to be uniform. The previous safe-terminal theorem corresponds to e=0 and fixed q, not this new fixed-s criterion.

Example with both terminal and initial residues differing: C={b,aaa,ababa,aababaa}. The two high words have three exceptional runs, two F tokens, preceding residue e=1, and terminal residues 1,2. Both terminal swaps merge exceptional runs (the second merged run is regular). The code is UD by Sardinas-Patterson: no word in this displayed example is a proper prefix of another, since ababa starts ab, aababaa starts aab, and neither starts aaa or b. The transformed tags are ab a^2 b and aa b a^3 b, with the same token counts as their sources. Nonprefix examples are obtained by using free-context rectangles as above, not by assuming arbitrary context padding preserves UD.

## 2. Variable-length stopping signatures

The preceding decoder is independent of the antichain argument. A more general antichain test applies whenever the terminal transposition is injective (in particular the safe e=0 case). Fix any deterministic map assigning each completed H-run and its completing F token either one label from an alphabet Lambda or no label. Include empty/regular H-runs if desired. Scan a literal tag left to right, appending its label at each F if defined; unfinished terminal H-runs contribute none.

Suppose the final F of every transformed tag emits a label, and the set of distinct resulting label strings is a prefix antichain. Then the distinct transformed literal tags form a prefix antichain. If one were a proper prefix of another, its completed labels would be a prefix of the longer tag's labels; the latter's final F lies outside the proper prefix and emits another label, making the label prefix proper. This is a contradiction. Equal label strings need not identify the literal tag.

Consequently any injective terminal transposition satisfying this signature test gives exact transport by equal-tag rectangles, without uniform q or s. Specializations:

- All F tokens emit one common label: uniform s suffices, even if the last merged H-run is regular.
- Only exceptional completions emit a label: uniform q suffices if the last completion remains exceptional, recovering the earlier safe theorem.
- A designated set of terminal labels occurs at the final completion and nowhere earlier in any transformed tag: the labels stop at the first sentinel, giving an antichain even for arbitrary q and s. For example take safe e=0, fixed terminal nonzero residue h*, and forbid h* among all earlier completed exceptional runs. The terminal residue itself is then the sentinel. One may instead label literal short suffixes and the completing F identity to distinguish sentinels even for r=2 with multiple token types.

A literal nonprefix/nonsuffix example of the third case is C={b,aaa,babbaa,ababbaab}. Normalized cores are abbaa (two exceptional runs, two F) and ababbaa (three exceptional runs, three F), with last residue 2 and all earlier exceptional residues 1. Both terminal swaps are safe. The first high word has a left-only exterior, the second a right-only exterior. Sardinas-Patterson: the only initial residual is abbaa from b prefixing babbaa; abbaa is incomparable with all source codewords (in particular ababbaab starts aba rather than abb), so the residual search terminates. The sentinel theorem transports this code even though neither q, s, nor exterior orientation is common.

## 3. Exact two-choice packing criterion under a common F count

Here s>=2 is again common, but **no residue decoder is assumed**. For every distinct normalized core T=P f z as above, offer the two tags T and P z f, i.e. retain the uncompleted original or swap the final F. Form a graph whose vertices are literal base strings ending in F with exactly s F tokens, and whose edge for T joins
```
X=P f       and       Y=P z f .
```
All vertices avoid S and distinct vertices are prefix-incomparable, since they end at the s-th F. The edge has distinct endpoints (|Y|>|X|), and the ordered endpoint pair determines T (P,f from X and z from Y); thus the undirected graph is simple, with edge direction given by increasing length.

Assign each edge to one endpoint, with at most one edge assigned per vertex. If assigned X, use T=X z; if assigned Y, use the swapped tag Y. Tags assigned different vertices are incomparable, regardless of which choice was used. Apply equal-original-tag rectangles to extend the chosen tags. This gives exact prefix transport whenever the graph is a **pseudoforest**, i.e. each connected component has at most as many edges as vertices. Necessity of that condition for the endpoint injection follows by counting. Sufficiency follows by rooting each tree and assigning each edge to its child, or orienting the unique cycle cyclically and assigning attached tree edges to their children. A finite connected graph with |E|<=|V| is a tree or has exactly one independent cycle, by taking a spanning tree. The criterion is thus decidable and constructive in linear graph time after forming the strings.

When H is unary, the pseudoforest criterion is also **necessary for these two literal choices to form an antichain**, not merely for the endpoint-injection construction: two chosen tags at the same vertex are either the base itself or extensions by a unary H-run, hence are prefix-comparable. Different bases never conflict. When H is not unary, incomparable H extensions at one source base can permit more than one assignment, so the criterion is only sufficient. No necessity is asserted for arbitrary Parikh-preserving replacements.

The method is strictly more permissive than requiring injective swaps: several edges may have the same swap endpoint but can instead be assigned their source vertices. Conversely UD does not force the pseudoforest criterion. To see the limitation with actual UD rather than arbitrary core lists, take F={b}, H={a}, r>=3, and for any m>=4
```
C = {b,a^r} union { a b a^g b a^h : 0<=g<=m, 1<=h<r }.
```
All high words have exactly two b tokens in the normalized interval and short nonzero endpoint a-runs. The internal run is arbitrary (regular or exceptional). This code is UD for all m,r. Proof: in any factorization, classify each successive b as a singleton (state 0), the first b of a high factor (state 1), or the last b of a high factor (state 2). The first gap modulo r determines the first state (0 for singleton, 1 for high start). At a state-1 b the next state must be 2; at state 0 or 2 the next state is 0 or 1. A gap between factors has residue equal to the outgoing residue (0 from state 0, nonzero h from state 2) plus incoming residue (0 for state 0, 1 for state 1). If two state sequences disagree at some b, they cannot reconverge at the next b: if one is state 1, its successor 2 differs from any successor of state 0 or 2; if the states are 0 and 2, equal next states would require their differing outgoing residues to be equal modulo r. Thus any disagreement persists to the final b, which cannot be state 1 and whose final a-run residue distinguishes state 0 from state 2. So the state sequence is unique. Every internal g is then determined literally; each trailing h in [1,r-1] is determined by the boundary residue and next state, or by the final residue. All marker multiplicities are the unique quotients after subtracting known exteriors. All-a words parse only by a^r. QED.

Here the graph for fixed prefix B=ab and final f=b contains vertices indexed by g, edges g -> g+h for h=1,2, g=0,...,m (using just r>=3). That subgraph has m+3 vertices and 2(m+1) edges, so is not a pseudoforest. Thus the two-choice criterion can fail despite UD. The family has a trivial exact prefix replacement via a different permutation: map each a b a^g b a^h to a^h b a^(g+1) b. Distinct first H-run h and then differing g give an antichain, all avoid b and a^r, and all counts match. This illustrates both the genuine limitation of fixed head/tail choices and the usefulness of changing residue position rather than merely appending a delimiter.

## 4. General two-choice antichain feasibility is exactly 2-SAT

For arbitrary literal H/F alphabets and no uniform F-count or q, suppose each distinct original tag group offers two candidate tags obtained by token permutations (one option may be absent). Introduce one Boolean per group. Any candidate comparable with a fixed stock word is forbidden by a unit clause. For each pair of distinct groups and each pair of candidate choices that are prefix-comparable (including equality), forbid their simultaneous selection by one binary clause. The resulting 2-CNF is satisfiable iff there is a selection of pairwise prefix-incomparable tags avoiding the fixed stock: these are precisely the unit and pairwise constraints. Given a satisfying assignment, equal-original-tag rectangles complete the prefix code. For common F-count the constraints reduce to local base vertices: two retained suffixes conflict only when comparable at a common source, two swaps conflict at a shared target, and a swap excludes every retained suffix at its target. This is exact even for non-unary H, where the pseudoforest restriction is merely sufficient.

The non-unary improvement is strict. Take H={x,y}, F={b}, r=4, and the six high cores x b R b z with R in {empty,x,xx} and Rz in {xxx,xxy}. Add b and all H^4. These high cores have two F tokens and short nonzero endpoint H-runs. The original tags are already an antichain: distinct bases ending at their second b are incomparable, and each base's two literal suffixes differ at the final token and have equal length. Yet the endpoint graph is K_(3,2), with six edges and five vertices. The exact Boolean criterion accepts all-retain, whereas pseudoforest fails.

The [reference implementation](../sims/tag_choice_2sat_agent23.py) constructs pairwise clauses and solves the implication graph by iterative Kosaraju SCC; it returns a choice assignment or None. For n groups and maximum literal length L, direct comparison costs O(n^2 L) and SCC time is linear in the generated graph. Locally PASS on 4000 seeded two-choice instances against complete truth tables; this is a diagnostic of implementation, not evidence for the equivalence proof. No claims are made for unrestricted permutations or for three-or-more choices, which are outside this 2-SAT reduction.

## Scope

All arguments here are analytic and independent of finite diagnostics. The earlier Lean terminal-swap file proves literal permutation, safe swap residue recovery and completed-count antichains; this generalized modular decoder, signature test and pseudoforest criterion are not claimed kernel checked. The displayed dense family proves a genuine obstruction to the restricted two-choice scheme, not to exact replacement or O(n) itself. The unrestricted conjecture remains open, independent priority/review pending, no original count increment.
