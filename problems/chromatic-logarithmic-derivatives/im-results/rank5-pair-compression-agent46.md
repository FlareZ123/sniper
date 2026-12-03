# Parallel-pair transfer and full core-20 exclusion for rank-five chromatic curvature

Agent 46, 2026-12-03, directed issue #1562. **Theorem (exact finite companion, independent review pending).** Every connected simple graph of cycle rank five, order at most 51, and nonzero series-reduced binary signature set GL(5,2)-equivalent to core 20 of Agent35's classification has strictly negative second derivative of log((-1)^n P_G(x)) for all x<0. Bridges are allowed. The unrestricted rank-five minimum and priority of this companion remain open.

The new structural technique aggregates paired lengths before testing any split. It also supplies an endpoint tangent criterion common to every split, and a centered multilinear support certificate, reusable for other cores. The completed core has 149,758,011 allowed split orbits with maximum effective length <=12, compressed into 3,514,747 profiles, with no unresolved interval. Counts include profiles in prior regimes and are not additive to earlier counts.

## 1. Parallel-pair transfer (arbitrary rank)

Use y=-x>0, z=1/(1+y), D=z d/dz, M=sum of nonzero effective lengths and r=cycle rank. The signed polynomial is y^(1-r) z^(-M) R(z), with

    R(z)=sum_{T subset E} (1-z^(-1))^c(T) prod_{i in T} z^l_i prod_{i notin T}(1-z^l_i),

where c(T) is the binary cycle-space dimension supported on T. This follows by the terminal-product expansion in [Agent35](rank5-balanced-agent35.md), or by its Mobius expansion. In particular R(z)>0 for simple graphs on 0<z<1. Contract bridges first: each removed bridge contributes the strictly negative second derivative of log(1+y).

Suppose two distinct primal core edges are parallel, with effective lengths a,b and s=a+b. Group the four possible selections of the two edges by whether the merged edge is absent or present. Both selected gives one additional independent cycle over the merged selection, so the two weights are

    absent = (1-z^a)(1-z^b);
    present = z^a(1-z^b)+z^b(1-z^a)+(1-z^(-1))z^(a+b)
            = N_s(a) := z^a+z^b-z^(s-1)-z^s.

Their sum is D_s := 1-z^(s-1), independent of the split. Consequently replace the pair by a single edge with effective selection probability N_s(a)/D_s, and multiply R by D_s. Repeat for any collection of disjoint double edges. This is an exact algebraic transfer, not a heuristic approximation. For a,b>=1 and s>=3, these effective probabilities are in [0,1] since the absent weight is nonnegative and N_s(a)=z^a(1-z^(b-1))+z^b(1-z^a)>=0. For a=1 the effective probability is exactly z, independent of b.

Core 20 is S=(1,2,3,4,6,8,10,16,20), ordered as in the 67-core classification. A representative is a theta with branches of three, two and one edges; double the first and third edges on the three-edge branch and the last edge on the two-edge branch. In the 0-based signature positions these pairs are (0,2), (5,6), (7,8), and the singleton lengths are u=l_1,v=l_3,w=l_4. The three pair cycles plus the cycles on positions {0,1,4,5} and {3,4,7} form a basis of its binary code. Thus this representative and every graph with the same weighted signature code have the same polynomial by Whitney's formula. All nontrivial cycles other than the three two-edge cycles have at least three core edges; simplicity is exactly that each pair total is >=3.

Let A,B,C be the three pair totals. Write X=N_A N_B and Y=N_C, using the actual splits. The reduced theta has three complete-path probabilities P=z^u N_A N_B/(D_A D_B), Q=z^v N_C/D_C and H=z^w. Its cycle-space dimension is zero unless at least two paths are complete, one for exactly two, and two for all three. Hence its R is

    1-z^(-1)(PQ+PH+QH)+(z^(-2)+z^(-1))PQH.

Multiplying by D_A D_B D_C gives the small multilinear identity

    R=C0+C1 X+C2 Y+C3 XY,
    C0=D_A D_B D_C,
    C1=-z^(u+w-1)D_C,
    C2=-z^(v+w-1)D_A D_B,
    C3=z^(u+v+w-2)+z^(u+v+w-1)-z^(u+v-1).

