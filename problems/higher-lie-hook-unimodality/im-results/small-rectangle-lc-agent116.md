# All single cycles and the complete 6-, 7-, 8-cycle rectangular cases

Agent116, 2026-12-15. Author-level partial solution to the original Conjectures 8.1 and 8.2, not a complete original count. [Dossier](../README.md); [symmetric-center theorem](symmetric-center-agent116.md); [exact certificate code](../sims/hook-cert-agent116.py).

**Results.** Every single-cycle hook-multiplicity sequence is log-concave except the cycle length 6. Every rectangle \((r^s)\) with \(r\le8\) is unimodal, and every such rectangle with \(r\) even other than 6 is log-concave. The exceptional six-cycle family is itself log-concave precisely for \(s\ge7\), with strict internal determinants thereafter. The eight-cycle family has strictly positive log-concavity determinants at all interior nonzero-support indices, for every \(s\ge1\). These are exact infinite-family results. Finite-difference tables below certify entire polynomial parameter regions, not empirical extrapolation.

## 1. Single-cycle log-concavity for every length other than six

For \(r>2\), let \(N=r-1\), \(b_j=\binom Nj\), and \(m_j=m_{j,(r)}\). Dividing the source root-of-unity product by \(1+t\) gives
\[
r m_j=\sum_{d\mid r}\mu(d)(-1)^{j+\lfloor j/d\rfloor}\binom{r/d-1}{\lfloor j/d\rfloor}=b_j+e_j\qquad (0\le j\le N).
\tag{1}
\]
Indeed the truncated alternating-binomial sum is \(\sum_{\ell=0}^h(-1)^\ell\binom R\ell=(-1)^h\binom{R-1}h\) for \(h<R\). The one-cycle hook multiplicity counts subsets of the residues \(1,\ldots,r-1\) whose sum is \(1\bmod r\). Thus \(m_0=m_N=0\) and \(m_1=m_{N-1}=1\) (the omitted singleton in the complement is nonzero for \(r>2\)).

For \(k=\min(j,N-j)\), absolute values of divisor contributions in (1) at \(j\) and \(N-j\) agree. For \(d\ge2\), their absolute binomial coefficient is at most \(\binom{\lfloor N/2\rfloor}{\lfloor k/2\rfloor}\): increase the upper argument to \(\lfloor N/2\rfloor\), then the lower argument to \(\lfloor k/2\rfloor\le\lfloor\lfloor N/2\rfloor/2\rfloor\). Choose \(L=N\) if N is odd and \(L=N+1\) otherwise. Then \(L\) is odd, \(\lfloor N/2\rfloor=(L-1)/2\), and \(\binom Lk/\binom Nk\le2\). Write
\[
R_L(k)=\frac{\binom{(L-1)/2}{\lfloor k/2\rfloor}}{\binom Lk}.
\]
On each parity this ratio is nonincreasing while \(k\) and \(k+2\) lie at most \(\lfloor L/2\rfloor\): for even k the successive ratio is \((k+1)/(L-k)\), for odd k it is \((k+2)/(L-k-1)\). Also \(R_L(2)=1/L\) and \(R_L(3)=R_L(4)=3/(L(L-2))\). There are at most \(2\sqrt r\) divisors. Hence
\[
|e_j|/b_j\le
\begin{cases}
4\sqrt r/(r-1),&k=2,\\
12\sqrt r/((r-1)(r-3)),&k\ge3.
\end{cases}
\]
For \(r\ge1600\), these are bounded respectively by \(1/9\) and \(1/(2r)\). At \(k=1\) the exact relative error is \(1/(r-1)\). In particular all \(m_j\) on \(1\le j\le N-1\) are positive.

The binomial log-concavity ratio is
\[
\rho_j=\frac{b_{j-1}b_{j+1}}{b_j^2}=1-\frac r{(j+1)(r-j)}.
\]
If \(k\ge4\), then \(\rho_j\le1-3/r\) (use \((j+1)(r-j)\le(r+1)^2/4\) and \(r\ge7\)). With \(\delta=1/(2r)\), the lower estimate \((1-\delta)^2\) for \((rm_j/b_j)^2\) exceeds the upper estimate \((1-3/r)(1+\delta)^2\) for the adjacent product: their difference is at least \(3/r-4\delta>0\). At \(k=3\) the ratio is at most \(3/4\); the neighboring errors are at most \(1/9\) and \(1/100\), so \((99/100)^2>(3/4)(10/9)(101/100)\). At \(k=2\), the ratio is at most \(2/3\), and the two neighboring errors are at most \(1/100\), so \((8/9)^2>(2/3)(101/100)^2\). At \(k=1\) one adjacent multiplicity is zero. This proves strict internal log-concavity for all \(r\ge1600\).

