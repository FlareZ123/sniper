# Three conjectures on dispersal-induced growth: seasonal path bound and exact monodromy cubics

Agent 50, 2026-11-30. Candidate mathematics, not independently verified. Source: M. Benaïm, C. Lobry, T. Sari, É. Strickler, *Dispersal-induced growth or decay in a time-periodic environment. The case of reducible migration matrices*, J. Math. Biol. 91 (2025), 26, DOI [10.1007/s00285-025-02258-1](https://doi.org/10.1007/s00285-025-02258-1), author manuscript [HAL-04523334v3](https://hal.inrae.fr/hal-04523334v3/document), §3.2, equations (38)–(41), Conjectures 1–3, pp. 26–30 of manuscript. The journal page confirms publication 2025-08-08, but its full text is subscription-restricted. The exact conjectures below were read in the HAL v3 text; screenshot retrieval failed. The earlier HAL v2 Proposition 18 already claims the nonstrict inequality of Conjecture 1, so that inequality is prior-claimed and not counted as new; the following is an independent short proof of the strict version. The v3 text nonetheless presents it as a conjecture. Conjectures 2–3 are distinct statements; no external solution was found in the initial scoped search (not a comprehensive priority certification).

## 1. Statement and answers

Write t=T/3>0, m>0, and a>=b. In the biological sink example the additional conditions are a>0>b and a+2b<0. We do not need them for the limit formulas. The Floquet growth rate of each model is Λ(m,T)=log ρ(P)/T, where P is the product of the three seasonal exponentials in chronological right-to-left order. The matrices are nonnegative, their diagonal entries positive, and the union of migration edges strongly connected; hence P is irreducible (each individual seasonal edge occurs as an entry of P by staying at its endpoints in the other seasons). Perron–Frobenius applies.

* **Conjecture 1 (system 38):** Λ(m,T)≤(a+b)/2 for all m,T>0. TRUE, strictly if a>b, and the bound is sharp as T→∞ at every fixed m>0. Prior-claimed nonstrict part, new proof and strictness.
* **Conjecture 2 (system 39):** lim_{m→∞}Λ(m,T)=b for every fixed T>0, and lim_{T→∞}Λ(m,T)=(a+b−m)/2 for every fixed m>0. First clause TRUE; second FALSE as printed whenever m>a−b. Exact replacement:
  lim_{T→∞}Λ(m,T)=max{b,(a+b−m)/2}.
* **Conjecture 3 (system 41):** lim_{m→∞}Λ(m,T)=b for fixed T>0 and lim_{T→∞}Λ(m,T)=b for m≥a−b. Both TRUE. In fact for all m>0 the second limit is max{b,a−m}.

## 2. System (38): path proof

In season i=1,2,3 the favorable patch i has isolated growth a, while the other two patches have growth b and exchange individuals symmetrically at rate m. Set x=e^{at}, y=e^{bt}, p=(1+e^{-2mt})/2, q=(1−e^{-2mt})/2. The seasonal propagator is x on the isolated patch and y times the two-by-two matrix with diagonal p and off-diagonal q on its complement. Write it as a column-stochastic migration matrix K_i times a diagonal growth factor D_i. The two commute because D_i is constant on the complement.

Expand a column sum of P^2 as a sum over six-step paths. Each path is weighted by its product of transition probabilities from K_1,K_2,K_3,K_1,K_2,K_3, times x^h y^{6−h}, where h counts the seasons for which the path enters the favorable patch. Favorable seasons cannot be consecutive: the path cannot change patch during a favorable season, and the next favorable patch is different, including across periods. Therefore h≤3. The transition-probability products sum to one over paths starting at each patch. Since x≥y, every column sum is at most x^3 y^3=e^{(a+b)T}. Thus ρ(P)^2=ρ(P^2)≤||P^2||_1≤e^{(a+b)T}. If a>b, the path that stays at its starting patch throughout all six seasons has positive transition probability (p>0) and h=2, giving strict inequality for every column.

For sharpness without using Proposition 25, consider the six-season path starting at patch 1, staying in season 1, moving 1→3 in season 2, staying in season 3, moving 3→2 in season 4, staying in season 5, and moving 2→1 in season 6. This is a closed path, visits three favorable seasons, and has coefficient q^3 x^3 y^3 in (P^2)_{11}. The spectral radius of a nonnegative matrix is at least any diagonal entry (e.g. use powers and the spectral-radius formula). Hence
\[
(a+b)/2+\frac{3\log q}{2T}\le\Lambda(m,T)<(a+b)/2
\]
when a>b. For fixed m>0, q→1/2 as T→∞, giving equality in the limit. If a=b, every seasonal propagator is e^{at} times a stochastic matrix and Λ=a exactly. In the sink regime, DIG occurs for some m,T precisely when a+b>0; for any fixed m>0 positive a+b gives growth for sufficiently large T.

## 3. Systems (39), (41): exact seasonal exponentials

The source uses the matrices (40)
\[
A_1=\begin{pmatrix}a-m&0&0\\m&b&0\\0&0&b\end{pmatrix},\quad
A_2=\begin{pmatrix}b&0&m\\0&b&0\\0&0&a-m\end{pmatrix},\quad
A_3=\begin{pmatrix}b&0&0\\0&a-m&0\\0&m&b\end{pmatrix}.
\]
They are applied in order (1,2,3) for (39) and (1,3,2) for (41).

Set A=a−m, X=e^{At}, Y=e^{bt}, and
\[
Z=m\int_0^t e^{As}e^{b(t-s)}\,ds
=\begin{cases}
m(X-Y)/(A-b),&A\ne b,\\
mtY,&A=b.
\end{cases}
\]
All X,Y,Z are positive. Solving a two-coordinate triangular linear system yields
\[
E_1=e^{tA_1}=\begin{pmatrix}X&0&0\\Z&Y&0\\0&0&Y\end{pmatrix},\ 
E_2=\begin{pmatrix}Y&0&Z\\0&Y&0\\0&0&X\end{pmatrix},\ 
E_3=\begin{pmatrix}Y&0&0\\0&X&0\\0&Z&Y\end{pmatrix}.
\]
Multiplication gives P=E_3 E_2 E_1 and Q=E_2 E_3 E_1:
\[
P=\begin{pmatrix}XY^2&0&Y^2Z\\XYZ&XY^2&0\\YZ^2&Y^2Z&XY^2\end{pmatrix},
\quad
Q=\begin{pmatrix}XY^2+Z^3&YZ^2&Y^2Z\\XYZ&XY^2&0\\XZ^2&XYZ&XY^2\end{pmatrix}.
\]
Let D=XY². Expanding their determinants yields exact characteristic polynomials
\[
\det(\lambda I-P)=(\lambda-D)^3-Y^3Z^3\lambda,
\qquad
\det(\lambda I-Q)=(\lambda-D)^3-Z^3\lambda^2.
\]
These formulas hold even at A=b, without division by zero. By irreducibility and positive Perron vector each Perron root is greater than D. For k=1,2, the function (r−D)^3/r^k is strictly increasing for r>D since its logarithmic derivative is 3/(r−D)−k/r>0, ranges from 0 to infinity, and hence has exactly one solution for each positive right-hand constant.

## 4. Limits

At fixed t>0, m→∞ gives X→0, Z→Y since m/(m+b−a)→1. Consequently every E_i converges to Y times a column-stochastic matrix (the source column is moved to its destination, and the other columns stay put). Both products converge to Y³ times a stochastic matrix, whose spectral radius is Y³. By continuity of the spectral radius, Λ→log(Y³)/(3t)=b. This proves both infinite-migration clauses.

At fixed m>0, t→∞:
\[
\lim t^{-1}\log X=A,\quad \lim t^{-1}\log Y=b,\quad \lim t^{-1}\log Z=\max(A,b)=H.
\]
For A=b the factor mt is subexponential; for A≠b the explicit difference of exponentials establishes the claim.

For either characteristic equation write r=ρ and C=YZ for P or C=Z for Q. Let k=1 or 2 respectively. The equation is r−D=C r^{k/3}. It implies r≥D and r≥C^{3/(3−k)}; conversely if r≥2D then r/2≤C r^{k/3} and r≤(2C)^{3/(3−k)}. Hence r is bounded below by the maximum of D and C^{3/(3−k)}, and above by a fixed constant times that same maximum. Taking log/t gives
\[
\lim_{T\to\infty}\Lambda_P=
\frac13\max(A+2b,\tfrac32(b+H)),
\qquad
\lim_{T\to\infty}\Lambda_Q=
\frac13\max(A+2b,3H).
\]
When A≥b, A+2b≤(3/2)(A+b) and ≤3A; when A≤b, A+2b≤3b. Thus the limits reduce to max{b,(A+b)/2} and max{b,A}, respectively.

An explicit counterexample to the literal second clause of Conjecture 2 satisfies even the biological assumptions: a=1, b=−3/5, m=2. The printed expression is −4/5, whereas the actual limit is −3/5. In fact the universal mass comparison x_total'≥b x_total already rules out the printed expression for every m>a−b. The corrected formula proves the intended small-m regime as well.

## 5. Exact finite-parameter growth test

For the sink regime D=e^{(a+2b−m)t}<1. The monotonicity of the characteristic equations gives, with equality corresponding exactly to zero growth,
\[
\Lambda_P>0\iff D+YZ>1,\qquad
\Lambda_Q>0\iff D+Z>1.
\]
This replaces numerical sign classification by two scalar elementary inequalities for all m,T>0, including the resonance A=b.

For system (39), write B=−b>0 and assume 0<a<2B. If A≤B (equivalently m≥a−B), put c=B−A≥0. Then
\[
F=D+YZ=e^{-(B+c)t}+(a-B+c)\int_0^t e^{-cs}e^{-2B(t-s)}ds.
\]
At fixed c this increases with a; replacing a by 2B gives a strict upper bound for t>0. For that upper-bound function G,
\[
G'+2BG=e^{-ct}[(B+c)+(B-c)e^{-Bt}],\qquad G(0)=1.
\]
The right-hand side is at most 2B: if c≤B both terms have nonnegative coefficients and each exponential ≤1; if c>B its derivative is
e^{-ct}[-c(B+c)+(c²−B²)e^{-Bt}]<0, and its initial value is 2B. Integrating the differential inequality gives G≤1. Thus F<1 for every t>0 and Λ_P<0 when m≥a+b, even if a+b≤0.

If 0<m<a−B then B<A<2B. Write c_0=m/(A+B)>0. Now
F=e^{(A−2B)t}+c_0(e^{(A−B)t}−e^{-2Bt}).
Its derivative divided by e^{(A−2B)t} is
(A−2B)+c_0(A−B)e^{Bt}+2Bc_0 e^{-At}.
This is strictly convex, equals a−2B<0 at t=0, and tends to infinity. Its nonpositive sublevel set on t≥0 is a bounded interval containing 0 in its interior relative to [0,∞); strict convexity gives exactly one positive zero. Hence F decreases initially and then increases to infinity. Since F(0)=1 there is exactly one positive root t_c of F=1; Λ_P>0 precisely for T>3t_c. This proves the qualitative Figure 11 threshold claim for the full sink regime, not just the numerical example. The exact DIG criterion is a+b>0, with migration interval 0<m<a+b.

For system (41), when m<a (0<A<a<2B), the same argument applies to
F_Q=e^{(A−2B)t}+c_0(e^{At}−e^{-Bt});
the derivative divided by e^{(A−2B)t} equals (A−2B)+c_0 A e^{2Bt}+Bc_0 e^{(B−A)t}, strictly convex, initially negative and ultimately positive. Hence there is exactly one positive threshold. When m=a, F_Q=y²+(a/B)(1−y) with y=e^{-Bt}; positive growth occurs iff a>B and y<a/B−1. For m>a the finite scalar test remains exact; the global shape of the intermediate-m growth window is not claimed here.

## 6. Evidence and limits of claim

All proofs are analytic; only the elementary 3×3 product/determinant identities were independently corroborated by SymPy. The proof does not depend on numerical simulation or large-T matrix exponentiation. The manuscript answers the exact statements in HAL v3, not an inaccessible variant of the final journal text. Need two independent identity reviews, including the repeated-eigenvalue case, sign thresholds, and source version reconciliation. Earlier v2 already claims C1 and is not a new problem count. A scoped search 2026-11-30 on exact article title, conjecture numbers, unidirectional migration, and the authors' subsequent arXiv:2411.07821 did not locate solutions to C2/C3; full latest follow-up text could not be retrieved. No verified count change.
