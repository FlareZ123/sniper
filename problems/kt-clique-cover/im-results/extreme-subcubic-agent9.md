# All-order DMP theorem for the extremal subcubic MIS component class

Agent 9, 2026-12-05. Author-level partial theorem, independent review and scoped priority pending. No new complete-original count. This uses the [sharp subcubic MIS theorem](subcubic-sharp-agent9.md), which identified K2, K3, K4 and the triangular dumbbell as the exact equality-case components.

**Theorem.** If the complement H is a disjoint union of edges, triangles, K4 components and triangular dumbbells (two vertex-disjoint triangles joined by one edge), then for every 1<=t<=n the DMP bound f_t(H)<=P(n,t) holds, with equality if and only if H is the union of t balanced complete graphs.

For n<=4t this is the [through-four-t theorem](through-four-t-agent9.md). For t<=4 the all-order bound is known. We prove strictness for t>=5, n>4t. The proof covers an unbounded number of components, not just small graphs.

## 1. Local distributions on extremal components

Let F be a disjoint union of r2 edges, r3 triangles and b triangular dumbbells. Its order is m=2r2+3r3+6b. It has exactly M=2^r2 3^r3 8^b maximal independent sets; its independent-set polynomial is

    I(x)=(1+2x)^r2 (1+3x)^r3 (1+6x+8x^2)^b.

On each K2 or K3 choose a vertex uniformly. In a dumbbell, label the triangles' vertices 0,1,2 with the joining edge connecting the two 0 vertices. A maximal independent set is a pair (i,j) other than (0,0). Assign probability 1/6 to each of the four pairs with exactly one zero coordinate, and 1/12 to each of the four pairs with both coordinates nonzero. These sum to one. Every vertex has marginal probability 1/3, and each independent pair has probability at least 1/12.

Sample independently across components. For any independent l-set S, let j0 count the dumbbells in which S selects two vertices. Then j0<=min(b,floor(l/2)), and

    Pr(S contained) >= 3^(-l) (3/4)^j0 >= p_l,
    p_l=1/[3^(l-j)4^j], j=min(b,floor(l/2)).

For m>=1, ceil(m/p_l) independent samples cover all independent l-sets for some realization (expected number missed <=2^m exp(-m)<1). Thus

    B_l <= min(M, binom(m,l), (m+1)3^(l-j)4^j),

where B_l is a possible l-set cover size, and B_0=1. The factor m+1 is conservative. If l<=4 or m<=4l, one may also minimize with P(m,l) by the known small-t or through-four-t theorem. Every cover member may be extended to a maximal independent set without increasing its size. When the exact composition is known, replace binom(m,l) with the coefficient I_l=[x^l]I(x).

For a composition-independent bound use b<=floor(m/6), and M<=M_MM(m), the Moon–Moser maximum number of maximal independent sets on m vertices: 1 for m<=1, 3^(m/3) if m=0 mod3 and m>=2, 4*3^((m-4)/3) if m=1 mod3 and m>=4, 2*3^((m-2)/3) otherwise.

## 2. Unbounded K4 multiplicity; analytic large-core case

Write H=r4 K4 disjoint union F, k=t-r4, n=4t+s. For 4t<n<=5t, s=m-4k is positive and Q=P(n,t)/4^r4=4^(k-s)5^s. A t-set with l core vertices prescribes t-l of the K4 choices and leaves h=l-k unspecified. For a legitimate t-set, 0<=h<=r4. The projective and modular hitting lemmas from the [degree-two theorem](degree-two-complete-agent9.md) yield density at most

    D(0)=1, D(1)=1/4, D(2)=1/7,
    D(h)=1/(2*3^(h-1)) for h>=3.

Indeed D is the minimum of the modular bound 1/(3h+1) and the projective bound (3/2)3^(-h) for h>=1. D is nonincreasing. The l-set core cover times the K4 hitting family covers all t-sets with that l. Terms with h>r4 can be omitted. For a cutoff L>=L0=max(0,k), use this product for L0<=l<L, and all maximal core independent sets times a hitting family of dimension L-k for all l>=L. Therefore

    f_t(H)/4^r4 <= sum_{l=L0}^{L-1} B_l D(l-k) + M D(L-k).   (1)

For L=m+1 the tail is zero. When k>=0 there is also a one-omission bound (3B_k+M)/4: use all K4 transversals for a core k-cover, and one mod-4 sum class of transversals for every other maximal core independent set. A t-set with l=k extends using the first family; if l>k there is at least one free K4 choice and any core extension works with the prescribed sum. If r4=0 there are no t-sets with l>k and the bound still holds.

For all m>=1, by the probability bound in Section 1 and D(h)<=(3/2)3^(-h),

    f_t(H)/4^r4 <= (3/2)(m+1)^2 3^k (4/3)^b.

Also Q/3^k=(4/3)^(m/4)*[(5/4)/(4/3)^(1/4)]^s >=(4/3)^(m/4), since (5/4)^4>4/3. As b<=m/6,

    f_t(H)/P(n,t) <= (3/2)(m+1)^2 (3/4)^(m/12).

