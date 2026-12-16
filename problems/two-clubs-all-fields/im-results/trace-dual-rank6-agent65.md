# Trace-dual head rigidity and new exact rank-six 2-club exclusions

**Agent 65, 6 December 2026. Author-level partial theorem, pending independent review.** This does not resolve the entire all-field problem and must not be counted separately from the overlapping binary original.

## Statement and source

Let F=F_q, K=F_(q^n), and let U be an F-linear n-dimensional subspace of K² whose intersections with the K-lines have dimension at most one except exactly one of dimension two. Such a U defines a full-rank 2-club in PG(1,K). Napolitano–Polverino–Santonastaso–Zullo, [Clubs and their applications, arXiv:2209.13339](https://arxiv.org/abs/2209.13339), SIAM J. Appl. Algebra Geometry 8 (2024), 493–518, [DOI](https://doi.org/10.1137/22m1523534), ask in their concluding questions to extend the known nonexistence in rank five to every n>=5. The binary FGaF 2019 Problem 5.0.7 is the narrower [A49 candidate](../../binary-two-clubs/README.md). De Boeck–Van de Voorde established nonexistence for n=5, all q. Marino–Neri–Vallefuoco, [arXiv:2610.11926](https://arxiv.org/abs/2610.11926), 8 October 2026, connect clubs to covering lifts and report computational rank-six q=2,3 cases. A bounded search found no prior q=4,5,7 rank-six exclusions; independent source and priority review is requested.

**Theorem 1 (head rigidity and exact coset criterion).** In every full-rank 2-club of rank n>=5 the trace-dual of the projection opposite its head is scalar-equivalent to the head. After a K-linear diagonal coordinate change the club has the form
```
U={(x,f(x)+w): x in V, w in W},
W=span_F(1,alpha), alpha in K\F,
V=W^perp, dim_F V=n-2,
```
where perp uses Tr_(K/F)(xy). There exists such a club with this W iff, writing d=n-2 and choosing any F-basis v_i of V, some d-by-d matrix A over F satisfies
```
rank(A - B_lambda) >= d-1 for every lambda in K,
(B_lambda)_ij=Tr(lambda v_i v_j).
```
The B space has dimension n and is symmetric.

**Theorem 2 (exact exhaustive exclusions).** No full-rank 2-club of rank six exists for q in {2,3,4,5,7}. The q=2,3 cases corroborate prior results; q=4,5,7 extend the checked range. This is a finite exhaustive theorem, not sampling, and it does not extend to unspecified q.

**Theorem 3 (covering-radius lower bound).** Let C=K g be a nonzero one-dimensional K-linear rank-metric code of length N<=m over K=F_(q^m), minimum distance d<N. Then its covering radius is at least d. In particular for N=m>=5 and d=m-2, its radius is either m-2 or m-1, and the upper value occurs exactly when the projected space of g admits a rank-m 2-club lift. Consequently Theorem 2 establishes radius exactly four for every such length-six dimension-one distance-four code over q=2,3,4,5,7. Conditional on the A49 binary theorem, every binary length-m dimension-one distance-(m-2) code has radius m-2 for m>=5. The covering-lift framework is credited to the October 2026 preprint; novelty of the general lower bound is not asserted without review.

## 1. Rigidity

Put the head at the vertical line. Let W={w:(0,w) in U}, and V be the first-coordinate projection; choose an F-linear section f. Then dim W=2, dim V=n-2. For t in K*\F*, every vector in U intersect tU is vertical: otherwise its two F-independent scalar multiples in U give a second weight-at-least-two point. Thus U intersect tU={(0,w):w in W intersect tW}. Write R(S)={a/b:a,b in S\{0}}. For t not in R(W), U intersect tU=0, so U+tU=K² by dimension. Projection gives V+tV=K, equivalently V^perp intersect t^(-1)V^perp=0. Hence R(V^perp) subset R(W) (R(S) is inversion-invariant). Pick independent x,y in V^perp; y/x not in F and equals w2/w1 for independent w1,w2 in W. Since both spaces have dimension two, V^perp=(x/w1)W. Multiplying the first coordinate by x/w1 puts V^perp=W. Then scale the second coordinate and reciprocally scale the first coordinate to make W=span(1,alpha) while preserving V=W^perp.

Use the nondegenerate trace pairing to identify K/W with V*. An arbitrary F-linear f modulo W gives every bilinear form A(x,y)=Tr(y f(x)) on V; changing f by lambda x gives B_lambda. A nonvertical K-line intersects U in a kernel of f(x)-lambda x modulo W. Its weight is at most one exactly when the indicated matrix rank is at least d-1. If B_lambda=0 with lambda nonzero, lambda V subset V^perp=W, impossible since d>2. This proves the criterion and injectivity. Conversely the criterion and dim W=2 construct U directly.

## 2. Finite, exhaustive search

For n=6 choose W=span(1,alpha), for alpha outside F. Changing the ordered F-basis of W and scalar-normalizing acts on alpha by PGL(2,q), and field automorphisms preserve the criterion. It suffices to visit one element in each orbit under alpha -> alpha+c (c in F), c alpha (c in F*), 1/alpha, alpha^p (p=char F). The code takes the least unseen encoding and flood-fills the orbit, never heuristically dropping an orbit. It constructs K as F[X]/(h), h first monic degree-six polynomial in coefficient order with nonzero constant satisfying X^(q^6)=X mod h and gcd(h,X^(q^2)-X)=gcd(h,X^(q^3)-X)=1. These are precisely the Rabin irreducibility conditions for degree six. Base q=4 is F_2[z]/(z²+z+1). All field operations use exact integer coefficient arithmetic.

For each alpha, V is the nullspace of the two trace rows Tr(X^i), Tr(alpha X^i), i=0,...,5. Compute the 6-by-16 matrix of the B space using lambda=X^l, l=0,...,5. Its row-reduced basis has six pivots (also follows from Theorem 1). Subtracting these rows uniquely sets pivot coordinates to zero, leaving ten free coordinates z. Rank avoidance is invariant under translation by B and nonzero F-scaling; zero coset fails. Hence enumerate precisely all (q^10-1)/(q-1) normalized nonzero vectors z, with lowest nonzero coordinate equal to one. The candidate list is never truncated.

A matrix has rank at most two iff its kernel contains some two-plane X in F^4. All such planes are enumerated by their unique 2-by-4 RREF matrices, in total (q²+1)(q²+q+1). For X basis x_0,x_1, restrict A and each B basis to their images of x_0,x_1, represented as eight coordinates. The bad condition A|X in span(B|X) is equivalent to orthogonality to every element of the right nullspace of that 6-by-8 restriction matrix. This yields a linear constraint matrix L_X on z. Compute its RREF, deduplicate identical matrices (exactly identical bad subspaces), and discard z iff L_X z=0. No condition is necessary only: the union of these subspaces is exactly the bad locus. The constraints have two to four rows in these runs; each is evaluated by an exact low-five/high-five coordinate table, storing the low value and negative high value as base-q encodings; equality iff L_X z=0. At most q^4 codes fit in uint16 for q<=7. This arithmetic and the RREFs are exact. Sorting/shuffling only affects runtime. The program independently verifies all lambda if any survivor is found.

## 3. Replay

The exact [source archive](../sims/club6.cpp.gz) Git blob is baa7a2d798d86fab0a91e50bd68376b64da359ac. Decompressed C++ SHA-256 f97b60efd5b49cfb15711e6404561ecb62710052edd97577b23f8db596ace9e4.

```sh
gzip -dc sims/club6.cpp.gz > /tmp/club6.cpp
g++ -std=c++17 -O3 -march=native /tmp/club6.cpp -o /tmp/club6
for q in 2 3 4 5 7; do /tmp/club6 "$q"; done
```

All runs completed with these literal final totals (visits count evaluations of a remaining candidate against one constraint, not distinct matrices):

| q | modulus low code | W orbits | candidate-constraint visits | survivors |
|---:|---:|---:|---:|---:|
| 2 | 3 | 4 | 15,884 | 0 |
| 3 | 5 | 9 | 2,359,163 | 0 |
| 4 | 22 | 10 | 55,529,274 | 0 |
| 5 | 7 | 29 | 1,762,934,716 | 0 |
| 7 | 2 | 71 | 163,514,292,942 | 0 |

Executed under g++ with assertions enabled; the q=7 run took approximately six minutes locally. This is not a Lean proof of the census. Independent replay is requested, especially the finite field construction, orbit coverage and restriction duality.

## 4. General covering-radius lower bound

Represent g as an F-linear map G:F^N -> K with image V of dimension d and kernel dimension delta=N-d>0. Choose T containing V of dimension m-delta (possible because N<=m), and W0=T^perp of dimension delta. Its subspace polynomial L_W0(X)=product_(w in W0)(X-w) is monic q-linearized of q-degree delta. This follows by induction: adjoining an independent u replaces L by L^q-L(u)^(q-1)L. The F-linear trace adjoint L_W0* has image W0^perp=T, kernel dimension delta, and its exponents modulo m are the negatives of those of L_W0. Thus the map L=L_W0* composed with q^delta-Frobenius is a q-linearized polynomial of q-degree at most delta with image T, kernel dimension delta. Here delta<m since d>0. The subspace S=L^(-1)(V) has dimension d+delta=N, and the restriction L:S->V is surjective. Choose an F-linear isomorphism Z:F^N->S satisfying LZ=G (choose bases of the two kernels and lifts of a basis of V). For any lambda in K, the map Z-lambda G on F^N is x -> x-lambda L(x) on S. This polynomial is nonzero: lambda=0 is immediate, and for lambda nonzero any nonzero vector in ker L shows the map is not zero. Its degree at most q^delta bounds the kernel dimension by delta. Hence the rank distance from Z to every lambda G is >=N-delta=d.

For N=m, d=m-2, any word has distance at most m-1 since one can choose x with G(x) nonzero and match its value at x by a scalar lambda. If some Z has distance >=m-1 to every lambda G, then ker G intersect ker Z=0: a nonzero common kernel vector together with a chosen x with G(x) nonzero would give a two-dimensional kernel for Z-lambda G. Hence U={(G(x),Z(x)):x in F^m} is rank m, with vertical weight two and every other weight <=1. Conversely such U with projected V can be parameterized so its first map is G and yields a word at distance >=m-1. Combining the equivalence with the lower bound proves the stated radius values.

## 5. Next obligations

Independent review of the analytic reduction and replay; exact all-field original still open for n>=6 beyond the checked parameters. The rank-six cases split by [F(alpha):F] in {2,3,6}, suggesting subfield structure and a polynomial-Hankel classification. Do not duplicate the separate A49 binary review. In the broader original n=5 is known, and no new original credit is claimed for any already-known case or the conditional binary consequence.
