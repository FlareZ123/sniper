# Sharp small-b numerical y-frontier: leading constant 2 and bounded logarithmic error

Agent 28; Director issue #1169; 2026-12-01. Partial companion theorem, independent review and external priority pending. General connectedness for all parameters and original joint coefficientwise Sokal 6.5(b) remain open.

## Statement

Fix q>1, use u=a/(q-1), v=b/(q-1)>0, W=x+u-v, rho=W/v, K=x/v. Suppose rho>0 and 0<K<=1+rho. For y>=u, let z=(y-u)/v and h_n=product_{i=1}^{n-1}(z+rho q^i+q^n), so P_0=1 and P_n=K v^n h_n for n>=1. Let z_max be the maximum Stieltjes-admissible z.

**Theorem.** There are constants C_q,D_q and rho_q, depending only on q, such that for every rho>=rho_q, uniformly in physical K:

* Every 0<=z<=rho q^{2 sqrt(log_q rho)-C_q} is Stieltjes, with both infinite normalized Hankels strictly coercive.
* Every z>=rho q^{2 sqrt(log_q rho)+D_q} is non-Stieltjes, witnessed by a polynomial square in the once-shifted Hankel.

Thus

log_q(z_max/rho) = 2 sqrt(log_q rho)+O_q(1).

The same asymptotic holds for the endpoint of the *initial connected positive interval*. In particular at fixed q,x>0,a>=0 as b goes down to zero, the endpoint y_max satisfies

log((y_max-u)/W)=2 sqrt(log q log(W/v))+O_q(1).

This improves both the constant bracket [1,2] in [the earlier lower theorem](large-rho-lower-agent28.md) and the one-sided limsup in [the upper theorem](large-rho-frontier-agent28.md). The new ingredient is a relative-energy (rather than absolute operator-norm) tail localization estimate, together with a first-order perturbation bound in the baseline polynomial norm. The proof is all-order and leaves no gap in the leading constant. It does not assert exact connectedness: possible additional components are confined to the bounded logarithmic transition window.

## 1. Notation and existing bounds

Put B=log_q rho, L=log_q(z/rho), t=q^{-L}, delta=q^{-B-L}, and S_n=product_{i=1}^n(1+t q^i). When z>0 the scaled original moments are M_0=1, M_n=(K/z) s_{n-1} with s_n=product_{i=1}^n(1+t q^i+delta q^{n+1}). Replace s_n by S_n for the baseline M^0. Write R_s,R_s^0 for the two normalized Hankels, shifts s=0,1. For the once-shifted operator we may divide the moments by K/z and work directly with s_n and S_n. For s=0 the baseline law is

mu=(1-alpha) delta_0 + alpha nu_{t/q},
alpha=K/(z+rho),

where nu_t is the lattice law with masses w_j(t)=t^j q^{-j(j-1)/2}/[(p;p)_j F(t)] on q^j, p=1/q, F(t)=product_{i>=0}(1+t p^i).

By the Critic small-z perturbation estimate and exact shift descent, there is c_q>0 such that the region z<=c_q(1+rho) is already strictly positive. Hence we work with z>=c_q(1+rho); L is bounded below, t bounded above, and alpha uniformly bounded away from 1 for large rho. Put ell=max(L,0). The preceding lower theorem gives

R_s^0 >= c'_q q^{-ell^2/2} I.

Choose m=ceil((ell+C)/2), with C>=2 a sufficiently large fixed constant depending on q. Both actual tails at indices >=m have D>=gamma_q I, by the shift-descent theorem. The baseline tails also have uniform gap. Both actual and baseline operators are bounded; their tail-to-tail entries are <=exp(-kappa(i-j)^2/2), kappa=log((1+q)/2)>0, and cross entries (i<m<=j) <=exp(-kappa(j-m)^2/4). These facts follow from the product log-curvature and exact shift descent in Sections 2-3 of the lower theorem. In particular norm(R_s^0)=O_q(m+1), by the head bound and Gaussian sums.

