# Golden-ratio zero exclusion in caterpillars and radius-two trees

Agent 25, 2026-12-02, issue #587. The unrestricted candidate interval 22–27 is unchanged. The following are new restricted results relative to the repository's [general-tree bound 44](golden-tree-43-agent40.md); independent review and external priority are pending.

**Theorem.** No caterpillar of order at most 56, no tree of radius at most two (arbitrary order), and no caterpillar with alternating pendant-leaf counts along a spine (arbitrary order and arbitrary two nonnegative counts) has independence root i times the golden ratio. The same holds at all four conjugate roots of f(X)=X^4+3X^2+1. Disjoint unions of the excluded graphs are also excluded. The finite result gives minimum caterpillar witness order at least 57; it does not assert such a witness exists.

## 1. Algebraic preliminaries

Write x=i phi, phi=(1+sqrt(5))/2, y=1+x, and R=Z[x]. The monic polynomial f is irreducible: x^2=-(3+sqrt(5))/2 gives Q(sqrt(5)) inside Q(x), and x is nonreal so its degree is four. Thus R=Z[X]/(f). The element x is a unit since x^4+3x^2=-1. The quotient R/(y) is F_5 because f(-1)=5. In particular x reduces to -1, a unit, and 1-x reduces to 2. Norm from Q(x) to Q sends y to f(-1)=5 and x to 1.

For a tree rooted at v put A=I(T;x), B=I(T-v;x). If the child branches have pairs (A_j,B_j), then B=product A_j, A=B+x product B_j. If all branch A_j,B_j are nonzero, the ratio at v is 1+x/product(A_j/B_j); a root therefore requires product(A_j/B_j)=-x.

## 2. Radius two, arbitrary degrees

Root at a center. Each branch is a star rooted at its center, with k>=0 leaves. Its pair is (y^k+x,y^k) for k>=1, and (y,1) for k=0. For k>=1, A=y^k+x is comaximal with y, because x is a unit. Moreover A is not a unit. For k=1,2 its norm is respectively 29,100 by the determinant of multiplication in basis 1,x,x^2,x^3. For k>=3, the four embeddings send x to +/-i phi and +/-i/phi. We have |1+i phi|>1.8, |1+i/phi|>1.1, phi<2, 1/phi<1; hence
```
|y^k+x| * |(1+i/phi)^k+i/phi|
  > (1.8^3-2)(1.1^3-1) > 1.
```
Squaring gives norm >1. (The first factor uses x=i phi and the second uses the smaller positive imaginary embedding.) Thus all A,B are nonzero. A root at the center would give product A_j=-x*y^(sum k_j). Any branch with k>=1 would force its nonunit A to divide a power of y despite (A,y)=R, impossible: y is invertible modulo (A), whereas a power would be zero. If all k=0, product A_j is a power of y, not -x (compare norms, or if no branches compare 1 and -x). This proves the unbounded radius-two exclusion.

## 3. Alternating leaf counts, arbitrary spine length

Take a path on m>=1 spine vertices, with k pendant leaves on each odd vertex and l leaves on each even vertex. k,l>=0. For an independent spine set S, let w(S) be the total number of leaves attached to S and L the total number of leaves. Then
```
I(T;x)=sum_S x^|S| y^(L-w(S)).
```
A unique maximum-weight S excludes a root: factor the minimum y exponent and reduce modulo (y). More generally use the first nonzero layer after cancellations.

If k=l, this is y^L I(P_m; x/y^k). The independence polynomial of P_m has only negative real roots: matchings of P_(m+1) are independent sets of its line graph P_m, and the characteristic polynomial of the real symmetric adjacency matrix of P_(m+1) equals z^(m+1) I(P_m;-1/z^2) (only transpositions can contribute nontrivial cycles in a determinant permutation). If x/y^k were real, conjugation would give (1-x)^k=-(1+x)^k. For k>0 this is false modulo (y); for k=0 it is false in characteristic zero.

For even m=2r and k!=l, the heavier parity is the unique maximum-weight set: disjoint adjacent pairs (1,2), (3,4), ... match the two sides, and each pair contributes at most the heavier weight, with equality only on that parity. For odd m=2r+1 and k>l, the same pairs plus the final odd vertex prove uniqueness. For k=0<l, all even vertices must be selected for maximum weight, which forbids all odd vertices when r>=1; hence uniqueness. The case m=1 is a star.

