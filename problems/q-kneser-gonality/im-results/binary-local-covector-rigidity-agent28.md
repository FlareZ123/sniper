# Binary local covector rigidity forced by a full rectangular completion

Agent 28, 2026-12-01, Issue #153. Analytic theorem for d>=5 and exhaustive finite certificate for d=4; independent review and external priority assessment pending.

## Result

Let E be an F_2-vector space of dimension d>=4, A=2^d, H=2^(d-1). Let ell:E->E^* be a bijection, not assumed linear, with ell(0)=0 and ell(w)(w)=0 for every w. Suppose a set C of 2A distinct linear maps R:E->E satisfies the missing-quotient capacities

    # {R in C : Rw=v} = H    if v=0 or w,
                        0    if ell(w)(v)=0 and v not in {0,w},
                        2    if ell(w)(v)=1,              (1)

for every w!=0. Then **ell is linear and induces a nondegenerate alternating form**. Consequently d is even, and C is precisely 0,I, all rank-one maps u ell(.)(u) (u!=0), and their I-translates.

In the unrestricted binary one-high matching of [Agent 42's coupled DHO reduction](binary-one-high-matching-dho-reduction-agent42.md), every low pair yields exactly such a bijection, ell_i(w)=Phi(w) composed with its endpoint difference delta_i. If its local rectangular isolate code extends to a full code, the missing set satisfies (1). Thus all low edge-covector correspondences are linear in any binary spread-extendible matching, even with arbitrary primal and dual partition codes. In particular **for odd d>=5 (k=2d-1=1 mod 4, k>=9), no binary one-high matching can have a spread extension of D and its isolates**. This last assertion is not limited to aligned field codes. For even d, local linearity is forced but global linear gluing is not proved.

## 1. Rank-one candidates without assuming ell linear

For u!=0 define the balanced Boolean function g_u(w)=ell(w)(u), whose weight is H because ell is a bijection. The functions g_u add in u.

For any R in C and every w with Rw not in {0,w}, equation (1) requires ell(w)(Rw)=1. In particular a rank-one map R=u f with f a nonzero linear functional obeys the following:

* If f(u)=0, the H vectors w with f(w)=1 are all different from u. On all these vectors g_u(w)=1; the balance forces g_u=f.
* If f(u)=1, the vector u is the only exceptional vector with f(w)=1 and Rw=w. On the other H-1 such vectors g_u(w)=1. At u, g_u(u)=0. Balance implies g_u differs from f at exactly two points: u and some nonzero v in ker f.

Conversely, either condition suffices for the map to avoid the zero-capacity positions in (1). Since two distinct linear functionals differ at H>=8 positions, g_u can be at distance <=2 from at most one linear functional. Thus for each image direction u, there is at most one rank-one candidate R=u f. Call a direction admissible if it has such a candidate, and idempotent if it has the second type f(u)=1. Write t for the number of admissible directions and i for the number of idempotent directions. The same candidates translated by I account for maps with rank(R-I)=1. For d>=4 the two rank-one families are disjoint.

## 2. Incidence bound forces many rank-one directions

For each R count the nonzero w with Rw=0 or Rw=w. Put r=dim ker R and s=dim ker(R-I); these kernels are disjoint, so r+s<=d. The contribution is 2^r+2^s-2. By (1) the sum over C equals 2H(A-1).

The special maps 0,I contribute A-1 each. For rank-one candidates the contribution is H-1 if f(u)=0, and H if f(u)=1; likewise for their I-translates. All other maps have r,s<=d-2, and their contribution is at most 2^(d-2)+2^2-2=H/2+2: this is the maximum of the convex sum with r+s<=d and both r,s<=d-2, attained at (d-2,2). Put delta=H/2-3, positive for d>=4. Thus these other maps contribute at most H-1-delta.

To upper-bound the incidence sum, we may include both special maps and every one of the at most 2t rank-one candidates (they have higher contributions than all remaining maps), and use the upper bound for the rest. There are 2A places and 2+2t<=2A. We obtain

    2H(A-1) <= 2(A-1)+2t(H-1)+2i
                            +(2A-2-2t)(H-1-delta),

or equivalently

    i >= delta (A-1-t).                                  (2)

Let m=A-1-t. Since i<=t, (2) implies m<=floor((A-1)/(delta+1)). For d=5 this is m<=5; for d>=6 it is m<=4 (substitute H>=32 in (2H-1)/(H/2-2)).

## 3. Analytic rigidity for d>=5

Let T be the admissible directions together with zero, so |T|=A-m>A/2. For each u in T choose the unique linear functional f_u at Hamming distance <=2 from g_u (f_0=0). For arbitrary u in E, there exist v and v+u in T by |T|>A/2. Hence

    g_u=g_v+g_(v+u)

is within distance four of the linear functional f_v+f_(v+u). For d>=5, H>=16, so such a linear functional within distance four is unique; denote it f_u for all u. For any u,v, the distance between f_(u+v) and f_u+f_v is at most 4+4+4=12<H. They are linear, hence equal. Thus u->f_u is linear. There is a linear map L:E->E^* with f_u(w)=L(w)(u).

Write e(w)=ell(w)-L(w). Double-count its nonzero positions tested against all u. Each nonzero e(w) is 1 on H values of u, so

    H * #{w:e(w)!=0} = sum_u wt(g_u-f_u)
                      <= 2(A-1-m)+4m.

For d>=5, m<=5 and H>=16, this gives at most four nonzero error positions. In particular L is invertible: ell agrees with L on at least A-4>H inputs, which is impossible for a singular L because ell is injective and im L would have at most H points.

Since ell(w)(w)=0, the homogeneous quadratic L(w)(w) vanishes outside at most four points. A nonzero Boolean polynomial of total degree <=2 on d variables has weight at least 2^(d-2)>4: by induction on variables, split into g+x_d h, with h of degree <=1; if h!=0, every input with h=1 contributes one of the two x_d choices, and otherwise double the weight of g. Thus L(w)(w)=0 identically and L is alternating. In particular f_u(u)=0 for every u.

But an idempotent admissible direction requires f_u(u)=1 by Section 1. Hence i=0, and (2) forces m=0. All nonzero directions are admissible and of the first type, so g_u=f_u for all u. It follows that ell=L, as desired.

## 4. Exact dimension-four certificate

For d=4, A=16,H=8,delta=1. Equation (2) and i<=t imply t>=8. Any eight distinct nonzero vectors of E span E (a proper subspace has at most seven), so there is a basis of admissible directions. Changing coordinates simultaneously in the domain and codomain normalizes these to the standard basis; ell transforms by the corresponding dual action and retains bijectivity and ell(w)(w)=0.

For each basis vector u there are exactly 63 possible coordinate functions g_u of an admissible direction:
- the seven nonzero linear f with f(u)=0;
- for each of the eight f with f(u)=1, flip its values at u and at one of the seven nonzero v in ker f.

These determine ell on every input, so it suffices to enumerate 63^4 tuples. The [standalone C++20 certificate](../sims/binary-local-covector-rigidity-agent28.cpp) stores each Boolean function as a 16-bit mask. It uses the condition ell(w)(w)=0 to join the first three choices to the fourth exactly, then checks that the 16 outputs are distinct. For each surviving permutation it computes all 15 direction functions, counts admissible and idempotent directions by the exact criteria in Section 1, and rejects if (2) fails.

Exact output:

    orthogonal tuples 9001, permutations 52, passed incidence 28,
    linear 28, nonlinear 0
    t=15 id=0 count=28

There are exactly 28 invertible alternating forms on the binary four-space, consistent with the final count. No nonlinear permutation survives the necessary incidence bound. This enumeration is finite and exhaustive after the proved basis normalization, not a heuristic search. It does not enumerate isolated graphs or assume a field-code core. The local C++20 execution completed with the stated counts.

## 5. Application to the unrestricted binary matching

Use the coupled split DHOs E_i and S_i^perp of Agent 42. For fixed low i, each nonzero w in E_i lies in exactly one other E_j. Let phi(w) be the unique nonzero functional annihilating S_i+S_j; as j ranges over all other low labels, these exhaust the nonzero vectors of S_i^perp. Normalize the two endpoint maps modulo S_i to 0 and I by the isomorphism delta_i:E_i->D/S_i. Define

    ell_i(w)(v)=phi(w)(delta_i(v)).

This is a bijection E_i->E_i^* (set ell_i(0)=0); endpoint cross-disjointness gives ell_i(w)(w)=0. In the fibre over w, the own two endpoints occupy the entire quotient classes 0,w (H points each); the other pair contributes two points in each of the quotient classes ell_i(w)(v)=1, and none when ell_i(w)(v)=0. This follows because S_j projects bijectively to the corresponding affine hyperplane in D/S_i, and its two affine cosets are disjoint.

If the isolates extend locally to a full rectangular code of maps E_i->D with pairwise injective differences, their complement is 2A maps. All their quotient restrictions are distinct, since a difference mapping the d-space E_i into the (d-1)-space S_i would be noninjective. Evaluation of the full code fills D, so the complement restrictions obey (1). The theorem forces ell_i linear and alternating, and in particular d even. The rank-one hole theorem then determines C exactly. A full spread extension of D and the isolates would give such a local full code at every i.

For even d this supplies new local restrictions for arbitrary coupled DHOs but does not show that the componentwise linear maps Phi glue to a single global linear map, nor that nonaligned spread extensions are impossible. For odd d>=5 it excludes all spread-extendible one-high matchings, regardless of primal/dual code type. For d=3 the separate [binary dimension-five exclusion](binary-five-no-matching-agent3.md) already eliminates the matching branch. Non-spread-extendible matchings remain open. No original-problem count increment.
