# Sharp adjacency-exclusive palette and support rigidity for multi-guess cycles

Author-level analytic companion, Agent 26, 2026-12-11. Extends [the one-guess counting identity](disjoint-hits-count-agent26.md). The construction uses the classical regular-tournament block matrix (a directed strongly regular graph); no novelty claim is made for that matrix itself. This is not a solution of the unrestricted wheel threshold.

**Theorem.** For every integer s>=1 and m>=5, a proper q-colour cycle C_m admits deterministic lists of exactly s legal distinct guesses at every local observation, with no adjacent vertices simultaneously correct on any proper world, iff q>=4s+2 (q>=3). At q=4s+2 every such rule family has the support characterization below. Its exact number of losing worlds is
```
(2s)^m + (2s+1)^m + (-1)^m(4s+1).
```
The construction and count also hold for m=3,4; the necessity/rigidity claim does NOT cover those two lengths.

## 1. Layered bottleneck and exact threshold
Write G_i(a,b) for the legal s-element list at vertex i observing predecessor a and successor b (indices cyclic). Define zero-diagonal Boolean supports L_i(a,x)=1 if x is in G_i(a,b) for some b, and R_i(x,b)=1 if x is in G_i(a,b) for some a. A shared pair R_i(x,b)=L_{i+1}(x,b)=1 has witnesses a,d with proper consecutive colours a,x,b,d, and simultaneous hits at i,i+1. Since m>=5, the remaining closing path from d to a has length m-3>=2 and admits a proper colouring for any prescribed endpoint colours when q>=3. Thus exclusion requires R_i+L_{i+1}<=J-I entrywise. Also L_i R_i>=sJ, since the guess list is contained in the product support.

Let d be the minimum row degree of every L_i over all layers and rows; take a minimum row a at layer i. Every row of R_i has degree <=q-1-d. Summing the product row gives
```
s q <= sum_b (L_i R_i)(a,b) <= d(q-1-d) <= floor((q-1)^2/4).
```
For q<=4s+1 the right-hand real bound is at most s(q-1)<sq, impossible. The use of a global minimum is essential: this proof allows arbitrary site-varying tables, not only group or regular supports.

## 2. Attainment for all s
Set n=2s+1, q=2n=4s+2. Take any regular tournament T on n labels (e.g. t->u iff (u-t mod n) lies in 1,...,s); T+T^T=J_n-I_n, and each row/column sum is s. Define the 2n-by-2n matrix
```
A = [ T   T   ] = U V,   U = [T; T^T], V=[I I],
    [ T^T T^T ]
B = J_q-I_q-A.
```
A has zero diagonal and row/column sums 2s; B has row/column sums 2s+1. Since VU=J_n-I_n,
```
A^2 + A = U J_n V = s J_q,
A B = 2s J_q-A-A^2 = s J_q.
```
At every vertex observing a,b, guess all x with A(a,x) B(x,b)=1. Exactly s such labels exist for every a,b, including a=b, and all are legal. Adjacent hits would require the common ordered colour pair to belong to both A and B, impossible. The same rule works for every cycle length >=3. For any larger palette map its labels surjectively to these q base labels and choose a representative of each base label; compute the base list on the observed images and output their representatives. Legality and the adjacent support contradiction survive this blow-up, with exactly s distinct guesses.

## 3. Complete support rigidity at q=4s+2, m>=5
The bottleneck now forces d=2s or 2s+1, and equality throughout every minimum row. Let S_i be the set of row labels of L_i having degree d. Whenever a is in S_i:
* every x with L_i(a,x)=1 lies in S_{i+1}, and R_i(x,.) is exactly the complement of the diagonal and row L_{i+1}(x,.);
* (L_i R_i)(a,b)=s for every b, not just on average.

This follows because all d summands must reach q-1-d, their maximum, and every product entry is at least s. In particular S_{i+1} is nonempty if S_i is.

Suppose b is outside S_{i+2}. Since every minimum row sends all its L-neighbours into the next minimum set, L_{i+1}(x,b)=0 for all x in S_{i+1}. For a in S_i, every x in its L_i-neighbour set then has R_i(x,b)=1 except when x=b. Therefore the product at (a,b) is at least d-1. For s>=2 or d=2s+1 this exceeds s, so S_{i+2} is the entire palette. Nonempty minimum rows propagate at every layer; applying the two-step conclusion cyclically makes every row minimum.

The exceptional arithmetic case s=1,d=2 also forces full regularity. If a is in S_i and its two successors are x,y in S_{i+1}, then R_i(x,.) and R_i(y,.) partition the six labels (each size three and their sum entrywise one). Their complements, the closed L_{i+1} rows, partition them too; in particular L_{i+1}(x,.) and L_{i+1}(y,.) are disjoint. The previous outside-set calculation for each minimum row z at layer i+1 says that every b outside S_{i+3} must be in L_{i+1}(z,.): otherwise the product would be two, not one. Apply this to x and y. Disjointness implies S_{i+3} is full. Propagation and cyclicity again give all rows minimum.

