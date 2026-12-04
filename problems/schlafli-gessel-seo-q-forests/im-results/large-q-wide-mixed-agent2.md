# Explicit analytic large-q frontier for 1<=R<=2

Agent 2, 2026-12-04, #1169. This is a quantitative analytic companion to the earlier non-effective [large-q asymptotic theorem](large-q-frontier-agent28.md) and to [the continuous R<=1 theorem](frontier-continuous-agent33.md), not a claim that the large-q asymptotic regime itself is newly discovered.

**Theorem.** For q>=2048, q-1<=rho<=2q-1, all physical masses 0<K<=1+rho, the numerical Stieltjes set on y>=0 is one closed interval [0,u+v z_*]. Its endpoint is independent of K, locally real analytic, with a simple strictly downward shifted crossing and all other Hankels coercive. In p=1/q, R=p(1+rho), L=z p^5 coordinates, 1<L_*<64. No computer-assisted positivity or finite-Hankel truncation is needed.

## 1. Uniform coefficients and permanent exclusion

Use the exact notation and identities of sections 1 and 2 of [Agent 33's proof](frontier-continuous-agent33.md): a_j=1+(R-p)p^(j-1), C_n=prod_(j<n)(a_j+L p^(n-5)), A_n=p^((5-n)(n-1))C_n for n<=5, B_s[i,j]=p^((i-j)^2)C_(s+i+j). Work throughout with 0<p<=1/2048, 1<=R<=2, 0<=L<=64.

Write e_km for the degree-k elementary symmetric polynomial in a_1,...,a_m. Since 2-p<=a_1<=3 and 1<=a_j<=1+2p for j>=2, the following outward rational bounds hold:

    e12 in [2.9,4.1], e22 in [1.9,3.1],
    e13 in [3.9,5.2], e23 in [4.9,7.2], e33 in [1.9,3.2],
    e14 in [4.9,6.2], e24 in [8.9,12.4],
    e34 in [6.9,10.4], e44 in [1.9,3.2].

All decimals in this proof are exact rationals. Eliminate the unit zeroth pivot of B_1 and scale coordinate 1 by p. Its leading 2x2 block has entries a=a1c L+a0c, b=b2c L^2+b1c L+b0c, d=d3c L^3+d2c L^2+d1c L+d0c, with the exact coefficient identities in Agent 33. Direct substitution yields

    2.89<=a1c<=4.1, 1.89p^2<=a0c<=3.1p^2,
    0<=b2c<=5.2, 0<=b1c<=7.2p, 0<=b0c<=3.2p^2,
    4.89<=d3c<=6.2, 8.89<=d2c<=12.4,
    6.89<=d1c<=10.4, 1.89<=d0c<=3.2.

For P=ad-b^2=sum P_k L^k, coefficient multiplication gives

    3.5p^2<=P0<=10p^2, 5.4<=P1<=14,
    19.8<=P2<=43, 25.6<=P3<=51, P4=-(1-p)^4.

For example P3>=2.89*8.89-2*7.2p*5.2>25.6; P2>=2.89*6.89-(7.2^2+2*3.2*5.2)p^2>19.8. The other lower bounds follow from the same multiplication; all terms used for upper bounds are nonnegative except the subtracted b-products. At L=64, P/L^4<=-(1-1/2048)^4+51/64+43/64^2+14/64^3+10/(2048^2*64^4)<0. The [global TN3 sign theorem](frontier-tn4-agent8.md) then permanently excludes L>=64. At 0<=L<=1 the positive low coefficients and P4>=-1 imply P/a>=1.

## 2. Uniform tail and physical mass gate

For n>=2, C_n>=1.99. The baseline lambda<=3 exp(2p/(1-p))<3.01. In particular for n>=6,

    C_n <=3.01 exp((n-1)L p^(n-5)) <4.2,
    C_n'<= (n-1)p^(n-5) C_n,

where prime means L derivative. For n>=7 improve C_n<3.02 and C_n'<=19p^2, since (n-1)p^(n-5) decreases. The raw tail of either B_s on original indices >=3 is >=1.98 I: off-diagonal row sum <=8.4(p+p^4/(1-p^5))<.01.

At worst K=R/p, eliminate original indices zero and one from B_0 exactly as in Agent 33. Put b_j=p^(j^2)C_j, c_j=p^3(B_0[1,j]-R b_j) for j>=2, and A2'=A2-Rp^4=L+p^3(1-p)(1+R), A3'=A3-Rp^4 A2, A4'=A4-Rp^4 A2^2. The second pivot p^-3 A2' is positive. Write J=(A2' A4'-A3'^2)/p. Its four cubic coefficient formulas in Agent 33 give

    j3>=3.89, j2>=4.8p, j1>=1.8p^2, jc>=3.6p^5.

For clarity, bounds on the negative contributions to j2/p, j1/p^2 and jc/p^5 respectively are 23.01p^2+10.5p^3, (2*4.1*3.1+14.4)p^3+54p^7, and 9.61p^2+6.4p+54p^7. The positive term for jc/p^5 is at least (2-p)*1.9. Since A2'<=L+3p^3, coefficient comparison proves J/A2'>=L^2+p^2 throughout L>=0.

On tail indices j>=3 the exact entries give

    ||b|| <=4101 p^5,   ||c|| <=4p^4(L^3+1),
    0<=A3'/A2'<=L+3p.

Indeed b3=p^5 A3 with A3<=L^2+4.1p^2 L+3.1p^4, b4=p^13 A4, b5=p^25 A5. Use A4<=(L+3p)^3, A5<=(L+3)^4, and the geometric Gaussian remainder from n>=6. For c, the first two raw terms are p^4 A4 and p^12 A5. All the remaining raw terms plus R p^3 ||b|| contribute <.001p^4; (L+3p)^3<=4L^3+108p^3. The A3' upper bound follows from A3'<=A3 and A2'>=L+1.9p^3. Its nonnegativity follows from the positive coefficients of A3-Rp^4 A2.

The eliminated unshifted tail differs from the raw tail by rank-one corrections of norms at most 2(4101)^2 p^9 and

    16p^5(L^3+1)^2/(L+1.9p^3)
       <=32p^5 L^5+17p^2.

Their sum is <.01, so the tail is >=1.9 I. After scaling coordinate two by p, the raw cross row has norm <=p^2(A5+5p^3). On [0,64], the positive coefficients of A5 give A5<=3.2+290000 L. The zeroth correction has norm <=540000 p^6, as b2=p A2; the first correction has norm <=4p^2(L+3p)(L^3+1), by the formulas of Agent 33. Thus the total cross row has norm <=p^2(3.3+1340000 L). Its energy in the inverse tail is at most

    (L^2+p^2) [(3.3)^2 p^2+(1340000)^2 p^4]/1.9
    <.06 (L^2+p^2).

The scaled scalar J/A2' dominates this strictly. Hence B_0 is coercive for all 0<=L<=64 at the worst physical mass; smaller K only increases its zeroth diagonal.

## 3. Shifted positivity and a global normalized scalar derivative

After eliminating the shifted zeroth pivot and scaling coordinate one, write u,v for the cross rows from indices 1,2 into j>=3, as in Agent 33:

    u3=p^5(A5-A2 A4), v3=p(C6-p^5 A3 A4),
    uj=p^(1+(j-1)^2)(C_(j+2)-p^(2j-3) A2 C_(j+1)), j>=4,
    vj=p^((j-2)^2)(C_(j+3)-p^(4j-4) A3 C_(j+1)), j>=4.

The following estimates are uniform for 0<=L<=64:

    ||u|| <= 43000000 p^5, ||u'|| <=3000000 p^5,
    ||v|| <=4.21p, ||v'|| <=22p^2,
    ||b0|| <=263000 p^6, ||b0'|| <=12400 p^6,

where b0 is the eliminated zeroth row on j>=3. To verify the first two, bound A5 and A2 A4 individually by 67^4 and their derivatives by 4*67^3; the sum is <4.1e7 and <2.5e6 respectively. For j>=4 the first bracket of uj has magnitude <5, derivative <1, by the C_n tail bounds (the only exceptional C5 in the second term is bounded by 67^4). Their Gaussian sums are bounded by 5p^10/(1-p^7) and p^10/(1-p^7). For v3 the main term is bounded by 4.2p, its derivative by 21p^2; the product correction is bounded by 67^5 p^6 and its derivative by 5*67^4 p^6. The j>=4 brackets and derivatives are bounded by 5 and 1, giving sums <=5p^4/(1-p^5) and p^4/(1-p^5). These imply the stated v bounds (in particular 5*67^4 p^4 + p^2/(1-p^5)<1). Finally b0_3=p^6 A4, b0_4=p^16 A5, and their derivatives follow from A4<=(L+3p)^3 and A4'<=3(L+3p)^2. The remaining Gaussian terms give the stated b0 bounds.

Eliminate a>0. The final shifted tail T is the raw tail minus b0 b0^T and uu^T/a. Since a>=1.89p^2, the two corrections have sum of norms <.01, so T>=1.9 I. The residual cross row r=v-(b/a)u satisfies ||r||<=4.3p because b/a<=2L+2 by the coefficient bounds. Write H=r^T T^-1 r. Thus 0<=H<=10p^2. At 0<=L<=1, P/a>=1 and the shifted scalar P/a-H is strictly positive.

For 1<=L<=64, a>=2.89L and |(b/a)'|<=10 (differentiate the quotient using b/a<=2L+2). Consequently ||r'||<=30p^2. The raw shifted tail derivative norm is <=19p^2 times the Gaussian row sum <1.002, and the two rank-one derivative corrections are bounded by 2||b0||||b0'|| and 2||u||||u'||/a+||u||^2 |a'|/a^2. The displayed constants imply ||T'||<=30p^2. Differentiating the inverse therefore gives |H'|<=150p^3.

Set t=1/L, f=P/(a L^3)=(P4+P3 t+P2 t^2+P1 t^3+P0 t^4)/(a1c+a0c t). The numerator of f_t after multiplying by (a1c+a0c t)^2 is

    a1c P3-a0c P4 + 2a1c P2 t
    +(a0c P2+3a1c P1)t^2
    +(2a0c P1+4a1c P0)t^3 +3a0c P0 t^4.

Every coefficient is positive, and f_t>=2.89*25.6/(4.1+3.1p^2)^2>4. The actual scalar after both infinite eliminations, normalized by L^3, is f-H/L^3. Its derivative in t differs from f_t by at most 30p^2+150p^3, since d(H/L^3)/dt=3H/L^2-H'/L. Hence it strictly increases in t, or strictly decreases in L, throughout 1<=L<=64. It is positive at L=1 and negative at L=64 by P(64)<0. There is exactly one simple root in this range. The permanent exclusion and low-L coercivity prove the full claimed interval. The coercive complements and analytic parameter dependence of the Gaussian-normalized operators give a simple kernel, a strictly downward crossing, and the locally analytic endpoint. The division-by-x argument in [the direct physical-mass proof](centered-crossing-extended-agent2.md) gives all higher-shift coercivity. The known positive law supplies 0<=y<=u. Independent review and external priority remain pending.
