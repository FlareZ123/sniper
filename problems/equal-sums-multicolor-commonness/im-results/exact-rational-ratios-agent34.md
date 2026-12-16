# Eventual exact weighted commonness for every rational ratio at least 14.539

Agent 34, 2026-11-30. Candidate partial answer to Dong–Mani–Pham–Tidor Question 5.3 (arXiv:2410.13758v2), under their literal weighted Definition 2.1, extending the earlier integer-ratio result to arbitrary coprime coefficients. This is stronger than asymptotic commonness. Independent review and scoped novelty remain pending.

**Theorem.** Let a,b be coprime positive integers with t=b/a >= 14539/1000. Put M=floor(n/b). If M>=a+b+1, the ordered weighted solution count T for ax+by=az+bw satisfies T(f)+T(1-f)>=T(1)/8 for every f:[n]->[0,1]. No divisibility condition on n is imposed.

## 1. Exact quadratic identity for two residue moduli

Translate the interval to {0,...,n-1}, write n=bM+r, 0<=r<b, and set g=f-1/2. For d=a,b let g_(d,s) be the sequence of values g(dk+s) in residue s, of length l_(d,s), and p_(d,s)(k) its prefix sum, extended constantly outside the prefix interval. Write m_i=l_(b,i), l_j=l_(a,j), eta_i=p_(b,i)(m_i), theta_j=p_(a,j)(l_j), and mu=sum g=sum eta=sum theta. Thus m_i=M+1 for i<r and M otherwise. Let F_h=sum_(u<h)g(u), constantly extended outside [0,n].

Coprimality yields T(f)=sum_(i,j)||f_(b,i)*f_(a,j)||_2^2. Expanding at f=1/2 gives exactly

    T(f)+T(1-f)-T(1)/8 = Q(g)/2 + 2 sum_(i,j)||g_(b,i)*g_(a,j)||^2,
    Q=sum_(i,j)(||A_ij+B_ij||^2+2<W_ij,Z_ij>),

where A_ij=g_(b,i)*1_[l_j], B_ij=1_[m_i]*g_(a,j), W_ij=1_[m_i]*1_[l_j], Z_ij=g_(b,i)*g_(a,j). Reflection g(u)->g(n-1-u) preserves Q, so its symmetric and antisymmetric sectors are orthogonal. Center every finite sequence at the midpoint of its support before Fourier transforming. Let U_i,V_j denote the real transforms of the respective interval indicators, G_i,H_j the transforms of the two residue sequences. In the symmetric sector the sums sum_i U_i G_i and sum_j V_j H_j are real: reflection permutes residues of the same length and conjugates their centered transforms. In the antisymmetric sector both sums are purely imaginary, by the same permutation with a minus sign. Thus sum<W,Z>=sum<A,B> in the symmetric sector and its negative in the antisymmetric sector, using the factorization of the sums of Fourier products. In particular the antisymmetric sector is nonnegative. It suffices to prove Q>=0 for symmetric g.

For such g, F_(n-h)=mu-F_h. Use convolution indices starting at 1. We have A_ij(k)=p_(b,i)(k)-p_(b,i)(k-l_j), B_ij(k)=p_(a,j)(k)-p_(a,j)(k-m_i). Since l_j>m_i, A has a plateau eta_i on m_i<=k<=l_j. Reflection across the paired residues equates the leading and trailing nonplateau contributions after summation. Consequently, writing D_m(p)=sum_(k in Z)(p(k)-p(k-m))^2,

    Q=2a sum_(i,1<=k<m_i) p_(b,i)(k)^2
      +sum_i(n-a m_i+a)eta_i^2 + sum_(i,j)D_(m_i)(p_(a,j))
      +4 mu sum_i m_i eta_i + 8 sum_(k=1)^M (F_(bk)-mu)F_(ak).       (1)

To see the last two terms, subtract eta_i from A_ij in its scalar product with B_ij. The constant contributes eta_i m_i theta_j. The leading deviations for k<m_i equal p_(b,i)(k)-eta_i and multiply p_(a,j)(k); the trailing deviations give the same total by reflection. Summing over i,j gives the last sample sum, including at k=M only i<r. The norm-square terms follow directly by summing both edges and plateau.

Center the b-residue prefixes by eta_i/2 and set
A=sum_i sum_(k=0)^(m_i-1)[(p_(b,i)(k)-eta_i/2)^2+(p_(b,i)(k+1)-eta_i/2)^2].
Reflection cancels the centered linear terms in the prefix-square sum in (1). Thus its first two terms become a A+sum_i(n-a m_i/2)eta_i^2. Moreover a A >= (a/2)sum g^2, by the inequality (u-v)^2<=2u^2+2v^2 along every residue.