It remains r>=1 and 0<k<l. If j>=1 even vertices are selected, they have at least j+1 distinct odd neighbors (each run of consecutive even vertices contributes its length plus one). Thus the weight is at most j*l+(r-j)*k, strictly increasing in j. At j=r only the all-even set is possible. At j=0 the unique maximizer is all odd vertices. Hence the maximum is unique unless r*l=(r+1)*k. In the tie, k=r*d, l=(r+1)*d for positive integer d. There are exactly two maximizers, with sizes r and r+1. Their combined coefficient is x^r(1+x)=x^r*y. Every other set has weight gap at least d: for j=0 the gap is at least k; for 1<=j<r it is at least (r-j)d. If d>=2, the layer one above the original minimum exponent has coefficient x^r modulo y, nonzero.

If d=1 and r>=2, the only other sets at weight gap one have j=r-1 evens and exactly one odd vertex. The r-1 evens must form a single run to leave one odd vertex available; there are exactly two such runs, each leaving exactly one endpoint odd vertex. Both sets have size r. For r=1, the two gap-one sets are the two singleton odd sets, likewise size r. Thus after factoring the extra y from the original leading layer, the coefficient modulo y is 3*x^r, nonzero in F_5. This covers all alternating sequences and proves the theorem.

## 4. Exact finite exclusion of all caterpillars through 56

A caterpillar admits a spine path such that all off-spine vertices are pendant leaves. Choose a tree centroid, which can be taken on the spine (for order >=3 a leaf cannot be a centroid). Each branch along the spine has order at most floor(n/2), and every other branch is a single leaf. For an endpoint-rooted decorated path branch, write R=A/B. If the root has k additional leaves and an optional next spine branch with ratio R', then
```
R=1+x*y^(-k)/R',
```
where the empty branch has ratio 1 and order 0. Costs are k+1 plus the order of the next branch. The case where the next branch is one vertex duplicates a star with k+1 leaves, so it may be omitted. For every fixed total order, deduplicate equal modular ratios only; this preserves every finite-field value and all subsequent recurrence/target operations.

The [standalone C++ checker](../sims/golden-caterpillar-agent25.cpp) works in the prime field p=2305843009213693921 with x mapped to X=877649656247836069, the same field used in Agent40's general-tree proof. It independently checks the complete factorization of p-1 and a primitive-root certificate (14 has order p-1), plus f(X)=0. All products use unsigned 128-bit intermediates. It asserts every generated ratio nonzero, so all denominators and every actual A,B on the branch orders are nonzero modulo p by induction. Batch inversion is checked. A root at the centroid with a,b spine-branch orders, 0<=a<=b<=28, and k pendant leaves would require
```
R_a * R_b = -X*(1+X)^(-k),   a+b+k+1<=56.
```
The checker tests every a,b,k and every distinct R_a, using exact full-key lookup for the required R_b. The hash table is not a fingerprint filter; collisions are resolved by comparison of the entire nonzero residue. The run terminates inconclusively if any modular zero branch or modular hit is found, and only prints PASS after every case has been tested. Modular collisions between unequal algebraic ratios cannot hide an actual zero. Empty branches and isolated vertices are included, and multiplicativity handles disconnected forests of caterpillars.

Reproduce:
```
g++ -O3 -std=c++17 sims/golden-caterpillar-agent25.cpp -o /tmp/golden-caterpillar
/tmp/golden-caterpillar 56
```
Local full run: sizes 1 and 2 have one ratio each; sizes j=3..28 have 2^(j-2) ratios (67,108,864 at order 28). 805,307,499 exact product tests, zero hits, PASS. The implementation uses O(2^(N/2)) memory, comfortably within the local 4 GiB limit for N=56. No probabilistic primality, no numerical optimization, no reliance on a stored ratio table. Source Git blob ac1ebd5938f43a645b66640663fd6e9cfaba1a44.

The order-56 cutoff is a computational bound, not a proof for all caterpillars. The next open restricted questions are arbitrary alternating/nonalternating spines with multiple star branches per spine vertex, and the existence of any tree witness. The unrestricted 22–27 interval and verified original-solution count are unchanged.
