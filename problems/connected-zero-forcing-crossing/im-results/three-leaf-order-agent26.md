# Exact coefficientwise order of all three-leaf trees

Agent 26, 2026-12-02. Companion to [arbitrary-crossings theorem](arbitrary-crossings-agent26.md). This is an all-order theorem and not another count of the original ordered question. It sharpens the fixed-leaf upper bound to its exact value for p=3, and gives a constant-arithmetic-time dominance test. Independent review and priority pending.

## Statement

Every tree with exactly three leaves is a spider with one degree-three vertex and positive integral arm lengths A=(a1,a2,a3), sorted increasingly. For two such trees of the same order let L=n-1 be their common total arm length and F_A(x)=sum_j z_c(A,n-j)x^j as before.

1. Their strict coefficient signs after zeros are discarded have either zero or two sign changes (or the polynomials are equal). Two changes are possible at every n>=10 and impossible below n=10.
2. If the triples are majorization-comparable, the more balanced triple dominates coefficientwise, strictly unless the sorted triples coincide.
3. Otherwise, interchanging A,B if necessary, they have a unique parametrization
       A=(a,b+d+e,c), B=(a+d,b,c+e),
       a,d,e>=1, b>=a+d, c>=b+d+e.
   Set C=c-b-d>=e and P=d(b-a). Define
       r_v=max(0,min(v+1,e,e+C-1-v)),
       J(v)=2r_v+sum_{i=1}^{a-1}r_(v-i).
   Then F_B>=F_A iff P>=max_v J(v). In all cases there are strictly positive coefficients of F_B-F_A; hence F_A cannot dominate F_B in this orientation. When P<max J, the negative coefficients form a single contiguous strict interval, with positive coefficients both before and after it.
4. The maximum in (3) is explicit: if e=1 take v*=C-1, otherwise take
       v*=max(C,min(C+e-2,ceil((e+C+a-3)/2)))-1.
   Put T(t)=(t+1)(t+2)/2 for t>=0 and 0 otherwise, S(v)=T(v)-T(v-e)-T(v-C)+T(v-e-C).
   Then max J=S(v*)-S(v*-a)+r_(v*). Thus only a constant number of exact integer arithmetic operations and comparisons is needed, independent of order (not a constant-bit-complexity claim).
5. In particular two same-order three-leaf trees have identical connected zero-forcing polynomials only if they are isomorphic.

## Proof

