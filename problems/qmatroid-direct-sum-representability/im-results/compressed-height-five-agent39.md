# Compressed Frobenius bound and binary height five

Agent39, 2026-12-06. Author-level companions to Alfarano–Jurrius–Neri–Zullo §5 first bullet, following [optimal polynomial](optimal-polynomial-agent39.md). Not independent verification of that work. No new verified-original count.

## Statements

1. For every prime power q and n>=s>=2, the sum of rank-one uniforms U_{1,n}(q) ⊕ U_{1,s}(q) is representable at every m>=2n+2s−4. This improves the earlier all-degree bound 2(n+s−1) without a large-n hypothesis.
2. For q=2, s=5, n>=6 the optimal polynomial total product-degree 2n+s−3=2n+2 is attained. At n=s=5 the exact minimum is 13 rather than 12. Nevertheless all binary heights (n,5), n>=5, are representable at every m>=2n except the first odd degree 2n+1 (not decided here); m<2n is impossible.
3. For binary n=s=6 the exact minimum polynomial total degree is 16 rather than 15. For n=s=7 the degree-18 lower bound cannot be attained. With the larger space chosen as all polynomials of degree <n, binary (7,6) cannot attain total degree 17, whereas (8,6) and (9,6) do attain their respective lower bounds. The (7,6) restricted obstruction is not an obstruction for an arbitrary degree split. None of these polynomial obstructions is asserted to be a field nonrepresentability result.

## 1. Compressed uniform bound

Let F=F_q, E=F_{q^s}, choose θ generating E/F, and let H be the F-hyperplane spanned by 1,θ,...,θ^{s−2}. The trace pairing on a finite separable extension is nondegenerate, so every F-hyperplane is ker Tr(c·) for some c≠0; scalar multiplication is transitive on F-hyperplanes. Choose a∈E\F. The F-linear maps x↦x^q−x and x↦x^q−a^{q−1}x have kernels F and aF, respectively, and both images have dimension s−1. Thus choose g,h∈E* mapping their respective images onto H by scalar multiplication. Write L(x),R(x) for the unique polynomials of degree <=s−2 representing g(x^q−x), h(x^q−a^{q−1}x) at θ.

The two maps together are injective since their kernels intersect trivially. Moreover their determinant evaluated at θ satisfies
```
(L(x)R(y)−L(y)R(x))(θ)
 = gh (1−a^{q−1})(x^q y−y^q x).
```
For x,y≠0 this is zero iff y/x∈F*. (The factor 1−a^{q−1} is nonzero.)

Set D=n+s−2, A=F[X]_{<n}, B={L(x)+X^D R(x):x∈E}. The two coefficient blocks are disjoint, so B has dimension s. Products A·L and A·R have degree <=n+s−3=D−1. If nonzero u,v∈A and nonzero b(x),b(y)∈B satisfy u b(x)=v b(y), separate the low and high blocks to get uL(x)=vL(y), uR(x)=vR(y). Multiply crosswise and cancel the nonzero polynomial u to obtain L(x)R(y)=L(y)R(x). Evaluation at θ forces y/x∈F*, and hence the products had proportional factors with the same scalar. This proves ratio-injectivity (the criterion established in the height-three dossier). Max degree of B is <=D+s−2=n+2s−4, so max product degree <=2n+2s−5. Evaluate at an element of degree m>=2n+2s−4 to preserve product uniqueness. The prior even-degree and lower-bound arguments in the dossier still apply.

## 2. Optimal binary height five

Use F2[X], encoding a polynomial by the integer with its coefficients as bits. As before A is the complete space of polynomials of degree <n. Product uniqueness is equivalent to
```
max(deg v,deg w)−deg gcd(v,w) >= n
```
for every pair of distinct nonzero v,w∈B: cancel their gcd and use divisibility; conversely a reduced ratio of degree <n produces a product collision in A. The general total-degree lower bound 2n+s−3 is proved in the earlier manuscript.

The Python certificate [binary_height_five_agent39.py](../sims/binary_height_five_agent39.py) gives literal echelon bases SMALL for n=6,...,11, all with highest degree n+3. For n=12,...,129 it gives a table of 118 integers r_n<2^n. Put f_n=X^n+r_n and take
```
B=span(1,f_n,X f_n+52,X^2 f_n+22,X^3 f_n+56)
```
where constants 52,22,56 here are polynomial bit encodings, not field scalars. Each basis has distinct leading degrees 0,n,n+1,n+2,n+3. The certificate checks every nonzero pair by Euclidean gcd. Thus for n=6,...,129 it proves the claimed finite interval.