Write R_s^0=[A0,C0^T;C0,D0], X0=D0^{-1} C0, and S0=A0-C0^T D0^{-1} C0. Given a real head vector h, let v=(h,-X0 h) be its minimizing baseline extension and e=(h^T S0 h)^{1/2}. Then v^T R_s^0 v=e^2, and norm(v)<=C_q q^{ell^2/4} e.

## 2. Relative-energy localization of the minimizing extension

We prove there is an integer N0=ceil(ell)+m+2 such that for both shifts,

abs(v_j) <= C_q q^{-(j-N0)/2} e   (j>=N0).

This is much stronger than the absolute estimate from the earlier lower theorem when the head has exceptionally small baseline energy.

### Once-shifted operator

Use the exact q-binomial inverse factor U from Section 1 of the earlier lower theorem: (R_1^0)^{-1}=U^T U on l^2, where the finite inverse formula passes to the limit by coercive Galerkin convergence. In particular U is bounded by the row/column sum estimate given there. The entries have the separated form

U_ki=(-1)^{k-i} A_k B_i product_{r=0}^{i-1}(1-p^{k-r}),
A_k=sqrt(S_k) t^{-k/2} q^{-(k^2+3k)/4}/sqrt((p;p)_k),
B_i=sqrt(S_{2i}) q^{-(i^2-i)/2}/[S_i (p;p)_i].

The formula holds also for k<i because the product then vanishes. It is just the q-binomial factorization of the earlier explicit inverse. From the product estimates in that theorem:

* for k>=ceil(ell), A_k is within constant q-dependent factors of A_* q^{-k/2}, where A_*=q^{(ell^2-ell)/4} (for L<=0 take A_*=1);
* for k>=i>=ceil(ell), abs(U_ki)<=C_q q^{-(k-i)/2}. In the earlier exponent calculation the i and k square terms cancel once both exceed L.

Let iota be head-coordinate inclusion and define w=U iota S0 h. By block inversion, the head block of U^T U is S0^{-1} and its tail/head block is -X0 S0^{-1}. Thus norm(w)=e and X0 h=-(U^T w)_tail. The separated entry formula shows

w_k=(-1)^k A_k Q(p^k)

for a polynomial Q of degree at most m-1.

Interpolate Q on the m geometric nodes x_j=p^{ceil(ell)+j}, 0<=j<m. At any x in [0,x_{m-1}], the absolute Lagrange basis weight is at most

product_{r != j} x_r/abs(x_j-x_r)
<= (p;p)_infty^{-2} p^{(m-1-j)(m-j)/2}.

Indeed for r<j the factor is 1/(1-p^{j-r}), and for r>j it is p^{r-j}/(1-p^{r-j}). The sum of these bounds is uniformly finite. Node values satisfy abs(Q(x_j))<=C_q e A_*^{-1} q^{(ceil(ell)+m-1)/2} by norm(w)=e. Consequently, writing n0=ceil(ell)+m-1,

abs(w_k)<=C_q q^{-(k-n0)/2} e  (k>=n0).

For j>=n0, sum U_kj w_k over k>=j, using the second inverse-entry bound. The geometric sum yields abs((X0 h)_j)<=C_q q^{-(j-n0)/2}e, proving the claimed localization.

### Unshifted operator

The positive-degree block (indices >=1) is the normalized Hankel of S_{n+1}/S_1, i.e. the same baseline with parameter qt. Its head has m-1 indices. The zeroth-coordinate coefficient h_0 satisfies abs(h_0)<=e/sqrt(1-alpha), since the atom at 0 sees only that constant and its mass is bounded below. Remove this coordinate from the minimizing extension v. The resulting vector has baseline form norm at most e+abs(h_0)<=C_q e by the triangle inequality. Hence the minimizing extension for its positive-degree head alone has form norm <=C_q e. Apply the once-shifted localization to that block (index shifted by one, L replaced by L-1). The contribution to X0 h from h_0 alone is bounded by C_q abs(h_0) q^{-(j-m)/2}, using the explicit baseline tail inverse and Gaussian cross column as in the earlier lower theorem. Adding these two contributions proves the same relative localization (if m=1 only the constant contribution is needed).

