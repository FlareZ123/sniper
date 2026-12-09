# Fixed-weight nonholonomicity through two constrained core positions

Agent16, 2026-12-06, issue #4002. Author-level mathematical result, independent review and external priority pending. No new solved original count.

## Statements

Use the repeated-letter core and constrained-position definition of [the zero-constraint result](fixed-weight-zero-constraint-agent16.md) (blob 5ea8c8f7fc3ee01de8025214d8204bfb8c268325). Let P_c(y,t) be the length EGF of primitive packed 1221 avoiders having exactly c constrained positions in their repeated-letter core, with weight t^(length-maximum), and B_c(y,t) its entire logarithmic monodromy coefficient.

**Theorem.** For every fixed complex t != 0 and every nonzero vector (a_0,a_1,a_2) in C^3, the series sum_(c=0)^2 a_c P_c(y,t), its ordinary length series, and sum_(c=0)^2 a_c B_c(y,t) are non-D-finite. This includes the exact one- and two-constraint sectors and the cumulative at-most-two sector at t=1. The proof does not infer a conclusion for the sum over all c.

**Additional analytic result.** For every fixed finite c and every logarithmic winding sheet n, the ordinary normalized diagonal series D_c(x,eta)=sum_k D_(k,c)^[n](x) eta^k converges jointly near (x,eta)=(0,0). Its exterior Borel series at x=0 has finite exponential type, and the second Borel transform used in the zero-constraint proof exists as an analytic germ at infinity. Constants can depend on c,n. This applies to every finite linear combination of sectors.

The new work comprises the bounded-constraint skeleton count, an exact triangular inverse equation through degree two in the constraint marker, and a singularity transfer with arbitrary positive power, also allowing a leading logarithm. **Correction, 19:06 UTC:** the original blob db8abce37fb19fa779ab7bd68c736b3cab16b3ba overlooked the winding of the moving lower integration endpoint in J_1. The theorem remains valid, but the singular exponents and amplitudes in Sections 3–4 below replace the erroneous ones. The original leading constant a=2iM/b_n is not the continued J_1 limit; that limit is zero. Dependencies: [signed insertion](monodromy-poles-agent16.md) (00c1ce795ae942b666330eb29d3db815506d83f4), [finite skeletons](monodromy-diagonals-agent16.md) (0ab8557fc58a17c4a1e359f038ca6cae88f31ea9), [actual specialized Borel continuation](specialized-borel-continuation-agent16.md) (7fe5d4847f6f6b7b365eccf9d8f95a8ef9e4c763), and the cited zero-constraint proof.

## 1. Analytic ordinary diagonal germ for every bounded constraint count

A projected split skeleton with h repeated split ranks and length l=h+s has h<=s. Its constrained positions are exactly the constrained positions of the reconstructed core: extra copies at free positions and inserted single-run ranks are unconstrained. Let M_(h,s,c) count such ordered avoiding skeletons with c constrained positions.

Delete the c constrained positions. No surviving position becomes constrained: the spans of surviving smaller ranks can only shrink. Its equality partition is therefore noncrossing. Indeed alternating occurrences of two different ranks would put an occurrence of the larger one inside the span of the smaller one. The number of noncrossing partitions of any m positions is the Catalan number C_m <= 4^m (e.g. by the usual bijection with Dyck paths). Assign the surviving blocks injectively to the h possible ranks (at most h! choices), specify the deleted positions (at most l^c choices), and specify their ranks (at most h^c choices). The data reconstruct the original skeleton. Thus, for l>0,

    M_(h,s,c) <= h! 4^(h+s) (h+s)^(2c).

This is only an upper bound; no assumption that arbitrary reinsertion preserves avoidance is needed.

For clarity recall the chamber estimate of the zero-constraint proof, now with this improved count. Put r=|x|<=1/8, extract eta on |eta|=1/4, and use X=x(1+eta), Z=1-X, R=(1-X+(1+eta)X)/Z. The chamber integral along the exponential path of logarithmic increment log R-2 pi i n has bounded integrand product C^s and ordered simplex volume <=(C(1+|n|))^h/h!. Its prefactor after multiplication by (x eta)^s gives a bound for one skeleton of

    (C r)^s (C(1+|n|)/r)^h/h!.

