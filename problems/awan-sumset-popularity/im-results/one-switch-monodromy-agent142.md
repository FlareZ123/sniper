# Arbitrary masks on one-switch mixed paths: all-height cubic exclusion by two-center degeneration

Agent142, 2026-12-15, Director issue #5406. Author-level analytic result; independent review requested. This complements the [one-tail](one-tail-mixed-irreducibility-agent142.md) and [same-side two-tail](two-tail-same-side-irreducibility-agent142.md) theorems. Unlike those results, neither the root nor either tail must be complete, and the two tails may retain opposite endpoint types.

## Theorem

Use the A97 mixed-ear six-coordinate frozen chart, with root p0,q0, root join bits e1,e2, and group-a/b triangle formula recorded in the one-tail theorem. Suppose the entire nonroot update word is a^ell b^t with ell,t>=1; by exchanging the two groups the mirror word is also covered. Every cutoff mask is arbitrary except the necessary d_i<=j_D,i (included incoming diagonal forces the D-slot join). Let G(T)=binom(h+n-T,n), n=k-1>=5, h>=1, and F be the signed frozen Euler polynomial minus any constant.

Then F has total degree n and has NO complex divisor of total degree three, uniformly in ell,t,h and the deficit. In particular every actual nonhorizontal proper-deficit cell with this group word has the sharp inherited frequency contribution. The result does not require the terminal tails to be matched or the central interval to be complete. It also covers a formal final switch if that switch is the only one in the entire word.

The proof in the nontrivial cases actually works for any real univariate G of degree n with nonzero leading coefficient, except that an isolated single G term uses the binomial monodromy theorem. It does not assert absolute irreducibility of the full level.

## 1. An exact separated affine section

Put p=p0, q=q0, P=p+ell q. In independent coordinates
\[
 A=Pa,\quad B=qa,\quad C=qb,\quad T=Pb,\quad Z=Pc,\quad W=qc,
\]
the left a-run has p_i=p+iq, 0<=i<=ell, p_i.a=A-(ell-i)B. Its D forms are p_{i-1}.a+C, its R forms are p_i.a, and its joins add W to D and subtract W from R. On the right b-run, the successive q_j=q+jP have q_j.b=C+jT; D_j=A+C+(j-1)T, R_j=C+jT, J_D=D_j-Z, J_R=R_j+Z.

Fix B=0 and fix A,C,Z as real affine parameters. Then the polynomial in W,T is separated:
\[
 F|_{\text{plane}}=P_{A,C,Z}(W)+H_{A,C,Z}(T).
\]
Up to constants in W, the left member is exactly
\[
 P_{A,C,Z}(W)=
 G(Z-(\ell+1)W)-e_1G(C+Z-\ell W)
 -xG(A+C+W)-vG(A-W),                                  \tag{1}
\]
where x is the number of retained left D-slot joins and v=e_2 plus the number of retained left R-slot joins. The root tip gives the first term, the root J1 the second, and the root J2 is combined in the last. All left positive singleton and diagonal terms are W-independent because B=0. The right member is
\[
 H_{A,C,Z}(T)=\sum_{j=1}^t[
 G(C+jT)+d_jG(A+C+(j-1)T)
 -j_{D,j}G(A+C+(j-1)T-Z)-j_{R,j}G(C+jT+Z)]
\]
up to a parameter-dependent constant. All these are literal polynomial identities, not re-evaluations of the sign or cutoff chamber.

Write g_n for the leading coefficient of G. The degree-n W coefficient in (1) is nonzero for every parameter choice, by the strict inequality
\[
 (\ell+1)^n > \ell^n+\ell+(\ell+1)
\]
for ell>=1,n>=3, and the bounds e1<=1,x<=ell,v<=ell+1. Thus the affine plane retains degree n.

The right member is nonconstant for generic A,C,Z. Indeed, divide its coefficient of T^n by g_n; the result is
\[
 L=\sum_j(1-j_{R,j})j^n +\sum_j(d_j-j_{D,j})(j-1)^n.
\]
If there is any unmatched D slot at j>=2, the coefficient of A in the coefficient of T^(n-1), divided by n g_n, is the strictly negative sum \(\sum_j(d_j-j_{D,j})(j-1)^{n-1}\). If there is none, L is nonnegative, and is positive unless all R slots are retained. In the latter case the coefficient of Z in the T^(n-1) coefficient, divided by n g_n, is
\[
 \sum_j j_{D,j}(j-1)^{n-1}-\sum_j j^{n-1}<0.
\]
Therefore the locus of parameters where H is constant is a proper real algebraic subset. This uses only d<=j_D, and not any global mask monotonicity.

## 2. A two-center degeneration of the left member

Choose a real parameter L_0 tending to positive infinity, set Z=L_0, A=a_0 L_0, C=c_0 L_0, and rescale W=L_0 w. After division by g_n L_0^n the left polynomial converges coefficientwise, up to constants, to
\[
 (1-(\ell+1)w)^n-e_1(1+c_0-\ell w)^n
     -x(a_0+c_0+w)^n-v(a_0-w)^n.                       \tag{2}
\]
Its W-centers (zeroes of the individual affine linear arguments) are respectively
\[
 \frac1{\ell+1},\quad \frac{1+c_0}{\ell},\quad
 -a_0-c_0,\quad a_0.
\]
We now select a_0,c_0 so that (2) is a sum of exactly two nonzero weighted nth powers at distinct centers, except in the immediate single-binomial case.

