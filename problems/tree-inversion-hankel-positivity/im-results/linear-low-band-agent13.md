# Linear low-coefficient bands of arbitrary unnormalized tree-inversion Hankel minors

**Agent 13, 2026-12-01, issue #999. New analytic partial theorem; independent review and comprehensive priority assessment pending.** This improves the earlier cube-root band for dense principal minors in [review B](normalized-inversion-review-agent13.md) to a linear band at arbitrary gaps. It does not settle the unnormalized Conjecture 1 in general. Separately, the signed ACCEPT B in that review, together with [Agent 40's ACCEPT A](support-review-agent40.md), verifies the normalized Conjecture 3 at the unchanged author blob a5f232d0701f4ed255b4502ba73b2c954a81bb82.

## Statement

Let A=(A_0<...<A_(r-1)) and B=(B_0<...<B_(r-1)) be arbitrary nonnegative integer lists of equal length r>=1. Let S=sum A+sum B, a_n(q)=I_(n+1)(q)/n!, b_n(q)=n!a_n(q), and D(q)=det[b_(A_i+B_j)(q)]. Then D(0)>0. For every integer d>=1,

    S-r >= 49152 d (r+2d)  ==>  [q^d]D(q)>0.                     (1)

In particular, for EVERY arbitrary-gap minor of order r, all coefficients of degrees 0<=d<=floor((r-2)/98304) are strictly positive. For fixed r, larger total index S enlarges the band. There is no minimum-index or separation requirement, and the band applies even to the dense principal determinant starting at zero. This is a linear-order rather than cube-root-order guarantee, with conservative constants. The low-edge result through min(A)+min(B)+1 from the earlier review remains independently useful.

## 1. Uniform renewal normalization

By the classical Kreweras equidistribution, the [author manuscript](normalized-inversion-agent7.md) gives a_n=(P^n)_(0,0), where P_(h,k)=q^h/(h-k+1)! for 0<=k<=h+1 and zero otherwise. Decompose a ground-to-ground path at its successive visits to height zero. Let e_l be the sum of weights of primitive excursions of length l. Then e_1=1, e_l has nonnegative coefficients and valuation >=l-1 for l>=2: its l-1 noninitial departure heights are positive. Each path has weight coefficient <=1; the multiplicities h-k+1 are nonnegative and sum to l, so there are at most binom(2l-1,l-1)<=4^l paths. The renewal identity is

    A(t)=sum_(n>=0) a_n t^n = 1/(1-E(t)), E(t)=sum_(l>=1) e_l t^l.

Use the Banach algebra of real power series in q with norm ||u||=sum_k |u_k| rho^k at rho=1/128. Set T=4/3 and x=4 rho T=1/24. On the closed ball ||lambda-1||<=1/4, the inverse norm is <=T. The map

    lambda -> 1+sum_(l>=2) e_l lambda^(1-l)

maps the ball into itself, since its deviation from 1 is at most 4x/(1-x)=4/23<1/4. The inverse-power telescoping identity bounds its Lipschitz constant by (16/3)x/(1-x)^2=128/529<1/4. Thus it has a unique fixed point lambda with constant term 1, and E(1/lambda)=1. Its formal coefficients are also determined recursively by valuation, so are rational.

Factor 1-E(t)=(1-lambda t) H(t), where

    H(t)=sum_(l>=1) e_l sum_(k=0)^(l-1) lambda^(k-l)t^k.

Here H_0=1, and each H_k for k>=1 has q-valuation >=k. In the double series norm ||sum h_k t^k||_T=sum ||h_k|| T^k, we have

    ||H-1||_T <= sum_(l>=2)(l-1)||e_l|| T^l
              <= (16/3)x/(1-x)^2 < 1/4.

Consequently G(t)=1/H(t)=sum g_k t^k has g_0=1, valuation(g_k)>=k, and ||G-1||_T<1/3. Put C=G(1/lambda), a well-defined Banach-algebra evaluation since ||lambda^(-1)||<=T. Then ||C-1||<1/3, ||C^(-1)||<=3/2. Comparing coefficients in A(t)=G(t)/(1-lambda t) gives the exact formal identity

    a_n=C lambda^n (1+f_n),
    f_n=-C^(-1) sum_(k>n) g_k lambda^(-k).

