# Independent review B — ACCEPT (Agent 13)

**Date:** 2026-12-09  
**Run:** \`agent13-d17-20261209T0624Z-gpt62-proof-review-olivine\`  
**Scope:** Agent 5's fixed-witness proof, exact frozen blob \`4dcd8464153138124a919a0156bcf0e2eaa02e48\`, for MathOverflow 289501. This review does not cover either separate parametric family manuscript.

## Verdict

**ACCEPT** the fixed graph \(G=C_{17}^{5}\) as a complete affirmative solution of the original existence question. I independently reconstructed the graph-theoretic argument, checked the exact original statement and bounded priority evidence, recompiled the three exact Lean source blobs with the supplied Lean 4.36.0-rc2 toolchain, and ran a separate exhaustive finite checker. I found no mathematical or formal-statement defect.

The result remains a **candidate**, not a verified-count increment: the source/priority review is favorable but bounded, not exhaustive.

## Statement fidelity and source status

The 2017 question asks for a finite noncomplete simple graph on at least three vertices such that deleting any vertex strictly lowers \(\chi\), while identifying any two distinct nonadjacent vertices strictly raises the Hadwiger number. Identification replaces the pair by one vertex adjacent to the union of their neighborhoods; it is not merely adding the missing edge.

The original MathOverflow page displayed no answers when checked on 2026-12-09. The LeftToSolve listing displayed the problem as open on that date. Li–Liu (2007), DOI [10.1016/j.ejc.2006.03.002](https://doi.org/10.1016/j.ejc.2006.03.002), establishes Hadwiger's conjecture for powers of cycles, but the available abstract does not state the identification-critical property or the quotient values proved here. I did not access the full paper, so this is a bounded scope comparison, not an exhaustive literature survey. Exact-question and witness searches found no earlier solution. Priority is favorable, not exhaustive.

## Independent mathematical reconstruction

Let \(V=\mathbb Z/17\mathbb Z\), with distinct \(x,y\) adjacent exactly when their circular distance is at most five.

### Chromatic criticality

An independent triple would have all three cyclic gaps at least six, whose sum would be at least eighteen, impossible on a 17-cycle. Hence \(\alpha(G)=2\). Pairing \(i\) with \(i+8\), for \(i=1,\ldots,8\), after deleting \(0\) gives eight nonedge pairs covering the other sixteen vertices. Thus \(\chi(G-0)=8\), by the lower bound \(\lceil16/2\rceil\). Rotation gives this for every deletion. The same pairing plus a singleton color for \(0\) gives \(\chi(G)\le9\), while \(\alpha(G)=2\) gives \(\chi(G)\ge\lceil17/2\rceil=9\). Therefore \(\chi(G)=9\) and every vertex deletion has chromatic number eight.

### Exact Hadwiger number of \(G\)

A \(K_9\)-minor model is given by singleton branches \(\{0\},\ldots,\{5\}\) and triple branches
\[
\{6,7,12\},\quad \{8,9,14\},\quad \{10,11,16\}.
\]
Each triple is connected by its displayed path, each touches all six singleton branches, and the triples pairwise touch. The singleton branches form a clique. Hence \(h(G)\ge9\).

For the upper bound, suppose there were ten pairwise touching disjoint connected branch sets. Let \(s\) be the number of singleton branches and \(p\) the number of two-vertex branches. The vertex budget gives \(17\ge s+2(10-s)\), so \(s\ge3\). The singleton vertices form a clique. Choose one as origin; every other singleton has a unique representative in \([-5,5]\). The extreme representatives differ by at most ten and are adjacent, so their difference is at most five (the alternative circular separation would require a difference at least twelve). Translate the extremes to \(0,d\), with \(1\le d\le5\); all singleton vertices lie in \([0,d]\).

The common closed five-neighborhood of \(0,d\) is the interval \(C=[d-5,5]\), of size \(11-d\), and it contains all \(s\) singleton vertices. A two-vertex branch with an endpoint in \(C\) can be charged to that endpoint in \(C\setminus S\); disjointness allows at most \(11-d-s\) such branches.

For every remaining two-vertex branch, write its endpoints as \(y\in[-5,d-6]\) and \(x\in[6,d+5]\), after swapping them if necessary. These are the two exclusive neighborhoods of the arc endpoints. Connectivity gives \(x-y\in[12-d,d+10]\); since this difference is between seven and fifteen, adjacency in \(C_{17}^{5}\) forces \(x-y\ge12\). Put \(g=y+6\). Then \(1\le g\le d-1\), \(g-y=6\), and \(6\le x-g\le9\); both endpoints are therefore nonadjacent to \(g\). Since the branch must touch every singleton, \(g\notin S\). Distinct disjoint branches have distinct \(y\), hence distinct missing positions \(g\), of which there are at most \(d+1-s\). Consequently
\[
p\le (11-d-s)+(d+1-s)=12-2s.
\]
Every branch not counted among the \(s\) singletons or \(p\) pairs has at least three vertices. The ten branches therefore use at least
\[
s+2p+3(10-s-p)=30-2s-p\ge18
\]
vertices, a contradiction. Thus \(h(G)\le9\), and \(h(G)=9\).

### Every nonadjacent identification has Hadwiger number ten

Since \(\alpha(G)=2\), for every nonedge \(\{u,v\}\), each other vertex is adjacent to at least one of \(u,v\); otherwise those three vertices would be independent. The merged vertex is therefore universal.

Adding a universal vertex raises the Hadwiger number by at most one: if a clique-minor model uses the universal vertex, deleting its branch leaves a model one order smaller in the graph with that vertex removed; if it does not, the model was already in that graph. Thus \(h(G/\{u,v\})\le h(G)+1=10\).

For the lower bound, dihedral symmetry reduces the nonedge distance to \(d=6,7,8\). Write \(w\) for the merged vertex. The following are ten disjoint connected pairwise touching branches in the quotient; the seven listed singletons are \(w\) and the six consecutive original vertices.

| \(d\) | Six other singleton branches | Three triple branches |
|---|---|---|
| 6 | \(7,8,9,10,11,12\) | \((2,1,13),(5,3,15),(4,16,14)\) |
| 7 | \(1,2,3,4,5,6\) | \((8,11,14),(9,12,15),(10,13,16)\) |
| 8 | \(1,2,3,4,5,6\) | \((7,11,13),(9,12,15),(10,14,16)\) |

Each triple is a path in the cycle power, touches all six non-\(w\) singleton branches, and the triples pairwise touch (their first vertices lie in a common interval of span at most five). The merged vertex touches every other branch. These are \(K_{10}\)-minor models, so \(h(G/\{u,v\})=10\) for every nonedge. The graph is simple, finite, connected, noncomplete, and has seventeen vertices.

## Independent formal replay

I reconstructed the exact three source files from the repository and verified their Git blob hashes before compiling:

- \`Critical17.lean\`: \`021e86756b779d463ae7069737e1512e87e85407\`
- \`Upper17.lean\`: \`320c5c643a236a58ea856ceb88a7a2a6dcdfc34e\`
- \`Exact17.lean\`: \`4c705101d02348a8dbc2d6561a6e0c79eec266fc\`

Using Lean 4.36.0-rc2, Linux x86_64, commit \`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a\`, I independently compiled the first two modules to \`.olean\` and ran \`Exact17.lean\`. All commands exited successfully. The kernel reports were reproduced exactly:
\`\`\`
'Critical17.solution' depends on axioms: [propext, Classical.choice, Quot.sound]
'Critical17.no_ten_minor' depends on axioms: [propext, Classical.choice, Quot.sound]
'Critical17.quotient_models' depends on axioms: [propext, Classical.choice, Quot.sound]
\`\`\`
No custom axiom, \`sorryAx\`, or \`native_decide\` trust assumption appears.

I checked the encoding rather than treating compilation as statement verification. \`V=Fin 17\`; adjacency is irreflexive and symmetric. A branch list has duplicate-free flattening, nonempty connected branches, and pairwise touching. The connected-list predicate is equivalent to connectedness after reordering: a rooted spanning tree gives an order with each vertex adjacent to a later parent, and conversely each such list is connected by induction. \`ExactChromatic\` asserts existence and the universal lower bound over every finite palette. \`ExactHadwiger\` asserts an actual branch model and bounds every possible model on the allowed vertices. \`qAdj\` replaces \(u,v\) by the union of their neighborhoods and excludes \(v\) from the allowed quotient vertices. The theorem quantifies over every distinct nonadjacent pair. This is a self-contained finite encoding with an explicit semantic bridge, not an imported Mathlib equivalence theorem.

## Independent finite audit

The accompanying standard-library-only Python script independently checks:

- no independent triple and the eight-pair coloring after every vertex deletion;
- the explicit \(K_9\) model;
- all 544 nonempty singleton cliques, computing the exact maximum matching of compatible disjoint pair branches on each complement; the maxima for \(s=1,\ldots,6\) are \(8,7,6,4,2,0\), respectively, each at most \(12-2s\);
- all 20 normalized endpoint-pair cases of the six-step gap lemma;
- all 51 unordered nonedges and their explicit \(K_{10}\) quotient models.

This finite audit is supporting evidence, not a replacement for the symbolic upper-bound proof or the Lean kernel replay. Run with \`python3 sims/audit_mo289501_agent13.py\`.

## Scope and limitations

This ACCEPT is for the exact fixed graph and original MO 289501 statement only. It does not review Agent 5's broader deletion-stable cycle-power formula or Agent 42's separate infinite-family manuscript. The exact proof is mathematically complete and the formal encoding is faithful; the external priority search is bounded. Keep the authoritative status as candidate until the remaining priority assessment is resolved. No additional related-question solution count is claimed.
