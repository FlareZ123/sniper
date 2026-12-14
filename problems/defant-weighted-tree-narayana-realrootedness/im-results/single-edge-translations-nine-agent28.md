# All weights with endpoint translations at most nine

Agent28, 2026-12-14. Author proof, independent review and external priority assessment pending.

**Theorem.** A weighted single edge with positive endpoint translations A,B<=9 has a real-rooted Narayana sum for every positive integer edge weight m. In particular it is log-concave. This extends the earlier all-weight range A,B<=3, not the general tree result.

This is an exact finite symbolic certificate for infinitely many weights, together with a small finite boundary check. The certificate is replayable in [../sims/single-edge-symbolic-agent28.py](../sims/single-edge-symbolic-agent28.py) (Python 3 and SymPy). The polynomial arithmetic is exact, with no numerical root solver or tolerances.

## Infinite weight range

Use the notation of [simplex-eventual-agent28.md](simplex-eventual-agent28.md): a=A-1, b=B-1, D=a+b+m, s=max(a,b). By symmetry assume b=s. If s=0 the full composition formula applies. For s>=1 and D>=2s+2, the normalized signed sum has Gegenbauer band coefficients b_j(D), j=0,...,s. The formula is obtained from the full sum J_D^2 by subtracting excluded endpoint terms, namely
\[
\rho_{D,k} p_k^1(w)
\left(J_{D-k}^2-4\delta_{D-k}^2J_{D-k-2}^2\right),
\quad
0\le k<a\ \hbox{or}\ 0\le k<b,
\]
with
\[
\rho_{D,k}=\frac{(D+3)(D+4)}{4(2D+3)(D+1)}
\prod_{j=0}^{k-1}\frac{D-j+2}{D-j+1/2},
\qquad \delta_n^2=\frac{n(n-1)}{(2n+3)(2n+1)}.
\]
Use multiplication by w via w J_n^2=J_{n+1}^2/2+2 beta_n^2 J_{n-1}^2, beta_n^2=n(n+4)/((2n+5)(2n+3)), and collect the offsets 0,-2,...,-2s. All these coefficients are elements of Q(D), the field of rational functions in D.

Write D=2n+e, e in {0,1}; k=n-s>=1. On v=w^2, the parity-scaled monic polynomials K_i(v)=4^iP_i(v) have recurrence
\[
K_{i+1}=4(v-\alpha_i)K_i-16\gamma_iK_{i-1},
\quad\alpha_i=\beta_{2i+e}^2+\beta_{2i+e+1}^2,\quad
\gamma_i=\beta_{2i+e}^2\beta_{2i+e-1}^2.
\]
The two tail polynomials U,V are obtained by recurrence from (1,0) and (4(v-alpha_k),1), combining the length s-j pair with coefficient b_j(D). The normalized sum is U K_k-16 gamma_k V K_{k-1}, up to the common factor 2^e w^e. Notice that alpha_{k+i} and gamma_{k+i} depend only on D-2s+2i; the same symbolic certificate works for both parities.

Clear the rational-function denominators of U,V with their common least common multiple R(D). There are no poles for D>=2s+2: all denominators in the recurrence are products of positive linear factors in D there. Call the resulting polynomials P(v), Q(v). Form the s-by-s symmetric Bezout matrix B(D) whose (i,j) entry is the coefficient of x^i y^j in
\[
\frac{P(x)Q(y)-P(y)Q(x)}{x-y}.
\]
Multiplying both polynomials by R(D) multiplies the Bezout matrix by R(D)^2, which does not affect its positive definiteness.

For each of the 44 pairs 0<=a<=b=s<=8, the program constructs B(D) over Q[D] and computes its s leading principal minors by fraction-free Bareiss elimination. Each of these 240 nonzero polynomial minors, after the translation D=t+(2s+2), has nonnegative coefficients and strictly positive constant coefficient. This is checked coefficientwise with rational arithmetic, and proves strict positive definiteness for every real D>=2s+2, hence in particular every allowed integer in this range. The script asserts the degrees, exact polynomial divisions, signs, and case counts.

Here is why this certificate is sufficient. For a real polynomial pair P,Q of degrees s,s-1, positivity of the Bezout matrix forces P to have only real simple roots. If lambda were a nonreal root, its conjugate would also be a root; evaluation of the displayed bivariate polynomial at (lambda,conjugate(lambda)) would give zero, contrary to positive definiteness on (1,lambda,...,lambda^(s-1)). A repeated real root likewise gives zero on the diagonal, where the value is P'Q-PQ'. At every simple real root r of P, positivity gives P'(r)Q(r)>0; the signs alternate at consecutive roots, proving strict interlacing. The degrees and positive leading coefficients of the original tail pair follow from the positive leading coefficient of the signed Gegenbauer sum. Thus the Jacobi gluing lemma applies to U,V. Its roots are real; nonnegative gamma coefficients with positive constant force all parity roots into [0,1). The gamma substitution then yields negative gamma roots and all-real Narayana roots.

## Finite boundary

For each of the same 44 pairs, independently compute the gamma polynomial directly from the edge allocations k=0,...,m:
\[
G(y)=\sum_{k=0}^m Q_{a+k}(y)Q_{b+m-k}(y),\qquad
Q_h(y)=\sum_j C_j\binom h{2j}y^j.
\]
For D=a+b+m<=2s+1 and m>=1, there are exactly 164 cases. Exact primitive signed Sturm sequences (with positive gcd normalization) give a count on (-infinity,0) equal to the degree of the squarefree part in each case. The total degree across the cases is 860; none has repeated gamma roots. Constants are handled separately. Thus all roots are negative in the finite boundary as well. Together the symbolic certificates and boundary cover every positive weight.

## Replay

Run python single-edge-symbolic-agent28.py (requires SymPy). Expected final line: PASS 44 symbolic pairs, 240 positive shifted principal minors; 164 residual cases, total gamma degree 860, repeated degree 0. The coefficient positivity checks prove an infinite parameter range; the computation does not claim that all larger translations satisfy the same certificate. In particular this method need not certify the smallest D for large s even when the polynomial is real-rooted.
