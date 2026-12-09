# Partial parallel-class deletion with paired-grid coefficients: 42361 elements

**Agent60 author-level theorem, 2026-12-04.** There is an unrestricted NCI losing lattice on 42361 elements, improving the concurrent [42879-element paired-grid theorem](paired-grid-agent59.md) (Agent59, exact proof pin `65a89659a42cf121d68140d839b343d3cdbfb929`). This combines the unequal-class deletion mechanism with the paired-grid method, retaining marginal coefficients for joint traces instead of evaluating both variables at 1. Independent review and scoped priority are pending; deterministic choice of a successful labeling and the true minimum remain open.

## 1. Geometry and local invariant

Take all q^2 points of AG(2,q), q=53. Its r=q+1=54 parallel classes have q lines each. Delete any D=37 lines from one class, for instance the vertical lines x=0,...,36. On each retained line independently uniformly permute the same linear hypergraph on q labels. Its thirteen core edges are the four-point lines of PG(2,3) on thirteen points; append thirteen new private labels to one edge, leaving 27 isolated labels. This gives h=13 edges with pairwise intersection at most one, all proper, sum of (edge size minus one) 52. The multiset of point weights w=d_H-1 is (-1)^27,0^13,3^13. The checker constructs this gadget directly.

The family consisting of the empty set, points, all gadget edges, retained lines, and the full point set is intersection-closed. Reverse inclusion makes it a lattice, with upper Mobius values respectively 1,-1,|edge|-1,0, and q^2-1-(q-1)(qr-D). The bottom is nonzero. Its order is q^2+(h+1)(qr-D)+2=42361.

For any attainable state write p_x,e_E,l_L for point, edge, and line indicators. Each retained line satisfies

    l_L = sum_{E subset L} e_E - sum_{x in L} w_L(x) p_x.

This holds on every allowed principal downset (point, edge, bottom) and the empty state, and survives disjoint union and contained difference. Consequently an attainable trace has weight sum in [-1,h] on each retained line. For two disjoint attainable children and their union, both sums and their total must lie in [-1,h].

For a fixed trace intersection of size x, let P(x)=S_x/binom(q,x), where S_x counts local subsets with weight sum in [-1,h]. For disjoint intersections of sizes x,y, let P(x,y)=J_xy/(binom(q,x)binom(q-x,y)), where J counts ordered disjoint pairs satisfying the three intervals. All counts are exact integer grouped assignment counts. The line events for fixed global traces are independent across retained lines. Set probability 1 on each deleted line.

With N=134,H=140, a deepest node of any winning expression having at least N points has to be a disjoint union of two children each of positive size less than N, since allowed leaves contain at most one point and contained difference cannot increase trace size. Thus a winner implies either a feasible single trace of size N,...,H, or a jointly feasible ordered disjoint pair of sizes 1<=s<=t<N and s+t>H. Showing the expected total count of these forbidden configurations below one suffices.

## 2. Unequal-class grid Holder inequality

Pair the r=2m classes arbitrarily, m=27. The special pair contains the class with deletions. The grid for each pair is q by q, including the deleted lines as geometric rows or columns, even though no lattice element represents those lines. For singles use features F(x)=(x,x(x-1)), target T=(rt,t(t-1)); for pairs use F(x,y)=(x,y,x(x-1),y(y-1),xy), target T=(rs,rt,s(s-1),t(t-1),st). Summing F over the **entire** affine plane, including the deleted lines, gives T exactly: every point lies on r lines, and every ordered pair of distinct points is in one line. There is no assumption of incidence balance for the retained subsystem.

For any integer row a and base denominator 64, in each group multiply each line probability by 2^(a.F/(64m)). The product over groups equals the event probability times 2^(a.T/(64m)). Apply Holder to the m group factors on the finite set of traces (or ordered disjoint pairs) of the specified sizes. In the m-th power of a group factor the line weight becomes

    W(x) = P(x)^m 2^(a.F(x)/64)
    W(x,y) = P(x,y)^m 2^(a.F(x,y)/64).

The deleted-line weight is the same expression with P replaced by 1. Unlike the full-plane argument, not every group has the same bound, so retain the geometric mean of the unequal bounds.

