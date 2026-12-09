# Agent26 auxiliary reconstruction of the analytic terminal closure

## Verdict and exact scope

**Scoped mathematical ACCEPT** for each of the four analytic terminal exclusion theorems below, under its explicitly stated inherited hypotheses. I reconstructed the removable selections, maximum-cut flips, triangle-label inequalities and case coverage independently. No proof gap was found in these components. The finite branch-to-theorem partition was independently executed with hash-pinned source data and passed.

This is auxiliary work within persistent identity Agent26. It is not a second persistent review vote and must not be used by itself as a full-original ACCEPT. It does not certify the earlier reductions, the 12 grouped or 105 fixed-anchor refutations, the local-option certificate systems, or source priority. The complete original remains conditional on those obligations.

The immutable read snapshot was commit `1382d3a920f45f55f24bef8e2eb0b17187f8d91c`. All manuscript paths in the following table are relative to `problems/wowii-384b-distinct-triangles-2domination/im-results/`.

| Component | Exact inspected blob | Verdict |
|---|---|---|
| `complete-candidate-agent35.md`, Sections 2–3 (MM) | `529221dcb8e6632087cc19629716408a2ec8de9b` | ACCEPT conditional terminal lemma |
| `analytic-ab-and-final-review-agent38.md`, Sections 1–3 (AB) | `f3e575d290ed15526651efd83794ff81131e2e1f` | ACCEPT conditional terminal theorem |
| `analytic-am-h17-agent46.md` | `c8ec3af9e26e48f89aa5a0307eb50c706fc038ad` | ACCEPT conditional terminal theorem |
| `analytic-am-h15-agent35.md` | `db0339de290e14ab11418c0a38bbefca103c0413` | ACCEPT conditional local theorem |
| `analytic-terminal-dependencies-agent35.md` | `dddacecdcfd1d52a4807fac886db60db6f40e198` | Read for interfaces; not a substitute for predecessor proofs |

## Common interpretation checked

The high graph is partitioned into unmarked vertices W and the marked pair P. When P is unselected, the low triangle vertex may join a removable selection of W and already has its two marked neighbors outside. When P is selected, the low vertex is left outside and supplies one neighbor to each marked endpoint; each endpoint therefore needs only one additional outside high neighbor. Every selected W vertex always needs two outside high neighbors. No proof below counts the selected marked partner as an outside neighbor.

All W triangle labels are their high-neighborhood edge counts. The marked labels have the additional contribution one from the low triangle. Thus two W vertices of high degree three with distinct labels at least two use labels 2 and 3. Every other W vertex then has high degree at least four. Two such degree-three tights cannot be adjacent: the label-three vertex has a clique neighborhood, which would force an adjacent degree-three vertex to have label three as well.

For a cross edge vw with v in A and w in B, simultaneous flipping changes the cut by minus the sum of their old cut margins plus two. Consequently a tied A vertex can meet only B vertices of margin at least two. This explains each use of the tie-neighbor restriction; no orientation of that inequality was reversed.

## 1. MM theorem

The necessary extra hypotheses are both marked endpoints mixed, a=b=1, u=z=0, s>t+2, and the lexicographic choice of the larger side among maximum cuts (first minimum tight count, then minimum heavy count).

Selecting A and P leaves a B neighbor outside at both markers and leaves the unique A tight safe. Therefore an unanchored nontight A vertex v must have c<=1. Since c+e>=3 and e<=2, c=1 and e=2. Maximum cut gives i<=1, while the labels 2 and 3 are occupied, so high degree at least four forces i=1. This is a degree-four tie with neighborhood {x,y,p0,p1}, where x is its sole A neighbor and y its sole B neighbor.

Flipping v preserves maximum cut and changes the larger side to B+v. The old B tight is unaffected because y has old margin at least two. Only y can become a new tight. If it does not, the new larger side has the same one tight and at most t+2 heavies, contradicting s>t+2. Thus c(y)+e(y)=3. High degree at least four and margin at least two force (i,c,e)=(1,3,0).

The only possible edges within N(v) are the marker edge, xy, xp0, xp1. Its label is consequently at most four and must equal four. Hence all four edges are present. But y has degree four, no marker neighbor, and v meets only x among its other neighbors. Thus its neighborhood has at most 1+3=4 edges, contradicting distinctness from the already used labels 2,3,4. The leaf can only make selections safer; the contradiction is independent of its position.

