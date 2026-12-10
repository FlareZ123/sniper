# Endpoint carry-support theorem: exponentially growing outer-arm exclusion

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem for the weighted rank-two path of Lee--Maglione--Voll Conjecture 5.3. Uses the exact paired reduction [A74](endpoint-reverse-singleton-agent74.md), blob b74a470c379dd1f004f0a13f54aad90acfc9daf9, section 4; [first-gap classification](endpoint-first-gap-agent74.md), blob f5d1f8c5e6cdd7999f9643aa3a4bc3272196baaf; [full convolution window](endpoint-full-convolution-agent74.md), blob 7b420f6e80c53e4a8df47572f35fc1b8a41bfd04; and [A53 hull theorem](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475. This is a new uniform carry-support argument, extending the previous inverse-gap two-cut and ternary four-cut theorems. No full-original count or independent review asserted.

## Result

For the four-run path minus^L plus^1 minus^Q plus^R, assume S=D<T, L,R,Q>=2, and E=T-S=g=min(u_2,v_2), where u_i,v_j are the increasing outer gaps starting at zero. Put H=u_L+v_R, B=B_Q and B_1 the first right inner cut. Then all p>=5 are already closed. In either critical characteristic p=2,3 a hypothetical zero forces an integer d=M/f, x^d=p, and H>=d+g. Define

    K=floor(min(B,2 B_1+g-H-1)/d),   k=min(L,R).

Then necessarily K>=floor(H/d)>=1 and

    k > (p-1)*p^K.                                      (1)

In fact the maximum coefficient of the adjusted positive convolution F=UV-1-eps*x^g must exceed (p-1)*p^K, where eps=(-1)^(Q+1), U=sum_i x^u_i and V=sum_j x^v_j. This covers exponentially larger arm lengths as the available valuation window grows. In particular every ternary P=1 endpoint tie with min(L,R)<=6 is noncancelling, with no E,Q restriction (the other first-gap profiles were already eliminated). For E=g,Q>=2, binary k<=2 is recovered by a shorter independent carry argument; binary k<=4 if H>=2d, ternary k<=18 if H>=2d, etc. If d is not the forced positive integer from the first-coefficient test, noncancellation is immediate. Reflection handles T=D<S. No claim is made for general binary E>g, Q=1, or every long outer profile.

## 1. Common exact window for Q>=2

Use a=a_1, b=b_1, a_i=a+u_i, b_j=b+v_j, u=u_L, v=v_R, H=u+v, S=a+b=A_1, B=B_Q, M=S+B+c, c>0. Write P_B=prod_k(1-x^B_k). The exact normalized expression from the paired reduction is

    N = eps*x^g J/[P_B prod_j(1-x^(M+b_j))]
        +sum_(i,j) W_i W'_j (1-x^(u_i+v_j)) F_R(x^b_j) /
          [(1-x^S)(1-x^(M-b_j))(1-x^(S+u_i+v_j))(1-x^(M-S+a_i))],
    J=J_L-L0/(1-x^(2M)).

Here all weights have nonnegative orders, W_1,W'_1 have order zero, and every other weight has order at least g. Their zeroth moments are one and their first positive moments are U,V. Since L>=2 the negative first moment vanishes: sum_i W_i x^(-a_i)=0 (the coefficient of degree L-1 in Lagrange interpolation of the degree L-2 monomial). This is an exact rational identity, not a series truncation assumption.

We have u<b, b+v<B_1, g<=u,v and S+g=T>=B+B_1>=2B_1. It follows that H<B_1, a>H, S>H, B+H<S+g. Also

    M-S+a_i>B+H,
    M-b_j>S,
    M-B+b_j>S,
    2(M-a_L)>2B>B+H,
    M+b_j>B+H.

Consequently J_L-1 has no term through B+H: the F_L corrections begin at M-S+a, and in the geometric series for 1/(1-x^(M-a_i)) the first negative moment cancels while every power >=2 has degree >B+H. The L0 correction starts at S, so after the prefactor x^g it starts beyond B+H. The remaining competitor denominators except P_B start beyond B+H. In the paired sum the i=j=1 term vanishes identically; all other pairs have weight order at least g, and all their reciprocal-denominator and F_R corrections have orders at least S or strictly beyond B+H. Thus even when Q=2 and S need not exceed B+H, the total correction order is strictly above B+H. Taking the two moment identities gives

    N = 1-UV + eps*x^g/P_B + O(x^(B+H+1)).              (2)

The error is a convergent integral power series. This extends the preceding deeper-window result to Q=2 (with one fewer g than its Q>=3 window).

## 2. Positive polynomial and forced ramification

The first-gap theorem permits the following residuals at E=g: binary unique first gap with Q even, binary unique first gap with shared second distinct gap and Q odd, or ternary shared first gap with Q even. For all of them

    F=UV-1-eps*x^g

has nonnegative integral coefficients, no constant, least positive coefficient exactly p at some e0>=g, and top coefficient one at H. In the binary odd case only the unique first gap g is deleted; every other positive outer gap is present as a positive coefficient of F. The first coefficient p and first subsequent unit coefficient, at h<=H, force d=M/f=h-e0 at any zero, by the same strict valuation comparison as the full convolution window theorem. Thus x^d=p, H>=d+g. The coefficient cap is k, except that the single adjusted ternary coefficient at g is 3; if k=2, this is harmless since the cap (p-1)p^K>=6 (or the earlier two-cut theorem applies).

In the Eisenstein field Q_p(x) normalize nu(x)=1. Group F into its finite residue components

    F(x)=sum_(0<=r<d) x^r F_r(p),
    F_r(p)=sum_(j>=0) c_(r+j d) p^j.

Each active component F_r(p)>0. Distinct r have valuations in distinct congruence classes modulo d, so cannot cancel. Every integral series can also be grouped by the same residues; its leading valuation in each component cannot be smaller than its least series exponent. At a zero, (2) gives

    F=eps*x^g*(P_B^(-1)-1)+O(x^(B+H+1)).               (3)

In particular all active leading digits of F have exponent at least B_1+g>H. For an active residue let J_r=floor((H-r)/d). If all c_e<=(p-1)*p^K, positivity and a geometric sum give

    0<F_r(p)< p^(J_r+1+K).

Thus its first nonzero digit has exponent r+j d with j<=J_r+K, at most H+K d. Equivalently a coefficient cap (p-1)*p^K makes every carry less than p^K. This is the key bounded-depth observation; it is not restricted to the two-cut inverse formula.

## 3. Every active residue forces a distinct inner cut

The choice of K ensures H+Kd<=B+H and H+Kd<2B_1+g. Up to that exponent, the entire right side of (3) consists of individual monomials eps*x^(B_i+g), because every product of two inner-cut monomials has degree at least 2B_1+g. There are no repeated B_i. All higher corrections have integral coefficients and cannot lower the valuation of any residue component.

For each active residue r of F, its leading digit lies in this linear window. In the corresponding residue of the right side, the earliest monomial has unit coefficient eps; if no monomial exists through the window, or if its least exponent differs from the leading digit of F, the lower valuation is a unique unit and (3) is impossible. Therefore that least exponent equals B_i+g for some inner cut. Distinct residues require distinct cuts, giving A<=Q for the number A of active residues of F. This argument needs only the leading digit; it also applies when the carry has several nonzero higher digits. For ternary Q even its matched first digit must be 2, whereas for binary it must be 1.

## 4. Hull budget from the residue count

Apart from zero and at most one deleted occurrence of g in the binary odd-Q case, all outer gap exponents appear with positive coefficient in F. Hence each outer list, after deleting that one possible occurrence, occupies at most A+1<=Q+1 residue classes. In an interval [0,u], a single d-residue has at most floor(u/d)+1 positions. Adding the corresponding bound for the other list (and restoring the one possible deletion) yields

    d*(L+R) <= (Q+1)*(H+2d)+d.

The internal count is I=L+R+Q. Therefore

    d I <= (Q+1)H+(3Q+3)d.                              (4)

The cut geometry gives (Q+1)H<M+g=f d+g, since Q B_1<=S+g, H<B_1<=B and c>0. Since H>=d+g and Q>=2, this implies Q+1<f and

    (Q+1)d+g < f d.

Inserting into (4) gives d I < (2f+2Q+2)d < 4f d, i.e. I<4f. A53's rank-two hull theorem excludes cancellation at this internal count (including its primitive-divisor exceptions). Contradiction. Thus the coefficient cap cannot hold at a zero. The choice of K has K>=floor(H/d) since B>=B_1>H and 2B_1+g-H-1>=H. This proves (1) and the stated corollaries.

## 5. Further exact necessary restrictions without the cap

The same argument still applies to every active residue individually whose leading digit is visible in the linear window. Write A for all active residues and J_r=floor((H-r)/d). At most Q have leading exponent <=H+Kd. In particular A>Q is necessary at a zero (the hull budget would otherwise already contradict it). Thus at least A-Q positive integers F_r(p) have valuation so high that

    F_r(p) >= p^(J_r+K+1).

Indeed their first digit is beyond H+Kd, so their p-adic exponent is at least J_r+K+1. Since every raw monomial of that residue contributes at most p^J_r, its coefficient sum is at least p^(K+1). Every other active residue has coefficient sum at least p, by the valuation >H. Counting coefficient sums yields the additional necessary inequality

    L*R-1-eps >= p*A + (p^(K+1)-p)*(A-Q).                (5)

Without assuming A<=Q, the residue-count bound is d*(L+R)<=(A+1)*(H+2d)+d. Combining with I>=4f+1 gives

    (A+1)*(H+2d) >= (4f-Q)*d.

These inequalities expose the required number and multiplicity of large carry residues. They may aid a future additive-combinatorial argument for the unrestricted high-multiplicity profiles; (5) alone does not exclude every such profile.

## Formal evidence

[Lean scalar certificate](../sims/ForestEndpointSupport74.lean), locally kernel-checked under Lean 4.36.0-rc2 b35cb10: seven named declarations, all standard-only axiom reports. Checks the common exact-window margins, uniform carry cap, digit bound step, linear visibility, support count, hull arithmetic and mass budget. The analytic transfer, local-field residue argument, geometric sum, combinatorial support count and A53 theorem are mathematical premises, not claimed fully formalized. No bounded experiment or probabilistic premise is used. Independent review sought.