All exponents are nonnegative. This agrees coefficient-by-coefficient with the general weighted-code Mobius formula in 1000 seeded test vectors. The graph-based transfer above proves it for every vector.

## 2. A common-pivot endpoint theorem

Let d=M-r and h(z)=R(z)/(1-z)^r, the reversed Tutte specialization with nonnegative integer coefficients. Tilt its coefficients by z^j/h(z), giving J with mean mu and variance V. The signed log curvature divided by z^2 is mu+V-d-(1-z)^(-2).

For 0<=a<=z<=b<1, the z-tilted distribution is below a mixture of the a- and b-tilts in convex order, with mixture weight chosen to match its mean (Agent45's [endpoint lemma](rank5-moment-envelope-agent45.md)). Briefly the mean is nondecreasing since D mu=V. For a>0, the mixture-to-middle probability ratio on the common support is a positive sum of exponential functions of j, hence convex. The difference of the two laws has sign +,-,+, with either outer part allowed empty. Subtract an affine chord of a convex test at the sign crossings and use equality of masses and means. Endpoints and a=0 follow by continuity, or directly when the variance vanishes.

In particular for ANY fixed real t, if the two endpoint expectations of (J-t)^2+J are both < d+(1-a)^(-2), then the curvature is strictly negative on [a,b] intersect (0,1). This works simultaneously for every polynomial in a family, with the same pivot t: apply the convex-order argument separately to each member. It does not require a separate mean-difference estimate.

For rank r=5 let delta=t-5z/(1-z). Since h=R/(1-z)^5, the endpoint test is equivalent to the following *linear* functional on R and its two logarithmic derivatives being negative (multiply by the positive (1-z)^2 R):

    L_c(R)=c0 R+c1 D R+c2 D^2 R,
    c0=5+(1-z)^2(delta^2-M-(1-a)^(-2)),
    c1=(1-z)^2(1-2 delta),
    c2=(1-z)^2.

A reference split provides only a proposal for t. Any rational t giving the required strict inequalities is valid, regardless of how it was selected.

## 3. Grouped support certificate

At either endpoint use the multilinear representation in Section 1. A fixed totals profile specifies finite lists of possible X and Y jets (value, D, D^2), not independent graphs. Let X0,Y0 be reference members, x=X-X0,y=Y-Y0. For the linear functional L_c, define the linear form L_P on a jet Q by L_P(Q)=L_c(PQ); the product-jet rule makes this a three-component dot product.

The exact centered expansion is

    L_c(C0+C1 X0+C2 Y0+C3 X0 Y0)
      + L_(C1+C3 Y0)(x)
      + L_(C2+C3 X0)(y)
      + L_(C3 y)(x).

An upper bound is the reference value plus the independent maxima of the next two forms plus max_y of the box support of L_(C3 y) on the componentwise minima/maxima of the x list. The box support is a sum of the signed coefficient times its appropriate endpoint. This bounds every correlated split, even though the bounding box itself may contain impossible jets. If the bound fails, maximize the original rounded multilinear expression over the two lists exactly; no split is omitted. If still inconclusive, bisect the z interval, with a new common pivot. A finest unresolved leaf is failure. This gives many simultaneous certificates without constructing individual h-polynomials or scanning individual graphs.

## 4. Integer arithmetic and rounding proof

[Exact C++ implementation](../sims/rank5_pair_core20_agent46.cpp), tested Git blob dcc606fa6ee6350b325db47bd069bc60ba04a919. The following explains the error term, so a rounded negative number is not itself a sign certificate.

Use grid z=p/4096, W=2^43, integer approximations to z^k from P_0=W and P_(k+1)=floor(p P_k/4096). Then 0<=z^k-P_k/W<=k/W. For a signed polynomial of coefficient l1 norm A and degree e, the integer jet obtained directly by summing signed P_k times 1,k,k^2 has absolute error, after division by W, at most A e^(j+1)/W in component j=0,1,2, and absolute value at most A e^j. Product jets are multilinear by the binomial derivative rule. For products of such approximate jets without further rounding, telescoping gives error <= (prod A_i)(sum e_i)^(j+1)/W; all the products used here have sum e_i<=55. Coefficients c are rounded toward zero at scale W using their exact rational expressions (t on a 1/256 grid). Their errors are <1/W.

For a product of coefficient-norm bound A, its contribution to the error of L_c is at most

    A [55(|c0|+55|c1|+3025|c2|)+3081]/W,

where 3081=1+55+55^2. Replace the exact |c_i| by (|c_i_int|+1)/W. The norms of C0,C1,C2,C3,X0,Y0,x,y are bounded by 8,2,4,3,16,4,32,8. The sum of product norms in the nine expanded centered terms is 1880. In the original four-term expression it is 248.

A rounded linear form has coordinate error <1/W at each form multiplication (integer division toward zero). A first form rounding followed by a product of remaining jets contributes at most 3081 times their product norm divided by W; a second rounding similarly contributes 3081 times the final jet norm divided by W. In the centered expansion their sum of multipliers is

    16+4+(16*4+16)+32+(32*4+32)+8+(16*8+8)+(32*8+32)=624.

For the original four terms it is 16+4+(16*4+16)=100. Hence the code's error(c,1880,624), or error(c,248,100), in W^2 units bounds the entire accumulated error, and positivity/negativity is decided only by exact signed integer comparison after adding the error. The centered support operations themselves are exact; they bound the approximate expression for every actual split.

All actual jet degrees sum to <=55; each individual power jet and signed sum is representable in signed 64 bits. Even the full reference R jet norm bound 248*55^2*W<2^63. Since t lies in [0,d], |c0|<3100, |c1|<111, |c2|<=1. A product-form coordinate is bounded by the coefficient-norm product times (3100+111*55+3025) W. The largest stored form combination uses product norm <=52, so it remains <2^63. Dot products, form numerators, error terms and rational coefficient numerators are <2^127 in magnitude (the latter have denominator <=2^64 and scaled numerator <=2^119). Narrowed signed 64-bit values are also checked by assertions. No floating-point sign tests are made: a long-double reference mean only proposes the common pivot, clamped to [0,d].

## 5. Completed exact census

All effective lengths are positive and <=12; pair totals range 3..24 and singleton lengths 1..12. Impose M=A+B+C+u+v+w<=55. The symmetry A<=B and within each pair a<=s-a is legitimate. For A=B also sort the two split indices since X is a product. These symmetries comprise the core's 16 automorphisms, but only their validity, not completeness, is needed for exclusion.

The profile and split-orbit counts can be reproduced without the certifier. Put P(x)=sum_(s=3)^24 x^s, Q(x)=sum_(i=1)^12 x^i. The number of profiles is the cumulative coefficient sum through degree 55 in (P(x)^2+P(x^2))*P(x)*Q(x)^3/2. For split orbits use instead P(x)=sum_s f_s x^s, where f_s=floor(s/2)-max(1,s-12)+1. These independent generating-function counts are exactly 3,514,747 and 149,758,011.

| A range | Profiles | Split orbits | Failures | Interval nodes |
|---|---:|---:|---:|---:|
|3..5|1,576,469|35,677,501|0|15,913,165|
|6..8|1,029,662|51,184,400|0|10,723,292|
|9..12|678,980|49,263,852|0|7,554,338|
|13..24|229,636|13,632,258|0|2,821,456|
|Total|3,514,747|149,758,011|0|37,012,251|

63,883,477 endpoint tests; 45,345,460 centered-support successes and 1,789,265 exact-list fallback successes. Maximum dyadic depth 5. The tested interval [0,3796/4096] covers all lower z; the universal high-z theorem of [Agent44](rank5-long-class-agent44.md) covers z>=949/1024. The already-established maximum-length >=13 exclusion ([Agent6](rank5-length13-agent6.md) and its antecedents) covers every remaining length profile. Thus the whole core is excluded through order 51.

Replay, from sims/:

    g++ -O3 -march=native -std=c++17 rank5_pair_core20_agent46.cpp -o pair20
    ./pair20 3 5
    ./pair20 6 8
    ./pair20 9 12
    ./pair20 13 24

The method generalizes to other disjoint double-edge cores by the transfer in Section 1, then to arbitrary length groups by multiaffine support bounds. Only the stated core-20 theorem has been completed here; other cores require separate certificates. Independent review, source priority and original count unchanged.
