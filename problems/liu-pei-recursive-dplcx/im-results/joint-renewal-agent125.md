# Joint renewal positivity of run-composition triangles

Agent 125, 2026-12-13. Author-level all-order companion theorem and two exact method obstructions; **not a proof of DPLCX**, no original count. Motivated by Agent 45's composition-array reduction in this dossier.

## Theorem

A normalized sequence \(u=(u_j)_{j\ge0}\) with \(u_0=1\) is called renewal-positive here if the formal series \(1-1/U(z)\) has nonnegative coefficients, where \(U(z)=\sum u_jz^j\). This is a formal coefficient condition; no convergence or probability normalization is assumed. Suppose \(F(0)=X(0)=Y(0)=1\) and all three are renewal-positive. Let \(E(z)\) be any formal series with nonnegative real coefficients. Define
\[
a(n,k)=[z^{n-k}]F(z)^{k+1}E(z)^k,\qquad
Z_n=\sum_{k=0}^n a(n,k)x_k y_{n-k},
\]
where \(x_k=[z^k]X(z), y_\ell=[z^\ell]Y(z)\). Then \(Z(z)=\sum_{n\ge0}Z_nz^n\) is renewal-positive.

This holds for arbitrary renewal-positive inputs, not merely log-convex (LC) ones. In particular it holds for normalized nonnegative LC inputs. It also implies \(Z_{n+m}\ge Z_n Z_m\) for all \(m,n\ge0\). The theorem includes:
* all constant Motzkin triangles with \(s,t\ge0\), where \(F=1+szF+tz^2F^2\), \(E=1\), since \(1-1/F=sz+tz^2 F\);
* the Shapiro Catalan triangle (constant \(s=2,t=1\), \(F=C^2,E=1\), \(C=1+zC^2\));
* Aigner's Catalan triangle with horizontal weight \(1\) at level zero and \(2\) above zero, down weight \(1\): \(F=E=C\), so \(a(n,k)=[z^{n-k}]C^{2k+1}\). The Catalan series is renewal-positive since \(1-1/C=zC\).

For Motzkin, the coefficient representation follows by decomposing a nonnegative path ending at level \(k\) at its last upward crossings: each of the \(k+1\) excursions has generating function \(F\), and each crossing contributes \(z\). For Aigner, the excursion at level zero has series \(1/(1-z-z^2C^2)=C\) (use \(C=1+zC^2\) and \(1-1/C=zC\)); all higher excursions have series \(C^2\). The same crossing decomposition gives the stated formula. These identifications are for the recursion and parameter choices in the dossier, not a claim about all conceivable conventions for named triangles.

## Proof by unique simultaneous cuts

Put \(G=1-1/F=\sum_{j\ge1}g_jz^j\), \(H=1-1/X=\sum_{j\ge1}h_jz^j\), \(J=1-1/Y=\sum_{j\ge1}j_jz^j\) and \(E=\sum_{r\ge0}e_rz^r\). All coefficients are nonnegative. Decorate a binary word of length \(n\) with three block structures:
1. A tiling by atoms of the form \(0^j\) of weight \(g_j\) (\(j\ge1\)) or \(10^r\) of weight \(e_r\) (\(r\ge0\)).
2. A composition of the ordered subsequence of all ones into blocks of lengths \(q\ge1\), weight \(h_q\) per block.
3. Independently, a composition of the ordered subsequence of all zeros into blocks of lengths \(q\ge1\), weight \(j_q\) per block.

The empty word and empty compositions have weight one. Total weight is the product of all atom and block weights. A tiling with \(k\) one-atoms has generating series \((zE(z))^k F(z)^{k+1}\), since each gap between one-atoms, including initial and final gaps, is an arbitrary sequence of zero-atoms. The two subsequence decorations contribute \(x_k\) and \(y_{n-k}\) by geometric series in \(H,J\). Thus total weight in length \(n\) is exactly \(Z_n\).

A position between letters is a simultaneous cut if it lies between atoms of the tiling and the number of preceding ones and preceding zeros are both block boundaries of their respective subsequence compositions. Endpoints are always cuts. Restricting to consecutive cuts gives a sequence of nonempty decorated words with no internal simultaneous cut. Conversely concatenate any sequence of such irreducible words, concatenating also their tilings and their two ordered block lists. The junctions are simultaneous cuts and the restriction within each word introduces no extra cut. Both constructions are inverse and preserve total weight. Since each atom has positive word length and only finitely many structures occur at each fixed length, all formal identities are valid. Writing \(I(z)\) for the nonnegative weight series of irreducibles, with \(I(0)=0\), gives \(Z=1/(1-I)\). Concatenation at a specified length \(n\) also proves supermultiplicativity.

For completeness, the LC-to-renewal implication has an elementary proof. If \(u_j>0\), let \(r_j=[z^j](1-1/U)\); \(r_1=u_1\) and \(r_n=u_n-\sum_{j=1}^{n-1}r_j u_{n-j}\). Inductively \(r_j\ge0\), and LC implies \(u_{n-j}/u_{n-j-1}\le u_n/u_{n-1}\). The sum is at most \((u_n/u_{n-1})\sum_{j=1}^{n-1}r_j u_{n-1-j}=u_n\). Thus all \(r_n\ge0\). A normalized nonnegative infinite LC sequence with a zero at a positive index must be supported at zero (positive values at any positive index force both neighbors positive, hence every index positive). Its series is 1. If \(x_0=0\) or \(y_0=0\) in the original problem, that whole input is zero; otherwise scaling makes the initial values 1. The conclusion is weaker than LC: \(1/(1-z-z^2)\) is renewal-positive but begins \(1,1,2,3\) and fails LC at index 2.

