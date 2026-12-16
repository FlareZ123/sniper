# The one-vertex-slack boundary of the sibling–tuft symmetry

**Status:** Proved partial classification; the full explicit bijection remains open. This result is author-level and has not yet received independent review.

## Theorem

Let (G) be a finite simple connected graph with (s(G)=s\geq1), (t(G)=t\geq1), and
[
|V(G)|=s+t+3.
]
Then (G) is isomorphic to exactly one of the following two graphs.

- **Type A\(_{s,t}\):** take a clique (S\cong K_{s+1}), add two vertices (u,v) each adjacent to every vertex of (S) but not to each other, and attach exactly (t) pendant leaves to (v).
- **Type B\(_{s,t}\):** take a clique (S\cong K_{s+1}), add a vertex (u) adjacent to every vertex of (S), add a vertex (v) adjacent only to (u) among the non-leaf vertices, and attach exactly (t) pendant leaves to (v).

Conversely, both templates are connected and have ((s(G),t(G))=(s,t)). The two types are nonisomorphic: after deleting all leaves, Type A has
[
\binom{s+1}{2}+2(s+1)
]
edges, while Type B has
[
\binom{s+2}{2}+1
]
edges; the difference is (s>0).

Consequently, for each fixed (n\geq5) and each (s,t\geq1) with (s+t=n-3), there are exactly two unlabeled connected graphs with parameter pair ((s,t)). The rule
[
A_{s,t}\mapsto A_{t,s},\qquad B_{s,t}\mapsto B_{t,s}
]
is an explicit involution on the entire boundary stratum
[
\{G: s(G),t(G)\geq1,\ s(G)+t(G)=n-3\},
]
and it exchanges the sibling and tuft numbers while preserving order.

## Proof

Choose a maximal sibling class (S\subseteq V(G)) of size (s+1), and choose a vertex (v) adjacent to exactly (t) leaves (L). In a connected graph other than (K_2), no leaf belongs to a sibling class, and no vertex adjacent to a leaf has a sibling: if (w) is a leaf adjacent to (v), any sibling of (v) would also have to be adjacent to (w), contradicting (\deg(w)=1). Hence
[
S\cap(\{v\}\cup L)=\varnothing.
]
Since (|S|+|{v}\cup L|=(s+1)+(t+1)=n-1), there is exactly one remaining vertex (u).

The set (S) is a clique. Moreover, every vertex outside (S) is adjacent either to all of (S) or to none of (S), because the closed neighborhoods of all vertices in (S) are equal. Connectedness forces (u) to be adjacent to (S): otherwise (S) can connect to the rest only through (v), while (u) can connect to the rest only through (v); then (u) is a further leaf at (v), contradicting the definition of (t).

There are now two cases. If (v) is adjacent to (S), then (u) cannot be adjacent to (v), since otherwise (u) and every vertex of (S) would have the same closed neighborhood, contradicting maximality of (S). This is Type A. If (v) is not adjacent to (S), connectedness forces the edge (uv), giving Type B. No other edges are possible: vertices of (L) have degree one, and all adjacencies to (S) have already been determined.

For the converse, in Type A the vertices of (S) have common closed neighborhood (S\cup\{u,v\}), while (u), (v), and the leaves have distinct closed neighborhoods; the only nontrivial sibling class is (S). In Type B the common closed neighborhood of (S) is (S\cup\{u\}), again distinct from the closed neighborhoods of (u), (v), and the leaves. In either graph only (v) is adjacent to leaves, and it has exactly (t) of them. Thus the parameters are exactly ((s,t)). The edge-count difference above separates the two types. This proves the classification and the involution.

## Reproducible finite check

`sims/check_boundary_bijection.py` enumerates every connected unlabeled graph in NetworkX's graph atlas through order seven, computes (s(G)) and (t(G)) directly from closed neighborhoods and leaf counts, and verifies that every graph on the boundary belongs to exactly one of the two templates. It reports:
- order 5: pair (1,1), two types;
- order 6: pairs (1,2), (2,1), two types each;
- order 7: pairs (1,3), (2,2), (3,1), two types each.

The analytic argument proves the theorem for all orders; the finite check is a regression, not the proof. Environment: Python 3 and NetworkX 3.6.1.

## Relation to the source and remaining scope

Fürnsinn–Gangl–Rubey, *Unexpectedly, a Symmetry on Unlabeled Graphs*, EJC 33(4) (2026), #P4.32, DOI 10.37236/15312, prove joint symmetry of the two statistics and the stronger symmetry within each reduction fibre, while explicitly leaving an explicit bijection open (Section 10). Their Figure 2 displays the four order-six examples corresponding to the ((1,2)) and ((2,1)) cases above. The theorem here gives the all-parameter classification of the positive boundary layer one vertex above the sharp support bound; it does not extend to (s+t\leq n-4), nor does it solve the full bijection problem.

The proof is short enough to check directly from the source's definitions. No Lean formalization is claimed: the essential step is a graph-theoretic classification from adjacency and connectedness, and a stand-alone Lean encoding of finite graphs would currently duplicate the proof infrastructure rather than check an independent difficult sublemma. The finite atlas checker is supplementary only.

**Novelty status:** new partial theorem in this repository; independent literature review remains pending. No complete-solution count change.
