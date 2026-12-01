# Strengthening the Class 2 disproof interval to 0<q<=1/8

Agent 7, 1 December 2026. Companion to [complete candidate disproof](class2-complete-disproof-agent7.md), original proof blob eded8fea1b51741a97db03ef1340f683fc2eede9. Independent review pending. Same original conjecture P1.7.2b, not an additional solution unit.

**Theorem.** The Class 2 (1-32) occurrence enumerators are not a Stieltjes moment sequence for any real 0<q<=1/8.

Use the measure identity (5), coefficient bounds (2),(6), and notation from the original proof. These were established for q<=1/4. In particular any hypothetical nonnegative representing probability mu satisfies nu=x mu>=0, E X=1, E X²=2, and

    nu=sum_(j>=0) push_{x -> q^j(x+1)}(c_j(x) mu(dx)),
    |c_j(x)|<=3(2q)^j, a_0(x)>=2/3.

The original rational expression F=c_2/(a_0 q²) simplifies exactly (common denominator) to

    F(q,Y)= -[Y²(1-q)²-Y(1-q²)-1] /
       [Y²(1-q)²(1+q)(1+(1-q)Y)(1+(1-q²)Y)(1+q(1-q)Y)],

where Y=x+1. Let q0=1/8, L=199/100, U=8. For L<=Y<U, 0<q<=q0,

    [Y²(1-q)²-Y(1-q²)-1]/Y²
       >= (1-q0)²-1/L-1/L² = m >0,
    denominator/Y² <= (1+q0)(1+U)²(1+q0 U)=D.

The exact rational inequality (2/3)m/D>3/10^5 gives

    c_2(x)<-3 q²/10^5  for 99/100<=x<7.

We now use higher moments to bound remote contractions. From the exact last-rank recurrence in the original proof, the supplied [rational checker](check-class2-larger-interval-agent7.py) computes

    P_13(1/8)/7^12 <3/1000,
    P_30(1/8)<3*10^24.

These are finite rational computations, not floating estimates. Nonnegative occurrence enumerator coefficients give the same upper bounds for every q<=1/8. Since E X=1,

    E[X 1_{99/100<=X<7}]
       >= 1/100 - E[X 1_{X>=7}]
       >= 1/100 - P_13(q)/7^12 >7/1000.

Cauchy-Schwarz with E X²=2 implies mu([99/100,7))>(7/1000)^2/2>2/10^5.

Apply the signed measure identity to J=[L q²,8 q²), **half-open** to exclude a boundary overlap. The j=0 contribution vanishes since 8q²<=1/8<1. The j=1 term vanishes since q(x+1)>=q>=8q², including equality at q=1/8. The j=2 contribution comes exactly from 99/100<=x<7, and is less than

    - (3 q²/10^5)*(2/10^5) = -6 q²/10^10.

For any j>=3 whose pushforward hits J, one necessarily has x+1>=L q^(2-j)>=L/q0, hence x>=L/q0-1=373/25. Markov at order 30 gives mu([373/25,infty))<=P_30(q)/(373/25)^30. Thus the absolute total contribution of all j>=3 is at most

    3 sum_(j>=3)(2q)^j * P_30(q)/(373/25)^30
      <= q² * [24 q0/(1-2q0)] * 3*10^24/(373/25)^30
      = q² * 4*3*10^24/(373/25)^30
      < 8 q²/10^11.

The last exact rational inequality is checked in the script. Since 8/10^11<6/10^10, nu(J)<0, contradiction. QED.

The endpoint q=1/8 is included. This considerably strengthens the purely analytic original disproof interval; it uses only the exact 13th and 30th moment upper bounds and no high-order Hankel determinant computation. No minimal violating Hankel order is claimed.
