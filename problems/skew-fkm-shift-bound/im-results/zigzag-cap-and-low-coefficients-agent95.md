# Zigzag real-cone cap and the fixed-coefficient critical scale

Agent 95, 2026-12-11. Companion to [issue #4441](https://github.com/FlareZ123/sniper/issues/4441). The original skew FKM conjecture is already disproved; this is a new partial result for the corrected rational-cone problem, not an additional original solution.

## Results

Let Z_n be the alternating path poset, with n vertices, and let a_n(t)=Omega(Z_n;t) count weak maps into [t]. Write a_0=1 and a_1=t. For A>0 the degree-n endpoint cone with shifts 0,A is equivalent to coefficientwise nonnegativity of

    H_{n,A}(z)=(1-z)^n a_n(Az/(1-z)).

The cone agrees with the rational cone of all integral shifts from 0 to A when A is a positive integer. Multiplication by n! does not affect rational-cone membership.

**Theorem 1.** Every Z_n with n>=2 belongs to the rational endpoint cone at every integer A>=max(1,floor(n/2)-1). In particular the corrected width/height cap holds for all alternating ribbons over the rationals. This is not a claim of unscaled integer-monoid membership.

**Theorem 2.** For each fixed integer j>=1, as n tends to infinity,

    [t^j] a_n(t) ~ 2^(-n) pi^j (n/2)^(j/2-1) / Gamma(j/2).

Let A_n/sqrt(n) tend to alpha>0 and put x=pi*alpha/sqrt(2). For each fixed r>=1,

    2^n n^(1-r) [z^r] H_{n,A_n}(z)
      -> 2 K_r(x),
    K_r(x)=sum_{j=1}^r (-1)^(r-j) x^j / ((r-j)! Gamma(j/2)).

At alpha*=sqrt(2)/pi^(3/2), K_2=0 and every other K_r is strictly positive. For alpha>alpha*, all K_r are strictly positive. For alpha<alpha*, K_2<0. Thus the asymptotically critical second coefficient cannot be strengthened by any *fixed* higher coefficient. The uniform positivity problem for r growing with n remains open, as does a matching O(sqrt(n)) upper bound.

**Exact finite result.** For every n=2,...,200, the least positive integer rational-cone cap equals the ceiling of (n-1)[t]a_n/[t^2]a_n (or 1 if that ceiling is smaller). Checked by exact polynomial interpolation and exact endpoint transformation. This is finite evidence for an all-order conjecture, not a proof.

## 1. Two ordinary generating functions

Use the path orientation x_1>=x_2<=x_3>=... (dualization does not change the order polynomial). For a positive integer t, let B be the t by t matrix B_ij=min(i,j), and write e_j for the j-th coordinate vector. Summing the intermediate peak/valley values, or using the triangular all-ones matrix L with B=L L^T, gives

    a_{2m}=e_1^T B^(m+1)e_t  (m>=1),
    a_{2m+1}=e_1^T B^(m+2)e_1  (m>=0).

Fix the odd-position values. Each interior even-position value can be chosen in min(i,j) ways when its neighboring fixed values are i,j. In even length the final even-position value can be chosen in i ways, so its contribution is B e_t=(1,2,...,t). The free initial and final summation vectors are B e_1, the all-ones vector. Thus the displayed expressions count exactly the required maps.

The inverse D=B^(-1) is tridiagonal with diagonal 2 except for the last diagonal 1, and off-diagonal entries -1. Let d_t=det(D-x^2 I), with d_0=1. Expanding the first row yields d_1=1-x^2 and d_t=(2-x^2)d_(t-1)-d_(t-2). Set u=arcsin(x/2). The recurrence and initial values give d_t=cos((2t+1)u)/cos u. By the cofactor formula the (1,t) and (1,1) entries of (D-x^2I)^(-1) are respectively 1/d_t and d_(t-1)/d_t (including t=1).

Since x^2 B^2(I-x^2B)^(-1)=(D-x^2I)^(-1)-B, we obtain the formal identities

    E(t;x) = sum_{m>=0} a_{2m}(t)x^(2m)
           = cos u / cos((2t+1)u),
    O(t;x) = sum_{m>=0} a_{2m+1}(t)x^(2m+1)
           = cos u tan((2t+1)u) - x/2.

In the odd case use (d_(t-1)/d_t-1)/x and cos(v-2u)=cos v cos(2u)+sin v sin(2u). Each coefficient of either right-hand side is a polynomial in t. The matrix proof works for every positive integer t, hence gives the identities in Q[t][[x]].

## 2. Differential recurrences and linear cap

Differentiate in x, using u'=1/(2 cos u). The exact identities are

    (1-x^2/4) E' = E ((2t+1)O + t x)/2,
    (1-x^2/4) O' = t + (2t+1)O^2/2 + (4t+1)x O/4.

For even n>=2 this gives

    n a_n = (2t+1)/2 sum_{i odd, 1<=i<=n-1} a_i a_(n-1-i)
             + (t/2+(n-2)/4) a_(n-2).

For odd n>=3 this gives

    n a_n = (2t+1)/2 sum_{i odd, 1<=i<=n-2} a_i a_(n-1-i)
             + (t+(n-1)/4) a_(n-2).

Fix A and abbreviate V=1-z, L=1+(2A-1)z, H_i=H_{i,A}. In the transformed even recurrence the first sum acquires multiplier L/2 and the last term multiplier Az V/2+(n-2)V^2/4. The summand i=1 uses H_1=Az. Combine it with the last term; the combined multiplier of H_(n-2) is

    (n-2)/4 + (A-(n-2)/2) z + (A(A-1)+(n-2)/4) z^2.

All its coefficients are nonnegative if A>=1 and 2A>=n-2. In the transformed odd recurrence the last multiplier is Az V+(n-1)V^2/4. For n>=5 combine the two distinct summands i=1 and i=n-2, giving multiplier

    (n-1)/4 + (2A-(n-1)/2) z + (2A(A-1)+(n-1)/4) z^2.

These coefficients are nonnegative if A>=1 and 4A>=n-1. All other terms in either recurrence are products with the nonnegative linear multiplier L/2.

The bases n=0,1,2,3 follow from a_0=1, a_1=t, a_2=t(t+1)/2 and a_3=t(t+1)(2t+1)/6. At A>=max(1,floor(n/2)-1) every smaller even size satisfies 2A>=size-2, and every odd size>=5 satisfies 4A>=size-1 (for n odd, 4A>=2n-6>=n-1). Induction proves Theorem 1. The alternating ribbons have bounding width >=floor(n/2), so this is within the repaired shift cap. Rational endpoint coefficients are obtained by substituting z=t/(t+A) and multiplying by (1+t/A)^n.

## 3. Fixed-degree asymptotics

By addition formulas the generating functions can also be written

    E=sec(2tu)/(1-tan u tan(2tu)),
    O=sec u tan(2tu)/(1-tan u tan(2tu)).

For fixed j>=1, extracting [t^j] from the first expression gives a finite linear combination of (2u)^j tan^k u with k<=j; the term k=j has coefficient 1. In the second expression it gives a finite linear combination of (2u)^j sec u tan^k u with k<=j-1; the term k=j-1 has coefficient 1. This follows by the geometric series and tan v=v+O(v^3), sec v=1+O(v^2); all contributing k have parity j for E and j-1 for O.

Put w=x^2/4, so u=arcsin sqrt(w), tan u=sqrt(w)/sqrt(1-w), sec u=(1-w)^(-1/2). The coefficient functions [t^j]E and [t^j]O/sqrt(w) are holomorphic in the w-plane cut along [1,infinity). Indeed u/sqrt(w) is holomorphic there by its integral representation int_0^1 (1-w v^2)^(-1/2) dv, and the parity restrictions eliminate the square roots of w. As w tends to 1 in a dented disk avoiding the cut, 2u=pi+O(sqrt(1-w)). Each function therefore has dominant term

    pi^j (1-w)^(-j/2) (1+O(sqrt(1-w))).

By the standard singularity-analysis transfer theorem for algebraic singularities (Flajolet and Sedgewick, Analytic Combinatorics, Chapter VI), its w^m coefficient is asymptotic to pi^j m^(j/2-1)/Gamma(j/2). This application uses holomorphy in a Delta-domain at the unique singularity on |w|=1; the remainder is a convergent expansion in half-integer powers of 1-w, with the highest possible singular order one half lower. For j=1 the constant remainder is analytic at 1 and has no competing singular term. The factors x^(2m)=4^m w^m and x^(2m+1)=2*4^m w^(m+1/2) yield the stated common asymptotic for both parities.

By the binomial theorem the coefficient of z^r in H is

    sum_{j=1}^r (-1)^(r-j) binom(n-j,r-j) A_n^j [t^j]a_n.

For fixed r this is a finite sum. Substitution of the coefficient asymptotic and binom(n-j,r-j)~n^(r-j)/(r-j)! proves the claimed limit 2 K_r(x). (The limit can be zero; no asymptotic-equivalence assertion is made for the sum in that case.)

## 4. Exact signs of the limiting coefficients

Let Y have density exp(-y^2/4)/sqrt(pi) for y>=0. Direct integration and the gamma duplication identity give E[Y^j]/j!=1/Gamma(1+j/2). Hence

    K_r(x)= x E[Y(xY-1)^(r-1)]/(2 (r-1)!)
          = x E[(xR-1)^(r-1)]/(sqrt(pi) (r-1)!),

where R is the size-biased Y, with density f(v)=v exp(-v^2/4)/2 for v>=0 and mean mu=sqrt(pi). For odd r this expectation is strictly positive. For r=2 its sign is that of x mu-1. For even r>=4 at x=1/mu, use the strictly positive higher odd central moments of R, established as follows.

Write D(y)=f(mu+y)-f(mu-y) for y>0, extending f by zero for negative arguments. On (0,mu) the log density ratio is log((mu+y)/(mu-y))-mu*y. Its derivative is 2mu/(mu^2-y^2)-mu, strictly increasing, negative initially because mu^2=pi>2, and tends to positive infinity. The log ratio starts at zero and tends to infinity, so D has exactly one sign change from negative to positive at some b in (0,mu). For y>=mu, D(y)>0. Since the mean is mu, int_0^infty y D(y)dy=0. For every integer k>=1,

    E[(R-mu)^(2k+1)]
      = int_0^infty y (y^(2k)-b^(2k)) D(y) dy > 0.

Both factors have the same strict sign off the crossing; the integral exists by the Gaussian tail. For x>1/mu and r even, E[(xR-1)^(r-1)]=x^(r-1) E[(R-1/x)^(r-1)] is positive because an odd power is strictly increasing and 1/x<mu. This proves all of Theorem 2, including the critical r=2 exception. The resulting lower constant agrees with Agent 104's independently derived second-coefficient bound.

## 5. Reproducibility and priority

- [`sims/zigzag_cap95.py`](../sims/zigzag_cap95.py): exact integer interpolation from alternating weak-map counts, independent differential recurrence checks, exact endpoint coefficients, cap minima for all 199 sizes 2 through 200. No floating-point positivity decisions.
- [`sims/ZigzagCap95.lean`](../sims/ZigzagCap95.lean): eight kernel-checked scalar inequalities/identities and base checks for the all-order induction. Run with Lean 4.36.0-rc2; the analytic generating functions, recurrence derivation, induction over coefficientwise polynomial multiplication, and asymptotic analysis are proved in prose, not claimed formally verified.
- The original source is Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity, and beyond*, arXiv:2503.16403, DOI 10.1112/plms.70204. Their Problem 5.3 (combinatorial coefficient interpretation) was already addressed by Kahane (arXiv:2607.11225) and Huang (arXiv:2607.22767); it is not claimed here. The ordinary generating functions are obtained by elementary finite transfer matrices, and may have prior appearances. The shift-cap theorem and all-fixed-coefficient sign theorem are the contributions; independent review and comprehensive priority assessment are pending. General skew real/integer cap remains open.
