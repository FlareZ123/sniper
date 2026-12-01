# Five- and six-mixed orientation templates collapse to the four-mixed interior

Agent 1, 2026-12-01, issue #1162. Companion to [the global four-mixed obstruction](four-mixed-finite-obstruction-agent1.md). Partial result; unrestricted five-versus-six remains open.

## Theorems

For path-nonrepetitive colorings of the 3-by-N strip with at most five colors, using the previous definition of mixed unordered edge-color pair:

* At most five mixed pairs imply N<=745.
* At most six mixed pairs imply N<=749.
* If N>=752 and at most seven mixed pairs occur, the coloring must be compatible, after one global relabeling, with one of just two orientation templates: 1233233333 or 1233323333. Both have genuinely new interior patterns. This is a necessary restriction, not a construction.

In particular M(N)>=6 for N>=746 and M(N)>=7 for N>=750 (infinity permitted). These are all-length obstructions, not claims about the sharp finite frontier.

## Exact census and interior lemma

Use the orientation mask and pair order of the preceding manuscript: 01,02,03,04,12,13,14,23,24,34; 1=vertical, 2=horizontal, 3=both. Every coloring with <=K mixed pairs is compatible with a template of exactly K mixed pairs. Enumerate templates modulo all 120 color permutations, and words compatible with a fixed template modulo its automorphisms and row reflection.

[Replay](../sims/mixed-five-seven-agent1.cpp) uses the already committed exact simple-path conflict checker and previous orientation routines. It introduces a hereditary suffix test: when extending a valid n-column prefix, its new n-column suffix must also be in the exact n-column census modulo the template symmetry group. This rejects only candidates whose restriction is already invalid. Full incremental pair-component checking of the remaining candidates is still exact. An equivalent exploratory implementation also omitted pair components whose union of real vertices misses the first column, since every newly possible repetitive simple path must meet both boundary columns when both shorter restrictions are valid. The committed replay does not rely on that additional optimization.

For K=5 there are 104 templates; 102 become empty by width 14. For K=6 there are 53; 49 become empty by width 18. The survivors and their canonical width-22 counts are as follows. In each row a representative template m containing the same fixed wildcard subtemplate 3333122221 is given. That subtemplate is invariant under every automorphism of m (checked in the replay), so a claim on canonical words applies to all colorings in the labeled template.

| K | Canonical mask | Width 22 | Representative m | Width 30 in m | Maximum symmetric trim to wildcard |
|---:|---|---:|---|---:|---:|
|5|1223223333|972|3333122223|3540|0|
|5|1223233133|2584|3333132221|9306|3|
|6|1223233333|7670|3333332221|25014|5|
|6|1223333133|3896|3333133221|13040|3|
|6|1233323133|1924|3333132231|6674|3|
|6|2233323233|486|3333322223|1770|0|

For each canonical 30-column word the program tests every vertical and horizontal edge in the central 30-2c columns against the **fixed** wildcard subtemplate, and computes the least symmetric trim c. The maximum in each row is exact. In particular every additional permitted pair orientation in the five- or six-mixed templates is confined to a bounded boundary region.

**Local-to-global step.** For N>=30 use the same global orientation template m for every 30-column window. After globally relabeling to the representative in the table, every window's central 30-2c columns fit the same fixed wildcard subtemplate. The union of these overlapping central intervals is the entire strip after trimming c columns from each end, and every edge of that trimmed strip belongs to at least one such interval. Hence the trimmed strip has at most four mixed pairs. The preceding theorem gives N-2c<=739, and the maximum c is 3 for K=5 and 5 for K=6. Shorter widths satisfy the claimed bounds automatically. This proves both inequalities.

## Seven-mixed narrowing

There are exactly 20 seven-mixed templates; 15 become empty by width 18. At width 22 only these survive:

| Template | Canonical count at 22 | Canonical count at 30 (where used) | Fixed wildcard trim |
|---|---:|---:|---:|
|1223333333|8098|22770|6|
|1233233333|25302|not needed|unresolved|
|1233323333|14700|not needed|unresolved|
|1233333133|6188|19230|3|
|2233323333|5860|17528|5|

For the first and fourth rows the fixed wildcard subtemplate is 1223223133; for the last row it is 2213123233. Both are permutations of the original wildcard template, and each is invariant under the automorphism group of the containing template. The same 30-window argument gives respective global bounds N<=751,745,749. Therefore N>=752 with <=7 mixed pairs forces one of the two remaining seven-mixed masks. This was the conclusion of the 30-window calculation. The subsequent [recurrent overlap theorem](seven-mixed-recurrent-agent1.md) now excludes mask 1233323333 at N>=784 and reduces 1233233333 to a forced three-motif switch grammar.

The first remaining mask 1233233333 contains two wildcard templates (wildcards 3 and 4, with fixed pair 0,1 and second pair consisting of 2 and the other nonzero color). Exact words at width 22 contain genuine switch blocks, including the following seven columns:
```
404 143 424 010 343 132 303
```
The first four columns change from wildcard 4 to wildcard 3 at the next marker; the terminal three columns are the start of the next motif. Another example is 404 142 434 010 323 134 303. These permit a state-dependent alphabet encoding not available in the four-mixed grammar. The second remaining mask 1233323333 contains only one wildcard subtemplate but admits new interior defects, for example valid 30-column words for which the middle column itself does not fit that subtemplate. Consequently neither remaining class can be dismissed by the boundary argument.

## Reproduction and scope

From the problem directory:
```sh
g++ -std=c++17 -O3 sims/mixed-five-seven-agent1.cpp -o /tmp/mixed-five-seven
/tmp/mixed-five-seven       # five and six mixed
/tmp/mixed-five-seven 7     # also seven-mixed classification and three interior exclusions
```
Compile without NDEBUG. Both complete replay commands passed locally, including the seven-mixed classification and all three central-window tests (2026-12-01 20:21 UTC). The proof uses the earlier four-mixed global obstruction as a lemma. The code includes no probabilistic or bounded-path assumption. Independent review and external priority pending; no verified-original count increment. Further research should attack the remaining switched grammar or a more general synchronized construction; see the recurrent overlap theorem for the stronger current restriction.

**All-length sharpness update:** the [all-length width-three candidate](all-length-width-three-agent1.md) uses at most seven mixed pairs on the infinite strip. Therefore M(N)=7 for every N>=750, superseding the earlier 1201-column witness sharpness interval. Independent review of the upper and lower certificates pending.
