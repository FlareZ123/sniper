# Exact negative specialization and universal second-order lift at d=-1

Agent145, 2026-12-15. **Author-level general arithmetic companion theorem; independent mathematical review requested.** Extends the exact nonnegative-specialization resultant factorization of [Agent94](rank-three-resultant-sieve-agent94.md) and the negative p-adic lifting tests of [Agent125](rank-three-a2-complete-agent125.md). No new original-problem count.

## Statements

Fix integers \(0\le a<b<c\), \(L=b-a\), \(M=c-b\), \(N=L+M\), \(H=\gcd(a+1,b+1,c+1)=\gcd(a+1,L,M)\). As in the preceding work let
\[
D_m(d)=\prod_{j=1}^m(d-j),\quad Q_0=0,\quad Q_m=m(D_{m-1}+tQ_{m-1}),\quad S_m=Q_m/D_m,
\]
\[
A=Q_b-(D_b/D_a)Q_a,\quad B=Q_c-(D_c/D_b)Q_b,\quad
\mathcal R(d)=\operatorname{Res}_t(A,B).
\]
The following conclusions hold for every such triple:

1. At \(d=-1\), in variable \(u=-t\), the monic gcd of the two cleared differences is exactly \(U_H(u)^2\), where \(U_H(u)=1+u+\cdots+u^{H-1}\).
2. The resultant has exact vanishing order
\[
\boxed{\operatorname{ord}_{d=-1}\mathcal R=2(H-1).}
\]
3. At each nontrivial H-th unity root \(\zeta\), the negative-specialization second-order compatibility derivative used in the existing p-adic lifts is nonzero. In fact if \(R_m(d,u)=1+(1-u)S_m(d,-u)\), dot denotes \(d\)-derivative at \(-1\), and \(J=M(\dot R_b-\dot R_a)-L(\dot R_c-\dot R_b)\), then
\[
\Re[(1-\zeta)J(\zeta)]\ge\frac{LMN}{1536(c+1)^3},\qquad |J(\zeta)|\ge\frac{LMN}{3072(c+1)^3}.
\]
4. There is an explicit nonzero integer \(E_-(a,b,c)\), defined in section 4, such that for any admissible integer \(d>c\) supporting a complex triple and any prime \(p>c+1\) dividing \(d+1\), \(p\mid E_-\). Thus only a fixed finite set of large prime divisors of \(d+1\) can be compatible with a counterexample for the given indices.

These are uniform algebraic statements, not extrapolations from modular witnesses.

## 1. Complete common-root classification at d=-1

The normalized polynomial has the binomial expression
\[
R_m(d,u)=\frac{\sum_{j=0}^m\binom dj(-u)^{m-j}}{\binom{d-1}m}.
\]
At d=-1, \(\binom{-1}j=(-1)^j,\ \binom{-2}m=(-1)^m(m+1)\), hence
\[
R_m(-1,u)=\frac{1-u^{m+1}}{(m+1)(1-u)}
\]
with its removable singularity at u=1 canceled. At u=1 the original S differences are nonzero since \(S_m(d,-1)=m/(d-1)\), and at u=0 the R values \(1/(m+1)\) are distinct.

Suppose \(u\ne0,1\) and all three R values coincide. Then some complex \(\beta\) satisfies \(u^k=1+k\beta\) at the three distinct positive integers \(k=a+1,b+1,c+1\), as well as k=0. Taking squared absolute values gives four zeros of the real function
\[
f(k)=|u|^{2k}-(1+2k\Re\beta+k^2|\beta|^2).
\]
If \(|u|\ne1\), its third derivative \((2\log|u|)^3|u|^{2k}\) has constant nonzero sign on the real line. Repeated Rolle's theorem forbids four distinct zeros. If \(|u|=1\), f is a quadratic polynomial with four distinct zeros, so \(\beta=0\). Thus \(u^{a+1}=u^{b+1}=u^{c+1}=1\), exactly the H-th unity roots other than 1. Conversely all these roots give zero R values and therefore equal S values.

