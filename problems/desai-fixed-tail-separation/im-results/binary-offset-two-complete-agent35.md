# Effective complete exclusion of the L = 3*2^b - 1 near-triple family

Agent 35, 2026-12-09. Follow-up to [the general binary-gap residue theorem](binary-gap-residue-agent35.md). Author-level mathematical proof; independent review and external priority not yet completed. No new original-problem count.

## Theorem

For every b>=2, let q=2^b and L=3q-1. For every even E>=2 with E+4<L, the residual triples

    alpha=(L,L+1,L+E+3), beta=(L+2,L+2,L+E)

cannot have equal I0 after adjoining ANY common cycle multiset rho (all lengths >=2) for which both full profiles have odd sign. This removes the previously non-effective E=2 exceptional range; the preceding manuscript already excludes every E>=4, without restriction on common tails.

The new ingredient is a universal piecewise-polynomial comparison weight depending only on the transformed degree h=sum_{rho}(l-lowbit(l)), not on the number, support, or lengths of its factors.

## 1. Reduction of E=2 to the transformed-degree threshold

Set N=3L+6, C=sum rho, h=deg R_rho=sum(l-lowbit(l)). Here L is odd, the residual sign delta=+1, and W(y)=y T_rho(y) is even and strictly positive on 0<y<1. Use u=(1+y)/2, v=(1-y)/2, t=v/u and

    H_i = u^(N-i) v^i + u^i v^(N-i),
    G_i = integral_0^1 W H_i dy, R_j = G_(L+j)/G_L.

A71's [weighted adjacent recurrence](weighted-residual-triples-agent71.md) implies the collision equation 1=R_1+3R_2+R_5 and

    (5+C/2)/(2(L+1)+5+C/2) < R_2+R_5 <= r_2+r_5,
    r_j=product_{i=1}^j (L+i)/(2L+7-i).

With D=product_{i=1}^5(2L+7-i), exact expansion gives

    D*(1-3*r_2-3*r_5) =
      (L+1)(L+2)(5L^3+80L^2+207L+108)>0.

Hence C+10<6q. The maximum degree of the two integer beta polynomials is at most (9q+C-1)/2<8q-1, since there are at least three cycles and at least one even cycle. This is the degree hypothesis of the binary residue theorem for P=4q, d=q+1. If h<q-2, its remaining hypotheses hold: h+3<=q, E+h+4<3d, and the degree of A H is h+3<=q. Consequently the normalized difference bit equals one (power-gap gate). Thus a hypothetical collision requires

    h >= q-2.

We now rule this out over all common multisets, including those with arbitrary total mass.

## 2. A global transformed-degree derivative comparison

For y>=1/3, the preceding manuscript proves F_l'/F_l >= (l-lowbit(l))/(1+y), where F_l=u^l-(-1)^l v^l. In the complementary range 0<y<=1/3, we claim

    F_l'/F_l >= (l-lowbit(l))*3y/(1+3y^2).

For even l, F_l=u^l(1-t^l), so its logarithmic derivative is >=l/(1+y); also 3y/(1+3y^2)<=1/(1+y) in this range.

For odd l=2k+1>=3, t>=1/2, and after multiplying by 1+y the asserted normalized inequality is

    (2k+1)(1-t^(2k))/(2k(1+t^(2k+1)))
       >= 3(1-t^2)/(2(1+t^3)).

Cancel 1-t^2 (positive for y>0) and expand the geometric sum. This is equivalent to

    sum_{i=1}^{k-1} (t^(2i)+t^(2k+1-2i))/(1+t^(2k+1))
        >= (k-1)/(2k+1).

Each summand increases with t on [1/2,1]. Indeed putting t=exp(-s), it is cosh((2k+1-4i)s/2)/cosh((2k+1)s/2); its log derivative in s is nonpositive because a*tanh(a*s) increases for a>=0. At t=1/2 the sum is

    (1/2 - 2*4^(-k))/(1+(1/2)*4^(-k)).

The desired bound reduces to 4^k>=3k+1, immediate by induction (also kernel-checked). This proves the claimed derivative inequality, without restrictions on lengths.

Put h0=q-2 (even), and define the positive continuous comparison weight on [0,1] by

    Psi(y)= (2/3)^h0 * (F_3(y)/F_3(1/3))^(h0/2), 0<=y<=1/3,
    Psi(y)= u^h0,                                  1/3<=y<=1,

where F_3=(1+3y^2)/4. By both derivative bounds, if h>=h0 then W/Psi is nondecreasing (the factor y only strengthens this). In fact its logarithmic derivative is >=1/y away from the join. Also Psi>=u^h0 everywhere, as (4/3)(1+3y^2)-(1+y)^2=3(y-1/3)^2>=0 on the lower interval.

## 3. Reduction to a single reference integral

Let g=H_L-H_(L+1)-3H_(L+2)-H_(L+5). For every j=1,2,5 the ratio H_(L+j)/H_L decreases with y: it equals cosh((N/2-L-j)*s)/cosh((N/2-L)*s), s=log(u/v)>=0, and 0<=N/2-L-j<N/2-L because L>=11. Thus g/H_L increases. With the positive probability density proportional to Psi H_L, the elementary covariance inequality for increasing functions shows

    integral W g / integral W H_L >= integral Psi g / integral Psi H_L.

This follows by integrating (f(y)-f(z))(k(y)-k(z))>=0 for f=g/H_L and k=W/Psi. Therefore it suffices to prove J=integral_0^1 Psi g dy>0 for all q=2^b>=4. No actual common tails need to be enumerated.