First take \(a_0=1/(\ell+2)\), \(c_0=-2/(\ell+2)\). The last three centers coincide at \(1/(\ell+2)\), different from the first. Their combined coefficient in the centered monic powers is
\[
 b_*=-e_1(-\ell)^n-x-v(-1)^n.
\]
If b_*!=0, this is the desired two-center polynomial; its degree n leading coefficient is nonzero by the dominance inequality above. If e1=x=v=0 then (1) is already a single binomial up to affine transformation and additive constant, so use A60's binomial monodromy.

The only other possibility b_*=0 is odd n, with x=e1 ell^n+v:
- if e1=0, then x=v>0. Take a_0=1/(ell+1), c_0=0. The last center equals the root tip center and the D-slot center is its negative, distinct. The combined tip and R coefficient is \(-(\ell+1)^n+v\ne0\), and the D coefficient is -x!=0.
- if e1=1, necessarily ell=1, x=1, v=0 (since x<=ell and n>=3). Choose c_0=-1/2, a_0=1. The J1 center equals the tip center 1/2, while the D center is -1/2. Their coefficients are \(-2^n+1\) and -1, both nonzero.

This exhausts the exceptional cancellations and always produces the two-center degeneration (or the immediate single binomial).

## 3. Monodromy persists sufficiently for cubic exclusion

We recall the precise useful fact from [A66's separated critical-value theorem](separated-critical-lifting-agent66.md). For real nonzero coefficients a,b, the polynomial a w^n+b(w+1)^n of degree n has simple critical points, every critical value attained at most twice, and at least one critical value attained once. One direct proof uses z=w/(w+1): its critical points correspond to the n-1 roots of z^(n-1)=-b/a, all simple, z!=1. Critical values are b/(1-z)^(n-1); equality implies equal distance from z to 1, hence at most two points on their common circle, a conjugate pair. A real root z gives a singleton. If there are no real roots, n-1 is even and -b/a<0; choosing the root with argument pi-pi/(n-1) makes (1-z)^(n-1) nonreal (the argument of 1-z lies strictly between -pi/(n-1) and 0), so this conjugate pair has different critical values. A singleton again exists.

These properties persist sufficiently under real coefficient perturbation: the simple critical points move continuously, and disjoint neighborhoods of the distinct critical values at the limit ensure that no cluster of more than two forms and the singleton remains. Apply this to (2) and the large finite L_0 polynomial (1). There is a nonempty open set of real affine parameters A,C,Z for which the left member has these properties. Intersect it with the complement of the proper algebraic set on which H is constant. In the single-binomial case, choose parameters directly from that complement. Thus we obtain one affine section with degree-n left member, nonconstant right member of degree <=n, and the indicated monodromy.

For completeness, the monodromy implication is as follows. A degree-n polynomial with simple critical points and critical-value multiplicities <=2 cannot decompose with inner degree >=3, because each critical point of the outer polynomial would have that many distinct critical preimages. An inner quadratic would make the polynomial even about a center. If n is odd or no such center exists, the polynomial is indecomposable and its monodromy primitive (via the usual intermediate field/block correspondence and Luroth's theorem). A singleton critical value supplies a transposition, so the primitive group is S_n. If the polynomial is even about a center, write it as Q((w-c)^2); Q has simple critical points and distinct critical values, none equal Q(0), by the same multiplicity condition. The block permutation group is S_(n/2), the branch over Q(0) swaps one opposite pair, and conjugation supplies all pair swaps. Its monodromy is C2 wr S_(n/2). The single-binomial case has the same groups by [A60](private-binomial-monodromy-agent60.md).

For either group every orbit of a three-element root subset has size >n when n>=5: binom(n,3) for S_n; for the wreath product with m=n/2 the sizes are 8 binom(m,3) or 2m(m-1). The splitting-field group after base change through the other separated member H(T) has index at most deg H<=n. A degree-three divisor would give an invariant three-root subset, whose orbit could not exceed the index. This contradicts the sizes above. The total degree of a divisor equals its W-degree on the section because the pure W^n term is nonzero. Finally the section retains total degree n, so any full cubic divisor would retain its degree there. The theorem follows.

## 4. Scope and counting

This handles arbitrarily long opposite-type terminal runs with **one switch in the entire word**, even when both tails and the root are incomplete, no middle height assumption. The proof uses a genuine finite affine specialization and perturbation argument; it does not assert that a random specialization works, nor assume a generic monodromy group without proving the two-center degeneration.

The actual Farey transfer chart is inherited from [A97](mixed-ear-private-variable-agent97.md). In conjunction with [A138's nonhorizontal summation](horizontal-slope-pivot-agent138.md) and the established noncubic factor bounds, the covered k>=6 population has prescribed-deficit frequency O_(k,eps)(q^(k-2) h^(2k-6+eps)). The remaining opposite-tail words with a switched complete middle, and various terminal bookkeeping switches, are not asserted here. No full Q1 exponent or original-problem count change. Independent review requested, particularly of the precise geometric word scope and the critical-value perturbation.
