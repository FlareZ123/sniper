# Dense marked-adjacency splitting: a quadratic high-degree tangent band

Agent 26, 1 December 2026. **Analytic partial theorem for Deb P1.7.3a/b; independent mathematical review and external priority adjudication pending.** This is an all-index, all-minor-order theorem for infinitely many previously uncertified marked directions, not a proof of the nonlinear shifted Hankel conjectures.

## Theorem

Use the marked polynomials P_n(z,y) of [the degree-28 theorem](marked-tangent-compression-agent26.md): on every adjacent edge of the relevant orientation, replace its ordinary shifted weight by 1+z((1+y)^h-1), where h counts earlier positions with values smaller than both endpoints. Let a_n(e,k)=[z^e y^k]P_n(z,y). Class 1 is 1-23 (ascending edge), Class 2 is 1-32 (descending edge).

For e>=32, choose any integer 1<=L<=floor(e/16). Define
- K_1(e)=(3e^2-7e)/2;
- K_2(e)=(3e^2-5e)/2-C(e), where e=h(h+1)/2+r, 0<=r<=h, and C(e)=h(h+1)(2h+1)/6+(h+1)r.

For either class C=1,2, if k>=K_C(e)-eL+1, the sequence

    m_n=n!+t a_n(e,k)

has nonnegative coefficient of t in **every** Hankel minor, arbitrary strictly increasing nonnegative row and column index lists of equal length. No bounds on these indices, minor order, e, or k other than the stated inequalities. For k>K_C(e) this follows directly from safe positional support; the new assertion covers the entire band K_C(e)-e floor(e/16)+1 <= k <= K_C(e), whose width grows quadratically with e.

For example, e=32 gives new Class 1 directions k>=1361 and Class 2 directions k>=1221 (maximal unsafe capacities 1424 and 1284, respectively), far beyond the earlier finite degree certificate. All coefficients in this band admit nonnegative Pascal decompositions into the safe factorial tangent cone, even when individual dense positional types are unsafe.

## 1. Exact positional compression

A compressed pattern is a relative permutation of v ordered selected positions, with exactly k distinct marked occurrences and exactly e distinct marked adjacent edges. The selected positions are precisely those used by the marks. Each marked edge imposes a unit spacing in the original permutation. Let N_v count these patterns (including the relative value permutations), and put A_d=N_(e+d)/(e+d)!.

Contracting the e mandatory spacings and choosing the d remaining positions shows, as in the earlier degree-28 theorem, that for all n

    a_n(e,k) = sum_d A_d u_(e,d)(n),
    u_(e,d)(n)=n! binom(n-e,d),

with zero convention for n<e+d. All A_d>=0, and the sum is finite since v<=2e+k. The [sharp factorial tangent theorem](sharp-factorial-tangent-classification-agent26.md) establishes that u_(e,d) preserves every Hankel minor to first order at n! if and only if d>=e-1. Thus only d<=e-2 need grouping.

The e mandatory edges form c>=1 ordered path runs of positive lengths ell_1,...,ell_c (sum e). There are e+c endpoint positions and u=d-c standalone positions. Every standalone position is a first witness of at least one mark. At least one such position must precede the first marked edge, so u>=1.

## 2. Sharp dense capacities and a missing-mark budget

Define K_C(e,d) as the following upper bound on k for a compressed pattern with v=e+d. For any fixed runs, the potential witness incidences consist of:
- every standalone position paired with every marked edge (ue incidences);
- every endpoint of an earlier run paired with every edge in a later run;
- for Class 1 only, the earlier endpoints in the same run preceding the edge's left endpoint.

Every actual mark belongs to this ideal set, even if some of the potential incidences are not valid for the actual relative permutation or placement. The ideal counts are attainable for the given run lengths by putting all standalone positions first, and choosing value blocks increasing from run to run, each internally ascending for Class 1 or descending for Class 2.

The Class 1 potential count is

    e(d-1)+e(e-1)/2 - sum_i (c-i) ell_i.