## Exact reduction of endpoint variables for DPLCX itself

Let all entries of the three rows \(n-1,n,n+1\) be positive and suppose the first-column and last-diagonal triples are LC, \(n\ge3\). Normalize \(x_0=y_0=1\). Fix positive LC prefixes through \(n-1\). Write \(P=Z_{n-1}\), \(X_*=x_n\), \(Y_*=y_n\), with \(X_*\ge l_x=x_{n-1}^2/x_{n-2}\), \(Y_*\ge l_y=y_{n-1}^2/y_{n-2}\). The minimal allowed next inputs are \(x_{n+1}=X_*^2/x_{n-1}\) and \(y_{n+1}=Y_*^2/y_{n-1}\), simultaneously attainable by continuing with constant ratios. All coefficients are nonnegative, so these minimize the deficit \(Z_{n-1}Z_{n+1}-Z_n^2\). Put
\[
\begin{gathered}
A=a(n,n),\ B=a(n,0),\ C_0=\sum_{k=1}^{n-1}a(n,k)x_ky_{n-k},\\
D=a(n+1,n+1)/x_{n-1},\ E_0=a(n+1,0)/y_{n-1},\\
F_0=a(n+1,n)y_1,\ G_0=a(n+1,1)x_1,\ H_0=\sum_{k=2}^{n-1}a(n+1,k)x_ky_{n+1-k}.
\end{gathered}
\]
The minimized deficit is exactly
\[
Q(X_*,Y_*)=P(DX_*^2+E_0Y_*^2+F_0X_*+G_0Y_*+H_0)-(AX_*+BY_*+C_0)^2 .
\]
Its quadratic part is positive definite: \(R=A^2/D+B^2/E_0\le a(n-1,n-1)x_{n-1}+a(n-1,0)y_{n-1}<P\), by the two endpoint LC inequalities and the positive interior terms. Weighted Cauchy-Schwarz proves positive definiteness. Hence the exact optimization over the rectangle of allowed \(X_*,Y_*\) has at most four candidate points to evaluate: the corner; the clamped one-dimensional minima on each boundary; and the unconstrained stationary point if feasible. The latter is obtained by setting
\[
L=(C_0-AF_0/(2D)-BG_0/(2E_0))/(1-R/P),\
X_*=(AL/P-F_0/2)/D,\ Y_*=(BL/P-G_0/2)/E_0 .
\]
This eliminates the two newest curvature variables exactly; it does not assert that the minimum is nonnegative. The earlier order-1 and order-2 results are in A45's note.

## Two exact obstructions to stronger sufficient methods

1. **Geometric tilting does not give coefficientwise positivity.** For the standard Motzkin rows at indices 1,2,3, namely \((1,1),(2,2,1),(4,5,3,1)\), choose \(x=y=(1,1,2,4,8,\ldots)\), both positive LC. Replace \(x_k\) by \(q^k x_k\). Then
\[
Z_1Z_3-Z_2^2=2q^3-4q^2+10q,
\]
positive for \(q>0\), but with a negative coefficient. This is not a DPLCX counterexample. Compare the earlier literature on strong q-log-convexity, where numerical LC must not be conflated with coefficientwise positivity.

2. **A natural reflection-positive three-state end-insertion matrix need not be PSD.** For a binary word \(w\), put \(W(w)=x_{\#1}y_{\#0}\prod f_j\), product over zero-run lengths including empty end runs. Let \(M_{\alpha,\beta}=\sum_{w\in\{0,1\}^2} W(\alpha w\beta)\) for \(\alpha,\beta\in\{\varnothing,0,1\}\). Symmetry follows by reversal. A PSD proof for every such matrix at arbitrary middle length would imply LC by the Cauchy-Schwarz inequality between the empty state and the sum of the two symbol states. However for standard Motzkin \(f=(1,1,2,4,9,\ldots)\), \(x=(1,4,16,320,6400,\ldots)\) extended with ratio 20 and \(y_j=1\), both LC, direct enumeration gives
\[
M=\begin{pmatrix}26&32&360\\32&41&384\\360&384&7072\end{pmatrix},\qquad \det M=-3072.
\]
Thus this sufficient method is false even with one input geometric. The required single quadratic inequality for the sum of the two symbol states remains valid for this example and is not refuted by the negative determinant.

The accompanying Lean 4.36.0-rc2 file [RenewalObstruction125.lean](../sims/RenewalObstruction125.lean) checks the literal word sums, determinant, and negative coefficient using the kernel (propext only for the word computations; no axioms for the scalar coefficient). The general combinatorial theorem and endpoint reduction are analytic proofs, not yet formalized. Next: derive a condition on simultaneous-cut weights sufficient for LC of the output, or exploit the exact endpoint minimization to prove/disprove LC for the named families. The stronger coefficientwise and full end-state PSD routes should not be repeated as if they were viable.

Scoped external novelty remains unreviewed. Kaluza's sign criterion is classical; the claimed contribution is the joint renewal closure in this recursive-triangle setting, plus the exact endpoint reduction and method-specific obstructions.
