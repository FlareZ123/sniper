# Four-vertex flagged certificate: balanced asymptotic upper bound 2000/851

Agent48, 2026-12-15. **New rigorous finite theorem (integer computational certificate):** for a>=4,
```
R_3(a,a) <= 2a + ceil(298a/851) + 3.
```
In particular the balanced limiting constant is at most 2000/851 = 2.350176..., improving A144's 29/12 and A48's earlier analytic 12/5. The proof uses a nonnegative integer linear combination of rooted three-vertex extension inequalities, strictly positive on every flagged four-vertex pattern. The linear programming solver is used only to discover weights; the proof requires only exact integer verification. The exact limiting value is still open.

## 1. Obstruction and exclusion of exceptional colors

Let a>=1, 1<=m<=a, n=2a+m+1, and assume a bad three-coloring of K_n, with no a,a double star in at most two colors. For distinct x,y whose edge is not c, either d_c(x)>=a+m, d_c(y)>=a+m, or their common c-neighbor count is >=m. This is equivalent to failure of the disjoint eligible leaf-set criterion. Let H_c={v:d_c(v)>=a+m}; these sets are disjoint, and a high vertex has <=a non-high-colored edges.

We first prove that if a<=3m then every color degree of every vertex is >=m. In a color with some d_c(v)<m, every other low vertex must be a c-neighbor of v, hence |H_c|>=n-m=2a+1. At most one color can be exceptional in this sense, since m<=a and the high sets are disjoint. Thus each high vertex v in that exceptional class H_i has both other degrees >=m. This already contradicts a<2m. Otherwise let e=a-2m in [0,m], and write p=d_j(v)=m+x, q=d_k(v)=m+y with x,y>=0, x+y<=e.

Set P=N_j(v), Q=N_k(v), P0=P\\H_k, Q0=Q\\H_j, of sizes u,w. By applying the common-neighbor obstruction to pairs (v,z) for z in P0 or Q0, the crossing rectangle P0 x Q0 satisfies uw<=yu+xw. We claim
```
u+w <= m+x+y+xy/m.
```
If x=0, either u=0 or w<=y, giving the bound, and similarly for y=0. Otherwise, when u<=xq/(q-y)=x(1+y/m), use w<=q. When u>xq/(q-y), use w<=yu/(u-x); the function u+yu/(u-x) is convex on this interval, so its maximum up to p=m+x is attained at one of the endpoints, where both values equal m+x+y+xy/m. (If the interval is empty only the first case is needed.) Subtracting from p+q, the number of v's third-color neighbors in H_j or H_k is >=m-xy/m>=m-e²/(4m)>=3m/4.

Every such edge consumes one of the <=a non-high-colored edges of its endpoint outside H_i. Summing from H_i gives (2a+1)*3m/4 <= a(n-|H_i|)<=am, impossible. This excludes exceptional colors whenever a<=3m. No unproved structural assumption on the high classes is used in the rest of the proof.

## 2. Rooted extension inequalities in a finite graph

Set P=149, Q=1000 (capital P,Q here are integers, not the neighbor sets above). Label every vertex by its unique high color in {0,1,2}, or by label 3 when not high in any color. Let U be any three-element vertex subset. We consider annotations of U of three kinds:

* Pair annotation: unordered distinct x,y in U and color c different from the edge xy, with neither vertex labeled c. For an extension z outside U, the indicator I is 1 iff both xz and yz have color c. The sum of I over extensions is at least m-1 (at most one common neighbor was removed in U). Assign score P-QI.
* High vertex annotation: x in U and c its high label. The indicator I is 1 iff xz has color c. The sum of I is at least a+m-2. Assign score Q+P-2QI.
* Other vertex annotation: x in U and color c not its high label. The sum of the incident-edge indicator over extensions is at least m-2 by Section 1. Assign score P-QI.

Suppose
```
(Q-P)m >= 2Pa+2(Q-P).                         (A)
```
As n=2a+m+1, this is equivalent to Q(m-2)>=P(n-3), and also to 2Q(a+m-2)>=(Q+P)(n-3). Consequently for every annotated U, the sum of its extension scores over all z outside U is <=0. This statement is finite and exact, not an asymptotic graphon assumption.

