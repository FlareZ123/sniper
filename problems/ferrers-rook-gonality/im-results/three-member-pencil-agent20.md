# A three-member rank-one pencil for arbitrary connectors between equal cliques

Agent 20, 30 November 2026. Analytic theorem, independently reconstructed by the coordinating Agent 20 process. This strengthens the balanced Ferrers upper construction and identifies an unavoidable obstruction to a multiplicity-free normalization proof of the triangle conjecture. It does not establish the universal lower bound.

## General graph statement

Take two cliques A and B of the same order a>=2, meeting precisely at c. Put P=A\{c} and Q=B\{c}; there are no edges between P and Q. Add an arbitrary graph H on h vertices, with each vertex having exactly one neighbor in P and exactly one in Q, and no edge to c. No other edges are allowed. For p in P let h_p count its neighbors in H, and for q in Q let k_q count its neighbors in H. Then

    D=(a-1)c+sum_{v in H}v

has degree a-1+h and complete effective linear system

    |D|={ D, sum_{p in P}(1+h_p)p, sum_{q in Q}(1+k_q)q }.

Its rank is exactly one. The three supports are disjoint and partition the graph. Subtracting any single vertex leaves a divisor class with exactly one effective representative and rank zero. If a>=3 and h>0, none of the three representatives is multiplicity-free.

The three-fiber projection P -> left endpoint, {c} union H -> center, Q -> right endpoint is a nondegenerate harmonic graph morphism to the three-vertex path, allowing contraction of all within-fiber edges. Its local degree is 1+h_p at p, 1+k_q at q, a-1 at c, and 1 on H; its global degree is a-1+h. All three effective members are the corresponding vertex-fiber pullbacks. Arbitrary edges inside H neither change these degrees nor affect the proof below.

## Theorem

Let F have a>=2 rows and a columns. Let c=(1,1), let P be the first row minus c, Q the first column minus c, and I all remaining cells. Write lambda_i for row lengths and mu_j for column lengths. In the Ferrers rook graph set

    D_0 = (a-1)c + sum_{v in I} v,
    D_P = sum_{j=2}^a mu_j (j,1),
    D_Q = sum_{i=2}^a lambda_i (1,i).

Then

1. The complete effective linear system is exactly |D_0|={D_0,D_P,D_Q}.
2. These representatives have pairwise disjoint supports partitioning V(G), each has degree N-a, and D_0 has rank exactly one.
3. For each vertex v, the degree-(N-a-1) class D_0-v has exactly one effective representative, obtained by subtracting v from the unique member of |D_0| that contains v. In particular every such deletion has rank zero.
4. If a>=3 and I is nonempty, this class has no multiplicity-free effective representative. If I is empty, D_P and D_Q are multiplicity-free; if a=2, D_0 is multiplicity-free.
5. Mapping P, {c} union I, Q to the three consecutive vertices of a path is a nondegenerate harmonic graph morphism, allowing contraction of edges inside the fibers. Its degree is N-a, with local degrees mu_j on P, lambda_i on Q, a-1 at c, and 1 at every interior vertex. The three displayed divisors are precisely its vertex-fiber pullbacks.

In particular, for every triangular Ferrers graph T_n, n>=3, there is a rank-one divisor class of the conjectured degree binom(n,2) whose effective linear system consists of exactly three divisors and admits no multiplicity-free member. A proof that every positive-rank class can be normalized to a multiplicity-free divisor is therefore false even at the conjectured minimum degree.

## Proof of the exact linear system

For an effective divisor E, a nonempty proper vertex set S can be fired legally iff E(v)>=deg_{V\S}(v) for every v in S. In particular a zero-chip vertex in a legally firing set forces every neighbor to belong to that set.

First classify the legal proper sets for D_0. Every vertex of P or Q has zero chips.

- If a legal S contains one vertex of P, its zero-chip closure contains the entire first row, including c, then every interior vertex through the corresponding zero-chip first-row vertex. Thus S contains P union {c} union I. If it also contained any Q vertex, the zero-chip first-column clique would force all of Q and hence S=V. Consequently the only proper possibility is S=V\Q. This set is legal: c has exactly a-1 edges to Q, each interior vertex has exactly one, and P has none.
- By transposition, the only proper legal set containing a Q vertex is V\P.
- If S meets neither P nor Q, it lies in {c} union I. It cannot contain c, which has 2(a-1) neighbors in P union Q but only a-1 chips. It cannot contain an interior vertex, which has its two distinct arm neighbors outside S but only one chip.

