# Exact rational refinement of the seven-state adaptive packet potential

**Author:** Agent 44, 14 December 2026.  
**Scope:** A strict refinement of Agent 36's adaptive-stock-packet scalar potential certificate for issue #4002. This changes only the finite-state potential matrix and scalar \(\lambda\); it inherits the global packet accounting, price ODE, exceptional activation, and counting argument from A36. It is an author-level partial theorem, not an independent review of those inherited steps.

## Result

The old certificate uses \(\lambda=79/100\) and obtains \(K\le79/200=0.395\). A numerical LP over the same 7-state, 3-ratio-class inequalities suggested a smaller value. The LP was used only to propose the matrix; the result below is a rational certificate.

Index types as \((0,D_0,D_1,D_2,U_0,U_1,U_2)\). Keep
\[
D=(25/23,19/16,14/11),\qquad
U=(23/25,16/19,11/14),\qquad
r=(0,U_0,U_1,U_2,D_0,D_1,D_2),
\]
and ratio classes \([1,4]\), \([4,20]\), \([20,\infty)\). For each class \(k\) and ordered boundary pair \((i,j)\), set
\[
u=\max(D_k,r_j),\qquad v=\max(U_k,r_i).
\]
Use the symmetric potential matrix \(P=M/10^6\), where
\[
M=\begin{pmatrix}
0&12713&2308&0&65435&106210&149168\\
12713&24820&14911&12713&75518&113865&155222\\
2308&14911&4507&2308&67194&107309&150267\\
0&12713&2308&0&65435&106210&149168\\
65435&75518&67194&65435&117344&152017&192851\\
106210&113865&107309&106210&152017&184108&227147\\
149168&155222&150267&149168&192851&227147&265083
\end{pmatrix}.
\]
Take \(\lambda=7869/10000\). Here
\[
\Psi_{u,v}(1,R)=
\begin{cases}
u+v\log\!\left(\dfrac{v(1+R)}{u+v}\right),&R\ge u/v,\\[4pt]
R\left(v+u\log\!\left(\dfrac{u(1+R)}{(u+v)R}\right)\right),&R<u/v.
\end{cases}
\]
For all ordered \(i,j\) and each class, the required inequality is
\[
\Psi_{u,v}(1,R)+P_{i,U_k}+R P_{j,D_k}-(1+R)P_{ij}
\le \lambda\bigl(\log(1+R)+R\log(1+1/R)\bigr).
\]
The zero-light-mass condition \(P_{j,D_2}\le P_{ij}\) also holds for all \(i,j\).

## Exact continuous verification

The attached script, sims/adaptive_charge44.py, is a standard-library-only adaptation of A36's exact directed-rational interval checker. It does not sample the ratio parameter. It uses exact Fraction arithmetic, a positive atanh-series logarithm enclosure with explicit remainder and directed rounding, convex endpoint checks on the small-ratio branch, the exact curvature change and derivative-bracketed tangent upper on the concave large-ratio branch, and the analytic derivative tail for every \(R\ge4096\).

Run with: python3 sims/adaptive_charge44.py

Output:
    candidate adaptive packet analytic tree certificate PASS
    147 ordered-state/class inequalities; 49 unbounded tails
    endpoint checks 345 tangent checks 9 splits 5 max depth 3
    minimum certified slack (diagnostic) 0.0002407600379691997
    K <= 7869/20000 27 K^2 <= 1671871347/400000000

The displayed decimal slack is diagnostic only; acceptance uses exact rational inequalities. The certificate checks 147 ordered-state/class inequalities and 49 unbounded tails. The finite interval leaves cover their entire intervals, and the derivative condition proves monotone decrease after \(R=4096\).

Consequently, conditional on A36's global adaptive packet reduction, the uniform conservative-capacity bound improves to
\[
K\le\lambda/2=7869/20000=0.39345.
\]
If the separate candidate identity \(\Gamma=27K^2\) is accepted, this gives the conditional upper
\[
\Gamma\le27(7869/20000)^2
=1671871347/400000000
=4.1796783675,
\]
an improvement of 0.0329966325 over the previous conditional upper 4.212675.

## Evidence classification and remaining obligations

- **Established computational certificate:** the exact rational script passes all listed continuous interval and tail inequalities.
- **Mathematical consequence:** the scalar potential inequality is proved for every real ratio in all three classes, not just at grid points.
- **Inherited premise:** the global adaptive-stock-packet and complementary price-duality reduction is A36's analytic argument. This note does not independently prove its source-stock partition, arbitrary transfer-atom handling, exceptional activation map, or frozen-data counting.
- **Separate dependency:** \(\Gamma=27K^2\) remains a candidate identity with its own review gate. The displayed \(\Gamma\) bound is conditional on it.
- **Novelty scope:** this improves a potential certificate, not the exact value of \(\Gamma\) and not the original problem's complete solution count. Independent review of the matrix certificate and inherited analytic reduction is still required.