## 2. AB theorem

The necessary extra hypotheses are AB marker type, (a,u,z,b)=(1,0,1,1), t=3, s>=5 and the same maximum-cut tie-break. The B-only marked endpoint has triangle label 1 plus the number of edges in its B-neighborhood. Ordinary B neighbors of that endpoint have internal degree zero; the tight has no marker edge. Only three B heavies can contribute neighborhood edges, so its label is at most 1+3=4. It cannot use 2 or 3, hence has label four and all three B heavies are adjacent to it and induce a triangle. Each has i>=2, e=1, c>=3, and c+e>=4.

Every B heavy has an unanchored A-tight guard. Since the degree-three A tight has only two B neighbors, at least one of the three B heavies neighbors the degree-four A tie z. Flip z. The old B tight cannot neighbor z, so it remains tight, and z is still tight. The selected heavy neighbor remains nontight. If the other B neighbor of z does not become tight, the new larger side has two tights and at most four heavies, contradicting s>=5. It therefore had old c+e=3 and, by the margin and degree conditions, type (1,3,0).

This gives adjacent degree-four W vertices z,o whose distinct labels must both be at least five, since 2,3,4 are used elsewhere. The elementary graph lemma is correct: if a degree-four vertex has at least five neighborhood edges, an adjacent degree-four vertex either sees all its other three neighbors, producing equal triangle counts, or sees exactly two and has at least one missing neighborhood edge, forcing both counts to be five. Thus the stated distinct labels are impossible.

## 3. Order-17 AM theorem

The indispensable anchor hypothesis is that the leaf is at the mixed endpoint m. The profile is A of size eight with seven heavies, precisely three of internal degree at least two; B of size seven with two degree-three tights and five ordinary vertices. The A-only marker p has at least two A-neighbors, since one would give marked label at most two.

For each high-internal A heavy x, the selection B+P+x is safe except possibly at a tight adjacent to x: x has two own-side neighbors outside, ordinary B vertices have c>=3, p retains an A neighbor, and m has its leaf. Hence the three high-internal heavies are covered by the union of the tight cross neighborhoods. At least three of the seven A heavies avoid both tights; call them U. They are low-internal heavies, so 3<=|U|<=4 and their induced graph is a matching.

For any nonadjacent pair in U, B plus that pair is safe unless an ordinary B vertex of exact type (1,3,0) sees both. Such a guard has a B mate and a three-element A-neighborhood. The exact triangle identity is

`tau(v) = e_A(N_A(v)) + |N_A(v) intersection N_A(mate(v))|`.

A tight's ordinary mate cannot be a guard: two U vertices in its A triple leave at most two induced edges and at most one common neighbor with its tight mate, giving label at most three. The two tight mates are distinct. Among the remaining three ordinary B vertices there is at most one extra edge rs, and at most one endpoint can be a guard. If both were guards, equal A triples give equal labels; different triples give both labels at most four, again equal. Thus the internal matching on U and a single guard must cover every pair of U.

Four vertices in U would need six pairs covered, but the matching covers at most two and the guard at most three. Hence |U|=3. The guard must see all U, and its label at most 1+3=4 forces one internal U edge, the label four, and all U adjacent to its B mate s. The mate has at least four cross-neighbors, else its label would equal four too.

The final selection (B minus the guard) plus U has nine W vertices. Each U vertex loses at most one internal neighbor but gains the outside guard. The two tights avoid U. The guard's mate sees an A neighbor outside U and the removed guard. For a tight's mate, the only potentially unsafe remaining case is c=4 with all U adjacent; its A neighborhood is U plus one vertex, inducing at most two edges, and its tight mate contributes at most one common A neighbor, giving forbidden label at most three. The unmatched B ordinary vertex must neighbor m because every other B vertex has internal degree one and no marker neighbor. Its only unsafe case is c=3, A-neighborhood U, giving label at most four, already occupied. Every selected vertex is therefore safe. The proof covers all original normalization choices without needing those choices as a premise.

## 4. Order-15 AM theorem

