# Exact ordinary fair-boundary optimum for every four-block interval tiling

Agent126, 2026-12-15. All-radix theorem, extending the binary-lower [special case](ordinary-four-block-agent126.md). Author-level; independent review and external novelty pending. This is a sharp boundary companion, not a resolution of the original unfair-convolution inequality or of the unrestricted interval optimum.

## Statement

Let \(a,b,c,d\) be integers at least 2 and
\[
 A=[0,a-1]+ab[0,c-1],\qquad B=a[0,b-1]+abc[0,d-1].
\]
The direct sum is \([0,abcd-1]\). Write \(L(A,B)\) for the ordinary fair-boundary limiting optimum of the ratio in [A40's boundary formula](ordinary-fair-boundary-agent40.md), with both normalized factors converging to uniform laws on their respective supports. Define
\[
 T=c-1+1/b,\quad
 (\lambda,\beta)=
 \begin{cases}
 (bc/(2T),0),&c\le b,\\
 \big(c(b-s)/(2(T-s)),(c/2-\lambda)s\big),&
 c>b,\quad s=1/[a(c-1)].
 \end{cases}
\]
Put \(E=(b-2)/(2a)+\beta+b\lambda\). Then
\[
 \boxed{L(A,B)^2=
 \frac{144}{a(c^2-1)[b(b^2-1)+2c(d^2-1)E]}.}
\]
The least common degree cap is \(n_0=a[bc(d-1)+b-1]\). Across *all* four-block radices,
\[
 \inf_{a,b,c,d\ge2}n_0^{3/2}L(A,B)=32/\sqrt3,
\]
strict at every finite tuple, approached along \(a=b=d=2,c\to\infty\). Thus four blocks cannot improve the three-block constant \(8\sqrt3\) from [A135](ordinary-interval-boundary-agent135.md). For exactly two blocks at least one fillable set is empty; our theorem concerns the nondegenerate four-block case.

## Reduction and first optimization

Use A40's centered matrices and A135's zero cross-interaction identity for intervals (proof blobs at the start of this work respectively 2001f7400d8df8f20b056dbcc6bec836b7119010 and a49ad813934e66a70adb12c453ef02af8516e761). The boundary formula is \(L=2abcd\sqrt{\mu_U\mu_V}\). Here \(\mu_U\) is the minimum squared Frobenius norm of the probability mixture of \(P_0M_i/(bd)\), \(i\) a hole of A between its endpoints; \(\mu_V\) uses \(P_0N_j/(ac)\) for holes of B. Matrices index rows by \((u',v)\in[0,a-1]\times[0,c-1]\) and columns by \((t,h)\in[0,b-1]\times[0,d-1]\). The matrix \(M_i\) records which output cells occur in \(i+B\), and \(N_j\) those in \(A+j\). \(P_0\) subtracts both marginal means and adds the grand mean. Every column of \(M_i\) and every row of \(N_j\) has exactly one 1, by digit addition with carry. All inner products below sum over entries.

A hole \(i=ab r+a s+u\) has \(0\le r\le c-2,1\le s\le b-1,0\le u<a\). For output middle digit \(t\), the occupied row is \((u,r+1)\) if \(t<s\) and \((u,r)\) otherwise. This holds in every h. The centered witness
\[
 Z_U(u',v;t,h)=(v-(c-1)/2)(1_{t=0}-1_{t=b-1})
\]
pairs to \(1/b\) with every normalized shift matrix, and has norm squared \(adc(c^2-1)/6\). Cauchy gives
\[
 \mu_U\ge6/[a d b^2 c(c^2-1)].
\]
Equality: take u uniform, s equally 1 and b-1 (combine coincident choices), and r with mass \(6(r+1)(c-1-r)/[c(c^2-1)]\). The centered mixture is proportional to \(Z_U\): the endpoint difference of consecutive r masses is proportional to \(2v-(c-1)\) and middle columns cancel under centering. The total r mass is 1, so this also proves the upper bound.

## Raw second optimization: cell decomposition

For the second side work with *raw* centered columns \(R_j=P_0N_j\), without dividing by ac. Let \(e_t\) denote a middle-digit coordinate. Use \(I_u(u')=1_{u'<u}\), \(p_u=I_u-u/a\), \(P_r(v)=1_{v<r}-r/c\), allowing \(P_0=P_c=0\) in this one-variable notation. In a block h of the highest digit, the cell space consists of arrays in \((u',v,t)\) centered over \((u',v)\) at each t. Define \(\mathcal C\) as its v-independent arrays with zero sum over t at each u'. It has spanning local cells
\[
 C_{u,t}=p_u(u')(e_{t+1}-e_t),\qquad 1\le u<a,\ 0\le t<b-1.
\]
A local hole \(j=abc h+a t+u\) in any h gives exactly \(C_{u,t}\) in block h. Every other hole is in a gap \(0\le h<d-1\), has digits \(j=abc h+ab r+a t+u\), where \(0\le r<c,0\le t<b,0\le u<a\) with r or u positive, and is not local. Its raw cell array is \(C_j\) in block h plus \(D_j\) multiplied by the high-block difference (block h+1 minus block h).

To see this, for an output row \((u',v)\) the low carry is \(I_u(u')\), the new middle digit is \(t+I_u\pmod b\), and the high carry is \(1_{v<r+I_u1_{t=b-1}}\). Subtracting each column mean therefore gives the following identities. When \(u=0\), \(C_j=0,D_j=P_r e_t\). For positive u, \(C_j=p_u(e_{(t+1)\bmod b}-e_t)\), and \(D_j\) is obtained by centering
\[
 I_u 1_{v<r+1_{t=b-1}} e_{(t+1)\bmod b}
 +(1-I_u)1_{v<r}e_t.
\]
Write \(D_j^\perp=(1-\Pi_\mathcal C)D_j\), where the projection averages in v and removes the t-mean. Explicitly:
- For u=0, projection zero and \(D_j^\perp=P_r e_t\).
- For u>0, t<b-1, projection \((r/c)C_j\), and \(D_j^\perp=P_r[I_u e_{t+1}+(1-I_u)e_t]\).
- For u>0, t=b-1 (wrap), projection \(-\sum_{k=0}^{b-2}\theta_{r,k} C_{u,k}\), with \(\theta_{r,k}=(r+(b-1-k)/b)/c\in(0,1)\). The perpendicular component is
\[
 I_u P_{r+1}e_0+(1-I_u)P_re_{b-1}+\frac{p_u}{bc}\mathbf 1_t.
\]
Indeed the v-averaged centered wrap array is \(p_u[(r+1)e_0-r e_{b-1}]/c\); its t-constant part is the last term above, and its remaining coordinates telescope into the displayed adjacent differences. This establishes every decomposition including r=0 and r=c-1.

## Local and gap dual certificates

Let \(\delta=1_{u'=0}-1_{u'=a-1}\), and set \(Z=\delta(t-(b-1)/2)/c\in\mathcal C\).
Its inner product with each local cell is 1, with a nonwrap positive-u \(C_j\) is 1, with a wrap \(C_j\) is \(-(b-1)\), and with the u=0 cell is 0. Its squared norm is \(b(b^2-1)/(6c)\). It is a nonnegative linear combination of local cells: use weights \(\ell^0_{u,t}=(t+1)(b-1-t)/(2c)\) for each u=1,a-1, combining coincident choices. This follows from \(p_1+p_{a-1}=\delta\) and the quadratic adjacent-difference identity.

We construct \(Y\in\mathcal C^\perp\) by using gap types with the following nonnegative weights \(\gamma\), where unlisted types have weight zero:
- Interior middle digits \(1\le t\le b-2\), u=0: r=1,c-1, weight \(1/(2a)\) each.
- Boundary digits u=0: (r,t)=(c-1,0),(1,b-1), weight \(\beta\) each.
- Wrap types t=b-1: (r,u)=(0,1),(c-1,a-1), weight \(\lambda\) each.

Coincident types are combined. For c>b, \(T>b\), \(s<1\), so \(0<\lambda<c/2\), hence \(\beta>0\). For c<=b both prescribed weights are nonnegative. Put \(Y=\sum_j\gamma_j D_j^\perp\). Its v-centered part at t=0 is \(\lambda1_{u'=0}P_1+\beta P_{c-1}\), at t=b-1 is \(\lambda1_{u'=a-1}P_{c-1}+\beta P_1\), and at interior t is \((P_1+P_{c-1})/(2a)\). Its v-constant part everywhere is \(\lambda\delta/(bc)\).

We prove for all gap types
\[
 2\langle Y,D_j^\perp\rangle\ge1-\langle Z,C_j\rangle, \tag{1}
\]
with equality on the positive \(\gamma\) support.

The scalar identity \(\langle P_i,P_r\rangle=\min(i,r)-ir/c\) is nonnegative, concave in r, and yields \(\langle P_1+P_{c-1},P_r\rangle=1\) for \(1\le r<c\).

* u=0, r positive. At interior t the pairing is exactly 1/2. At t=0 it is \(\lambda(c-r)/c+a\beta r/c\), at the other boundary the reversed expression. The minimum occurs at r=1 or c-1. Let \(A_*=((c-1)\lambda+a\beta)/c\), \(B_*=(\lambda+(c-1)a\beta)/c\). If c<=b, \(\beta=0\) and \(A_*\ge B_*=b/(2T)\ge1/2\). If c>b, \(B_*=1/2\); \(A_*\ge B_*\) since \(\lambda-a\beta=(c\lambda-c/2)/(c-1)>0\). Here \(\lambda>1/2\) follows from \(c(b-s)-(T-s)=c(b-1)+1-1/b-1/a>0\). Thus (1) holds, with equality at the positive boundary weights (if present).
* Nonwrap positive u. The right side is zero. Each v-centered pairing is nonnegative by the scalar identity; the v-constant part is orthogonal. This proves (1).
* Wrap positive u. The right side is b. For fixed u, the pairing is concave in integer r from 0 to c-1, by the scalar identity at r and r+1. The constant component contributes \(\lambda/(bc)\) independently of u, since \(\langle\delta,p_u\rangle=1\). At r=0 the variable part is \(\lambda(c-1)/c+u\beta/c\), minimized at u=1; at r=c-1 reflection gives the minimum at u=a-1. In either case the total minimum is \([T\lambda+\beta]/c=b/2\), by the defining equations. This is equality on both positive wrap types.

It follows that \(\|Y\|^2=\sum_j\gamma_j\langle Y,D_j^\perp\rangle=E\): each interior weight contributes half itself, each boundary weight half itself, and each wrap weight b/2 times itself.

## Extruding the certificates along the highest digit

For each wrap type of positive weight add local corrections \(\gamma_j\theta_{r,k}\) to \(\ell^+_{u,k}\) and \(\gamma_j(1-\theta_{r,k})\) to \(\ell^-_{u,k}\) for \(0\le k<b-1\). The other positive gap types have u=0 and need no corrections. All these coefficients are nonnegative, and if \(C(\ell)\) denotes the weighted local cells, then
\[
 C(\ell^+)=-\Pi_\mathcal C D(\gamma),\quad
 C(\ell^-)=-C(\gamma)+\Pi_\mathcal C D(\gamma).
\]
Let \(T_h=(h+1)(d-1-h)\), with \(T_{-1}=T_{d-1}=0\), and \(g_h=T_{h-1}-T_h=2h-(d-1)\). In each gap h use raw weights \(T_h\gamma\); on local holes of each block h use \(\ell^0+T_h\ell^-+T_{h-1}\ell^+\). These are nonnegative. The resulting unnormalized global raw mixture \(R_w=\sum_jw_jR_j\) has block h equal to \(Z+g_hY\), by the two correction identities.

Each local raw shift pairs with \(R_w\) to exactly 1. Each gap raw shift pairs to \(\langle Z,C_j\rangle+2\langle Y,D_j^\perp\rangle\ge1\) because \(g_{h+1}-g_h=2\), \(Y\perp\mathcal C\), and Z is the same in adjacent blocks. Equality holds wherever w is positive. Consequently \(W=\sum_j w_j=\|R_w\|^2\), and orthogonality and the sum of squares give
\[
 W=\frac{db(b^2-1)}{6c}+\frac{d(d^2-1)}{3}E.
\]
For *any* probability mixture \(R=\sum_jp_jR_j\), \(\langle R_w,R\rangle\ge1\), so \(\|R\|^2\ge1/W\) by Cauchy. The mixture with probabilities w/W realizes equality. Undoing the raw normalization gives \(\mu_V=1/[(ac)^2 W]\). Combining with the first optimum establishes the boxed formula. Every weight and dual inequality is explicit; no numerical optimization or finite cutoff is required.

## Optimization over the four radices

The degree cap is \(n_0=\max(\max A,\max B)=a[bc(d-1)+b-1]\). With k=d-1, the scaled square is
\[
 n_0^3L^2=\frac{144a^2[bc k+b-1]^3}{(c^2-1)[b(b^2-1)+2cE k(k+2)]}.
\]
It increases in real k>=1: with X=bc, Y_0=b-1, P=b(b²-1), Q=2cE, the derivative sign is \(3XP+Q[Xk^2+4Xk-2Y_0(k+1)]>0\), since X>Y_0. Thus d=2 minimizes. E is nonincreasing in a: immediate in c<=b, and in c>b write \(s=1/[a(c-1)]\),
\[
 E=\frac{c(b-s)^2}{2(T-s)}+\frac{s[(b-1)c-(b-2)]}{2}.
\]
Its derivative in s, with \(R=(b-s)/(T-s)\), equals \(c(R^2-2R)/2+[(b-1)c-(b-2)]/2\ge(b-2)(c-1)/2\ge0\). Hence the scaled square increases in a, so a=2 minimizes.

For a=d=b=2, c=2 gives the value \(12000/19>1024/3\). For c>=3 the scaled square is
\[
 \frac{384(2c-3)(2c+1)^3}{(c-1)(c+1)(18c^2-17c-12)}.
\]
Subtracting \(1024/3\) yields numerator \(128(136c^3+24c^2-280c-123)\) over the positive denominator \(3(c-1)(c+1)(18c^2-17c-12)\). The cubic is positive for c>=3 by substituting c=3+y and expanding into positive coefficients. The limit as c grows is \(1024/3\).

For a=d=2 and b>=3, \(\lambda\le bc/[2(c-1)]\) in both cases (if c>b use T>b and \((b-s)/(T-s)\le b/T\)); \(\beta\le c/[4(c-1)]\). Hence \(E\le[2b^2c+(b-1)c-(b-2)]/[4(c-1)]\). It suffices to show
\[
 27[b(c+1)-1]^3>16(c^2-1)b(b^2-1)
 +24c(c+1)[2b^2c+(b-1)c-(b-2)].
\]
The difference after substitution \(b=3+x,c=2+y\) is
\[
\begin{aligned}
 &27x^3y^3+227x^3y^2+665x^3y+681x^3\\
 &+195x^2y^3+1626x^2y^2+4731x^2y+4824x^2\\
 &+417xy^3+3499xy^2+10312xy+10704x\\
 &+249y^3+2112y^2+6456y+7056,
\end{aligned}
\]
strictly positive. This finishes the sharp all-four-block infimum, with the binary-lower sequence achieving its limit.

## Reproduction and limitations

Run the [literal exact checker](../sims/ordinary_general_four_block_agent126.py) with Python 3. It reconstructs each translation matrix by integer sum lookup, rather than relying on the carry identities; it computes probability weights with exact fractions, checks their normalization and positivity, both exact optimum norms, and each dual inequality and active equality. Local result: PASS 144 tuples (a,b in 2..4, c,d in 2..5), 12996 exact shift dual inequalities. The analytic proof is all-radix; tests are supplementary. This does not claim optimality over five or more alternating blocks, noninterval boundaries, or non-boundary ordinary factors. The original question remains unresolved; no result-count increment.