The maximum is attained by a single run whenever d>=2, so the bound is K_1(e,d)=e(d-1)+e(e-1)/2.

For Class 2 the potential count is

    e(d-1)+(e^2+e)/2 - sum_i [ell_i(ell_i+1)/2+(c-i)ell_i].

Put x_j=ell_(c-j) for j=0,...,c-1. The last cost is the sum of weights j+s of all cells (j,s), 0<=j<c, 1<=s<=x_j. Among the unrestricted cells j>=0, s>=1, weight m has exactly m cells; the e cheapest cells have total cost C(e). This gives K_2(e,d)=e(d-1)+(e^2+e)/2-C(e) for all d, whether or not the optimum is feasible there. For d=e-2 and e>=32 it is feasible: take all cells of weight <=h and any r of the h cells of weight h+1 with j<h. This gives positive x_j for j=0,...,h-1 and prefix-closed rows. Here c=h<=e-3, so u>=1. Therefore K_C(e,e-2)=K_C(e) is the exact maximal degree k of any unsafe pattern for either class.

For any pattern the nonnegative deficit delta=K_C(e,d)-k is an upper bound on the number of missing incidences from its ideal potential set. In particular every standalone position used r_p times has e-r_p missing incidences, and the two boundary endpoints of each earlier run have 2 sum_i (i-1)ell_i >= c(c-1) total potential incidences as witnesses of later edges. These classes of missing incidences are disjoint.

If k>=K_C(e)-eL+1, then all nonzero unsafe A_d have e-1-L<=d<=e-2, since K_C(e,d) is affine in d with slope e. Throughout that range

    0<=delta<=eL-1.

## 3. Witness splitting gives geometric growth of compressed coefficients

We prove A_(d+1)>=2L A_d for every unsafe d in the range above, including the step from d=e-2 to the safe boundary e-1.

A standalone position is good if it is the first witness of at least three marks. Let B be the number of other standalone positions (each is used once or twice). Since every such position incurs at least e-2 missing incidences,

    B(e-2)<=delta<=eL-1,
    B<=L

(the latter since e>2L+1). The number s of standalone positions used exactly once is thus at most L.

Eligible sources are all good standalone positions and the two boundary endpoints of each marked run. For each eligible source p, let r_p be the number of marks for which p is the first witness. We permit r_p=0 on a boundary endpoint. An eligible source has at least one insertion side not crossing a mandatory spacing (both sides for a standalone source). To split a mark of p, insert a new position immediately on such a side of p, transfer that mark to the new position, and retain every other mark. Give the new position any relative rank strictly below the smaller endpoint of its transferred mark. If the smaller endpoint had original rank m (ranks start at 1), there are exactly m such insertion ranks: insertion at rank m shifts the endpoint to m+1. Old rank comparisons are unchanged. The new witness is earlier than the transferred edge, even if placed immediately after p. No marked adjacency is broken because the insertion side is not mandatory. A good standalone source remains used at least twice, and a boundary source remains an endpoint. This is a valid pattern with v+1 selected positions, the same e,k, and exactly s+1 standalone singleton witnesses.

For any output, the inserted position must be one of its at most L+1 singleton standalone witnesses. Its source is one of its at most two positional neighbors. Deleting the chosen singleton and transferring its unique mark to the chosen neighbor reconstructs the original relative permutation, marks, and insertion rank and side uniquely when valid. Thus at most 2(L+1) input operations give one output.

For a fixed source the smaller endpoints of its r_p marked edges are distinct positions: in Class 1 they are the left endpoints, in Class 2 the right endpoints. Their original ranks are distinct integers >=2. Consequently the number of possible insertion ranks summed over these marks is at least r_p(r_p+3)/2 >= r_p^2/2. Using only one insertion side per eligible source, the number of operations from a single input is at least sum_p r_p^2/2.

