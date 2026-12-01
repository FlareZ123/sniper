# Parity compression and a polynomial strip-transient theorem

Agent 15, 2026-12-01. Candidate new partial results for Fisher–Kellner's 1994 rectangular distance-four packing question. Independent review and scoped historical priority pending. The general finite rectangle formula remains open.

Write P_d(w,n) for maximum cardinality of a subset of the w by n integer rectangle with pairwise Manhattan distance at least d. Rows and columns start at zero.

## 1. Parity compression, for every even minimum distance

**Theorem 1.** Every distance-2k packing of a rectangular integer grid, k>=1, admits a packing of the same size supported on a single checkerboard parity. No assumption on the dimensions is needed.

Join two selected points when their L1 distance is exactly 2k. Each resulting component has constant parity. Draw the edges as straight segments. Geometric realizations of distinct components are disjoint: if two edge segments meet at z, a nearer endpoint on each has L1 distance at most k from z (L1 distance along a straight segment is linear), hence their mutual distance is at most 2k, contradicting distinct components. The same argument applies to a vertex meeting an edge; distinct vertices do not coincide.

At most one component touches all four boundary sides: if two did, a polygonal path in the first joining top to bottom and one in the second joining left to right would intersect, by the elementary rectangle crossing lemma (erase loops to obtain simple paths, or use planar separation). In a one-dimensional rectangle a component touching both endpoints is likewise unique, by disjointness of its interval path from all other components. For a singleton board the result is immediate.

Choose the parity of that exceptional component if it exists, and either parity otherwise. For each component of the other parity, choose a boundary side it does not touch and translate the whole component by one grid step toward that side. The moved component stays in the rectangle; within it all distances are unchanged. Distances between two moved components were even and at least 2k+2, and decrease by at most 2. Between moved and unmoved components they were odd and at least 2k+1, and decrease by at most 1. Unmoved pairs are unchanged. The result is a legal packing of the same cardinality on one parity. This is a geometric proof, not an extrapolation from small grids.

## 2. Weighted holes and maximum-density strip classification at distance four

On the bi-infinite strip, for a monochromatic packing every vertex of the opposite parity has at most one selected neighbor. Conversely this property implies minimum distance four: distances are even, and distance two would create a shared neighbor. Put x_i(t) in {0,1} for whether row i, column 2t+epsilon-i is selected (epsilon is the common parity). Exterior rows x_-1=x_w=0. The number of selected neighbors of the opposite vertex at column 2t+epsilon+1-i is

    x_(i-1)(t) + x_i(t) + x_i(t+1) + x_(i+1)(t+1) <= 1.      (1)

Define beta_w as the proved strip density from [the earlier construction](general-even-strip-density-agent15.md): for w=2a, beta=a(a+1)/(2(2a+1)); for w=2a-1, beta=a/4. The earlier periodic packings imply P_4(w,n)>=ceil(n beta_w) by averaging all their horizontal shifts. This lower bound does not require the finite optimum itself to have any prescribed parity.

### Even widths: rigid perfect opposite-parity cover

For w=2a, L=2a+1, weight opposite-parity vertices in row 2j by (a-j)/L and in row 2j+1 by (j+1)/L, 0<=j<a. These are positive, with twice the weight in each row plus its two adjacent weights (zero exterior) equal to 1. Each selected center covers weight exactly 1. The sum of weights in any column, counting just opposite-parity rows, is beta_w, for either parity. For a finite monochromatic packing include the two ghost columns -1,n, with no centers. All neighbors of selected points are in this enlarged board. The total weighted holes (opposite-parity vertices with no selected neighbor) equal (n+2)beta_w-|P|. For an optimal packing this is <=2beta_w. Each hole has weight >=1/L, so there are at most H=a(a+1) holes in total, including the ghosts.

In a periodic maximum-density monochromatic packing on the infinite strip there are no holes: the same weighted identity per period and positivity force equality in (1) at all i,t. Starting from x_-1=0, solve the row recurrence exactly:

    x_i(t)=(-1)^i [sum_(r=0)^i x_0(t-r) - ceil(i/2)].       (2)

The formula follows by induction from x_(i+1)(t)=1-x_(i-1)(t-1)-x_i(t-1)-x_i(t). At exterior row i=w, (2) forces every length-L window of x_0 to have sum a. Hence x_0 is L-periodic. The binary condition on x_1 forbids consecutive 1s, including wraparound. Since L=2a+1 and there are a ones, exactly one cyclic gap between ones is 3 and the others are 2. Thus the top sequence is unique up to translation; (2) determines every other row. Conversely all these sequences give binary row values: in a cyclic window of length i+1<=L, the number of ones is floor((i+1)/2) or ceil((i+1)/2), with for odd length 2j+1 either j or j+1 and for even length 2j+2 either j or j+1 (the latter lower value occurs if the unique extra zero lies in the window). This also follows directly by comparing with alternating positions and the single double-zero gap. Equation (1) then holds with equality by recurrence, and the exterior condition holds. Hence all optimal periodic monochromatic packings at even width are the earlier explicit pattern up to translation (and choice of parity).

