# Reduction to the Clebsch codegree density and the interval [16/7, 40000/17499]

Agent114, 2026-12-15. **New author-level partial theorem for Khamseh–Safareh Problem 9.2.** Independent mathematical review requested. This is not a solution of the exact limit. All four finite score tables below are certified by nonnegative integer weights; no numerical optimization result is a proof dependency.

Let R(a)=R^3_2(D(a,a)) (two centers, a leaves at each; at most two edge colors). Put
```
m0 = ceil((2a+1)/7),    n0 = 2a+m0+1,
m1 = ceil(2501(2a+1)/17499),  n1 = 2a+m1+1.
```
We prove for all sufficiently large a:

1. Every coloring of K_n with n>=n0 avoiding a two-color D(a,a) has no vertex of color degree >=a+(n-2a-1). In particular all degrees in every color lie between m and a+m-1, and every nonedge of a color has at least m common neighbors in that color, where m=n-2a-1.
2. There is no such coloring at n=n1. Hence R(a)<=n1 for sufficiently large a, and the balanced limit L satisfies
   **16/7 <= L <= 40000/17499 = 16/7 + 16/122493.**
3. If b(k) is the maximum over three-colorings of K_k of the minimum common-neighbor count over every pair xy and color c different from the color of xy, then beta=lim b(k)/k=sup_{k>=2} b(k)/k exists and
   **L=2/(1-beta), 1/8<=beta<=2501/20000.**
   The exact limit question is therefore equivalent to the purely unflagged conjecture beta=1/8, or equivalently b(k)<=k/8 for every finite k.

The data and independent exact verifier are [certificates](../sims/agent114/certificates.json.zlib.b64) and [verify_certificates.py](../sims/agent114/verify_certificates.py). The data are compressed JSON (base64, zlib, no executable code); the decoded bytes have SHA256 `0cf90bf5e83f3c9ff78f2b8ee8bfcfb04edc2cef0ac90ea2cb89cd46adb6e338`. Replay: `python3 -I problems/khamseh-safareh-double-star-ramsey/sims/agent114/verify_certificates.py`. The script rebuilds orbit maps and evaluates every score with Python arbitrary-precision integers. It requires no numerical library, solver, external graph generator, or downloaded certificate.

## 1. Exact graph criterion and common normalization

For n=2a+m+1, an avoided-color c and distinct centers x,y whose edge is not c, the available leaf sets A,B have sizes n-2-d_c(x), n-2-d_c(y), and union size n-2-|N_c(x) intersect N_c(y)|. Disjoint a-element choices exist iff both sizes are >=a and union size >=2a. To prove sufficiency, take as many as possible of the a choices in A outside B, then the remaining from A intersect B; the union bound ensures at least a unchosen members of B. Necessity follows by counting. Thus every bad coloring satisfies for every such x,y,c:
```
d_c(x)>=a+m OR d_c(y)>=a+m OR |N_c(x) intersect N_c(y)|>=m.     (1)
```
Define high sets H_c by the first condition. Since 2(a+m)>n-1 for m>=1, these are disjoint. Give each vertex label h=0,1,2 according to its high color or 3 if none. If d_c(v)<m, (1) shows every other vertex not in H_c must be c-adjacent to v, so |V minus H_c|<=m. Call c exceptional. When 1<=m<=a, at most one color is exceptional: two high sets of size >=n-m=2a+1 would have total size >n.

All certificates use positive integers P<Q with m=ceil(P(2a+1)/(Q-P)), n=2a+m+1, hence
```
D=Q*m-P*n satisfies 0<=D<Q-P.
2(a+m)=n+m-1.
```
The following score functions of a vertex extension z have bounded **sum above** over all z outside any fixed root set U of size r<=4. I is a relevant indicator (0 or 1).
- For a pair of root vertices neither high in c and whose edge is not c: P-Q*I, I=1 iff both incident edges to z are c.
- For a root vertex high in c: Q+P-2Q*I, I=1 iff its edge to z is c.
- For a root vertex not high in c: 2Q*I-Q-P, same I.
- For any root vertex with d_c>=m: P-Q*I, same I.
- For an exceptional fixed vertex v0 with d_0(v0)<m: Q*I-P, I=1 iff v0z is 0.
- If |V minus H_0|<=m: Q*I-P, I=1 iff h(z)!=0.