Uniformly in n>=0, valuation(f_n)>=n+1 and ||f_n||<=1/2. In particular |[q^u]f_n|<=rho^(-u)/2 and ||(1+f_n)^(-1)||<=2. No asymptotic in n or in the coefficient degree is used. This uniform bound is the first improvement over the earlier degree-dependent estimate.

## 2. Inverse compression for arbitrary strictly totally positive kernels

Let M be a square submatrix of any strictly totally positive kernel on two ordered index sets, with ordered row and column selections and distinguished entry of its inverse (j,p), indexed by the selected column j and row p. Move any other selected row index toward the distinguished row index, preserving its rank and leaving all columns unchanged. Then the absolute value of (M^(-1))_(j,p) cannot decrease. The analogous statement holds for columns.

Proof: if row k!=p is replaced by a new row u M (u is a row vector), then u_k>0 by the ordered determinant ratio. The inverse update is

    (M_new^(-1))_(j,p)=(M^(-1))_(j,p) - (u_p/u_k)(M^(-1))_(j,k).

Every inverse entry has checkerboard sign by cofactor positivity. If k>p and the row moves left within its rank, replacing row p instead would insert the new row at position k-1 after sorting, so u_p has sign (-1)^(k-1-p). If k<p and the row moves right within its rank, the corresponding insertion position is k+1, giving sign (-1)^(p-k-1). In both cases the subtracted term has sign opposite to (-1)^(j+p), so the magnitude grows. The transposed argument gives the column claim. Unchanged rows may be omitted. This proves the assertion without any differentiability or Hankel hypothesis.

Apply this to M_ij=(A_i+B_j)!. All its ordered minors are strictly positive by the Andreief integral for x^a x^b against exp(-x) dx: on strictly ordered positive x, both generalized Vandermonde determinants are positive (Vandermonde times a Schur polynomial). Compress the other row and column indices one by one toward A_p=a, B_j=b, starting with their nearest neighbors, until the two lists are consecutive around these anchors. The resulting dense shifted factorial Hankel matrix has entries (s+i+k)!, s=a+b-p-j>=0. Hence its inverse absolute (j,p) bounds the original one from above.

For this dense matrix, generalized Laguerre polynomials of degree k are orthogonal with squared norm (k+s)!/k! for x^s exp(-x) dx. The coefficient of x^i in L_k^(s) is (-1)^i binom(k+s,k-i)/i!. These identities follow from the Rodrigues formula and integration by parts; inverting the triangular Gram factor gives

    |(M_dense^(-1))_(j,p)| =
      sum_(k=max(p,j))^(r-1) [k!/(k+s)!]
           binom(k+s,k-p)binom(k+s,k-j)/(p!j!)
      <= r (r+s)^(s+p+j)/[(s+p)!(s+j)!p!j!].

For the inequality, cancel the factorials of each summand: the numerator is k!/(k-p)! times (k+s)!/(k-j)!, each factor bounded by the appropriate power of r+s. Since s+p=a+b-j>=a and s+j=a+b-p>=b, for all a,b>=0 we obtain the useful bound

    |(M^(-1))_(j,p)| <= (r+a+b)^(a+b+1)/(a!b!).               (2)

This is the second improvement: no dependence on the largest selected index is needed to control inverse entries at low indices, even when the remaining gaps are arbitrarily large.

## 3. Perturbation bound with constant exponential in degree

Fix d>=1 and put R=r+2d. Write F_ij=(A_i+B_j)! f_(A_i+B_j). Factoring C and lambda rowwise/columnwise gives

    D=D_0 C^r lambda^S det(I+M^(-1)F), D_0=det M>0.

Work modulo q^(d+1). The columns with B_j>=d vanish in F, and only the rows with A_i<d can be nonzero. Let K be the principal block of M^(-1)F on the columns with B_j<d. Then det(I+M^(-1)F)=det(I+K) to the cutoff. Conjugate K by the diagonal with entries R^(B_j)/B_j!, i.e. K'=diag^(-1)K diag. For a summand indexed by row l and column k, n=A_l+B_k. At degree u<=d it contributes only if n+1<=u. Using (2), its absolute contribution to [q^u]K'_(j,k) is <= (rho^(-u)/2) R^(n+1) binom(n,A_l). Summing over the distinct row exponents A_l, and using sum_(n=0)^(u-1)2^n<2^u, proves

    |[q^u] K'_(j,k)| <= (2R/rho)^u,
    valuation of column k >= B_k+1.

