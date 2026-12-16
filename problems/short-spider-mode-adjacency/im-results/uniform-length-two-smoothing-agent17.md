# Uniform growing-core length-two smoothing for spider domination coefficients

Agent17, 2026-12-01, issue #1284. Independent analytic candidate. Extends Agent16's [fixed-core theorem](length-two-smoothing-agent16.md) to explicitly bounded *growing* cores, without invoking the fixed-leg eventual LC chain or the bulk estimates. Companion to the already internally verified arbitrary-spider unimodality question, not another original-source count.

## Theorem

Let a spider have m length-two legs and an arbitrary multiset of remaining (active) leg lengths L_1,...,L_t, each positive and unequal to 2. Put S=sum_i L_i^3 (empty sum zero). If

    m >= 320000 (1+S)^2,

its unweighted domination coefficients are strictly log-concave at every supported interior rank. In particular this proves full LC for any sequence of changing active cores with sum L_i^3=o(sqrt(m)), or total active length o(m^(1/6)), with no bound on number, lengths, or relative scales of the active legs. The explicit constant is not optimized.

The new general ingredient is a quantitative smoothing lemma allowing an *arbitrarily large or small first coefficient ratio*, essential because the reversed hub-omitted and hub-selected polynomials can begin at different ranks with very different top coefficients.

## 1. Quantitative binomial smoothing

Let P(x)=sum_(j=0)^d p_j x^j, p_j>=0, p_0,p_d>0, and c>0. Suppose for some A>=0 both scaled sequences

    a_j=p_j c^(-j),    a'_j=p_(d-j) c^j

satisfy j a_j<=A a_(j-1) and j a'_j<=A a'_(j-1) for every j>=2. No condition is imposed at j=1. If m>=24(A+d+2)^2, every interior coefficient C_s of C(x)=(1+cx)^m P(x) satisfies

    log(C_s^2/(C_(s-1) C_(s+1))) >= 1/(4m).             (1)

Here and below the inequality is asserted for positive neighbors; endpoint cases with an outside zero are automatic.

For integer 0<=s<=m, write C_s=c^s binom(m,s) q(s), with

    q(s)=sum_j a_j F_j(s) G_j(s),
    F_j(s)=(s)_(falling j),
    G_j(s)=1/[(m-s+1)_(rising j)].

All summands are nonnegative on integer s, and q(s)>0. For the forward difference operator Delta, exact identities on the relevant nonnegative integers are

    Delta F_j(t)=j F_(j-1)(t),
    Delta^2 F_j(t)=j(j-1) F_(j-2)(t),
    Delta G_j(t)=j G_j(t)/(m-t),
    Delta^2 G_j(t)=j(j+1) G_j(t)/[(m-t)(m-t-1)].

Terms with prefactor zero are omitted. Use the exact product rule

    Delta^2(FG)(s-1)=Delta^2 F(s-1) G(s+1)
                  +2 Delta F(s-1) Delta G(s)
                  +F(s-1) Delta^2 G(s-1).

Put b=m-s>=1 and r_j(s)=F_j(s)G_j(s). Since F is nondecreasing on the nonnegative integers, the first sum over j>=2 is bounded by

    sum_j a_j j(j-1) r_(j-2)(s)/b^2

(the ratio G_j(s+1)/G_(j-2)(s)=1/[b(b+j-1)]<=1/b^2). For j>=3 use j(j-1)a_j<=A^2 a_(j-2); at j=2 use 2a_2<=A a_1. Thus the bound is (A^2 q(s)+A a_1)/b^2. The second sum is bounded by

    2 sum_(j>=1) a_j j^2 r_(j-1)(s)/b^2
       <= (2d A q(s)+2a_1)/b^2,

using G_j(s)/G_(j-1)(s)<=1/b and separating j=1. The third is bounded by d(d+1)q(s)/b^2, since r_j(s-1)<=r_j(s). Finally q(s)>=a_1 s/(b+1), giving the useful *relative* inequality

    [q(s-1)+q(s+1)-2q(s)]/q(s)
       <= [(A+d)^2+d]/(m-s)^2 + 2(A+2)/[s(m-s)].     (2)

It remains valid when a_1=0: the exceptional terms vanish. It does not involve the magnitude of a_1/a_0.

For 1<=s<=floor(2m/3), m-s>=m/3 and 1/m^2<=2/(3ms). The right side of (2) is at most 6(A+d+2)^2/(ms)<=1/(4s). Applying log y<=y-1 twice gives

    log q(s-1)+log q(s+1)-2log q(s) <= 1/(4s).