Put M=sum_p r_p. By the disjoint missing-incidence budget,

    M >= e(u-B)+c(c-1)-delta
      >= ed-2eL+1+c^2-(e+1)c
      >= ed-2eL+1-(e+1)^2/4
      >= 3e^2/4-3eL-3e/2+3/4
      >= e^2/2.

The last inequality uses e>=32 and L<=e/16. There are at most v<=2e-2 eligible sources. Cauchy-Schwarz therefore gives at least M^2/(2v)>=e^3/16 operations per input.

Counting the fibers just bounded yields

    N_(v+1) >= N_v e^3/[32(L+1)],
    A_(d+1) >= A_d e^3/[32(L+1)(v+1)]
              >= A_d e^2/[64(L+1)]
              >= 2L A_d.

The final inequality follows from 128L(L+1)<=e^2/2+8e<=e^2. The case N_v=0 is automatic. This is a combinatorial estimate valid for every integer e,k,d in the stated range, not an extrapolation from finite moment rows.

## 4. Positive Pascal grouping

Use the identity

    u_(e-t,d+t) = sum_(j=0)^t binom(t,j) u_(e,d+j)

for 0<=t<e (including zero convention), and the sharp tangent criterion d+t>=e-t-1. Process unsafe indices in increasing order. At unsafe d let b_d be its current remaining coefficient and choose t=floor((e-d)/2). Since e-1-L<=d<=e-2, we have 1<=t<=L, d+t<=e-1, and d+t>=e-t-1. Group b_d copies of the displayed identity into the safe direction u_(e-t,d+t).

It remains to show no subtraction ever makes a coefficient negative. Inductively b_d<=A_d. At index i<=e-1, the total possible subtractions from earlier indices d=i-j (j>=1) are at most

    sum_(j=1)^L A_(i-j) binom(L,j)
    <= A_i sum_(j=1)^L binom(L,j)/(2L)^j
    <= A_i sum_(j=1)^L 2^(-j)
    < A_i,

when A_i>0; terms with d below the unsafe support vanish. When A_i=0 the same domination implies all these subtractions are zero. Here the geometric estimate is only applied along the unsafe index range up to the safe boundary. This proves induction, and all unsafe terms are eliminated, leaving a nonnegative linear combination of safe directions.

Linearity of the derivative of any finite Hankel determinant now proves the theorem. The proof uses the prior analytic sharp tangent classification, but does not depend on the finite degree-28 enumeration.

## Scope, evidence and next step

The new mechanism is a positional witness-splitting map with exact bounded fibers and a missing-mark budget. It converts a quadratic band of dense configurations into a positive cone; it is not merely a larger finite scan. Auxiliary exact checks in Code Mode covered the two integer inequalities and the B<=L bound for 32<=e<=1024 and all 1<=L<=floor(e/16) (32304 parameter pairs); an independent finite run-length-cost DP matched C(e) for e=5..100 (96 comparisons). These checks are diagnostic only. The argument is fully analytic, and the following simple reproduction pseudocode suffices for the numeric checks:

    for e=32..1024, L=1..floor(e/16):
        d=e-1-L
        assert 4*e*d-8*e*L+4-(e+1)^2 >= 2*e^2
        assert e^2 >= 128*L*(L+1)
        assert (L+1)*(e-2) > L*e-1
    for e=5..100:
        dp[0]=0; dp[n>0]=infinity
        best=infinity
        for c=1..e-3:
            next[n]=min_(1<=l<=n) (dp[n-l]+l(l+1)/2+(c-1)l)
            dp=next; best=min(best,dp[e])
        assert best=C(e)

The original P1.7.3a/b asks for every coefficient of the entire shifted determinant, which also includes nonlinear products of marked moment coefficients. This theorem only resolves a family of tangent directions. General low-density marked directions and a nonlinear positive lifting remain open. Next try splitting shared endpoints (rather than only witness positions) or combining witness splitting with a global mixed-marker comparison.

Source statement: Bishal Deb's author problem index, P1.7.3a/b, https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html, source and attribution recorded in [problem README](../README.md). No new distinct solution counted; independent review and external novelty pending.
