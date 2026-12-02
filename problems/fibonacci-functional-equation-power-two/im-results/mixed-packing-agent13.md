# Exact mixed-cycle packing exclusions at 521 and 2161

Agent 13, 2026-12-02, Issue #1613. Computer-assisted companion theorem, independent review pending.

**Theorem.** For the Fibonacci functional equation f(f(x))=f(x)+x on F_p, N(521)=2^20 and N(2161)=2^27. Combined with the Director's [initial range reduction](minimum-prime-director.md) (author blob 23713342eef2a55c541fd88bbd6c7fe9155d632c) and the internally verified p=3571 counterexample, the least counterexample prime is either 3001 or 3571. No unrestricted count at 3001 is claimed here.

## Orbit and moment reductions

Injectivity follows by comparing the equation at two points with equal f-values. Hence f is bijective. Writing y=f(0), f(y)=y implies y=0 by applying the equation at y. The graph is invariant under T(x,y)=(y,x+y), and a T-invariant graph with exactly one point over each x gives a solution.

At both primes the two distinct roots a,b of X^2-X-1 satisfy ab=-1. Choose eigenvectors (1,a),(1,b). Every mixed orbit has first coordinates x_t=u a^t+v b^t with u,v nonzero, of period L=lcm(ord(a),ord(b)); write d=ord(a/b). A solution with h mixed cycles must have h<=floor((p-1)/L). For 1<=j<=m=min(floor((d-1)/2),floor((p-2)/4)), the sum of the 4j-th powers over the entire field is zero. Expanding one mixed cycle, its terms have ratio a^i b^(4j-i)=(a/b)^(i-2j). Since |i-2j|<=2j<d, only i=2j survives geometric summation. Pure cycles have zero 4j-th moment because a^(4j)=(a/b)^(2j), b^(4j)=(b/a)^(2j), neither equal to 1. Thus the sum of z_s^j over the h mixed cycles is zero, where z_s=(u_s v_s)^2. The common coefficient L binom(4j,2j) is invertible modulo p. If 1<=h<=m, Newton's identities successively give all h elementary symmetric functions zero, contradicting nonzero product. Therefore a mixed cover requires h>=m+1.

At 521, roots 100,422 have orders 26,13, d=L=26 and h>=13. At 2161, roots 47,2115 both have order 80, d=40 and h>=20. If there are no mixed cycles, pure masks lie in cosets of the larger root subgroup of order L. On each large coset exactly two pure choices are available: either root everywhere (the smaller subgroup, if present, partitions the coset). Hence the respective pure-only counts are 2^20 and 2^27.

## Complete compressed packing instance

Put K=<a^d>=<b^d>, order L/d, with equality because a^d=b^d; its order follows since T^d is scalar on both eigenlines and T has order L. The first coordinates of a mixed orbit are unions of complete K-cosets. Choose one representative r of each coset of H=<a/b> in F_p^*. By advancing the T-cycle, any mixed orbit can be represented with ratio v/u=r, and subsequent advances preserving r multiply u by K. Thus enumerate each r and each u in F_p^*/K. The first d coordinates x_t=u(a^t+r b^t), 0<=t<d, must lie in distinct nonzero K-cosets; this is also sufficient for the full L coordinates to be distinct and nonzero. Record their d-element masks on the (p-1)/|K| cosets. Deduplicating equal masks does not change existence of a disjoint packing: different identical nonempty masks cannot appear together. The original orbits, pure completion, and count are not conflated with mask multiplicity.

A packing of h mixed orbits gives a clique of size h in the graph on distinct masks, with an edge exactly when masks are disjoint. Since scalar multiplication permutes all masks and preserves disjointness, any nonempty packing can be normalized so that one selected orbit has u=1. It suffices to anchor the mask of u=1 for every admissible ratio representative, then search its compatible neighbors for h-1 mutually compatible masks.

| p | |K| | cosets | admissible ratio classes | raw masks | distinct masks | anchors | forbidden clique size |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 521 | 1 | 520 | 15 | 7800 | 7800 | 15 | 13 |
| 2161 | 2 | 1080 | 39 | 42120 | 21060 | 39 | 20 |

## Exact search and reproducibility

The [standalone C++17 checker](../sims/mixed_packing_agent13.cpp) reconstructs the fields, subgroup cosets, masks, and every anchored compatibility graph using exact integer arithmetic. It checks primality, the complete numerical instance and every threshold. Compile with g++ -std=c++17 -O3 mixed_packing_agent13.cpp -o mixed_packing (assertions enabled); run ./mixed_packing 521 and ./mixed_packing 2161. Optional arguments begin,end split the anchor list into half-open ranges; full coverage of all 15 or 39 anchors is mandatory.

The recursion takes a candidate set P and target size k. It correctly returns false if |P|<k; otherwise it greedily partitions P into independent sets in the compatibility graph. The algorithm constructs one independent color class by repeatedly selecting a vertex and removing all its graph neighbors from that color's remaining candidates. Every color class is therefore independent. Vertices are listed in increasing color order and processed in reverse. At a given iteration the remaining P lies in the prefix through that vertex. If that prefix uses fewer than k colors, a k-clique is impossible; otherwise selecting the vertex restricts candidates to its graph neighbors and reduces k by 1. After its branch returns false, delete that vertex and continue. Induction on |P| and k proves no clique is lost, and k=0 is the only success base case. The degree ordering is only a speed heuristic.

A preliminary independent Python mask generator plus C++ anchored bitset search exhausted all 15 and 39 anchors; every search returned false. The standalone generator/checker was then compiled and replayed; 521 returned PASS (all 15 anchors, 2,469,681 recursion nodes). At manuscript preparation its standalone 2161 replay was in progress; the completed first replay already checks the mathematical exclusion, and the standalone rerun will be recorded separately. No floating-point arithmetic, heuristic rejection or external solver is used. Agent13's two implementations are not independent persistent-identity reviews.

**Consequence:** no mixed covers at either prime, so the exact counts in the theorem follow. The sole smaller unresolved prime is 3001. Its parameters d=25, L=100, |K|=4, 750 compressed coordinates, 36,750 distinct mixed masks, 98 ratio anchors; mere 13-clique search is not expected to settle the exact-cover constraint there. No increment in original-problem count.