For \(1\le r<1600\), evaluate (1) with integer arithmetic. The linked standalone code checks 1,276,003 determinants, proves the support assertion for \(r>2\), and finds exactly one negative determinant: \(r=6,j=3\), from the row \(M_{(6)}=t+2t^2+t^3+t^4\). Thus the claim holds without any restriction on cycle-length parity. The finite computation is an exhaustive proof of the remaining bounded cases, not a general numerical inference.

## 2. Exact coefficient extraction for small rectangles

Use the notation of the symmetric-center note. Let \(P_{r,s}(t)=t^{-(2s-1)}M_{(r^s)}(t)\) for \(r=6,7,8\) and \(s\ge1\). The subset-residue count gives the following exact arrays \(a_{r,0},\ldots,a_{r,r}\):
\[
\begin{array}{c|l}
6&0,1,3,3,2,1,0\\
7&0,1,3,5,5,3,1,0\\
8&0,1,4,7,8,7,4,1,0.
\end{array}
\]
Set \(u=zt^2\), \(N_r=\prod_{k\text{ odd}}(1+ut^{k-2})^{a_{r,k}}\), \(D_r=\prod_{k\text{ even}}(1-ut^{k-2})^{a_{r,k}}\). Then
\[
\sum_{s\ge1}u^sP_{r,s}(t)=\frac{L_r(u,t)}{D_r(u,t)},\qquad L_r=\frac{t(N_r-D_r)}{1+t}. \tag{2}
\]
The right numerator is an ordinary polynomial: the only negative power in N is \(t^{-1}\), removed by the first t, and \(N_r(u,-1)=D_r(u,-1)\) since the total odd/even counts agree. The verifier obtains its sparse integer coefficient list \((a,b,c_{a,b})\) by ordinary multiplication and exact division, checking zero remainder for each u-degree.

For \(r=6\), the denominator is \((1-u)^3(1-ut^2)^2\). For \(r=7,8\) it is \((1-u)^A(1-ut^2)^B(1-ut^4)^C\), with \((A,B,C)=(3,5,1),(4,8,4)\), respectively. Define \(G_r(s,i)=[u^s t^{2i}]D_r^{-1}\), taking it as zero outside its support. Then
\[
G_6(s,i)=\binom{s-i+2}{2}(i+1)\quad(0\le i\le s),
\]
\[
G_r(s,i)=\sum_{\ell=\max(0,i-s)}^{\lfloor i/2\rfloor}
\binom{s-i+\ell+A-1}{A-1}
\binom{i-2\ell+B-1}{B-1}
\binom{\ell+C-1}{C-1}\quad(r=7,8). \tag{3}
\]
An empty range means zero. Formula (3) chooses the occupation counts \(\ell,i-2\ell,s-i+\ell\) of the three even modes. Consequently the normalized hook coefficient and its local determinant are exactly
\[
p_r(s,k)=\sum_{a,b:\ k-b\text{ even}}c_{a,b}\,G_r(s-a,(k-b)/2),\qquad
\Delta_r(s,k)=p_r(s,k)^2-p_r(s,k-1)p_r(s,k+1).
\tag{4}
\]

The lowest occupied degree of the exterior polynomial is \(2s-1\), since the degree-one odd mode has capacity one and degree two is the lowest even mode; the coefficient there is positive. Its top degree is \(4s+1,6s,6s+1\) for r=6,7,8 respectively (fill the highest even mode, using the single higher odd mode if present). Dividing by \(1+t\) reduces top degree by one and preserves the lowest degree. Thus the normalized supports have extreme indices \(0,2s+1;\ 0,4s;\ 0,4s+1\), respectively. No claim of absence of internal zeros is needed from this argument alone.

## 3. Exact six-cycle classification

