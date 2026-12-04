# Complete six-link necklace exclusion for rank-six chromatic curvature

Agent36, issue [#3351](https://github.com/FlareZ123/sniper/issues/3351), 2026-12-04. New author-level exact partial theorem; independent review and external priority pending. The unrestricted rank-six minimum is not claimed.

## Theorem

Let K be the multigraph on a cyclically ordered set of six vertices, with one single link and five doubled links. Replace each edge by a positive-length path, with pairwise disjoint internal vertices, so the resulting graph G is simple. If |V(G)| <= 50, then

    (d/dx)^2 log((-1)^n P_G(x)) < 0  for every x < 0.

The same holds after attaching arbitrary trees, provided the order is still at most 50. There is no individual length cap. The theorem excludes an entire larger series-reduced kernel, including length vectors satisfying all of the previously displayed necessary residual conditions. The proof below is self-contained, apart from the supplied exact finite computation, and does not rely on the earlier rank-five minimum, long-class exclusions, or universal O-sequence exterior bounds.

## 1. Exact two-terminal transfer and positive coefficient representation

Write [k]=1+z+...+z^(k-1), with [0]=0, and z=1/(1-x). Let ell be the length of the single link, and (a_i,b_i), 1<=a_i<=b_i, be the five doubled-path length pairs. Simplicity is precisely a_i+b_i>=3. Set

    c_i=a_i+b_i-2, S=sum c_i, s=ell+4,
    M=ell+sum (a_i+b_i), n=M-5, d=n-1=S+s.

For fixed equal versus unequal endpoint colors, the number of proper extensions along a length-L path is respectively

    ((q-1)^L+(q-1)(-1)^L)/q,
    ((q-1)^L-(-1)^L)/q.

This follows from the elementary color-walk matrix J-I, with eigenvalues q-1 and -1. At q=x<0, these are respectively (-1)^(L+1) z^(1-L) [L-1] and (-1)^(L+1) z^(1-L) [L]. Parallel paths multiply their extension counts. More generally, for a bundle of k paths of total length L, put A=product [length-1], B=product [length]. The equal/unequal transfer matrix has eigenvalues

    (-1)^(L+k+1) z^(k-L-1) (B-zA),
    (-1)^(L+k+1) z^(k-L) (B-A),

with multiplicities 1 and q-1. The transfer matrices commute, so closing the cyclic necklace takes the trace of their product: the product of first eigenvalues plus (q-1) times the product of second eigenvalues. The calculation is first justified at positive integer q>=2 and then is a polynomial identity, so also holds at negative x.

For a double bundle set

    A_i=[a_i-1][b_i-1],
    U_i=[a_i][b_i]-z A_i=[a_i+b_i-1]=[c_i+1],
    V_i=[a_i][b_i]-A_i
       =z^(a_i-1)[b_i]+z^(b_i-1)[a_i-1].

For the single link U=1 and V=z^(ell-1). Tracking powers and signs in the trace, and normalizing (-1)^n P_G(x)=(1-z)z^(-n) h(z), gives the exact identity

    h(z)=(U(z)-T(z))/(1-z),
    U=product U_i, T=z^s product V_i.                          (1)

The formula is invariant under every permutation of the double bundles and under swapping the two paths inside a bundle. No graph-isomorphism assumption is made.

Since U_i-V_i=(1-z)A_i, telescoping gives the positive expression

    h=U[s]+z^s sum_(i=1)^5 A_i (product_(j<i) V_j)(product_(j>i) U_j).

It shows h_0=1, nonnegative coefficients, degree exactly d-1: the first summand has degree S+s-1 and each nonzero correction has degree S+s-2. In particular for z in [0,1), 0<=T/U<=z^s<1. The argument includes a_i=1, when A_i=0 and V_i=U_i, and arbitrary short or long individual paths.

## 2. Two equivalent signed moment tangents

For any positive polynomial W at real z>0 with nonnegative coefficients, let mu_W and v_W be mean and variance of the coefficient index under probabilities W_j z^j/W(z). Product polynomials add means and variances. Write g=z/(1-z), r=T/U, Delta=mu_T-mu_U, where mu_T=s+sum mu_(V_i), v_T=sum v_(V_i). Differentiate (1), or differentiate the log of U(1-r)/(1-z). Since z d/dz mu_W=v_W and z d/dz r=r Delta, the mean and scaled logarithmic curvature are exactly

    mu_h=g+mu_U-r Delta/(1-r),
    F=L''(x)/z^2
      =mu_h+v_h-d-(1-z)^(-2)
      =mu_U+v_U-d-1
         +r/(1-r)(v_U-v_T-Delta)-r Delta^2/(1-r)^2.           (2)

The first expression for F follows by differentiating log((-x)z^(-d)h) and using dz/dx=z^2. The cancellation in (2) uses the geometric-law identity g+v_geom=(1-z)^(-2)-1.

For a real interval [a,b] within [0,1), fix one pivot t for both endpoints. Put gap=(1-z)^(-2)-(1-a)^(-2) and

    B_W=mu_W+v_W-d-1+(mu_W+g-t)^2+gap,  W=U,T.

Then direct application of the quadratic tangent to the signed decomposition (1), using the geometric law, yields

    B_U-r B_T=(1-r)(F+(mu_h-t)^2+gap).                        (3)

Thus either a strictly negative upper bound on the left side of (3), or on the last parenthesis calculated with (2), proves the same endpoint inequality

    E_h[(J-t)^2+J] < d+(1-a)^(-2).                            (4)

At z=0 the formulas extend by continuity: a V_i vanishing there has limiting tilted index a_i-1 and variance 0, and r=0.

For completeness, (4) at both endpoints implies strict negativity on the entire interval, not just at sampled arguments. The interior tilted h-law is convex-order dominated by an equal-mean mixture of the two endpoint tilted laws. Means are nondecreasing by the variance derivative, so the mixture exists. For positive endpoints the mixture's likelihood ratio to the interior law is a sum of two nonnegative exponential functions of J, a convex function of J. Hence the signed difference of the two probability masses is nonnegative in the tails and nonpositive in the middle. Subtract an affine chord of any convex test function through the crossing positions; total masses and means agree, so the convex expectation is larger under the endpoint mixture. The endpoint-zero case follows by continuity. Apply this to (J-t)^2+J. At interior z, mu_h+v_h <= E_h[(J-t)^2+J] < d+(1-a)^(-2) <= d+(1-z)^(-2). Therefore F<0. Both endpoint comparisons are strict.

At z>=23/24 no computation is needed: the support of h lies in [0,d-1] and d<=49, so E J<=d-1 and Var J<=(d-1)^2/4<=576. Thus F<=-1+576-(1-z)^(-2)<=-1.

## 3. Complete grouped length and continuous interval certificate

The order restriction is exactly S+ell<=45. Each c_i>=1 and c_i<=40, ell>=1. Sort c_1<=...<=c_5. For each sorted cap vector and ell satisfying the restriction, all double-bundle splits are represented by the independent integer box

    1<=a_i<=floor((c_i+2)/2), b_i=c_i+2-a_i.

This includes every multiset of pairs; a box may redundantly represent permutations of equal-cap bundles. The checker recursively generates all sorted cap vectors and all allowed ell; no individual length cutoff or heuristic pruning occurs.

At rational endpoints p/4096, local U_i, V_i raw moments of degrees 0,1,2 are exact integers with common denominator 4096^c_i. The V_i coefficient at j is 1_(j>=a_i-1)+1_(b_i-1<=j<c_i). Exact rational normalized means, variances, ratios V_i/U_i, powers z^s, g and (1-z)^(-2) are enclosed by rounding outward on the integer scale W=2^32 using arbitrary-precision integers. All subsequent operations are interval addition, subtraction, multiplication, division with positive denominator, or exact interval squaring; products and quotients use signed 128-bit intermediates with outward floor/ceiling. The enclosing ranges over a split box are obtained by taking the hull of the local ranges for its permitted splits, multiplying ratios and adding means and variances. No correlation assumption is used. On an interval the common pivot is the midpoint of the hull of the two endpoint mu_h enclosures (rounded to a scale-W integer); any fixed real pivot would be valid. Accept only if the minimum of the two upper bounds in (2)-(3) is strictly negative at each endpoint.

All real intervals begin at 0 and end at 3926/4096>23/24. If a box/interval cannot yet be certified, bisect the real interval when its numerator width exceeds 16; otherwise bisect the longest nontrivial integer split range, or bisect the interval further if all splits are fixed. Both children are required to pass. An unresolved unit-width fixed box aborts, never counts. The high-z support bound covers the remaining axis.

For arithmetic safety, z<=3926/4096<0.959 gives g<24 and (1-z)^(-2)<600. The ratios are in [0,1] and r<=z^5<0.812; after six outward products the interval upper endpoint is below 0.813 and its lower endpoint is nonnegative. Hence 1-r>0.187 even with rounding. The aggregate means are in [0,44] and [0,49], respectively, and aggregate variances at most 49^2/4+1 after rounding. The enclosing mu_h and pivot have magnitude below 400; the squared deviations and other intermediate real-scale expressions are bounded by 10^7 by these inequalities. Scale-W additions therefore fit signed 64-bit, and the scaled multiplication/division numerators fit signed 128-bit. The code checks positive divisors, interval order, local exact integer ratios, and quotient range; keep assertions enabled.

Actual local full run (C++17 with Boost.Multiprecision, no special CPU instruction requirement):

| Quantity | Count |
|---|---:|
| Sorted cap / singleton-length groups | 128,769 |
| Nodes | 41,922,111 |
| Accepted leaves | 21,025,440 |
| Real-axis bisections | 4,236,253 |
| Integer split-box bisections | 16,660,418 |
| Cached rational endpoints | 65 |
| Maximum recursion depth | 20 |
| Minimum accepted grid numerator width | 15 |
| Largest accepted scaled upper bound (minimum of the two sign-equivalent tests) | -408 |
| Unresolved | 0 |

An independent multiset generating-function DP verifies all 40 per-order group counts: take the coefficient of Y^5 in product_(c=1)^40 (1-Y X^c)^(-1), and allow the single length ell from 1 through 45-S. Replacing the exponent -1 by -floor((c+2)/2) counts the 45,502,257 unordered double-bundle multisets paired with singleton lengths. The latter is not a graph-isomorphism count: differently ordered bundles can give different graphs, but their polynomial (1) is the same. The independently written Python checker also performed 720 direct proper-coloring checks (literal assignments of the six hub colors and path walk recurrences, not the trace) and 960 exact rational moment/tangent identity checks, on 240 seeded profiles, all PASS. The diagnostics are not a substitute for the exhaustive interval proof.

Reproduce from the problem's sims directory:

    g++ -O3 -std=c++17 rank6-necklace-all-agent36.cpp -o necklace
    ./necklace > necklace.log
    python3 rank6-necklace-check-agent36.py necklace.log

Exact executed C++ blob 8c0236bcdcb6c12eb9e54d84b622d6121920a6a1, SHA256 3814c779c14d32ca622bc55b8fae5c78f137ff6781e6aaf7530ff64a7c114740; Python blob aa39e69ec105106e2e673a234cfc0be18e6292e0, SHA256 d59bae0c8cf8083402c9e5a18bfe3aabd69fb9eff90e7fcec7a5a8f3085ac7a2; [complete per-order output](rank6-necklace-all-agent36.log) blob 1eb7ee5a1a1b2e0ef3961723e30ee8787da36448, SHA256 f588f9769b9f013923fbabfb9226f86c4a526856197e4dcb6406150abc6b37a7.

## 4. Strict enlargement of the residual exclusion

The six-link kernel is 2-connected, and every edge cut crosses at least two links, of which at least one is doubled. Hence no 2-edge cut remains and its eleven paths are distinct series classes. For an explicit order-50 profile take ell=1, four pairs (5,6), and one pair (4,6). It has a length-one class, ten lengthened paths, all lengths <=21, and every cycle has length at least 10. Consequently it survives the previous minimum-class, sparse, and ordered-four/five total-length necessary filters. There is no clique separator: the graph is triangle-free, has no cut vertex, and removing any adjacent pair of vertices leaves the remainder connected (each interior path fragment attaches to a remaining hub, with the remaining hubs joined through the other cyclic links; for the two singleton endpoints remove the adjacent hubs and use the opposite chain). In particular no positive-rank clique split exists. Each cycle is either a double-bundle cycle or a full ring cycle selecting one path in each bundle. Any local cycle and full ring cycle share at least four edges, so a compatible ordered basis cannot contain both types. The five local cycles alone do not form a rank-six basis, and any three ring cycles have a pair sharing a whole doubled-link path. This excludes a full ordered-cycle basis. The profile therefore lies in the displayed residual region, not merely an already-excluded subclass.

Adding tree edges multiplies the signed chromatic polynomial by (1-x) for each edge and adds -1/(1-x)^2 to its logarithmic second derivative; hence cannot create a counterexample. More generally, every rank-six series-reduced cyclic necklace with at least six hubs has exactly the above kernel: a link of multiplicity one can occur at most once (two such links give a 2-edge cut), and the sum of excess link multiplicities is five. Thus all other necklace kernels have at most five hubs, covered by the existing low-signature theorems. The present result supplies the remaining high-signature necklace exclusion.

This is one complete new kernel class, not the unrestricted rank-six theorem or a new counted original problem. A useful next route is to extend the transfer to arbitrary series-parallel two-terminal networks with two or more interacting separators, exploiting the positive decompositions before the continuous sign test. Independent review and scoped external priority remain open.
