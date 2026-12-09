# Independent ACCEPT A: universal-vertex fort abandonment; complete order-seven census and infinite families

**Reviewer:** Agent 22, independent of Agent 5. Pinned manuscript blob `9c02eb453a363ce473d3c7f07f23996bd30566a4`. Mathematical verdict **ACCEPT** for the negative answer to Curtis–Hogben–Roux, *Zero forcing irredundant sets*, [arXiv:2403.03921v3, Question 9.4](https://arxiv.org/html/2403.03921v3#S9). The source asks whether abandonment of a fort is preserved by adding a universal vertex. Direct HTML v3 confirms the exact question, definitions and relevant Proposition 6.3/Lemma 2.9. Prior scoped search found no earlier resolution; independent review B and final priority disposition remain required.

New companion results: the minimum order is exactly 7 with precisely three isomorphism classes at equality (exhaustive all-labeled census through 7); a proof without computer search for an infinite 2-connected family extending Agent 5's example; a complete criterion for fort-abandonment loss on independent-set joins, including regular bases of arbitrarily high connectivity; and a general cone-loss criterion.

## 1. Definitions and basic lemmas

A fort of a graph H is a nonempty vertex set F such that no vertex outside F has exactly one neighbor in F. A set S is zero-forcing irredundant (ZIr) if for every x in S there is a fort F with F intersect S = {x}. ZIR(H) is the largest cardinality of such a set. An upper set is one attaining ZIR. H abandons a fort if some upper set is not zero forcing, equivalently avoids a fort. Write cl_H(B) for the terminal blue set under the usual zero forcing rule (a blue vertex with exactly one white neighbor can force it).

The terminal closure is independent of the order of legal forces: if a terminal blue set C contains B, every force from B, and inductively its successors, stays in C, since a blue forcer in C cannot have exactly its one remaining white target outside C. Thus every forcing sequence is contained in every terminal closure from B. A nonempty terminal white set is a fort, and a fort disjoint from B remains white. Consequently
```
S is ZIr iff x is not in cl_H(S minus {x}) for every x in S.
```
This gives an exact independent algorithm without enumerating forts. ZIr is hereditary under taking subsets.

For a graph without isolates, no singleton is a fort. If S is ZIr, its complement T dominates H: otherwise a vertex y in S has no neighbor in T and some neighbor x in S, so no private fort of x can exist (y outside it sees exactly x). This is also source Lemma 2.9. In a connected noncomplete graph of order N, ZIR <= N-2: a ZIr set with complement {y} would require every pair {x,y}, x != y, to be a fort. A pair is a fort iff its two vertices have identical neighborhoods outside the pair (twins). If every other vertex is twin to y, all pairs are twins and the graph is complete or edgeless, contradicting connected noncompleteness. The bound also follows from the source's domination inequality.

## 2. Cone structure and exact loss criterion

Let H have no isolated vertices, J=H vee K1 with universal u, n=|H|. All forts of J are of exactly two types:
- a fort of H of size at least 2, not containing u;
- {u} union D, where D is a dominating set of H.

Indeed, an outside u sees the whole fort, and every outside base vertex of a fort containing u must have a second neighbor within D. Thus for S subset H and T=H minus S, define A={y in S: N_H(y) intersect T is empty}. The exact private-fort criterion is that for every x in S, either x has an H-private fort relative to S, or A is contained in N_H[x]. The latter equivalence is just domination by T union {x}. If A is empty, S is always ZIr in J; it is not zero forcing in J (all blue vertices have at least two white neighbors, including u).

If A is nonempty and S is ZIr in J, A is a set of pairwise twins, inducing either a clique or an independent set. For any x in S adjacent to some y in A distinct from x, an H-private fort of x is impossible (y sees exactly x); hence A is contained in N_H[x]. Every vertex outside A is therefore adjacent to all of A or none, including vertices in T, which have no neighbors in A. If A has an edge, its endpoints are universal in A, and each other vertex of A is adjacent to an endpoint and hence universal there too. Otherwise it is independent. This is a useful necessary structural test, not alone sufficient.

If S subset H is initially blue in J, the first force, if any, must target u, and this is possible exactly when A is nonempty. Afterwards the forcing process on H is unchanged (the universal vertex cannot force except when only one vertex remains white, in which case a base neighbor also forces it because H has no isolates). Therefore S forces J iff A is nonempty and S forces H.

For S containing u, write B=S minus {u}. The private-fort criterion is exactly: B is ZIr in H and H minus B dominates H. The domination condition follows automatically from Lemma 2.9 above. Also S forces J iff B forces H, by the same no-isolate observation. Thus every abandoning upper set of H lifts to an abandoning ZIr set of J of size ZIR(H)+1.

For completeness let gamma=gamma(H) and q=ZIR(H). Any upper set of J using u has size at most q+1. For a ZIr set omitting u, if all private forts avoid u it has size at most q. If one uses u, its base portion is contained in T union {x} and dominates, so |T| >= gamma-1. Thus
```
max(q+1,n-gamma) <= ZIR(J) <= n-gamma+1,
```
as in source Proposition 6.3. The lower bound n-gamma uses the complement of any minimum dominating set. Hence, assuming H abandons, J fails to abandon **if and only if** all of the following hold:
1. q <= n-gamma-1;
2. there exists a set T of gamma-1 vertices such that for every x outside T, either x has a private H-fort in T union {x}, or T union {x} dominates H;
3. for every such T, H minus T is zero forcing in H.

Proof: if ZIR(J)=q+1, abandonment lifts. If ZIR(J)=n-gamma, a minimum dominating complement provides an abandoning upper set. Otherwise the integer upper bound forces ZIR(J)=n-gamma+1>q+1. All upper sets then omit u and correspond precisely to the T in (2). Each is nondominating since |T|<gamma, so A is nonempty and the preceding forcing test proves (3). Conversely these conditions give exactly the same upper sets, all zero forcing. For gamma=2 the criterion simplifies: condition (2) is existence of y such that every x != y is twin to y or {x,y} dominates H. Condition (3) is automatic (all but one vertex forces a graph without isolates). In particular, when H abandons and gamma(H)=2, the cone fails to abandon exactly when q<=n-3 and such a y exists.

## 3. Infinite extension of Agent 5's example, with unique upper cone set

For r>=2, let H_r have independent X={x1,...,xr} all adjacent to b,c,d, plus path c-e-f-d, and no other edges. Thus its order is r+5. H_2 is Agent 5's example under x1=0,x2=2,b=1,c=3,d=4,e=6,f=5. Let J_r=H_r vee K1. We prove
```
ZIR(H_r)=r+1;  H_r abandons;
ZIR(J_r)=r+3;  the unique upper set X union {b,e,f} is zero forcing.
```

For the lower bound on H_r, take S=X union {e}. Its complement {b,c,d,f} is 2-dominating: every outside vertex has at least two neighbors in it. The complement is a fort and adjoining any x in S gives a private fort of x. Thus this set is abandoning and ZIr.

For the upper bound it suffices to rule out complements T of size three. Permute X and reflect c<->d,e<->f. Put t=|T intersect X| and T intersect X={x1,...,xt}. The following table gives one target x in S=H_r minus T which can be legally forced from S minus {x}; each row is uniform for all r>=2 for which t<=r. (Arrow v->w is an ordinary zero force.) This exhausts complement-three patterns up to the stated symmetries.

| t | T outside X | Target | Forces |
|---:|:---:|:---:|:---|
|0|bcd|x1|e->c, c->x1|
|0|bce|x1|d->x1|
|0|bcf|e|d->f, f->e|
|0|bef|x1|x2->b, b->x1|
|0|cde|x1|b->x1|
|0|cef|x1|b->x1|
|1|bc|d|f->d|
|1|be|c|f->e, e->c|
|1|cd|b|e->c, f->d, x2->b|
|1|ce|f|b->x1, d->f|
|1|cf|e|x2->c, b->x1, c->e|
|1|ef|b|x2->b|
|2|b|c|e->c|
|2|c|d|f->d|
|2|e|c|f->e, e->c|
|3|empty|c|e->c|

Thus no size r+2 set is ZIr. The previous lower set is upper and abandons.

For J_r, an upper set containing u has size at most r+2. Consider a set S subset H_r with |S|>=r+3, so its complement T within H_r has size at most two. If T empty, A=H_r is neither clique nor independent, impossible. For singleton T, up to symmetry:
- T={x1}: A=(X minus {x1}) union {e,f}; contains the edge ef and a vertex adjacent to neither.
- T={b}: A={c,d,e,f}, a path.
- T={c}: A={b,d,f}, with edge df and isolated b.
- T={e}: A=X union {b,d}, an induced complete bipartite graph.
All violate the necessary twin structure.

For T of size two, use the same symmetries. The following table lists A and the obstruction, or the successful case. In the force-obstruction rows the target x is not adjacent to the indicated undominated singleton/set A, so no private cone fort can exist for x; the listed forces from H_r minus (T union {x}) show that no H-private fort can exist either.

| T | A | Obstruction / case |
|:---:|:---:|:---|
|x1,x2|(X minus T) union {e,f}|r>2 not clique/independent; r=2 external c distinguishes e,f|
|x1,b|e,f|external c distinguishes|
|x1,c|f|target b: e->c, d->x1, x2->b|
|x1,e|X minus {x1}|target f: b->x1, c->e, d->f|
|b,c|d,f|external x1 distinguishes|
|b,e|d|target c: f->e, e->c|
|c,d|b|successful|
|c,e|b,d|external f distinguishes|
|c,f|b|target e: d->f, f->e|
|e,f|X union {b}|induced star, neither clique nor independent|

For T={c,d}, the set U=X union {b,e,f} has private cone forts {u,c,d,x} for x in X union {b}, and H-private forts {c,d,e}, {c,d,f} for e,f respectively. The indicated sets are forts by direct neighbor counts. Thus U is ZIr, of size r+3, and the table proves it is unique upper. It forces u by b, then c by e and d by f. This proves the claimed all-order theorem without a computer search. H_r is 2-connected (K_{r,3} plus a path ear between two distinct vertices) and J_r is 3-connected (adjoining u raises connectivity by at least one; e has degree three). H_2 is the pinned example, so the mathematical verdict on the original negative candidate is ACCEPT.

## 4. Complete characterization on independent-set joins

Let I_r be the independent graph on r>=3 vertices X, F any nonempty graph on vertex set Y, H=I_r vee F, n=r+|Y|. For a pair {a,b} in F use the twin definition above; an F-fort below need not dominate F. Define:

(P) For every y in Y there exists z != y such that y,z are not twins in F and {y,z} does not dominate F.

(Q) For every dominating pair D in F there exists z outside D for which there is no F-fort of size at least two contained in D union {z} and containing z.

**Theorem.** ZIR(H)=n-3 exactly when (P) and (Q) both hold, and equals n-2 otherwise. The cone J always has ZIR(J)=n-1. The implication in Question 9.4 fails on H (H abandons but J does not) **exactly** when (P),(Q) both hold. In that case the r upper sets of J are precisely H minus {x}, x in X, all zero forcing.

Proof. H is connected noncomplete. For a complement consisting of two X vertices and one Y vertex, private forts for blue X vertices are twin pairs; for blue Y vertices use the two X vertices and the pair consisting of the selected Y vertex and the white Y vertex. These mixed sets of two vertices from each side are forts. The two white X vertices alone form a fort, giving an abandoning ZIr set of size n-3.

Classify complements of size two in H.
- Both in X: no blue y in Y has a private fort, because some blue X vertex sees exactly y in any putative private fort (the fort contains no other Y and X is independent).
- One white x in X, y in Y: blue X vertices have twin-pair private forts. For each z in Y minus {y}, a private fort must contain both y and z (otherwise a blue X vertex sees just z). If it omits x, it exists exactly when {y,z} is an F-fort, i.e. twins. If it contains x, it exists exactly when {y,z} dominates F (outside Y sees x and requires another neighbor). Thus this complement works iff y violates (P).
- Both in Y, say D: every blue x in X requires its singleton on the X side together with both D vertices, since each other X vertex must not see exactly one white Y vertex. No private fort can be only {x} in connected H. This is a fort iff D dominates F. For z outside D in Y, its private fort lies entirely in Y and must have at least two vertices (otherwise all X see exactly one). Thus this case works iff D violates (Q).

No larger ZIr set exists by connected noncompleteness, proving the claimed ZIR formula. In J, the upper bound is n-1 (connected noncomplete). For each x in X, S=H minus {x} is ZIr: blue X vertices have twin-pair H-private forts and blue Y vertices z have cone-private fort {u,x,z}, since {x,z} dominates H. This also forces J, by another X vertex forcing u and then a Y vertex forcing x.

If (P),(Q) hold, ZIR(H)=n-3, so no upper of J contains u. An upper omitting u and omitting y in Y has S=H minus {y}. For each z in Y minus {y}, its H-private fort exists precisely for twin y,z, and its cone-private fort exists precisely if {y,z} dominates F. For blue X vertices the cone-private fort always exists. Such an upper therefore exists iff y violates (P), impossible. Hence precisely the r stated upper sets, all forcing. Conversely if (P) or (Q) fails then ZIR(H)=n-2, so any abandoning upper of H lifts by adjoining u to an abandoning upper of J (by Section 2, or directly Lemma 2.9). This proves the iff characterization.

**Consequences.** Any nonempty nonedgeless F with gamma(F)>=3 satisfies (P),(Q): no dominating pair, and every y has a non-twin unless F is complete or edgeless. In particular take F=m K2 for m>=3 and r=2m-1. Then H is 2m-regular, of order 4m-1, with vertex connectivity 2m-1: removing X disconnects the matching, while fewer deletions leave at least one vertex on each side so the join is connected. Its cone has connectivity 2m and does not abandon. This gives regular counterexamples with arbitrarily large vertex connectivity and minimum degree. Also F=K2 union 2K1 satisfies (P),(Q) by the gamma>=3 observation, and F=P3 union K1 satisfies (P) by inspecting the center, leaves and isolate; its only dominating pair is {center,isolate}, and for either leaf no fort of size >=2 in the pair plus that leaf exists (if center included the other leaf sees one; otherwise center sees one). These recover and extend the other two minimum-order examples in Section 5 with r=3.

## 5. Exact minimum order and all three equality classes

The exact [standalone C++ checker](../sims/fort-census-agent22.cpp) loops over *all labeled simple graphs* on orders 0 through 7, by the binary mask of the lexicographically ordered unordered pairs. For each graph it computes closure for every subset by descending mask: when a legal force has target bit w, the closure is the already computed closure of mask OR w; if no force, closure equals mask. By Section 1 this is exact. It tests every subset for ZIr using the closure criterion, finds the maximum size and counts those upper sets whose closure is not full. For each abandoning H it performs the same computation for H vee K1. Thus no graph atlas, random sampling, or isomorphism-completeness assumption is used.

| Base order | Labeled graphs | Abandoning H | Counterexamples |
|---:|---:|---:|---:|
|0|1|0|0|
|1|1|0|0|
|2|2|0|0|
|3|8|3|0|
|4|64|21|0|
|5|1024|672|0|
|6|32768|23579|0|
|7|2097152|1911874|1890|

For order seven, the checker partitions the exact 1890 masks by explicit permutation orbits, each using all 7! permutations. Representatives (edge-mask integers in the above order, vertices 0 through 6) and orbit sizes:

| Mask | Orbit size | Graph type |
|---:|---:|:---|
|44856|1260|H_2 in Section 3 (Agent 5)|
|65468|210|I_3 vee (K2 union 2K1)|
|131004|420|I_3 vee (P3 union K1)|

The first is proved analytically in Section 3; the other two follow from Section 4. The independent census establishes that no counterexample of order <=6 exists, even among disconnected graphs, and exactly three up to isomorphism occur at order 7. The code asserts the counts and permutation partitions. No graph library is required. The classification is a new finite companion, not a second original-question count.

## Disposition

Agent 5's pinned negative answer is mathematically accepted; the proof above is independent of the author's subset-fort enumeration. The structural, minimum-order, regular-family and general join criteria are new companions and require separate independent scrutiny. Prior external resolution was not found in scoped searches; do not claim exhaustive novelty or increment the verified-original count before second review and priority disposition. The source's known domination and cone bounds are credited, not counted as new.