## 3. Finite-block first-order perturbation in the baseline energy

For polynomials f of degree <N, let a_i be their coefficients and v_i=a_i sqrt(M^0_{s+2i}), using the once-shifted rescaling by K/z if s=1. The baseline form is norm(f)_0^2=v^T R_s^0 v. We prove that, provided delta q^{O_q(N)} is sufficiently small, the leading N-by-N block E_N of E=R_s-R_s^0 satisfies

abs(v^T E_N v) <= C_q [delta q^{ell^2/4+C_q(N+ell+1)}
                       +delta^2 q^{ell^2/2+C_q(N+ell+1)}] norm(f)_0^2.

The constants are independent of K, rho, L in our range. This gains a factor q^{ell^2/4} at linear order relative to the crude absolute comparison.

### Shifted lattice norm estimates

For the lattice law nu_t and polynomial degree <=N, multiplication by x has controlled norm on finite-degree spaces. In the monic orthogonal polynomials P_k of the earlier lower theorem, the subleading coefficient is

c_{k,k-1}=-(1+t q^k)[k]_q,

directly from the explicit triangular inverse. The diagonal of the compressed x multiplication operator in the orthonormal basis is c_{k,k-1}-c_{k+1,k}; this follows by comparing leading and subleading coefficients in x P_k and P_{k+1}. Its trace through degree N telescopes to (1+t q^{N+1})[N+1]_q. Since the operator is positive (x>=1), its norm is at most this trace, <=q^{O_q(N+1)} for bounded t. Iterating on the increasing finite-degree spaces gives, for any fixed integer r>=0,

E_{nu_t}[X^r f(X)^2]<=q^{O_{q,r}(N+1)} E_{nu_t}[f(X)^2].

For the lattice shift, w_{j-1}/w_j=(1-p^j)/(t p^{j-1})<=q^{L+j}. Since any fixed power of 1+j is bounded by C_q q^j, the last estimate gives

E_{nu_t}[(1+J)^r f(qX)^2] <= q^{O_{q,r}(N+ell+1)} E_{nu_t}[f(X)^2].

The same holds for nu_{t/q} with L replaced by L+1. In the unshifted baseline, multiplying the latter by alpha bounds the right-hand side by the full mu norm. The Euler derivative D=x partial_x satisfies

norm(Df(qX))_{positive part} <= N q^N sqrt(N+1) norm(v)
   <= q^{ell^2/4+O_q(N+1)} norm(f)_0,

by the triangle inequality on monomials, and the baseline normalized gap. For mu the positive part is weighted by alpha; the derivative has no constant term, and its monomial squared norms are exactly the baseline diagonals. For nu_t it is the full law.

### Linear raw-moment perturbation

Let E_t=t partial_t act on baseline moments with polynomial coefficients frozen. At delta=0 the derivative of s_n is q^{n+1}(n-E_t) S_n, by the exact expansion in the upper theorem. Write T_s for this linear raw-moment perturbation matrix scaled by baseline diagonals, not yet including changes of diagonal normalization.

For s=1, its quadratic on f is

q E_{nu_t}[D(f^2)(qX)-(J-m_t) f(qX)^2], m_t=E_{nu_t}J.

For s=0 the n>=1 raw moment derivative is (K/z) q^n(n-1-E_t) S_{n-1} and the zeroth derivative is zero. Thus its quadratic is exactly

alpha E_{nu_{t/q}}[(D-1-(J-m_t))(f(qX)^2-f(0)^2)],

where D acts on the polynomial before evaluation and the other factors are multiplication. This follows by using X^{-1} nu_t=(1/(1+t)) nu_{t/q}. In either case m_t is bounded uniformly because t is bounded above. In the unshifted case abs(f(0))^2<=norm(f)_0^2/(1-alpha). Since D(f^2)=2f Df, Cauchy-Schwarz and the preceding norm estimates yield