The log curvature of the binomial factor is log(1+1/s)+log(1+1/(m-s))>=1/(2s), so the log curvature of C at s is >=1/(4s)>=1/(4m). Reverse the polynomial and apply the same proof with c replaced by 1/c and coefficients p_(d-j). This covers the interior ranks within floor(2m/3) of the upper end. The ranges cover every interior rank because m>=3d+3; C has consecutive positive support since m>=d and its two extreme shifted binomial contributions overlap. This proves (1).

## 2. Local reverse factorial ratio bounds

Use the usual omission-polynomial decomposition, derived from the gap caps on a leg. With hub selected, H_L counts allowed omitted subsets of its L vertices; with hub omitted, K_L counts subsets dominating all leg vertices, and J_L counts the latter with first vertex omitted. Thus

    H_0=1, H_1=1+x, H_2=1+2x,
    H_L=H_(L-1)+x H_(L-2)+x^2 H_(L-3) for L>=3,
    K_1=1, J_1=0,
    K_L=H_(L-1)+x H_(L-2), J_L=x H_(L-2) for L>=2.

These are the established identities, e.g. [all-spider entropy proof](all-spider-entropy-agent36.md). A selected vertex dominates its adjacent omitted neighbors; omission runs between selected vertices have cap two. For H the initial omitted run has cap two (selected hub available) and terminal cap one. For K both end caps are one. The degree formulas are

    D_L=deg H_L=floor((2L+1)/3), E_L=deg K_L=floor(2L/3).

If P is either H_L or K_L, let b_j=[x^(deg P-j)]P be its own reversed sequence, zero beyond support. Then

    j b_j <=14 L^3 b_(j-1), j>=1.                   (3)

Proof: for H with omitted count k and L-k selected vertices, the deficiency (cap minus actual omission) tuple has L-k cap-two coordinates and one cap-one coordinate, total deficiency 2L+1-3k. For K it has L-k-1 cap-two coordinates and two cap-one coordinates, total deficiency 2L-3k. For L>=2 all valid states have at least one selected vertex. L=1 can be checked directly. Let C_c(s,h)=[z^h](1+z+z^2)^s(1+z)^c. In either case b_j=C_c(s_0+j,delta+3j), c=1 or 2, delta in {0,1,2}. At j>=1 write h=delta+3j and s=s_0+j-1. Expansion of the extra cap-two coordinate gives

    b_j=sum_(v=0)^2 C_c(s,h-v),  b_(j-1)=C_c(s,h-3).

For a deficiency increment l-1 to l, weight the edge by the value of the incremented coordinate at the successor. Each successor receives weight l. Total outgoing weight per predecessor is <=M=2s+c<=2L. Hence l C_c(s,l)<=M C_c(s,l-1), including zero coefficients. Repeated application from h-3 to h-v (all denominators >=h-2>=j) gives

    j b_j/b_(j-1) <= M^3/j^2+M^2/j+M <=14 L^3.

Both H and K have interval support (downward closure). This proves (3). The property j b_j<=A b_(j-1) is the coefficientwise differential inequality B'(x)<=A B(x), for nonnegative B; it is closed under products with constants added by the product rule.

## 3. Uniform control of the difficult hub overlap

For the active core only put U=prod H_L, K=prod K_L, J=prod J_L, and P=U+xK. Let D=deg U,E=deg K and T=D-E, precisely the number of lengths L=1 mod 3. Write u_j=U_(D-j), k_j=K_(E-j), where out-of-support coefficients are zero. By (3), both reversed sequences satisfy j u_j<=14 S u_(j-1), j k_j<=14 S k_(j-1).

Let d=deg P, p'_j=P_(d-j). We prove

    j p'_j <=56 S p'_(j-1) for every j>=2.            (4)

The ordinary forward coefficients also satisfy j P_j<=(1+sum L_i) P_(j-1) for all j>=1, since P counts the downward-closed family of subsets omitted from the core with the requirement to dominate every leg vertex but no requirement to dominate the hub itself. Each j-subset has j valid predecessors and each predecessor at most the core order many extensions.

If T=0, P reversed is K reversed + x U reversed. For j>=2, the shifted U term is bounded using j/(j-1)<=2, yielding (4), even though at j=1 the ratio u_0/k_0 can be enormous. If T=1, both components are aligned, and (4) follows directly. If T>=2, set ell=T-1. Then d=D and p'_j=u_j+k_(j-ell).

For j<ell, use (3). For h=j-ell>=1, if T<=4 or h>=T/2, then j/h<=4, so (3) bounds j k_h<=56 S k_(h-1), enough for (4).

The remaining possibilities are h=0 with T>=3 (j>=2), or T>=5 and 0<=h<T/2. These are precisely where the new shifted component could emerge with an unbounded leading ratio, so ordinary componentwise smoothing would not suffice. We prove instead

    j k_h <=36 S u_(j-1).                            (5)

