# Two-edge asymptotics and interlacing for balanced arrays

Agent 19, 2026-12-13. Partial theorem, not a proof of the bulk real-rootedness conjecture. Fix integers 1<=r<d, d>=2, and let n tend to infinity. Put K=floor(nr/d), s=nr-dK.

**Theorem.** For each fixed positive integer M, for all sufficiently large n:
(i) the M smallest-modulus zeros and M largest-modulus zeros of P_n are negative, real, simple, and strictly separated in modulus from all other zeros;
(ii) these two fixed windows obey the strict consecutive interlacing orientation in n (comparisons made within the windows). The statement does not assert that the middle zeros are real.

In the right edge, n^d times the zeros converge to the zeros of
    F_d(z)=sum_{k>=0} z^k/(k!)^d
and each has a first-order expansion. At the left edge, the reversed and rescaled polynomial converges along residue s to
    G_s(beta^d z) = s! sum_{j>=0} (beta^d z)^j/(dj+s)!,
where beta=binom(d,r-1)/binom(d,r)=r/(d-r+1).

## 1. Entire-function facts used in both limits

For b>0, the coefficient multiplier 1/(b)_k preserves real-rootedness of polynomials with nonpositive zeros and positive constant term. Indeed its degree-N Schur-Szego symbol is
    sum_{k=0}^N binom(N,k) z^k/(b)_k
      = N!/(b)_N L_N^{b-1}(-z),
where the generalized Laguerre polynomial has positive simple zeros by orthogonality for weight x^{b-1}e^{-x} on (0,infinity). The classical finite Schur-Szego composition theorem gives the assertion for each N. Applying the multipliers to (1+z/N)^N and taking locally uniform limits proves that F_d has only negative real zeros, by using b=1 a total of d-1 times. For G_s, the factorial factorization
    (dj+s)! = s! d^{dj} product_{ell=1}^d ((s+ell)/d)_j
has exactly one parameter equal to 1; apply the other d-1 positive-parameter multipliers and rescale by d^{-d}. All these limits have constant term 1, so zero is excluded. Local uniformity follows from termwise convergence and the factorial majorants (or the exponential bound on each finite Jensen sequence).

All functions have order at most 1/d<1: F_d(R)<=exp(d R^{1/d}) for R>=0 by comparison with the product of d exponential series, and G_s(R)<=s! R^{-s/d} exp(R^{1/d}) for R>0 by the exponential subsequence. They are not polynomials. Hadamard factorization of order less than one implies infinitely many zeros and a genus-zero product over the real zeros. For a nonzero entire function g of this class with only nonpositive zeros, its logarithmic derivative on the real axis away from the zeros is
    g'(x)/g(x)=m/x+sum_j 1/(x+a_j),
where m is the order at zero, a_j>0 with multiplicity, and the sum converges locally away from the zeros. Its derivative is strictly negative. Consequently g' has only simple zeros not shared with g, and at a nonzero shared zero the multiplicity drops by exactly one. The same holds for (d theta+c)g with c>0 and theta=z d/dz: away from 0 and the zeros of g its zeros solve g'/g+c/(dx)=0, whose derivative is strictly negative. The derivative and Euler operators here preserve the class of locally uniform limits of negative-real-rooted polynomials (derivative and multiplication by z, or interlacing for d theta+c), and preserve order at most 1/d. All intermediate entire functions in the identities below are nonpolynomial.

The identity theta^d F_d=z F_d proves simplicity: if F_d had a nonzero zero of multiplicity m>=2, the left side would have that multiplicity at the same point. Reversing the d successive Euler operations forces the input multiplicity to be at least m+d (a multiple output zero cannot be a newly created zero), a contradiction.

