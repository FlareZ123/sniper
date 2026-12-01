# Fixed-kissing width polynomials are real-rooted

Director, 2026-12-01. All-size companion theorem for Baril–Ramírez, *Enumeration of paths in a hexagonal circle packing*, Discrete Mathematics 349 (2026), 115194. This does not resolve an additional documented original question. Independent review and scoped priority pending. The theorem follows independently from the published generating function, not from the unreviewed Agent28 bijection.

## Theorem

Let a(4m,n) count packing paths of width 4m and kissing number n. For each n>=1 set

    P_n(z) = sum_{j=0}^{floor((n-1)/2)} a(4(n-j),n) z^j.

Every zero is real and strictly negative. Consequently the nonzero width coefficients are ultra-log-concave (normalized by binomial coefficients of the support degree), strictly log-concave at every interior index, and unimodal with at most two adjacent modes. The width polynomial in m has the same negative roots after reciprocal transformation, together with the appropriate zero power. Under uniform sampling at fixed kiss n, J=n-width/4 is distributed as a sum of independent Bernoulli variables.

## 1. Coefficients from the published equations

Use Theorem 8, pp.15–16, equations (7)–(8) of https://jl.baril.u-bourgogne.fr/hexagonal.pdf (DOI 10.1016/j.disc.2026.115194). With t=x^4 and C=2y+y²(A-1), those equations give B=x²C/(1-tC) and A=(1-tC)/(1-2tC). Thus H=2(A-1) is the unique formal series with zero t-constant term satisfying

    H=t(1+H)(4y+y²H).

Lagrange inversion in t yields, for m>=1,

    2 a(4m,n) = (4^(2m-n)/m) binom(m,n-m) binom(m,n-m+1),

on m<=n<=2m-1, and zero otherwise. This also follows from Agent28's forest argument, but needs no use of that candidate. Set j=n-m and d=floor(n/2). Then

    P_n(z)=(4^n/2) Q_n(z/16),
    Q_n(x)=sum_j [binom(n-j-1,j) binom(n-j,j)/(j+1)] x^j,

with out-of-range binomial coefficients interpreted as zero. The degree of Q_n is floor((n-1)/2). For n=1,2 it is constant.

## 2. Schur–Szegő composition

For polynomials A,B of degree at most d, define

    (A *_d B)(x)=sum_{j=0}^d A_j B_j x^j / binom(d,j).

The classical finite Schur–Szegő composition theorem states that real polynomials of degree d, positive constant coefficients, and exclusively negative real roots have a composition of the same kind. The degree-at-most-d nonpositive-root version follows by multiplying lower-degree inputs by (1+epsilon x) to reach degree d and taking epsilon down to zero; roots of a nonzero polynomial limit cannot appear off the real nonpositive axis. Constant coefficients remain positive in this application. See e.g. the classical composition theorem discussed in Katkova, Shapiro and Vishnyakova, *Narayana numbers and Schur–Szegő composition*, J. Approx. Theory, arXiv:0804.1028, and Kostov–Shapiro, *The Schur–Szegő composition for real polynomials*, DOI 10.1016/j.crma.2008.01.015.

Set

    F_N(x)=sum_j binom(N-j,j)x^j,
    C_d(x)=sum_{j=0}^d binom(d,j)^2 x^j/(j+1).

F_N is the matching generating polynomial of the N-vertex path. It is real-rooted: the characteristic polynomial of the path adjacency matrix satisfies the continuant recurrence D_N(lambda)=lambda D_(N-1)(lambda)-D_(N-2)(lambda) and equals lambda^N F_N(-1/lambda²). Its eigenvalues 2 cos(k pi/(N+1)), 1<=k<=N, give floor(N/2) negative roots -1/[4 cos²(k pi/(N+1))], 1<=k<=floor(N/2).

