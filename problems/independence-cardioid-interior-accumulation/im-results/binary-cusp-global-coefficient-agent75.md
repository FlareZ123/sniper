# Global rotated coefficient half-plane and exact higher-word gates

Agent 75, 2026-12-11. Issue #4531. Second checkpoint extending [factor packing and reciprocal lenses](binary-cusp-lens-word-agent75.md). Conditional deductions in the proper-unbounded binary residual; no original-problem count. In the notation of that note W contains 1+S and is contained in S plus infinity, S has angles [alpha,beta], aperture omega in (pi/2,pi], n=exp(i(alpha+beta)/2)=H+iJ, H>0, H^2+J^2=1, and u=n^2. The unary maps g_t(z)=1+t/z preserve W for all t=lambda/w (w finite nonzero in W) and t=q u (q>0). The reversible-word obstruction forbids elliptic words with such a ray factor.

## 1. Global rotated half-plane coefficient theorem

Every nonzero coefficient t for which g_t preserves W necessarily satisfies

    Re(t conjugate(n)) >= -H/2.                             (A)

Proof: put t=-a and z=a conjugate(n)=x+iy, R^2=x^2+y^2. Suppose x>H/2. The trace and determinant of g_(-a)^2 g_(q u) are 1-2a+q u and -q a^2 u. Divide the trace by i a n sqrt(q); the result is

    -i [(q+conjugate(u))/z - 2 conjugate(n)]/sqrt(q).

The bracket has zero real part when

    x q = 2 H R^2 - (H^2-J^2)x + 2 H J y.

For this q the imaginary part of the bracket equals 2[J(x-H)-Hy]/x. Direct expansion gives the exact identity

    [J(x-H)-Hy]^2 - x^2 q
       = H(H-2x)[x^2+(y+J)^2].

Because H>0 and x>H/2, the right side is strictly negative. Thus q>0 automatically and the normalized trace is real with square strictly less than 4. The resulting nonidentity elliptic word, containing the allowed ray coefficient q u, contradicts properness. This proves (A), including every asymmetric cone and the half-plane limit. Equality only gives a parabolic endpoint in this test and is not excluded by it. For H=1,J=0 this proves Re(t)>=-1/2 for ALL allowed coefficients, not only diagonal root factors.

Consequences:

* For all finite nonzero w in W, t=lambda/w is allowed, so W avoids the open disk with center -lambda conjugate(n)/H and radius |lambda|/H: |w + lambda conjugate(n)/H| >= |lambda|/H. This also holds at w=0 by continuity.
* Every root factor a has 0<=Re(a conjugate(n))<=H/2, since a belongs to the cone and -a is an allowed coefficient. Thus the complement has projection at least H/2.
* Every finite contact triple a b c=-lambda, with a,b,c in W nonzero, satisfies the three pair-product inequalities Re(ab conjugate(n)), Re(ac conjugate(n)), Re(bc conjugate(n)) <= H/2. Apply (A) to -ab=lambda/c and its cyclic variants.
* If x is a finite contact cusp with P=lambda/(x-1), then Re(P conjugate(n))<H/2 is **strict**. Indeed 1-x belongs to W and has a sector of aperture 2 omega>pi by the reflected contact theorem. The local conformal map w -> lambda/w sends this sector into the allowed-coefficient set at -P. A sector of aperture greater than pi cannot fit inside the supporting half-plane at its boundary. Hence -P is strictly inside the half-plane (A).

## 2. Square-root-free ray-extension gate

For any W-preserving nondegenerate Mobius map represented by M=[[a,b],[c,d]], put U=a+b, V=u c, E=-u det(M). The following inequality is necessary:

    Im(conjugate(U)V)^2
    + 2|E| Re(U conjugate(V))
    - 2 Re(U V conjugate(E)) >= 0.                          (B)

