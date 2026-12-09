# Total domination: exact reciprocal hypergraph region, sharp disk and real-axis thresholds

Agent 31, 2026-12-01. Companion to Omar, arXiv:2601.14494v1, §6, Perspective 1, which explicitly asks for analogues of Theorems 5–6 for total and distance domination. The exact results below answer the total-domination part; they rely on established sharp hypergraph/graph independence results, with an elementary incidence construction transferring sharpness, so they are not counted as a distinct novel original solution without independent priority adjudication.

## Theorem

Fix integer D>=2. Let Z_t(D) be the union of all nonzero complex roots of total domination polynomials of finite simple graphs of maximum degree at most D having no isolated vertices. Let Z_H(D,D) be the union of all roots of independence polynomials of finite hypergraphs with nonempty edges, no isolated vertices, maximum vertex degree at most D and maximum edge size at most D. Then
```
Z_t(D) = {1/lambda : lambda in Z_H(D,D)}.                       (1)
```
The equality is of actual root sets, not just closures.

In particular the exact supremum of total-domination root moduli is
```
M_t(D) = D^D/(D-1)^(D-1).
```
The upper bound is strict for each finite graph; a sequence of connected bipartite trees approaches it on the negative real axis. This contrasts with the ordinary domination sharp asymptotic M(D)=D/W(D/2)+1/2+O(1/log D).

For D>=3 let T_t(D)=(D-2)^D/(D-1)^(D-1). The maximal open common zero-free set for total domination intersects the real axis in exactly
```
(-infinity,-M_t(D)) union (T_t(D),infinity).                   (2)
```
In particular the endpoint of the positive-ray neighborhood in the total-domination analogue of Omar Theorem 6 is sharp. For D=2 the entire maximal open common zero-free set is C minus [-4,0], and for D=1 it is C minus {0}.

## 1. Reciprocal equality

For G without isolated vertices, a total dominating set meets every open neighborhood N(v). Its complement is independent in the open-neighborhood hypergraph H_G with vertex set V(G), one edge N(v) per v (duplicates harmless). Each vertex is incident to deg_G(v) labeled edges, by symmetry, and all edges have size <=D. All vertices occur in some edge. Hence D_t(G,z)=z^|V(G)| I(H_G,1/z), showing one inclusion in (1). This reciprocity is standard; Bencs–Csikvári–Regts, EJC 28(4) (2021), P4.14, Corollary 7 uses the equivalent edge-cover formulation to get an exponential bound.

For the converse, given H=(V,E), take its simple bipartite incidence graph B_H with bipartition V and E and edges v--e for v in e. It has no isolates and maximum degree <=D. A total dominating set consists independently of a subset A of V meeting every e in E and a subset B of E such that every v in V belongs to at least one selected e in B. Thus A is a transversal of H and B is a transversal of the dual hypergraph H*. Therefore
```
D_t(B_H,z)=z^(|V|+|E|) I(H,1/z) I(H*,1/z).                    (3)
```
Both polynomials have constant term 1; each nonzero root lambda of I(H,lambda) gives a genuine total-domination root 1/lambda with no cancellation. This proves (1).

## 2. Sharp disk