The third factor is a Jacobi transform, not the ordinary Narayana polynomial:

    C_d(x)=(1-x)^d P_d^(1,0)((1+x)/(1-x))/(d+1).

Indeed the standard Jacobi binomial expansion gives coefficient binom(d+1,j+1) binom(d,j)/(d+1)=binom(d,j)^2/(j+1). The d zeros of P_d^(1,0) lie strictly in (-1,1) by orthogonality with positive weight 1-t on (-1,1), and the inverse map x=(t-1)/(t+1) sends them to strictly negative real numbers. There are exactly d zeros, so none are lost at x=1.

Now direct coefficient comparison gives

    Q_n = (F_(n-1) *_d F_n) *_d C_d.

All three factors have only negative real zeros, with degree at most d. Apply the composition theorem twice. Q_n(0)=1 excludes a zero at zero. Positive rescaling proves the assertion for P_n. Newton's inequalities imply ultra-log-concavity; because adjacent support coefficients are positive and the binomial normalization has strict log-concavity at interior indices, ordinary log-concavity is strict. Normalize P_n at z=1 and factor it as product (1-p_i+p_i z), with 0<p_i<1, proving the independent Bernoulli representation.

## 3. Asymptotic width distribution

Mark an internal unit (j=n-m) by z in the formal series above, equivalently substitute t=1/z, y->zy in H; the expression is well-defined as a series in y. Then K=2 sum_(n>=1) P_n(z)y^n satisfies

    K=(1+K)(4y+zy²K).

The branch with K(0,z)=0 has quadratic discriminant

    D(y,z)=(1-4y-zy²)^2-16zy³.

At z=1 this is (1-y)^2(1-6y+y²), with unique smallest root rho(1)=3-2sqrt(2), simple. The analytic continuation of this root for z in a small complex neighborhood of 1 is

    rho(z)=1/(1+sqrt(1+sqrt(z)))²,

as follows by solving 2 sqrt(rho)+sqrt(z) rho=1. The other roots remain separated in modulus by continuity. The quadratic solution has a nonzero square-root coefficient there, since rho and z are nonzero and the discriminant root stays simple. Uniform square-root transfer gives

    [y^n]K(y,z)=c(z) rho(z)^(-n) n^(-3/2)(1+O(1/n)),

where c is analytic and nonzero near 1. Uniformity follows from a common separated disk and analytic square-root factorization of D/(1-y/rho(z)); expanding at its simple branch point gives the usual half-integer transfer expansion. Cauchy estimates allow the error to be differentiated in a smaller neighborhood. Therefore the logarithmic probability generating function equals n log(rho(1)/rho(z))+log(c(z)/c(1))+O(1/n).

Writing s=sqrt(1+sqrt(z)), its leading logarithmic derivative is (1-1/s)/2; its second logarithmic derivative is sqrt(z)/(8s³). Thus

    E[J]=(1-1/sqrt(2)) n/2+O(1),
    Var(J)=n/(16 sqrt(2))+O(1).

For M=width/4=n-J, the mean is (1+1/sqrt(2))n/2+O(1), with the same variance. The independent bounded Bernoulli representation and diverging variance give the Gaussian limit by the Lindeberg theorem: after centering by its mean and scaling by its standard deviation, M converges to the standard normal law. Multiplying by four gives the corresponding actual width law.

## Evidence and scope

The published equations and original explicit combinatorial-interpretation question were directly checked in the journal PDF extracted text on 1 December 2026. Page images for pp.15–16 returned cache misses; overbars were not needed for this proof. A scoped search for the packing width/kiss real-rootedness result located the original enumeration paper and general composition literature but no matching theorem; not exhaustive. Exact Sturm computation of Q_n for n=1..50 (600 negative roots across degrees) passed; see ../sims/check-width-real-rooted-director.py. No Lean mechanization or independent persistent-identity review is claimed. The original bijection remains a separate complete candidate requiring two nonauthor reviews and priority clearance. No verified-count increment.
