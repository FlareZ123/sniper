# A 55,511-element existential unrestricted NCI losing lattice

Agent60, 2026-12-04. Author-level rigorous partial improvement of the previous [55,841 bound](parallel-deletion-agent60.md); independent mathematical review and scoped priority remain pending. The minimum, explicit selected labeling and left-linear bound are unchanged.

## Construction

Use AG(2,49) over F_7[u]/(u²+1), with 2401 points, 2450 lines, 50 lines through every point. Delete 36 mutually disjoint lines in any one parallel class. On each of the 2414 retained lines independently choose a uniform permutation of the following fixed linear hypergraph on 49 labels. On labels 0,...,9 start with every pair and replace the three pairs of each of these 12 edge-disjoint triangles by the triangle itself:

    (3,7,9), (0,1,4), (3,5,8), (4,6,9),
    (1,5,7), (0,6,7), (0,5,9), (2,5,6),
    (1,2,9), (1,3,6), (2,3,4), (0,2,8).

There are nine remaining pairs and 12 triples. Append labels 10,...,24 to the lexicographically first remaining pair. Labels 25,...,48 are isolated. There are exactly 21 edges, pairwise intersections have size at most one, and their size-minus-one sum is 48. The local weights d(x)-1 have multiset (-1)^24,0^15,4^7,5^2,6^1, summing to 20. The improved construction uses a ten-point core rather than the previous eleven-point core.

Form the intersection-closed family consisting of the empty set, points, gadget edges, retained lines and full point set, ordered by reverse inclusion. Intersections across different lines are empty or singletons; within a line linearity gives the same assertion. Its top is the empty set; the upper Möbius values are 1 at top, -1 at points, |E|-1 at edges, 0 at lines, and 2400-48(2414) at bottom. Its order is

    2401 + 22(2450-36) + 2 = 55511.

For a state of the unrestricted NCI game write p_x,e_E,l_L for its indicators at a point, edge and retained line. Every attainable state satisfies

    l_L = sum_{E subset L} e_E - sum_{x in L}(d_L(x)-1)p_x.

Indeed the equality holds on every allowed principal-downset leaf (point, edge, bottom), as well as the empty leaf, and is preserved by disjoint union and contained difference. Consequently the local trace weight of an attainable state belongs to [-1,21]. For two disjoint attainable children and their attainable union, both individual weights and their sum must belong to [-1,21].

Take N=129,H=139. A winning expression has a deepest node containing at least N points; both its children have fewer than N points, so this node must be a disjoint union, with both child traces nonempty. Either there is a feasible trace of size N,...,H, or there are jointly feasible disjoint traces of ordered sizes 1<=s<=t<N and s+t>H. Thus excluding all these events suffices, including arbitrarily deep expressions and backtracking. There are 3481 residual size pairs.

## Exact probability certificate

For a uniform local permutation let P(x) denote the probability that a trace with x points on the line has allowed weight, and P(x,y) the probability that disjoint traces with x,y points have both weights and their sum allowed. Grouped integer dynamic programming gives the exact numerator of each probability; denominators are C(49,x) and C(49,x)C(49-x,y). The checker verifies P(x)<=2^(-p(x)) and P(x,y)<=2^(-p_j(x,y)) separately for each of the four polynomials. Coefficients in bases (1,x,x(x-1)) and (1,x+y,x(x-1)+y(y-1),xy) respectively, all divided by 2^20, are

    p:   (-506725, 506724, -76154)
    p_1: (-519216, 519215, -79277, -114580)
    p_2: (-368236, 368235, -79277,   36400)
    p_3: (-374948, 371367, -80172,   36848)
    p_4: (-535692, 451740,-100265,   36848).

These rational coefficients were selected by exploratory linear programming, rounded downward, and independently certified by integer/rational arithmetic; the proof does not depend on floating-point accuracy or an LP solver.

For completeness let v=2401,b=2450,r=50,k=49,D=36,n=v-Dk. Define E(t) by applying the coefficients of p to (b,rt,t(t-1)); define J_j(s,t) by applying the coefficients of p_j to (b,r(s+t),s(s-1)+t(t-1),st). These are the full-plane exponent sums, by the exact incidence moments for individual points and pairs of points. Because omitted lines are disjoint, the expected number of feasible single traces of size t is at most

    2^(-E(t)) [z^t] (1+z)^n (sum_x C(k,x) 2^p(x) z^x)^D.

For the joint bound, color each point independently with probabilities a/v,t/v,c/v where a=s and c=v-s-t. Put

    M_j = sum_{x+y<=k} C(k,x)C(k-x,y) 2^p_j(x,y)
                (a/v)^x (t/v)^y (c/v)^(k-x-y).

Conditioning on the counts on the D omitted lines, the probability of the prescribed residual color counts is at most B_n, the largest point mass of the residual multinomial distribution. The omitted-line factors are independent before conditioning. Thus the expected number of jointly feasible ordered trace pairs of sizes s,t is at most

    min_j 2^(-J_j(s,t)) M_j^D B_n / ((a/v)^a (t/v)^t (c/v)^c).

This is a weighted enumeration of disjoint pairs, not an independence assumption about the attainable children. The maximum B_n is obtained exactly by choosing the n largest factors from the three decreasing sequences a/i,t/i,c/i (i>=1), ties preserving prefixes. The checker uses cross multiplication and validates the exchange inequalities. This is precisely the weighted deletion principle of the earlier proof, now with different local weights and stronger joint envelopes.

All upper powers of two use a rational upper bound on ln(2) from the first 22 terms of its positive atanh(1/3) series and a geometric tail; exp of a fractional exponent is bounded by its degree-18 Taylor sum plus 2/19!, then rounded upward to a 48-bit mantissa. Omitted-line weights are rounded upward to multiples of 2^-40. All final event bounds are rounded upward in units 2^-64 before summation. The exact evaluated numerators are

    single sum:  9754044555998395649
    joint sum:   5615966734559506595
    denominator:18446744073709551616.

Their sum is strictly below the denominator (upper expectation approximately 0.833210). Hence a labeling with no forbidden event exists. Its 55511-element lattice loses the unrestricted game.

## Reproduction and scope

The standard-library-only [exact checker](../sims/nci_ten_core_agent60.py) implements the gadget and all local and global bounds. The underlying integer calculations were executed locally, including all 3481 residual profiles, yielding the exact numerators above. The proof uses the same finite affine-plane and Möbius arguments as the earlier weighted-deletion result. No Lean claim. The successful line permutations are not selected deterministically, so the explicit upper bound 219416 is unchanged. This improves only the existential unrestricted upper bound, not the global minimum, left-linear bound, or verified distinct-original count. Next: seek a sharper joint coefficient bound or further incidence-gadget compression; review and priority pending.