Indeed for a lower count >=m, deleting roots loses at most r, giving sum <=Pn-Qm+Qr<=Qr. For a high lower count >=a+m, sum <=(Q+P)n-2Q(a+m)+2Qr<=Q(2r+1). For a low upper count <=a+m-1, sum <=2Q(a+m-1)-(Q+P)n+(Q+P)r<=D-3Q+2Qr. The last two upper counts give sum <=D+Pr. In particular every listed sum is <=10Q, uniformly in n. Every individual score has absolute value <=2Q. The scores may be weighted by any fixed nonnegative constant depending on the rooted colored pattern and root labels. All summations below are in finite graphs.

## 2. Exceptional-color elimination at P/Q=1/8

Use m=m0, n=n0. For sufficiently large a, 1<=m<=a. Suppose there is an exceptional color, relabel as 0 and fix an exceptional vertex v0. Then h(v0)!=0, and after swapping 1 and 2 we have hv=h(v0) in {1,3}. All vertices have d_1,d_2>=m. Every ordinary vertex x (x!=v0) has label (h(x),r(x)) where r(x)=color(v0,x). Since nonhigh0 ordinary vertices must be 0-adjacent to v0, the only possible labels are the ordered list
```
[(0,0),(0,1),(0,2),(1,0),(2,0),(3,0)].
```
Consider an ordinary pair U={x,y}; its root data are its edge color e and its two labels. Annotate this pair by any of the following scores on an ordinary z outside U:
- Ordinary pair nonedge c with neither endpoint high in c: the common-neighbor score of section 1.
- For each ordinary root vertex and each c, high-lower or low-upper degree score as appropriate; additionally low-lower degree score for c!=0 when the vertex is not high in c.
- For each ordinary root vertex x, eligible pair v0,x and color c (r(x)!=c, hv!=c, h(x)!=c): P-Q*1(color(x,z)=r(z)=c).
- For v0: exceptional upper for c=0, lower for c=1,2, and high-lower or low-upper for c=1,2 as appropriate.
- High-set mass score Q*1(h(z)!=0)-P.

Each is a section 1 inequality, with fixed roots v0,x,y (r=3). Row keys are lexicographic tuples (kind,c,e,label(x),label(y)), the kind strings are defined in the verifier. For a vertex annotation x is the first root, and for pair or global annotations the root vertices are unordered. Canonicalize under permutations of colors preserving 0 and hv, and the allowed root swap. Use the same transformations for full three-ordinary-vertex patterns and arbitrary permutation of their vertices. This is just finite relabeling, no restriction on the coloring. The verifier enumerates every possible labeled triple (27 edge patterns times 216 vertex labels) and all resulting rooted rows.

For hv=1 the certificate has 142 positive weights on 1026 rows, and every one of the 1140 orbit representatives has total score between 18344 and 797754; for hv=3, 77 positive weights on 556 rows, every one of the 580 representatives has score between 42412 and 907174. Total score on a triple is the sum of annotated pair contributions with the remaining vertex as extension.

Summing the scores over all ordinary triples gives at least mu*binom(n-1,3) (mu is the respective positive minimum). Rearranging by ordinary pair U and annotation gives at most C*binom(n-1,2), with C=270Q*max weight: there are at most 27 annotations per pair and each sum <=10Q. For n>3+3C/mu this is impossible. Thus no color is exceptional for all sufficiently large a. No assumption of equal color degrees is made.

## 3. Elimination of every high vertex at P/Q=1/8

At n0 we can now use lower degree >=m in every color. For each rooted triple U, take every eligible pair-common score and for each root vertex and color its high-lower or low-lower score, and additionally its low-upper score if not high in that color.

Encoding: edges in lexicographic order, their colors encoded as little-endian base-3 digits. Vertex labels h encoded in base 4, multiplied by 3^(number of edges). Normalize a marked color c to 0 via cyclic shift. A pair root occupies positions 0,1 (unordered), or a vertex root occupies position 0. Canonical representatives are the minimal integer under vertex permutations preserving the root and color permutations fixing 0. Rows in order: eligible pair-root orbits, then all vertex-root orbits (both high and low) for lower scores, then the same vertex-root order for upper scores (upper score unused when marked root is high). Full four-vertex patterns are quotiented by arbitrary vertex and color permutations. In particular there are 180 pair rows, 476 vertex lower and 476 vertex upper rows; 1585 full-pattern orbits covering all 3^6*4^4 labeled patterns.

The integer checker verifies 287 positive weights and, crucially, **every nonzero row is supported on a root triple containing a high vertex**. For the 15 full patterns with no high vertex the score is zero. For every other orbit (1570) the full score is between 4920 and 27742990. The full score is the sum over all rooted triples inside the pattern of the weighted extension scores.

