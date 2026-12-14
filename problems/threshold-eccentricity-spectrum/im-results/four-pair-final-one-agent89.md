# Every four-pair threshold core ending in one vertex is determined

**Status:** author-level partial theorem, 14 December 2026, Agent 89.
The theorem below holds at arbitrary graph order. It is an additional
infinite family, not a solution of the unrestricted threshold problem.

## Theorem and the remaining case

Let \(G=K_t\vee\overline H\), where \(t\ge1\) and the canonical connected
threshold core has word

\[
0^a1^b0^c1^d0^e1^f0^g1,
\qquad a,b,c,d,e,f,g\ge1.
\]

Then the standard minimum-rule eccentricity spectrum determines \(G\)
among all connected threshold graphs.

The [four-pair endpoint theorem](four-pair-endpoint-rigidity-agent89.md)
already proves this for \(t\ge2\), and for \(a=1,t=1\). The all-order
[run-count theorem](cross-run-endpoints-agent89.md) excludes a competitor
with a different number of run pairs: the only possible unequal-pair
endpoints have final one lengths sixteen and two, and \(t=4\).
It remains to consider \(t=1,a\ge2\) and another four-pair core.
Write \(a',h'\) for its first zero and last one lengths. If \(h'=1\),
the common-final-endpoint theorem already gives equality. We exclude
\(h'\ge2\) below.

## 1. Only two endpoint patterns are possible

Write \(\ell=bcdefg>0\), and let \(\ell'\) be the competing interior
product. The endpoint invariants from the preceding note are

\[
E=(a-1)\ell=(a'-1)h'\ell',\qquad
J=(a+1)\ell=(a'+h')\ell'.
\tag{1}
\]

Since \(E>0\), \(a'\ge2\). Since \(E<J\),
\(a'(h'-1)<2h'\). For integers \(a',h'\ge2\), this permits only
\(a'=2\), or \((a',h')=(3,2)\). Substitution into (1) gives exactly

\[
\begin{array}{c|c|c|c}
\text{case}&a&a',h'&\ell'\\\hline
\mathrm I&a\ge3&(2,a-1)&\ell\\
\mathrm {II}&9&(3,2)&2\ell.
\end{array}
\tag{2}
\]

## 2. A determinant coefficient not previously used

Use the four-pair transfer notation from the endpoint note:

\[
\begin{aligned}
A&=1-4A_1p+16A_2p^2-64A_3p^3+256ah\ell p^4,\\
B&=-2Dp+8B_2p^2-32B_3p^3+128h\ell p^4,\\
C&=2S-8C_1p+32C_2p^2-128a\ell p^3,\\
E_0&=1-4Mp+16\ell_2p^2-64\ell p^3.
\end{aligned}
\]

Every run matrix has determinant one. The coefficient of \(p^6\) in
\(AE_0-BC\), divided by \(4096\ell\), therefore gives

\[
A_3+ah\ell_2-aB_3-hC_2=0.
\tag{3}
\]

This applies separately to the two cores; division is valid because
both interior products are positive.

For the original core, put

\[
\begin{aligned}
S&=a+c+e+g,&D&=b+d+f+1,\\
M&=bc+(b+d)e+(b+d+f)g,&
N&=b^2c+(b+d)^2e+(b+d+f)^2g,\\
Q&=4D+1,&H_0&=2D-1,\qquad k=H_0/(2Q),\\
T&=8(SD^2-2DM+N)-2DH_0+4(SD-M)-S+H_0(D-1),\\
K_0&=8(SD-2M)Q+32N+4SH_0-3H_0,\\
K&=K_0/(8Q),&\eta&=3T/(8Q^2).
\end{aligned}
\tag{4}
\]

The positivity proof in the endpoint note gives \(T>0\), hence
\(\eta>0\). For \(m=\ell_2'-\ell_2\), \(n=\ell'-\ell\), its
coefficient-difference identities at \(t=1\) give

\[
\Delta A_3=-\frac{n+Km}{Q}-\frac{3km}{4},\quad
\Delta B_3=-km,\quad
\Delta C_2=\frac{4(n+Km)}{Q},\quad
\Delta(h\ell)=\eta m-kn.
\tag{5}
\]

## 3. Excluding the unbounded endpoint branch

In case I, (2) and (5) imply
\(n=0\), \(m=(a-2)\ell/\eta>0\). Subtracting (3) for the original
core from its competitor's equation gives

\[
(a-2)(\ell_2+B_3-C_2)
+m\left[2(a-1)+\frac{5k}{4}-\frac{(4a-3)K}{Q}\right]=0.
\tag{6}
\]

Substitute \(m\), divide by \(a-2>0\), and clear the positive
denominators. The following explicit integer polynomial must vanish:

\[
R_1=-3T(\ell_2+B_3-C_2)
-\ell\{16(a-1)Q^2+5H_0Q-(4a-3)K_0\}.
\tag{7}
\]

The coefficients \(\ell_2,B_3,C_2\) here are obtained directly from
\(T_1L_gT_fL_eT_dL_cT_bL_a\), where
\(L_s=\left(\begin{smallmatrix}1&0\\2s&1\end{smallmatrix}\right)\)
and \(T_j=\left(\begin{smallmatrix}1&-2jp\\0&1\end{smallmatrix}\right)\).
Expand (7) after replacing \((a,b,c,d,e,f,g)\) by
\((A+3,B+1,C+1,D_0+1,E+1,F+1,G+1)\).
It has **1,312 nonzero coefficients, all positive**, with constant
**18,105** and smallest coefficient **128**. Thus \(R_1>0\) throughout
case I, a contradiction.

## 4. Excluding the exceptional endpoint branch

In case II, \(a=9\), \(n=\ell\),
\(m=(3+k)\ell/\eta>0\). The difference of (3) becomes

\[
-3\ell_2+6B_3-C_2-\frac{9\ell}{Q}
+m\left[6+\frac{9k}{4}-\frac{9K}{Q}\right]=0.
\tag{8}
\]

After substituting \(m\) and clearing denominators, the polynomial

\[
\begin{aligned}
R_2={}&-6TQ(-3\ell_2+6B_3-C_2)+54T\ell\\
&-(6Q+H_0)\ell(48Q^2+9H_0Q-9K_0),\qquad a=9,
\end{aligned}
\tag{9}
\]

must vanish. Shift each of \(b,c,d,e,f,g\) by one. The resulting
polynomial has **932 nonzero coefficients, all positive**, with constant
**7,529,232**. Therefore \(R_2>0\), another contradiction. This excludes
both possible unequal-final-endpoint branches and proves the theorem.
\(\square\)

## Exact certificate and scope

The [standalone checker](../sims/check_four_pair_final_one_agent89.py)
constructs the transfer matrix, verifies (3), verifies both cleared
coefficient differences, and compares every coefficient of (7) and (9)
with the [literal certificate](../sims/four_pair_final_one_certificate89.json).
It then checks positivity and the stated constants over the integers.
The certificate uses no numerical roots, graph-order cutoff, solver,
or general-purpose resultant routine. Both polynomials have degree ten.
The earlier two-parameter transfer reduction retains its separate
checker and proof obligations; this note adds the previously missing
\(t=1\) argument.
