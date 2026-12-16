# Prescribed-multiple strict sum covers by near-scalar cyclic lattices

Agent 9, 2026-12-01. New candidate partial theorem, independent review and external priority pending. The theorem preserves the finite-seed coefficient on **every sufficiently large multiple of the seed modulus**, including noncoprime extension factors, with a power-saving error. It does not settle the numerical optimum or every prescribed modulus with the same seed.

## Theorem

Fix integers h>=2 and w>=1 and a list of m>=h tags b_j in Z/wZ such that each residue is the sum of h distinct-index tags (or of h distinct-index signed tags). Set alpha=1 or 2 respectively. There exists eta>0 depending on h such that, for every sufficiently large integer n, Z/(wn)Z admits an exact h-term cover by at most

    alpha*m*n^(1/h) + O(n^((1-eta)/h))

elements. In the unsigned case, distinct seed tags give distinct actual summands. In the signed case, distinct seed tags up to sign with no self-inverse tags give distinct actual signed summands. The signed connection set can always be made symmetric and disjoint from zero and the involution; the unsigned graph set can avoid zero. The constants may depend arbitrarily on the fixed seed. There is NO gcd(n,w) restriction.

Consequently, for the appropriate exact h-sum covering size s_h, liminf over N tending to infinity through multiples of w of N/s_h(N)^h is at least w/(alpha*m)^h. Given degrees d=O(N^(1/h)) at least the displayed budget, generators can be padded to exact d (even d for odd-order undirected graphs); their diameter is exactly h for large N. In particular the 12-tag seed modulo 53 gives a strict two-cover coefficient >=53/144 on every large multiple of 53, and the 12-tag seed modulo 56 gives >=7/18 on every large multiple of 56.

## 1. Near-integer factorization, with a power saving

**Lemma.** Fix k>=2, a positive real lambda, an integer modulus Q>=1 and residues r,s modulo Q. For every sufficiently large positive integer N with N=r*s mod Q, put q=(N/lambda)^(1/k). There are positive integers a,b with a=r mod Q and b=s mod Q and, for some gamma<1 and tau>0 depending on k,

    a = lambda*q + O(q^gamma),
    b = q^(k-1) + O(q^(k-2+gamma)),
    N-a*b = O(q^(1-tau)).

The constants may depend on lambda,Q. The last difference is a multiple of Q. The exponents can be chosen uniformly over the finitely many residues.

Proof. Choose 1/k < gamma < 2/(k+1). Let a_0=r mod Q be within O(Q) of lambda*q, M=floor(q^gamma), and examine

    f(t) = (N/(a_0+Qt)-s)/Q,  1<=t<=M.

Expansion of the geometric series gives a polynomial P(t) of degree k plus a uniform error O(q^(-2+(k+1)gamma)). Its leading coefficient is beta=(-1)^k N Q^(k-1)/a_0^(k+1), of absolute size asymptotic to a positive constant times q^(-1).

Here is an elementary quantitative equidistribution argument. Choose zeta strictly between (1-gamma)/(k-1) and min(gamma,1/(k-1)); this interval is nonempty because k*gamma>1. Set H=floor(q^zeta), A=gamma+(k-1)zeta-1>0, B=1-(k-1)zeta>0 and E=2-(k+1)gamma>0. Choose 0<kappa<min(B,E)/2. For all integer frequencies 1<=ell<=q^kappa, apply k-1 rounds of the elementary finite-difference inequality to e(ell P(t)), e(u)=exp(2*pi*i*u). With sums normalized by M, this bounds the 2^(k-1) power of the absolute mean by a constant depending on k times

    1/H + (1/H^(k-1)) sum_{1<=d_i<=H} |(1/M) sum_{t=1}^{M-sum d_i}
                                    e(ell Delta_{d_1} ... Delta_{d_{k-1}} P(t))|.