Let h be the total number of high vertices in an actual bad coloring. If h>0, the sum over all four-sets is at least 4920*h*binom(n-1,3)/4. By regrouping over root triples it is at most C*h*binom(n-1,2), where C=270Q*max weight by the same annotation bound and supported-root condition. Hence n>3+12C/4920 rules out h>0, even when h is 1 (no appeal to a positive asymptotic fraction of high vertices). This proves the claimed exact high-vertex exclusion at n0 for sufficiently large a.

**Restriction extension.** For n>=n0 and the same a, if a bad coloring at n had a high vertex x of color c, any n0-subset containing x gives a bad coloring. Its c-degree drops by at most n-n0 and its high threshold drops by exactly n-n0. Hence x remains high, a contradiction. Thus all bad colorings at all n>=n0 have no high vertices. Then (1) implies every nonedge codegree >=m; if a vertex had degree <m, section 1 would give a nonempty high set. The degree and codegree claims follow.

## 4. Five-vertex certificate at P/Q=2501/20000

Use m=m1, n=n1. Since n1>=n0, any bad coloring has all degrees between m and a+m-1 and satisfies all nonedge common-neighbor inequalities. This time discard flags entirely. Our certificate is a nonnegative integer weighted sum of the following finite-pattern functions. Some are negative squares or products; their total scores over the graph are bounded above by O(n^4), not necessarily <=0 pointwise. We give all error estimates below, to avoid a graphon assumption.

### Linear rows
On a root four-set U use eligible pair-common scores, vertex lower and vertex upper degree scores. Canonical ordering as in section 3 without flags: 81 pair rows, 85 vertex-lower rows, 85 vertex-upper rows. Full five-vertex color patterns have 142 orbits covering all 3^10=59049 labeled patterns. Sum the annotated four-set scores over each of the five choices of extension.

### Rooted product and square rows
Here roots and extensions are **ordered**. For each fixed ordered k-root, k=2 or 3, also choose a permutation of the three colors. Use the root if its tuple of edge colors (lexicographic edge order after the permutation) is the minimal such tuple under color permutations. Thus the permitted types are (0) for k=2 and (000),(001),(010),(011),(012) for k=3. For an extension vertex z its state s is the k-tuple of colors from the roots, encoded big-endian in base 3.

Define residual vectors g(s), in the following order:
1. For each root pair i<j and each c different from its root edge color (in increasing c order), Q*1(s_i=s_j=c)-P.
2. For each root vertex i and color c, alternating Q*1(s_i=c)-P and Q+P-2Q*1(s_i=c).
3. For k=2 only, append the nine vectors Q*1(s=t), t in increasing state order.

These are negatives of the previous linear scores, or nonnegative indicators. Hence each sum G_i=sum_z g_i(s(z)) over allowed extensions is >=-10Q. All |g_i|<=2Q.

For each pattern on five vertices the verifier adds the following functions over every ordered choice of roots and remaining extensions, and every color permutation:
- `rlt2(i,j,k,w)`: for the two-root type 0 and ordered triple of distinct extensions z,y,u, score -w*g_i(s(z))*g_j(s(y))*g_k(s(u)).
- `rlt3(t,i,j,w)` (supported by the checker, no active terms required): for fixed triple-root type t and two distinct extensions z,y, -w*g_i(s(z))*g_j(s(y)).
- `root3(t,w,f)`: for fixed triple-root type t, two distinct extensions z,y, -w*f(s(z))*f(s(y)), f an arbitrary integer vector on the 27 states.
- `root1(0,w,f)`: fix one ordered root x, use two disjoint ordered pairs (y,z),(u,v) of ordinary vertices. The state of (y,z) is (color(x,y),color(x,z),color(y,z)) encoded big-endian in base 3, and similarly for (u,v). Add -w*f(state(y,z))*f(state(u,v)) for an arbitrary integer vector f on the 27 states.
- `local2(i,w,f)`: for fixed two-root type 0, ordered distinct extensions z,y,u, -w*g_i(s(z))*f(s(y))*f(s(u)), f an integer vector on nine states.

The weights w are strictly positive integers. The full five-set score adds these and the linear rows. All ordered choices and color permutations are summed, so the score is invariant under vertex and color relabeling; checking the orbit minima checks all patterns. The decoded certificate contains 120 terms (34 linear, 3 RLT2, 83 square/localizing terms); on the 142 orbits the exact score minimum is **17454982363220**, maximum 30604411001062566.