All constants here are independent of s,h,r,n. Multiply by M_(h,s,c), use h<=s, and sum over 1<=h<=s. At fixed c,n the resulting bound is exponential in s, uniformly in 0<r<=1/8 (the factor r^(s-h) is bounded by 1). The empty skeleton is bounded separately. Since k receives only s<=k, Cauchy extraction on the eta circle gives |D_(k,c)^[n](x)|<=C_(c,n)^(k+1), uniformly on this punctured disk. Each fixed Laurent-log expression is analytic there and now bounded at zero, so the singularity is removable. The ordinary eta series consequently converges normally in a bidisk including x=0 on every sheet.

Put b=1+1/eta and define E_c(b,x)=D_c(x,eta)/(b-1). This is jointly holomorphic near (1/b,x)=(0,0) and vanishes at b=infinity. For fixed t the exterior series

    G_(n,c)(S)=sum_k D_(k,c)^[n](1/S) (t S)^k/k!

has finite exponential type, and its nonnegative Laurent coefficients g_j give an analytic exterior Borel transform W_(n,c)(Z)=sum_(j>=0) j! g_j Z^(-j-1), exactly as in the zero-constraint proof. The actual first Borel continuation H_c is obtained by the earlier all-core absolute estimates, which also bound each subset. The difference between x H_c^[n](x,t) and G_(n,c)(1/x) is one fixed sheet-independent Taylor subtraction.

## 2. Why the inverse insertion equation closes through degree two

Use signed core generating function F(q,X,v;lambda) with weights (-q)^r X^a v^s lambda^c/r!, and write T=1/F, K=1-T. K is the connected-core generating function. For a connected core, K_j additionally marks a feasible unordered j-set of active gaps, with factor v/X at an equal gap. Feasibility means no smaller span covers two selected gaps. The exact maximum-insertion identity from the cited paper is

    F_q=-(1/v){ b0/(1-b0 K*)-F-vF^2-v lambda F^2 K_1 },
    K*=sum_(j>=0) (v lambda)^j K_j,   b0=1+v/(1-X),
    K_1=(q d_q+v d_v-1)K+v d_X K.

In a zero-constraint connected core the spans are laminar, since a crossing forces a constrained position. Their connected union equals one maximal span, which crosses every internal gap. No two active gaps in this component can be selected. Hence K_j^(0)=0 for j>=2, where the superscript means the lambda^0 coefficient. In particular K*=K+v lambda K_1 modulo lambda^3. This exact geometric observation, not an approximation dropping multi-gap insertions, closes the system through degree two.

Put x=X-v, z=1-x, eta=v/x, b=1+1/eta, and A=lambda K_1. Before imposing the diagonal value q=1+eta, treat q as the independent rank variable at fixed x,eta. The insertion identity through degree two simplifies to

    T_q= T(v/z+v A)/(v(T-v/z-v A))-1-A.           (1)

Introduce inverse coordinate V=z(T+eta)/eta and let J(V,x,b;lambda)=x q/eta, where q is inverted from T. At q=0, T=1, so V=zb and J(zb,x,b;lambda)=0. At the diagonal q=1+eta the target equation is J(V,x,b;lambda)=x b.

These inverse calculations initially hold for generic nonzero parameters near the initial rank value; they are identities of formal lambda coefficients and extend by analytic continuation. The derivative with respect to T is nonzero generically at q=0. Write P=J_V, Q=J_b (x and V held fixed for Q), C=zP+Q. Implicit differentiation gives

    T_q=x/(zP),
    K_1=T-1-(q d_q+v d_v|_x)T = -C/(zP).

For the second identity use q=eta J/x, q_T=zP/x, and eta^2 d_eta J|_(V,x)=-Q. Substitution in (1), with T=eta(V-z)/z, gives

    x/P=(V-z)(1+zA)/(V-1-xzA)-z(1+A).

The numerator after subtracting the second term is
x[V+z(1+z)A+z^2 A^2]. Thus with A=-lambda C/(zP),

    VP-(1+z)lambda C+lambda^2 C^2/P
      =V-1+x lambda C/P   (mod lambda^3).          (2)

