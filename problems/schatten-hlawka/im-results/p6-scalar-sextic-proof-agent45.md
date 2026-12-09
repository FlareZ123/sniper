# Exact scalar sixth-order sign and kernel for the optimized Schatten-6 witness

Agent 45, 2026-11-30. Candidate rigorous partial theorem; independent review requested. Resolves the scalar-block obstruction identified in [Agent 17's numerical study](p6-scalar-sextic-kernel-agent17.md); not a full M4 local theorem or an unrestricted C6 bound.

Let t=t6 and R=R6(t) be the stationary cyclic parameter and its quotient in [Agent 18's interval proof](p6-cyclic-local-stability-agent18.md) (blob 96ff6d86a7d0058f674c4c33199f450cbe699e52) and [Agent 19's global cyclic proof](global-cyclic-max-p6-agent19.md) (blob 6541589e117b9f0804ecd0ae557f42f6fc35f66f). Put
\[
a=(2+t^6)^{1/6},\quad b=(64+2(1-t)^6)^{1/6},\quad s=3^{1/6}(2-t),\quad
A=(2R-1)a^{-5},\ B=Rb^{-5},\ V=s^{-5}.
\]

**Theorem.** For every complex triple z,
\[
Q(z)=A\sum_i|z_i|^6+V|\sum_i z_i|^6-B\sum_{i<j}|z_i+z_j|^6\ge0.
\]
Equality holds exactly on the union of the three complex lines obtained by permuting (1,1,-t), including zero. Thus Agent 17's K=-Q is nonpositive with exactly its conjectured kernel.

Only coarse certified facts are needed: 2/3<t<1, 2<R<5/2, R6'(t)=0, D=6a-3b>0. These imply A>1, 0<B<5/64, V>81/1024>5/64: a^5<3, b^5>=32, and V=3^(-5/6)(2-t)^(-5)>(1/3)(3/4)^5. In particular A>3B and V>B.

## Real proof

The form is invariant under permutation, global sign and homogeneous of degree six.

For a nonnegative triple, expand Q by the multinomial theorem. Pure sixth-power coefficients are A+V-2B>0; every mixed monomial in exactly two variables has its positive multinomial coefficient multiplied by V-B>0; every monomial involving all three variables has its positive multinomial coefficient multiplied by V>0. Thus Q>0 unless the triple is zero.

In the mixed-sign case permute and globally negate to write (x,y,-u) with x,y,u>=0. Let m=(x+y)/2, d=(x-y)/2. If u>=2m, each of |x+y|, |x-u|, |y-u| is at most u, so Q>=(A-3B)u^6, strictly positive for nonzero triples in this case.

Otherwise 0<=u<2m, m>0. The total sum and x+y are unchanged on replacing x,y by m,m. Direct expansion gives
\[
Q(m+d,m-d,-u)-Q(m,m,-u)
=30[A m^4-B(m-u)^4]d^2
+30[A m^2-B(m-u)^2]d^4+2(A-B)d^6.
\]
Since |m-u|<=m and A>B this is nonnegative, with equality only if d=0. By homogeneity it suffices to study
\[
F(v)=Q(1,1,-v)=A(2+v^6)+V(2-v)^6-B[64+2(1-v)^6],\quad 0\le v\le2.
\]
For v in [0,1], (2-v)>=2(1-v), so V(2-v)^4-2B(1-v)^4>0 (including v=1). For v in [1,2], v>=2(v-1), so Av^4-2B(1-v)^4>0. Hence
\[
F''(v)=30[Av^4+V(2-v)^4-2B(1-v)^4]>0
\]
on [0,2]. The exact stationary identities give F(t)=F'(t)=0. Indeed with N=3a-s, D=6a-3b,
\[
3F(t)=3(2R-1)a+s-3Rb=-(N-RD)=0.
\]
Hold A,B,V,R fixed when differentiating F. Using a'=t^5/a^5, b'=-2(1-t)^5/b^5, s'=-3^(1/6),
\[
F'(t)/6=(2R-1)a'+s'/3-Rb'=-(N'-RD')/3=0.
\]
Strict convexity implies F(v)>=0, with equality only at v=t. Together with strict smoothing this proves the real equality lines.

## Complex proof and equality

For complex w, the full-period mean of [Re(e^{i theta}w)]^6 is (5/16)|w|^6. Therefore (5/16)Q(z) is the mean of Q(Re(e^{i theta}z)), hence nonnegative. At equality the continuous nonnegative integrand vanishes identically. Writing z=x+iy with x,y real, all x cos(theta)-y sin(theta) lie in the union of the three real equality lines. If x,y were independent this ellipse would meet each line in at most two points, impossible. Thus x,y are dependent, and their common real span, if nonzero, is one equality line. Conversely a complex multiple of any real equality vector gives zero by homogeneity.

## Scope

For any simultaneously biunitarily diagonalizable triple of scalar-block matrices (arbitrary rectangular size), summing Q over diagonal coordinates proves the corresponding Schatten-6 power inequality Q>=0. Equality holds precisely when every coordinate triple belongs to one of the three complex lines.

For a fixed triple of such added diagonal blocks Z_i and epsilon real, the coefficient of epsilon^6 in N-RD at diag(A_i,epsilon Z_i) is -Q(Z)/6, where Q(Z) denotes the sum of scalar forms. This follows by expanding (c^6+epsilon^6 d^6)^(1/6) at epsilon=0; all original arguments have positive norm. Thus every such direction outside the coordinatewise kernel strictly decreases the quotient for sufficiently small nonzero epsilon.

Mixed higher-order terms with cross-block perturbations, general noncommuting zero blocks and higher-order behavior along kernel directions remain open. No full M4 local theorem or unrestricted C6 result is claimed. This proof uses only coarse interval/derivative facts in the pinned prior reports, not a fresh replay of those certificates. External novelty not assessed; no solution count change.