Write g_s=G_s/s!. For s>=1, (d theta+s)g_s=g_{s-1}; also d g_0'=g_{d-1}. This cycle proves simplicity of all g_s by the same multiplicity argument: reverse the cycle from a multiple zero and force a larger multiplicity at the starting function. If A_{s,j}>0 are the magnitudes of their zeros in increasing order, the logarithmic derivative equation gives one zero of g_{s-1} between zero and the first zero of g_s and between every pair of consecutive zeros of g_s, since the logarithmic derivative has opposite infinite limits at each interval's endpoints (and the c/(dx) term tends to minus infinity at 0 from the left). There are no additional zeros, by strict decrease. Also g_0' has exactly one zero between successive zeros of g_0 and none between its first zero and 0, by the same logarithmic derivative formula. Hence for every j>=1,
    A_{0,j}<A_{1,j}<...<A_{d-1,j}<A_{0,j+1}.
This cyclic strict separation is needed for varying residues in the left window.

## 2. Right edge: first-order expansion and consecutive comparison

For k<=n, choose the columns independently as uniform k-subsets of the rows. The probability of a row-cap violation is at most
    n binom(d,r+1) (k/n)^(r+1)
by the union bound over rows and (r+1)-subsets of columns. Thus for r>=2, uniformly for k<=n,
    a_{n,k}/n^(dk)
      = (k!)^{-d} [1 - d k(k-1)/(2n) + O((k^4+k^(r+1))/n^2)].
To see the uniform remainder, the unconstrained ratio multiplied by (k!)^d is product_{j=0}^{k-1}(1-j/n)^d. Its difference from 1 minus the sum of the d*k numbers j/n is between zero and half the square of that sum by the first two Bonferroni bounds. Multiplying by the probability of meeting the cap contributes at most the stated union bound, which is <=binom(d,r+1)k^(r+1)/n^2 for r>=2. For k>n set the coefficient to zero: after multiplication by n^2, the error relative to the displayed first-order approximation is still bounded by a fixed polynomial in k, since n<k. Coefficients above K are likewise zero and the union-bound estimate still applies if k<=n.

For r=1 the exact formula is a_{n,k}=(n)_{dk}/(k!)^d, with falling factorial zero when dk>n. The same Bonferroni argument gives first-order term -dk(dk-1)/(2n) and a polynomial-in-k bound on the n^2-scaled error (also for dk>n, since n<dk).

Consequently, uniformly on every compact complex disk,
    P_n(z/n^d)=F_d(z)+n^{-1}H(z)+O(n^{-2}),
where H= -d theta(theta-1)F_d/2 if r>=2, and H=-(d theta)(d theta-1)F_d/2 if r=1. The error bound follows by summing a polynomial in k times R^k/(k!)^d, which is finite.

