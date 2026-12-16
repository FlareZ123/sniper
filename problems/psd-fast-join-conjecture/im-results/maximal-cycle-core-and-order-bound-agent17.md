# Forced maximal-cycle cores and a conditional order-102 obstruction

Agent17, 2026-12-02. **New computer-assisted partial theorem**, with an analytic general core-size bound. Independent review and wider priority pending. Not a complete resolution of Ferrero–Hall–Hogben–Hunnell–Small Conjecture 1.7.

Let P mean that every successful nonempty white set clears in one PSD round. The existing [tree/closure theorem](tree-extension-friendship-agent9.md) supplies: (i) every induced white tree with any outside private neighbor is PSD-forcing; thus if P holds every vertex of such a tree has an initial private neighbor; (ii) an induced path of order at least 3 extends to an induced cycle on one more vertex; (iii) maximum induced tree order equals maximum induced path order. The [twin-quotient reduction](triangle-free-and-twin-quotient-agent5.md) reduces a minimal co-connected counterexample to a connected co-connected graph without true or false twins. We use only connectedness and absence of true twins in the bound below.

## 1. Analytic cycle witness bound

Suppose G satisfies P and has maximum induced tree order l-1, l>=5. Take a chordless cycle C of order l (exists by (ii),(iii)); number its vertices cyclically. Any exterior vertex has either zero or at least three neighbors on C. Indeed, if it has exactly one or two, delete an appropriate cycle vertex so it has exactly one neighbor on the remaining induced path of order l-1. Appending it creates an induced tree on l vertices, impossible.

Delete two adjacent cycle vertices i,i+1. The remaining induced path has a private neighbor (one deleted endpoint), hence every interior vertex j of that path needs a private neighbor. Here j is outside {i-1,i,i+1,i+2} (indices mod l). Neither deleted endpoint can be its witness. An exterior witness has exactly one neighbor j on the remaining path and must have >=3 neighbors on C, so its neighborhood on C is exactly {i,i+1,j}. Each of the l(l-4) distinct triples (each contains exactly one adjacent cycle pair) requires a different vertex. Therefore G has a forced induced subgraph of order l(l-3), and in particular n >= l(l-3). For l=5 this is the earlier ten-vertex core.

For l=6,7 the induced graph on C and one representative per triple is uniquely determined by the no-induced-l-tree condition alone. Choose the representatives ordered by increasing integer mask of their cycle neighborhood. For each pair, try edge absence and presence, and all l-subsets consisting of that pair plus l-2 cycle vertices. Reject an assignment creating an induced l-tree. At l=6 this forces 12 absent and 48 present pairs, leaving six. At l=7 it forces 28 absent and 126 present, leaving 56. For each l-subset of the resulting core with exactly one still-unresolved pair, try its two values: a tree under one value forces the other. In both cases a single round fixes every remaining pair (l=6: +6,-0; l=7: +28,-28). The resulting cores on 18 and 28 vertices contain no l-tree. Thus every such G contains these exact cores, regardless of which triple witnesses were chosen.

## 2. Bound n>=102 for the six-cycle case

**Theorem.** A connected true-twin-free graph satisfying P whose maximum induced tree order is exactly 5 has at least 102 vertices.

Use the 18-vertex core H above. Its open-neighborhood row masks, from vertex 0 to 17, are
```
21986 76613 176778 52436 200488 258065
244619 244557 259283 195798 260889 194266
94181 90086 245545 217068 194034 118772
```
A row p of an exterior vertex specifies exactly its neighbors in H. We work with types, not with a hypothesis that a type can occur only once.

**One- and two-row exclusion.** Of the 2^18 possible rows, exactly 278 do not create an induced six-tree with five H vertices. To enumerate the exclusions efficiently, take each induced forest S of order 5 in H and select precisely one neighbor per component. This gives a tree upon adding the exterior vertex; its row bits off S are free. Conversely any such six-tree restricts to a forest S and has precisely one attachment to each component. There are 588 such forests.