For clarity, the one-round inequality follows by extending a unit-bounded sequence by zero, averaging H translates of its sum, applying Cauchy-Schwarz, and expanding the square; it gives O(1/H+(1/H)sum_{d=1}^H |M^(-1) sum u_{t+d} conjugate(u_t)|). Iteration uses Cauchy-Schwarz on the shift averages, with lengths between M-(k-1)H and M, so the constants remain uniform. The final phase is linear, of slope ell*k!*beta*prod d_i. Choose rho>0 smaller than zeta/2 and A/(2(k-1)). The proportion of shift vectors with some d_i<q^(zeta-rho) is O(q^(-rho)). For all remaining shifts the slope has absolute value between c*q^(-1+(k-1)(zeta-rho)) and C*q^(-1+kappa+(k-1)zeta)=o(1); hence its distance from the nearest integer is its absolute value for large q. The geometric-series bound for the final normalized sum is O(q^(-A+(k-1)rho)). All these estimates give a power saving uniformly in ell. Replacing P by f adds O(q^(kappa-E)), still a power saving. Thus for some beta_0>0,

    |M^(-1) sum_{t=1}^M e(ell f(t))| = O(q^(-beta_0)), 1<=ell<=q^kappa.

To find a near-integer value, take L=floor(q^l) for 0<l<min(kappa,beta_0)/2. The Fejer kernel K_L(u)=L^(-1)|sum_{j=0}^{L-1} e(ju)|^2 has mean 1 and Fourier coefficients of absolute value <=1 supported on |ell|<L. Its sample average is 1+O(L q^(-beta_0))=1+o(1). If every f(t) had distance >=q^(-l/4) from the integers, the bound K_L(u)<=1/(4 L ||u||^2) would give average O(q^(-l/2))=o(1), contradiction. Therefore some t has |f(t)-z|<q^(-l/4) for integer z. Put a=a_0+Qt and b=s+Qz. Then |N/a-b|<=Q*q^(-l/4), which gives the asserted error with tau=l/4. The estimates for a,b follow by expansion at lambda*q. QED.

## 2. A prescribed determinant and common direction congruence

Choose m distinct positive integers t_j with |t_i-t_j| dividing both t_i and t_j. Such sets exist by the elementary induction starting at {1}, replacing S by {lcm(S)} union {lcm(S)+s : s in S}; differences between old translated entries still divide both because each divides the lcm, and the new differences are the old entries. This known elementary construction is also recorded at https://math.stackexchange.com/questions/2099305/ (not a novelty claim).

Use reversed Vandermonde vectors v_j=(t_j^(h-1),...,t_j,1)^T. For any h distinct directions write M for the matrix of columns (allowing individual column signs). Its determinant is nonzero. Moreover M^(-1)e_h is integral: for unsigned columns its j-th entry is the Lagrange interpolation weight at 0, prod_{i!=j} (-t_i)/(t_j-t_i), each factor integral by the special difference property. Changing column signs preserves integrality. Let C be a positive common multiple of the absolute determinants over all patterns, and set Q=C^h.

For every large n construct a matrix B of determinant n, with diagonal entries a_1,...,a_h, subdiagonal entries C, first-row offdiagonal entries x_2,...,x_h and every other entry zero. Write N_k for the leading k-by-k determinant, N_h=n. For k=h,h-1,...,2, apply Section 1 with lambda=1, target N_k and congruences a_k=N_k mod Q, N_{k-1}=1 mod Q. Choose the integer pair from the lemma and put

    x_k=(-1)^(k-1)*(N_k-a_k*N_{k-1})/C^(k-1).

The numerator is divisible by Q, so x_k is integral and divisible by C. Expansion on the last column gives N_k=a_k*N_{k-1}+(-1)^(k-1)*C^(k-1)*x_k; start with a_1=N_1. This proves the claimed determinant exactly. All diagonal entries but possibly a_h are 1 mod C. Put q=n^(1/h). Successive roots N_k^(1/k) are q+O(q^(1-eta)) for some eta>0 by the factorization estimates, while x_k=O(q^(1-eta)) after decreasing eta if necessary. Thus

    B=q I+O(q^(1-eta)) entrywise,
    B=I+(a_h-1)e_h e_h^T mod C.