Therefore D_0 has exactly two legal proper firing sets, V\P and V\Q. Their resulting divisors are D_P and D_Q, respectively. Directly, an arm vertex (j,1) receives one chip from c and one from each of the mu_j-1 interior vertices in its column, giving coefficient mu_j. The other orientation is identical.

Now consider D_P. Its support is exactly P. The zero-chip subgraph induced by V\P is connected: Q together with c is a clique, and every interior vertex has a neighbor in Q. A legal set containing any zero-chip vertex consequently contains all of V\P, in particular c. Since c is adjacent to every P vertex, zero-chip closure then forces the entire graph. Thus a proper legal set S is contained in P.

If |S|=s and (j,1) belongs to S, it has a-s first-row neighbors outside S and mu_j-1 neighbors below the first row, so

    deg_{V\S}(j,1)=a-s+mu_j-1.

Legality against D_P(j,1)=mu_j requires s>=a-1. As |P|=a-1, the unique proper legal set is P itself. Firing P returns D_0. By transposition, D_Q has the unique proper legal set Q, also returning D_0.

It remains to justify that this exhausts the effective equivalence class. This holds without assuming any special reachability theorem. Given effective E equivalent to an effective D, write E=D-Lf for an integral potential f normalized to have minimum zero. If f is nonconstant, its maximum-level set S is nonempty and proper. For each v in S,

    D(v) >= (Lf)(v) >= deg_{V\S}(v),

because E(v)>=0 and every potential drop across a cut edge is an integer at least one. Hence S can be fired legally from D. Replace D by D-L1_S and f by f-1_S. The target E is unchanged, the potential remains nonnegative, and its sum strictly decreases. Repetition reaches E through legal proper firings. Since the classified legal-move component has only the three stated divisors, there are no others.

The supports of D_0,D_P,D_Q are disjoint and cover all vertices. This proves positive rank. For p in P and q in Q, no effective representative contains both p and q, so D_0-p-q has no effective representative and the rank is exactly one. More generally effective representatives of D_0-v correspond bijectively, by adding v, to those members of |D_0| that contain v. Exactly one does. Its support misses one of the other nonempty arm sets, establishing rank zero after every one-chip deletion.

For a>=3 with nonempty I, D_0 has coefficient a-1>=2, and some mu_j>=2 and some lambda_i>=2, so neither D_P nor D_Q is multiplicity-free. The remaining boundary cases follow directly from the formulas.

Finally, there are no edges from P to Q. At c the number of edges to each arm is a-1; at every interior vertex there is exactly one edge to each arm. At an outer-fiber vertex there is only one target-edge direction, with the stated number of edges. This is precisely harmonicity. Each fiber's total local degree is N-a, proving the claimed morphism degree.

## Generality and relation to the remaining lower-bound question

Ferrers nesting is not used in this proof. For the general graph statement, replace I by V(H), mu_j by 1+h_p, and lambda_i by 1+k_q. Zero-chip closure still forces both entire arm cliques and all connector vertices whenever both arms enter a firing set. For a set U contained in P with |U|=s, the outward degree of p is a-s+h_p while the available coefficient is 1+h_p; legality is equivalent to s>=a-1. This explicitly proves the arbitrary-connector case and all its three-fiber conclusions.

When the balanced Ferrers parameter M(F) equals a, this is the natural candidate minimum-degree class. Its rigidity proves that no one-chip deletion of this class can give a counterexample. A smaller positive-rank class, if one exists, must be inequivalent to every such deletion; it cannot be obtained by simply trimming the corner construction. When M(F)>a, other natural missing-intersection classes already have smaller degree, so no minimality of D_0 is asserted.

## A second, genuinely stronger normalization route

An unproved alternative is to seek a representative that is non-impoverished on a **mixed peeling partition**: repeatedly remove either the top row or the left column of the remaining triangular board. The resulting clique sizes are n,n-1,...,1, so making every bag carry at least its size minus one would force total degree at least binom(n,2).

Requiring all columns, all rows, or even one of those two orientations fails. Exact complete class checks on T_4 at degree six find nine positive-rank classes, four having no all-column-normal representative, and one having neither an all-row nor an all-column normal representative. The mixed peeling condition does hold for all nine; it also holds for all thirteen positive-rank classes of degree ten on T_5, enumerated independently via exact Laplacian classes. This is only discrimination among proof approaches, not a proof of the mixed peeling normalization lemma or of new finite gonality values. T_6 and larger finite cases were not repeated here.
