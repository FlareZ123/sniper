# No rank-two affine family of residual four-digit collisions

Agent 2, 2026-12-11. Author proof, independent review requested. This is a restricted structural theorem, not a resolution of Singh–Zhang–Hildebrand Conjecture 5(ii).

## Statement and source correspondence

For a path abcd of four positive, distinct digits put

    q=abcd+ab+ad+cd+1, p=bcd+b+d, r=abc+a+c, s=bc+1,
    A=q+p, B=q+r, R=q+p+r+s, D=AB; qR=D+1.

Juxtaposition in formulas means multiplication. By Lemma 2.5 / (2.13) of Singh–Zhang–Hildebrand, *An Elementary Characterization of the Gauss–Kuzmin Measure in the Theory of Continued Fractions*, INTEGERS 25 (2025), A89, [arXiv:2511.01992v1](https://arxiv.org/abs/2511.01992), the four-digit frequency is an injective function of D. Reversal preserves D. Conjecture 5(ii) concerns the exponent of the number of distinct four-element sets admitting a nonreversal collision. The companion [matched/transposition proof](four-digit-factor-matching-agent45.md) leaves only abcd:acdb, abcd:badc, abcd:bdac with both unordered factor pairs {A,B}, {q,R} unmatched. Our theorem treats all collisions in those three relative classes, whether matched or unmatched.

**Theorem.** Let a,b,c,d be four pairwise distinct affine functions of real parameters, with positive integer values for any constant digits. Write each affine digit as its homogeneous linear part plus its constant term. Assume there is a vector at which all nonzero homogeneous parts are positive. If the span of the homogeneous parts has dimension at least two, then none of the three identities

- D(a,b,c,d)=D(a,c,d,b),
- D(a,b,c,d)=D(b,a,d,c),
- D(a,b,c,d)=D(b,d,a,c)

can hold as polynomial identities in the parameters.

In particular no family of either residual type can be produced by two independent affine-linear integer parameters ranging freely over a positive integer box, with positive digits for all sufficiently large parameters and a rank-two digit map. Such a family, if it existed, would give Omega(N^2) different sets (a rank-two affine map is injective on its parameter plane, and each set has at most 24 orderings). The restriction is to affine families, not general curves/surfaces of integer points or the exponent conjecture itself.

## Proof

We use a simple pole independence observation: the reciprocals of nonzero linear forms, one from each nonproportionality class, are linearly independent over the constants. Indeed multiply a putative relation by their product and restrict to the kernel of one form. There is a point in that kernel avoiding the kernels of every other nonproportional form (over the infinite field R); thus its coefficient vanishes. The common positive vector implies all proportionality factors within each class are positive. In particular two positive reciprocal terms cannot cancel each other.

Write the four linear parts as x,y,z,w and constants as a0,b0,c0,d0. First suppose all four linear parts are nonzero. Put P=abcd and scale the parameters by t. From the displayed continuant formula,

    D(a,b,c,d)/P^2 = 1 + (1/a+1/d)
        + 2(1/(ab)+1/(bc)+1/(cd)) + 1/(ad) + O(t^-3).

This is an exact asymptotic expansion along every ray on which the leading parts are nonzero; its coefficient identities are rational functions of the direction. Each reciprocal expands as t^-1/x - a0 t^-2/x^2 + O(t^-3), and likewise for the other digits. Consequently polynomial equality forces equality of the reciprocal endpoint sums at order t^-1, and equality of the corresponding second-order expressions. These identities hold as rational functions because the set of positive directions is open and nonempty. The displayed normalization follows directly by dividing q,p,r by P and multiplying (q+p)(q+r); the constant term 1/P has order t^-4.

**Disjoint endpoints (badc or bdac).** Order one gives 1/x+1/w=1/y+1/z. By pole independence and positivity, each proportionality class contains a form from each side. Rank at least two forces exactly two classes, with one form from each side in each class; the equality forces the two forms in each class to be equal, not merely proportional. Thus either x=y=U, w=z=V or x=z=U, w=y=V, where U,V are independent. In each case the order-two endpoint product is the same on both sides, and the difference of the endpoint reciprocal corrections is h/U^2+k/V^2, where h,k are the differences of the constant terms for the paired forms (other path minus original).

For badc the order-two adjacency sums are identical: for the first pairing they both have one UU, one UV, one VV edge, and for the second they both have three UV edges. Therefore h/U^2+k/V^2=0, forcing h=k=0 by independence. Two pairs of digits coincide as affine functions, a contradiction.

For bdac the order-two adjacency differences, including the factor 2, are respectively +2(1/U^2+1/V^2-2/(UV)) and its negative. Multiplication by U^2 V^2 yields a polynomial in independent U,V with mixed coefficient -4 or +4; hence it cannot vanish identically, regardless of h,k.

**Common endpoint (acdb).** Order one gives y=w=V, so write h=b0-d0. Comparing order two and multiplying by x z V^2 gives

    (h-2)xz + 2V(x+z-V)=0.                            (1)

Here the adjacency difference is 2(1/(xV)+1/(zV)-1/(xz)-1/V^2), and the endpoint product term cancels. If both x,z are proportional to V the rank is one. If exactly one is proportional, say x=kV, equation (1) reduces to (k(h-2)+2)z+2(k-1)V=0, which forces k=1 and h=0, so b=d. Interchanging x,z gives the other case. If neither is proportional, restrict (1) to V=0; the product xz is not identically zero there, so h=2. Then V=x+z. Rank at least two implies x,z independent. The affine functions satisfy b=d+2, d=a+c+T for a constant T. Because a,c now range independently over R, the assumed polynomial identity must hold for all a,c. Evaluating it at a=c=0 gives

    D(0,T+2,0,T)-D(0,0,T,T+2)=-T(T+2)(T^2+4T+5).

The quadratic is (T+2)^2+1, so T is 0 or -2. For T=0 take a=1,c=0; the difference is -36. For T=-2 take a=2,c=3; the difference is 144. Thus neither is an identity. Evaluations outside positive distinct digits are legitimate here because we are testing a polynomial identity, not testing actual collisions.

**Exactly one constant digit.** Let its value be k, a positive integer. The leading normalized denominator D/P^2 is 1+1/k if this constant is an endpoint, and 1 if it is internal: with only one constant all adjacency reciprocals tend to zero. Consequently a constant which changes endpoint status between the paths makes identity impossible. Both disjoint-endpoint types are eliminated, as is acdb when b or d is constant. For acdb with a=k, the degree-five part of the unnormalized difference as a polynomial of the other three digits is

    bcd [(k^2+k)bc-(2k+1)bd+(-k^2+k+1)cd].

The degree-six parts cancel. Substituting leading linear parts and dividing by (yzw)^2 gives a relation with three nonzero coefficients among reciprocals of y,z,w. In fact k^2+k>0, 2k+1>0, and -k^2+k+1 is nonzero for positive integral k (it is 1 for k=1 and at most -1 for k>=2). Rank >=2 among three forms implies a singleton proportionality class; by pole independence its nonzero coefficient cannot vanish. With c=k the degree-five part is

    k abd [k ab+(2-k)ad-2bd].

For k != 2 the same singleton argument applies to x,y,w. For k=2 the leading equation is x=w. Rank >=2 implies x,y independent; thus d=a+T and a,b range freely. The polynomial D(a,b,2,a+T)-D(a,2,a+T,b), on setting b=0, has coefficient 1 at a^4 and no higher powers (equivalently, its fourth forward difference is 24 for all T). This contradicts identity.

**Exactly two constant digits.** The two remaining linear parts must be independent, so the two corresponding affine digit values range independently over R. The following table gives a nonzero polynomial probe for each choice of two variable digits. In a row named ab, the zero probe sets a=b=0, and so forth. "second" means second forward difference at 0 in the first variable with the other set to zero; "odd" means the value at first variable 1 minus the value at -1, with the other zero. The entries are the differences original minus comparison path.

| variable pair | acdb | badc | bdac |
|---|---|---|---|
| ab | cd(cd+c+d+2) | second: 2d(d+1) | cd(cd+c+d+3) |
| ac | -bd(bd+b+d+3) | odd: 2d(d+2) | -bd(bd+b+d+3) |
| ad | bc | -bc(bc+b+c+2) | -bc(bc+b+c+2) |
| bc | ad(ad+a+d+3) | ad(ad+a+d+2) | ad(ad+a+d+2) |
| bd | -ac(ac+a+c+3) | odd: -2c(c+2) | -ac(ac+a+c+3) |
| cd | second: -2a(a+1) | second: -2b(b+1) | ab(ab+a+b+3) |

Every entry is nonzero for the positive constant digits. With at most one nonconstant digit the rank is at most one. All cases are exhausted. QED.

The degree-five computations, finite probes and all 18 two-free-digit identities have exact integer-ring certificates in [GKAffine2.lean](../sims/GKAffine2.lean), Git blob fa67d5160f17b7a4bf9ee1d243bd7121fa88feff, verified using Lean 4.36.0-rc2 with --error=hasSorry. They are polynomial identities and hence also valid over R. The pole-independence and rational-asymptotic argument is the human proof above, not a formalization of real multivariate polynomial theory in Lean.

## Exact finite search beyond the published table

The independent [GKUnmatched2.cpp](../sims/GKUnmatched2.cpp) search, Git blob 9437e228bd0653f0c17c6a6a7bd8581287082f04, considers all sorted triples x<y<z<N. For each of the 12 reversal-class representative paths, A(w),B(w) are affine in the fourth digit w. Thus D(w) is quadratic, and equality of two denominators is a quadratic equation with integer coefficients. Enumerating all 36 unordered path-pair comparisons of the three residual types for each triple exhausts the residual sector. If a quadratic is identically zero the program aborts rather than discarding it. For each nontrivial equation all integral roots in z<w<=N are recovered, with exact discriminant, divisibility, and final equality checks. The optional endpoint/derivative filters are exact: a convex quadratic is below the chord and a concave one above it; a derivative of fixed sign ensures monotonicity. Square-root floating-point estimates are corrected by exact integer squaring, and no approximate equality is used. D+1 factors are matched in the fixed order q,R since R>q for all positive digits. D factors are tested in both orders.

At N=1000, the search enumerates 165,668,499 sorted triples and 5,964,065,964 residual comparisons. It finds 997 cyclic path-pair collisions (all factor matched), no opposite-cut collisions, and two crossed-disjoint collisions (both factor matched). No unmatched quadruple occurs. At N=500 the analogous counts are 497,0,1. These count pairs of reversal classes, not distinct four-element sets. They do not prove a global absence of unmatched solutions.

Reproduce: g++ -std=c++20 -O3 -march=native -fopenmp GKUnmatched2.cpp -o gk; OMP_NUM_THREADS=5 ./gk 1000. The bound N<=1000 is explicit: at w=0 or 1 both characteristic linear factors are at most 2N^3+3N^2+2N+1 <= 2,003,002,001, since one of the four arguments is at most 1 and the other three are at most N. Their constant coefficients and slopes are nonnegative and at most this bound. Quadratic coefficients have |a|,|c| <= M^2, |b| <= 2M^2 (difference of two nonnegative values in those ranges), hence fit signed 64-bit. The discriminant |b^2-4ac| <=8M^4 <2^127 and evaluation, derivatives, and root checks fit signed 128-bit. The final factors with all digits <=1000 and their products also fit 64-bit / 128-bit respectively. The square residue filter modulo 64 contains exactly the residues 0,1,4,9,16,17,25,33,36,41,49,57. The code is a bounded exact experiment, not a full Lean enumeration.

## Remaining question

A residual counterexample to the exponent bound must escape these affine parametrizations; it could lie on a nonlinear rational family or on a set of integral points not described by a fixed parametrization. The finite absence of factor-unmatched collisions motivates but does not establish a stronger conjecture that all collisions match at least one characteristic factor pair. The next steps are to prove that stronger arithmetic claim, obtain a near-linear integer point bound without it, or construct and count a genuine nonlinear superlinear family.