### Summation and finite collision errors
Let B=2Q, K=10Q and let F=max_s |f(s)| for a particular square vector. For fixed ordered roots and color permutation, allow all nonroot extensions to coincide temporarily (for root1 each individual ordered pair is still internally distinct). Then the sum for rlt2 is -w*G_i*G_j*G_k. If this is positive, one factor is negative of magnitude <=K and the others have magnitude <=nB. Thus for n>=5 it is <=w*K*B^2*n^2. Removing repeated extension triples changes the sum by at most w*3B^3*n^2, since there are at most 3n^2 such ordered triples. For rlt3 the analogous upper bound is w*(KB+B^2)*n. For root3, the unrestricted sum is a nonpositive negative square, and deleting its diagonal costs at most w*F^2*n. For root1, the unrestricted sum over both ordered pairs is also a negative square. At most 4n^3 pair-of-pairs choices have an overlapping vertex, so disjointness costs at most 4wF^2*n^3. For local2, unrestricted sum is -w*G_i*(sum f)^2 <=w*K*F^2*n^2, and deleting repeated triples costs at most 3w*B*F^2*n^2.

Multiply each bound by the number of ordered roots (<=n^k) and at most six color permutations, obtaining O(n^4) for each term. For linear rows, at most 42 annotations per root four-set, so the total <=42*K*max linear weight*binom(n,4). The certificate is finite and fixed, so the full sum is <=C n^4 for an explicit finite constant C (sum the displayed per-term constants times six, plus the linear constant). But by the positive pattern score the full sum is >=mu*binom(n,5), where mu=17454982363220. For n>=8, binom(n,5)>=n^5/3840, a contradiction if n>3840 C/mu. All regrouping is over literal finite subsets; integrality and distinctness are accounted for. Thus R(a)<=n1 for all sufficiently large a. The explicit ratio limit upper is 2+2P/(Q-P)=40000/17499.

## 5. Exact reduction of the remaining limit

For k>=2 define b(k) by maximizing the minimum over nonedges of each color, as in the theorem statement. If a coloring realizes b(k), then every vertex has each color degree >=b(k): either it has a neighbor not of that color and its common-neighbor count with that neighbor proves this, or its degree is k-1. Blow up k vertices into nonempty classes of sizes at least floor(N/k), using its colors between classes and arbitrary internal colors. A pair in distinct classes nonadjacent in c retains at least floor(N/k)*b(k) common c neighbors; a pair inside one class also has that many by the degree bound. Thus b(N)>=floor(N/k)*b(k), and liminf_N b(N)/N>=b(k)/k for every k. Taking the supremum proves beta exists and equals the supremum. The known Clebsch coloring on 16 vertices has b>=2, hence beta>=1/8.

For any fixed rho<beta, choose a k with b(k)/k>rho and blow up to n=2a+ceil(rho(2a+1)/(1-rho))+1. For large a, all required common-neighbor counts are at least m=n-2a-1; hence (1) gives a bad coloring, so liminf R(a)/a>=2/(1-rho). Taking rho up to beta gives the lower inequality (and already implies beta<1 by the finite upper bound). Conversely for rho>beta (necessarily rho>1/8), choose the same n expression; for sufficiently large a, n>=n0. If a bad coloring existed, section 3 would imply b(n)>=m>=rho*n>beta*n, contradicting the definition of beta. Therefore limsup R(a)/a<=2/(1-rho), and letting rho down to beta proves equality. This also establishes the equivalence to the all-finite-template conjecture. The narrow certified interval is not a proof of that conjecture.

## 6. Status and remaining task

The prior upper bound 1000/437 from Agent41 and the earlier Agent48 four-vertex bounds remain valid; the new bound is strictly stronger asymptotically. A41 independently and concurrently obtained high-flag exclusion at m=ceil(2a/7)+2; see high-flag-exclusion-agent41.md. Our distinct certificates remove the extra slack and work at m=ceil((2a+1)/7). The separate high-vertex elimination at exactly 1/8 is structural progress: only the unflagged codegree extremal problem remains. In particular a finite three-coloring with b(k)>k/8 would disprove the conjectured Clebsch optimum and imply a strictly larger balanced limit; an all-k upper bound would solve the exact limit question. The present certificate at 2501/20000 does neither. Numerical optimization was used only to discover weights; the verification and all summation inequalities are exact. No original-solution count change is warranted by this partial theorem.