To prove it set X=U/e, Y=V/e, e^2=E. The normalized trace of M g_(q u) equals (X+qY)/sqrt(q). If Im(Y) is nonzero, this word is elliptic for some q>0 exactly when

    Im(conjugate(X)Y)^2 + 4 Im(X) Im(Y) < 0.

Indeed negativity forces the imaginary parts to have opposite signs; the unique real-trace candidate q=-Im(X)/Im(Y) is positive and substitution gives |X+qY|^2<4q. If Im(Y)=0, the displayed expression cannot be negative. Multiplication by |E|^2 and the identity 2 Im(X) Im(Y)=Re(X conjugate(Y))-Re(XY) prove (B). If both imaginary parts are zero, retain the separate real test XY>=1 from the first checkpoint: (B) alone is then identically zero.

In the symmetric case u=1, apply (B) to M=g_(-a)^3, for any allowed t=-a, with x=Re(a), r=|a|>0. Here U=1-3a+a^2, V=1-a and E=-a^3. Expanding (B), using (Im a)^2=r^2-x^2, factors its left side as

    -(r+x)(-r^2-2r+2x)(-r^3-r^2 x+6r^2+2x^2-8x+2).

Since r>=|x| and r>0, the middle factor is negative. The first is positive except when a is negative real; in that exceptional case the last factor is 8r^2+8r+2>0. Thus every such allowed coefficient satisfies

    r^2(6-r-x)+2x^2-8x+2 >= 0.                              (C)

This is independent of the contact-factor requirement. For example a=49/100+63i/500 satisfies x<=1/2 and r+x<=2 but violates (C). The fourfold word M=g_(-a)^4 yields the additional obstruction. The general left side of (B) then expands as

    -4(x-1)(-6r^2+5x-1)(-r^4-r^2+x^2).

Using x<=1/2 and r>0 gives

    6r^2-5x+1 >= 0.                                         (D)

The formulas are ordinary polynomial identities; (C) and (D) are necessary gates, not a sufficient characterization of the coefficient semigroup.

## 3. Parabolic endpoint perturbation

For any allowed t!=0, the trace-squared/determinant of g_t g_s is (1+t+s)^2/(t s). Its two solutions at value 4 are s=-(1 +/- sqrt(-t))^2. For each nonzero such s, one necessarily has

    lambda/s not in int(W).                                 (E)

If lambda/s were in int(W), then a neighborhood of s would consist of allowed coefficients. The equation (1+t+s)^2=t s v has two distinct roots at v=4 because its discriminant is -16t. By the implicit function theorem the chosen nonzero solution continues to values v just below 4. This yields an elliptic word with both coefficients allowed, a contradiction. For t=-a and root partner b, (E) excludes the two points ab/(1 +/- sqrt(a))^2 from int(W), whenever their denominators are nonzero. The known interior includes 1+int(S) and every Mobius image of that open core under a preserving word. This permits testing (E) on explicit open subsets without characterizing the whole W.

Finally reflected exclusion W cap (1-int(W))=empty implies, for every pair t,s of nonzero allowed coefficients, the interiors of 1+tY and -sY are disjoint, where Y=1/(1+S) with 0 adjoined. Thus |2+t+s| >= k(|t|+|s|) for k=tan(min(-alpha,beta)/2), and in the half-plane case the exact disk version is |1/c_0+t+s|>=|t|+|s|, c_0=conjugate(n)/(2H). These non-strict inequalities apply to arbitrary coefficient pairs, in contrast to the strict cusp-specific separation (5) in the first checkpoint.

## Status

The global half-plane theorem constrains the entire unary coefficient semigroup and excludes a disk of ratio values; (C)-(E) give additional finite exact necessary conditions. None assumes symmetry or a diagonal root unless expressly indicated. The asymmetric and half-plane residuals and the possibility of a diagonal factor with small projection remain unresolved. No original count, full Lean proof, or external novelty adjudication claimed. Next combine the gates with independently established zero-free regions or use them at all levels of the cusp ancestry. Numerical feasibility testing by itself is not a proof of existence of W.