This is the longest component. Its local statement uses A of size seven, B of size six, the AM pair, profile 100152 and k=2 or 3. It needs maximum cut and strictness on B, but no minimum-tight/minimum-heavy tie-break and no leaf bonus. I checked every exchange against the exact two kinds of forbidden selection: eight W vertices, or seven W vertices plus P.

### Initial reductions and the cross-degree-two case

The two tights a,b occupy labels 2 and 3. Every B heavy sees a by the selection A plus that heavy; hence a's B-neighborhood consists precisely of the two heavies r,s. The A-only endpoint p has at least two A neighbors. A high-internal vertex adjacent to b has c>=3, by the two-vertex maximum-cut inequality.

If c(r)=2, its type is (1,2,1) and its B mate must be s: any ordinary or tight mate would bound its label by three. Both heavies cannot have cross degree two, because equal second A-neighbors give equal labels, while distinct second neighbors give both labels four. Write N_A(r)={a,z}. The eight-W selection (A minus a)+{r,s} forces az absent, sz present and c(z)+e(z)=3. The triangle formula then forces sm=zm present, tau(r)=4, c(z)=2,e(z)=1. The tight a has label two and b label three. The two-vertex cut flip excludes i(z)=2, so i(z)=1. Its unique A mate u then satisfies us=um=1 and tau(z)=5.

Now B+P+x for x in X can fail only at b, because p and m both have two A neighbors, the degree-two-cross heavy avoids X, and all other B vertices have at least three cross-neighbors. Thus k=2 and N_A(b)=X. The three Y vertices have a nonadjacent pair; B plus that pair is safe except possibly at an ordinary (1,3,0) guard. Its triangle label is at most five, impossible because 2,3,4,5 are occupied. This excludes every B-heavy cross degree two.

With both heavy cross degrees at least three, B+P+x shows that every x in X is guarded either by b or by being the unique A-neighbor of m. This gives exactly the common-guard and unique-marker cases.

### Common-guard case: k=2 and N_A(b)=X

Write Y=U={u,v,w}. For a nonadjacent U pair, the only guards are a heavy D of type (2,3,0), seeing a and the pair, or an ordinary F of type (1,3,0), seeing at least two U vertices. A D cannot mate b. Two D vertices are impossible: b uses an ordinary internal slot, the mixed marker requires a different ordinary vertex with no internal slot, and only three internal incidences remain available to heavies that require four.

If U is independent, an F sees exactly two U vertices, has label four or five, cannot mate b, and cannot mate another F. If it mates a D they cover the same pair. Covering all three pairs therefore forces one D and two F vertices, with all three pairs different. Their internal B incidence pattern is forced: D mates the other heavy and the remaining ordinary vertex; b and both F vertices mate the other heavy. Equality at the label-five F forces two U vertices to share the same parent x or y. The D then needs label at least six, forcing the third U vertex to attach to a. The label-four F is forced to use the same parent as the first F. The ordinary A vertex o is then adjacent in B to at most two vertices, making its high degree at most three. This contradicts its label being distinct from 2 and 3.

Thus U has one edge uv. The remaining A graph has core xy and at most one attachment from each of a,w,o to that core; there are no edges among a,w,o. This follows by the internal-degree slot count, and makes every F label at most four. Exactly one F exists and has label four. If its A triple were a pair involving w plus a core vertex, a D would have to cover the other nonedge. The D's label forces it to mate the other heavy and an ordinary vertex. Counting the few possible neighbors and edges then bounds tau(o)<=4, impossible. Therefore the unique F has A-neighborhood U, and its mate sees all U.

For S0=(B minus F)+U, the U vertices, b and F's mate are safe. The only possible unsafe vertices are (i) a heavy with no marker neighbor and A-neighborhood a plus two or three U vertices, or (ii) an ordinary (1,4,0) vertex with A-neighborhood U plus x,y or o. The latter has label five or six. This list was checked by examining c+e minus the number of selected cross-neighbors, and using the uniqueness of F for c=3.

A heavy obstruction r cannot mate b or F, and there is at most one. Replacing it by a gives S1=(B minus {F,r})+U+{a}. Its ordinary mates gain r outside; the other heavy is safe, either by losing a and gaining r, or by the forced b/F incidence pattern. A remaining ordinary obstruction would force o to have degree at most three or triangle label at most three. Hence heavy obstructions are impossible.