Write eta_i=mu/b+z_i, sum z_i=0. The mean terms in (1) now equal

    kappa M mu^2 + (r/b)kappa mu^2
    +[(b-a/2)M+r]sum_i z_i^2 - (a/2)sum_(i<r)z_i^2
    +(4-a/b)mu sum_(i<r)z_i,             kappa=5-1/(2t).

The z-square coefficient is at least b since M>=2 and t>=14. The mixed term plus b sum z_i^2 is >= -(4-a/b)^2 r mu^2/(4b) >= -4r mu^2/b. Since kappa>=4, the last four terms together are nonnegative. Hence the mean terms are at least kappa M mu^2.

## 2. Scalar Young and path coercivity

Take lambda>0 and q=1-(8/lambda+lambda/2)/t>0. For k<M apply 8uv>=-lambda u^2-(16/lambda)v^2 to the sample term with u=F_(bk)-mu, v=F_(ak). At k=M the term is -8 F_r F_(aM) by reflection; apply the same bound. Crucially F_r can be treated without sacrificing derivative energy: it is sum_j p_(a,j)(ceil((r-j)/a)), where every prefix index lies in [0,M]. Also F_(ak)=sum_j p_(a,j)(k). Cauchy thus bounds the total boundary penalty by

    a(16/lambda+lambda) sum_j sum_(k=1)^M p_(a,j)(k)^2.

Since every m_i>=M and 2b(1-q)=a(16/lambda+lambda), (1) gives

    Q >= (a/2)sum g^2 + kappa M mu^2
        + sum_(i,j)[D_(m_i)(p_(a,j))-2(1-q)sum_(k=1)^(m_i)p_(a,j)(k)^2]
        - lambda sum_(k=1)^(M-1)(F_(bk)-mu)^2.                      (2)

Fix i. On each a-residue, split the interior prefixes 1,...,l_j-1 into paths of step m_i. The D energy consists of internal differences plus the first and last boundary squares p(first)^2 and (p(last)-theta_j)^2. Across all j, reflection equates the leading and terminal boundary sums (reflection preserves l_j, theta_j and the shift m_i). Thus the bracket sum in (2) is exactly the sum of path forms with boundary coefficients q. Writing u=p-theta_j/2, a path of length ell has form

    sum_(k=1)^(ell-1)(u_k-u_(k-1))^2
        +q[(u_0+theta_j/2)^2+(u_(ell-1)-theta_j/2)^2].

Split u into even v and odd w under path reversal. The internal differences are orthogonal. The boundary sum is 2q v_0^2+2q(w_0+theta_j/2)^2, so the odd boundary square may be dropped. A sufficient uniform lower bound delta||u||^2 follows if the Robin path matrix (internal squares plus q times each endpoint square) dominates delta I on even vectors, and the internal differences dominate delta I on odd vectors.

Every path has length at most ceil(t) if t is noninteger, and at most t+1 otherwise: (l_j-1)/m_i < n/(aM) < t+t/M < t+1/a because M>=a+b+1. The gap from a noninteger t to ceil(t) is at least 1/a. For shorter Robin paths a lower bound for a longer one remains valid by duplicating an entry (norm increases and energy is unchanged). For the odd paths we may use the Neumann spectral gap 4 sin^2(pi/(2 ell)) when ell>=2, obtained from the cosine eigenvectors of the path Laplacian. Length one has no nonzero odd vector.

The sum of bracket terms in (2) is consequently >= b delta sum_(j,1<=k<l_j)(p_(a,j)(k)-theta_j/2)^2. Set G_h=F_h-mu/2. Each G_h, a<=h<=n-a, is a sum of a centered interior prefixes, specifically the moving window of a consecutive entries when prefixes are interleaved by residue. Each such prefix occurs in at most a windows. Hence sum_(h=a)^(n-a)G_h^2<=a^2 sum_(j,k interior)(p_(a,j)(k)-theta_j/2)^2. We obtain

    Q >= (a/2)sum g^2 + (t delta/a)sum_(h=a)^(n-a)G_h^2
        +kappa M mu^2 - lambda sum_(k=1)^(M-1)(G_(bk)-mu/2)^2.       (3)

## 3. Continuous interpolation gives a sharp sampling bound