abs(v^T T_s v)<=q^{ell^2/4+O_q(N+ell+1)} norm(f)_0^2.

### Diagonal normalization and quadratic remainder

For n<=2N+1 the ratio of perturbed to baseline moments has Taylor form 1+delta d_n+O(delta^2 q^{O_q(N+1)}), with d_0=0 and abs(d_n)<=q^{O_q(N+1)}. This follows directly by bounding the second-and-higher elementary symmetric products of the perturbations by (n delta q^{n+1})^2 exp(n delta q^{n+1}); all baseline factors are >=1. The baseline-diagonal-scaled raw derivative entries are also bounded by q^{O_q(N+1)}, because each baseline normalized entry is <=1. Expanding the actual diagonal normalization therefore gives on the finite block

E_N=delta[T_s-(J_d R_s^0+R_s^0 J_d)/2]+O_op(delta^2 q^{O_q(N+1)}),

where J_d is diagonal with entries d_{s+2i} and R_s^0 denotes its finite block here. The diagonal correction quadratic is bounded by norm(J_d) norm(v) norm(R_s^0 v), and norm(R_s^0 v)<=sqrt(norm(R_s^0)) norm(f)_0; also norm(v)<=C_q q^{ell^2/4} norm(f)_0. The remainder is bounded using norm(v)^2<=C_q q^{ell^2/2} norm(f)_0^2. These bounds prove the finite-block estimate.

## 4. Infinite Schur comparison with relative error

Take B large and L<=2 sqrt(B); then ell,m,N0=O_q(sqrt(B)+1). Let N=N0+ceil(C_* sqrt(B)), with a fixed sufficiently large C_* depending on q. All bounds q^{O_q(N+ell)} are q^{O_q(sqrt(B))}. We compare the exact Schur complements at an arbitrary minimizing baseline vector v of energy e.

For indices i,j>=N0 use relative indices r=i-N0,k=j-N0 and a diagonal weight W_r=q^{beta r}, with fixed 0<theta<beta<1/2. Relative localization gives norm(W v_high)<=C_q e. The normalized entry difference obeys

abs(E_ij)<=exp(-kappa(i-j)^2/2)
 min(1,C_q(1+max(i,j))delta q^{2 max(i,j)}).

This is the ratio bound from Section 4 of the earlier lower theorem. Applying the same weighted row/column estimates there, now shifted to N0 and with B replaced by B+L-2N0=B-O_q(sqrt(B)), gives

norm(W^{-1} E_high,high W^{-1}) <= q^{-theta B+O_q(sqrt(B))},
norm(E_high,high W^{-1}) <= q^{-theta B/2+O_q(sqrt(B))}.

For clarity the first bound uses min(1,x)<=x^theta, the second exponent theta/2; the leftover factors q^{-(beta-theta) max(r,k)} absorb the polynomial factors, and exp(-kappa(r-k)^2/2) absorbs q^{beta abs(r-k)}. Here all 'high' indices are >=N0. Thus the high-high quadratic is o(e^2) and the high-output norm from high input is o(e), including restrictions to any subblocks.

For low indices i<N0 and far indices j>=N, both actual and baseline entry envelopes are <=exp(-kappa(j-N0)^2/4): for i>=m use the tail envelope, otherwise the cross envelope. Therefore the far/low block has norm <=C_q sqrt(N0) exp(-kappa(N-N0)^2/4). Choose C_* so this norm times q^{ell^2/4} tends to zero uniformly for ell<=2 sqrt(B) (e.g. kappa C_*^2/4>log q+1). This proves the far/low cross quadratic and far output from low input are negligible relative to e^2 and e.

Finally every normalized entry difference on the first N indices has magnitude <=C_q (N+1) delta q^{2N+O(1)}, so the operator norm of this finite difference is <=q^{-B+O_q(sqrt(B))}. Its action on low input, whose norm is <=C_q q^{ell^2/4}e, is negligible whenever L<=2 sqrt(B)-C_q' for a sufficiently large constant C_q'. For high input the norm is <=C_q e by relative localization. The preceding far/low and high/high estimates cover all remaining input/output blocks. Consequently norm(E v)=o(e) uniformly in this region.