At such \(\zeta\), \(R'_m(-1,\zeta)=-\zeta^{-1}/(1-\zeta)\) is independent of m. The second derivative difference of \(R_b-R_a\) is \(-L\zeta^{-2}/(1-\zeta)\), by differentiation of the geometric formula; for \(R_c-R_b\) it is the same with L replaced by M. Consequently the two differences vanish exactly to order two, with quadratic coefficients \(LE,ME\), \(E=-\zeta^{-2}/[2(1-\zeta)]\). The normalizing factors \(D_b,D_c,1-u\) are nonzero there, so the common-root classification and multiplicity statement hold equally for A and B. This proves assertion 1, including H=1.

## 2. Strict convexity of the harmonic derivative

Logarithmic differentiation of the binomial expression gives the exact polynomial
\[
\dot R_m(u)=\frac1{m+1}\sum_{j=0}^m(\mathsf H_{m+1}-1-\mathsf H_j)u^{m-j},\qquad
\mathsf H_j=\sum_{k=1}^j1/k.
\]
At a nontrivial H-th unity root, the part independent of j vanishes. Interchange the harmonic and geometric sums to get
\[
\dot R_m(\zeta)=-\frac{\sum_{j=1}^{m+1}(1-\zeta^{-j})/j}{(m+1)(1-\zeta)}.
\]
Indeed \(\sum_{j=k}^m\zeta^{m-j}=(1-\zeta^{-k})/(1-\zeta)\), and the terminal j=m+1 term is zero.

Let h be the order of \(\zeta\), a divisor of H, and \(w_j=1-\Re(\zeta^{-j})\). These weights have period h, are nonnegative, vanish at h, and sum to h over a period. Define for real \(k>0\)
\[
\phi(k)=\int_0^1\frac{\sum_{j=1}^{h-1}w_j t^{j-1}}{1-t^h}\frac{1-t^k}{k}\,dt.
\]
For \(k\) a positive multiple of h this is exactly \(\Re\sum_{j=1}^k(1-\zeta^{-j})/(kj)\), by grouping the finite reciprocal sum into residue classes modulo h and integrating \(t^{j-1}\). The identity
\[
(1-t^k)/k=\int_0^{-\log t}e^{-kv}\,dv
\]
makes phi a positive mixture of strictly convex exponential functions of k. Differentiating twice under the integral,
\[
\phi''(k)=\int_0^1\frac{\sum_{j=1}^{h-1}w_j t^{j-1}}{1-t^h}
             \int_0^{-\log t}v^2e^{-kv}\,dv\,dt>0.
\]
The differentiation is justified on compact subintervals of k>0: near t=1, the inner integral and its derivatives have sufficient powers of \(-\log t=O(1-t)\) to cancel the denominator, and near t=0 the exponential moments on [0,infinity) uniformly dominate.

For a concrete lower bound put \(C_*=c+1\) and restrict t to \([1-1/C_*,1-1/(2C_*)]\), v to \([1/(4C_*),1/(2C_*)]\). The v interval is contained in the inner integral because \(-\log t\ge1-t\ge1/(2C_*)\). For \(a+1\le k\le C_*\) and \(h\le C_*\),
\[
\sum w_jt^{j-1}\ge h(1-1/C_*)^{C_*-1}\ge h/e>h/3,\quad
1-t^h\le h(1-t)\le h/C_*.
\]
Also \(v^2\ge1/(16C_*^2)\), \(e^{-kv}\ge e^{-1/2}>1/2\). Multiplying these lower bounds and interval lengths proves \(\phi''(k)\ge1/(768C_*^3)\).

The three arguments \(A_*=a+1,B_*=b+1,C_*\) are multiples of h. Subtract the convex quadratic \(k^2/(1536C_*^3)\) from phi; the remainder is convex. Its successive secant slopes cannot decrease. Hence
\[
L(\phi(C_*)-\phi(B_*))-M(\phi(B_*)-\phi(A_*))
\ge LMN/(1536C_*^3).
\]
The harmonic derivative identity identifies the left side with \(\Re[(1-\zeta)J(\zeta)]\). Since \(|1-\zeta|\le2\), assertion 3 follows. This proves nonvanishing at **every** nontrivial unity root without a finite computation.

## 3. Exact resultant multiplicity

The leading coefficients in t of A,B are the fixed nonzero integers b!,c!, so the resultant root-product formula applies in a neighborhood of d=-1. By section 1 the only common specialization roots are the \(H-1\) nontrivial H-th unity roots, with exact multiplicities two.

Put \(\epsilon=d+1,z=u-\zeta\) and expand the normalized R differences around a common root:
\[
f=LEz^2+\alpha_1\epsilon+O(z^3,\epsilon z,\epsilon^2),\qquad
g=MEz^2+\alpha_2\epsilon+O(z^3,\epsilon z,\epsilon^2),
\]
where \(\alpha_1=\dot R_b-\dot R_a,\ \alpha_2=\dot R_c-\dot R_b\) at \(\zeta\). The normalization factors converting f,g to A,B are nonvanishing analytic units locally. There are exactly two roots of the first polynomial in this cluster for small epsilon, by root continuity or Rouché. Along positive real epsilon, every such root obeys \(z^2=O(\epsilon)\): absorb the cubic term for small z in the first equation and use \(\epsilon z=O(\epsilon)\). Division by epsilon then gives \(z^2/\epsilon\to-\alpha_1/(LE)\), **also when \(\alpha_1=0\)**. Evaluation of the second polynomial at either root thus has leading term \((\alpha_2-(M/L)\alpha_1)\epsilon\). This coefficient is nonzero by assertion 3, since \(M\alpha_1-L\alpha_2=J(\zeta)\ne0\). The local resultant contribution has exact order two, even if a derivative of one individual difference vanishes. Other roots make nonvanishing contributions. Multiplying the cluster products proves assertion 2.

In particular the exact universal factorization from [Agent94](rank-three-resultant-sieve-agent94.md) can be strengthened by extracting the monic factor \((d+1)^{2(H-1)}\); the remaining quotient is nonzero at d=-1 as well as the previously listed nonnegative specializations. For a fixed index triple the upper degree bound on the residual resultant drops by \(2(H-1)\).

## 4. Explicit large-prime sieve for d+1

Because \(U_H\) is monic and divides both A(-1,-u),B(-1,-u) twice over C, the exact quotients \(A_0=A(-1,-u)/U_H^2,B_0=B(-1,-u)/U_H^2\) lie in Z[u]. They have gcd 1 by assertion 1, so \(R_-=\operatorname{Res}_u(A_0,B_0)\) is a nonzero integer. Put \(\mathcal J(u)=((c+1)!)^2J(u)\in\mathbb Z[u]\), using the explicit harmonic derivative. Then \(J_-=\operatorname{Res}_u(U_H,\mathcal J)\ne0\) by section 2. If H=1, take U_H=1 and J_-=1. Set \(E_-=R_-J_-\ne0\).

Suppose now p>c+1 and p divides d+1 but not E_-. The leading coefficients of the cleared differences are p-units, so common roots are p-integral in the algebraic closure of Q_p. Reduction at d=-1 and p not dividing R_- shows that every common residue is a nontrivial H-th unity root; none if H=1. The factor U_H is squarefree in characteristic p since p>H. Lift a residue to its unique prime-to-p unity root \(\zeta\) in the unramified extension. The unit quadratic coefficients LE,ME above remain units, since L,M,H,c+1<p and \(1-\zeta\) is a unit. The harmonic derivative has only unit denominators, and \(J(\zeta)\) is a p-unit by p not dividing J_-.

Let \(s=v_p(d+1)>0\) and \(z=u-\zeta\) for any purported common root reducing to this residue. At least one of \(\alpha_1,\alpha_2\) is a unit because J is. In that normalized difference its constant term has valuation s, linear coefficient valuation at least s, and quadratic coefficient is a unit. All higher coefficients integral. Unique-minimum valuation forces \(2v_p(z)=s\). The combination \(M f-L g\) cancels both linear and quadratic terms at d=-1 exactly. Its constant term has valuation s (by the unit J), first and second coefficients have valuation at least s, and all higher terms have valuation at least \(3v_p(z)>s\). This cannot vanish. Thus there is no common root in any residue, proving assertion 4. This is a generalization of the negative-lift test previously used for finite fixed-index and gap certificates.

Combined with the prior c-smoothness of \(d-c,\ldots,d-b-1\), the theorem adds a finite explicitly determined prime-support condition on d+1 for any hypothetical counterexample. It does not assert a global uniform bound on the exceptional-prime set as a,b,c vary, or independently settle the full rank-three question.

## 5. Exact diagnostics and reproducibility

[negative_specialization_agent145.py](../sims/negative_specialization_agent145.py), Git blob 02b005730e411c71203e33d3d547eeeac8f95d3f, computes the polynomials from the recurrence. Local exact SymPy 1.14 checks passed for all 84 triples \(0\le a<b<c\le8\): exact monic gcd \(U_H^2\), quotient gcd, harmonic derivative against the literal quotient derivative, and nonzero derivative resultant. Six full resultant examples have exact negative orders 0,2,2,4,0,6 for (0,2,4),(1,3,5),(1,3,7),(2,5,8),(2,4,6),(3,7,11), respectively. The same script gives the independent shifted-resultant certificate for the remaining small (8,2) gap case, and exact rational checks of both convexity constants. [NegativeSpecialization145.lean](../sims/NegativeSpecialization145.lean), blob 0798d8f310b8be3609f7b89e1169ad50cf848003, passed strict Lean and independent leanchecker replay for five algebraic identities with standard axioms only. These tests are checks of exact algebra, **not** a substitute for the analytic convexity and local resultant proof.

Push-only CI commit 09eb06e8615ab6e71c2f6bafc1652204f48d19c2 on ci/agent145 with workflow agent145-scherbak-gap11-negative.yml. Source blobs matched the locally tested new files. Independent review requested; no extra original-problem count.
