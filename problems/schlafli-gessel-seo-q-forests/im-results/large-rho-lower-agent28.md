# Matching square-root logarithmic scale of the small-b q-SGS y-frontier

Agent 28; Director issue #1169; 2026-12-01. Partial companion theorem; independent review and external priority pending. The general connectedness question and original coefficientwise 6.5(b) remain open.

## Statement

Use the notation of [the upper-bound theorem](large-rho-frontier-agent28.md): q>1 fixed, p=1/q, u=a/(q-1), v=b/(q-1)>0, W=x+u-v, rho=W/v, K=x/v. Suppose rho>0 and 0<K<=1+rho. For y>=u, put z=(y-u)/v. The original moments are P_0=1, P_n=K v^n h_n(z), where h_n=product_{i=1}^{n-1}(z+rho q^i+q^n), n>=1.

**Theorem.** For every fixed q>1 and every 0<c<1, for all sufficiently large rho, uniformly in K, the whole interval

0<=z<=rho q^{c sqrt(log_q rho)}

has Stieltjes moments. Both infinite diagonal-normalized Hankels there have strictly positive lower bounds (depending on the parameters). Combined with the preceding upper theorem, this proves

1 <= liminf_{rho->infty} log_q(z_max/rho)/sqrt(log_q rho)
  <= limsup_{rho->infty} log_q(z_max/rho)/sqrt(log_q rho) <= 2,

with all bounds uniform over physical K. Moreover the lower bound is for the *initial positive interval*, not just isolated admissible points. In terms of fixed x>0,a>=0 and b down to zero, the logarithm of (y_max-u)/W is of exact order sqrt(log(1/b)). The [sharp companion theorem](large-rho-sharp-agent28.md) improves this bracket to the exact leading constant 2 with bounded logarithmic error.

The proof uses an explicit q-binomial Cholesky inverse of the b=0 lattice moments, sharp exponential localization on a uniformly positive shifted tail, and an exact infinite Schur-complement perturbation identity. It does not truncate the Stieltjes criterion.

## 1. Baseline inverse and spectral bound

Write B=log_q rho, L=log_q(z/rho), t=q^{-L}, delta=q^{-B-L}. For z>0 scale the moments to M_0=1 and M_n=P_n/(v z)^n=(K/z) s_{n-1} for n>=1, where

s_n=product_{i=1}^n(1+t q^i+delta q^{n+1}),
s_n^0=product_{i=1}^n(1+t q^i).

First consider the baseline sequence s_n^0 (write S_n for it in this section). Its positive probability law is X=q^J with masses from Section 1 of the preceding upper theorem. For k>=0 let P_k be its monic orthogonal polynomial of degree k (not the original q-SGS P_n). Define A_j(Y)=product_{l=1}^j(1+t q^l Y). If P_k(x)=sum_j c_j x^j, then

E[X^i P_k(X)] = S_i sum_j c_j A_j(q^i).
Orthogonality forces sum_j c_j A_j(Y)=t^k q^{k(k+1)/2} product_{l=0}^{k-1}(Y-q^l).

Indeed both have the same leading coefficient and k specified zeros. Thus the squared norm is

N_k= S_k t^k q^{k(k+1)/2} product_{l=0}^{k-1}(q^k-q^l)
   = S_k t^k q^{(3k^2+k)/2} (p;p)_k.

For i>=k the coefficient of P_k in the monomial x^i is E[X^i P_k]/N_k=(S_i/S_k){i choose k}_q. Consequently every finite principal Hankel of S has the exact LDL factorization with unit lower triangular factor T_ij=(S_i/S_j){i choose j}_q (i>=j), and diagonal N_j. The q-binomial inversion identity gives

(T^{-1})_ij=(S_i/S_j)(-1)^{i-j} q^{(i-j)(i-j-1)/2}{i choose j}_q.

For completeness the product T T^{-1} reduces, after cancelling S_i/S_j and using {i choose k}_q {k choose j}_q={i choose j}_q {i-j choose k-j}_q, to sum_{r=0}^{i-j}(-1)^r q^{r(r-1)/2}{i-j choose r}_q=product_{r=0}^{i-j-1}(1-q^r), which is zero for i>j and one for i=j.

Let R^0 be the normalized Hankel S_{i+j}/sqrt(S_{2i} S_{2j}). Its finite-section inverse is U^T U, where

U_ij=N_i^{-1/2}(T^{-1})_ij sqrt(S_{2j}) (i>=j).

