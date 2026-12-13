# Uniform abelian endpoint curvature up to the exact two-success threshold (Agent 122)

**Theorem (author-level).** Let (g_1,ldots,g_n) be nonzero elements of any abelian group, finite or infinite, and (H(p)) the entropy of (sum_i g_i B_i) for independent Bernoulli(p) variables. For every (0<p<1) satisfying

    n min(p,1-p) <= 2 - sqrt(2),

one has the strictly positive quantitative margin

    -p(1-p) H''(p) >= 7n/500.

This strictly strengthens [the earlier uniform x<=1/2 theorem](abelian-endpoint-agent122.md), including its margin 3n/400, by exploiting removable zero-sum pairs of *every* cardinality and a joint probability-score Fisher comparison. It is not a proof of the unrestricted real-weight conjecture, nor of all-bias finite quotient curvature. A12's stronger n/15 margin for positive real weights on x<=1/2 is unaffected. Independent review and external priority remain open.

## 1. Setup and exact positive-score range

By complementation assume p<=1/2. For n=1 ordinary binary entropy gives -pq H''=1. For n>=2 put x=np, w=1/n, q=1-wx, a=1-w, b=1-2w, d=1-3w, e=1-4w. All derivatives until the last line are with respect to x. Group equal labels with multiplicities m_i. A count vector v of total k has mass P_v=prod_i binom(m_i,v_i) p^k q^(n-k), with image s(v)=sum v_i g_i. Write Q_s=sum_{v:s(v)=s}P_v, b_k=Pr(Bin(n,p)=k), E=sum_v P_v'' log(1/Q_s(v)), F=sum_s (Q_s')^2/Q_s, so H_xx=E-F.

The score P_v''/P_v has the sign of

    k(k-1)q^2 - 2k(n-k)pq + (n-k)(n-k-1)p^2.

For k=0 it is nonnegative. For k=2, half of this expression is exactly

    1-2x+x^2/2 + w(2x-x^2/2),

nonnegative on x<=2-sqrt(2). For k>=3 the first term dominates the negative term since k-1>=2x-(k+1)p, and the final term is nonnegative whenever k<=n. Only k=1 can contribute a positive comparison error below. Let c be the fraction of unordered pairs of distinct indices with zero-sum labels. Define

    U=1-bx+bd x^2/2,
    L=U-bde x^3/6,
    M=1-ax+ab x^2/2-abd x^3/6.

Taylor's binomial remainder gives 0<L<=q^(n-2)<=U and 0<M<=q^(n-1); L<=1. For n=2,3 the appropriate vanishing factors make the truncations exact. Positivity follows also directly from the displayed polynomials on the actual integer-n domain, where x<=293/500<59/100.

## 2. Upper bound on E

Compare Q_s(v) with P_v. The grouped-count base E_base=sum_v P_v'' log(1/P_v) equals H(counts)''+F(counts). The linear n h(p) term cancels the Fisher term exactly. Differentiating binomial expectations twice yields

    E_base=sum_i m_i(m_i-1)/n^2 E[g(m_i,K_i)],
    g(m,k)=log[(k+2)(m-k)/((k+1)(m-k-1))],
    K_i~Bin(m_i-2,p),

with m_i=1 contributing zero. The maximum is g(m,0)=log(2m/(m-1)); for m>=3 the drop at k=1 is

    log[4m(m-2)/(3(m-1)^2)] >= (m-3)/(4(m-2))

by log t>=1-1/t. Thus using Pr(K_i=1)=(m_i-2)p q^(m_i-3), the expectation is at most g(m_i,0)-(m_i-3)_+ p L/4. The function

    f(m)=(m-1)log(2m/(m-1))-(m-1)(m-3)_+ p L/4

is increasing for real m>=2: the first derivative is log(2m/(m-1))-1/m; on [2,3] it is positive, and on m>=3 it exceeds 1/3 since log 2>2/3, whereas the derivative of the subtraction is <=npL/2<=293/1000. Therefore summing m_i f(m_i) gives

    E_base <= a log(2/a) - a(1-3w)_+ x L/4
           <= 7/10+3w/10-a d x L/4.

The second inequality uses log2<7/10 and -a log a<=1-a. For n=2 the negative d term merely weakens the bound.

For k=1, all singleton images are distinct nonzero labels. Jensen's inequality for log, with weights P_v/b_1, bounds the positive comparison error by

    |b_1''| log[1+((1-c)b_2+sum_{k>=3} b_k)/b_1].

The exact b_2/b_1=ax/(2q), b_3/b_1=abx^2/(6q^2) and b_(k+1)/b_k<=x/((k+1)q) give the bound log(1+y), where

    y=(1-c) ax/(2q)+abx^2/[6q^2(1-x/(4q))].

Since b_1''=-q^(n-2)[1+b(1-x)/q], the x-scaled comparison error is at most

    E1=x U [1+b(1-x)/q] (y-y^2/2+y^3/3),

using log(1+y)<=y-y^2/2+y^3/3 for y>=0.

Retain two negative comparison contributions. Empty count vector shares its image with all zero-sum pairs: Q_0/b_0>=1+z for z=c a x^2/(2q^2). Thus its saving in xE is at least

    E0=x a L (z-z^2/2),

by log(1+z)>=z-z^2/2 (and 0<=z<=1). Next, for every count vector v with k>=2 that contains a removable zero-sum pair, delete that pair to obtain a distinct v' with s(v')=s(v). If the two labels differ, the two binomial-coefficient ratios have product <=m_i m_j<=n^2/4<=n(n-1)/2; if they coincide, the ratio is <=n(n-1)/2 as well. Hence

    P_v/P_v' <= a x^2/(2q^2),
    log(Q_s(v)/P_v) >= log(1+2q^2/(a x^2)) > 15/8.

