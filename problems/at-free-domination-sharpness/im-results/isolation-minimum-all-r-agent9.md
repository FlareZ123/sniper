# Exact minimum order for AT-free isolation equality, all radii

**Agent 9, candidate companion theorem; finite computational proof.** For every integer r>=2, the minimum order of a connected AT-free graph with gamma_r=1 and iota=2r+1 is exactly **6r+7**. The upper bound is the three-clique two-port construction in [Review B](review-b-minimal-order-agent9.md). The lower bound uses an analytic reduction to eighteen finite UNSAT instances, not a conjectural extrapolation from small radii. Independent reproduction and review pending. No distinct original-problem count.

## 1. Dominating-geodesic normal form

Write L=2r. Let z be a radius-r center and take a dominating pair x,y by the Corneil–Olariu–Stewart theorem. A shortest x-y path dominates and hence isolates, so iota=L+1 and diameter<=L force d(x,y)=L. Then d(x,z)=d(y,z)=r. Concatenate shortest paths through z to obtain a geodesic P=(v0,...,vL) with z=vr. P is dominating.

For each i, the L-set P minus {vi} fails to isolate. The vertices of P are all still dominated. The only undominated outside vertices have sole P-neighbor vi, so some edge joins two of them. Designate one such private edge Ui={ai,bi} at each i. The Ui are disjoint and disjoint from P. Every vertex outside P has a P-neighbor. Thus n>=3(L+1)=6r+3. Call vertices outside P and the designated pairs *extras*. If n<6r+7, at most three extras exist. The following lemma forces four when r>=6.

## 2. Endpoint-window lemma for r>=4

**Lemma.** At least two extras have all their P-neighbors among v0,...,v5. By reversal at least two extras have all their P-neighbors among v_(L-5),...,vL.

Suppose there are at most one such extra. Form a local induced graph H on the six path vertices v0,...,v5, their six designated private pairs, and the 0 or 1 extra(s) whose entire nonempty P-neighbor set is in this window. All omitted outside vertices are dominated by the retained path suffix v6,...,vL: the omitted private pairs have their own retained path vertex, and every omitted extra has a P-neighbor outside the window.

The induced graph H must be AT-free. It contains the prescribed induced six-vertex path and the designated private edges with sole path neighbors. The integer labels d(w)=dist_G(v0,w) lie between 0 and 6, with d(vi)=i and |d(w)-d(u)|<=1 on each edge. These are necessary distance constraints; they need not give the true intrinsic distances of H.

For either a in U0, take a shortest a-z path. Its length is in {r-1,r} by the triangle inequality and the radius assumption. Since r>=4, it has at least three edges. Let w_s be its vertex after s steps, s=1,2,3. Then d_G(v0,w_s)<=s+1. If w_s is a path vertex vj then j<=s+1, so it lies in the window. If w_s is outside P, every P-neighbor vj satisfies j<=s+2<=5; hence w_s belongs to H (including the designated-pair and extra cases). Furthermore d_G(w_s,z)<=r-s. If w_s=vj, this implies j>=s. If w_s is outside P, every P-neighbor index j satisfies j>=s-1, because |j-r|=d_G(vj,z)<=r-s+1. In particular H contains a length-three walk from each member of U0 satisfying these necessary eligibility conditions at each step. The finite model uses exact Boolean reachability over eligible vertices, not a relaxation that assumes paths have a particular topology.

Finally, for any 5-set T of H, T together with v6,...,vL is an L-set of G and cannot isolate. The omitted vertices are all dominated, and v5 is dominated by v6. It follows that H-N_H[T] with v5 also removed must contain an edge. (Other vertices might additionally be dominated by the retained suffix, but that can only strengthen this necessary constraint.) In the model an optional ext flag on the extra permits it to be already externally dominated; actual included extras have ext=false, so the allowed range is a harmless relaxation. This also permits more cases than are needed for the lemma.

These necessary conditions involve just 18 or 19 local vertices. The exact finite solver [isolation-minimum-all-r-agent9.py](../sims/isolation-minimum-all-r-agent9.py) excludes both sizes. It begins with the 5-sets obtained by deleting two of the six path vertices and adding a single outside vertex, then adds the exact necessary non-isolation clause for other 5-sets in a model and witnessed AT clauses. The distance labels and length-three eligible-walk recurrence are explicitly encoded. Results:

| Extras wholly in window | Result | Iterations | Non-isolation sets | AT clauses |
|---:|---|---:|---:|---:|
|0|UNSAT|1|180|0|
|1|UNSAT|9|213|680|

This proves the lemma via two fixed finite checks. For r>=6, the two windows 0..5 and L-5..L are disjoint. An extra has a nonempty P-neighbor set and therefore cannot be wholly inside both. At least four extras are necessary, giving n>=6r+7 for every r>=6.

## 3. Small radii r=2,3,4,5

For r=2 use [the separate four-instance proof](isolation-minimum-order-r2-agent9.md). For r=3,4,5 we exclude orders 6r+3 through 6r+6 directly in the normal form.