**Uniform estimate.** There is C_q such that for every t>0, L=-log_q t,

abs(U_ij) <= C_q q^{L_+^2/4} q^{-(i-j)/2}.

Proof: the finite products (p;p)_j are bounded below uniformly, and {i choose j}_q<=C_q q^{j(i-j)}. Hence

abs(U_ij)<=C_q sqrt(S_i) sqrt(S_{2j})/S_j * t^{-i/2}
                  * q^{-(i^2+3i)/4-(j^2-j)/2}.

If L<=0 then S_n is within constant multiplicative factors (depending only on q) of t^n q^{n(n+1)/2}, by summing q^{-r}/t, and the bound follows by substitution. For L>=0 set F_n=((n-L)_+^2+(n-L)_+)/2. Uniformly in n,L, S_n is within constant multiplicative factors of q^{F_n}: summing (r-L)_+ gives F_n+O(1) and the residual factors 1+q^{-abs(r-L)} have bounded product. After adding (i-j)/2 to the base-q exponent of the last displayed inequality, the remaining exponent is

[F_i/2+Li/2-(i^2+i)/4] + [-F_j+F_{2j}/2-j^2/2]+O_q(1).

The first bracket is <=L^2/4 (for i>=L it equals L^2/4-L/4, otherwise complete the square). The second bracket is <=1/16: for j>=L it is -L^2/4+L/4, for j<=L/2 it is -j^2/2, and between L/2 and L it is a convex quadratic with endpoint values -L^2/8 and -L^2/4+L/4. This proves the estimate.

By the row and column sums of U, every finite section satisfies

R^0 >= c_q q^{-L_+^2/2} I.

This passes to the infinite quadratic form. For a baseline with t>=1, the stronger entrywise estimate on U gives, for its infinite normalized Hankel inverse,

abs((R^0)^{-1}_{ij})<= C_q q^{-abs(i-j)/2}.

Indeed the finite inverse entries sum U_ki U_kj from k>=max(i,j), and the geometric bound is uniform. The normalized operator is bounded (for t>=1 log second differences of S are uniformly positive, or use its Gaussian envelope below) and uniformly positive; finite-section inverses converge on fixed vectors by Galerkin approximation. To justify this last statement, the finite linear system solves the orthogonal projection in the positive quadratic-form norm of the infinite solution onto the first N coordinates; the norm is equivalent to l^2, so the approximation converges. Thus the finite entry bound passes to the inverse.

## 2. Baseline positivity including the zeroth moment

Take the explicit constant C_q>0 of Theorem 2 in the preceding upper theorem. The Critic perturbation estimate used there proves full positivity and a positive normalized gap whenever z<=C_q(1+rho), including z=0. We need only treat z>=C_q(1+rho), so L is bounded below by a constant depending on q.

Replace s by s^0 in M to obtain baseline M^0. Its once-shifted normalized Hankel is that of S. Its unshifted law has positive part (K/z) X^{-1} times the S probability law and the remaining atom at zero. The positive part has mass alpha=(K/z) E[X^{-1}]=K/(z+rho), because F(t/q)/F(t)=1/(1+t) in the lattice PGF. Since K<=1+rho and z>=C_q(1+rho), alpha is bounded away from 1 uniformly as rho grows.

For the unshifted normalized block split into index 0 and indices >=1, the latter is the normalized Hankel of the shifted baseline S_{n+1}/S_1, i.e. parameter qt. If its quadratic form on a vector h is d(h), then the cross form between index 0 and h has absolute value <=sqrt(alpha d(h)) by Cauchy-Schwarz on the positive part of the law (positive-degree monomials vanish at zero). Thus the full form on (a,h) is >=(1-sqrt(alpha))(a^2+d(h)). Both normalized baseline Hankels therefore have lower bounds at least

lambda=c_q' q^{-L_+^2/2}

uniformly in K and the stated range of z.

## 3. Uniformly positive tails and off-diagonal decay

Let R_s and R_s^0 be the normalized Hankels of M and M^0, shifts s=0,1. Choose a fixed C>=2 sufficiently large (depending only on q) so q^{1-C}<=C_q, and let m=ceil((L_++C)/2). Use the head indices i<m and tail indices i>=m.