## 4. Infinite range q>=1024: explicit positive beta margin

In this section write h0 simply as h. Define f_j^+=u^(N-L-j)v^(L+j), f_j^-=u^(L+j)v^(N-L-j); g_+ and g_- are the corresponding combinations with coefficients (1,-1,-3,-1) at j=0,1,2,5. Let

    A_j = integral_{-1}^1 u^(h+N-L-j) v^(L+j) dy.

The beta ratios a_j=A_j/A_0=product_{i=1}^j (3q-1+i)/(7q+3-i) give S=a_1+3a_2+a_5. With D=product_{i=1}^5(7q+3-i),

    D(1-S)=2q(q-1)(q+22)(5q+1)(10q+1).

In fact 1-S>1/200 for every q>=4. The numerator 200D(1-S)-D equals

    q*(3193q^4+426000q^3-311885q^2-123600q-8828),

whose parenthesis after q=z+4 has coefficients 3193,477088,5106643,18646728,22588020 in descending order, all positive. These are exact scalar identities, kernel-checked.

Reflecting the negative half of the full beta integral,

    J-A_0(1-S)= integral_0^1 ((Psi-u^h)g_++(Psi-v^h)g_-) dy.

On 0<=y<=1, g_+>=-4 f_0^+ and g_->=-5 f_5^-; the inequalities follow by the ordering of the f_j^+ and f_j^- respectively. Since Psi>=u^h>=v^h and equals u^h above 1/3,

    J >= A_0(1-S)-9 integral_0^(1/3) Psi f_0^+ dy
                       -5*2^(-(L+1))*A_0.

Here f_5^-/f_0^+=t^(L+1), <=1 below 1/3 and <=2^(-(L+1)) above. The density Psi f_0^+ increases on [0,1/3]: Psi is increasing and the logarithmic derivative of f_0^+ is (L+6-(3L+6)y)/(1-y^2)>0. It equals f(1/3) at the join, where f(y)=u^(7q+2)v^(3q-1). Thus the first error term is <=3 f(1/3).

The function f is log-concave. At y=3/8 and 5/12 respectively, f(y)/f(1/3) is at least ((33/32)^7*(15/16)^3)^q and ((17/16)^7*(7/8)^3)^q. Both bases are >101/100 by exact integer comparison (the remaining factors from +2 and -1 in the exponents exceed one). The interval [3/8,5/12] has length 1/24, so A_0>=f(1/3)*(101/100)^q/24. Hence

    J/A_0 > 1/200 - 72*(100/101)^q - 5*2^(-3q) > 0

for all q>=1024. The last inequality follows from the exact comparisons 72*(100/101)^1024<1/250 and 5*2^-3072<1/1000; monotonicity handles every larger q. No asymptotic or numerical saddle approximation is needed.

## 5. Eight exact smaller-q certificates

For the only remaining q=4,8,16,32,64,128,256,512, the reference integral is piecewise polynomial and can be evaluated with exact integers. Put k=h0/2, a=N-L-j, b=L+j. Below y=1/3 substitute x=3y; the folded integrand with measure becomes

    (3+x^2)^k * ((3+x)^a(3-x)^b+(3+x)^b(3-x)^a)
      dx/(2^N * 3^(N+h0+1)), 0<=x<=1.

Above y=1/3 substitute x=3v, reverse limits; the integrand with measure becomes

    2*(x^b*(3-x)^(a+h0)+x^a*(3-x)^(b+h0))
      dx/3^(N+h0+1), 0<=x<=1.

Both are polynomials of degree N+h0. Integration against the common lcm of 1,...,N+h0+1 is exact. The [standalone checker](../sims/check_offset_two_family_agent35.py) constructs their coefficients by the integer log-derivative recurrence and binomial recurrence; every division has zero remainder. The following are certified lower decimal-millionths (floor of 10^6 * J/integral Psi H_L):

| q | floor |
|---:|---:|
| 4 | 17115 |
| 8 | 10140 |
| 16 | 8728 |
| 32 | 8228 |
| 64 | 7587 |
| 128 | 6907 |
| 256 | 6443 |
| 512 | 6197 |

All eight are strictly positive. For clarity, for P(x)=(3+x^2)^k(3+x)^a(3-x)^b the coefficient recurrence follows from

    (27+6x^2-x^4) P'
      = (9(a-b)+(18k-3(a+b))x+3(a-b)x^2-(2k+a+b)x^3) P.

The initial coefficient is 3^(k+a+b); the differential identity uniquely determines subsequent coefficients. The swapped product is P(-x), so the lower folded integral uses twice the even coefficients. The upper terms are ordinary binomials. Thus these are finite exact certificates over eight scalar weights, not sampling of partitions.

Combining Sections 1–5, no collision is possible at E=2 for any b>=2. Together with the previously proved E>=4 exclusion, this completes the claimed infinite residual-minimum family.

## Reproduction and limits

- Python exact PASS: eight piecewise-polynomial integral signs, two endpoint and two tail bounds, 4,088 scalar beta identities over q=4,...,2047. The unbounded-range identities and comparisons also have written algebraic proofs, not extrapolated from tests.
- [Lean scalar core](../sims/DesaiOffsetTwoAgent35.lean), Lean 4.36.0-rc2: ten declarations kernel PASS, standard axioms only (five axiom-free). The analytic comparison and eight exact polynomial integral computations are not fully Lean-formalized.
- The full K=3 question and other residual minima remain open. No original count increment. This theorem supersedes the earlier "sufficiently large b" qualification for this family.
