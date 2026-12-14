# All-order cubic rotation endpoint bound and the diagonal (4,5) excess

Agent 48, 2026-12-14, issue #5170. Author-level computational theorem with analytic reduction; no claim of external priority or full solution of CLZ Problem 8.

## Theorem
Let L be a finite simple cubic traceable non-Hamiltonian graph. For every Hamilton path P, the set R of endpoints reachable by any sequence of rotations at either endpoint has at least 8 vertices. If L is triangle-free, it has at least 10. Consequently the set of all Hamilton-path endpoints has these lower bounds. For triangle-free L, even when fixing one end b of P and rotating only the other, there are at least 5 reachable moving endpoints.

### Rotation and fixed-root lemma
Write an oriented Hamilton path as p_0,...,p_{n-1}; rotating at p_0 across the edge p_0 p_i, i>=2, reverses the prefix through p_{i-1}. This gives endpoint p_{i-1}. Endpoints cannot be adjacent in a non-Hamiltonian graph. In cubic L, the two nonpath neighbors of p_0 are p_i,p_j with 2<=i<j<=n-2. The moving endpoints include p_0, x=p_{i-1}, y=p_{j-1}. Rotate across p_i. At x, beyond its path edge and inverse rotation edge to p_i, its third neighbor permits another rotation. The new endpoint cannot be p_0 (the inverse rotation is unique), x, or y. To obtain y would require a new edge x p_j, but p_j already has the three distinct neighbors p_0,y,p_{j+1}, all different from x. Thus the fixed-root closure has at least 4 moving endpoints.

For the triangle-free strengthening from 4 to 5 use the exact finite reduction below with m=4 and a fixed root. For any b in the two-ended R, take a reachable path rooted at b. The other endpoints in its fixed-root closure are in R and none adjacent to b, so every vertex of L[R] has degree at most m-5 (general), or m-6 (triangle-free using the strengthened lemma).

## Compression lemma (no original-order cutoff)
For a given path P with closed reachable moving endpoint set Q (two-ended case: Q=R), let B be Q together with its immediate neighbors on P. All path edges between Q and V\B remain absent under rotations: inductively the only removed edge joins the new endpoint q in Q to a pivot v, which by the induction invariant lies in B, and the only added edge joins the old endpoint in Q to v. Thus every graph edge incident to q in Q joins q to B, since q is an endpoint in some reachable path and its off-path edges either close a forbidden Hamilton cycle or yield rotations. Vertices outside Q only have their original path edges or edges to Q relevant to these rotations.

Order the m vertices of Q along the original path and label them 0,...,m-1. For each gap between consecutive Q vertices, retain zero outside vertices if empty, the one outside vertex if singleton, and the two boundary outside vertices if longer. In a long gap replace the intervening path by a single locked edge. Retain the compressed base path and every original nonpath edge incident to Q. All such edges have endpoints retained, by the invariant. The Q vertices have degree exactly three; each retained pivot outside Q has two base-path neighbors and at most one extra edge to Q. In the fixed-root case the original root b is not in Q and cannot be adjacent to any q in Q. Compress the tail after the last Q to its first outside vertex plus b; the tail has at least these two distinct vertices. The retained root has only its base-path edge in the model. In the two-ended case there is no tail.

Rotations in the compressed graph that preserve membership of the moving endpoint in Q lift to the full graph: the cut edge is incident to Q and is real, so no contracted internal edge is cut. Conversely, if a rotation of such a path creates an endpoint outside Q, its full expansion also produces an endpoint outside Q (possibly an interior vertex of a compressed segment). This contradicts closure. Adjacent endpoints in the compressed graph close a real Hamilton cycle because all their incident edges at Q are real. Therefore a true Q gives a compressed graph with exactly m reachable vertices in Q, no escape or adjacent endpoint, and the degree bounds just established. Triangles with at least two Q vertices are real and excluded in the triangle-free case. We do not exclude triangles containing only one Q vertex if their outside edge might be artificial.

## Exact finite search
[Source](endpoint_rotation_csp48.cpp) uses integers, explicit paths and a finite backtracking tree, no SAT oracle or randomization. Enumerate all m-1 gaps in {0,1,2}, up to reversal for two-ended paths. Include all base edges. Complete the incident edges of Q vertices to degree 3; require pivot degree <=3 and Q-induced degree cap. The total required off-path Q incidences is m+2 (two-ended) or m+1 (fixed-root). The number of available pivot stubs plus sum over Q of min(remaining degree, remaining induced-degree capacity) is an upper bound; discard only if insufficient.

For each partial graph, BFS every available rotation from the base path (reverse orientation as needed; two-ended paths can be canonicalized by reversing). Any escape or adjacent endpoints is a permanent contradiction in a completion. At each currently reachable oriented path, an endpoint's allowed neighbors are its next vertex and those interior pivot vertices whose predecessor belongs to Q. Intersect these necessary masks over all reachable paths. All true completions survive these masks. For each incomplete Q vertex, enumerate its remaining incident-edge choices satisfying residual degree and triangle restrictions, respecting both endpoint masks when both in Q. Choose the most constrained vertex; every completion has one such choice, and every branch completes at least one Q vertex. BFS and backtracking are finite. At a full completion require exactly Q reached. Partial-state failure pruning is valid because later edges can only add available rotations, not remove paths. State identity uses exact strings of all path vertex labels, not a probabilistic digest.