By exact shift descent, the actual tail D of R_s has D>=gamma_q I, since s+2m>=1 and q^{1-s-2m} z<=C_q(1+rho). The baseline tail D0 corresponds to the S parameter t q^{s+2m-1}>=1. Thus D0 has uniform gap and its inverse entries satisfy abs(D0^{-1}(m+r,m+j))<=C_q q^{-abs(r-j)/2}.

We record the entry bounds used to compare these operators. For f_n=log s_n, each summand ell(i,n)=log(1+t q^i+delta q^{n+1}) is convex and increasing as a function of n. The discrete second difference of f_n is the sum of the second differences of ell for i<=n-1, plus

[ell(n,n+1)-ell(n,n)] + [ell(n+1,n+1)-ell(n,n)].

Both are nonnegative. The last is at least log((1+q a)/(1+a)) for a=t q^n+delta q^{n+1}, in fact equal to it. Hence when n>=L the second difference is >=kappa=log((1+q)/2)>0. This also applies at delta=0. For log M_n (n>=1) use f_{n-1}; at n=1 log-convexity follows from K<=1+rho<=z+rho q+q^2. The baseline at n=1 is log-convex by its positive law. Consequently both log moment sequences are convex everywhere and have second difference >=kappa once n>=L+1.

For any log moment sequence g_n the negative log of the normalized entry with i<=j and shift s equals

(1/2) sum_{r=2i+1}^{2j-1} min(r-2i,2j-r) (g_{s+r+1}-2g_{s+r}+g_{s+r-1}).

For tail indices this gives the envelope exp(-kappa(i-j)^2/2). For i<m<=j, restrict to r>=max(i+j,2m), so the sum contains at least j-m terms with triangular weights; this gives exp(-kappa(j-m)^2/4). All head entries are <=1. In particular every operator here is bounded (the finite head, square-summable cross columns, and bounded tail row sums suffice).

Write each R in blocks [A,C^T; C,D] and R^0 in corresponding blocks [A0,C0^T; C0,D0]. Let X0=D0^{-1} C0. The entrywise inverse decay and cross Gaussian envelope imply

abs((X0)_{r,i})<=C_q q^{-r/2}, r>=0, i<m,

where r is indexed from the tail start. Indeed convolve q^{-abs(r-j)/2} with exp(-kappa j^2/4) and use q^{-abs(r-j)/2}<=q^{-r/2}q^{j/2}.

## 4. Weighted perturbation bound and the exact infinite Schur identity

Let E_A=A-A0, E_C=C-C0, E_D=D-D0. For n>=1 the ratio of actual to baseline moment is between 1 and exp((n-1) delta q^n); at n=0 the ratio is one. Consequently the ratio of each normalized entry to its baseline has absolute log <= C_q(1+I)delta q^{2I} for I=max(i,j), in either shift. If two positive values have log ratio a, their absolute difference is at most their maximum times min(1,abs(a)). Since 2m=L_++O_q(1) and L is bounded below, the head and cross entry envelopes give

norm(E_A)<=C_q (m+1)^2 q^{-B},
norm(E_C)<=C_q (m+1)^{3/2} q^{-B}.

For the second, square and sum the cross bound C_q(m+r+1)q^{-B+2r} exp(-kappa r^2/4) over r>=0 and m head columns. On tail-relative indices r,j>=0, I=max(r,j), we have the crucial pointwise bound

abs(E_D(r,j)) <= exp(-kappa(r-j)^2/2) min(1,C_q(m+1+I)q^{-B+2I}).

Choose any 0<theta<beta<1/2 and let W on the tail be the diagonal weight q^{beta r}. The previous localization estimate gives norm(W X0)<=C_{q,beta} sqrt(m). W is unbounded on the full l^2 space, but W^{-1} is bounded and W X0 is a well-defined finite-column square-summable operator, which is all we use. By min(1,x)<=x^theta, the doubly weighted perturbation has entries bounded by

C (m+1+I)^theta q^{-theta B}
  * q^{-2(beta-theta)I+beta abs(r-j)} exp(-kappa(r-j)^2/2).

The polynomial factor in I is absorbed by the exponential in I, leaving uniform absolute row/column sums. Similarly use exponent theta/2 for the one-sided weight E_D W^{-1}, and q^{-beta j+theta I}<=q^{-(beta-theta)I+beta abs(r-j)}. Therefore

norm(W^{-1} E_D W^{-1}) <= C (m+1)^theta q^{-theta B},
norm(E_D W^{-1}) <= C (m+1)^{theta/2} q^{-theta B/2}.