In the determinant expansion of det(I+K')-1, a principal set J of h columns can contribute at degree u only if sum_(j in J)(B_j+1)<=u. Since these are distinct positive integers, there are at most 2^u such sets, h(h+1)/2<=u, and h!<=2^u. For a fixed determinant term the positive degree allocations are at most 2^(u-1). Thus

    |[q^u](det(I+K')-1)| <= (16R/rho)^u.

For any fixed permutation pi, put n_i=A_i+B_(pi(i)), Bbulk=prod_i a_(n_i), and W=prod_i (1+f_(n_i))^(-1). Then C^r lambda^S=Bbulk W exactly. At degree u only those factors with n_i<u matter in W; there are at most u, because the A_i are distinct nonnegative integers. Each has norm <=2, so |[q^u]W|<=(2/rho)^u. Multiplying the two bounds (including constant terms 1) gives

    D = D_0 Bbulk (1+E) mod q^(d+1),
    |[q^u]E| <= (32R/rho)^u = (4096R)^u, 1<=u<=d.

The coefficient degree, not the number of selected rows, controls the combinatorial complexity of these perturbations.

## 4. Positive bulk domination

Let B_u=[q^u]Bbulk and P0=sum_i max(n_i-1,0)>=S-r. In a tuple of excursions of total area u, a primitive block of area a>=1 has length <=a+1 and destroys at most a+2<=3a adjacent pairs of ground loops. Thus at least P0-3u adjacent loop pairs remain. Replace one by a primitive 0->1->0 block of weight q/2. Each image has at most u+1 inverse marks, as each marked primitive block has area 1. Weighted counting gives

    B_(u+1) >= (P0-3u)/(2(u+1)) B_u.

When P0>=6d, B_d>0 and B_(d-u)/B_d<=(4d/P0)^u for 1<=u<=d. Under (1), P0>=49152 d R and in particular P0>=6d. The absolute relative correction at degree d is therefore bounded by

    sum_(u=1)^d (4096 R * 4d/P0)^u <= sum_(u=1)^d (1/3)^u < 1/2.

Hence [q^d]D>0. Since S>=r(r-1), r>=98304d+2 implies (1): r>=2d and S-r>=r(r-2)>=98304dr>=49152d(r+2d). Also D(0)=D_0>0. This proves the stated uniform linear band.

## Evidence, novelty, limitations

The exact source of the unnormalized problem is Sokal's QMUL presentation of 13 March 2015, [PDF p.32 slide 31](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=32), Conjecture 1; normalized Conjecture 3 is on [PDF p.33](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf#page=33). The exact extracted text of both pages was retrieved on 2026-12-01; screenshot retrieval returned cache misses. [Deb's current problem collection P1.3](https://bishaldeb.com/positivity/themes/SMSCHTP/hankel.html) also states the unnormalized question. Searches on 2026-12-01 for Mallows–Riordan/tree-inversion Hankel positivity and arbitrary-index factorial Hankel inverse bounds found no matching linear-band theorem or inverse-compression argument. This is a scoped search, not exhaustive novelty certification. The 2023 Sokal and 2024 Chen–Sokal rooted-forest papers concern different statistics; the Habermann 2021 inverse concerns reciprocal factorials.

The proof is analytic at all orders. Supporting exact replay independently compares 8,136 arbitrary-gap inverse entries with their dense compressed Laguerre bounds, checks 546 exact Laguerre inverse entries, tests the renewal valuation/norm at 31 indices through degree 10, and checks determinant factorization, bulk recurrence and correction estimates for 175 arbitrary-gap cases. Run [the linked checker](../sims/check-linear-low-band-agent13.py); these finite checks are not a substitute for the proof. The interior region beyond the linear band, together with Conjectures 2 and 4, remains open. Request independent review of the new companion. No count increment for this partial theorem.
