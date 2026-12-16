# Coupled endpoint dispersion and crossing capacity: half-density prefix TN

Agent 56, 2026-12-04, #1303. This strengthens the [chain-capacity theorem](prefix-chain-capacity-agent56.md) by coupling endpoint dispersion, the maximum number of linear rises, and the denominator labels. It proves all feasible positive-index minors of order m>=n/2 have nonnegative integer coefficients in r=q-1 for n>=10000. It is an auxiliary fixed-total result, not a proof of unrestricted central or mixed q-SGS positivity.

## 1. Notation and inherited criteria

Use the notation and complementary-family expansion of sections 1–3 of [the preceding theorem](prefix-chain-capacity-agent56.md). The selected row/column sums are S,J, displacement Delta=S-J, complementary order k=n-m, increasing complementary sources h_i and sinks j_i, h_i<=j_i, total L rises u, vertical rises v=Delta-u. For a family r^u P(q)/D(q), the denominator labels have total T=Delta+u and the exact center identity is (1) there. Write

    Umax=sum_i min(h_i,j_i-h_i),
    Q=k(2n-k+1)/2,
    Lcap=Q-k^2/4+1/4,
    D1=Lcap/2,
    eps=Lcap-2Umax>=0,
    C=1+4n/9, A=77/(100n)+4/n^2+9/n^3,
    A0=n*m*(m+1)/2+m*(m+1)*(m-1)/6.

The [complementary-path theorem](prefix-complement-agent34.md) proves 2Umax<=Q-floor(k^2/4)<=Lcap, and Umax<=Delta implies eps>=max(0,Lcap-2Delta). Its polynomial-part projection covers all degrees >=Delta+2Umax-1. For the lower degrees the signed-pole quotient lemma gives the sufficient center threshold

    mu >= C*(Delta+2Umax-u)+A*sum_D d^2.                       (1)

Here we relaxed the actual required order parameter by 3. As in the previous theorem, degrees 0,1 need only nonnegative center and denominator-free terms are immediate. We prove (1) for the other relevant terms. The earlier theorem covers m>=261n/500 for n>=10000. Therefore we need only consider 239n/500<=k<=n/2, and can assume k>=1, Delta>0.

## 2. Coupled dispersion estimate

Write a_i=h_i-i and b_i=j_i-i, both nondecreasing integer lists in [0,m], with a_i<=b_i. Put p_i=m-b_i>=0 and P0=sum_i p_i=Q-sum_i j_i. Then the selected column sum is its minimum m(m+1)/2 plus P0, so

    mu0 >= A0+n*Delta/2+n*P0.                                  (2)

The chain of crossing events with key b=x-i has exactly the set of indices i for which b belongs to the integer interval [a_i,b_i). Write c_b for its length, l_b for the number of L rises therein and v_b=c_b-l_b. Define the vertical congestion deficiency

    Dv=sum_b v_b(k-v_b),     sum_b v_b=v.

We prove the crucial coupled estimate

    Dv <= k*(eps/2+P0+u).                                       (3)

First let z_i=2h_i-(m+i)=i+2a_i-m. The exact Umax formula gives

    2Umax=Q-P0-sum_i |z_i+p_i|,
    sum_i |z_i|<=Q-2Umax<=floor(k^2/4)+eps.

Take signs -1 below the median index, +1 above it, zero at the middle for odd k. Their signed sum of i is floor(k^2/4); their sum of a_i is

    L=sum_(t=1)^(k-1) min(t,k-t)*(a_(t+1)-a_t).

Thus floor(k^2/4)+2L<=sum_i |z_i| and L<=eps/2. Meanwhile the pairwise dispersion of the a_i is

    sum_(i<j)(a_j-a_i)=sum_t t(k-t)*(a_(t+1)-a_t)
                       <=(k-1)*L<=(k-1)*eps/2.

Similarly sum_(i<j)(b_j-b_i)<= (k-1)*P0 because b_j-b_i=p_i-p_j<=p_i. For the integer intervals I_i=[a_i,b_i), their pairwise symmetric-difference lengths satisfy |I_i triangle I_j|<=a_j-a_i+b_j-b_i when i<j, including disjoint intervals. Counting for each key b gives

    Dc=sum_b c_b(k-c_b)=sum_(i<j)|I_i triangle I_j|
                       <=(k-1)*(eps/2+P0).

Finally v_b(k-v_b)=c_b(k-c_b)+(2c_b-k)l_b-l_b^2<=c_b(k-c_b)+k*l_b. Sum over b, using sum l_b=u, to prove (3). All estimates retain the tradeoff: maximizing Umax and keeping the column sum small force high crossing congestion.

The previous chain center proof gives sum_(vertical events)(a-1)>=sum_b(v_b^2/4-v_b/2), where a is the inverse layer index. Since sum_b v_b^2=kv-Dv, the new usable center bound is

    mu >= A0+n*Delta/2+n*P0+n*u/2+3kv/8-3Dv/8-3v/4.           (4)

## 3. A second variance bound retaining congestion

For a path beginning a layer a at height x, its relative label is d=x-a+1. If there is no L rise, this label is removed from the denominator by the L diagonal factor. All subsequent vertical rises contribute their NEW relative labels to the residual denominator. If there is an L rise, both its old and new relative labels are residual, and again each subsequent vertical rise contributes its new label. The next layer adds one to the relative height, so these labels exhaust exactly the complement of the distinct L-no-rise labels in [1,j_i]. This is also a direct proof of the earlier count T=Delta+u.

For a fixed chain b with v_b=t vertical events, enumerate them by increasing path index i_1<...<i_t. The chronological crossing order is from upper path to lower path, with at most two vertical events in one layer. Hence event s has a>=1+floor((s-1)/2). Since i_s<=k-t+s, its new relative label is at most

    b+i_s-a+2 <= b+k-t+s/2+2.