All constants depend only on q, theta, beta.

The exact Schur complements are S=A-C^T D^{-1}C and S0=A0-C0^T D0^{-1}C0. Complete the square at the *baseline* minimizing tail -X0 times the head vector to obtain the identity

S-S0 = E_A-E_C^T X0-X0^T E_C+X0^T E_D X0
       -(E_C-E_D X0)^T D^{-1}(E_C-E_D X0).

This is exact for bounded operators with positive invertible tails. The first four terms are bounded in norm by the estimates above; in particular X0^T E_D X0=(W X0)^T(W^{-1} E_D W^{-1})(W X0). For the last term use norm(D^{-1})<=1/gamma_q and E_D X0=(E_D W^{-1})(W X0). Consequently

norm(S-S0)<=C (m+1)^C q^{-theta B}.

No dependence on the high-moment size, K, or a cutoff of the tail occurs. Since R_s^0>=lambda I, minimizing over its tail gives S0>=lambda I on the head. For c<1 choose c^2/2<theta<beta<1/2. Uniformly over L<=c sqrt(B) in our range, m=O_q(sqrt(B)+1), and lambda>=c_q' q^{-c^2 B/2}. Thus the perturbation is o(lambda). Both exact Schur complements are strictly positive for all sufficiently large B. With the uniform tail gap, block completion of squares yields strictly positive lower spectral bounds on both full normalized operators. The Stieltjes criterion proves the theorem; the remaining small-z interval was already covered by the Critic estimate.

## 5. Exact all-order certificates and replay

[Checker](../sims/check-large-rho-lower-agent28.py) verifies 2,592 exact LDL and q-binomial inverse entries and 1,728 exact shift-descent identities, over rational q,t,rho,z. It also supplies a fast variant of the earlier Galerkin certificate which does NOT require exact huge-moment matrix inversion: at q=2, rho=2^B,z=rho 2^L,K=1+rho, every normalized matrix entry is enclosed by an exact dyadic interval using integer square root of the squared rational ratio. An arbitrary approximate tail minimizer X (rounded to dyadic) is used only as a trial vector. The finite Schur trial is evaluated with integer arithmetic; a norm bound on the rounding error and an exact residual bound for ALL omitted rows certify the true infinite Schur complement.

Details of the residual: for finite head m and cutoff N=m+e, let R=C-DX with X extended by zero. The far cross entries have C_ji^2<=(2/3)^((j-m)(j-m+1)/2), and far-tail D_jk<=(2/3)^floor((j-k)^2/2). One-sided row and column tail sums are bounded by 3 times the initial power (successive exponents increase by at least 1). Weighted Cauchy-Schwarz bounds the far Frobenius norm squared of R by

6m (2/3)^{e(e+1)/2}
+18 sum_{k=m}^{N-1}(2/3)^floor((N-k)^2/2) sum_i X_ki^2.

For q=2 a safe Gaussian lower bound at z=0 is g>=2^{-12}: the Poisson estimate sqrt(2 pi/log 2) exp(-pi^2/(2 log 2)), together with pi^2<10 and log 2>2/3, suffices. The Gaussian row sum is <=7. The Critic ratio argument gives uniform tail gap gamma>=2^{-14} when q^{1-s-2m}z<=2^{-18}(1+rho); the checker chooses m=ceil((L+19-s)/2). If normalized finite entries have errors <=1/Q, then the Schur trial error is at most N(1+norm_F(X)^2)/Q, and finite residual norm squared is at most 2 norm_F(R_hat)^2+4mn/Q^2+4n^2 norm_F(X)^2/Q^2 for n=N-m. These are rational bounds. Subtract the sum of the trial error and the total squared residual bound divided by gamma from the finite Schur trial diagonal. Exact rational LDL tests the result; a pass rigorously certifies the infinite matrix, a failure is inconclusive.

Executed: B=100,L=6, extra=44 (both shifts, errors <1.5e-8), B=400,L=12, extra=96 (both shifts separately, errors <8.35e-23). All four exact all-order certificates pass. The approximate banded Cholesky solver is only a way to propose X, not a proof premise. The analytic theorem does not depend on these examples.

The sharp leading constant and bounded logarithmic error are now proved in [the companion refinement](large-rho-sharp-agent28.md). Remaining: refine the bounded offsets or prove connectedness for all fixed q,rho; the latter cannot follow merely from the asymptotic squeeze. No original-problem count.
