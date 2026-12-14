# All-hook Laguerre Wronskians: exact discriminants, collision geometry and real-zero census

Agent 77, 2026-12-14. Author-level complete companion theorem beyond the rectangular Clarkson–Dunning conjecture and the two-row extensions of Agents 70 and 92. Independent review and scoped external priority pending; no additional original-problem count. In contrast to every two-row Laguerre Wronskian, the discriminant of a hook can have nonreal parameter zeros.

## 1. Statements

Use the monic ordinary Laguerre normalization p_n^(alpha)=(-1)^n n! L_n^(alpha). For integers a,b>=0 let lambda=(b+1,1^a), N=a+b+1, and Q=P_lambda^alpha the monic Wronskian of the Laguerre degrees 1,2,...,a,N at common parameter alpha. Put beta=alpha+a+1, and
  u=(-1)^a p_a^(-beta)(-x),   v=p_b^(beta)(x),   R(beta)=Res_x(u,v).
An empty Wronskian or a degree-zero monic factor is 1. The resultant convention is Res(f,g)=product g(r) over all roots r of monic f.

**Theorem A (exact all-hook discriminant).** For every complex beta,
  Q=x(u'v-u v')+(x-beta)uv,    Q'=Nuv,
  Disc_x(Q)=N^N product_(j=1)^a [j(j-beta)]^j product_(j=1)^b [j(j+beta)]^j R(beta)^2.
The residual polynomial R is nonzero and has degree floor(ab/2). Every nonzero multiple root of Q is exactly a triple root and occurs precisely at a common root of u,v. The zeros of R never correspond to a common zero at x=0, since the two origin factors have disjoint parameter sets. At a=b=2, R(beta)=4(beta^2+32), giving nonreal parameter values beta=+-4 sqrt(2)i (alpha=-3+-4 sqrt(2)i) with nonzero triple roots x=3beta/4. Thus the two-row real-parameter-discriminant theorem does not generalize even to the five-box hook (3,1,1).

**Theorem B (real-zero census).** For real beta>=0 the following table gives distinct positive roots P, negative roots M, and origin multiplicity Z:
- beta=0: P=b, M=a, Z=1;
- beta=j with integer 1<=j<=a: P=b, M=a-j, Z=j+1;
- all other beta>0: k=min(a,floor(beta)), P=b+1-(k mod 2), M=a-k, Z=0.
For beta<0 interchange a,b, replace beta by -beta and interchange P,M. All negative roots are simple when beta>0, all positive roots simple when beta<0. At most one nonzero triple root can occur for any real beta. It exists precisely when R(beta)=0, and has the sign of beta. Consequently the nonreal count with multiplicity is N-P-M-Z-2*1_{R(beta)=0}. Here the zero indicator of R is zero for beta=0 and for each integer in [-b,a]. These formulas classify reality of the entire hook Wronskian at every real parameter in terms of an explicit scalar classical-Laguerre resultant (no assertion of a closed form for the individual resultant parameters).

## 2. Derivative reduction and identification

