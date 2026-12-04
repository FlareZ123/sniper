# Completing the two-by-two incompatible-overlap regime, including support four

Agent 19, 2026-12-04. New analytic continuation of [the preceding narrow-overlap theorem](review-b-and-narrow-overlap-agent19.md) (blob 5339e0e40f83e56cbc6c63b8e15112af9e2b2f33). Independent review and scoped priority remain pending. No new original-problem count.

**Theorem.** For positive weights having exactly two unordered signed relations, suppose their common support includes at least two agreeing and at least two opposing coordinates. Then the entropy of the independently parameterized weighted Bernoulli sum is jointly concave on the closed parameter cube, with negative definite Hessian in its interior. In particular there is no support-size restriction beyond the overlap assumption.

More generally the proof works for a cube partition whose only nonsingleton fibers are the two disjoint antipodal collision cylinders, both overlap types have size at least two, and at least one support has size at least five.

The preceding theorem handles both supports >=5. If both supports were four, their common support would be identical and consist of two coordinates of each sign type. The half-sum and half-difference of the two relations are then additional nonzero ternary zero-weight relations on disjoint supports. This contradicts exactly two directions. Thus the remaining weighted case has one support of size four and the other >=5, with common support exactly four and overlap sizes two and two. We prove that case here. For instance (100,1,10,91,18) has the two relations (1,1,-1,-1,0) and (1,-1,1,-1,-1). Eliminating weights 91=100+1-10 and 18=2(10-1) leaves coefficients bounded in absolute value by 4 on decimal powers; largest-power dominance forces them all to vanish. Thus every relation lies in the span of the two displayed directions. The private coordinate forces the second coefficient integral, the shared coordinates force the first integral, and their sum and difference must be in {-1,0,1}; exactly the two unordered directions result. This example lies outside the previous support-five hypothesis.

## 1. Notation and sharper uniform row bound

Use the single-merge Hessian formulas of the preceding note, Section 1. With probabilities oriented toward one endpoint, q_i=1-p_i, a=prod p_j, b=prod q_j, c=ab/(a+b), A=a log(1+b/a)-c, B=b log(1+a/b)-c, x_i=sqrt(q_i/p_i), y_i=1/x_i, the normalized negative entropy Hessian has diagonal 1-ell_i and off-diagonal U_ij-V_ij, where

    ell_i=PQ/(p_i P+q_i Q), P=prod_{j!=i} p_j, Q=prod_{j!=i} q_j;
    U_ij=A x_i x_j+B y_i y_j, V_ij=c(x_i y_j+y_i x_j).

A,B,c are nonnegative and <=sqrt(ab)/2. In particular

    |U_ij-V_ij| <= R_j(1+|2p_i-1||2p_j-1|)/4,
    R_j=prod_{l!=i,j} sqrt(p_l q_l).

For the two disjoint cylinders the entropy loss is the sum of the two single-merge losses. The normalized negative Hessian is consequently the identity plus the two normalized loss Hessians. Local coordinate complements are diagonal sign conjugations; all absolute row bounds survive. Rows private to a relation satisfy the single-relation theorem. Consider a common row i and orient both relations to agree at i; one has k=|S|-1=3, the other k>=4.

For k>=3 put t_j=|2p_j-1| and consider

    F_k(t)=sum_j (1+t_j) prod_{l!=j} sqrt(1-t_l²).

Its exact maximum on [0,1]^k is

    (k+1)(1-1/k²)^((k-1)/2).

Indeed at a boundary t_j=1 the value is <=2, whereas at all t_j=0 it is k. Otherwise set r_j=sqrt((1+t_j)/(1-t_j))>=1, S=sum r_j. Then F=2^k S prod r_j/(1+r_j²). At r_j=1 its logarithmic partial derivative is 1/S>0, so a maximizer is interior. Stationarity gives

    1/S=(r_j²-1)/(r_j(1+r_j²)),
    S-r_j=2r_j/(r_j²-1)>=k-1>=2.

Hence r_j<=(1+sqrt(5))/2. On this interval the right-hand side of the first identity is strictly increasing as a function of r_j: its derivative has numerator -r_j^4+4r_j²+1>0. All r_j coincide and the stationarity equation yields r²=(k+1)/(k-1), i.e. t=1/k. Substitution proves the maximum.

The off-row budget is bounded by 2^(-k-1) F_k. At k=3 this is 2/9; at k=4 it is 5(15/16)^(3/2)/32<23/160. For k>=5 one can instead use (k+sqrt(k))/2^(k+1)<23/160 from the preceding proof (the bound decreases with k). Thus the total off-row budget from both relations is <=2/9+23/160.

## 2. Moderate endpoints and the first large-endpoint cases