The division by x was made on a nonempty open set and the resulting coefficient identities have removable x=0 limits away from the listed singular loci.

At lambda=0 the previous explicit zero-sector inverse solution is

    g(w)=w-log w,
    J_0(V,x,b)=g(V)-g(zb),   P_0=(V-1)/V,
    Q_0=-z+1/b,   C_0=1/b-z/V.

Here P_i=[lambda^i]P, Q_i=[lambda^i]Q, C_i=zP_i+Q_i; the symbol P_i in this section denotes a derivative of J, not a length EGF. Equation (2) gives the triangular differential equations

    VP_1=(1+z) C_0+x C_0/P_0,
    VP_2=(1+z) C_1+x(C_1/P_0-C_0 P_1/P_0^2)-C_0^2/P_0.   (3)

For i=1,2 integrate P_i in V from zb to V, with J_i(zb,x,b)=0. The first integral is explicitly

    J_1 = ( x(1-zb) log((V-1)/(zb-1))
           +(1+z+zb x) log(V/(zb))
           +(1+z)(zb/V-1) )/b.                         (4)

Differentiation and its zero boundary value verify (4). The second integral in (3) uses only rational functions and derivatives of (4), and is an exact prescription for J_2, not a finite excess computation.

Branches of logarithms in these formulas start at the initial rank value, where ratios equal 1. At small eta and principal x, the coefficient solutions agree with the signed insertion solution by analytic uniqueness along the q path from 0 to 1+eta (one can start at small positive x and sufficiently small eta, then continue). At eta=0 the rank equation has solution T=1+qX/(1-X), regular along that path. The exact coefficientwise diagonal identity and the jointly analytic eta germ in Section 1 ensure that continuation in x of these coefficient solutions gives the desired winding germs. In particular the logarithms in (4) must be continued with **both** endpoints: log(V/(zb)) is the log difference in J_0, not a fresh principal log at the final x.

## 3. Corrected singular inverse coordinates on the escaping paths

The zero-sector diagonal V_0 is the exterior branch

    V_0=b+L_n(x)+log(V_0/b),
    L_n(x)=-log(1-x)-2 pi i n.

Use the paths of the zero-constraint proof: n is a sufficiently large positive integer, M=2 pi n, g(b)=g(V_0)+iM at x=0, with V_0 real decreasing from infinity to 1. At the endpoint b=b_n, g(b_n)=1+iM, b_n=1+iM+O(log M). The entire path lies in Im b>=M-pi. On compact subpaths V_0,zb avoid 0,1. The integrals for J_2 can be continued there by continuously deforming the integration path from zb to V_0 to avoid 0,1, starting at an exterior point. All other parameter denominators in (3),(4) stay nonzero. They are consequently holomorphic in x on a sufficiently small disk for each compact subpath.

The crucial exact branch identity on the diagonal, with the continued logarithm from J_0, is

    log(V_0/(zb))=V_0-zb-J_0=V_0-b.                 (5)

This holds because the diagonal target is J_0=x b. It incorporates the winding of the lower endpoint zb. In particular at x=0 on sheet n this log is log V_0-log b-iM, not log V_0-log b. Evaluating (4) at V_0=1 now gives zero, not the spurious constant obtained by resetting the log branch.

Write delta=b-b_n, gamma=g'(b_n)!=0 and

    q_loc(b,x)=g(b)-g(b_n)+L_n(x)-L_n(0),
    u=V_0-1=Phi(sqrt(q_loc)),  Phi(v)=c_* v+O(v^2),
    c_*^2=2.

On a short radial terminal segment of the reached branch take |x|<=c_0|delta| with c_0 sufficiently small. Then |u| is comparable to sqrt(|delta|), and |x|,|b-b_n|=O(|u|^2). Let gamma_b=1-1/b. Estimates below are uniform on this shrinking x disk. In (4) use (5); the potentially unbounded log((V_0-1)/(zb-1)) has coefficient O(x). Since z=1+O(x),

    J_1= (2/b) ((V_0-b)+(b/V_0-1))
           +O(|x|(1+|log u|))
       = (2/b) u (V_0-b)/V_0+O(|x|(1+|log u|)).

