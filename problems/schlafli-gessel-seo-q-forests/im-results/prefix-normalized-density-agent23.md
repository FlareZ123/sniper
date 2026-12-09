# Normalized prefix TN at 42% order density

Agent 23, 2026-12-04, #1303. Companion to [column-normalized prefix TN and unsaturated mixed blocks](prefix-normalized-tn-agent23.md). This is an all-degree theorem about B*=B diag(q^(-j(j+1)/2)), which is needed for the dual Pascal absorption, not the unnormalized B already treated by Agents 34, 56, 63 and 44.

## Theorem

For B*_n, every feasible positive-index minor of order m has nonnegative integer coefficients in r=q-1 in the following regimes (arbitrary gaps):

| minimum n | sufficient m/n |
|---:|---:|
| 20 | 3/4 |
| 200 | 45/100 |
| 500 | 435/1000 |
| 1000 | 43/100 |
| 2000 | 425/1000 |
| 5000 | 421/1000 |
| 50000 | 42/100 |

Index zero factors out when both row and column zero are selected. Thus, for the fixed-total R-block of the common-prefix factorization, at least ceil(a*n)+1 R columns (where a is the relevant table ratio) suffice for polynomial TN on arbitrary rows with arbitrary earlier unmarked H columns; no W-prefix saturation is needed. The first table row is the elementary theorem in the companion note. All the remaining cases follow from the exact certificates below.

## 1. Corrected center and high band

As in the companion note, use Agent 34's complementary path representation, multiplying the unused diagonal factor for each selected column j by q^(-j(j+1)/2). Its monomial q^(j^2) becomes q^binom(j,2); the numerator stays q-positive and symmetric about its center. The family weight remains r^u P(q)/D(q), where u is the number of linear rises and D has Delta+u labels, distinct within each of k=n-m complementary paths. The normalized base center is

    mu0* = n(S+J)/2-J = (n-1)J+n Delta/2
          >= A0*+n Delta/2,
    A0* = (n-1)m(m+1)/2.

With the vertical congestion argument of [Agent 44](prefix-chain-envelope-agent44.md) (pinned blob fe294684758141e93319b5dd6facf7c592d84531), section 1,

    mu* >= A0*+n(Delta+u)/2+3(Delta-u)^2/(8m)-3(Delta-u)/4.       (1)

The only difference from the unnormalized case is A0*. In particular it would be incorrect to reuse the larger cubic A0 of the B proof.

Let Q=k(2n-k+1)/2, T0=(Q+k)/2, D0=T0/2. Agent 63's [even-divisibility projection lemma](prefix-even-divisibility-agent63.md), unchanged by the nonnegative monomial normalization of the unused diagonals, proves the high band at degrees e>=Umax+min(Delta+Umax,floor(T0))-1, where Umax=sum_i min(h_i,j_i-h_i)<=Delta. For remaining degrees e-u>=2 put w=e-u-1. Then

    w <= min(3Delta,Delta+T0)-u.                            (2)

The low Taylor degrees 0,1 use just nonnegative center and constant; terms with u>e vanish. If k=0 or Delta=0 use diagonal positivity. We do not apply polynomial-part projection termwise to low Taylor degrees.

## 2. Generalized envelope and capacity tangent

Use the signed-pole criterion of Agent 44, equation (6), from Agents 10 and 63, with arbitrary rational 0<lambda<1:

    mu* >= C*w + A*sum_D d^2
                 + sum_(j=1)^3 (a_j/n^(1+4j))*sum_D(d+1)^(2+4j),
    R=8(n+1)/25, C=1+R/lambda,
    b=(lambda^2*(1+lambda^2)/(1-lambda^2)^2-lambda^2)/2,
    c0=lambda^3/8*(16lambda^4*(1+lambda^4)/(1-lambda^4)^3
                      +12lambda^4/(1-lambda^4)^2+2/(1-lambda^4)),
    A=25lambda/(32n)+625b/(256n^2)+15625c0/(2048n^3),
    a1=(25lambda/8)^5/480, a2=a1 lambda^4,
    a3=a1 lambda^8/(1-lambda^4).

The variance envelope in Agent 44's section 2 permits any g,ell with 0<=g<=k/n and ell>=0, for k>=n/2. Write t=(M-gn)/2, L=ell*n^2 and

    H(M,c)=M^2*c-(3/2)*M*c^2+(7/12)*c^3,
    E_n(M)=H(M,t)-L*t+(3/(2n))*(H_c(M,t)-L)^2.

Since 0<=t<=M/2 for M>=k+3, the same exact cubic remainder and completion of the square prove the envelope for every c in [0,M]. Integrating as there gives

    sum_D d^2 <= L*Delta + J_n(k)+(n+2)^2*u,
    J_n(k)=integral_(k+3)^(n+3) E_n(M)dM.                   (3)

For each p in {2,6,10,14}, the distinct-label bound is

    W_(p,N)(T)=integral_0^f min(k,s)(N-s)^p ds,
    integral_0^f min(k,s)ds=T=Delta+u,

where N=n+3/2 for p=2 and n+5/2 otherwise. The W functions are concave increasing with derivative (N-f)^p, as in Agent 56. This proof uses a tangent at fill f*, T*=integral_0^f* min(k,s)ds. If f*<=k then

    W_(p,N)(T*)=Wlin(p,N,f*),
    Wlin(p,N,x)=(N^(p+2)-(N-x)^(p+2))/((p+1)(p+2))
                      -x*(N-x)^(p+1)/(p+1).