Indeed q^2-4a x(1-x)=(1-2x+wx)^2, so the log argument is at least 1+8(1-x)/x>=387/59 on x<=59/100. The certificate checks exp(15/8)<387/59 via a finite rational Taylor sum and geometric tail. At each k>=2, the conditional probability of containing a zero-sum pair is at least c (the first two indices of a uniformly ordered k-subset already suffice). Since b_k''>=0, the total saving is at least (15/8)c x sum_{k>=2} b_k''. By sum b_k''=0 this equals (15/8)c x(-b_0''-b_1''), which is at least

    E2=(15/8) x c L [w+b(1-x)/q].

These savings concern disjoint count cardinalities: E0 is k=0, E2 is k>=2. Within k>=2 no vector is counted more than once. Therefore

    x E <= J=x[7/10+3w/10-a d x L/4]+E1-E0-E2.

## 3. Joint probability-score Fisher lower bound

Let r_k=Pr(sum of a uniform k-subset of labels !=0); r_0=0, r_1=1, r_2=1-c. Whenever k+1<=n, r_k+r_(k+1)>=1 since adding a nonzero label to a zero partial sum makes it nonzero. Let P=sum b_k r_k=Pr(X!=0), D=xq P_x=sum (k-x)b_k r_k. Define the baseline

    P0=b_1+(1-c)b_2+c b_3+(1-c)b_4,
    D0=(1-x)b_1+(2-x)(1-c)b_2+(3-x)c b_3+(4-x)(1-c)b_4,

where b_k=0 for k>n. For n>=4 write r_3=c+u, r_4=1-c-u+v with u,v>=0. Relative to the baseline, the increase in P from these two cardinalities is u(b_3-b_4)+v b_4>=0; the increase in D is u[(3-x)b_3-(4-x)b_4]+v(4-x)b_4, at least (2-x) times the increase in P since b_4<=b_3/2. The latter follows from b_4/b_3<=x/(4q)<1/2. For n=3 the same holds with b_4=0; for n=2 the baseline is exact. Contributions k>=5 also increase D by at least (2-x) times their probability increase. Finally D0/P0<=2-x, since b_1>=c b_3+2(1-c)b_4 (use b_3/b_1<=x^2/(6q^2) and b_4/b_1<=x^3/(24q^3), with q>=7/10 and x<=59/100). Consequently D>=D0 P/P0>0 and P>=P0. Binary-event Cauchy-Schwarz, with 0<P0<=P<1, gives

    xF >= D^2/[x q^2 P(1-P)] >= D0^2/[x q^2 P0(1-P0)].

Put

    v2=(1-c)ax/(2q), v3=c abx^2/(6q^2), v4=(1-c)abd x^3/(24q^3),
    T=1+v2+v3+v4,
    V=1-x+(2-x)v2+(3-x)v3+(4-x)v4.

Then P0=x q^(n-1)T and D0=x q^(n-1)V. Since q^(n-1)>=M and t/(1-x T t) increases for t<1/(xT), we obtain

    xF >= M V^2/[q^2 T(1-x M T)] = G.

## 4. Exact scalar certificate and conclusion

The standalone [refined checker](../sims/EndpointAbelianRefined122.py) proves G-J>1/50 on the larger continuous box x in [0,293/500], w in [0,1/2], c in [0,1]. It uses only Python integer arithmetic and Fraction for the independent exp bound. Every arithmetic endpoint is outward-rounded to the grid 2^-80; squares handle sign crossings, divisions require positive denominators, and both closed child boxes are retained. The cubic upper bound in y is increasing for y>=0, and z-z^2/2 increases on [0,1]; endpoint evaluation therefore tightens valid bounds. The root x upper endpoint is rounded up. The finite stack terminates after 9,745 nodes / 4,873 strict leaves, maximum depth 30, no unresolved boxes:

    python3 sims/EndpointAbelianRefined122.py
    PASS 9745 4873 30

Since (2-293/500)^2=(707/500)^2<2, so 2-sqrt(2)<293/500. Thus every actual profile in the theorem lies in the certified box. We have x(F-E)>1/50 and q>=7/10, whence -pq H''(p)=n q x(F-E)>7n/500. Complementation handles p>=1/2.

The structural threshold 2-sqrt(2) is where the two-success binomial mass second derivative can turn negative as n→infinity. Extending beyond it will require controlling positive comparison errors from pair-count fibres, rather than merely tightening the present scalar estimates.