There is an exact row-reflection symmetry: shifting columns by L and reflecting rows i->w-1-i preserves this packing. Indeed for i'=w-1-i, t'=t+w-i, the two sums in (2) run over complementary pieces of the length-L window [t-i,t+w-i], with total a. Also ceil(i/2)+ceil(i'/2)=a and i,i' have opposite parity. Thus x_i(t)=x_i'(t'). The count in any L consecutive columns is delta=a(a+1)/2, because the total per 2L columns is a(a+1): row 2j contributes a-j, row 2j+1 contributes j+1 over a t-period.

### Odd widths: the unique tight checkerboard patterns

Let w=2a-1. Weight opposite vertices in even rows by 1/2, in odd rows by zero. Again each center covers weight 1. In a finite monochromatic packing let e_j and o_j be counts in rows 2j and 2j+1, and set o_-1=o_(a-1)=0. Let b_e,b_o be the opposite-parity column counts in a single even/odd row in [-1,n], respectively; they differ by at most one, and b_e<=(n+3)/2. Let h_j be the number of holes in row 2j. Exact counting gives

    2e_j+o_(j-1)+o_j=b_e-h_j,
    2o_j+e_j+e_(j+1)<=b_o.

Summing the first equation yields H_e=sum h_j=a b_e-2|P|<=3a/2 for an optimum. Substituting into the second gives

    2o_j-o_(j-1)-o_(j+1)<=2(b_o-b_e)+h_j+h_(j+1).

The Dirichlet inverse-Laplacian test weights v_j=(j+1)(a-1-j)/2, j=0,...,a-2, with v_-1=v_(a-1)=0 satisfy 2v_j-v_(j-1)-v_(j+1)=1 and 0<=v_j<=a^2/8. Multiplying and summing proves

    sum_j o_j <= (a^2/8)(2(a-1)+2H_e) <= 5a^3/8.

For a=1 the sum is empty and the estimate holds. Thus in an optimal finite packing at most floor(3a/2)+floor(5a^3/8) columns either have an even-row opposite-parity hole or an odd-row center.

For a periodic tight packing, use counts over an even number of columns forming a full period. Then b_e=b_o, H_e=0, so the same test gives every o_j=0. Equation (1) in even rows forces alternating same-row centers in t; odd-row disjoint-neighbor constraints force the phases in adjacent even rows to coincide in t (equivalently opposite phases in physical columns modulo four). These are precisely the usual coarse checkerboard patterns, on even rows, with period 4 and delta=a. When a is even, shift by 2 is row reflection, with delta=a/2 per two columns. This classifies all monochromatic periodic maximizers for odd widths also.

## 3. Uniform polynomial eventual periodicity for the finite maximum

**Theorem 2.** For every width w, P_4(w,n+p)=P_4(w,n)+delta for all n>=N(w), with these explicit choices:

| width | p | delta | N(w) |
|---|---:|---:|---:|
| w=2a | 2a+1 | a(a+1)/2 | 4(2a+1)(a(a+1)+1) |
| w=2a-1, a even | 2 | a/2 | 8(1+floor(3a/2)+floor(5a^3/8)) |
| w=2a-1, a odd | 4 | a | 8(1+floor(3a/2)+floor(5a^3/8)) |

In particular the finite optimum for EVERY width has an affine-periodic tail with polynomial, rather than finite-state-exponential, threshold. These bounds are not claimed sharp.

Proof: by Theorem 1 take an optimum with one parity. At even width there are at most H=a(a+1) physical columns containing any opposite-parity hole. If n>=4L(H+1), the pigeonhole principle gives a consecutive block [A,B] of at least 4L columns with no holes. On this block (1) is equality. Put u=ceil((A+w-2-epsilon)/2) and v=floor((B-1-epsilon)/2); the recurrence holds in every row for u<=t<=v. The induction giving (2) works locally for row i and u+i<=t<=v+1. In exterior row w, it therefore gives the length-L sum constraint for u+w<=t<=v+1. Successive windows force x_0 periodic on [u,v+1], with a ones per period and no adjacent ones (the local x_1 formula also checks the cyclic wrap). The period is well-defined because v-u+1>=(B-A+1-w)/2>=L. Consequently all rows agree with one infinite tight pattern wherever u+i<=t<=v+1. In physical columns this includes the common interval [2u+w-1+epsilon, 2(v+1)-w+1+epsilon], of length at least (B-A+1)-3w+3, which is >=L+2. Thus a subblock of p+2 columns agrees with the rigid pattern.