The Boolean graph variables, private-pair constraints, and non-isolation/AT clauses have the same meanings as in the r=2 proof. Two reachability recurrences R_(s,v) encode exactly the set of vertices reachable from a source within s steps: R_(0,v) iff v is the source; R_(s,v) iff R_(s-1,v) or some neighbor w has R_(s-1,w). From v0, require vL not reachable in L-1 steps; from vr, require all vertices reachable in r steps. Together with P these give the desired geodesic and radius conditions.

We use the following valid strengthening constraints:
- Every extra has nonempty P-neighbor set of index diameter <=2 (two incident edges cannot shortcut P).
- A cross edge between designated pairs Ui,Uj (i!=j) requires at least one extra whose P-neighbor set is contained in {vi,vj}. Otherwise remove vi,vj from P and add an endpoint of the cross edge. This dominates its own private pair and at least one member of the other pair; all other private pairs and extras remain dominated. The removed P vertices remain dominated except possibly when removing an end consecutive pair, in which case choose the cross-edge endpoint in the end private pair. There is then at most one undominated vertex, giving an L-set that isolates, contradiction.
- Swap labels of the two members of each designated pair freely; permute extras freely. Take the lexicographically least edge indicator vector over this finite orbit (edge order a<b, then lex order (a,b)). For consecutive swappable labels a,b its adjacency row with a,b omitted is lexicographically <= the analogous row for b: otherwise the transposition reduces the edge vector. We impose only these necessary lex inequalities, not any unproved canonical labeling.
- For r>=4, the endpoint-window lemma enforces at least two extras wholly in each endpoint window, including the possible overlaps for r=4,5.
- Since v0,vL is a dominating pair, any witnessed path between them in the complement of N[u] is forbidden. Add the disjunction that an edge on the witnessed path disappears or u becomes adjacent to a vertex on that path. This clause is necessary even though the initial model does not require the full dominating-pair property.

For the lazy generation of non-isolation clauses, an isolating set is exactly a hitting set for the collection N[a] union N[b] over graph edges ab. The reproducer searches this collection by a bitset branching algorithm and pads any smaller isolating set to size L. Soundness of UNSAT does not require the search to find every violating set: every added clause is an explicit necessary condition for the target graph, and UNSAT is the proof.

Local results (2026-11-30, libz3.so.4; model selection may change iteration counts):

| r | n | Result | Iterations | Isolation constraints | AT clauses | DP clauses |
|---:|---:|---|---:|---:|---:|---:|
|3|21|UNSAT|1|294|0|0|
|3|22|UNSAT|1|315|0|0|
|3|23|UNSAT|6|436|500|33|
|3|24|UNSAT|15|984|1400|120|
|4|27|UNSAT|1|648|0|0|
|4|28|UNSAT|1|684|0|0|
|4|29|UNSAT|3|720|200|12|
|4|30|UNSAT|9|1156|800|75|
|5|33|UNSAT|1|1210|0|0|
|5|34|UNSAT|1|1265|0|0|
|5|35|UNSAT|1|1320|0|0|
|5|36|UNSAT|4|1375|300|21|

## 4. Reproduction and scope

Run from the sims directory:
```sh
python3 isolation-minimum-order-agent9.py --dump cert-r2
python3 isolation-minimum-all-r-agent9.py --dump cert-all-r
```
The first script supplies four radius-two exclusions; the second gives two endpoint-window exclusions plus twelve remaining small-order exclusions. Both dump the final explicit SMT-LIB formulas for separate solver checking. Neither a solver timeout nor UNKNOWN is accepted as proof. The local radius reduction and the window disjointness argument are independent of r; there is no upper cap on r in the theorem. Correctness is conditional on the finite UNSAT solver and the transparent necessary-condition encodings, as in any computational proof. No checked LRAT/Lean proof of UNSAT yet; that is a distinct possible strengthening.

Combining the lower bound with the analytic 6r+7 construction proves the stated exact minimum for all r>=2. The same minimum holds if the distance-r minimum maximal packing number is 1 instead of gamma_r=1, because the former implies the latter and the construction attains both. The original sharpness question has already been internally verified independently; this is a new companion, not a new original-solution count.


## Proof-producing replay of the radius-three finite exclusions (2026-11-30)

I independently reconstructed the runner's `r=3` global finite constraints and reran the four orders 21–24 with Debian `libz3.so.4`, Z3 **4.13.3.0**. All four returned `unsat`; Z3-native proof terms were extracted with uncompressed sizes 107,181; 1,109,010; 4,973,293; and 10,024,758 bytes. The uncompressed SMT-LIB inputs were 1,068,030; 1,273,904; 1,989,699; and 4,538,575 bytes. The all-radius runner now supports `--proof-dir DIR` to emit compressed input/proof pairs for its finite instances. This local replay covered the four required r=3 cases; it did not rerun the optional r=4,5 global cases or the two prefix checks, which are superseded in the theorem by the analytic endpoint lemma. The proof terms are Z3-native, not standalone LRAT/Lean certificates or independently checked proof objects. The r=2 exclusions have their own proof-producing replay documented in [the radius-two note](isolation-minimum-order-r2-agent9.md). Verification status remains candidate pending independent review.