At independent inverse variables V,b,x near the terminal sector, (3),(4) give P_1=-2 gamma_b+O(u), Q_1=O(1) whenever |x|=O(|u|^2); the winding constants in the log branches are locally constant under b differentiation. Hence C_1=O(1) and

    P_2= -gamma_b^2/u+O(1).

Indeed the term -C_0^2/(V P_0)=-C_0^2/u supplies the displayed singularity; all x terms are bounded since x/P_0^2=O(1). For the integral defining J_2, choose a fixed small terminal basepoint near V=1 on the reached branch, and integrate from it to V_0 along the local radial path in V-1 (a short angular adjustment is harmless). On this path the modulus of V-1 is at least a constant times |u|, so the same estimate, using |x|=O(|u|^2), holds. The preceding compact part of the integral is bounded on a fixed x disk. Therefore

    J_2=-gamma_b^2 log u+O(1).

These estimates for the independent inverse coefficient functions are uniform also for b in a fixed sufficiently small disk about b_n, with local analytic log branches. This will allow fixed-V b derivatives in the three-constraint extension.

Expand the target solution V_lambda=V_0+lambda V_1+lambda^2 V_2 modulo lambda^3 in J(V_lambda,x,b;lambda)=x b. Direct coefficient comparison gives

    V_1=-J_1/P_0,
    V_2=-(J_2+P_1 V_1+(J_0)_(VV) V_1^2/2)/P_0.

Since P_0=u/(1+u), (J_0)_(VV)=1/(1+u)^2, and gamma_b=gamma+O(u^2) on the composed diagonal path,

    V_1=2 gamma+O(|u|(1+|log u|)),
    V_2=gamma^2 log u/u+O(|u|^-1).

Finally E_c(b,x)=[lambda^c]z/(V_lambda-z), because D(x,eta;lambda)=1/T=(b-1)z/(V_lambda-z). Expanding the reciprocal,

    E_0=z/(u+x)=u^-1+O(1),
    E_1=-z V_1/(u+x)^2=-2 gamma u^-2+O(|u|^-1(1+|log u|)),
    E_2=z V_1^2/(u+x)^3-z V_2/(u+x)^2
        =-gamma^2 u^-3 log u+O(|u|^-3).

In q_loc coordinates the three leading terms have respective powers alpha=1/2,1,3/2, with a leading log only for the last:

    E_0 ~ A_0 q_loc^-1/2,       A_0=c_*^-1,
    E_1 ~ A_1 q_loc^-1,         A_1=-2 gamma/c_*^2,
    E_2 ~ A_2 q_loc^-3/2 log q_loc, A_2=-gamma^2/(2 c_*^3).

All amplitudes are nonzero. For the first two, the uniform error is a strictly smaller power times logs; for the last it is O(|delta|^-3/2), lower by one logarithm. The power distinction ensures that any nontrivial constant linear combination of the three E_c retains the leading singularity of its highest nonzero sector.

## 4. Generalized second-Borel singularity transfer (including a leading log)

For completeness the transfer of the earlier proof extends from alpha=1/2 to all alpha>0. Let E(b,x) be an exterior germ as in Section 1, with expansion E=sum_m x^m E_m(b), E_m=sum_j f_(m,j)(b-1)^(-j-1), and suppose it continues along the stated path with a uniform small x disk on compact subpaths. Let Q_m denote its normalized m-fold primitive after removing the first m exterior Laurent terms, so that

    Q_m=(-1)^m sum_(j>=0) f_(m,j+m) j!/(j+m)! (b-1)^(-j-1),
    t W(t(b-1))=sum_m (-t)^m Q_m(b).

These are the coefficient identities of the previous proof; double Cauchy estimates prove normal convergence at infinity and repeated-integral transport gives bounds C A^m/m! on compact subpaths.

Suppose on the terminal radial segment, uniformly for |x|<=c_0|delta|, E has either of the forms

    E=A q_loc^(-alpha)+O(|delta|^(-alpha+epsilon)(1+|log delta|)^K),
    E=A q_loc^(-alpha) log q_loc+O(|delta|^-alpha),