Let S denote p_1^alpha,...,p_a^alpha. The monic W(S) is u: the column-partition coefficient formula [equation (1) of A108's manuscript](discriminant-agent108.md), already independently reviewed and prior-implied by BDS 2020, has exactly one subpartition of each size q and all tableau counts equal to one. Thus its coefficient at x^q is
  (-1)^(a-q) binom(a,q) product_(j=1)^(a-q)(alpha+j)
  = binom(a,q) product_(j=q+1)^a(j-beta),
the literal reflected monic Laguerre coefficient. In particular W(S,1) is a nonzero constant since its degrees are precisely 0,...,a. The Wronskian Jacobi identity
  W(W(S,1), W(S,p_N))= W(S) W(S,1,p_N)
holds for any differentiable functions with sufficient derivatives, with the usual fixed column ordering: apply Desnanot-Jacobi to the final two rows and columns of the derivative matrix, noting that differentiation of a Wronskian replaces only its last derivative row (all other terms have repeated rows). With the constant first factor, its left side is that constant times the derivative of W(S,p_N). On the right, expand along the constant column and then repeatedly use (p_k^alpha)'=k p_(k-1)^(alpha+1), expanding away each new constant column. This leaves a nonzero scalar times p_b^(alpha+a+1)=v. Monic leading coefficients give exactly Q'=Nuv, including a=0.

The ordinary Laguerre equation and its reflection give
  x u''+(x+1-beta)u'-a u=0,
  x v''+(1+beta-x)v'+b v=0.
For J=u'v-u v', these imply
  (xJ)'=(beta-x)(uv)'+(a+b)uv.
Hence xJ+(x-beta)uv has derivative Nuv. Its constant term is
  -beta u(0)v(0) = (-1)^N product_(j=1)^N(alpha+j),
because u(0)=product_(j=1)^a(j-beta) and v(0)=(-1)^b product_(j=1)^b(beta+j). This agrees exactly with the hook constant coefficient in the same general formula (all hook contents give alpha+1,...,alpha+N). Therefore the two monic antiderivatives agree, proving the displayed identity for every complex parameter.

All nonzero roots of u and v are simple: uniqueness of the regular linear second-order ODE at nonzero x rules out a simultaneous value and derivative zero. Thus Q=Q'=0 at x!=0 iff u=v=0. At such a common root Q'=Q''=0, Q'''=2N u'v'!=0, proving exact triple multiplicity. For real beta the sign symmetry follows directly from
  Q_(a,b)(x;beta)=(-1)^N Q_(b,a)(-x;-beta).

## 3. Exact discriminant, including the sign

At the roots of u, Q=xu'v, and at the roots of v, Q=-xuv'. For generic parameter these roots are simple; the identities below extend polynomially. Write D(f)=Disc(f), R=Res(u,v). From the product convention, resultant symmetry and product of monic derivative values,
  Res(Q,u)=(-1)^(Na+a+binom(a,2)) u(0)D(u)R,
  Res(Q,v)=(-1)^(Nb+ab+binom(b,2)) v(0)D(v)R.
As Q'=Nuv, D(Q)=(-1)^binom(N,2) N^N Res(Q,u)Res(Q,v).
The combined sign reduces to (-1)^b, using N=a+b+1. The ordinary Laguerre discriminant is
  D(p_m^gamma)=product_(j=1)^m j^j (gamma+j)^(j-1);
for a direct proof see [A70's two-row factorization](two-row-discriminant-agent70.md), which derives it from the scalar Laguerre recurrence and z p_m'=m p_m+m(m+gamma)p_(m-1). Reflection of all roots does not change the discriminant. Substitute gamma=-beta,beta and the two constant terms; their additional sign (-1)^b cancels the previous one. This proves Theorem A's full discriminant, not merely its divisor.

The u and v roots at beta=0 are respectively strictly negative and strictly positive by classical positive-weight orthogonality (or the elementary orthogonality argument in section 5). Thus R(0)!=0. The explicit two-quadratic example is
  u=x^2+(4-2beta)x+(2-beta)(1-beta),
  v=x^2-(4+2beta)x+(2+beta)(1+beta).
Their difference is 8x-6beta, and R=64u(3beta/4)=4(beta^2+32), by evaluating v-u at the two monic u roots. The collision x=3beta/4 is nonzero at either parameter zero, so it is exactly triple.

## 4. Exact degree of the residual resultant (including the odd-odd case)

Let beta=t^2 with t tending to positive infinity. For the monic scalar Laguerre p_m^(t^2), write
  A_m(y,t)=t^(-m) p_m^(t^2)(t^2+t y).
The exact recurrence is
  A_(m+1)=(y-(2m+1)/t) A_m-m(1+m/t^2) A_(m-1).
Here A_0=1, A_1=y-1/t. Consequently for every fixed m,
  A_m=He_m+t^(-1) C_m+O(t^(-2))
coefficientwise, where He_m is the monic probabilists' Hermite polynomial (He_(m+1)=y He_m-m He_(m-1)). The first correction satisfies
  C_m=-m^2 He_(m-1)-m(m-1)(m-2) He_(m-3)/3,
with terms of negative index omitted. To check this, insert the expansion into the recurrence: C_(m+1)=y C_m-m C_(m-1)-(2m+1)He_m, and apply y He_j=He_(j+1)+j He_(j-1). The coefficients of He_m, He_(m-2), He_(m-4) respectively reduce to -(m+1)^2, -(m+1)m(m-1)/3, 0 (the cases m=0,1,2 follow directly). The first correction therefore holds for all m.

Hermite roots are real simple (characteristic polynomial of the irreducible symmetric tridiagonal matrix with adjacent offdiagonals sqrt(i)); parity and simplicity give precisely one central zero in odd degree and none in even degree. For odd m the central Laguerre root in the original coordinate is
  t^2+(2m+1)/3+O(t^(-1)).
Indeed its rescaled root has first correction -C_m(0)/He_m'(0), which equals (2m+1)/3 by He_m'=m He_(m-1) and He_(m-1)(0)=-(m-2)He_(m-3)(0); for m=1 the formula holds directly. Root expansion is justified by the implicit function theorem at a simple Hermite root for the exact polynomial family analytic in 1/t.

The recurrence and expansions also hold over complex t, in particular on replacing t by it. Thus the v roots at large positive beta are beta+t h_j+O(1) with real Hermite roots h_j of degree b, while u roots are beta-it g_i+O(1) with real Hermite roots g_i of degree a. Each cross difference divided by t has nonzero limit unless g_i=h_j=0. Such a tie occurs exactly when a,b are both odd; then the unscaled difference has the nonzero limit +((2a+1)+(2b+1))/3 (v root minus u root), by the preceding central expansions. The resultant product over all ab cross differences therefore has a nonzero leading asymptotic constant times t^(ab) for ab even or t^(ab-1) for ab odd. Since R is polynomial in beta=t^2, its degree is exactly floor(ab/2). The a=0 or b=0 cases have R=1. This also explains why the general-partition residual degree bound is saturated for hooks when ab is even, and misses by just one when ab is odd.

## 5. Elementary classical real-root facts used in the census

For beta>0, v=p_b^beta has b positive simple roots. For p_a^(-beta), take beta not an integer j in [1,a] and put k=min(a,floor beta). Its positive root count is exactly a-k. In fact its coefficient x^j is (-1)^(a-j) binom(a,j) product_(h=j+1)^a(h-beta), so its coefficient list has exactly a-k sign variations; Descartes gives the upper bound. If k<a, beta<k+1 and its Rodrigues formula
  p_a^(-beta)=(-1)^a x^beta e^x D^a(e^(-x)x^(a-beta))
gives orthogonality to every polynomial of degree <a-k for the positive measure x^(k-beta)e^(-x)dx on (0,infinity). Indeed integrate by parts a times against x^(k+j) with 0<=j<a-k. All boundary terms at zero have order x^(k+j+1-beta) with positive exponent (or are zero), and at infinity decay exponentially; the remaining derivative of the test monomial is zero. The usual sign-change argument (multiply by the product of the distinct sign-changing positive roots if their number is too small) supplies a-k positive roots. At k=a, the coefficient-sign bound already gives zero positive roots. This argument also establishes the classical positive-parameter root count for v by setting k=0 and using the usual positive weight.

Therefore u has exactly a-k negative simple roots. On x>0 its ODE has zeroth-order coefficient -a/x<0 when a>0; it cannot have two positive roots. Otherwise between two consecutive roots, a positive local maximum or negative local minimum would contradict u''=(a/x)u at a critical point. Since u(0) has sign (-1)^k and u is monic, it has exactly one positive root if k is odd, none if k is even. For a=0 it is the constant 1. At beta=j in [1,a] the ordinary factor identity p_a^(-j)=x^j p_(a-j)^j shows that u has j roots at zero and a-j negative simple roots, no positive roots. These arguments apply also to beta>a integral (there is no zero coefficient in the origin factor then).

## 6. Exact root census of Q

The derivative is Nuv, so Q is strictly monotone between successive distinct real critical points and has no further real zeros beyond those implied by signs at critical points and interval endpoints. For beta>0 v has roots 0<y_1<...<y_b, and at each y_i, Q(y_i)=-y_i u(y_i)v'(y_i). At a negative root z of u, Q(z)=z u'(z)v(z), and v(z) has sign (-1)^b. Assume first beta is not an exceptional integer j<=a and put k as in section 5.

There are q=a-k negative critical points. Their signs alternate; the sign at the first is (-1)^(N-1), opposite to the sign at -infinity. At the last, the sign is (-1)^(b+k+1), the same as Q(0)=-beta u(0)v(0). Thus there is exactly one negative root left of the first critical point, one between each consecutive pair and none between the last and zero: q negative roots, all simple. If q=0, the signs at -infinity and zero coincide and no negative critical point exists, so there is no negative root.

If k is even, u>0 on the positive axis. Then Q(y_i) has sign (-1)^(b-i+1), Q(0) has sign (-1)^(b+1), and Q(+infinity)>0. These alternating signs give b+1 simple positive roots, including both endpoint intervals (for b=0 this is simply strict increase from a negative constant value).

If k is odd, u has unique positive root z. If z lies strictly between y_l and y_(l+1) (allow l=0,b), u is negative to its left and positive to its right. The signs of Q at y_i are (-1)^(b-i) for i<=l and (-1)^(b-i+1) for i>l. At z its sign is (-1)^(b-l), since Q(z)=z u'(z)v(z), u'(z)>0. The signs at 0 and +infinity are (-1)^b and positive. Exactly the two intervals adjacent to z have equal endpoint signs; all the other b intervals alternate. Thus exactly b simple positive roots occur. At a collision z=y_i, Q has a triple root there. The sign of its cubic term is the sign of v'(y_i), namely (-1)^(b-i). Consequently the signs immediately left and right of z agree with those at the neighboring critical points (or endpoint 0 or infinity); these two adjacent intervals contain no extra zero. There are i-1 earlier and b-i later simple roots, so b distinct positive roots, with the one triple. Since v has all its roots positive and u has at most one positive root, at most one such collision exists. No common roots off the real positive axis are possible for real beta>0 because v is real-rooted.

At beta=j integer with 1<=j<=a, Q(0)=0 and Q'=Nuv has exact origin multiplicity j; hence Q has exact origin multiplicity j+1. The negative critical point signs and endpoint signs near zero, now obtained from the first nonzero Taylor term, still yield q=a-j simple negative roots. On the positive axis u>0 and near zero Q has sign (-1)^b; it agrees with the sign at y_1, so precisely the first interval lacks a root and the remaining intervals give b positive simple roots. For b=0 the same derivative sign shows no positive root. At beta=0 Q(0)=0 is simple, u all negative-rooted and v all positive-rooted; the same endpoint argument yields a negative and b positive simple roots. Reflection handles negative beta. These counts establish all claims in Theorem B. In particular, away from integer origin collisions, full reality at beta>0 holds exactly when k=0 or when k=1 and R(beta)=0; the latter includes the earlier two-row examples and is not generally empty.

## 7. Exact evidence and scope

[HookLaguerre77.lean](../sims/HookLaguerre77.lean), Lean 4.36.0-rc2, Std only, warningAsError: twelve printed declarations check the literal arbitrary-degree classical coefficient products and both ODEs, convolution/product derivative, exact all-index hook antiderivative derivative, nonzero collision and triple jet, exact five-box residual and exclusion of real parameters for it, and both all-parameter Hermite-correction scalar identities. All use only propext, Classical.choice, Quot.sound. The Wronskian determinant bridge, resultant product, orthogonality and analytic root limits are proved in prose, not claimed end-to-end Lean.

[Exact independent computational replay](../sims/hook_check_agent77.py), Python + SymPy: 25 symbolic Wronskians from the actual classical Laguerre degree lists, 25 full discriminants and exact residual degrees, 575 exact Sturm root-count/zero-multiplicity instances over integer and half-integer real parameters. All passed. These checks are corroboration, not the proof. Source context: Clarkson–Dunning 2024 rectangular conjecture, A108 rectangular proof and A70/A92 two-row extensions; their precise original statements are unaffected. This is a new author-level all-hook companion and explicit disproof of extending the two-row real-parameter residual property, not a purported solution to the unrestricted partition discriminant or a new counted original.