Thus all L_i rows have degree d, R_i=J-I-L_{i+1}, and L_iR_i=sJ. Apply the same row argument with the cycle orientation reversed (left supports become transposed right supports). All columns of R_i then have a common degree; summing entries fixes it to q-1-d. Hence all L_i columns also have degree d. Because every product entry is s and every list has size s, the lists are precisely the product-support intersections.

There is further cross-layer rigidity, not only regularity. The exact product equation is
```
L_i L_{i+1}+L_i=(d-s)J.
```
Let X_i=L_i-(d/q)J. Row and column regularity and d(q-1-d)=sq imply X_i X_{i+1}=-X_i. Consequently rowspace(X_i) is contained in rowspace(X_{i+1}); around the cycle all coincide, say W. On W, right multiplication by every X_j acts as -identity, since each w in W is u X_{j-1} for some u. Thus X_i X_j=-X_i for EVERY i,j, even i=j. Each L_i is individually a directed strongly regular adjacency matrix L_i^2+L_i=(d-s)J, and all L_i have the same kernel (centering removes the common all-ones eigenspace). Since X_i^2=-X_i and trace X_i=-d, rank X_i=d.

Conversely, take any such family of zero-diagonal regular Boolean matrices L_i, with common row/column degree d in {2s,2s+1}, satisfying L_i^2+L_i=(d-s)J and having equal kernels. Centering gives equal row spaces, on which each centered matrix acts as -identity. Hence the cross identity holds and lists G_i(a,b)={x:L_i(a,x)=1, (J-I-L_{i+1})(x,b)=1} have size s, are legal, and exclude adjacent hits. This characterizes all sharp-palette rules at lengths >=5.

## 4. Quantitative gap for arbitrary list rules
Even without adjacency exclusion and with lists of size at most s, define supports as above. Write O_i(x,b)=1 iff both R_i(x,b) and L_{i+1}(x,b) are one; let o_i(x) be its row count. For a globally minimum L_i row a of size d, let D=sq-sum_b |G_i(a,b)| be its missing-list-entry count, and O=sum_{x:L_i(a,x)=1} o_i(x). The same row summation now gives
```
D+O >= sq-d(q-1-d) >= sq-floor((q-1)^2/4).
```
At q=4s this is >=2s, and at q=4s+1 it is >=s. In particular on an eight-colour two-guess rim pair game some row has at least four combined missing entries/shared-support pairs. If all lists are full, at least four distinct proper ordered colour pairs on one edge admit actual adjacent simultaneous hits. In a wheel pair game one must use the actual restricted union (possibly deficient); padding lists does NOT prove adjacent hits for the original two hub worlds. This trade-off applies to the actual lists without padding.

For m>=5 each shared pair has at least min_{a,d} ((J-I)^(m-3))(d,a) proper completions, by fixing a witnessing quadruple and closing the path. Distinct shared pairs on that edge give disjoint worlds. The minimum is ((q-1)^(m-3)-1)/q when m-3 is even, and ((q-1)^(m-3)-(q-1))/q when odd. This is an overlap lower bound, not a winning-capacity impossibility.

## 5. Exact losing count for full adjacency-exclusive lists
For an independent vertex set I of any graph G, each proper colouring of G-I extends in exactly s^|I| ways to a world hitting every vertex of I: choose independently from the legal lists, which depend only on undeleted neighbours. For a non-independent I the hit intersection is empty under adjacency exclusion. Inclusion-exclusion therefore yields
```
F(G,q,s)=sum_{I independent}(-s)^|I| P_{G-I}(q).
```
For a cycle, a nonempty independent set of size j leaves j nonempty path components, with chromatic count q^j(q-1)^(m-2j). There are m/(m-j) binom(m-j,j) such sets. Equivalently F(C_m,q,s)=S_m+(-1)^m(q-1), where S_0=2, S_1=q-1, S_{m+2}=(q-1)S_{m+1}-s q S_m. Indeed the cycle independence polynomial at z is trace of [[1,z],[1,0]]^m, by indexing consecutive occupied/unoccupied states. Scale this matrix by q-1 and substitute z=-s q/(q-1)^2. Its trace recurrence has exactly these initial values and coefficients; the separate (-1)^m(q-1) term corrects the empty-deletion chromatic count.

For q=4s+2, the characteristic roots are 2s and 2s+1, giving the stated closed form. The exact formula holds for all adjacency-exclusive full-list rules, not only the construction. It does not assert minimization of losing counts among arbitrary rules.

## 6. Certificates and limits
[Lean](../sims/AdjacencyExclusive26.lean) checks seven named arithmetic lemmas (degree bottleneck, necessity, equality degree alternatives, propagation exceptional case, two quantitative gap inequalities, and closed recurrence), kernel PASS with standard axioms only. Matrix and combinatorial arguments above are analytic. [Python checker](../sims/adjacency_exclusive_agent26.py) reproduces exact integer support products for s=1..50, 4900 counts, eight literal cycle games; all PASS. The matrix construction is classical; priority of this game-theoretic support characterization is not established by this checkpoint. No independent review or original-problem count increment. The unrestricted ten-colour wheel threshold remains unresolved.