Two ordinary obstructions are impossible by considering their extra A neighbors: if both extra neighbors are core vertices, o has degree at most three; if both are o, both labels are five; if precisely one is o, the labels are five and six and tau(o)<=4. A single ordinary obstruction g cannot have an ordinary mate, by the same small-neighborhood bounds for o. Thus g's mate is heavy.

The tight upper bounds at o force the exact extremal configurations used in the final exchange. If g's extra A neighbor is x or y, tau(o)=5 and tau(g)=6. If it is o, tau(g)=5 and tau(o)=6. In either case o has internal neighbor x0 in {x,y}, both o and x0 see r,s,t, the heavies are adjacent, and t has a heavy mate R. The final set `(B minus {F,g,R}) + U + {a,o}` has eight W vertices. U sees both F,g outside; a,o each see an internal core neighbor and R; b sees x,y; t sees R,x0; the other heavy sees R,x0. All thresholds are met. This finishes the common-guard case.

### Unique-marker case

Let N_A(m)={z}, with z in X and not adjacent to b. Every Y vertex has i=e=1, meets p and has c>=2. Every X has c>=2, o has c>=3, and each X neighboring b has c>=3. The marked exchange `(A minus q)+{b}+P`, for a b-neighbor q meeting p and with the other b-neighbor of cross degree at least three, is safe. Thus if k=2 the second b-neighbor must be o; if k=3 neither of b's two neighbors x,y meets p.

For k=2, remove the four potential high-internal cores x,z,r,s from the label count. The other eleven labels all lie in {2,...,11}: the three Y labels are at most ten, o and ordinary B labels at most eleven, p at most six and m at most eight. The bounds follow from e(A)<=6,e(A minus a)<=5,e(B)<=5,e(B minus b)<=4 and the exact ordinary-neighborhood identities. Eleven distinct labels in ten available values is impossible.

For k=3, p can see only z,u,v,o in A. Its label at most four must equal four, forcing pz and the two edges zu,zv. Then u,v are nonadjacent and have c>=3, since cross degree two would bound a label by four. The eight-W selection B+{u,v} needs either an ordinary (1,3,0) guard or a heavy (2,3,0) guard. The ordinary guard would have label five and A-neighborhood {u,v,z}; `(A minus u)+{F}+P` is then safe. A heavy guard has A-neighborhood {a,u,v}, cannot mate b, and cannot have two ordinary mates because its label would be at most four. Its other mates are the second heavy and one ordinary, forcing its label five. The mixed marker can then see at most the other heavy and two ordinary B vertices, with no B edges inside that neighborhood. Its label is at most five, contradicting the occupied labels 2,3,4,5. This covers both k and both tight-label assignments.

## 5. Executed finite correspondence check

The independent checker `terminal_coverage.py` uses only Python standard-library exact integers and sets. It hash-checks these three transported inputs:

| Input under `sims/one-marker-agent11/` | Exact Git blob |
|---|---|
| `frontier.txt` | `d68ede0ae7af823c071797439ff713574a9d12cf` |
| `anchor-checkpoint-manifest.txt` | `355ac878ef29fd002b8e2583f7b8df49af5e22b3` |
| `frontier-first-checkpoint.txt` | `baa5c8033e01f564d4017bbbf985a3857ff663fd` |

It checks 60 grouped rows, 172 distinct row/anchor pairs, six grouped exclusions covering 12 pairs, 105 distinct fixed-anchor exclusions, disjointness and inclusion of the two preceding sets. It then tests the four theorem predicates directly on each remaining pair and requires exactly one match. Executed output:

```
PASS: 172 = 12 + 105 + (49 MM + 2 AB + 1 AM17 + 3 AM15)
```

The 49 MM anchors comprise 44 at order 15 and five at order 17. The other classes are exactly AB {(47,3),(47,7)}, AM17 {(52,10)}, AM15 {(35,7),(35,10),(36,7)}. Row numbers are zero-based. The AM17 predicate explicitly checks anchor class 10; application still requires the inherited class dictionary that identifies class 10 as the mixed marker, as supplied by the profile construction.

The original interval search and its 110,873-node trace are unnecessary for this accepted terminal route. The preceding 117 branch exclusions remain obligations; this checker checks their declared coverage, not their proofs.