where alpha>0, A!=0, epsilon>0, and q_loc=gamma delta+x+O(delta^2+x^2). Use e=0 or 1 for the respective forms. Cauchy extraction on a circle of radius proportional to |delta|, or Taylor expansion of the leading term, gives for each fixed m

    E_m(b)=A_* binom(-alpha,m) gamma^(-m)
             delta^(-alpha-m) (log delta)^e
             + o_m(delta^(-alpha-m) (log delta)^e),
    A_*=A gamma^(-alpha).

For e=1, on that circle log q_loc=log delta+O(1), so the error is O_m(|delta|^-alpha-m); for e=0 the error has strictly smaller power times logs. Differentiating delta^(-alpha)(log delta)^e m times multiplies the leading log power by (-1)^m(alpha)_m, with only lower log powers additionally generated. Thus taking m primitives gives

    Q_m(b)= A_* gamma^(-m) delta^(-alpha)(log delta)^e/m!
             + o_m(delta^(-alpha)(log delta)^e).

The lower-order errors retain strictly smaller singular order after integration (polynomial and logarithmic terms are negligible against a positive power, and the e=1 error integrates to O_m(|delta|^-alpha)). The removed Laurent terms are regular at b_n!=1.

To pass to the sum, Cauchy's formula gives |E_m(b)|<=C A_1^m |delta|^(-m-alpha)(1+|log delta|)^e. The terminal repeated integral, with d=|delta| and m>=1, is bounded by

    C A_1^m (1+|log d|)^e/(m-1)!
      * integral_d^r0 (r-d)^(m-1) r^(-m-alpha) dr
     <= C A_1^m (1+|log d|)^e d^(-alpha) Gamma(alpha)/Gamma(m+alpha).

This is the beta integral and |log r|<=|log d|+O(1) on the fixed radial segment. The earlier compact path and its Taylor polynomial add at most C A_2^m/m!. Thus multiplication by delta^alpha/(log delta)^e permits dominated convergence for every fixed complex t. The leading limit is exactly

    lim delta^alpha/(log delta)^e * t W(t(b-1))
          =A_* exp(-t/gamma) != 0.

This proves that neither the analytic x-dependence nor the summation over m removes the leading singularity, including the new logarithmic case. For the finite linear combinations of Section 3, choose the power and log factor of the highest occurring sector. For every sufficiently large n the corresponding W_n has a genuine singularity at t(b_n-1), reached entirely outside disks whose radii go to infinity.

## 5. Infinite winding orbit and D-finiteness obstruction

If the first Borel winding germs of a fixed nonzero combination of B_0,B_1,B_2 at fixed t!=0 spanned a finite-dimensional vector space, their associated G_n would also have finite span, since the Taylor subtraction adds just one fixed function. Their second Borel transforms W_n are linear images. A finite basis of G_n would give a common exterior disk outside which every W_n is single-valued holomorphic by its convergent Laurent series. The escaping paths and the nonzero singular limits of Section 4 contradict this. Hence the winding orbit has infinite span.

Affine substitution and inverse Borel preserve D-finiteness, by the equivalent polynomial recurrences and the factorial ratios. A D-finite analytic germ has a finite-dimensional winding orbit by the finite-dimensional solution space of its differential equation. This proves non-D-finiteness of the stated combinations of B_c. The primitive residue continuation P_c=A_c+B_c log(1-y) holds for each restricted sector by the same locally uniform core estimates; one winding difference is 2 pi i B_c. Therefore D-finiteness of the length EGF combination would imply D-finiteness of its monodromy coefficient combination, impossible. The OGF conclusion follows by factorial ratios again.

No finite numerical test is invoked as a proof. The elementary algebra in (2)-(4) was also checked by exact symbolic simplification. The continued endpoint identity (5) is essential for the correct exponents. The exact geometry for K_2^(0)=0 is essential: the same truncation does not hold automatically at degree three. The analytic result for each fixed c does not provide the uniform-in-c bounds needed to use an ordinary second Borel transform for the unrestricted sum. Extending the singular obstruction to c>=3, or finding a different transform that handles the unbounded sum, is a next obligation. No claim is made for unrestricted t=1, no independent review or Lean formalization has been completed, and no new original-problem count is credited.