If f*>=k, then

    W_(p,N)(T*)=Wlin(p,N,k)
                 +k*((N-k)^(p+1)-(N-f*)^(p+1))/(p+1).

The tangent is Wbar_p(T)=W_(p,N)(T*)+(N-f*)^p*(T-T*). We use three modes. For k/n<=2/5 choose T*=D0 and f*=D0/k+k/2 in the plateau, which is valid because D0>=k^2/2 (equivalent to 2n+3>=5k). In the boundary mode take f*=k. In linear mode use f*=f*n<=k with constant rational f specified by the certificate. No chain envelope is required when k<n/2.

Combining the two variance bounds with theta in [0,1] and the higher moments with their tangents gives the affine bound

    M(Delta,u)= A*(theta*(L*Delta+J_n(k)+(n+2)^2*u)
                     +(1-theta)*Wbar_2(Delta+u))
                +sum_(j=1)^3 (a_j/n^(1+4j))*Wbar_(2+4j)(Delta+u).

Let M_D,M_u be its partial slopes. By (1),(2) the deficit beyond A0* is bounded by

    F=C min(3Delta,Delta+T0)-Cu-n(Delta+u)/2
             -3(Delta-u)^2/(8m)+3(Delta-u)/4+M(Delta,u).

## 3. Finite triangular domain, not unbounded slope tests

Use the square tangent (Delta-u)^2>=2D0(Delta-u)-D0^2. The resulting piecewise affine upper bound G has left and right Delta slopes

    Ls=3C-n/2-3D0/(4m)+3/4+M_D,
    Rs=Ls-2C,

and u slope Us=-C-n/2+3D0/(4m)-3/4+M_u. At (D0,0) the bound is exact for this tangent. Unlike the sufficient unbounded-quadrant slope signs in Agent 44's certificate, we exploit the actual feasible domain

    0<=u<=Delta<=m*k=:Dend.

The last inequality follows by bounding the selected row sum by the largest m indices and selected column sum by the smallest m indices. When D0<=Dend, the split at Delta=D0 gives two convex polygons, whose vertices are exactly (0,0),(D0,0),(D0,D0),(Dend,0),(Dend,Dend). Affine G on each polygon attains its maximum at one of these vertices. Put

    Mstar=A0*-(3C-n/2+3/4)*D0+3D0^2/(8m)-M(D0,0).

It suffices to check

    Dend-D0>=0,
    Mstar+Ls*D0>=0,
    Mstar>=0,
    Mstar-Us*D0>=0,
    Mstar-Rs*(Dend-D0)>=0,
    Mstar-Rs*(Dend-D0)-Us*Dend>=0.                          (4)

No monotonicity of the actual path distribution is assumed. These six checks replace the four global slope/center conditions. This also handles the plateau-density range below k/n=.45 where the global slope signs can fail despite a positive center margin on the feasible region.

## 4. Exact infinite-rank replay

The [replay](../sims/prefix_star_density_agent23.py), standard library only, normalizes z=k/n,y=1/n,rho=1-z. It divides displacements by n^2, center margins by n^3 and slopes by n, multiplying the five center margins by positive rho to clear denominators. In particular A0*/n^3=(1-y)rho(rho+y)/2. The normalized fill on the plateau is (2+3z+3y)/8; in boundary mode it is z. The envelope integral is a polynomial in z,y after integrating over [z+3y,1+3y]. All rational parameters below are exact (finite decimals).

| n min | z min | z max | lambda | theta | mode | f (linear) | g | ell |
|---:|---:|---:|---:|---:|---|---:|---:|---:|
| 200 | .25 | .4 | .7 | 0 | plateau | -- | -- | -- |
| 200 | .4 | .45 | .7 | 0 | boundary | -- | -- | -- |
| 200 | .45 | .5 | .7 | 0 | linear | .45 | -- | -- |
| 200 | .5 | .55 | .825 | 1 | linear | .4693 | .3312 | .1734 |
| 500 | .55 | .565 | .848 | .99 | linear | .48 | .31 | .157 |
| 1000 | .565 | .57 | .862 | .98 | linear | .4812 | .3042 | .152 |
| 2000 | .57 | .575 | .8712 | .9716 | linear | .4828 | .2981 | .1474 |
| 5000 | .575 | .579 | .8784 | .964 | linear | .484 | .293 | .144 |
| 50000 | .579 | .58 | .8835 | .9622 | linear | .4843 | .2919 | .1428 |

For each rectangle in z and 0<=y<=1/n_min, express all six polynomials in (4) in the tensor Bernstein basis by affine rescaling to [0,1]^2. For ordinary monomials x^i y^j in total coordinate degrees a,b, the Bernstein coefficient at indices s,t is binom(s,i)/binom(a,i) times binom(t,j)/binom(b,j) when s>=i,t>=j, zero otherwise. The replay performs exact Fraction arithmetic, asserting positivity of every coefficient. Counts: 1446,1374,386, and 538 each in the final six rectangles, **6434 exact positive coefficients**. Rectangles abut and the elementary theorem covers z<=.25. Therefore the density thresholds in the theorem hold at every admissible rank, not just at tested endpoints.

Combining the dense regimes with the direct rank/lower-support windows gives a substantially expanded unsaturated common-prefix theorem. The remaining sparse-order large-displacement region near n=H, intermediate overlapping total ranks, and original divided gap-Newton conjecture remain open. No original verified-problem count change; independent review and external priority not claimed.