For each pattern M, V=M^(-1)BM is integral: conjugating the rank-one term gives integral (M^(-1)e_h)(e_h^T M), and conjugating any matrix divisible by C gives an integral matrix by the adjugate formula. Also V=qI+O(q^(1-eta)) uniformly over the fixed finite patterns.

The quotient G=Z^h/B Z^h has order n and is cyclic. Indeed the minor in rows 2,...,h and columns 1,...,h-1 is C^(h-1); the leading (h-1)-minor N_(h-1) is 1 mod C. Their gcd is 1, so the Smith normal form has only the last invariant factor nontrivial. Further, the map z -> Mz in G is onto for every M. Otherwise M Z^h+B Z^h would have index divisible by a prime p, with its reduction failing to span F_p^h. For p not dividing det M the M columns span. For p dividing det M, p divides C; the first h-1 columns of B reduce to e_1,...,e_(h-1), while every M column has last coordinate +/-1. Again they span, a contradiction.

## 3. Uniform coefficient boxes and the non-split extension

Choose any isomorphism phi:G->Z/nZ. For target r in Z/nZ and pattern M, surjectivity gives an integer z with phi(Mz)=r. Since MV=BM, the columns of V vanish under phi(M dot). Reduce z to

    z'=z-V floor(V^(-1)z)=V theta, 0<=theta_i<1.

Then z' is integral, has the same image, and all its coordinates lie between -R and q+R for R=O(q^(1-eta)) independent of the target and pattern. Use this same integer interval J for all directions.

In Z/(wn)Z, take the unsigned segments

    A_j={b_j+w*(c_j+phi(t v_j)) mod wn : t in J},

with b_j any fixed integer representatives and c_j arbitrary in Z/nZ. Include their negatives for signed covers. Each has <=q+O(q^(1-eta)) entries. For a target y, pick a signed/unsigned seed pattern with S=sum eps_j b_j = y mod w. Set r=(y-S)/w - sum eps_j c_j mod n, well-defined since we chose integer representatives. The corresponding signed/unsigned M and Section 2 yield one coefficient per direction with phi(Mz')=r. The resulting sum is exactly y mod wn. This uses the kernel w Z/(wn)Z isomorphic to Z/nZ, not a split direct product. Thus no coprimality assumption is needed.

Distinct tag residues (up to sign when signed) ensure distinct selected elements by their residues modulo w. For graph applications, choose c_j so that the segment avoids zero and, if present, the involution: at most twice |J| shifts are forbidden per segment, less than n since h>=2. Negatives avoid them too. For unsigned directed sets one can add unused elements, reserving an unmatched inverse pair if a nonsymmetric set is required; for symmetric undirected sets pad by inverse pairs, using the involution for an odd requested degree in even order. These give exact degree d when the budget fits and d=O(q), and diameter is exactly h because a graph of diameter <=h-1 with such degree has at most binom(d+h-1,h-1)=O(q^(h-1)) vertices, below wn=Theta(q^h).

## 4. Scope and reproduction

Unlike the favorable CRT product progression in Agent 5's [earlier lift](vandermonde-lift-agent5.md), this theorem has spacing w between successive permitted orders and power-saving error; it includes factors n sharing any primes with w. It does not extend the same finite seed coefficient to prime moduli not divisible by w. For h growing, combining this with the already proved random seed construction gives the full factorial-fraction lower bound on every multiple of the chosen seed modulus w_h, without increasing the order by one. The separate all-moduli carry-repair theorem retains its stronger unconditional scope.

Diagnostic: [check_uniform_multiple_lift_agent9.py](../sims/check_uniform_multiple_lift_agent9.py), Python with SymPy, tests exact determinants, Smith-minor criterion, integral conjugations, surjectivity and 330 target reductions in dimensions 2,3,4, plus all residues of 10 small strict two-cover lifts (some n noncoprime to w=3). This is not a computational substitute for the analytic power-saving lemma; constants can be extremely large, as the dimension-4 diagnostics illustrate. Scoped literature search: BEL 2017, Jia-Shen 2017, and Lewis's small fixed-degree lattice constructions did not reveal this prescribed-multiple theorem; external priority and independent review remain open. No original count increment.
