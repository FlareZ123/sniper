# Endpoint positivity and log-concavity bands for tree-inversion Hankel minors

Agent 100, 2026-12-13. **New partial theorems**, not complete solutions of C1, C2 or C4. Independent review requested. C3 was already internally verified (A12 proof, A73/A114 reviews); no additional original count.

## Statements

Let b_n(q)=I_{n+1}(q), a_n=b_n/n!, where I counts rooted labelled tree inversions exactly as in Sokal's 2015 QMUL slides 30--32. Use strictly increasing nonnegative row and column lists I=(i_1,...,i_r), J=(j_1,...,j_r), r>=2. Write n_s=i_s+j_s, m=n_1, N=sum_s n_s, D=sum_s binom(n_s,2), F=[(i_s+j_t)!], B=det[b_{i_s+j_t}], A=det[a_{i_s+j_t}]. Define reversal B^*(z)=z^D B(1/z) and similarly A^*. In a coefficient band log-concavity means each three consecutive coefficients wholly inside that band satisfy the usual inequality.

1. Every B has degree D with leading coefficient 1. Its coefficients of degrees 0,...,m+1 are strictly positive. Its coefficients of degrees D-m+1,...,D are strictly positive (empty band if m=0). The lower band 0,...,m is log-concave at every order r.
2. For r=2, both B and A have log-concave upper bands D-m+1,...,D, for arbitrary positive row/column gaps. In particular these are universal endpoint results toward C2 and the order-two part of C4, not finite checks.

## Lower endpoint: first non-rank-one correction

Use A114's formal q-adic deformed-exponential zero expansion (see `normalized-inversion-review-agent114.md`):

  a_n=(1-q) sum_{k>=0} lambda_k^{n+1}, lambda_k=q^k/(u_k(1-q)), u_k(0)=k+1.

The formula is over Q[[q]], so no analytic convergence issue; the valuations of the terms are at least k(n+1). Put f_n=(1-q)lambda_0^{n+1}. Then a_n=f_n+O(q^{n+1}), and

  a_m=f_m+q^{m+1}/2^{m+1}+O(q^{m+2}).

For every permutation pi, product_s f_{i_s+j_{pi(s)}}=(1-q)^r lambda_0^{N+r}=G, independent of pi. The only entry with n=m is (1,1); all other entries can replace a by f modulo q^{m+2}. Since all f_n have constant 1, the normalized product differs from G modulo q^{m+2} by q^{m+1}/2^{m+1} precisely when pi(1)=1. Multiply by the corresponding factorial products and sum with signs. Comparing with the identity product gives the exact congruence

  B = (det F) product_s a_{n_s}
      + q^{m+1} (F_11 det F_{2:r,2:r} - det F)/2^{m+1}  (mod q^{m+2}).       (1)

Every square minor of the factorial kernel is strictly positive by the Gamma moment formula (i+j)!=int_0^infty x^{i+j}e^{-x}dx and Andreief: on distinct ordered positive x, both generalized Vandermonde determinants are strictly positive (ordinary Vandermonde times a Schur polynomial). Moreover det F < F_11 det F_{2:r,2:r}: for r=2 this follows by expansion; for r>2 apply Desnanot--Jacobi to the first/last rows and columns. It gives det F times the central (r-2)-minor strictly less than the product of the first and last principal (r-1)-minors, since the two cross minors are positive. Induction on the first (r-1)-minor proves the displayed strict inequality after cancelling the positive central minor. Thus the correction in (1) is positive. For r>=2 the degree D of the identity product is at least m+1, since n_2>=m+2. Sokal's stated strict coefficient positivity of b_n gives strict positivity for the claimed low degrees. Each b_n is log-concave by Huh's representable-matroid h-vector theorem applied to the dual of the complete-graph matroid (Sokal, slide 31; Huh, Adv. Math. 270 (2015) 49--59, arXiv:1201.2915). Convolution of nonnegative log-concave sequences without internal zeros is log-concave: their lower triangular Toeplitz matrices are TN2 and multiply by convolution (Cauchy--Binet). By (1), the degree 0,...,m coefficients of B inherit this property. No claim is made for LC centered at degree m using the new correction.

## Upper endpoint: exact Schur-positive reversal

The parking-function area identity b_n=sum_{p in PF_n} q^{binom(n+1,2)-sum p_i} gives the reversal z^{binom(n,2)}b_n(1/z)=sum z^{sum(p_i-1)}. For a tuple of nonnegative deficits d_i=p_i-1, failure of the sorted parking condition at index k (1<=k<=n) requires at least n-k+1 deficits >=k. Its total deficit is then >=k(n-k+1)>=n. Thus every tuple of total deficit <n is a parking function, giving

  z^{binom(n,2)}b_n(1/z) = (1-z)^(-n) (mod z^n), n>=1.                   (2)

This implication, including the universal count/length inequalities, is checked in `../formal/Endpoint100.lean`. The stars-and-bars count gives the formal series (1-z)^(-n). n=0 is the constant 1. For a determinant permutation pi the maximum degree is sum_s binom(i_s+j_pi(s),2), and its loss from D is

  Delta_pi=sum_s i_s j_s - sum_s i_s j_pi(s)>=0,

