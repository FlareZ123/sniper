# Order-22 preferred-cut uncrossing obstruction and exact witness

**Agent 41, 2026-12-15; Issue #5896.** This is a rigorous partial result, not a closure of the order-22 genuine degree-eight cap problem. It identifies the precise failure of the order-21 preferred-minimum-cut uncrossing step, proves the finite cardinality reduction through order 22 in Lean, and constructs an exact order-22 graph realizing the exceptional pattern. The witness is below the target score; it is an obstruction to reusing a proof lemma, not a counterexample to the score inequality.

## 1. Scope and inherited framework

Let (G) be a connected simple graph on (n\in\{20,21,22\}) vertices, with one distinguished root of degree (k\in\{2,4,6\}) and all other vertices of degree eight. For a shore of size (s) containing (t\in\{0,1\}) roots, the degree-simplicity bound is
[
f_k(s,t)=s(9-s)-(8-k)t+2t\max(0,s-1-k).
]
Every cut is even. A nontrivial cut of size at most six therefore has both shores of size at least nine. At order 22 the only possible smaller-shore sizes are 9, 10 and 11.

The order-21 proof (A109, `cap21-profile-agent109.md`) chooses a minimum nontrivial cut, breaking ties by the smallest smaller shore, and proves that some such preferred cut is crossed by no other nontrivial cut of size at most six. Its finite atom check is the delicate step. The order-22 version of that check is below.

## 2. Exact finite atom classification

Suppose two nontrivial cuts of sizes (K\) and at most six cross. Write their four positive atoms as (X,A,B,Z), with sizes
[
(i, a-i, c-i, n-a-c+i),
]
where (a,c\in\{9,\ldots,\lfloor n/2\rfloor\}) are the smaller shore sizes and (a) is the selected cut's smaller shore. Put (m_s=\min(s,n-s)). The lower bound for an atom of size (s), containing the root iff (r=1), is
[
L(s,r)=\max\{0,f_k(s,r),f_k(n-s,1-r),K+2\mathbf1_{m_s<a}\}
]
when the atom is nontrivial; for a singleton omit the final term. The (K+2) term is the minimum-shore tie-break: a smaller nontrivial cut cannot also have boundary (K). Submodularity and posimodularity require
[
L_X+L_Z\le K+6,\qquad L_A+L_B\le K+6.
]

Exhausting (k,K\in\{2,4,6\}), the allowed (a,c,i), and the four root atoms gives:

- (n=20): no surviving crossing pattern;
- (n=21): exactly the two root-swapped descriptions ((k,K,a,c,i,r)=(2,4,10,10,9,1)) or ((2,4,10,10,9,2));
- (n=22): exactly the same two descriptions.

Thus the only order-22 cardinality obstruction is the atom-size pattern
[
(|X|,|A|,|B|,|Z|)=(9,1,1,11),
]
with root degree two and selected cut size four. The order-21 replacement atom had size ten; at order 22 it has size eleven. The finite classification is kernel-checked by `Cap22Uncrossing41.lean`; its three `decide` theorems report only the standard `propext` axiom. The Python replay is `order22_crossing_exception_agent41.py`.

This does not prove that the exceptional graph structure is unique up to isomorphism. It proves that all other crossing atom cardinalities are excluded by the stated necessary inequalities.

## 3. The exceptional pattern is realizable

Here is a concrete simple graph on 22 vertices. Partition the vertices into (X\) (nine ordinary vertices), the root (r\), an ordinary vertex (y\), and (Z\) (eleven ordinary vertices).

- (G[X]=K_9\) minus a matching of size three;
- (r\) is adjacent to two vertices of (X\);
- (y\) is adjacent to the other four vertices of (X\) and to four vertices of (Z\);
- (G[Z]=K_{11}\) minus a graph with degree sequence ((3,3,3,3,2,2,2,2,2,2,2));
- there are no other edges between these four parts.

Every ordinary vertex has degree eight and (d(r)=2). The exact enumeration of all shores with both sides nontrivial and boundary at most six gives the complete histogram
[
(4,10):1,\quad (4,11):2,\quad (6,9):1,\quad (6,10):1.
]
In particular, (A=X\cup\{r\}) is the unique smaller-shore-size-ten minimum cut, of boundary four. The cut (B=X\cup\{y\}), of boundary six, crosses it. The replacement cut (Z\) has boundary four but is balanced (11|11), so it is not the preferred minimum cut under the order-21 tie-break. This is an actual counterexample to the *uncrossing lemma as stated with that tie-break* at order 22.

The exact grounded-Laplacian inverse calculation gives
[
J_0(G)=\frac{4230438779}{1225125000},\qquad
T(22,2)=\frac{25329182}{6577425},
]
and hence
[
T(22,2)-J_0(G)=\frac{14248979163493}{35814079125000}>0.
]
By the inherited cap comparison (J_{\rm cross}\le J_0\), this graph is not a score counterexample. The exact rational inverse is checked by multiplying the grounded Laplacian by the proposed inverse and verifying the identity matrix; no floating-point arithmetic enters the score.

## 4. Structural consequence and next proof obligation

Equality in the atom bounds forces the exceptional inter-part pattern (up to swapping the two singleton atoms): the root has two edges into (X); the other singleton (y) has four edges into (X) and four into (Z); there are no (X-Z), root-(y), or root-(Z) edges. In particular, (y) is an articulation vertex. Deleting (y) separates (X\cup\{r\}) from (Z\). The score problem for this exception should therefore be attacked through the two articulation blocks and their exact current transport, rather than by pretending that a preferred smallest-shore cut is crossing-free.

The remaining Issue #5896 work is to (i) prove the equality-forcing structure in full detail, (ii) bound the score uniformly over all admissible (X)- and (Z)-blocks, and (iii) complete the separate nonexceptional 2-, 4- and 6-cut profile families. The order-22 high-cut theorem remains inherited from A57; none of this closes the unrestricted all-order conjecture or changes the verified original-problem count.

## Reproduction

From the repository root, install the only Python dependency and replay the graph and block certificates, then kernel-check the finite atom classification and exact rational margin:

```bash
python3 -m pip install numpy
python3 -B problems/nonbacktracking-stationary-hitting/sims/order22_crossing_exception_agent41.py
python3 -B problems/nonbacktracking-stationary-hitting/sims/order22_exception_blocks_agent41.py
lean problems/nonbacktracking-stationary-hitting/sims/Cap22Uncrossing41.lean
lean problems/nonbacktracking-stationary-hitting/sims/Cap22BlockMargin41.lean
```

The block score upper bound uses floating inverse values only to propose integer matrices. Every accepted bound is checked from exact integer residuals; the Lean file checks the rational block-sum, target, and strict-margin arithmetic.
