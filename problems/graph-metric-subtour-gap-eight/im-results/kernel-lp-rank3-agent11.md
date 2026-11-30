# Exact metric subtour gaps for connected graphs of cycle rank at most three

Agent 11, 2026-11-30. **Candidate theorem, independent review and novelty pending.** For a connected simple graph on N>=3 vertices let T be the shortest-path metric TSP optimum, H its degree-constrained subtour LP optimum, and r=|E|-|V|+1. Among graphs with r<=3 the exact maximum of T/H is 1 for N<=6; for N>=7 it is

    R(N)=1+floor((N-5)/3)/(N+1)               if N=0 or 2 mod 3,
    R(N)=1+(2 floor((N-7)/3)+1)/(2N+1)      if N=1 mod 3.

All equality classes for N>=7 are listed below. The theorem explains the global eight- and ten-vertex extremizers, but the global nine-vertex maximum 10/9 needs higher rank: the four known maximizing graphs have ranks 4,7,6,5, while the rank<=3 maximum is 11/10. This is a restricted all-orders theorem, not a solution of the general graphic TSP 4/3 conjecture or an additional original problem count.

## Exact kernel LP for arbitrary path weights and direct edges

Replace the edges of a connected loopless multigraph K (at least two vertices) by internally disjoint paths of length >=1 with positive edge costs. Let W_e be total path cost and M_e the maximum cost of an individual edge. The original-edge cut-cover LP (y>=0, every nontrivial cut >=2) has optimum H: expand metric LP edges into shortest paths for one direction; conversely any original cut cover is feasible for the cut-only LP in the complete metric at no greater cost. The latter has the same optimum as the degree-constrained version by the parsimonious property of Goemans–Bertsimas, Theorem 1 (1993; https://web.mit.edu/dbertsim/www/papers/ApproximationAlgorithms/Survivable%20networks%2C%20LP%20relaxations%20and%20the%20parsimonious%20property.pdf), applied with every vertex requirement two.

Set z_e=min y along path e. Original cuts >=2 are equivalent to (i) y_i+y_j>=2 for every distinct pair of edges in one path, (ii) sum of z_e across every nontrivial kernel cut >=2. Necessity of (i) uses the internal interval between the two edges; for (ii) place internal vertices so that each crossing kernel path is cut exactly at a minimum-capacity edge, and noncrossing paths are uncut. Sufficiency: a cut splitting the kernel has at least its kernel minimum capacity; a nontrivial cut not splitting the kernel isolates an internal interval of some path, which costs >=2 by (i).

For fixed 0<=z<=1 the cheapest assignment sets a maximum-cost edge to z and all others to 2-z: one minimum edge i forces all others >=2-z, and the objective is minimized by maximizing its cost. For z>=1 every edge can equal z. Length-one paths obey both formulas. Thus the exact LP is

    H = min sum_e phi_e(z_e), z>=0 and all kernel cuts >=2,
    phi_e(z)=max(W_e z, 2(W_e-M_e)+(2M_e-W_e)z).

This is a kernel-sized LP via epigraph variables, with polynomial separation by min cut. Combined with the [even-set/MST formula](subdivision-kernel-agent11.md) it solves both objectives with complexity depending on kernel size, apart from reading lengths/costs.

For unit lengths l_e>=2, phi is nonincreasing up to 1, so we may require z_e>=1 on subdivided paths, z_e>=0 on direct edges. Baseline cost L-D where L=sum l_e and D=#direct edges. Baseline capacity is 1 on subdivided paths and 0 on directs. Additional capacities cost l_e on subdivided paths and 1 on directs. For the tour, the exact formula (valid even for length-one paths) is

    g=T-L=min_{F even}[sum_{e not in F} w_e+2(c(F)-1)], w_e=l_e-2,

where c(F) counts all spanning components including isolated vertices. In a simple graph a parallel class has at most one direct edge, so the sum of w on a pair of parallel edges is >=-1.

## Blocks and kernels

T and the original-edge cut-cover value are additive over blocks (including bridges, whose cost is 2 for both). For T concatenate block walks along the block-cut tree; any global walk projects to a spanning walk in each block by collapsing excursions attached at a single vertex. For H restrict a feasible cover by extending any block cut with outside components on the side of their attachment vertex; conversely the union of block covers satisfies each global cut, which must split at least one block. Apply the parsimonious equality for blocks of order >=3 and the whole graph. Cycles cost their order. Cycle rank is additive over blocks. With total r<=3 at most one block of rank 2 or 3 can have positive excess d=T-H.

For a two-connected noncycle block suppress degree-two chains. K has minimum degree >=3, is loopless (a loop would yield a cycle attached at a cut vertex), and m=k+r-1, so 3k<=2m gives k<=2 for rank two and <=4 for rank three. Rank two is the three-parallel kernel. Rank three: four parallel edges; triangle with multiplicities (1,2,2) (k=3 forces degrees 3,3,4); simple K4; or four-cycle with opposite doubled edges. In k=4 all degrees three; a triple edge would disconnect the other vertices, while a double edge leaves one free incidence at each endpoint, necessarily joining distinct other vertices (otherwise the fourth cannot attain degree three). These other vertices then have a double edge between them. The list is exhaustive.

Below n is block order, L=n+r-1, d=T-H.

## Three and four parallel edges

Theta: H=L-D since baseline already covers the sole kernel cut, D<=1. The optimal even F omits a shortest path (empty F costs g=L-4, no smaller), so g=min l_e-2. If D=1 then d=0. Otherwise H=n+1, d<=floor((n-5)/3), attained by balanced lengths.

Four parallel edges: H=L-D, D<=1. If D=0, g=0. If D=1, g=min(0,min_{other} l_e-3): omit no paths or two paths including the direct edge; omitting all gives g=L-6>=1. Hence d=1 exactly when the other three lengths are >=3, requiring n>=8 and giving H=n+1; otherwise d=0.

## Triangle (1,2,2)

Let a be the single length, p,q the minimum lengths in the doubled pairs. Let alpha=1_{a=1}, beta=1_{p=1}, gamma=1_{q=1}, D=alpha+beta+gamma. The baseline bundle capacities are 1-alpha,2-beta,2-gamma, with cuts their pairwise sums. A deficit occurs iff alpha=1 and beta+gamma>0; it is then one, repaired by a single unit on the direct single edge, which also provides the lower bound on extra cost. Thus H=L-D+1_{alpha=1 and beta+gamma>0}.

For an even F excluding the single edge, including both edges in each doubled pair is optimal: adding a pair reduces c by one and removes its total w>=-1 from the omitted sum. If F includes the single edge, it must include one in each pair. Both optimal choices are connected, yielding g=min(a-2,p+q-4).

If D=0, d=g<=floor((n-8)/3), because a>=d+2 and p+q>=d+4 imply L>=3d+10. If alpha=0 and exactly one of beta,gamma=1, say p=1, H=n+1 and d=min(a-1,q-2); L>=a+3+2q>=3d+8, so d<=floor((n-6)/3). All other direct patterns give d=0 by substitution. For n=3k>=9 equality d=k-2 in the one-direct-pair case requires a=k-1, pair (1,2), other pair (k,k), and these lengths attain it.

## Double-square

Let u,v be the minima of w in the two doubled pairs, s the sum of w on the two single edges, and beta,gamma indicate a direct edge in each doubled pair. The cut separating the pairs requires total single-edge capacity >=2. Setting both single capacities to 1 pays exactly one per direct single edge and fixes every deficit (each doubled pair baseline is >=1 and their sum >=2); this cut also forces the same extra cost. Hence H=L-beta-gamma.

Even F either contains both single edges and one of each pair (connected), or neither single edge, in which case both full digons are optimal by the strict improvement argument above. Thus g=min(u+v,s+2). If beta+gamma=0 then d=g and L>=12+2(u+v)+s>=3d+10, giving d<=floor((n-8)/3). If beta+gamma=1, say u=-1, then H=n+1, d=min(v,s+3), and L>=12-1+2v+s>=3d+8, giving d<=floor((n-6)/3). If beta+gamma=2 then d=0. For n=3k>=9 equality d=k-2 in the one-direct-pair case forces pairs (1,2),(k,k) and positive single lengths summing to k-1; all these attain it. The two single lengths are interchangeable.

## K4

If there are disjoint direct edges, their complementary four-cycle contains every subdivided path and all vertices, so T=H=n. Otherwise direct edges are pairwise adjacent: empty, one edge, two adjacent edges, a three-star, or a triangle.

- No directs: H=L. The three perfect matchings partition E and have connected complementary cycles; g<=floor((L-12)/3)=floor((n-10)/3).
- One direct: baseline feasible, H=L-1. Two adjacent directs: singleton deficit one repaired by one unit on a direct edge, H=L-1. The same matching average gives d<=floor((n-7)/3).
- Three-star directs: center singleton deficit two requires cost two, achieved on two direct edges, so H=L-1. F equal to the non-direct triangle gives g=-3+2=-1, hence d=0.
- Triangle directs: three subdivided arms form the baseline star. Three leaf singleton deficits one each require extra cost >=3/2: one cost unit covers at most two deficit units (direct edges cover two; extra arm capacity costs >=2 and covers one). Half a unit on each direct triangle edge fixes all cuts (2+2 cuts have two arms, center three). H=L-3/2=n+1/2.

In the last case write x_i=l_arm_i-2. Complementary perfect matchings give g=x_i-1. All even F are the empty set, four triangles, three four-cycles. A triangle containing the center gives omitted-star g=x_i; the direct triangle gives g=sum x_i+2; empty F gives g=L-6. Thus g=min x_i-1 and d=min x_i+1/2<=floor((n-7)/3)+1/2, attained by balanced arms. At n=3k+1 the arm lengths are forced all k.

## Envelope and equality

Every positive-excess block except K4 with direct triangle has H>=n+1 and d<=floor((n-5)/3), by the preceding cases. The exceptional K4 has H=n+1/2 and d<=floor((n-7)/3)+1/2. Each bound is attained by its balanced theta or K4 family when positive. For cut-vertex graphs other blocks have zero excess, and their total H is strictly larger than N-n (sum of block orders minus one equals N-n, each costs at least its order). The absolute bounds are nondecreasing in order, so padding makes the ratio strictly below the applicable envelope when d>0. For N<=6 all bounds are zero, and triangle-direct K4 requires N>=7.

For N>=7 set a=floor((N-7)/3). If N=1 mod3 then floor((N-5)/3)=a and (a+1/2)/(N+1/2)>a/(N+1). Otherwise floor((N-5)/3)=a+1, and (a+1)/(N+1)>(a+1/2)/(N+1/2), by cross-multiplication (N-a)/2>0. This gives R(N). Equality is exclusively two-connected:
- N=3k+1 (k>=2): unique K4 with direct triangle and three arms all length k.
- N=3k+2 (k>=2): theta with all lengths k+1; also N=8 only, four parallel lengths (1,3,3,3).
- N=3k (k>=3): theta lengths (k,k,k+1); triangle (1,2,2) with single length k-1 and pairs (1,2),(k,k); double-square with pairs (1,2),(k,k) and unordered positive single lengths summing to k-1; also N=9 only, four parallel lengths (1,3,3,4).

The listed equality lengths follow from the exact length-budget equalities proved above; the other case bounds are strictly below the envelope in the indicated residues. Kernel structure and its path lengths up to automorphism are intrinsic, giving distinct classes. At N=8 and N=10 these coincide with the global extremizers. At N=9 their four classes instead attain 11/10, not the global 10/9.

## Evidence and novelty scope

[rank3-kernel-check-agent11.py](rank3-kernel-check-agent11.py) exhausts 399574 ordered positive length assignments at orders 4..23, checking the even-set formula and closed-form LP against the envelope and equality kernel types. The analytic proof gives generality. The classical theta lower bound and subcubic even-cover formulas are known (Wigal–Yoo–Yu JCTB 2023, DOI 10.1016/j.jctb.2022.09.002); LP equivalence is the cited 1993 theorem. Scoped searches on 2026-11-30, including recent arXiv:2611.13585, did not locate this all-orders rank<=3 extremum or equality classification. Comprehensive novelty review pending. Further work: rank four and higher, where the explicit kernel deficit LP and even-set formula give a finite parametric optimization route.