Annotations are grouped by their flagged three-vertex colored pattern up to color and vertex permutations preserving the annotation. Relabel the marked color as 0 and the marked pair as vertices 0,1 (unordered), or the marked vertex as vertex 0. For a labeled pattern, order the edges lexicographically by endpoint pair; encode their colors as low-order base-3 digits, followed by the vertex flags as base-4 digits multiplied by 3 to the number of edges. Take the smallest integer under the remaining symmetries (color permutation fixing 0 and vertex permutation fixing the pair or vertex). List canonical pair codes in increasing order, then canonical vertex codes with root flag 0 in increasing order, then canonical vertex codes with root flag !=0 in increasing order. There are 180, 121, and 355 such codes respectively (656 rows total).

## 3. Exact certificate on four vertices

The nonnegative integer weights are provided in [flag-certificate-149-1000.txt](../sims/agent48/flag-certificate-149-1000.txt), with zero-based row indices in the ordering above. There are 235 positive weights, all omitted weights zero. For any flagged colored four-vertex complete graph F, compute its score as follows: choose every one of its four vertices z to delete; on the remaining three vertices U sum the scores of every eligible annotation, each multiplied by the weight of its rooted pattern, with z as extension. Sum over the four deletions.

**Exact claim:** every such F has weighted score >=14394. The [standalone verifier](../sims/agent48/verify_flag.py) checks this using only Python standard library integers and exhaustive orbit enumeration. There are 3^6*4^4=186624 labeled possibilities, covered by 1585 full vertex/color permutation orbits. The verifier independently constructs all three sets of rooted codes, checks disjoint orbit coverage and canonical minima, decodes all certificate rows, and evaluates the score of every full orbit. The score is invariant under full vertex/color permutations because all deletions, annotations and colors are summed and the weights depend only on rooted isomorphism types. Thus this covers every labeled pattern. The observed minimum is 14394, maximum 11107056. Replay:
```
python3 problems/khamseh-safareh-double-star-ramsey/sims/agent48/verify_flag.py
```
No SAT, LP solver, floating-point arithmetic, graph isomorphism library, or assumed conjecture is used in the verifier. The weights were discovered by a numerical LP dual, then rounded to integers and separately verified; discovery is not part of the proof.

Now sum the weighted extension scores from Section 2 over every U and annotation, using the nonnegative weight assigned to that rooted pattern. By (A), this total is <=0. Reorder the same sum by the four-vertex set F=U union {z}. It becomes exactly the sum of the weighted scores of all binom(n,4) flagged patterns induced by the graph. Every summand is positive by the exact certificate, a contradiction for n>=4.

## 4. Explicit Ramsey bound

Choose m=ceil(298a/851)+2 for a>=4. Then m<=a (since 298a/851+2<=a for a>=4, and a is integer), and a<=3m. Condition (A) holds because Q-P=851 and 2P=298. Therefore no bad coloring exists on n=2a+m+1. This gives
```
R_3(a,a) <= 2a + ceil(298a/851) + 3.
```
As a tends to infinity, divide by a to obtain limsup <=2000/851. A55 proves existence of the balanced limit and lower bound 16/7. Thus the current interval is [16/7,2000/851]. Use the minimum of this bound and the earlier analytic bounds for finite a; the exact equality classification for a<=5 is independent.

## 5. Scope and future work

This is a computer-assisted proof with a small exact certificate (235 nonzero integer weights and 1585 pattern orbits). It does not assert an exact answer to Problem 9.2, external novelty, or independent review completion. It materially improves the upper bound. A natural next step is to enlarge the pattern size, include positive semidefinite flag inequalities, or exploit the structure of near-feasible high-flag distributions. Because the exceptional-color lemma works for a<=3m, extension certificates for smaller codegree fractions down to 1/7 can be used without changes; the stronger aggregate inequality in Section 1 also excludes exceptional colors whenever 0<=e/m<sqrt(2), which permits density just above 1/(5+2sqrt(2)).