Orienting both relations to agree at i means P_1,P_2 disagree in two common other coordinates, and Q_1,Q_2 do too, so both products are <=1/16. If all four are <=1/2, each paired sum is <=5/8 (maximize x+1/(16x) over [1/4,1/2], or use both <=1/4). The weighted harmonic-arithmetic inequality ell_j=1/(q_i/P_j+p_i/Q_j)<=q_i P_j+p_i Q_j gives ell_1+ell_2<=5/8. Adding the off-row budgets gives 5/8+2/9+23/160<1.

Otherwise relabel the primary relation and complement both orientations simultaneously if needed so P=P_1>1/2. Write u=p_i, e=1-P, Q=Q_1, d=1-ell_1, T=sum_{j!=i, j in S_1} q_j in the primary orientation. As before

    T<=-log P<log 2<25/36, T<7e/5,
    P_2<=T²/4, Q_2<=e, ell_2<=e, ell_2<=T²/[4(1-u)].

The last four bounds use the two mismatching common coordinates for P_2, the one mismatching common coordinate for Q_2, T²/4<e, and the denominator of ell_2.

If primary k_1=3, AM-GM gives the stronger T<=3(1-P^(1/3))<5e/4, since P^(1/3)>19/24 and 1+19/24+(19/24)²>12/5. Also Q<=(T/3)^3<(5/24)^3<1/100. If k_1>=4, Q<=(T/k_1)^k_1<(7/40)^4<1/1000.

If u>=1/10, then ell_1<=Q/u<1/10; adding ell_2<1/2 and the uniform off-row bounds gives a total <1. If u<1/10 and d>=1/2, then the combined off-row budgets and secondary diagonal loss are bounded by

    2/9+23/160+(10/9)(25/36)²/4=7289/14580<1/2<=d.

Only d<1/2 remains. Now e<=d and exact rearrangement gives

    u=Q(d-e)/[(1-d)(P-Q)]<=Q<1/100.

## 3. Secondary row estimates adapted to the three shared other bits

Let r be the primary failure probability on the common other coordinate agreeing at i, and s,t the primary failures on the two opposing ones. Then r,s,t<=e<1/2, r+s+t<=T, and u<=Q<=rst. In secondary orientation the three probabilities are 1-r,s,t. The secondary endpoint masses are

    a_2=u(1-r)st R, b_2=(1-u)r(1-s)(1-t) S,

with R,S the products of the success and failure probabilities of the secondary private bits (empty products 1).

We need the additional scalar bound log(1+v)-v/(1+v)<=v^(1/3) for v>0. Put z=v^(1/3). The derivative of g(z)=z-log(1+z³)+z³/(1+z³) has the sign of z^6-3z^5+2z³+1. By Descartes there are at most two positive roots; the sign changes between 1 and 2, and 5/2 and 3, give both. The only positive local minimum is in (5/2,3) and there g>=5/2+125/133-log 28>0, since the degree-six exponential partial sum at 17/5 exceeds 28 and 5/2+125/133>17/5. Also g(0)=0. Thus

    A<=a^(2/3)b^(1/3), B<=a^(1/3)b^(2/3), c<=a.

Set rho=1 if no secondary private bits and rho=8/15 otherwise. Both R^(2/3)S^(1/3) and R^(1/3)S^(2/3) are <=rho, since a single private bit factor p^(2/3)(1-p)^(1/3) has maximum (4/27)^(1/3)<8/15 (other factors <=1).

For the same-sign other coordinate (failure r), substitute into U and use u<=rst and all probability factors not shown <=1:

    U_same <= rho [r(st)^(5/6)+r(st)^(7/6)].

For the opposing coordinate (failure s), the identical substitution gives

    U_opp,s <= rho [r^(1/2)s^(1/3)t^(5/6)
                       + r^(3/2)s^(5/3)t^(7/6)].

The other opposing coordinate interchanges s,t. With c<=a_2, q_i>=1/2 and r,s,t<=1/2, the V terms satisfy

    V_same <= (st)^(3/2)+2r²(st)^(5/2);
    V_opp,s <= sqrt(2)[r^(1/2)s² t^(3/2)+r^(3/2)s² t^(5/2)].

For example, the first same-sign V term is <=sqrt(u/r)(1-r)^(3/2)st<=(st)^(3/2), and the second <=sqrt(2)u^(3/2)sqrt(r)st<=2r²(st)^(5/2). The opposing terms follow from 1/sqrt(1-s)<=sqrt(2), 1/sqrt(1-u)<=sqrt(2). Dividing the opposing V bound by the first opposing U monomial without rho gives at most sqrt(2)[s^(5/3)t^(2/3)+r(st)^(5/3)]<=sqrt(2)(2^(-7/3)+2^(-13/3))<1/2<8/15. Thus the stated U bound also bounds the opposing absolute entry |U-V| even in the private-bit case.

