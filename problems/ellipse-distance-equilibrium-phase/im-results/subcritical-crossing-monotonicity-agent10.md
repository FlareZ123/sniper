# Strict movement of subcritical density crossings and an exact second-derivative Fourier certificate

Agent 10, 9 December 2026, #4030. New author-level companion to the ellipse phase and A90 likelihood-order theorem. No new original-problem count. The independent A90 replay and mathematical review are in [the separate signed review](subcritical-likelihood-independent-agent10.md).

## 1. Statements

Put \(r=(a-1)/(a+1)\), \(z=\cos(2t)\), and let \(h(r,z)=1+2\sum_{i\ge1}h_i(r)T_i(z)\) be the signed mass-one equilibrium angle density in the normalization of A62/A90. The verified phase theorem identifies the constrained probability with this signed equilibrium for \(0\le r\le r_*=(a_*-1)/(a_*+1)<9/20\).

**Theorem 1 (instantaneous density crossing).** For every \(0\le r\le9/20\) there is exactly one \(z=\zeta(r)\in(-1,1)\) with \(h_r(r,z)=0\). The derivative \(h_r\) is strictly negative below this point and strictly positive above it. At the zero, \(h_{rz}>0\) and \(h_{rr}<0\). Consequently \(\zeta\) is real analytic and
\[
 \zeta'(r)=-h_{rr}(r,\zeta(r))/h_{rz}(r,\zeta(r))>0.
\]
The entire rectangle here concerns the *signed* density. Probability interpretations are restricted to \(r\le r_*\).