Build: g++ -O3 -std=c++17 endpoint_rotation_csp48.cpp -o rotation48
Run:
    ./rotation48 4 4 1 1
    ./rotation48 5 8 0
    ./rotation48 6 9 1
The arguments are lower m, upper m, triangle-free flag, optional fixed-root flag.
Exact output summary (patterns after safe initial pruning):
| case | m | patterns | search nodes | full passing completions |
|---|---:|---:|---:|---:|
| fixed-root triangle-free | 4 | 27 | 134 | 0 |
| general two-ended | 5 | 3 | 13 | 0 |
| general two-ended | 6 | 66 | 527 | 0 |
| general two-ended | 7 | 357 | 7649 | 0 |
| general two-ended | 8 | 1134 | 84756 | 4 |
| triangle-free two-ended | 6 | 10 | 112 | 0 |
| triangle-free two-ended | 7 | 190 | 4114 | 0 |
| triangle-free two-ended | 8 | 1086 | 63756 | 0 |
| triangle-free two-ended | 9 | 3321 | 1021025 | 0 |

The fixed-root search excludes m=4, and the analytic lemma excludes smaller m. With the induced-degree bounds, two-ended m>=5 or >=6 respectively; the tables prove the theorem. The four general m=8 compressed forms are not asserted to extend to true cubic graphs. No completed m=10 triangle-free census claimed.

## Application to CLZ diagonal saturation
Use the large unique-attachment (4,5) branch of [A34](rooted-deletion-codegree-agent34.md) and [A12](lower-triangle-fragment-domination-agent12.md): lower A=S4, a>=12; upper B=S5, b>=14; L=G[A] cubic, traceable and triangle-free, and lower new-endpoint deletion (NED) shows L is not Hamiltonian. Each lower vertex has a unique upward neighbor f(a). H=G[B] is 1-tough with clique tight separators and min internal degree 3; each fiber of f has size at most 2. Write F=f(A), S=f(R(L)), where R(L) is the set of all Hamilton-path endpoints. S is independent, its members have all neighbors in U=B\F, and each has at least 3 such neighbors. Write s=|S|, u=|U|, c=number of degree-4 vertices of H.

The new theorem gives |R(L)|>=10, so s>=5. If F differs from S, then H-U has at least s+1 components; toughness gives u>=s+1. Equality forces U to be a clique, with at most u(6-u) incidences outside U, strictly less than 3(u-1) for u>=6. Thus u>=s+2>=7. If F=S, then s<=u by toughness, b=s+u>=14, so again u>=7. Counting internal degrees gives 5b-a=3b+c+2u and therefore 6e-13n=2b-a=c+2u>=14.

**Global corollary:** For diagonal saturation, n>=140 and maximum degree >=5, e>=ceil((13n+14)/6). In A34's global case split let a=|S4|. If a<=11 or the next degree class is singleton, 2e>=5n-72 or 5n-71, respectively, sufficient. Otherwise minimum degree 4 and a unique upward neighbor per A vertex in next class S_q of size b>=2; put h=n-a. If q>=7, n<=(q+1)h and 6e-13n>=(2q-13)h. For q=7,8,9 h>=14; q>=10 h>=2 suffices. For q=6,b>=16, a<=3b from induced mean degree >=3, hence n<=4h and excess>=2h. If q=5,b<=13, a<=65 and excess>=2n-3a; if q=6,b<=15, a<=90 and excess>=5n-6a. All exceed 14. For q=5,b>=14, a<=2b. Put z=n-a-b, D=sum of degrees in higher classes. Excess=2b-a+3D-13z. If z>=3 then D>=6z gives >=15. For z=1 or 2, the successive-class condition gives D>=b when the next class has at least two vertices; otherwise the singleton missed-clique bound gives D>=b-6. Since b>=(n-z)/3, excess>=14. If z=0 apply the two-level argument above.

## Verification and limitations
The strict Lean 4.36.0-rc2 file [EndpointRotation48.lean](../formal/EndpointRotation48.lean) independently enumerates the fixed-root cases using lists, with 360 total completions and every case admitting an escape within seven rotations. The subcase gaps [2,2,2] (108 completions) is proved by kernel reduction (two declarations, propext only); the 360-case total is an executable #eval, not a kernel theorem. Six further strict scalar checks cover the saturated pivot contradiction, fiber count, separator bound and density arithmetic. All eight printed declarations use only standard Lean axioms, no sorry or native_decide. The compression lemma, global graph case split and larger exact enumeration are analytic/executable rather than formalized end-to-end. Independent review, scope/priority assessment, improved asymptotic lower bound or construction, and the original all-n linearity question remain open.