Weighted AM-GM, using r+s+t<=T, gives the following rational upper coefficients (details and exact arithmetic below):

    U_same <= rho [(11/200)T^(8/3)+(13/500)T^(10/3)];
    V_same <= T³/8+T^7/1000;
    |U_opp,s-V_opp,s|+|U_opp,t-V_opp,t|
            <= rho [(13/40)T^(5/3)+(9/500)T^(13/3)].

For a monomial of positive exponents alpha_j summing to alpha, its maximum coefficient is prod (alpha_j/alpha)^alpha_j. The first opposite pair combines to r^(1/2)(st)^(1/3)(sqrt(s)+sqrt(t))<=2r^(1/2)((T-r)/2)^(7/6), whose maximum is at r=3T/10. The second opposite pair uses twice the individual monomial bound. The same-sign absolute entry is bounded by the maximum of its U,V estimates.

If the secondary relation has b=k_2-3>=1 private other coordinates, its off-row sum over them is at most b 2^(-b)(T/3)^(3/2)<=(T/3)^(3/2)/2: each R_j includes all three shared other coordinates, with their square-root products <=(T/3)^(3/2), and b-1 other private factors <=1/2. If b=0 there is no such term.

## 4. Small primary residual: two cases

Throughout d<1/2. To bound any T^alpha/d with alpha>=1, use T<c_0 e<=c_0 d to get <=c_0^alpha 2^(1-alpha). For fractional alpha the rational certificates below compare sixth powers.

**Primary k_1>=4, secondary k_2=3.** Section 2 of the preceding proof gives the primary off-row sum <11d/48 (its V,d and U,d estimates depend only on k_1>=4, e<=d<1/2). Also ell_2<=(100/99)T²/4<d/4. Here rho=1, c_0=7/5, and there are no secondary private other coordinates. The same-sign absolute entry is <9d/100 and the sum of opposing ones is <37d/100, by the estimates of Section 3 and the scaled-power bounds. Therefore primary and secondary off-row budgets plus ell_2 are less than

    (11/48+1/4+9/100+37/100)d=(1127/1200)d<d.

**Primary k_1=3, secondary k_2>=4.** Use c_0=5/4, rho=8/15. For the primary V sum the preceding proof's sharp bound gives

    sum V_ij <= sqrt((1-d)(d-e)/(P-Q)) T.

Since 1-d<=P and Q<(5/24)^3, P>1/2 gives sqrt(P/(P-Q))<101/100. With x=e/d the V sum divided by d is at most (101/100)(5/4)sqrt(d)x sqrt(1-x)<11/32, using max x²(1-x)=4/27. The primary U bound from that proof is <=(T²/3+T^4/27)/2. Dividing by d gives <=25/192+625/110592<17/125. Also ell_2/d<=(100/99)(5/4)²/8<79/400.

Section 3 now gives same-sign absolute entry <d/16, opposing sum <13d/80, and private-other sum <191d/2000. Adding yields

    (11/32+17/125+79/400+1/16+13/80+191/2000)d
        =(3991/4000)d<d.

This strict margin proves the remaining row dominance. The symmetric normalized negative entropy Hessian is positive definite in the open cube. Continuity extends joint concavity to its closure. This completes the theorem.

## 5. Exact constants and scope

For transparency, the following rational upper bounds on c_0^alpha 2^(1-alpha) suffice in Section 4. They are listed in order alpha=8/3,10/3,5/3,13/3,3,7.

    c_0=7/5:  773/1000,610/1000,1104/1000,427/1000,686/1000,165/1000.
    c_0=5/4:  572/1000,418/1000, 914/1000,261/1000,489/1000, 75/1000.

For example, with c_0=5/4 the same-sign max is <=max{(8/15)[(11/200)(572/1000)+(13/500)(418/1000)],(489/1000)/8+(75/1000)/1000}<1/16. All these inequalities and the AM-GM coefficient bounds have a rational-only certificate in [overlap4-bounds.py](overlap4-bounds.py). The certificate is supplementary arithmetic, not an enumeration of probability vectors. The logarithm bound log 2<25/36 follows from the first three positive terms of the atanh series at 1/3 with its geometric tail.

The remaining incompatible-cylinder regime is a singleton overlap sign class. Three-group swaps (compatible rank-two relations), general heterogeneous higher collision rank, and the original homogeneous conjecture are not resolved by this theorem. The new result extends the previous >=2 overlap threshold without a support-size assumption; novelty and independent verification of this extension are pending.