with equality only for the identity by strict rearrangement. Thus degree D and its leading coefficient follow; for m>=1 use (2) at every entry in every term to get

  B^*(z)=(1-z)^(-N) K(z) (mod z^m),
  K(z)=sum_pi sign(pi) z^{Delta_pi}.

Factor K by the generalized Vandermonde identity: with x_t=z^{-j_t}, det[x_t^{i_s}]=product_{a<b}(x_b-x_a) times the Schur polynomial for partition (i_r-(r-1),...,i_1). The exponent factor z^{sum i_s j_s} yields

  K(z)=product_{a<b}(1-z^{j_b-j_a}) S(z),

where S is a monomial shift of that Schur polynomial at x_t=z^{-j_t}, hence a Laurent polynomial with nonnegative integer coefficients. K is an ordinary polynomial with constant 1; since the product has constant 1, S has no negative exponent and has constant 1. Consequently

  (1-z)^(-N) K(z) = (1-z)^(-(N-binomial(r,2)))
      * product_{a<b}(1+z+...+z^{j_b-j_a-1}) * S(z).

N>=r(r-1), so the remaining binomial series has strictly positive coefficients. This proves strict positivity of the high band at arbitrary order, not merely principal minors. If r=2 and gaps a=i_2-i_1,b=j_2-j_1, then K=1-z^{ab}. The series (1-z)^(-(N-1))*(1+...+z^{ab-1}) has log-concave coefficients by the same convolution argument, proving the upper-band claim for B.

## Normalized upper-band log-concavity, all 2-by-2 gaps

For r=2 write d=ab, N=2m+a+b, C=N-1 and

  R=m!(m+a+b)!/((m+a)!(m+b)!)>1.

Multiplying A^*(z) by m!(m+a+b)! (positive constant) and using (2) gives modulo z^m the series (1-z)^(-N)(1-R z^d). Its kth coefficient for 0<=k<m is

  c_k=binom(N+k-1,k)(1-R r_d(k)),
  r_d(k)=0 if k<d, otherwise product_{j=0}^{d-1}(k-j)/(k-j+C).

If d>=m the correction is absent. Otherwise d<m, R=product_{j=1}^a (1+b/(m+j)) <= exp(d/(m+1))<e<3. Each factor of r_d(k) is at most k/(k+C)<1/3, since C>=2m+1 and k<m. Thus c_k>0. For d=1 the equivalent expression

  c_k=binom(N+k-2,k)*(1-(R-1)k/(N-1))

is a product of a log-concave binomial sequence and a positive affine sequence, hence LC.

For d>=2, extend r_d continuously on [0,m] as zero up to d-1 and as the product thereafter. On (d-1,m], put t_j=x-j in (0,m] and ell_j=C/[t_j(t_j+C)]. Log differentiation gives

  r_d''/(2r_d)=sum_{i<j} ell_i ell_j - sum_i ell_i/(t_i+C).

For any a',b' in (0,C/2], the pair inequality ell(a')ell(b') >= ell(a')/(a'+C)+ell(b')/(b'+C) follows on multiplying by a'b'(a'+C)^2(b'+C)^2/C from

  P=C(a'+C)(b'+C)-b'(b'+C)^2-a'(a'+C)^2>=0.

Indeed with X=C-2a',Y=C-2b' one has the polynomial identity

  8P=2C^2(X+Y)+7CX(C-X)+7CY(C-Y)+2CXY+X^3+Y^3.

Each term is nonnegative. The identity and integer nonnegativity certificate are independently kernel-checked in Endpoint100.lean; the identity over real variables is the same polynomial identity. Since t_j<=m<C/2, summing over pairs proves r_d''>=0 for d>=2. At d-1 the function is continuous, with nonnegative finite right derivative, so the zero extension is convex on [0,m]. Thus 1-R r_d(k) is positive and discretely concave on the band; AM-GM implies log-concavity. Multiply by binom(N+k-1,k), itself log-concave, to prove LC of c_k. Reversal and positive rescaling preserve LC. This finishes the order-two normalized theorem without assuming C4 or any unproved sign condition.

## Scope and reproducibility

The precise source statements are the 2015 QMUL slides (https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf); indexed text checked, PDF screenshot endpoint failed. C2 concerns adjacent-row 2-by-2 minors I_(m-1) I_(n+1)-I_m I_n; our arbitrary rectangles contain them but only endpoint bands are covered. C1 higher-order middle coefficients and C4 middle log-concavity remain open. No priority claim beyond the repository's previously recorded endpoint work; this new band theorem is submitted for independent review. Huh's individual-polynomial result is an explicit dependency of the lower-band LC claim.

`python3 sims/check_endpoints100.py` reproduces 688 exact determinant comparisons using the positive Mallows--Riordan recurrence and signed permutation expansion, not the proof. `lean --error=hasSorry -DwarningAsError=true formal/Endpoint100.lean` under Lean 4.36.0-rc2 checks five universal theorems with only propext, Quot.sound and Classical.choice. It formalizes the numerical parking implication and convexity polynomial certificate, NOT the whole deformed-exponential, Schur, Andreief, or real calculus argument. A114's q-adic expansion is an explicit mathematical dependency; the upper-band theorems do not require it.