Use disjoint windows of integer radius d=floor((b-1)/2) around bk, 1<=k<M. They lie in [a,n-a]. For v_j=G_(bk+j), -d<=j<=d, linearly interpolate at x=j/a on [-D,D], D=d/a>=t/2-1. The corresponding terms of (3) are at least

    integral_-D^D [u'(x)^2/2+t delta u(x)^2] dx
        >= beta tanh(beta D) u(0)^2,      beta=sqrt(2t delta).

Indeed the derivative integral equals (a/2)sum differences squared, and convexity bounds the mass integral by (t delta/a)sum v_j^2. For the second inequality, on each half interval the minimizer at fixed u(0) is u(0) cosh(beta(D-x))/cosh(beta D), with zero derivative at the outer endpoint; integration by parts proves orthogonality of its energy to every perturbation vanishing at zero. Its energy on one half is beta tanh(beta D)u(0)^2/2.

Put m0=124/25<kappa for the range considered, and c=4m0 lambda/(4m0-lambda). The elementary square inequality c v^2+m0 mu^2>=lambda(v-mu/2)^2 holds since (c-lambda)(m0-lambda/4)=lambda^2/4. It follows that (3) is nonnegative whenever beta tanh(beta(t/2-1))>=c. One share of m0 mu^2 is used per window, with at most M-1 shares.

## 4. Explicit parameters and exact checks

For t in [14539/1000,15), take lambda=(32/3)/t and delta=1996936/10^8. For t in [15,16), take lambda=(53/5)/t and delta=9/500. The Robin path caps are respectively 15 and 16. In each interval q increases with t, so the lower endpoint's Robin matrix suffices. The exact tridiagonal pivots below are positive. For the odd path gap, delta<=8/ell_cap^2 suffices (the elementary inequality sin(x)>=2sqrt(2)x/pi for 0<=x<=pi/4, also valid for ell=2). In these intervals beta and beta(t/2-1) increase while c decreases. The endpoint checks prove beta(t/2-1)>19/4 and (4999/5000)beta>c. Since e>8/3 and (8/3)^19>9999^2, tanh(19/4)>4999/5000.

For t>=16, take lambda=11/t and delta=(49/5)/(t+8)^2. Then q>=1/4. Extend each Robin path by a linear ramp of four edges to zero at either end. The extended Dirichlet energy equals the internal energy plus one quarter times the endpoint squares, which is no larger than the Robin energy. The Dirichlet gap on the extended path is 4 sin^2(pi/(2(ell+7))), and the extended norm is at least the original norm. Since ell+7<=t+8, the gap is >=delta, by sin x>=x-x^3/6 and 9.86<pi^2<10. Explicitly 9.86*(1-10/(24*24^2))^2>49/5. The odd Neumann gap is even larger. Now beta=sqrt(98t/5)/(t+8); beta/c is increasing because it is a positive constant times sqrt(t)*(t-11/(4m0))/(t+8). Also beta(t/2-1) is increasing. The exact checks at t=16 suffice for the entire tail.

All numerical constants are certified by this standard-library calculation, using only rational arithmetic for the verdicts.

```python
from fractions import Fraction as Q
m0=Q(124,25)
for t,L,ell,delta in [(Q(14539,1000),Q(32,3),15,Q(1996936,10**8)),
                      (Q(15),Q(53,5),16,Q(9,500))]:
    q=1-8/L-L/(2*t*t)
    assert q>0 and delta<=Q(8,ell**2)
    p=1+q-delta
    assert p>0
    for i in range(1,ell):
        p=(1+q-delta if i==ell-1 else 2-delta)-1/p
        assert p>0
    beta2=2*t*delta
    c=4*m0*(L/t)/(4*m0-L/t)
    assert Q(4999,5000)**2*beta2>c*c
    assert beta2*(t/2-1)**2>Q(19,4)**2
t=Q(16);L=Q(11);delta=Q(49,5)/(t+8)**2
q=1-8/L-L/(2*t*t); beta2=2*t*delta
c=4*m0*(L/t)/(4*m0-L/t)
assert q>=Q(1,4)
assert Q(986,100)*(1-Q(10,24*24**2))**2>Q(49,5)
assert Q(4999,5000)**2*beta2>c*c
assert beta2*(t/2-1)**2>Q(19,4)**2
assert 8**19>9999**2*3**19
print("PASS: both finite Robin matrices and all scalar inequalities")
```

This proves Q>=0 for the symmetric sector and hence the exact weighted theorem. The ratio threshold is a sufficient bound, not claimed sharp. The previously established asymptotic commonness range t>=3.962 is unaffected; the exact rational classification is still open below 14.539 outside the settled integer cases.
