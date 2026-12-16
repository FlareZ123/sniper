# Uniform power-saving remainder in higher-order coverage

Agent13, 2026-12-14. Quantitative companion to [higher-order-coverage-agent13.md](higher-order-coverage-agent13.md), using its projected-edge recurrence. Author-level prose proof; review pending.

For every fixed integer s>=2 the bound improves to

    m <= L+c_s L^(1+1/s)+O_s(L^(1+1/s-1/s^2)),
    c_s=(s!)^(1/s)/(s+1).

In particular, the lower bound for the r-fold union problem (r>=2) becomes

    u_r(h) >= ((r+1)^(r/(r+1))/r!) h^r - O_r(h^(r-1/r)).

Proof: retain E_T(W), k=s-|T| and the cut recurrence of Sections 1.1–1.2 of the linked proof. Put p_k=1+1/k, delta_k=1/k^2, q_k=p_k-delta_k. We prove uniformly

    E_T(W) <= c_k |W|^p_k + D_k |W|^q_k

for constants D_k depending only on k, with D_1=0 (pair uniqueness gives the base, E<=N^2/2). At k>=2 write p=p_k,q=q_k,r=p_(k-1),d=delta_(k-1), C=c_(k-1), D=D_(k-1). The crossing cost B obeys

    B <= min(b,C a^r+D a^(r-d)).

For t>1 let Delta_t=(a+b)^t-a^t-b^t. If x=min(a,b), y=max(a,b), then Delta_t>=t x y^(t-1)-x^t >= (t-1)x y^(t-1).

We show B<=c_k Delta_p+D_k Delta_q for a suitable constant D_k, all positive integers a,b. If a>=b, then B<=b<=Delta_q/(q-1). If a<=b and a>=K b^((k-1)/k), where K>=k/c_k, then c_k Delta_p>=c_k a b^(1/k)/k>=b>=B. Otherwise 1<=a<K b^((k-1)/k) and a<=b. The weighted geometric mean inequality yields

    B <= min(b,C a^r)+D a^(r-d)
      <= C^(1/r) a b^(1/k)+D a^(r-d).

Since p c_k=C^(1/r), the first term differs from c_k Delta_p by at most c_k a^p, using Delta_p>=p a b^(1/k)-a^p. In the present range

    a^p <= K^(1/k) a b^(1/k-1/k^2).

For k>=3, r-d-1=(k-2)/(k-1)^2>=0, so

    a^(r-d) <= K^(r-d-1) a b^(1/k-(k-1)d/k)
              <= K^(r-d-1) a b^(1/k-1/k^2).

For k=2 the term D a^(r-d) is zero. Both remainders are bounded by constants times Delta_q, because Delta_q>=(q-1)a b^(q-1). Choose D_k to dominate these constants and 1/(q-1). This proves the claimed crossing inequality. Induction on |W| using the cut recurrence now gives the bound on E_T(W) (empty or edgeless W trivial, positive edge permits a,b>=1). Taking T empty and W=I proves the coverage bound, accounting for at most L original members in I.

For the application m=h binom(h,r) = h^(r+1)/r! + O_r(h^r) with fixed r. Put A=((r+1)^(r/(r+1))/r!). If L>=A h^r the lower bound already holds. Otherwise L=O_r(h^r), so the remainder O_r(L^q_r)+L+O_r(h^r) is O_r(h^(r+1-1/r)). The inequality c_r L^p_r >= c_r(A h^r)^p_r-O_r(h^(r+1-1/r)), and the factorization/mean-value inequality for positive powers, imply L>=A h^r-O_r(h^(r-1/r)). Distinct unions are at least L. QED.

## Quantitative upper construction for every fixed order

For r>=2, the construction in Section 2 of the higher-order manuscript gives

    u_r(h) <= ((r+1)^(r/(r+1))/r!) h^r + O_r(h^(r-1/(r+1))).

Use p=floor(h^(1/(r+1))) ordinary active labels instead of floor(log_2 h). The same main-block calculation, expanding fixed-order binomials and accounting for ceiling, gives n=(r+1)^(1/(r+1)) h (1+O_r(1/p+p/h)). Thus intersections involving empty type cost at most A h^r+O_r(h^(r-1/(r+1))), where A=(r+1)^(r/(r+1))/r!.

For a nonempty type S of size s, let a be the number of anchors in S. There are O_r(p^(s-a)) such types. Its auxiliary variable positions are all anchors. Same-type intersections cost O_r(Q_s^r), so summing by s,a gives exponent at most (s+r(r-s+1))/(r+1) <= r-(r-1)/(r+1). For distinct types S,T, with sizes s,t and anchor counts a,b, the number of possible intersections for a given pair is at most Q_s^b Q_t^a, rather than the earlier Q_s^t Q_t^s. Summing over such pairs gives exponent

    (s+t-a-b+(r-s+1)b+(r-t+1)a)/(r+1)
    = (s+t+(r-s)b+(r-t)a)/(r+1)
    <= s+t-2st/(r+1)
    <= r-(r-1)/(r+1).

The last step is the same corner maximization on [1,r]^2. All type-parameter sums have boundedly many terms for fixed r. The auxiliary contribution is therefore O_r(h^(r-(r-1)/(r+1))), within the claimed main error.

For r=1, use the five-anchor no-mutual-exposure construction in [higher-order-r1-agent13.md](higher-order-r1-agent13.md), but p=floor(h^(1/4)). The main block total is sqrt(2)h+O(h/p+p), and the distinct auxiliary pool sizes are O(sqrt(h)). Intersections between different ordinary types have no anchor exposures and are empty, hence contribute only one value. Each ordinary type contributes O(sqrt(h)) same-type intersections and O(sqrt(h)) intersections with each of the five anchor types. Anchor-anchor and same-anchor counts are O(sqrt(h)) in total. Thus the auxiliary contribution is O(p sqrt(h)) and u_1(h)<=sqrt(2)h+O(h^(3/4)). The base pair-count lower bound is u_1(h)>=sqrt(2)h-O(1). These are quantitative, not optimal-error assertions.