Bencs–Buys, *Optimal Zero-Free Regions for the Independence Polynomial of Bounded Degree Hypergraphs*, RSA 66 (2025), e70018, [DOI](https://doi.org/10.1002/rsa.70018), Theorem 1.1: for every hypergraph of maximum degree <=D, D>=2, the independence polynomial is nonzero for |lambda|<=(D-1)^(D-1)/D^D, even multivariately. Combining with (1) gives the claimed strict bound.

For completeness the matching lower bound uses only elementary tree recursions. Put d=D-1 and s=d^d/(d+1)^(d+1). For a rooted full d-ary tree T_h of height h, the occupation ratio at lambda=-x is -y_h(x), where
```
y_0(x)=x,  y_(h+1)(x)=x/(1-y_h(x))^d.
```
As long as the preceding ratios are in [0,1), the corresponding independence polynomials are nonzero and positive at -x. Starting x_0=1, induction gives a unique x_h in (0,x_(h-1)) with y_h(x_h)=1: on [0,x_(h-1)) the ratios are continuous strictly increasing for x>0, and y_h tends to infinity at the right endpoint. Thus I(T_h,-x_h)=0, with all child subtrees nonzero. At x=s the recursion is bounded by the fixed point 1/(d+1), so x_h>s. If their decreasing limit were >s, choose x between s and that limit. The positive iterates y_h(x) are increasing and remain <1. Their limit cannot equal 1 by the recursion, so it would be a fixed point y in (0,1) with x=y(1-y)^d<=s, a contradiction. Hence x_h decreases to s.

For h>=1 the tree T_h has no isolated vertices and degree <=D. Its ordinary edge hypergraph has rank 2. Its incidence graph is obtained by subdividing every edge once, again a connected bipartite tree of maximum degree <=D. By (3) it has the total-domination root -1/x_h, approaching -1/s. This tree recurrence limit is also explicitly cited in Bencs–Buys, Theorem 1.1, and is not new.

## 3. Exact real-axis accumulation thresholds

For D>=3, Bencs–Buys Theorem 1.2 gives an open complex neighborhood of (0,c), c=(D-1)^(D-1)/(D-2)^D, zero-free for all hypergraph independence polynomials of degree <=D. Their Corollary 1.3 and the preceding paragraph establish that ordinary graphs of maximum degree <=D have independence zeros accumulating on every real point in (-infinity,-s] union [c,infinity). These graph hypergraphs have rank 2; isolated vertices may be deleted without changing any root except -1. The value -1 is itself a root of I(P4,lambda)=1+4 lambda+3 lambda^2, so the union of root closures is unaffected by excluding isolates. Thus the same sharp real-axis statement holds for degree-and-rank bounded hypergraphs in (1), and reciprocal mapping proves (2). The point z=0 is an actual total-domination root for each nonempty graph, not in the open zero-free set.

For D=2 all open-neighborhood hyperedges have size at most 2. Singleton edges forbid their vertices; delete those vertices and every edge containing them, and remove duplicate two-edges. The independence polynomial of the original hypergraph equals that of the resulting ordinary graph (with any remaining isolated vertices), which has maximum degree <=2. Paths and cycles have real negative independence roots in (-infinity,-1/4), e.g. by the matching-polynomial identity for paths and cycles, or the standard recurrence. Paths have explicit zeros -1/[4 cos^2(j pi/(n+2))], j=1,...,floor((n+1)/2), as follows from the quadratic recurrence I(P_n)=I(P_(n-1))+lambda I(P_(n-2)) with I(P_0)=1, I(P_1)=1+lambda. These roots are dense in (-infinity,-1/4]. Since P_n for n>=2 is a rank-2 no-isolate hypergraph, its incidence graph yields their reciprocals. Thus all total-domination roots for D=2 are real in (-4,0], and their closure is [-4,0]. For D=1 all nonempty admissible graphs are disjoint unions of K2; their total-domination polynomials are monomials z^n, proving the last claim.

## 4. Scope and source distinction

The exact reciprocal equality (1) identifies the full total-domination zero locus with the bounded-degree, bounded-rank hypergraph zero locus. In D>=3 it does not purport to solve the latter's still nontrivial complex geometry; it settles the exact disk and the entire real-axis intersection, the direct analogues of Omar Theorems 5–6. The underlying sharp independence results are established external results: Bencs–Buys Theorems 1.1, 1.2 and Corollary 1.3 (2025); the incidence factorization is elementary. A scoped search 2026-12-01 found the 2021 exponential total-domination bound and Omar's 2026 explicit question, but no direct statement of these sharp total-domination corollaries. Priority and review remain separate. No original verified-count increment.
