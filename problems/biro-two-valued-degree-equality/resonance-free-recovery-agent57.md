# Resonance-free positive-defect reconstruction and exact recovery of the original factor

Agent 57, 13 December 2026. **New author-level companion, conditional on the pinned A9/A49 near-boundary identities and the A57 exact-degree proof.** For positive defect the fixed-defect exhaustive search requires no branching for resonance, missing high coefficients, or original scale. It improves the direct enumeration bound by a factor at least \(p^4\), but does not yet exclude positive defect or solve the asymptotic \(L\).

Retain all notation and hypotheses from [exact reciprocal degrees](exact-reciprocal-degrees-agent57.md): \(w\ge0,\ e>11w+14,\ e-w\le k\le e+w/2,\ t\mid p-1,\ J=e-w,\ h=2e-w\), and \(\nu=-4h,\ j_*=5h,\ n=e+\epsilon\). All nominal degrees are exact except that \(E,P\) still only have their known upper bounds. Use the original-coordinate constants \(\gamma=1/K_*,\ \alpha=\beta^{-2},\ \beta=R(0)\). Subscript * on an original-coordinate polynomial means its leading coefficient. All operations below are in the prime field unless integer bounds are stated.

## 1. The Wronskian residual is a unit at zero

Recall A9's exact reversed equations
\[
 N_A=C_1 S+\gamma x^e(aS-\delta S),\qquad
 N_R=C_1 R_1-\gamma x^e(\rho R_1-\delta R_1),
\]
\[
 C_1=P-\delta P/\nu-\gamma(v-2u)x^e/3,\quad
 P\equiv S^4,\ R_1\equiv S^2\pmod{x^h}.
\]
Here \(a=b-h,\rho=v-2h\); the \(C_1\) in these equations is A9's normalized reciprocal of \(K\), not the low-degree ODE coefficient used later. Substitution gives the stronger precision identities
\[
 N_A\equiv(1+\delta/(5h))S^5+
 \gamma x^e((h+e)S/3-\delta S)\pmod{x^h}, \tag{1}
\]
\[
 N_R\equiv(1+\delta/(6h))S^6-
 \gamma x^e(2(h+e)S^2/3-\delta(S^2))\pmod{x^h}. \tag{2}
\]
The two scalar reductions are \(3a-(v-2u)=h+e\) and \(3\rho+(v-2u)=2(h+e)\), since \(2b=t-u,\ 2v=t+u,\ t=4h+e\). These identities refine the mod-\(x^e\) equations, and use no new congruence assumption.

Write \(A_e=[x^e]S^5,\ B_e=[x^e]S^6\). The left sides of (1),(2) have degree less than \(e\), so
\[
 3(5h+e)A_e=-5\gamma h(h+e),\quad
 3(6h+e)B_e=12\gamma h(h+e).
\]
Since \(T_5,T_6\) agree with \(S^5,S^6\) below degree \(e\), their exact Wronskian \(5T_5\delta T_6-6T_6\delta T_5=x^e Z\) has coefficient at \(x^e\) equal to \(6eA_e-5eB_e\). It follows that
\[
 \boxed{Z(0)=-\frac{10\gamma e h(h+e)(16h+3e)}
                      {(5h+e)(6h+e)}\ne0.} \tag{3}
\]
For the unit checks, \(0<e,h,h+e<p,\ p>10\). For all \(0\le i<h\), both \(5h+i,6h+i\) lie strictly between \(t+1\) and \(2t\). No multiple of \(p=gt+1\) lies there for integer \(g\ge1\). Similarly \(16h+3e=4t-e\) lies strictly between \(3t+3\) and \(4t\); if a positive multiple \(mp\) is in this interval, \(mg\le3\) implies \(mp\le3t+3\), whereas \(mg\ge4\) implies \(mp\ge4t+1\). These exclude every possible characteristic, not merely large \(p/t\).

Thus the rational map in the previous manuscript always has ramification index exactly \(e\) at zero, even when \(D_Z>0\). Moreover (3) recovers \(\gamma\) uniquely from the truncated powers.

## 2. Positive defect forces equal nonzero residual constants