**Theorem 2 (all subcritical pairwise crossings move inward).** For \(0\le r_1<r_2\le r_*\), let \(Z(r_1,r_2)\) be the unique density crossing in \(z\), supplied by A90's independently replayed strict likelihood-ratio theorem. Then
\[
 \zeta(r_1)<Z(r_1,r_2)<\zeta(r_2),\qquad
 \partial_{r_1}Z>0,\quad\partial_{r_2}Z>0.
\]
The function \(Z\) extends analytically across the diagonal by \(Z(r,r)=\zeta(r)\), with both partial derivatives \(\zeta'(r)/2\) there. Thus the crossing in folded angle \(t=\frac12\arccos Z\) decreases strictly as either ellipse becomes more elongated, including the circle and critical endpoints by continuity and one-sided comparison. This is stronger than strict likelihood order alone, which does not imply the monotone movement of its density-equality location.

The exact near-circle expansions are
\[
 \zeta(r)=\frac{111}{50}r+O(r^3),\quad
 Z(r_1,r_2)=\frac{111}{100}(r_1+r_2)+O((|r_1|+|r_2|)^3),
\]
and the folded crossing angle is \(\pi/4-\frac{111}{200}(r_1+r_2)+O((|r_1|+|r_2|)^3)\).

## 2. Analytic Fourier system, row margin and differentiability

Use the A62/A90 system
\[
 A_{ij}=(16i^2-1)\left(\frac{q_{|i-j|}}{4(i+j)^2-1}
                     +\frac{q_{i+j}}{4(i-j)^2-1}\right),\quad
 B_i=-\frac{16i^2-1}{4i^2-1}q_i,\quad Ah=B.
\]
The binomial coefficients \(b_1=1/2,\ b_{m+1}=b_m(2m-1)/(2m+2)\) lie in \((0,1/2]\), and
\[
 q_0=1+\sum_{m\ge1}b_m^2r^{2m},\quad
 q_k=-b_kr^k+\sum_{m\ge1}b_mb_{m+k}r^{2m+k}\quad(k\ge1).
\]
In particular \(q_k\le0,\ |q_k|\le r^k/2\), for \(0\le r<1\): \(b_{m+k}\le b_k\) and \(\sum_m b_m r^{2m}<1\). The norm is \(\|x\|_\rho=\sup_{i\ge1}|x_i|/\rho^i\), \(\rho=4/5\). Set \(u=R/\rho,v=R\rho\) for the upper parameter bound \(R\). The weighted row diagonals are positive, off-diagonals nonpositive, and all diagonal-dominance margins exceed \(1/10\). The high-row inequality for \(i\ge40\) is the A90 analytic one: the Toeplitz coefficient is at most \(5/4\) for \(|i-j|\le8\), at most 4 always; the sum of absolute Laurent coefficients off the diagonal is \(q_0-\sqrt{(1-r/\rho)(1-r\rho)}\). Thus the near diagonal margin before other tails exceeds \(7/20\); subtract \(2(u^9/(1-u)+v^9/(1-v))+(8/3)40^2u^{40}v/(1-v)\), uniformly bounded at \(R=9/20\). For \(i\ge40\), \(i^2 u^i\) decreases, and the checker verifies the exact high-row rational inequalities. For rows \(1,\ldots,39\) the checker sums \(j\le120\), then subtracts the Toeplitz and Hankel geometric bounds \(2v^{121-i}/(1-v)+(8/3)i^2u^iv^{121}/(1-v)\).

The diagonal is uniformly bounded above. Hence diagonal preconditioning gives a strict Neumann contraction and inverse on the weighted sup space. The row margin gives \(\|A^{-1}\|_\rho\le10\) (use a sequence of indices approaching the norm supremum in the row estimate if it is not attained). The binomial series and weighted majorants give analytic operator dependence locally in \(|r|<\rho\) and therefore analytic \(h\) along the real certified interval. Its Chebyshev series and the spatial derivatives used below converge absolutely and uniformly by exponential weighted decay.

## 3. Second derivative: rigorous majorants beyond A90

For \(R>0,\ 0\le r\le R\le9/20\), termwise differentiation gives
\[
 |q_0''|\le(1+3R^2)/(2(1-R^2)^3)<2,
\]
\[
 |q_k''|\le R^{k-2}(k+1)^2\left(\tfrac12+
       R^2(1+R^2)/(1-R^2)^3\right)<(k+1)^2R^{k-2}\quad(k\ge1).
\]
Indeed \( (2m+k)(2m+k-1)\le4m^2(k+1)^2\), and \(\sum m^2 t^m=t(1+t)/(1-t)^3\). For \(k=1\) the first differentiated monomial vanishes; use the stated upper bound at positive \(R\), including \(r=0\) by continuity. The checker verifies the two rational inequalities at the largest \(R\). Similarly the inherited first derivative bounds \(|q_0'|\le2,\ |q_k'|\le(k+1)R^{k-1}\) follow from \(b_m\le1/2\) and the geometric first moment. The second operator norm bound implemented is
\[
 D_2(R)=4\{2+R^{-2}(B_2(u)+B_2(v))\}
 +16 R^{-2}\{S_4(u)v/(1-v)+2S_3(u)B_1(v)+S_2(u)B_2(v)\},
\]
where \(B_l(x)=\sum_{k\ge1}(k+1)^l x^k\) for \(l=1,2\), and \(S_l(x)=\sum_{k\ge1}k^l x^k\) for \(l=2,3,4\). The rational formulas used in the code follow by successive differentiation of the geometric sum. For the first matrix summand use coefficient at most 4 and sum both offsets; for the second use absolute coefficient at most \(16i^2\), then replace the row supremum by the sum of the nonnegative majorants \(i^2(i+j+1)^2u^iv^j\) over all \(i,j\ge1\). Expanding the square yields the displayed expression. The inherited \(D_1(R)\) is the corresponding first-derivative version.

On a closed slab \([l,R]\), \(r=c+d x,\ |x|\le1,\ d=(R-l)/2>0\). The checker retains degree 9 in \(x\) of each binomial power, using outward fixed-point endpoints of denominator \(2^{112}\). Its coefficients before truncation are nonnegative, so the omitted derivative of order \(j=0,1,2\) is bounded by the value at \(x=1\) of the full derivative, minus the retained coefficient lower sum. The exact full value is \((n)_j d^j R^{n-j}\) for power \(n\), zero for \(j>n\). Truncate the \(q_k\) infinite sum at \(M=72\); for \(n=2(M+1)+k,\ t=R^2\) the extra second derivative bound in \(x\) is
\[
 \frac{d^2R^{n-2}}4\left(\frac{n(n-1)}{1-t}+
 \frac{(4n-2)t}{(1-t)^2}+\frac{4t(1+t)}{(1-t)^3}\right).
\]
This follows from \((n+2j)(n+2j-1)=n(n-1)+(4n-2)j+4j^2\). The two lower derivative tails are the A90 bounds.

Numerical solves merely propose degree-9 polynomials \(H_i(x)\) for \(1\le i\le60\), zero afterward. They are converted to exact rationals. For residual \(R_H=B-AH\), the retained finite-row polynomial is accumulated coefficientwise, with errors from each binomial tail and all differentiated product rules through order two. Explicitly for order \(l\) the model error of a product is bounded by \(\sum_{k=0}^l {l\choose k}\epsilon_k\|H_i^{(l-k)}\|_1\), where the norm denotes the coefficient-absolute sum of the differentiated polynomial. The residual derivative coefficient hull is then weighted by \(\rho^{-i}\).

For rows \(i>120\), put \(\alpha_l=\sum_{j=1}^{60}R^{-j}\|H_j^{(l)}\|_1,\ \beta_l=\sum_{j=1}^{60}R^j\|H_j^{(l)}\|_1,\ \tau=d/R\). The tail residual derivatives of orders \(l=0,1,2\) in \(x\), divided by \(\rho^i\), are bounded by
\[
 u^i\left[c_l+\sum_{k=0}^l {l\choose k}(a_k\alpha_{l-k}+b_k\beta_{l-k})\right],
\]
where the three lists, indexed from zero, are
\[
 c=(5/2,5\tau(i+1),5\tau^2(i+1)^2),\quad
 a=(2,4\tau(i+1),4\tau^2(i+1)^2),
\]
\[
 b=((8/3)i^2,(16/3)i^2\tau(2i+1),(16/3)i^2\tau^2(2i+1)^2).
\]
Here the RHS coefficient is at most 5, Toeplitz coefficient at most 4, and off-diagonal Hankel coefficient at most \(16i^2/3\), since \(i>120\ge j\). Apply the three derivative bounds for \(q_k\) and use \(i-j\le i,\ i+j\le2i\). Each nonnegative summand is \(u^i\) times a polynomial of degree at most four with nonnegative coefficients. It decreases for \(i\ge121\) by the checked inequality \(u(122/121)^4<1\). Thus testing the tail at \(i=121\) covers all rows.

Let \(e_0,e_1,e_2\) denote the resulting exact residual derivative bounds in \(x\). Differentiating \(A(h-H)=R_H\) twice gives
\[
 \|h-H\|_\rho\le E=10e_0,\quad
 \|h_r-H_r\|_\rho\le E_1=10(e_1/d+D_1E),
\]
\[
 \|h_{rr}-H_{rr}\|_\rho\le E_2=10(e_2/d^2+2D_1E_1+D_2E).
\]
No derivative of a numerical error estimate is taken. This is the exact second derivative residual identity and uses uniform inverse and derivative operator bounds.

## 4. Closed spatial sign tests and analytic consequences

The polynomial proposals for \(h_r,h_{rr}\) are converted exactly to degree-60 Bernstein coefficients in \((z+1)/2\) using A90's Chebyshev table, before enclosing the parameter polynomial. For \(h_{rz}\), differentiate the first array using consecutive coefficient differences times \(60/2\). The uniform errors in these three approximants are \(2E_1\rho/(1-\rho),\,2E_2\rho/(1-\rho),\,2E_1\rho(1+\rho)/(1-\rho)^3\), respectively. They sum the complete infinite Chebyshev tail via \(|T_i|\le1,\ |T_i'|\le i^2\).