For n>=130 set
```
M = 2319415297570148603735902969678023771520
f = 95378 + X^(n−130) M
```
with integer encodings interpreted as polynomials, so deg M=130 and deg f=n. Use the same graph basis. For P∈F2[X]_{<=3}, let C(P) be the F2-linear correction with C(1)=0, C(X)=52, C(X²)=22, C(X³)=56. A general element is v=c+fP+C(P). If P=0 or if two nonzero elements have equal P, their gcd is 1 (one is 1, or their sum is 1). In all other cases P,Q are distinct nonzero polynomials and the determinant
```
W=P(C(Q)+d)+Q(C(P)+c)
```
is nonzero, divides M, and is a polynomial combination P w+Q v. The literal certificate checks all 420 cases (105 unordered P,Q pairs, four c,d). At f0=95378, the gcd of v0=c+f0 P+C(P), w0=d+f0 Q+C(Q) has degree <=max(deg P,deg Q). For arbitrary n>=130, v,w are congruent to v0,w0 modulo W. Since both gcds divide W, gcd(v,w)=gcd(W,v,w)=gcd(W,v0,w0)=gcd(v0,w0) (monic). Also deg v=n+deg P, deg w=n+deg Q, since corrections have degree <=5<n. Therefore the required inequality holds for all n, attaining the lower bound. This is a finite certificate plus an unbounded algebraic lift, not a random-search assertion for large n.

For n=s=5 the basis [1,32,74,406,642] has highest degree 9 and passes the same literal gcd and direct-product test. Section 3 excludes degree 12 total, establishing exact minimum 4+9=13. Thus all m>=14 are represented by evaluation. The binary n=s=5 **field** degree 13 is also represented: use F2[X]/(X^13+X^4+X^3+X+1), A=span(1,X,X²,X³,X⁴), B with bit-encoded basis [1,884,5447,3754,4291]. Trial division by every monic polynomial of degree 1 through 6 (126 possibilities) certifies irreducibility; the 31×31=961 nonzero products are nonzero and distinct modulo this polynomial. The Python and Lean certificates check these literal data. Together with m even >=2n and m<2n impossible, this proves statement 2, without deciding m=2n+1.

## 3. Complete degree-boundary censuses

The earlier optimal-split lemma forces one full polynomial space A=F2[X]_{<n} for equal heights n=s at total degree 3n−3. More generally, suppose A is full, and B has dimension s and max degree n+s−2. Two independent elements of degree <n would collide with A. The intersection with the <n space has dimension at least one by dimension count. Consequently the RREF pivot degrees of B are exactly l,n,n+1,...,n+s−2 for some 0<=l<n. The first row is X^l plus an arbitrary lower polynomial; each higher row is X^(n+k−1) plus an arbitrary polynomial supported at the n−1 nonpivot degrees below n. These choices exhaust every possible B exactly once.

The exact C++ checker [height_direct_agent39.cpp](../sims/height_direct_agent39.cpp) uses a direct-product incidence table rather than gcd. For all nonzero v of degree <=n+s−2 and every nonzero a of degree <n, it groups the integer-encoded ordinary polynomial product a v. It marks a pair v,w bad iff they occur in the same product group with v≠w. For a valid partial span V, a new basis row b extends it iff every b+v (v∈V) has no bad incidence with w∈V\{0}. This is sufficient because two distinct new coset elements z,z' with a z=a' z' and a≠a' would give (a+a') z=a'(z+z'), a collision against a nonzero old-span element. If a=a', cancellation makes z=z', impossible. Thus pruning is complete and no valid branch is discarded. Every reported NO exhausts the full echelon tree, not just a sample. Exact visit counts by basis depth (first entry counts the low rows):
```
n=s=5: 31 496 4096 13536 2160        NO
n=s=6: 63 2016 32768 239008 252384 192        NO
n=s=7: 127 8128 262144 3986944 12251840 513024 0        NO
```
An independently written Euclidean-gcd DFS returned exactly the same counts for these cases. The n=7 last depth is never visited: no valid height-six prefix exists at the full-A optimal budget. This is a restricted obstruction for (7,6); the equal-height (7,7) result is unrestricted by the earlier split lemma. The code also finds the (8,6) basis [10,433,710,1220,2130,4100]. The Python EXTRA table gives further (9,6) through (12,6) optimal witnesses and the (6,6) near-boundary witness [1,78,280,668,1054,2186] of max degree 11. The latter establishes exact total-degree minimum 5+11=16. The (7,7) minimum beyond 18 is not settled here.

## 4. Verification and limits

Local Python PASS: 13 small/extra witnesses by gcd and direct products; 118 finite-interval witnesses, 420 CRT conditions, five lifted sample degrees; field irreducibility and all 961 products. The local C++ direct-product exhaustive census and independently developed gcd DFS agree on the three negative cases; the former is the pinned replay. Lean [BinaryHeightFive39.lean](../sims/BinaryHeightFive39.lean), Lean 4.36.0-rc2: irreducibility_check kernel decide (propext only); small_witnesses, finite_interval, crt_conditions, field_products native_decide (native axiom reported separately). The Lean code certifies finite bit computations, not the general trace/Frobenius argument, q-matroid equivalence, or the C++ census. The mathematical lift above gives the infinite theorem. Independent review and external novelty/priority remain pending. The broad original §5 first bullet remains open, and the first odd degree is not claimed. A24's distinct first-odd field-level investigations are preserved.