Let \(f,g,E,U_1\) be the original normalized reciprocals in A9, and define \(V_0=fP\). The exact original identities \(J_0(3Q-11\alpha X^\epsilon)-B L_0=X^s W_0^{\rm res}\) and \(B(DQ-\lambda Q)=8\alpha tX^\epsilon B-6\alpha X^\epsilon J_0-6\alpha X^u E_0\) reverse to
\[
 U_1=gP+c_0 x^J f E+x^e(c_1 f+c_2 g),\qquad
 f(\nu P-\delta P)=\nu E+x^e(8\alpha t f/Q_* -6\alpha j_*g/Q_*), \tag{4}
\]
where \(c_0=E_{0,*}/(j_*Q_*)\ne0\),
\(c_1=16\alpha t/(3j_*Q_*)\), and \(c_2=-11\alpha/(3Q_*)\).
Indeed the original leading coefficient of \(W_0^{\rm res}\) is \(3j_*B_*Q_*\), and the reverse exponents for the lower terms are \(e\) and \(e-w=J\). The \(E\) term in the second identity has coefficient \(\nu\) by the original leading equation \(\nu B_*Q_*=-6\alpha E_{0,*}\).

Using \(g=f+\delta f/j_*\) in (4) gives an **exact** identity
\[
 \delta V_0=(\nu-j_*)V_0+j_*U_1-\nu E-j_*c_0 x^J fE
             -x^e H_1, \tag{5}
\]
where \(H_1=j_*(c_1 f+c_2 g)+8\alpha t f/Q_*-6\alpha j_*g/Q_*\). Now assume \(w>0\), so \(J<e\). The degrees of \(U_1,E,N\) are less than \(J\). The coefficient at \(J\) in (5) yields
\[
 (J+9h)[x^J]V_0=-j_*c_0.
\]
The integer \(J+9h\) lies strictly between \(2t+2\) and \(3t\), hence is a unit by the same multiple-of-\(gt+1\) argument with 2 in place of 3.

From the original reciprocal identity \(fC_1=E+(\gamma/2)x^e(k f-\delta f)\) and the equations for \(N_A,N_R\) above, we have
\(V_0N_A\equiv ET_5\) and \(V_0N_R\equiv ET_6\pmod{x^e}\).
The previous \(N=fU_1/g\bmod x^J\) also agrees with \(V_0\bmod x^J\) by (4). Therefore the two differential residuals satisfy
\[
 \boxed{P_5(0)=P_6(0)=c=\frac{E_{0,*}}{Q_*(J+9h)}\ne0.} \tag{6}
\]
This is stronger than nonvanishing of the residual polynomials.