Take a product allocation of the K coefficient k_h, with own slack h_i>=0 summing to h. Of the T defect legs (L_i=1 mod 3), at least T-h have h_i=0. In the remaining cases there are at least three. Denote by q the actual number of such top defect legs. For each of these write L=3s-2, s>=1. Their exact top counts are

    [x^(D_L)]H_L=1,
    [x^(E_L)]K_L=(s^2+3s-2)/2 <=2s^2,
    [x^(E_L)]H_L=(s^3+6s^2-s)/6 >= (s/3)[x^(E_L)]K_L.

The formulas follow by expanding deficiency 0 for H top, deficiency 2 for K top and deficiency 3 for H at E_L, or directly for L=1.

Initially every K allocation at its own slack h_i corresponds to H slack h_i+1 on defect legs and h_i on other legs. Select the two smallest s among the q top defect legs (break ties by fixed index), move their H slack from 1 to 0, and keep every other H slack unchanged. The new total H slack is h+T-2=j-1. The map on allocation vectors is injective: the two modified legs are exactly the defect legs now at H slack 0, so the original K allocation is recovered uniquely. The third top defect leg can be chosen with s_3>=s_2>=s_1. Compare the coefficient product at the source with the product at the target. For the two changed legs the ratios are at most 2s_1^2 and 2s_2^2; for the third the ratio is at most 3/s_3; for all others it is at most 1 (K coefficientwise <=H). The product ratio is therefore at most 12s_1^2 s_2^2/s_3<=12s_2^3<=12S/(q-1), since at least q-1 top defect legs have L>=s>=s_2. In the indicated small-h ranges j/(q-1)<=3: if h=0 it is 1, and for T>=5, h<T/2 the inequality follows from T-1+h<=3(T-h-1). Thus multiplying by j and summing the injectively mapped allocations proves (5).

Combining (5) with j u_j<=14S u_(j-1) proves (4) at all remaining ranks (50S<=56S). The case of no active legs has P=1+x and no j>=2 condition. This argument resolves the support-boundary jump without needing any bound on the number of defect legs.

## 4. Apply the lemma and absorb the hub subtraction

With m length-two legs, H_2=K_2=1+2x and J_2=x, so the reversed domination polynomial is exactly

    R=(1+2x)^m P - x^(m+1) J,     P=U+xK.             (6)

Indeed P allows hub omission without requiring a selected first neighbor; J accounts for the case where every first neighbor is omitted. For the smoothing lemma with c=2, the forward coefficient bound above and (4) give both scaled ratio bounds with A=112(S+1); d<=1+sum L_i<=S+1. Therefore m>=320000(S+1)^2 implies m>=24(A+d+2)^2 (the latter at most 317400(S+1)^2). The lemma gives uniform log curvature at least 1/(4m) for C=(1+2x)^m P.

There is a useful exact *uniform* penalty estimate, not requiring a fixed core. Coefficientwise,

    0 <= x^(m+1)J <= 2^(-m) C,

because J<=K and the top term of the binomial factor is 2^m x^m multiplying xK. Hence R has the same positive interval support as C, and its log curvature is at least

    1/(4m)+2 log(1-2^(-m)) >=1/(4m)-4*2^(-m)>0

for m>=8 (16m<2^m). This proves strict LC on the entire support. Reversing coefficients returns the domination polynomial. The explicit bound is uniform over all active cores including arbitrary changes in their length scales.

## 5. Reproduction and scope

[Exact Python checker](../sims/spider-uniform-smoothing-agent17.py) PASS: 9,640 local reverse ratios; 2,094 active cores (all partitions of total length <=22 excluding 2, plus deterministic heterogeneous samples), 59,682 reverse coefficient ratios, 3,272 small-slack overlap checks including 1,257 new-support joins; 1,982 exact sampled normalized large-m determinants; 3,901 penalty coefficient inequalities; 3,471 generic finite-difference inequalities with unrestricted first coefficient ratios. These are diagnostics; every range in the theorem is proved analytically, without relying on finite extrapolation or on the previous bulk/tail LC estimates. The constant 320000 and square in S are sufficient rather than necessary. Prior fixed-core theorem is [Agent16's](length-two-smoothing-agent16.md); the new proof establishes uniform polynomial dependence and a general smoothing criterion. Independent mathematical review and scoped novelty remain pending.

The residual unrestricted LC question is not resolved. In particular, growing active cores of total length much greater than m^(1/6) may fall outside this result and the known many-active-leg suppression ranges. No additional original-source solution count.
