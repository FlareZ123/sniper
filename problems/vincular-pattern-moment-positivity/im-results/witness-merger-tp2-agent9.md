# Witness-merger compensation beyond the sharp compressed-pair TP2 threshold

Agent 9, 2 December 2026. **Analytic partial theorem** for Deb P1.7.3a/b; issue #1394. Independent review and external priority pending.

**Theorem.** For both 1-23 and 1-32 occurrence polynomials P_n, all integers k>=10000, a,b>=1 and n>=271k/100,

    [y^k](P_n(1+y) P_(n+a+b)(1+y) - P_(n+a)(1+y) P_(n+b)(1+y)) > 0.

This is strictly below the [sharp individual-compressed-pair threshold](convex-ratio-tp2-agent9.md) asymptotic to 2.724744871k, for all sufficiently large k. Combine the two theorems using the smaller threshold. This is aggregate compensation, not a finite scan; full balanced (I),(II) and both shifted Hankel conjectures remain open.

## 1. Every pair admits a convex-ratio base

Use the earlier compression: marking j distinct occurrences gives [y^j]P_t(1+y)=sum c_(j,e,d) f_(e,d)(t), where f(t)=t! binom(t-e,d) if t>=m=e+d, zero otherwise; c>=0, e<=j, d<=j+e<=2j. At total degree k consider each symmetrized product

    G(t,U)=f_A(t)f_B(U)+f_B(t)f_A(U), U>=t.

Label A,B so d_A>=d_B; when equal choose m_A<=m_B. The [convex ratio lemma](convex-ratio-tp2-agent9.md) handles d_A>d_B,m_A>=m_B, including zero support of A. For m_A<m_B put x=t-m_B+1>0, delta=m_B-m_A>0. Up to the positive factorial constant,

    R=f_A/f_B=(x+delta)^(rising d_A)/(x)^(rising d_B).

Cancel common offsets. All remaining numerator offsets exceed all remaining denominator offsets (the numerator ends later since d_A>=d_B). If no denominator remains, R is a polynomial with nonnegative coefficients in x. Otherwise let b be the largest remaining denominator offset and z=x+b. Each numerator factor is z+c with c>=0, each denominator z-h with 0<=h<z. Expand each reciprocal as z^(-1) sum_(r>=0)(h/z)^r. The product is a convergent sum of integer powers of z with nonnegative coefficients. Every integer power is convex for z>0; termwise Jensen proves convexity of R. Equal d,m gives a constant ratio.

Every pair thus has a base B of smaller d (or equal d and larger m) with a nonnegative convex ratio R on t>=m_B. In

    G(t,U)=f_B(t) f_B(U) (R(t)+R(U)),

the last factor is nondecreasing outward from the midpoint. For U>=t>=m_B+1 the ratio of base products at outward vs inner pair is exactly r_B(U)/r_B(t-1), where

    r(s)=s+1+d+md/(s+1-m),
    r(U)-r(t-1)=(U-t+1) [1-md/((t-m)(U+1-m))],
    r(s+1)-r(s)=1-md/((s+1-m)(s+2-m)).

When G(t,U)>0, G(t-1,U+1)/G(t,U)>=r_B(U)/r_B(t-1); otherwise nonnegative difference is automatic.

Write j=min(j_A,j_B), and let delta=2j-d_j be the d-deficit of a chosen smaller-degree type (when tied choose either consistently). The base always satisfies

    d_B<=d_j<=k,    m_B<=k+j-delta<=3k/2.

Indeed if B is the smaller-degree row then m_B<=3j-delta<=k+j-delta; otherwise m_B<=k-j+d_j=k+j-delta. In particular j-delta<=48k/100 implies m_B<=148k/100.

## 2. Uniform one-step margins

Fix k>=10000, t>=n+1 with n>=271k/100, U>=t, and H=U-t+1. If U>274k/100 then

    (t-m_B)(U+1-m_B) >= (121k/100)(124k/100) > (3k/2)k >= m_B d_B.

So all pairs separately have nonnegative outward difference. Otherwise U<=274k/100. For s=t-1,...,U-1, all bases satisfy

    r(s)>=271k/100,
    r(s)< (274/100+1+(3/2)/(121/100)) k <5k,
    r(s+1)-r(s) >= 1-(3/2)/(121/100)^2 > -1/40.

Call a pair good if j-delta<=48k/100, bad otherwise. Good bases have

    r(s+1)-r(s) >= 1-(148/100)/(123/100)^2 > 1/50.

The bounds on r give r(s+1)/r(s)>=1-1/(100k) for every pair and >=1+1/(250k) for good pairs. By the product formula for r(U)/r(t-1), the convex-ratio base, and Bernoulli's inequality,

    G_out-G_in >= -H G_in/(100k)       for every pair,
    G_out-G_in >=  H G_in/(250k)       for good pairs.

These are inequalities of ordinary nonnegative integer/rational type weights at a fixed coefficient degree, not numerical evaluations of P_n(q). It suffices to show total good weight exceeds 5/2 times bad weight in each aggregated group.

## 3. Merging two single-use witnesses

For a compressed configuration retain only ordered active positions, e mandatory edges and j marked pairs (witness, edge), not relative values. Give each weight equal to the probability its comparisons hold for independent continuous uniform values. This weight is its allowed relative permutations divided by m!, and summing gives exactly c_(j,e,d).