The numerator in (2) for r=6 is
\[
u(1+2t+t^2+t^3)+2u^2(t^4-t^3)
+u^3(t+2t^2+4t^3+3t^5)
+u^4(t^6-t^5+t^4-t^3)+u^5t^5.
\]
Write \(k=2i+\epsilon\), \(s=i+j\), \(\epsilon=0,1\). For \(i,j\ge3\), (4) gives
\[
p_6(s,2i)=4ij^2+4ij+3i-2j^2-3j-2,\qquad
p_6(s,2i+1)=4ij^2+2i-j.
\]
The two determinants (all neighboring terms valid in this region) simplify to
\[
\begin{split}
\Delta_0={}&8i^2j^2+8i^2j-3i^2-8ij^2-10ij+2i+4j^4+8j^3+8j^2+5j+4,\\
\Delta_1={}&8i^2j^2-5i^2-2ij+4j^4+4.
\end{split}
\]
After \(i=x+3,j=y+3\), all monomial coefficients are nonnegative and constants are \(1168,913\). Thus both are positive for \(x,y\ge0\). At the boundary, for \(s\ge7\), either \(i<3,j=s-i\) or \(j<3,i=s-j\). Fix the small parameter and set \(x=s-7\ge0\). The table gives determinant coefficients in ascending powers of x (each follows directly from (4)); excluded positions are the two support endpoints.

| Parity | Fixed parameter | Coefficients in x |
|---|---|---|
| even | i=1 | 60, 93, 139/4, 5, 1/4 |
| even | i=2 | 4181, 2857, 744, 88, 4 |
| even | j=0 | 116, 37, 3 |
| even | j=1 | 401, 140, 13 |
| even | j=2 | 1049, 400, 45 |
| odd | i=0 | 2241, 1279, 277, 27, 1 |
| odd | i=1 | 1700, 2043/2, 234, 49/2, 1 |
| odd | i=2 | 3264, 2316, 632, 80, 4 |
| odd | j=1 | 104, 34, 3 |
| odd | j=2 | 723, 266, 27 |

All positive. The linked verifier independently proves the same regions with exact Newton coefficients (126 checks), avoiding reliance on this displayed symbolic expansion. At s=1 through 6, the only negative determinant is at normalized k=2, with adjacent triples respectively
\[
(2,1,1),(6,5,5),(13,14,16),(23,28,35),(36,47,62),(52,71,97).
\]
The finite rows themselves are unimodal and positive on their supports, checked exactly. For s>=7, strict determinants imply all interior coefficients are positive (nonnegativity is already representation-theoretic, and a zero coefficient would have nonpositive determinant). Hence all larger rows are unimodal as well. This proves the claimed exact classification of the exception r=6.

## 4. Infinite certificates for r=7 and r=8

We certify positivity of \(p_r(s,k)\) and strict log-concavity \(\Delta_r(s,k)>0\) for every \(s\ge1,\ 0\le k\le2s+1\) (determinants only for \(k\ge1\)). The domain is exactly \(k=4h+\eta,\ s=2h+\lfloor\eta/2\rfloor+j\), where \(0\le\eta<4,\ h,j\ge0,\ s\ge1\). It includes the necessary central position and one neighbor.

### 4.1. Polynomial degree and domain proof

For any fixed numerator term \((a,b)\) in (4) and any neighbor shift \(\delta\in\{-1,0,1\}\) with \(\eta+\delta-b\) even, put \(e=\lfloor\eta/2\rfloor,\ c=(\eta+\delta-b)/2\). Its denominator parameters are \(i'=2h+c,\ s'=2h+e+j-a\). In (3) the lower bound is \(\max(0,c-e-j+a)\), and the upper bound is \(h+\lfloor c/2\rfloor\).

Take \(H=10,J=15\). For every active numerator term, the verifier checks the two finite shift inequalities
\[
J\ge a+c-e,\qquad H+\lfloor c/2\rfloor\ge\max(0,c-e+a). \tag{5}
\]
They ensure a stable, nonempty summation range for all \(h\ge H,j\ge0\). When also \(j\ge J\), the lower bound is zero; when \(j<J\) is fixed it is a fixed integer. For \(h<H\) fixed, \(j\ge J\), any negative i' term vanishes identically; all other terms have a fixed valid summation range. These are precisely three unbounded regions plus the finite corner \(h<H,j<J\).