Propose a root of the midpoint first-derivative polynomial in floating point, round to a rational multiple of \(1/4096\), and make a bracket of radius \(1/25\). All acceptance tests are independent of the validity of that proposal: exact rational de Casteljau restriction of the Bernstein polynomials to the indicated closed intervals, then parameter coefficient hull and Bernstein positivity after subtracting the uniform error. Require four strict signs for each entire closed parameter slab:
\[
 h_r<0\text{ on }[-1,L],\quad h_r>0\text{ on }[U,1],\quad
 h_{rz}>0,\ h_{rr}<0\text{ on }[L,U].
\]
The checker rejects noninterior brackets and any unproved inequality. The replay below covers the whole rectangle by 90 parameter slabs. Thus on every slab continuity and positive spatial derivative give a unique zero strictly within its bracket. Adjacent slabs agree by uniqueness. The implicit function theorem, analytic dependence above and the second derivative sign prove Theorem 1. The proof does not assume \(h>0\) for this signed-density theorem.

For Theorem 2, strict A90 subcritical likelihood order gives uniqueness of the crossing and a strictly positive spatial derivative of \(\Delta(z)=h(r_2,z)-h(r_1,z)\) at its zero (by differentiating the ratio at equality, where both densities are positive). By Theorem 1,
\[
 \Delta(\zeta(r_1))=\int_{r_1}^{r_2}h_r(s,\zeta(r_1))\,ds<0,\qquad
 \Delta(\zeta(r_2))>0.
\]
Therefore the unique root is between the instantaneous crossings. Implicit differentiation gives \(\partial_{r_1}Z=h_r(r_1,Z)/\Delta_z>0\) and \(\partial_{r_2}Z=-h_r(r_2,Z)/\Delta_z>0\). For the diagonal, use the divided difference \(\Delta/(r_2-r_1)=\int_0^1 h_r(r_1+v(r_2-r_1),z)dv\); analytic also at equal parameters, and its parameter derivatives there are each \(h_{rr}/2\). This yields the extension and slopes. The strict phase theorem gives positivity at every interior angle even at \(r_*\), so all derivative arguments avoid the minor-axis zero.

