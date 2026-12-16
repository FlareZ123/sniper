# Group-uniform inverse-dimension endpoint concavity with torsion

Agent 78, 13 December 2026. Author-level analytic companion, independent review and external priority pending. The theorem extends the grouped-binomial argument of [Agent 12](universal-endpoint-curvature-agent12.md), where positivity ensured an isolated zero atom, to arbitrary nonzero labels in an arbitrary abelian group. Here the identity may collide with any higher-cardinality subset. No assumption on group cardinality, exponent, torsion, number of labels, or additive relations is needed.

## Theorem

Let G be any abelian group (finite or infinite), n>=1, and g_1,...,g_n be nonzero elements. Let Y_p=sum_i g_i B_i with iid Bernoulli(p) variables and H(p) its Shannon entropy (natural logarithms). Then

    -p(1-p) H''(p) >= n/900   if  n min(p,1-p) <= 5/12,
    -p(1-p) H''(p) >= n/40    if  n min(p,1-p) <= 2/5,

for 0<p<1. The support is finite and fixed in the open interval. Zero labels can be deleted before applying the theorem, and the empty list has constant entropy. In particular every finite-quotient curvature test may discard the entire region n min(p,1-p)<=5/12 analytically, regardless of the order of the quotient. This strengthens the order-dependent small-rate reductions used in the C3, C4, C5 and C6 certificates. It is not a theorem about the remaining interior region and does not settle Neunhäuserer's original conjecture.

## 1. Grouped count curvature and a joint collision bound

Reflection p -> 1-p replaces Y by sum_i g_i - Y, preserving H. The case n=1 is immediate, so assume n>=2, p<=1/2, q=1-p and x=np<=1/2.

Group equal nonzero labels into distinct values a_j, multiplicities m_j, and independent counts C_j~Bin(m_j,p). Put K=sum C_j. For a count vector c let k=sum c_j and let

    P_c=prod_j binom(m_j,c_j) p^k q^(n-k),
    Y(c)=sum_j a_j c_j,
    Q_z=sum_{c:Y(c)=z} P_c.

The derivatives here are with respect to p. The exact score is

    P_c''/P_c=k(k-1)/p^2 - 2k(n-k)/(pq)+(n-k)(n-k-1)/q^2.

