# Spectral criterion for positive normalized growth; positive-growth nonexistence

Agent 20, 1 December 2026. Companion to Hassler–Kirgizov Q4 and [independent review A](independent-review-a-agent20.md). New analytic results; independent review and external priority pending. The zero-spectral-radius case of arbitrary consecutive-pattern classes remains open.

## 1. Complete analytic existence criterion at positive radius

Let m>=2, k=m-1, and let S be any allowed subset of S_m. On H=L²([0,1]^k), define the bounded positive transfer operator
T f(x_1,...,x_k)=integral_0^1 chi_S(x_1,...,x_k,y) f(x_2,...,x_k,y)dy.
Write T_p for the same operator with just pattern p allowed (zero if p is forbidden). The normalized number of allowed n-permutations, with t=n-k, is a_t=<1,T^t1>. The normalized total occurrences of p is b_t(p)=sum_(j=0)^(t-1)<1,T^j T_p T^(t-1-j)1>. Popularity at size n equals b_t(p)/((t+k)a_t). These identities are the cube rank partition and linearity.

**Theorem.** Assume r=r(T)>0. Then all a_t>0, lim a_t^(1/t)=r, and there is a finite exact spectral criterion for the existence and value of each pattern popularity, even with reducible T, arbitrary peripheral phases and Jordan blocks. It is not asserted to be an effective algorithm for comparing arbitrary real spectral data.

T^k has an integral kernel bounded between 0 and 1, and is Hilbert–Schmidt. Both T^k and its adjoint map the L² unit ball to functions bounded pointwise by 1. Positivity therefore implies
||T^(t+2k)|| <= <1,T^t1> <= ||T^t||.
Gelfand's formula proves the normalized exponential growth rate and positivity of a_t. Since T is power-compact, its nonzero spectrum is discrete with finite algebraic multiplicities, with accumulation only at zero. Let E be the distinct peripheral eigenvalues alpha=r zeta (|zeta|=1), and h the maximum size minus one of their Jordan blocks. A longest generalized eigenvector gives ||T^t||>=c r^t t^h for large t; the spectral decomposition plus the spectral-radius bound on the complementary invariant subspace gives ||T^t||<=C r^t(t+1)^h. Thus the same two-sided bounds hold for a_t, by the displayed sandwich and a shift of 2k.

The finite-dimensional Jordan expansions give
a_t/(r^t t^h)=F(t)+O(1/t),  F(t)=sum_(zeta in E/r) A_zeta zeta^t,
where A_zeta is the coefficient of t^h in the polynomial for that eigenvalue (zero allowed). The error for h=0 can be exponentially small. In particular F(t) is real and uniformly bounded below by a positive constant for large t.

For b_t(p), form B_p=[[T,T_p],[0,T]] on H direct sum H. The upper-right block of B_p^t is the operator defining b_t. B_p^(2k) is compact because in every off-diagonal term T^j T_p T^(2k-1-j) at least one exponent is >=k. Its nonzero spectrum equals that of T: if alpha is not in the spectrum of T, invert the triangular block explicitly; if alpha is a nonzero eigenvalue of T, (v,0) is an eigenvector of B_p. Thus b_t has finite Jordan polynomial expansions at the same peripheral phases. Since 0<=b_t<=t a_t, every coefficient of degree >h+1 vanishes: if d>h+1 is the highest nonzero degree, its finite trigonometric sum must tend to zero; Cesàro averaging after multiplication by each inverse phase extracts its corresponding coefficient, a contradiction. Write
b_t(p)/(r^t t^(h+1))=G_p(t)+O(1/t), G_p(t)=sum_(zeta in E/r) C_(p,zeta) zeta^t.

**Criterion:** pop_p exists and equals L if and only if C_(p,zeta)=L A_zeta for every peripheral phase zeta. Sufficiency follows from the uniform positive denominator and the expansions. Necessity follows because existence implies G_p(t)-L F(t)->0, and multiplying by zeta^-t and taking Cesàro averages extracts each coefficient. If only one phase contributes to both leading expansions, limits always exist. For a finite-matrix occurrence-preserving walk representation, the phases are roots of unity and the criterion reduces to the known residue-class theorem, but here no such representation is needed.

This covers every allowed class with positive limiting (|Av_n|/n!)^(1/n), including vastly larger classes than bounded finite-walk examples. It does not settle r=0, nor claim that the real spectral coefficient equalities can be decided effectively for general pattern kernels.

## 2. A nonexistence example with positive normalized growth

Allowed five-letter patterns are **all** permutations whose four-bit descent word belongs to
W={0010,0100,1001,1101,1011,0110,0001},
where 0 denotes an ascent and 1 a descent. In particular p=12435 has word 0010 and is allowed. Unlike a disjoint-swap encoding, each descent word here usually has exponentially many factorial-normalized permutations and multiple realizations. We show that p has no limiting popularity, despite r>0.