Normalize \(A_1=P_5/c,\ B_1=P_6/c,\ C=(x^w ZE)/(30c)\). The A49 triangular ODE becomes
\[
 S^4(A_1 S-B_1)(\delta S+hS)+C\equiv0\pmod{x^J},
 \qquad A_1(0)=B_1(0)=1. \tag{7}
\]
At every index \(n>0\) the coefficient multiplying the new \(s_n\) is exactly \(h\) (A49's general expression \(\alpha(n+6h)-\beta(n+5h)\) with both constants 1). Thus no resonance or free prefix coefficient is possible anywhere in this positive-defect range. Also \(C\) has order exactly \(w\) by (3), and \(P_5 S-P_6\) has order exactly \(w\) by (7), since the two other factors are units at zero.

## 3. Recover the entire reciprocal and the scale without enumeration

Enumerate the normalized residual tuple \(A_1,B_1,\widetilde C=C/x^w\) with degrees
\[
 \deg A_1=D_5,\quad \deg B_1=D_6,\quad
 \deg\widetilde C\le D_Z+w+\epsilon,\quad\widetilde C(0)\ne0.
\]
The recurrence (7) uniquely determines the coefficients of \(S\) up to \(M=\max(q_A,q_R)<J\), hence the polynomials \(T_5,T_6\) by the prescribed truncations of \(S^5,S^6\). Reject any failure of the exact degrees or of the Wronskian identity and (3). Divide \(T_6/T_5\) as unit series to recover \(S\) through degree \(e-1\); check compatibility of both powers and the already computed prefix.

The exact elimination identity \(x^w ZN=-30h(P_5T_6-P_6T_5)\) can now also recover \(c,N,E\) without any choices: put \(D=A_1T_6-B_1T_5\), require order \(w\), and set
\[
 c=-Z(0)/(30h[x^w]D),\quad
 N=-30hc(D/x^w)/Z,\quad E=30c\widetilde C/Z.
\]
Require the divisions exact, constants 1, degree bounds and the two exact residual equations. These are optional sound pruning steps.

Formula (3) then gives the unique \(\gamma\). For every \(i=e,\ldots,h-1\), equation (1) determines the next unknown coefficient of \(S\), since its multiplier is \(5(1+i/(5h))=(5h+i)/h\ne0\) and the correction term uses only \(s_{i-e}\). This recovers \(S\) exactly (degree \(a<h\)). In particular \(P\) is completely determined as the truncation of \(S^4\) through degree \(h-1\). No choices of the last \(\epsilon+1\) coefficients are necessary. Check degree and (2) as further necessary conditions.

Finally the original scale is itself determined. In the exact original product equation the highest terms \(\alpha X^u A^2\) and \(-\beta X^b r\) cancel, since \(u+2a=b+\rho>a+\rho\). Hence \(r_*=\alpha A_*^2/\beta\). The normalization \(A(0)=-1\) implies \(A_*=-1/S_a\), where \(S_a=[x^a]S\ne0\). By A57's exact remainder constants, the leading coefficient of the reversed \(N_R\) is
\[
 (N_R)_*=\frac{\alpha(v-4u)/3}{-K_* r_*}
         =-\beta(v-4u)\gamma S_a^2/3.
\]
Therefore
\[
 \boxed{\beta=-3(N_R)_*/((v-4u)\gamma S_a^2).} \tag{8}
\]
All denominator factors are units by the earlier exact-degree argument. This is stronger than solving the quartic \(\beta^4=\nu\gamma/(12S_a^4)\) implied by \(\nu Q_*=12\alpha K_*\) and \(Q_*=r_*^2\); the quartic can be checked as an additional diagnostic. The other exact remainder constant gives \((N_A)_*=-\alpha b\gamma S_a/3\), another consistency check.

Recover \(A(X)=-X^a S(1/X)/S_a\), then the unique possible original monic smaller-fiber factor \(F_0=X^b+A(X)/\beta\). As in A49, exact monic divisibility by \(X^t-1\), degree \(a\) of its nonleading part and gcd of \(t\) with its nonzero exponents certify precisely an actual primitive indicator of the prescribed degree. This final test ensures soundness regardless of the necessary-condition filters; every genuine indicator satisfies all preceding formulas and appears among the tuples, so the algorithm is exhaustive.

## 4. Complexity and scope

The normalized residual choices number at most
\[
 p^{D_5+D_6+D_Z+w+\epsilon+1}
   =p^{k-e+6w+\epsilon+1}\le p^{\lfloor13w/2\rfloor+2}.
\]
Each gives at most one literal smaller-fiber polynomial, with a deterministic polynomial-time calculation in \(t,\log p\), including all divisions and the scale recovery (8). No square-root extraction, field-element enumeration, resonance branch or high-completion branch is needed. This improves the prior bound \(2p^{k-e+6w+2\epsilon+5}\) by a factor \(2p^{\epsilon+4}\). Combined with the same cyclotomic norm cutoff, it improves the polynomial exponent for fixed positive \(w\); no numerical upper bound on the asymptotic liminf is inferred. The argument for equal residual constants uses \(w>0\) explicitly; (1)–(3) and (8) hold at exact equality too whenever the stated degree/unit prerequisites hold.

[Exact Python reference](sims/near_boundary_exact57.py), blob 9c603d838a4f12c7bf5268f140738e320a5709ee: implements full normalized residual enumeration, all displayed necessary filters, unique completion and literal divisibility/primitivity. Self-test passes 120 synthetic recurrence prefixes and the actual primitive F19 equality fiber, including exact high completion, Wronskian constant, both remainder leading coefficients, quartic and direct scale. This is not a full positive-w census. [Lean scalar checks](BiroNoResonance57.lean), blob 44ec86e167952ad1aec5b8171691192c533c6c63, eight strict standard-axiom reports PASS: parameter ranges, characteristic gaps, cleared Wronskian algebra and exponent reduction. Polynomial/series bridges are proved above, not fully Lean formalized. Independent review requested.