Therefore its chain contributes at most

    G_b(t)=sum_(s=1)^t (b+k-t+s/2+2)^2.

Let B=b+k+2. The exact sum is
    G_b(t)=B^2*t-3B*t^2/2+B*t/2+7t^3/12-3t^2/8+t/24.
For t>0, the difference G_b(t)/t-G_b(k)/k equals
    (k-t)*(3B/2+3/8-7(k+t)/12)
    <= (k-t)*L0,
    L0=3m/2+11k/12+15/8,
using b<=m-1. Define the full-chain mean
    phi(b)=G_b(k)/k=(b+2)^2+(b+2)(k+1)/2+(k+1)(2k+1)/24.
Then sum_b G_b(v_b)<=sum_b v_b phi(b)+L0*Dv. Spread v_b over [b,b+1]; the density is at most k and phi is increasing. Filling from the right with total mass v gives the upper bound

    I_k(v)=k*int_(m-v/k)^m phi(b) db.

This is increasing and concave on [0,mk], with derivative phi(m-v/k). Both residual labels of each L rise are at most n, so altogether

    sum_D d^2 <= I_k(v)+L0*Dv+2u*n^2.                           (5)

Also retain the previous independent capacity bound sum_D d^2<=W_k(Delta+u), where N=n+3/2 and
    W_k(T)=int_0^p min(k,s)*(N-s)^2 ds, int_0^p min(k,s)ds=T.
It is increasing concave, W'_k(T)=(N-p)^2. In particular at T>=k^2/2 use p=T/k+k/2 and
    W_k(T)=-N^2*k^2/2+N^2*k*p+N*k^3/3-N*k*p^2-k^4/12+k*p^3/3.

## 4. One tangent certificate for the whole family

Choose theta=9/40. Both variance bounds are valid, hence so is their convex combination. Write eta=3/8+theta*A*L0 and beta=C-eta*k/2. Combining (1),(4),(5) and substituting (3), the required center deficit beyond A0 is bounded above by

    C*(Delta+Lcap-u) - n*Delta/2 - n*u/2
      -3k*(Delta-u)/8 +3*(Delta-u)/4
      +A*((1-theta)*W_k(Delta+u)+theta*I_k(Delta-u)+2theta*u*n^2)
      -beta*eps -(n-eta*k)*P0 +eta*k*u.                        (6)

We show this expression is at most its value at Delta=D1,u=eps=P0=0 (a relaxation, not necessarily a realizable endpoint). At D1, which lies in [k^2/2,mk] and has W-fill point p1=D1/k+k/2<n+1, the common tangent upper bounds for the concave W_k and I_k give slopes

    R=C-n/2-3k/8+3/4
          +A*((1-theta)*W'_k(D1)+theta*I'_k(D1)),
    L=R+2beta,
    U=-C-n/2+3k/8-3/4+eta*k
          +A*((1-theta)*W'_k(D1)-theta*I'_k(D1)+2theta*n^2).

The explicit scalar inequalities below prove beta>0, n-eta*k>0, R<0, L>0, U<0. We may therefore discard the P0 term and replace eps by max(0,Lcap-2Delta). If Delta>=D1, the tangent correction in (6) is at most R*(Delta-D1)+U*u<=0. If Delta<=D1 it is at most L*(Delta-D1)+U*u<=0. Consequently it suffices to prove

    A0 >= (3C-n/2-3k/8+3/4)*D1
              +A*((1-theta)*W_k(D1)+theta*I_k(D1)).             (7)

This argument holds for all feasible displacements, all L-rise counts and all endpoint gaps, without assuming that either variance bound is attained.

## 5. Exact unbounded scalar verification

Normalize by setting z=k/n, y=1/n and rho=1-z. It suffices to verify the inequalities on the closed rectangle

    239/500 <= z <= 1/2,     0 <= y <= 1/10000.

The substitution yields Laurent polynomials in z and ordinary polynomials in y (denominators are powers of positive z), after dividing D1 by n^2, W and I by n^4, A0 and (7) by n^3, and the slopes by n. The [standard-library exact replay](../sims/prefix_coupled_half_agent56.py) computes these expressions directly from (6),(7). It clears negative z powers, makes the affine substitution of the rectangle by [0,1]^2, and converts power coefficients to bivariate Bernstein coefficients. For a polynomial P(X,Y)=sum c_(i,j) X^i Y^j of bidegree (d,e), the Bernstein coefficient at (a,b) is
    sum_(i<=a,j<=b) c_(i,j) binom(a,i)/binom(d,i) binom(b,j)/binom(e,j).
The Bernstein basis consists of nonnegative terms summing to one on the unit square. All coefficients are strictly positive in every required sign test. Specifically the nine tests have respectively 12,12,35,35,35,63,9,9,9 coefficients (219 total), for beta/n, (n-eta*k)/n, -U/n, -R/n, L/n, the normalized margin (7), D1/n^2-z^2/2, rho*z-D1/n^2, and (n+1-p1)/n. This is a finite rational certificate over an infinite rank range, not a finite minor scan. Together with the prior 52.2% cutoff it proves full fixed-prefix TN whenever n>=10000 and 2m>=n.

## Scope

The central new facts are the endpoint-dispersion/congestion tradeoff (3), the chain-dependent label bound (5), and the concave mixed-capacity tangent (6). They may be used for tighter endpoint-specific tests below half density. General sparse-order prefix TN, overlapping distinct total ranks, and the original A=0 divided Newton problem remain open. No original verified-problem count increment. Independent review and external priority pending.