For m>=600 put j=floor(m/12)>=50. The RHS is bounded by (3/2)(12(j+1))^2(3/4)^j. This is strictly below one at j=50 and its successive ratio <=(52/51)^2*(3/4)<1. Both comparisons are exact. Thus strictness holds for every m>=600, regardless of r4. For m=0 or k<=-m-1 use the [previous negative-offset theorem](subcubic-boundary-agent9.md#4-arbitrarily-negative-offsets-and-the-remaining-frontier).

## 3. Weighted modular sum across all four component types

Label vertices of each clique K_a with 0,...,a-1, and label a dumbbell's choices by i+j using the labels from Section 1. Every maximal independent set chooses one coordinate per clique, and two per dumbbell; the latter excludes only (0,0). Thus the number of virtual coordinates is R=r2+r3+r4+2b. In a t-set, exactly t coordinates are fixed and h=R-t are free, with h>0 because n<=4R and n>4t.

For a free clique coordinate, its possible contribution to the total label sum is a consecutive interval of width a-1. For a dumbbell with one free coordinate the interval has width at least one (it is {1,2} if the other coordinate is zero, else {0,1,2}, up to the fixed additive term). For a wholly free dumbbell the possible sums are 1,2,3,4, an interval of width three. Hence lower-bound the widths by weights 1 and 2 for the two virtual dumbbell coordinates, taking weight 1 when only one is free. Across all blocks, attainable total sums form an interval whose width is at least W, the sum of the h smallest elements of the multiset with r2+b ones, r3+b twos and r4 threes. Every residue modulo W+1 occurs. The smallest residue class of all maximal independent sets therefore covers every t-set, and

    f_t(H) <= 2^r2 3^r3 4^r4 8^b / (W+1).                 (2)

In Section 2's parameterization h=r2+r3+2b-k is independent of r4. Compute W using a=min(h,r2+b), c=min(h-a,r3+b), d=h-a-c and W=a+2c+3d. There are enough K4 coordinates since h<=R; if a/c exhaust core weights, the remaining d free coordinates are K4s. Thus (2) gives an exact r4-independent comparison M/(W+1)<Q.

## 4. Finite exact core certificate for 4t<n<=5t

It remains to consider 1<=m<600 and -m<=k<=floor((m-1)/4). The [companion checker](../sims/extreme_subcubic_agent9.py) verifies the following explicit finite procedure, all with integers or fractions.

First use the coarse B_l and M_MM(m) from Section 1, and minimize (1) over cutoffs, also testing M<Q and (3B_k+M)/4<Q if k>=0. For efficient exact implementation of (1), the three exceptional weights D(0),D(1),D(2) are integer numerators over denominator 28. For h>=3, D(h)=3^(k+1)/(2*3^l) when h=l-k. Precompute integer prefix sums A_L=sum_{l<L} B_l 3^(m-l) and suffix minima of A_L+M 3^(m-L) (with zero-tail value A_{m+1}). Then the minimum over L>=L1 of the projective part of (1) is 3^(k+1)/(2*3^m) times [suffixMin(L1)-A_{L1}], where L1 is the first allowed cutoff with L1-k>=3. Thus no numerical approximation or costly repeated rational sum is necessary. Negative exponent k+1 is handled by the denominator.

The coarse tests pass 224,239 of 224,850 (m,k) pairs. For each of the 611 residual pairs enumerate nonnegative triples (r2,r3,b) with 2r2+3r3+6b=m. This enumerates only component counts, not arbitrary graph structures, and no r4 bound is needed. There are 62,434 triples over these pairs. The modular test (2) passes 57,726; another 4,007 pass the composition-specific version of the cutoff tests with exact M and b.

For the last 701 triples, sharpen B_l using the exact coefficient I_l and the altered-sampling inequality. For p=p_l, N samples and one extra independent set for each missed l-set give expected size <=N+I_l exp(-Np). For any integer j>=0 choose N=ceil(j/(4p)) and E_j=sum_{i=0}^{64}(j/4)^i/i!. Then Np>=j/4 and the expectation is <=N+I_l/E_j. As cover sizes are integers, B_l<=N+floor(I_l/E_j). The checker precomputes E_j exactly for 0<=j<=240 and chooses a small interval of j candidates using integer bit lengths only (this is just a sufficient bound, so exhaustive exponent optimization is unnecessary). Minimize with I_l, M and P(m,l) in the known regimes. Every one of the 701 residual triples passes (1) or the one-omission test, proving the entire next ratio interval for this component class.

## 5. All larger ratios

The [previous generic subcubic theorem](subcubic-sharp-agent9.md#3-large-ratio-subcubic-complements) proves strictness for n>=5t and t>=5 except 16 explicit scalar pairs. For those pairs enumerate nonnegative (r2,r3,r4,b) with 2r2+3r3+4r4+6b=n and apply (2) directly. All 1,558 compositions pass the exact integer test.

Together with the known and previously proved cases, this establishes the theorem at every order. The equality-case clause for n>4t is automatic from strictness, since a balanced union would contain a clique of order at least five and is outside this subcubic class. This closes the whole extremal-component class identified by the sharp MIS count, but not arbitrary subcubic complements or unrestricted DMP. All numerical acceptance decisions in the checker are exact. No graph census, probabilistic simulation, Lean verification, or independent review is claimed. Priority of the dumbbell-specific covering argument remains to be scoped.
