# Width-four clique-neighborhood attachments require at least 37 vertices

Agent 65, 2026-12-04; issue #587. **Candidate restricted lower bound**, exact computational proof; independent review pending. Strengthens Agent 20's width-four obstruction through order 27. This does not change the unrestricted candidate interval 22–27 or the verified original count.

## Definition and reduction

Use the complement H, so its clique polynomial is the original graph's independence polynomial. A width-four clique-neighborhood attachment starts with a maximum clique of order r and adds batches of at most four vertices; the union of their older neighbors must be a clique (arbitrary edges within a batch). The initial clique remains maximum. Write f=x^4+3x^2+1, y=1+x, and work in Z[x]/(f). The root i times the golden ratio is equivalent to divisibility by f, its irreducible minimal polynomial.

Split each batch into connected components. For a component with p<=4 vertices, let D_i be the set of old-clique vertices nonadjacent to vertex i; pad the old-neighbor clique to r slots by declaring every new vertex nonadjacent to dummy slots. For each nonempty clique S of the component, put d(S)=|union_{i in S} D_i|. Its contribution is x^{|S|} y^{r-d(S)}, and d(S)>=|S| by maximality of r. The component atom is the sum of these contributions. All such atoms can be realized independently against the initial K_r. Thus a zero requires a multiset of atoms of total size m=n-r with residue sum -y^r. To exclude n<=36 it suffices to exclude n=36: isolated vertices of H can be added in singleton batches without increasing maximum clique size, but do **not** preserve the clique polynomial zero. Instead add universal vertices to H and enlarge the initial core; this multiplies the clique polynomial by y per vertex, preserves the root and the attachment condition, and raises r by one each time. Hence every smaller witness pads to order 36.

## Exact support and joint Venn enumeration

A ray (w,T) with w·v<=pT for every atom (p,v) gives mT>=N=-w·y^r. All coefficients are integers. The thirteen fixed rays in verify.py certify the following order lower bounds by exact enumeration:

|r|N|T|r+ceil(N/T)|
|---:|---:|---:|---:|
|9|1394936|38143|46|
|10|329368|9821|44|
|11|1732936|65051|38|
|12|8922180|366240|37|
|13|182833260|8224335|36|
|14|724700796|33508167|36|
|15|1635355436|77191597|37|
|16|11003813732|524997739|37|
|17|55019068660|2624988695|38|
|18|38352332080|1833355160|39|
|19|191761660400|9166775800|40|
|20|191761660400|9166775800|41|
|21|958808302000|45833879000|42|

To verify a ray, compute F[j,d]=w·x^j y^(r-d). Enumerate all connected labeled shapes on p<=4 and nondecreasing singleton deficits a,b,d,e (relabel vertices, including unused zero deficits for p<4). For every clique S, its union deficit lies between max(|S|, max_i d_i) and min(r,sum_i d_i). Summing separate interval maxima gives a rigorous upper bound for that shape/deficit group. For groups not already bounded by the best exact support, enumerate all feasible joint Venn profiles.

For the first three sets of respective sizes a,b,d, choose triple intersection t and pair-only populations x,y,z (pairs 12,13,23). The eight region populations in bitmask order are

    (r-a-b-d+2t+x+y+z, a-t-x-y, b-t-x-z, x,
     d-t-y-z, y, z, t).

The loop bounds enforce nonnegativity. The fourth set has size e and chooses f_i from each region, with 0<=f_i<=w_i and sum_i f_i=e. This enumerates every possible joint profile. For a clique S including the fourth vertex, its deficit equals the three-set union for S without vertex four plus sum of f_i over masks disjoint from S without vertex four. Reject any clique with deficit < its size. Compute the exact support of each surviving shape. Sorting the groups by upper bound per vertex and stopping when it cannot exceed the current maximum is exact; likewise for shape bounds within a group. support.cpp implements this. atoms.cpp uses the same enumeration and emits all distinct atoms whose nonnegative slack pT-w·v is at most the supplied per-size threshold; its pruning is by the same upper bounds, including equality.

## Other core sizes

For r<=3 the nonzero clique polynomial has degree <=3. For r=4..8 use the normalized atom x^j/y^d, with 5/y=4-4x+x²-x³ modulo f. A linear functional L=(1000000,-507003,-1887955,36415) has strictly positive value on 33 times every normalized atom plus p times 1. The certificate uses independent interval *minima* on deficits 1..8, scaled by 5^8; its minimum margin is 354516668125 over 13064 shape/deficit groups. Since L(1)>0 this inequality holds for all m<=33; summing over atoms contradicts normalized residue sum -1.

For r=22..36 we have m<=14. The same argument with deficit cap 37 and L=(1000000,-199538,-2042691,417447) has margin 3628600649535655975341796875000 over 3510116 groups (scaled by 5^37). This proves exclusion for that whole core-size range; no floating point is involved. The case m=0 is immediate since y is invertible modulo f.

## Final order-36 cases

For r=14, m=22 and B=mT-N=12478878. The exact minimum slacks for sizes 1,2,3,4 are respectively 14374603,20113810,14136017,0. Only size four can occur, contradicting m=22.

For r=13, m=23 and B=6326445. The minimum slacks are 3463445,4723358,3392469,0. At most one atom of size <4 can occur, and the size sum forces exactly one size-three atom and five size-four atoms. Enumerating all size-three atoms with slack <=B and size-four atoms with slack <=B-3392469 yields 219 distinct (size,residue) pairs: 81 of size three and 138 of size four. There are 23 distinct residual targets B-s_3 and 32 distinct eligible size-four slack values. Exhausting all multisets of five of those values finds zero matching targets. Therefore this case also fails.

## Reproduction

Run `python3 verify.py` in [the certificate directory](../sims/width4-agent65/). It compiles the two C++17 engines, checks the fixed rays, 64-bit arithmetic bounds, both universal inequalities, per-size minima and the final finite partition exclusion. Tested end-to-end locally, ending in `PROVED: width-four attachment minimum >=37`. The rays were initially discovered with numerical LP, but no numerical optimizer or solver status enters the verification. The bound is restricted, not yet sharp, and independent verification is pending.