For each fixed simple root alpha_j<0 of F_d, Rouché's theorem on a small conjugation-invariant disk gives a unique root z_{n,j} there for large n, which is necessarily real and simple. Rouché on a circle between the M-th and (M+1)-st root magnitudes gives exactly M roots inside. Taylor expansion at alpha_j first gives z_{n,j}-alpha_j=O(1/n), then
    z_{n,j}=alpha_j-H(alpha_j)/(n F_d'(alpha_j))+O(n^{-2}).
Thus the original small roots have the expansion
    q_{n,j}=alpha_j n^{-d}+beta_j n^{-d-1}+O(n^{-d-2}).
Their consecutive displacement is -d alpha_j n^{-d-1}+O(n^{-d-2})>0; separation from the next root of the next row follows from the strict gaps among alpha_j. This proves right-edge interlacing in its natural rightward orientation, for each fixed number of roots.

## 3. Left edge: saturated row-deficit asymptotics

Let C_h=binom(d,r-h) for 0<=h<=r and C_0=binom(d,r)>0. For fixed L>=0 with L congruent to nr modulo d and k=(nr-L)/d, we prove
    a_{n,k} ~ c C_0^n n^{L-(d-1)/2} beta^L/L!,
where c>0 is independent of L and beta=C_1/C_0.

We give the local limit justification. Let X be the first d-1 coordinates of the indicator of a uniform r-subset of [d]. Its covariance matrix Sigma is positive definite: differences of its support include each coordinate vector e_i, since one can swap i and d while retaining an (r-1)-subset of the other d-2 positions. These differences also generate the full lattice Z^{d-1}. Its characteristic function phi therefore has modulus strictly below 1 on [-pi,pi]^{d-1} outside the origin (at any point of modulus 1 all support phases agree, forcing every coordinate to be 0 modulo 2pi). Near zero the centered characteristic function has expansion 1-t^T Sigma t/2+O(|t|^3). Fourier inversion, splitting a small ball around zero from its complement, shows
    sup_x Pr(X_1+...+X_m=x) <= C m^{-(d-1)/2}
for m>=1, and for integer x_m with x_m-m E X bounded,
    m^{(d-1)/2} Pr(sum X_i=x_m) -> c=(2pi)^(-(d-1)/2)/sqrt(det Sigma).
For clarity, in the small ball use |phi(t)|<=exp(-c_1|t|^2); rescale t by 1/sqrt(m), then dominated convergence gives the Gaussian integral and the bounded displacement contributes a phase tending to 1. The complementary part is exponentially small. This also proves uniformity over any bounded set of displacements.

An array at column sum k has total row deficit L, where a row of deficit h contains r-h ones. The dominant profiles have exactly L rows of deficit one and n-L rows of deficit zero. There are binom(n,L) C_0^(n-L) C_1^L unrestricted assignments of these row types. For fixed choices of the L deficient rows, the remaining n-L full rows have independent uniform r-subsets; the required first d-1 column sums differ from their mean by bounded O(L). The last column sum follows from the fixed total. The local limit therefore multiplies this count by (c+o(1)) n^{-(d-1)/2}, uniformly in the choices of deficient rows. Other deficit profiles have at most L-1 nonfull rows (none if L=0); their unrestricted count is O_L(C_0^n n^{L-1}), and the local maximum bound multiplies it by O(n^{-(d-1)/2}). The asserted asymptotic follows.

For all j<=K, take L=s+dj. Choose a constant A>0 depending only on r,d such that C_h/C_0<=A^h/h! for all h (including h=0). Counting row deficits without column restrictions gives
    a_{n,K-j} <= [t^L](sum_h C_h t^h)^n <= C_0^n (An)^L/L!.
If L<=n/2, every profile has at least n/2 full rows, and the local maximum bound improves the right side by a factor O(n^{-(d-1)/2}). If L>n/2 use the unrestricted bound. The fixed-L asymptotic for L=s gives a_{n,K}>=c' C_0^n n^{s-(d-1)/2} for large n. In the latter range n^{(d-1)/2}<=(2L)^{(d-1)/2}, so in both ranges
    a_{n,K-j}/(a_{n,K} n^{dj})
      <= C' A^{s+dj}(1+s+dj)^{(d-1)/2}/(s+dj)!.
This is a summable majorant after multiplication by R^j for every finite R. Along each residue s, the fixed-L asymptotic and dominated convergence prove the locally uniform limit
    Q_n(z)=sum_{j=0}^K [a_{n,K-j}/(a_{n,K}n^{dj})] z^j
          -> G_s(beta^d z).
The exact relation is Q_n(z)= z^K P_n(n^d/z)/(a_{n,K} n^{dK}). Thus by the same simple-root and circle argument as at the right edge, the M largest-modulus original zeros are real simple eventually, and their magnitudes R_{n,j}, indexed decreasingly from j=1, satisfy
    R_{n,j}/n^d -> beta^d/A_{s,j}
along residue s.

Since 1<=r<d, if the degree is unchanged between n and n+1 then the residue changes from s to s'=s+r>s; strict cyclic separation proves R_{n,j}>R_{n+1,j}>R_{n,j+1} for all fixed comparisons eventually. If the degree increases, the residue changes to s'=s+r-d<s; it proves R_{n+1,j}>R_{n,j}>R_{n+1,j+1}. These are exactly the left-edge interlacing orientations. There are only finitely many residues; taking a maximum of their thresholds completes the theorem.

The unbounded middle window remains the obstacle. The argument does not assert a global finite cutoff or all-degree interlacing.