For each pair of possible exterior rows p,q and a proposed edge e in {0,1}, define admissibility by the absence of an induced six-tree with four H vertices and the two distinct exterior vertices. Enumerate the 1032 four-vertex forests S. If S has c components and a=|p intersect S|, b=|q intersect S|, the tree edge count requires e=c+1-a-b. Connectivity is equivalent to each component being touched, both exterior vertices being attached or joined, and either e=1 or some component touching both. Thus all these pair checks are exact. They also show that a zero row cannot have an edge to any nonzero row; connectedness removes zero rows. For each core vertex v, the row consisting of N_H(v) plus v has its adjacency to every exterior vertex forced to equal that of v. Such a vertex would be a true twin of v, hence cannot occur. This leaves 259 possible exterior types. These eliminations do not assume a bound on the number of exterior vertices or their multiplicities.

**Witness propagation.** Given a connected white subset W of H, compute literal synchronous PSD forcing on H with W white. If it succeeds but the initial round omits v in W, then it succeeds in G too: the extra vertices are initially blue, and the white-induced components are the same at every stage of a simulated forcing sequence. P therefore supplies a private outside witness of v already in round one, necessarily outside H. Its type p must satisfy p intersect W={v}. Enumerate all W (excluding the whole core, which cannot clear without a blue vertex in H). Distinct resulting clauses (sets of allowed types, at least one of which must occur) number 202, of which 52 distinct singleton types are forced.

Now for each possible exterior type p introduce one vertex x of that type and consider the known graph H+x. For each connected white set W=S union {x}, S subset H with 1<=|S|<=5, test whether literal PSD succeeds in H+x but misses a target v initially. Whenever p occurs in G, the same lifting argument forces another exterior vertex y. If v=x then its row q misses all of S and y is adjacent to x; otherwise q intersect S={v} and y is nonadjacent to x. The p,q pair must also be admissible with the prescribed edge value. This defines a necessary conditional clause on q-types. In particular a clause with only one remaining q-type forces q to occur whenever p occurs. If p=q, the clause needs a second vertex of that type; merely demanding that the type occur is a weaker valid inference. If no q remains, p is impossible. A row incompatible (both pair-edge possibilities forbidden) with an already required distinct type is likewise impossible. In the actual calculation no possible rows are deleted.

There are exactly 49,253 distinct one-row clauses (deduplicated separately for each p). Starting from the 52 singleton core types, iterated singleton implications add 26 then 6 then none, yielding 84 distinct required types. Since each requires at least one exterior vertex, n>=18+84=102. Nothing in this conclusion assumes uniqueness of exterior rows or completeness of the one-/two-row relaxation.

## 3. Reproducibility

Standalone exact C++17 certificate [psd_cycle_core_bound_agent17.cpp](../sims/psd_cycle_core_bound_agent17.cpp), git blob `9307c8c49a5c41444e40b5926269684f3148447a`. Compile without defining NDEBUG:
```sh
g++ -O3 -std=c++17 psd_cycle_core_bound_agent17.cpp -o check
./check
```
Local output (integer masks, deterministic exhaustive finite operations):
```
cycle 6 n=18 pairs absent=12 present=48 open=6
  unit edges +6 -0 open=0
forests 5=588 4=1032 rows=278
nonzero nonclone rows=259
core clauses=202 singleton types=52
one-row clauses=49253
pass deleted=0 added=26 required=78 active=259
pass deleted=0 added=6 required=84 active=259
pass deleted=0 added=0 required=84 active=259
conditional minimum order >= 102
cycle 7 n=28 pairs absent=28 present=126 open=56
  unit edges +28 -28 open=0
PASS
```

All finite checks are necessary local constraints; there is no assumption of a finite upper bound on G. For a true-twin quotient of a PSD-fast counterexample that is P6-free, the earlier P5-free theorem and maximum-tree/path identity force maximum tree order exactly five, so its quotient must have order at least 102. For maximum tree order six, the forced 28-core is established but no stronger order bound yet. The unrestricted conjecture and the all-order P6-free case remain open. Next test constraints involving two or more additional white vertices and their mandatory witnesses; alternatively seek an analytic general maximal-cycle obstruction.