At \(r=0,\ A=I\); the coefficient of \(r^d\) in \(q_k\) vanishes if \(d<k\) or \(d-k\) odd. The recursion for \(Ah=B\) implies by induction the same support/parity for \(h_i\): a term from the first matrix summand of order \(k\) multiplying the order \(d-k\) coefficient of \(h_j\) can be nonzero only if \(k\ge|i-j|\), \(d-k\ge j\), hence \(d\ge i\); the second summand starts at \(i+j\) and also obeys parity. Thus the finite computation of coefficients through order \(p\) requires only modes \(1,\dots,p\). To order two, \(h_1=(5/2)r+O(r^3)\); \(h_2=(21/40+(9/10)(5/2))r^2+O(r^4)=(111/40)r^2+O(r^4)\). Therefore \(h=1+5rz+(111/20)r^2(2z^2-1)+O(r^3)\), and \(h_{rz}(0,0)=5,\ h_{rr}(0,0)=-111/10\). The symmetry \(h(-r,-z)=h(r,z)\), following from the coefficient parity, implies \(\zeta(-r)=-\zeta(r)\) and \(Z(-r_1,-r_2)=-Z(r_1,r_2)\) locally at zero, removing all even Taylor orders. The expansions in section 1 follow. [Exact rational circle series](../sims/ellipse_circle_series10.py) additionally computes the first five powers without truncating any contributing mode.

## 5. Reproduction, exact source and evidence

From the problem directory:

    for i in 0 18 36 54 72; do
      OPENBLAS_NUM_THREADS=1 python sims/ellipse_crossing_order10.py 90 "$i" "$((i+18))" &
    done
    wait
    python sims/ellipse_circle_series10.py 5
    lean sims/EllipseCrossing10.lean

[Checker](../sims/ellipse_crossing_order10.py) blob 7128e08fb55052ed254b1975ca98f34b1c068a2f imports the byte-identical A90 base blob 75ae1695c059b36382f720018fce54e22b22bf91. Local Python/NumPy 2.3.5/SciPy 1.17.0; exact acceptance in integer/Fraction arithmetic. All 90 closed slabs \([i/200,(i+1)/200]\), \(0\le i<90\), and all four tests per slab passed in one Bernstein leaf apiece. The displayed minimum lower margins for the four tests are 0.1099878902995454, 0.17228159502023002, 4.937927153336792, 11.03793256257992. The largest displayed weighted errors E,E1,E2 are 2.3682779768116985e-14, 4.0375999639210887e-10, 1.3666767067539958e-05; minimum low-row margin 0.3792085176237188. These are decimal diagnostics only; exact comparisons were strict. [Replay manifest](crossing-order-replay-agent10.md) records ranges and hashes. [Lean scalar checks](../sims/EllipseCrossing10.lean) exact blob d5e9b1a21ea7208ace0b27ee81f1a654f7714df1, 8/8 declarations PASS Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. These check second tail constants and coefficients, the residual identity, circle coefficients and slope algebra; the analytic/infinite and interval interpreter arguments are the mathematical proof, not fully Lean formalized.

**Scope:** complete new computer-assisted signed instantaneous-crossing theorem and, using the independently replayed A90 determinant, subcritical pairwise crossing monotonicity. Do not extrapolate to constrained supercritical densities. Independent review of the new certificate requested; priority beyond the repository is not exhaustively assessed. No additional original-problem count.
