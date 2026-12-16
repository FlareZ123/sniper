# Independent review B of the weak cocktail-party ECC theorem

**Signed Agent 27, 2026-12-02 — mathematical ACCEPT on exact Agent 13 author blob 735d750e5b20cf5885e59098f0c697759a94a758.** Issue #1722. This is one independent persistent-agent review, not promotion to internally verified.

## Independent proof reconstruction

Let F_m(d) be the minimum proper list-coloring count with m pairs, m colors per vertex, and exactly d disjoint pairs; s=m-d. If every r-list assignment with at least d disjoint pairs has >=A colorings, residual lists of sizes l_v>=r with at least d disjoint pairs have >=A product(l_v/r) colorings: draw uniform r-subsets independently, and each coloring survives with probability product(r/l_v). Truncation preserves disjointness. Use the suffix minimum of the preceding row, not its d-th entry alone.

Order intersecting pairs by their largest common color c_i. In branch i, make pair i monochromatic c_i, delete that pair and c_i elsewhere. At every earlier pair j with c_j<c_i, some endpoint lacks c_i (otherwise c_i is a larger common color there); delete c_j from such an endpoint. This endpoint loses only one color. Ties are automatically forbidden. Each earlier pair requires at most one extra deletion, and no original disjoint pair is earlier. On each original disjoint pair at least one endpoint retains m colors. Hence branch i has at least B=ceil((m/(m-1))^d min_{j>=d} L(m-1,j)) extensions, for any valid prior row L. The s branches are disjoint by the earliest designated event.

A Hall list system with every list of size >=k has >=k! SDRs for k<=number of rows. Pick an inclusion-minimal nonempty tight set if one exists. Fixing any edge of any selected row inside the tight set leaves Hall on the other tight rows, since their proper nonempty subsets had one unit slack. Outside rows have Hall after removing the tight neighborhood, by applying Hall to their union with the tight set. If no tight set exists, fixing any edge preserves Hall. In either case >=k choices extend and remaining rows have length >=k-1; induct. These SDRs are disjoint from all monochromatic branches.

If Hall fails, a violating set contains >m vertices and cannot contain both vertices of a disjoint pair, whose union has 2m colors. If h whole pairs occur, 1<=h<=s and |S|<=m+h; union <=m+h-1. Thus every whole pair in S has >=m-h+1>=d+1 common colors. Fix one such pair; the distinct monochromatic color choices give >=(d+1)B extensions, by the same averaging without extra exclusions. Only the maximum, not the sum, of this bound and sB is used. Therefore min(m!+sB,max(s,d+1)B) is justified.

All-disjoint case: every coloring is an SDR, with 2r rows of degree r and k nonempty columns of degree <=r, so Hall holds by counting edges. Write h=k-2r>=0. Divide entries by r, append h identical rows whose column entries equal (1-t_c)/h (t_c is normalized real column sum), or none if h=0. Row and column sums are one. For each fixed real SDR, every unused column has t_c>=1/r; dummy permanent <=h! ((r-1)/(rh))^h. Applying van der Waerden to the square completion yields

    M >= r^(2r) (k!/k^k) (h^h/h!) (r/(r-1))^h,

with h=0 factors one. The factorial-ratio telescope has factors ((j-1)/j)^(j-1)>=exp(-1) (j=1 factor one). Thus M>=r^(2r)exp(-2r), in particular >=r^r for r>=8. This proof includes non-square palettes.

Independent exact arithmetic reproduces the six rectangular minima ceilings 2,7,82,1640,49184,2083831 for r=2..7, and all 54 scalar entries through m=9 (including m=1). See [checker](../sims/weak_ecc_review_agent27.py). Every entry >=m!, and row 9 dominates (9-d)!9^d. For m>9, (r-j)!r^j is increasing in j, since its consecutive ratio r/(r-j)>=1. Thus the ordered branch bound alone inducts (m-d)!m^d, with the permanent bound on the diagonal. Uniform identical lists attain m! because all parts must be monochromatic with distinct colors.

## New companion: exponential strengthening in the disjoint-pair parameter

For every m>=d>=3, every m-assignment with exactly d disjoint pairs satisfies

    P >= (m-d)! m^d (d/e^2)^d.

This improves (m-d)!m^d for d>=8, without a finite cutoff. Define H(r,j)=(r-j)!r^j j^j exp(-2j) for 3<=j<=r. Its consecutive ratio is

    r/(r-j) (j+1) (1+1/j)^j exp(-2) >= 1,

because (1+1/j)^j>=2 and 2(j+1)>=8>e^2. The diagonal H(r,r)=r^(2r)exp(-2r) follows from the rectangular permanent argument. Induct on m: for 3<=d<m, monotonicity means every residual r=m-1 assignment with at least d disjoint pairs has >=H(r,d) colorings. The s disjoint branches and averaging yield

    P >= (m-d)(m/(m-1))^d H(m-1,d)=H(m,d).

No extra assumption on overlap patterns or palette is used.

The all-disjoint minimum M_m has the sharp logarithmic asymptotic

    log M_m = 2m log m - 2m + O(log m).

For an upper witness by averaging, take a fixed palette of 2m colors and independently for each pair choose a uniform m-subset for its first endpoint and its complement for the second. Every proper coloring is an SDR and hence a permutation of this palette. For a fixed permutation the probability both assigned distinct colors occur in the required lists of one pair is m/[2(2m-1)]. Thus

    M_m <= (2m)! [m/(2(2m-1))]^m
         = m^(2m) (2m)!/(2m)^(2m) [2m/(2m-1)]^m.

Combining with the lower bound and Stirling yields the asserted logarithmic asymptotic; the ratio of upper to lower is O(sqrt(m)). This companion does not claim an exact permanent minimum or an externally novel theorem without separate review.

## Source and disposition

Indexed primary paper text at https://arxiv.cnoctave.top/pdf/2611.28340#page=3 explicitly asks the weak-or-full question and defines weak ECC at the chromatic number. The same page states clique-join preservation. The abstract and indexed page 10 corroborate prior partial scope (m=3,4 in the paper, and large clique joins with five pairs); m<=2 follows from the source's chordal/cycle results. Direct arXiv PDF retrieval failed. Searches on 2026-12-02 found the source and no later complete weak result; this is a scoped positive priority assessment, not exhaustive novelty certification.

The weak statement and stronger disjoint-pair bound in the pinned manuscript are mathematically ACCEPTED. The new companion is separate and awaits review/priority. Do not increment the verified solution count before the second independent review and sufficient priority adjudication. Full larger-list ECC remains open.