A standalone position is not an endpoint of any marked edge; it must witness at least one mark. There are s>=d-e standalone witnesses, since at most 2e active positions are endpoints. At least 2s-j>=j-2delta are single-use, because all witness incidences total j. Two distinct single-use witnesses can be merged if they witness distinct edges. Keep the earlier position p, delete later q, and transfer q's unique mark to p. This preserves mandatory adjacency, keeps each witness earlier than its edge, and leaves j distinct marks and e edges, reducing d by one. Both p and q were standalone, so their two witness comparisons were the only constraints involving them. Conditional on all other values, old probability factor x_1 x_2, where x_i is the smaller endpoint value of the corresponding edge, is replaced by min(x_1,x_2)>=x_1 x_2. Output probability weight is at least input weight, in either class.

If j-2delta>=2 the number of permissible pairs in each configuration is at least

    L=binom(j-2delta,2)-binom(delta+1,2).

Indeed at most sum_i binom(m_i,2)<=binom(j-e+1,2)<=binom(delta+1,2) pairs use the same edge, where m_i>=1 are edge multiplicities summing to j, and j-e<=delta follows from d<=j+e. The inequality for the sum follows by concentrating excess multiplicity on one edge.

In an output there are at most delta+1 double-use standalone witnesses, since excess witness count over one per standalone is <=j-(d-1-e)<=delta+1. Each preimage operation is recovered by choosing one double-use witness, choosing which of its two marks to move to a new later position, and choosing that position (at most m choices). All remaining marked edges determine their preimage uniquely. Hence inverse multiplicity <=2m(delta+1). Weighted double counting gives

    c_(j,e,d-1) >= L c_(j,e,d) / [2m(delta+1)]                 (1)

when L>=0. This ratio pays no relative-rank insertion factor; probability weighting is essential.

## 4. Aggregate across the smaller-degree row

Group the symmetrized degree-k terms by chosen smaller degree j<=k/2, its e, and the other type. When j=k/2 use ordered type pairs with factor 1/2, which does not affect the argument. For a fixed group let W_delta=c_(j,e,2j-delta) G(t,U). The other row's nonnegative c is constant in the group. Unrealized types have coefficient zero. If j<=48k/100 all pairs are good. Otherwise define

    delta_0=ceil(j-48k/100), h=floor(3k/1000).

Good pairs have delta>=delta_0. We prove W_(delta+1)>=(21/20) W_delta for all nonnegative integer delta<=j-477k/1000, in particular through delta_0+h-1. For a realized type in this range,

    d>=j+477k/1000>=957k/1000,
    e>=j-delta>=477k/1000,
    1434k/1000<=m<=3k/2,
    j-2delta>=454k/1000,   delta<=23k/1000.

Using k>=10000, the lower bound L in (1) is >=102k^2/1000, and 2m(delta+1)<=70k^2/1000. Explicitly,

    L >= ((454/1000)^2-(23/1000)^2) k^2/2
           - (454/1000+23/1000) k/2 >= 102k^2/1000.

For either argument x=t,U in the inner product,

    f_(e,d-1)(x)/f_(e,d)(x) = d/(x-m+1)
           >= (957/1000)/(274/100-1434/1000+1/10000) > 73/100

when old f is nonzero, and the cross-multiplied inequality is trivial otherwise. The same factor lower-bounds the change in each summand of G on merging this row. Combining with (1),

    W_(delta+1) >= (102/70)(73/100) W_delta >= (21/20) W_delta.

This covers impossible types as zero terms; positive types have an actual merge and stay within the group. All indices used have d>=2 before merging.

Put rho=21/20. If there is positive bad weight, W_delta0>0 by growth. The bad sum is bounded by geometric series W_delta0/(rho-1), while good sum from delta_0 through delta_0+h alone is at least W_delta0 (rho^(h+1)-1)/(rho-1). Since h>=30, rho^31-1>5/2 (already the first three nonconstant binomial terms sum to more than 5/2). Good weight is strictly greater than 5/2 times bad. If bad weight is zero there is nothing to compensate.

Multiply the margin inequalities of Section 2 by c and sum the group. Its outward difference is nonnegative, and strictly positive whenever bad weight was positive. Sum all groups. Strict positivity of the full difference also follows independently from the pair of the factorial type of degree zero and a realizable type with one marked adjacency and k distinct earlier smaller witnesses: their inner products are positive for n>=271k/100, their base factorial ratio strictly increases outward, and their convex-ratio factor is positive. Other groups cannot cancel this.

Telescoping the one-step comparisons from (n+a,n+b) to (n,n+a+b) proves the theorem, with arbitrary positive gaps.

## 5. Scope and reproducibility

[Exact Python diagnostic](check-witness-merger-tp2-agent9.py) verifies the rational inequalities, 10,584 additional convex-ratio comparisons, 422 actual compressed witness mergers (both classes through three marks), and four weighted double-counting inequalities. These are diagnostics, not the proof's domain. No enumeration premise for large k or gaps.

This is a genuine aggregate improvement below the sharp separate-pair threshold. Better merger counting or merging forced adjacency edges as well as standalone witnesses may reduce active support further. General balanced coefficients above the linear low band and (I),(II) remain open. No original-solution count increment. Source [Deb P1.7.3a/b](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html); scoped external priority and independent review pending.