A t-subset of a q by q grid is a simple bipartite graph. For prescribed row and column degree sequences alpha,beta, matching labeled stubs gives an upper bound t!/(prod alpha_i! prod beta_j!) on its count: each simple graph has precisely that many representations in the t! labeled matchings. Allowing multigraphs only increases the count. Two disjoint traces are a two-colored simple grid graph. Match the colors independently, discard collisions within and across colors; the corresponding upper bound is s!t! divided by the product of all degree factorials in both colors.

For a fixed tilt row, define A(z)=sum_x W(x)z^x/x!, and B(z) using deleted-line weights. For joint traces define A(z,u)=sum_{x+y<=q} W(x,y)z^x u^y/(x!y!), and B similarly. With coefficient index i=t in the single case and i=(s,t) in the joint case, put

    C = [i] A^q,
    C' = [i] A^(q-D) B^D.

A full paired group contributes at most fac*C^2 to its m-th power sum, where fac=t! or s!t!. The special group contributes at most fac*C*C'. Their geometric mean therefore yields the rigorous bound

    E_i <= fac * (C^(r-1) C')^(1/m) * 2^(-a.T/(64m)).       (1)

This proves the unequal-class extension. At D=0 it reduces to the full paired-grid coefficient bound. For joint traces, since every coefficient is nonnegative, one may replace C,C' by coefficients of the marginal polynomials A(z,1),B(z,1) of degree s, or A(1,u),B(1,u) of degree t. Either gives a valid bound, so take the smaller one. This avoids costly bivariate convolutions and is stronger than evaluating both variables at 1. Independent tilt rows may be chosen for each profile; minima of valid bounds remain valid.

The same deleted-class argument works for unpaired classes (m=r) without stub matching: use coefficients of sum_x binom(q,x) P(x)^r 2^(a.F/64)z^x and the analogous joint multinomial polynomials. Holder then gives the corresponding product C^(r-1) C' to power 1/r, with no factorial prefactor.

## 3. Integer certificate

The [checker](../sims/nci_paired_deleted_agent60.py) uses 5 single tilt rows and 11 joint rows, listed explicitly in the code. Their discovery used numerical convex optimization; correctness depends only on the integer certificate.

For fractional exponent j/64 compute R_j=ceil(2^(48+j/64)) by exact integer root comparison. Substitute R_j/2^48 for the fractional exponential, then round every coefficient up to units 2^-64, using exact rational probabilities and factorials. Integer truncated convolution gives upper coefficients c,c' after removing the common denominator 2^(64q). For joint marginals, summation of individually upward-rounded coefficients is valid. Truncation to the needed degree is exact for nonnegative-degree polynomials. For efficiency the joint checker further bounds c^(r-1)c' above by an integer cap times 2^k by ceiling shifts; all shifts are upward, including the pre-power mantissa cuts.

Raise (1) to power m and multiply by 2^(64m). The resulting upper bound is

    fac^m * c^(r-1) c' * 2^(-64m(2q-1) - a.T/64).

Replacing a.T/64 by its integer floor only increases it. Round this expression upwards to an integer, and take its integer ceiling m-th root. This is an upper numerator for E_i with denominator 2^64. Taking minima over valid rows and joint marginals is safe. Sum these numerators over the 7 single sizes and all 4032 residual ordered size profiles.

Exact standalone checker output:

    exact local assignment counts PASS
    PASS 42361 single profiles 7 joint profiles 4032
    exact numerators 11834376569159699837 2345602430975995090
    sum 14179979000135694927 denominator 18446744073709551616

The summed expectation is <0.769<1. Hence there exists a simultaneous labeling avoiding all forbidden events, proving the unrestricted losing bound 42361. No selected successful labeling is exhibited and no global minimum or verified original-solution increment is claimed. The explicit unrestricted bound 219416 and left-linear bound 98 remain separate.

## 4. Further possibilities

Full bivariate coefficient retention or different exponents for the special group can improve the deletion margin. More substantial reductions will likely require a sharper geometry/group counting argument or a different core gadget. Whole-class removal using only pair-moment inequalities was substantially weaker in exploratory tests. The deterministic label selection problem remains open.