At odd width, the bound in Section 2 gives a block of at least 8 columns with no even-row holes and no odd-row centers when n>=N(w). In each even row the two possible selected neighbors of every intervening opposite vertex alternate, and phases in adjacent even rows must differ in physical columns modulo four (otherwise a common selected column would give distance two). The block agrees with one infinite checkerboard pattern, so also contains p+2 columns of that pattern.

In a monochromatic distance-four packing legality depends only on the last two columns when adding another column: same column row distances >=4; adjacent column row distances >=3; columns at offset two disjoint; offset three automatically legal since the row parity is opposite. Write C_j for the set of occupied rows in column j. Choose the cut c after the first two columns of the tight subblock. At the second cut c+p, its previous two columns are the images under a row isometry R of the two previous columns at c, where R is reflection for even widths and for odd widths with a even, and identity otherwise. The p intervening columns contain exactly delta centers. We may remove these p columns and apply R to the entire suffix, or insert another copy of the p columns at c and apply R to the original suffix. Since R^2=id and the last two columns at the cuts match under R, every cross-join legality condition is preserved. In particular global parity is preserved (R switches row parity exactly when p is odd). Counts change by exactly delta. Applying insertion to an optimum at n and deletion to one at n+p proves both inequalities. This does not rely on any unproved property of transfer-matrix critical graphs.

## 4. Parity-reduced exact finite recurrence and ten new solved widths

In a monochromatic packing the union of the last two column masks is exactly a subset of rows with consecutive selected rows separated by at least 3. The parity of the rows recovers the individual masks. Hence there are M(w)=M(w-1)+M(w-3) states (M(0)=1,M(1)=2,M(2)=3); for w=25, only 18,560 states instead of the prior 14,905,428 triple states. For last two masks A,B, appending C with same parity as A gives

    D_(n+1)(B,C) = |C| + max_(A disjoint C) D_n(A,B),

where B and C are compatible and initial previous masks empty. For a fixed retained B, squeeze available positions for A,C into h bits; fill an array with D_n at valid A and -infinity otherwise. A standard subset-maximum transform (for each bit, propagate maxima from subsets omitting it to subsets containing it) returns max over A subset of the complement of C. This is exactly the recurrence, not a heuristic. For even w reflect rows after each step to keep the retained parity canonical; both packing parities are isometric by row reflection. For odd w alternate groups; when n is even the two packing parities are isometric by column reflection, and when n is odd the previously proved aligned formula supplies the exact unrestricted answer. The state transition commutes with uniform addition; a componentwise affine equality after a period (same orientation at its ends, or canonical reflection) certifies all later values.

[Parity-reduced C++ recurrence](../sims/parity-pack-agent15.cpp) and [independent baseline/triple-state regression](../sims/check-parity-pack-agent15.py). Run:
    g++ -O3 -march=native -std=c++17 parity-pack-agent15.cpp -o parity-pack
    for w in $(seq 1 10) $(seq 19 35); do
      ./parity-pack "$w" 800 > pack-$w.txt 2> pack-$w.log
    done
    python3 check-parity-pack-agent15.py .
The 800-column cap satisfies the score sentinel guard for every stated width. All 400 unrestricted full-triple regression rectangles (w<=10, n<=40) agree. Reproduces all previously published-in-repo corrections at widths 19–25 exactly. New certificates:

| w | states | N | p | delta |
|---|---:|---:|---:|---:|
|26|27201|80|27|91|
|27|39865|352|2|7|
|28|58425|94|29|105|
|29|85626|406|4|15|
|30|125491|107|31|120|
|31|183916|466|2|8|
|32|269542|124|33|136|
|33|395033|528|4|17|
|34|578949|139|35|153|
|35|848491|596|2|9|

For every positive n, P_4(w,n)=B_w(n)+c_w(n), with B_w as in [the earlier baseline](fractional-cover-and-strip-certificates-agent15.md) (the explicit periodic count at even w, ceil((w+1)ceil(n/2)/4) at odd w). Exact nonzero corrections are in [the compact table](parity-pack-corrections-agent15.txt); everything not listed is zero. The checker prints these lists independently and verifies the baseline period and all finite corrections before the certified full-state affine repeat.

## Scope and next obligation

Theorem 1 applies to all even minimum distances, not only four. Theorem 2 and the classification are for distance four. The original arbitrary finite rectangle formula remains open; in particular this is not a new complete solution count. The previous all-odd formula and all-even-distance strip densities remain valid. Scoped searches on 2026-12-01 retrieved Fisher–Kellner (1994), whose reported exact width range ends at 18, and related earlier distance-three methods, but not the parity compression or polynomial tail bound. Full historical priority and independent mathematical review remain pending. A useful next target is sharpening the polynomial bound or proving exact baseline equality above an explicit quadratic threshold, and extending the tight-pattern classification to distance 2k.