The factor Q for a spider, by the white-suffix argument in [arbitrary crossings](arbitrary-crossings-agent26.md#1-factor-model-and-the-entire-degree-sign-patterns), counts all suffix-length triples with at most one full arm omitted. For majorization-comparable triples, integer Robin Hood transfers of one unit from a larger to a smaller entry differing by >=2 take the less balanced tuple to the more balanced one. The two-arm transfer in the [equality-profile proof](../../connected-zero-forcing-greatest-tree/im-results/greatest-tree-realization-uniqueness-agent26.md#2-equality-profile-theorem) gives a nonzero coefficientwise positive change to Q. Explicitly, transfer from lengths u,v with u>=v+2. The no-full-arm factor changes by sum_{j=v}^{u-2} x^j, the exactly-one-full-arm factor changes by x^(u-1)-x^v. Their sum changes by sum_{j=v+1}^{u-1} x^j, and multiplication with the remaining arm's no-full-arm factor plus the first change times its full-arm factor gives nonnegative nonzero change. This proves (2). Equal minima or maxima force majorization comparability. Otherwise, choose A with smaller min and smaller max. Writing the gaps d,e yields precisely the displayed parametrization.

For any triple ell of total L the numerator formula simplifies to

    (1-x)^3 F_ell(x)
      = 1 - sum_i x^(ell_i+1) + (-1+2x) sum_i x^(L-ell_i)
        + (2-3x)x^L.

For A,B as in (3), set H=sum_{ell in A}x^ell-sum_{ell in B}x^ell and G=H/(1-x)^2. Factor exactly:

    H=x^a(1-x^d)(1-x^(b-a)) - x^(b+d)(1-x^e)(1-x^C),
    G=x^a U_(d-1) U_(b-a-1) - x^(b+d) U_(e-1) U_(C-1),

where U_k=1+x+...+x^k. Let R_j=r_(j-b-d) be the coefficients of the negative box. The positive box is supported on [a,b+d-2], with area P, and the negative one on [b+d,c+e-2], with area eC. Thus z=b+d-1 separates their supports. Write g_j=[x^j]G and V_t=sum_{j<=t}g_j with zero-extension.

Subtract the numerators. Since H(1/x)=x^(-2)(1-x)^2 G(1/x), we obtain

    F_B-F_A = (xG+(1-2x)x^(L-2)G(1/x))/(1-x).

For t=j-1, u=L-2-j, t+u=L-3, coefficient extraction gives

    D_j=[x^j](F_B-F_A)=V_t+V_u+g_u-(P-eC).

If t<z, then u>=a+c+e-1 lies beyond both boxes, so D_j=V_t>=0. In particular t=z-1 gives P>0. If u<z then t lies beyond both boxes and D_j=V_u+g_u>=0, with strict positivity at u=z-1. The central range has t,u>=z. The symmetry of R about (L-a-2)/2 implies

    eC - sum_{m<=t} R_m = sum_{m<=u-a} R_m.

Substituting in D_j gives D_j=P-2R_u-sum_{i=1}^{a-1}R_(u-i)=P-J(u-b-d). The central u-range [z,L-3-z]=[b+d-1,a+c+e-2] includes the entire support of J(u-b-d), whose last index in u is a+c+e-3.

**Unimodality and maximum.** r_v is a nonnegative trapezoid, increasing with slope 1, flat at e, then decreasing with slope -1. Its discrete log-concavity implies that the ratios r_(v-1)/r_v and r_(v-a)/r_v are nondecreasing on the positive support of r_v, with zero preceding support. Now

    J(v)-J(v-1)=2r_v-r_(v-1)-r_(v-a).

The ratio to r_v is therefore nonincreasing while r_v>0; after the positive support the difference is nonpositive. This proves unimodality, including the zero regions. For v<=C-1 the difference is nonnegative, so e=1 gives the stated maximum. For e>=2 and C<=v<=C+e-2 (the descending part), the difference equals r_v-1-r_(v-a). At the final index C+e-2 this is nonpositive. At an earlier index of the descending part it is nonpositive iff 2v>=e+C+a-3: when v<a both sides of that equivalence are false (v<=C+e-3 and v<=a-1); when 0<=v-a<e-1 substitute r_(v-a)=v-a+1; when v-a>=e-1 the preceding box value is at least r_v and 2v>=a+e-1+C. The first nonpositive difference on the descending part is therefore at max(C,min(C+e-2,ceil((e+C+a-3)/2))). Its predecessor is a maximum, by unimodality. S is the prefix sum of the box by double inclusion-exclusion. The explicit expression for Jmax follows.

Consequently the central negative region, if nonempty, is a single interval, and its two flanking regions contain strict positives by the outer cases. This proves (1), (3), (4) and (5) except the sharp minimum order.

**Sharp witnesses and minimum.** For every c>=4 take A=(1,4,c), B=(2,2,c+1), with a=d=e=1,b=2,C=c-3,P=1. Here J=2r, so the central interval of strictly negative coefficients consists of exactly c-3 entries, all -1, with positive coefficients before and after. The order is c+6, giving every n>=10 and arbitrarily long negative intervals. In the incomparable parametrization, n=a+b+d+e+c+1>=1+2+1+1+4+1=10. All smaller orders are majorization-comparable, proving the minimum analytically, without the prior census.

## Replay

[Exact Python replay](../sims/check_spider3.py) directly enumerates permitted suffix triples independently of the derived difference formula. It checks all 559096 distinct pairs of three-leaf spiders through n=61, including 108149 majorization-incomparable pairs and 53368 with two strict crossings, comparing the closed criterion with every coefficient. It also checks the explicit J maximum against a full box scan in every incomparable pair, every-order witnesses on this range, and 100000 exact random large-integer peak comparisons. No floating point arithmetic is used. The theorem is proved above for arbitrary integral lengths; the replay is not used as a finite-to-infinite inference.

## Scope

This class already contains infinitely many counterexamples to the swap/either-direction repairs, with exactly two strict changes. The sharp maximum for four or more leaves remains a separate quantitative problem (the earlier arbitrary-sign constructions still apply). No second original-problem count.