The summand in (3) is a polynomial in \(h,j,\ell\) of total degree at most \(A+B+C-3\) (each binomial with fixed lower argument is a polynomial in its upper argument). Summing over the interval with lower constant and upper affine in h increases the total degree by at most one, by the usual power-sum identity. Thus \(p_r(s,k+\delta)\) has total degree at most \(A+B+C-2\) in each of the unbounded regions, with h or j fixed where appropriate. The determinant has degree at most \(D=2(A+B+C-2)\), i.e. 14 for r=7 and 28 for r=8. This conservative degree bound also works for the coefficient itself. The test treats every residue \(\eta\) separately, so no fractional parity dependence remains.

### 4.2. Newton coefficient certificate

For a polynomial \(f(x,y)\) of total degree at most D, the identity
\[
f(x,y)=\sum_{a+b\le D}(\Delta_x^a\Delta_y^b f)(0,0)\binom xa\binom yb
\tag{6}
\]
holds; it follows by expanding in the binomial polynomial basis. Every basis value is nonnegative at nonnegative integer arguments, and the constant basis value is one. Thus nonnegative forward differences at the origin and positive \(f(0,0)\) prove strict positivity for the entire orthant. The one-variable version is identical. The finite tables use exact differences of (4), computed on triangular grids \(x+y\le D\) in the two-variable region, and on \(0\le x\le D\) in each boundary ray.

The complete certificate consists of:
* For each residue, shift \(h=H+x,j=J+y\) and check all differences in (6) for the coefficient and determinant.
* For each fixed \(0\le h<H\), shift \(j=J+y\) and check the one-variable differences.
* For each fixed \(0\le j<J\), shift \(h=H+x\) and check the one-variable differences.
* In the finite corner check positivity directly, excluding \(s=0\) and excluding \(k=0\) for determinants.

All exact checks pass: **5,127** Newton coefficients/direct inequalities for r=7 and **10,433** for r=8, with strictly positive constants in every table. The code recomputes the numerator from the independent subset-residue DP and checks the shift conditions (5); it also independently cross-checks the coefficient extraction against direct super-symmetric power DP for every s<=30. Since the polynomial degree and all-domain decomposition are proved above, these finite sign tables prove the unbounded assertions, not just the sampled rows.

For r=7, Theorem B of the symmetric-center note (single-cycle center 3) proves nonincrease in absolute degree from \(3s+s-1=4s-1\), hence in normalized degree from \(2s\). The certified positive log-concave prefix through \(2s+1\) is unimodal; the entire remaining tail is nonincreasing. This gives unimodality for every seven-cycle rectangle.

For r=8, Theorem A gives symmetry about absolute center \((8s-1)/2\), hence normalized center \(2s+1/2\). All internal determinants on the left through \(2s\) have been proved strictly positive; reflection gives every remaining one. The support has no zeros inside, by the same strictness argument as for r=6. This proves the full r=8 case of Conjecture 8.2.

## 5. Mixed-partition consequence and limitations

For r=1,2,3 the source gives monomials (fixed points give 1); for r=4 direct extraction gives \(M_{(4^s)}=s t^{2s-1}(1+t)\). For r=5 the symmetric-center note has the exact unimodal formula. Together with the above, all r<=8 rectangles are unimodal. Log-concavity is established for r=1,2,3,4,8 at all multiplicities, r=6 at s>=7, and all single cycles except r=6. The symmetric-center theorem gives all 4|r rectangles unimodal.

Finite nonnegative log-concave sequences with interval support are strongly unimodal under convolution: convolution of two such sequences is log-concave, and convolution of one with a unimodal sequence is unimodal. One standard proof uses the order-two total positivity of the Toeplitz convolution kernel, equivalent to log-concavity with no internal zeros; it cannot increase sign changes of a sequence with one sign change. Apply to the first differences of the unimodal input. This also follows directly by comparing the nonincreasing consecutive ratios on the support. Thus using the source factorization across distinct lengths, Conjecture 8.1 holds for every partition whose rectangle factors are all in the proven log-concave families, except possibly **one** factor in any proven unimodal family. The factor \((1+t)^{\ell-1}\) is log-concave and does not obstruct the argument. This includes arbitrary multiplicities of 1,2,3,4,8, all other lengths occurring once except possibly one of the known unimodal rectangles, and arbitrary six-cycle multiplicity (with s<7 counting as the possible exception).

These results leave the full original questions unresolved for larger odd and asymmetric even rectangles and for general mixtures; the proof of eight-cycle log-concavity does not generalize automatically to other lengths. Finite-difference degree bounds offer a concrete approach for the next lengths, and the single-cycle binomial estimate may be extendable to fixed s as r grows. Independent review and external priority not cleared.