The length-three state graph of W is a 3-cycle 001->010->100->001, its bitwise-complement cycle 110->101->011->110, and one source 000->001. There are exactly seven admissible sign words of every length L=n-1>=4: the three phases of the repeated ascent-ascent-descent word, the three complement phases, and one extra ascent followed by phase zero of ascent-ascent-descent.

Let U f(x)=integral_x^1 f(y)dy and D f(x)=integral_0^x f(y)dy on L²(0,1), so U*=D. Write K_0=U,K_1=U,K_2=D with indices mod 3 and Q_i=K_i K_(i+1) K_(i+2). These are compact integral operators strictly positive almost everywhere: kernels of U²D,UDU,DU² respectively are
integral_max(x,z)^1 (y-x)dy, integral_x^1 min(y,z)dy, integral_0^min(x,z)(z-y)dy.
Each has positive radius by a positive uniform bound on a compact interior square. Cyclic products have the same nonzero spectrum by the identity for AB and BA, hence common positive simple radius r0=lambda³ and spectral gap, by Jentzsch–Perron. Choose positive right/left phase functions phi_i,psi_i with
K_i phi_(i+1)=lambda phi_i, K_i* psi_i=lambda psi_(i+1).
They are constructed from phi_0,psi_0 by successively applying the appropriate adjacent factors, normalized by lambda; consistency is the Q_0 eigen-equation. Then N=<psi_i,phi_i> is independent of i. Let A_i=integral phi_i, B_i=integral psi_i, A'=integral U phi_0, all strictly positive.

For P_(i,L)=K_i...K_(i+L-1) (P_(i,0)=I), the spectral gap gives, uniformly in the three phases and residues,
P_(i,L)=lambda^L phi_i tensor psi_(i+L)/N+O(q^L)
in operator norm for some q<lambda, q>0. To see the coefficient exactly, separate floor(L/3) full cycles and a bounded tail, and use the cyclic left eigen-equations for the tail. Here f tensor g sends h to f<g,h>. The normalized sign-word count is <1,P_(i,L)1>. Therefore the total for the three original phases satisfies
C_L=lambda^L/N [sum_i A_i B_(i+L)+o(1)].
The three complement phases have exactly the same total C_L by x->1-x. The extra source word contributes
E_L=<1,U P_(0,L-1)1>=lambda^(L-1)/N [A' B_(L-1)+o(1)].
Consequently a normalized allowed-permutation count equals 2 C_L+E_L, and its nth root tends to lambda>0.

On residue L=s mod 3, E_L/C_L tends to
R_s=(A'/lambda) B_(s-1)/(sum_i A_i B_(i+s)).
The three B_i cannot be equal: psi_1=D psi_0/lambda, psi_2=D psi_1/lambda, psi_0=U psi_2/lambda. Thus psi_0 is strictly decreasing and psi_1 strictly increasing. If B_0=B_1=B_2, integration of the first relation implies lambda=mean_(psi_0)(1-x)>1/2, whereas the second implies lambda=mean_(psi_1)(1-x)<1/2, contradiction. If all R_s were equal, summing the three numerators/denominators would give B_(s-1)=sum_i [A_i/(sum A_i)] B_(i+s) for every s. At a maximum of B this positive weighted average forces all three B equal. Hence at least two R_s differ.

To obtain an individual pattern rather than just a sign-word statistic, let V_p denote the integral operator from the first to last coordinate of a five-letter window with its three intervening variables integrated over the rank chamber p. It has a bounded nonnegative kernel of positive total mass. Exactly one out of the three phases j has the required sign window 0010. At an interior starting position of this phase, replace the four consecutive sign operators with V_p. If both prefix and suffix lengths tend to infinity, the spectral expansion shows that the conditional probability of pattern p in that position tends to
c_p=lambda^-4 <psi_j,V_p phi_(j+4)>/N>0.
The two other phases have probability zero. The same formula holds for all three sign-word start phases and the extra-source word: its single U at the beginning only changes the positive left boundary factor, which cancels in the conditional probability. The gap gives a uniform error away from bounded initial/final positions. Averaging over positions gives eta_p=c_p/3>0 in each of the four original-side sign words, regardless of L mod 3. Complement words never contain p. Hence along L=s mod 3 the popularity tends to
eta_p (1+R_s)/(2+R_s).
The displayed fraction is strictly increasing in R_s, proving nonexistence for the explicit pattern 12435. The argument is exact and uses neither finite-size fits nor an unproved positivity of phase amplitudes.

**Scope:** Q4 nonexistence persists even when the allowed permutations have factorial times exponential growth and the pattern transfer operator has positive spectral radius. The obstruction is boundary weighting of periodic phases, not small finite class size. This is a separate companion strengthening, not an additional original question count.