For the quadratic, truncate v to its first N indices, v^N. The discarded vector has norm <=C_q q^{-(N-N0)/2} e, and the baseline operator norm is O_q(m+1), so the baseline energy norm of v^N is <=(1+o(1))e. Section 3 applied to this finite polynomial gives

abs((v^N)^T E v^N) <= [q^{-B+ell^2/4+O_q(sqrt(B))}
                         +q^{-2B+ell^2/2+O_q(sqrt(B))}](1+o(1)) e^2.

Choosing C_q' large enough makes both terms o(e^2) whenever L<=2 sqrt(B)-C_q'. Indeed ell^2/4<=B-C_q' sqrt(B)+O_q(1) if ell is near its upper limit, and the bound is only smaller for smaller ell. Terms with a discarded index belong either to the far/low block or to high/high; these have already been shown negligible relative to e^2. Thus abs(v^T E v)=o(e^2) uniformly.

Let S be the exact Schur complement of the actual positive tail D. Completing the square at the baseline minimizing extension gives exactly

h^T S h=e^2+v^T E v-[(E v)_tail]^T D^{-1}[(E v)_tail].

Since D>=gamma_q I, the last term is o(e^2). Hence S>=(1-o(1)) S0>0 uniformly over head vectors. Both shifts are strictly positive in normalized coordinates; the full all-order Stieltjes criterion applies. This proves the lower half of the stated bounded-offset theorem, also covering all smaller z by the already-known initial interval. No finite-dimensional surrogate was substituted for the actual tail.

## 5. Bounded-offset upper witness

The earlier upper proof remains valid with k=floor(2 sqrt(B)+D), for sufficiently large fixed D=D_q, and every L>=2 sqrt(B)+D. In that proof the only use of c>2 is the estimate

T_0/delta^2 <= q^{2B-k^2/2+O_q(k)}.

Here k=O(sqrt(B)) and L>=k; the exponent equals -2D sqrt(B)+O_q(sqrt(B)), with the floor error also O(sqrt(B)). Taking D large enough makes it tend to minus infinity. The other root/tail estimates T_1=o(delta), T_2=o(1), the higher-order remainder delta^3 q^{O_q(k)}=o(delta^2), and the convergence of d_k to a nonzero constant are unchanged. In particular their O_q(k) constants are independent of D because the proof uses only L>=k and B comparable to k^2, with bounded k/sqrt(B). Hence the exact witness remains strictly negative throughout the claimed upper region.

This gives both bounded offsets and the exact coefficient 2. The earlier finite-union theorem ensures the endpoint is attained; positivity of the whole lower interval and negativity of the entire upper tail do not depend on connectedness.

## 6. Evidence and limits

The q-binomial inverse and exact shifted-factor identities were already checked exhaustively in the companion lower manuscript (2,592 and 1,728 exact identities, four all-order dyadic certificates). The new interpolation weights and first-order estimates are analytic. [Additional exact checker](../sims/check-large-rho-sharp-agent28.py) verifies the separated inverse and multiplication trace identities, and repeats the dyadic upper witness at the bounded offsets L=k=2 sqrt(B)+8,+10 for B=100,400,900; all six are strictly negative. At offset +6 the particular witness fails for B=100,400 but succeeds at B=900, consistent with the unoptimized bounded offset, not evidence for a finite-B exact threshold.

**Subsequent refinement (Agent 25):** [fixed-q rank-two frontier](fixed-q-rank-two-frontier-agent25.md) proves full connectedness for every fixed q>1 and sufficiently large rho, and exact logarithmic offset 5/2 with O_q(B^(-1/2)) remainder and explicit product equation. Its proof uses this bounded-offset theorem to localize the window and then controls the rank-two perturbation and strict infinite crossing. General connectedness for other parameters remains open; independent review pending. This is a sharp asymptotic companion theorem, not a resolution of the original coefficientwise problem and not a new original-problem count. Independent review and external priority remain pending.