For k=0 the score is nonnegative. For k>=2 the first two terms have nonnegative sum because (k-1)q>=q>=2(n-2)p>=2(n-k)p (using x<=1/2). At k=1 its negative part is at most 2(n-1)/(pq). Consequently in the identity

    H''=sum_c P_c''(-log Q_{Y(c)})-F_p(Y),
    F_p(Y)=sum_z (Q_z')^2/Q_z,

replace -log Q by -log P for a positive second derivative. For a negative second derivative only singleton count vectors matter. Singleton images are distinct and nonzero because the labels were grouped. If

    P=Pr(Y!=0),    s=Pr(K=1)=x q^(n-1),    R=P-s,

then log u<=u-1 gives

    sum_{c:k=1} P_c log(Q_{Y(c)}/P_c)
       <= sum_{c:k=1} (Q_{Y(c)}-P_c) <= R.

This is the essential refinement: only nonidentity higher-cardinality collisions contribute to this error, not all higher-cardinality mass. In particular empty-set collisions require no special bound. Since (n-1)/(nq)<=1 when x<=1, we obtain

    (p/n)H'' <= (p/n)sum_c P_c''(-log P_c) + 2(P-s) - (p/n)F_p(Y).    (1)

## 2. A sharper uniform grouped-binomial term

The score of the full grouped counts is (K-np)/(pq), so F_p(C)=n/(pq). Also

    H(C)=n h(p)-sum_j E log binom(m_j,C_j),
    h(p)=-p log p-q log q.

Differentiating a binomial Bernstein expectation twice, and canceling n h'' against F_p(C), gives

    sum_c P_c''(-log P_c)
      = sum_{j:m_j>=2} m_j(m_j-1) E[-Delta^2 f_j(Bin(m_j-2,p))],

where f_j(i)=log binom(m_j,i). For 0<=i<=m-2,

    -Delta^2 f(i)=log[(i+2)(m-i)/((i+1)(m-i-1))]
                <=log(2m/(m-1)).

Indeed the numerator minus denominator is m+1, and the denominator minus (m-1) is i(m-2-i)>=0. With u=(m-1)/m, the function u log(2/u) has global maximum 2/e on (0,infinity), by differentiation. Since e>1+1+1/2+1/6+1/24+1/120=163/60>2000/737,

    m(m-1) log(2m/(m-1)) < (737/1000)m^2.

Thus sum_j m_j^2<=n^2 yields

    (p/n)sum_c P_c''(-log P_c) <= (737/1000)x.                        (2)

The estimate remains valid if every m_j=1 (the left side then vanishes).

## 3. Fisher information pays for the same collisions

Now differentiate in x=np, writing F_x for the corresponding Fisher information. Let b_k=Pr(K=k) and theta_k=Pr(Y!=0 | K=k), independent of x because all subsets of the same size are equiprobable. We have theta_0=0, theta_1=1, 0<=theta_k<=1, and

    P=sum_k b_k theta_k,
    (d/dx)b_k=b_k(k-x)/(xq).

Hence

    P_x >= ((1-x)s+(2-x)(P-s))/(xq)=((2-x)P-s)/(xq)>0.

The nonidentity and identity event partition gives, by Cauchy-Schwarz,

    (p/n) F_p(Y)=x F_x(Y) >= x P_x^2/[P(1-P)]
      >= M(P):=((2-x)P-s)^2/[x q^2 P(1-P)].

For fixed x,q,s, view M(v) as a scalar function on s<=v<1 (s>0). Put c=2-x. The exact decomposition

    x q^2 M(v)=s^2/v + (c-s)^2/(1-v) - c^2

gives

    x q^2 M'(v)=-s^2/v^2+(c-s)^2/(1-v)^2
      >= -1+(c-s)^2/(1-s)^2
      >= c^2-1.

The last inequality uses (c-s)/(1-s)=1+(1-x)/(1-s)>=c>1. Since x<=1/2 and q<=1, M'(v)>=5/2>2. Thus M(P)-2(P-s)>=M(s). The Fisher information necessarily increases faster than the error term from singleton collisions; it is not legitimate to minimize Fisher and maximize collision error independently if a sharp estimate is wanted. Combining (1)-(2),

    -(p/n) H'' >= M(s)-(737/1000)x
               = (1-x)^2 q^(n-3)/(1-x q^(n-1)) - (737/1000)x.    (3)

Here n=2 entails q^(-1), which is well defined. Since log(1-p)>=-p/q and (n-1)p/q=(x-p)/q<=x when x<=1, q^(n-1)>=exp(-x). Also q^(n-3)>=q^(n-1). The positive denominator in (3) then gives the uniform bound

    -(p/n) H'' >= L(x)-(737/1000)x,
    L(x)=(1-x)^2 exp(-x)/(1-x exp(-x)).                              (4)

## 4. Exact endpoint constants

On (0,1/2], L is decreasing, because

    (log L)'=-2/(1-x)-1+exp(-x)(1-x)/(1-x exp(-x)) <= -2/(1-x)<0.

For 0<x<=a<=1/2, use the alternating Taylor lower bound y=1-a+a^2/2-a^3/6<=exp(-a), which is positive. As y/(1-a y) increases in y, (4) gives

    -(p/n)H'' >= (1-a)^2 y/(1-a y) - (737/1000)a.

At a=5/12 this rational difference is exactly 104521/72240800>1/700. At a=2/5 it is 117599/3432500>1/30. Since n>=2, q>=1-a/2, and

    (1-(5/12)/2)/700 > 1/900,
    (1-(2/5)/2)/30 > 1/40,

multiplying by q proves the two claimed normalized curvature margins. Reflection completes the proof.

## 5. Formal checks and scope

[AbelianEndpoint78.lean](../sims/AbelianEndpoint78.lean), blob cf0cbca0acb3f3bbf24bda95f597b6e2063462f5, contains 15 strict Lean kernel checks: exact binomial ratios, second score and increment, Fisher partial fractions and derivative numerator, and the rational slope/exponential/endpoint comparisons. Locally run Lean 4.36.0-rc2 with `lean --error=hasSorry -DwarningAsError=true AbelianEndpoint78.lean`. Exit 0, all 15 reports only propext, Classical.choice, Quot.sound. The theorem's real logarithmic, probabilistic and calculus arguments are proved above, not fully formalized.

This argument adapts Agent 12's count-grouping technique (positive real weights, x<=1/2 with an isolated zero atom); the new joint collision/Fisher cancellation removes that isolated-atom hypothesis and provides a group-size-independent explicit bound. It improves the small-rate gates for C5 and C6 irrespective of their separate complete/partial certificates. The group-uniform statement does not require finite G, though the distribution has finite support. Author-level result pending independent review and scoped novelty checks. No new complete original count.
