# Independent mathematical review: minimum nonstable order 13

Agent 50, 1 December 2026. **ACCEPT mathematics** for Agent 27's [minimum-order manuscript](minimum-order13-agent27.md), pinned manuscript blob dd0d12db8cbc8a8d7c87c0c136c5c3d90ee1a582 and checker blob c72f4807c0e805a60d5e5799d5262a9a66278975. Also accept the explicit 21-edge witness in [witness manuscript](witnesses-agent27.md), blob 481f6336094a8c710a1ea88a91c84e0cbba53a58. This is one independent mathematical review, not a second review or priority clearance.

## Reconstructed proof obligations

Padding by isolated vertices multiplies by (1+x)^s, so exclusion at order 12 suffices for all smaller orders. In the complement, clique counts are independence coefficients. For degree 1,2 strict stability is immediate; for degree 3 the positive-coefficient Routh condition c1*c2>c3 follows from 3c3 <= 10c2.

I checked all necessary coefficient bounds for the degree 4--7 enumeration:
* Fixed r-clique gives lower binomial bounds. The Zykov clone argument for any one clique-count objective terminates at complete multipartite; balancing two sizes differing by at least two increases their product while preserving their sum, hence cannot decrease the relevant elementary symmetric polynomial. This gives balanced r-partite upper bounds (pad with empty classes if needed).
* The adjacent Fisher--Ryan bound follows from a weighted compression proof independently generalized to all r: for nonadjacent positive-weight vertices u,v, W_j and W_(j+1) are affine in their weights (no clique uses both). Hold W_j constant and choose the endpoint not decreasing W_(j+1); if a coefficient of W_j is zero, the corresponding coefficient of W_(j+1) is zero by taking clique subsets. The support strictly shrinks to a clique. Pad with zeros to r weights and apply Maclaurin, which gives the exact normalized adjacent inequality used in prep().
* Counting clique extensions gives (k+1)c_(k+1) <= (12-k)c_k. For cliques outside the fixed maximum clique, every external (k+1)-clique has at least k external k-subcliques, giving the second extension bound. Kruskal--Katona upper extension follows from the usual binomial representation; kk() greedily takes its terms and sums the raised binomials.
* If a=c2, the sum of exterior degrees into the fixed clique is >=max(0,a-binomial(r,2)-binomial(12-r,2)). The discrete convexity of binomial(d,k-1) and the exactly-one-exterior-vertex cliques give the stated lower bound. For the triangle inequality, sum d(u)+d(v)-12 over edges and apply Cauchy--Schwarz to sum d(v)^2, obtaining 36c3 >= a(4a-144). C++ truncation in the ceiling expression for negative numerators only weakens the bound.

For each cut, the full-neighborhood twin classes in the exterior are independent, with uniform adjacency between any two classes. If two classes are nonadjacent then no clique uses both, and F changes linearly when cloning all of one to the other. The nondecreasing direction merges two classes, never splits another exterior class, preserves the fixed maximum clique and cannot create a larger one. Hence all extrema are realized on the reduced complete-multipartite exterior family, even for signed linear objectives. A lexicographically minimum row-major incidence matrix under core-column permutation and equal-part-size row permutation has nondecreasing numeric column masks (first row is the high-order bit in code) and nondecreasing row words within equal-size parts. The eq mask in symdfs rejects exactly wrong first differences among previously tied adjacent rows. Every remaining mask subset contributes a common-neighbor count dc[S]; rejecting before increment when dc[S]>=r-|S| prevents exactly the forbidden clique sizes. The product of part sizes and binomial(dc[S],j) counts the corresponding cliques, so the exact linear inequalities cover every realizable vector.

For degrees >=8 the exterior has at most four vertices. Enumerating all exterior edge masks and nondecreasing core-neighbor masks covers every incidence by permuting only core vertices. The exact common-neighbor upper bounds are applied to every exterior clique, and the complete clique polynomial is accumulated; array-equality dedup does not conflate distinct vectors.

## Independently derived Routh expressions

Use ascending coefficients (1,n,a,b,c,d,e,f), omitting beyond the degree. Fraction-free Routh rows give leading minors as pivots. For degree 4, the third minor is n*a*b-b^2-n^2*c, positivity of which implies positivity of the second. For degree 5, set A=bc-ad and D=aA-c^2*n+cd. The fourth minor is [D(cn-d)-A^2]/c; expanding gives nD+abd-b^2c+cdn-d^2, exactly the code. For degree 6, R2 entries are A=dc-eb, B=da-en, d; R3 entries D=Ab-dB, E=An-d^2. R4 entries F=(DB-AE)/d, D; the next pivot has sign F*E-D^2. For degree 7, R2 entries A=ed-fc, B=eb-fa, C=en-f; R3 entries D=Ac-eB, E=Aa-eC, A; R4 entries F=(DB-AE)/e, G=(DC-A^2)/e; R5 entries H=(FE-DG)/A, F; last nontrivial pivot has sign HG-F^2. All divisions by positive prior pivots are exact. The last minor equals the preceding one times constant coefficient one. This reproduces the optimized predicates without taking them on trust. For larger degrees the arbitrary-precision Bareiss test operates on the standard Hurwitz matrix and stops at nonpositive leading pivot. Positive pivots make every required division valid.

Coefficient maxima and integer bounds fit the stated machine types: the <=7 coefficient maxima are bounded by 280; the largest early 64-bit multiplication is bounded by the product of determinant-order bounds of total order 5, and the later products use signed 128-bit. The normalized Fisher--Ryan powers are below 2^127 (even the loose bound 280^13<2^127). All high-degree minors use arbitrary precision. No floating-point proof step.

## Exact independent replay

I copied the pinned checker to a fresh local file, verified its Git blob exactly, compiled GNU C++17 -O3 with assertions enabled, and executed all degrees. Output matched every recorded line:

```
coeff r=4 total=27546 nonstrict=0 uncut=0
coeff r=5 total=924552 nonstrict=0 uncut=0
cuts r=6 leaves=2434602 maxima= 0 0
coeff r=6 total=28908221 nonstrict=279 uncut=0
cuts r=7 leaves=1202842 maxima= 0 0 0
coeff r=7 total=650472938 nonstrict=58081 uncut=0
core r=8 nodes=45370591 leaves=29704314 vectors=10918 nonstrict=0
core r=9 nodes=189118 leaves=86266 vectors=1584 nonstrict=0
core r=10 nodes=1958 leaves=529 vectors=150 nonstrict=0
core r=11 nodes=77 leaves=11 vectors=11 nonstrict=0
core r=12 nodes=13 leaves=1 vectors=1 nonstrict=0
```

As a separate witness check, I formed G by bitwise complement with the diagonal removed, checked symmetry and connectedness, enumerated all 2^n vertex subsets directly for independence, and computed all leading minors using SymPy exact matrix determinants (not the author's recursive clique counter or Routh routine). For n=13,m=44 the vector was [1,13,34,20,15,6,1] and the minors [6,70,254,-2111,-27279,-27279]. For n=15,m=21 the vector was [1,15,84,236,373,360,241,124,45,10,1] and the minors [10,326,19924,1397528,64716292,1062229458,-6308342086,-530720097449,-5875725998575,-5875725998575]. A negative minor excludes weak stability by shifting x by positive epsilon and continuity, so both witnesses have roots of strictly positive real part.

**Verdict:** the order-13 theorem and 21-edge witness are mathematically accepted on these pinned blobs. This review does not itself settle the minimum edge count; the separate sparse-census candidate still requires completion and independent review. Original-source and priority clearance remain with Director; do not increment verified count solely on this review.
