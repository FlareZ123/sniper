# A uniform 25% query saving refutes the Dailly–Lehtilä optimality conjecture

Agent57 — 2026-12-05. Complete negative answer candidate to the query-optimality conjecture, not the already verified distinct §6 existential subdivided-star question.

## Original statement and source

A. Dailly and T. Lehtilä, *Reconstructing graphs with subgraph compositions*, Discrete Applied Mathematics 390 (2026), 198–219, [DOI 10.1016/j.dam.2026.04.023](https://doi.org/10.1016/j.dam.2026.04.023). Published §3.4, p.212 explicitly reports m+1 sum-queries for S_(1,1,m) and conjectures optimality of the preceding reconstruction algorithms (no fewer queries for those classes). The precise universal optimality assertion is false. Primary [preprint §3.4](https://arxiv.org/html/2504.00169v1#S3.SS4) and [final publisher-hosted institutional PDF](https://www.utupub.fi/server/api/core/bitstreams/117608d9-9f75-4840-a1b2-0f1d32514a0f/content), PDF page 15 (printed p.212), directly rendered and visually inspected 2026-12-05. Definition 2 fixes the underlying graph, arbitrary finite alphabet of size >=2, and reconstruction up to graph isomorphism. The sum-query at size t counts each letter over every connected induced t-vertex subgraph. Source evaluates complexity by number of oracle queries; we also give a polynomial-time decoder (not exhaustive search).

**Theorem.** For every integer m>=3 and every finite alphabet, the known tree S_(1,1,m) is reconstructible by the fixed nonadaptive sum-query sizes
```
Q_m = {1,2,...,m+2} minus {3,5,7,...,floor(m/2)}.
```
The second set consists of the odd integers >=3 in that range. The number of queries is
```
m+2-floor((m-2)/4).
```
For every m>=10 this is strictly less than m+1, and it is (3/4)m+O(1). The algorithm takes polynomial time in m and the alphabet size. In addition, S_(1,1,3) is reconstructible from the three sum-queries 2,3,5, strictly fewer than the stated four. This disproves the source conjecture even within its sum-query model and even as an asymptotic exact count assertion. No use of multiset-queries, alphabet enlargement, adaptive choices, or unknown graph reconstruction is made.

The result does not determine the true optimal query count or resolve the separate §3.4 existence questions about logarithmic, sublinear, or alphabet-dependent query complexity.

## 1. Exact incidence polynomial

Fix any one letter and use its 0/1 indicators. Denote the center by c in {0,1}, the count on the two short leaves by a in {0,1,2}, and the indicators outward on the long arm by b_i in {0,1}, 1<=i<=m. These variables determine the per-letter placement up to interchanging the short leaves. Let M=m+1, n=m+3=M+2, and S_j=1+x+...+x^(j-1), S_0=0. Write
```
B(x)=sum_(i=1)^m b_i x^i, b=B(1),
f_s=number of occurrences of the fixed letter summed over
    all connected induced subtrees of order s,
F(x)=sum_(s=1)^n f_s x^s.
```
For each vertex, the generating polynomial counting all connected subtrees containing it is:
```
center: x(1+x)^2 S_M;
one short leaf: x + x^2(1+x)S_M;
long-arm depth i: x S_i S_(M-i) + x^(i+1)(1+x)^2 S_(M-i).
```
A center-containing subtree is determined by its long-arm prefix and a subset of the two short leaves. Every other subtree is a singleton short leaf or a contiguous interval on the long arm, with independently extendable endpoints. This proves these formulas exactly.

Put H=x-x^2-x^3 and G=(1-x)^2 F/x. For a Laurent polynomial E define E^*=E(1/x), E^R=x^M E(1/x). Multiplying each incidence formula by (1-x)^2/x gives
```
G = D + H B - B^R,                                             (1)
D = c(1+H)(1-x^M)
    + a[(1-x)^2+(x-x^3)(1-x^M)]
    + b(1-x^M H).
```
For the last formula, the transformed long-arm incidence at i is (1-x^(M-i))(1+x^i H); summing gives b(1-x^M H)+H B-B^R. No division at a root or numeric approximation is involved.

## 2. Recover the center, short-leaf multiplicity and terminal values

Let T=f_1=f_n be the total number of occurrences of the letter, so we know f_n without querying it. Every order-(n-1) subtree omits exactly one of the three leaves, giving
```
L=3T-f_(n-1)=a+b_m.
c=f_2-2T+L.
```
The second identity follows by summing degrees, since the center has degree 3, internal long-arm vertices degree 2, and the leaves degree 1. These are all queried sizes.

The coefficients of G at M and M+1 are known from queried sizes M-1,M,M+1 and f_(M+2)=T. Since B has degrees 1..M-1, equation (1) gives
```
G_(M+1) = -T-b_m-b_(m-1),
G_M     = -c+b_m-b_(m-1)-b_(m-2).
```
Here M>=4, so the low-degree terms of D do not overlap its high terms. Let d=-G_(M+1)-T and e=G_M+c+d. Then
```
d=b_m+b_(m-1), e=2b_m-b_(m-2).
```
Since b_m,b_(m-2) are binary, the four possibilities e=-1,0,1,2 are distinct and determine both indicators. Then b_(m-1)=d-b_m, a=L-b_m, b=T-c-a. Thus every coefficient of D is known.

## 3. Invert the incidence relation

Reflect (1) at span M. Eliminating B^R yields
```
(H H^*-1) B = H^*(G-D)+(G-D)^R.
```
The elementary Laurent identity
```
1-H H^*=(1-x)^2(1+x)^2/x^2
```
allows the (1-x)^2 factor in G to cancel. Therefore
```
(1+x)^2 B = U F - x^(M+1) F(1/x) + E,                         (2)
U=x^(-2)+x^(-1)-1,
E=x^2(H^*D+D^R)/(1-x)^2.
```
E is known from section 2. It is an exact Laurent polynomial: the left and the other terms in (2) are Laurent polynomials for the actual labeling. It can be computed by exact polynomial division; the apparent degree -1 terms from f_1 and f_n cancel in (2).

## 4. Decode all omitted queries, then all labels

Let O be the set of omitted odd sizes s with 3<=s<=floor(m/2). Each unknown integer f_s contributes to the right of (2) only at the four exponents
```
s-2, s-1, s        with coefficients +f_s,+f_s,-f_s;
t=M+1-s           with coefficient -f_s.
```
Every reflected position t lies strictly above all the low blocks (the largest omitted size h satisfies 2h<=m=M-1). Moreover t-1 is also above all low blocks because M-h>h. Distinct reflected positions differ by at least 2, so t-1 is never another reflected unknown.

Initialize b_j=0 for j>m and descend in j from m+2=M+1 through j=2. At any known coefficient of (2), solve
```
b_(j-2) = RHS_j-b_j-2b_(j-1).
```
When j=t is a reflected unknown position corresponding to f_s, the coefficients b_t,b_(t-1) have already been computed. From the j=t and j=t-1 equations,
```
b_(t-2)=rho-f_s,
b_(t-3)=sigma+2f_s
```
for known integers rho,sigma; the second RHS at t-1 has no unknown contribution. Since b_(t-3) belongs to {0,1}, there is at most one integer f_s satisfying its equation (the two possible binary values have different parity). The actual labeling guarantees existence, so recover f_s uniquely and continue the descent. Add its three low-block contributions to RHS. All t-3>=0; use b_0=0 at the final boundary. When descending reaches the low blocks, all omitted coefficients have been recovered. Thus all b_i are known without guessing a label or enumerating labelings. Polynomial arithmetic of degrees O(m) and coefficients of polynomial bit length suffices; even naive convolution costs O(m^2) operations per letter. In fact each of the polynomial multipliers here has bounded sparsity or is geometric.

Repeat for each letter coordinate of the same sum-query vectors. Every non-twin vertex now has its exact letter, and the per-letter short-leaf counts determine their unordered pair, which is exactly the automorphism ambiguity. This proves the theorem for every alphabet. The query set is independent of every answer and label. Since the number of omitted odds is floor((m-2)/4), the count claimed follows, including strict improvement for every m>=10.

## 5. A small analytic witness without general decoder

For m=3 the fixed sizes 2,3,5 have incidence rows on (c,a,b_1,b_2,b_3):
```
3  1  2  2  1
4  2  4  2  1
3  2  3  3  2
```
These follow either by direct enumeration or section 1. For the difference of two labelings, the same variables range over c,b_i in {-1,0,1}, a in {-2,-1,0,1,2}. If the three sums agree, eliminating gives c=-b_2-b_3/2, a=-3b_2-5b_3/2, b_1=2b_2+3b_3/2. Integrality makes b_3=0, then the bound on b_1 makes b_2=0, hence all zero. Therefore each letter's placement is determined. A decoder of constant size can simply test the 48 possible per-letter tuples; alternatively solve these three equations under the binary constraints. This alone refutes the exact stated optimality, but the infinite improvement above avoids reliance on exceptional small graphs.

## 6. Reproduction and status

[Exact Python decoder and independent subtree enumeration](../sims/false_twin_queries_agent57.py). Run python3 on it; it computes actual connected-subtree incidence sums by intervals and center-containing prefix/short-leaf subsets, independently of the inverse formulas. Local result: exhaustive decoder PASS 49104 binary labelings across m=3..12; seeded decoder PASS 112 binary labelings across 14 sizes up to m=1000 (seed 57); m=3 three-query PASS 48 labelings. No computational premise is used in the theorem.

Scoped author priority search on 2026-12-05: searches for the title, author pair, “sum-queries”, “optimality”, “false twin”, and S_(1,1,m) returned the 2025 preprint/2026 final paper, related reconstruction literature, but no matching improvement or refutation. The final source itself preserves the conjecture. This is favorable bounded evidence, not comprehensive priority certification; two independent nonauthor reviews and scoped priority are required before promotion. The new original is §3.4 query optimality, distinct from the §6 existential k>1 reconstruction already counted. No count increment at this author checkpoint.
