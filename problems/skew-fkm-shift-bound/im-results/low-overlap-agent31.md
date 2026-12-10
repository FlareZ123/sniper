# Arbitrary three-row skew shapes with half-density overlaps (A31)

**Theorem.** Let a connected three-row skew diagram have lengths \(p,q,r\) and consecutive overlaps \(x,y\), respectively. If
\[
2x\le\min(p,q),\qquad 2y\le\min(q,r),
\]
then \(F(t)=N!\Omega(t)\), \(N=p+q+r\), has a nonnegative integral shift-word expansion at cap \(a-1\), where \(a=N-x-y\) is the normalized width. Both lengths and overlaps can grow without bound. Ribbons were proved previously. Independent review pending; no additional original count.

## Four-term determinant

Write \(P=p+q-x,R=q+r-y,A=a-1\), \(H_b=\prod_{j=1}^{b-1}(t+j)\), and let
\[
D=\frac{N!}{p!q!r!},\quad
B_1=\frac{N!}{(P+1)!(x-1)!r!},\quad
B_2=\frac{N!}{p!(R+1)!(y-1)!},\quad
C=\frac{N!}{(a+2)!(x-1)!(y-1)!}.
\]
The shape is \((a,q+r-y,r)/(a-p,r-y,0)\). As \(x+y\le q\), the nonadjacent lower-left Kreweras entry vanishes. Factoring \(t\) from the four determinant terms gives
\[
F/t=Dt^2V_0-B_1t(t-1)V_1-B_2t(t-1)V_2+C(t-1)(t-2)V_3,
\]
where \(V_0=H_pH_qH_r,V_1=H_PH_xH_r,V_2=H_pH_RH_y,V_3=H_aH_xH_y\). All four words have degree \(N-3\) and permitted shifts.

## Rounded pair balancing

For integers \(h+l=u+v\), \(1\le l\le\min(u,v)\le\max(u,v)\le h\le A+1\), and nonnegative initial weight \(d_0\), there is a constructive nonnegative integral word sum for
\[
d_s H_uH_v-d_0 H_hH_l,\quad s=\min(u,v)-l .
\]
At step \(j<s\), insert \(t+l+j\), remove \(t+h-1-j\). Set \(l_j=l+j,h_j=h-1-j\), \(d_{j+1}=\lceil h_j d_j/l_j\rceil\). The weighted affine difference is \((d_{j+1}-d_j)t+e_j\), \(e_j=l_jd_{j+1}-h_jd_j\), which is allowed because \(h_j\ge l_j\) and \(0\le e_j\le A(d_{j+1}-d_j)\). Multiply by the common word and sum the exchanges.

Let \(c_j=\binom{h+l-2}{l-1+j}\). Since \(l_j c_{j+1}=h_j c_j\) and \(c_j\) is nondecreasing,
\[
d_s\le(d_0+\epsilon)c_s/c_0,\qquad
\epsilon=\sum_{j=1}^s c_0/c_j\le \min(s,sl/(h-1))
\]
when \(s>0\). The last inequality uses \(c_j\ge c_1=(h-1)c_0/l\). For \(s=0\) the error is zero. This explicit error is critical when the initial cycle coefficient is small.

## Efficient positive cycle

Assume \(x+y\ge3\), since the ribbon theorem covers \(x=y=1\). Allocate \(2C=A^2u+Av+w\), \(0\le v,w<A\), with \(u\) copies of \((t+A)^2\) and at most one copy each of \((t+A)(t+v),(t+1)(t+w)\) for nonzero digits. The linear cost is \(\lambda\le4C/A+2A-2\). Take
\[
k=\lceil(3C+\lambda)/A\rceil,\quad k_1=\lfloor k/2\rfloor,\quad k_2=k-k_1.
\]
Then \(C(t-1)(t-2)+kt(t+A)\) belongs to the quadratic monoid: allocate constant as above, fill remaining linear coefficient \(Ak-3C-\lambda\in[0,A)\) with one \(t(t+i)\) if positive, and pad with \(t^2\). At \(A\ge20\) the number of unpadded words is at most \(2C/A^2+3<C\), since \(C\ge N\).

Transport \(k_1\) from \(V_3\) to \(V_1\) by balancing \((a,y)\) to \((P,r)\) with spectator \(H_x\), and \(k_2\) from \(V_3\) to \(V_2\) by balancing \((a,x)\) to \((R,p)\) with spectator \(H_y\). Denote final weights by \(d_1,d_2\); the positive cycle certificate is
\[
C(t-1)(t-2)V_3+t(t+A)(d_1V_1+d_2V_2).
\]
We prove \(Ad_i\le B_i\) for \(A\ge20\). For path 1 let \(s_1=\min(P,r)-y\le A/2\), \(M_1=(a-1)!(y-1)!/[(P-1)!(r-1)!]\). Exact factorial cancellation yields
\[
\theta_1=\frac{CM_1}{B_1}=\frac{P(P+1)r}{a(a+1)(a+2)},\qquad
\frac{Ad_1}{B_1}\le\theta_1[3/2+2/A+A(2+\epsilon_1)/C].
\]
The latter uses \(k_1\le(3/2+2/A)C/A+2\) (also true of \(k_2\)). The second path is symmetric.

If \(x+y\ge4\), \(C\ge\binom N2\ge(A+5)(A+4)/2\); hence \(A(2+\epsilon_1)/C\le A(A+4)/[(A+5)(A+4)]<1\). Also \(y\le\min(P,r)/2\). Since \(a=P+r-y\), elementary maximization of \(P^2r/[P+r-\min(P,r)/2]^3\) gives at most \(8/27\) (set \(t=\min(P,r)/\max(P,r)\le1\); both \(t/(1+t/2)^3,t^2/(1+t/2)^3\) increase on \([0,1]\)). Moreover \(Pr/a^3\le4/(9a)\). Thus \(\theta_1\le8/27+4/(9a)<1/3\), and the bracket is at most \(13/5\). This proves \(Ad_1<B_1\).

If \(x+y=3\), \(C=N=a+3\), \(y\in\{1,2\}\). The sharper rounding error gives \(\epsilon_1\le s_1 y/(a-1)\le y(a-y)/(2(a-1))\le1\). And \(P+r=a+y\le a+2\), so
\[
\theta_1\le \frac4{27}(1+2/a)^3+\frac{(a+2)^2}{4a^3}<21/100
\]
for \(a\ge21\), by \(P^2r\le4(P+r)^3/27\), \(Pr\le(P+r)^2/4\). The bracket is at most \(23/5\). Hence \(Ad_1/B_1<483/500<1\). Both paths are paid.

## Transposition absorption without seed overhead

After subtracting the positive cycle certificate the remainder is
\[
Dt^2V_0-\sum_i t[(B_i+d_i)t-(B_i-Ad_i)]V_i.
\]
The exact cost in leading coefficient of absorbing each transposition at its own word is
\[
h_i=B_i+d_i+\lceil(B_i-Ad_i)/A\rceil=B_i+\lceil B_i/A\rceil.
\]
In particular the seed disappears from this cost. The affine polynomial \((h_i-B_i-d_i)t+(B_i-Ad_i)\) is allowed, so it remains only to transport \(h_i\) from \(V_i\) to \(V_0\). For path 1 balance \((P,x)\) to \((p,q)\) with spectator \(H_r\), and similarly \((R,y)\) to \((q,r)\). Let final costs be \(H_1,H_2\). By rounded balancing and the exact factorial ratio,
\[
\frac{H_1}{D}\le \frac{pq}{P(P+1)}
   [1+1/A+(1+s'_1)/B_1],
\qquad s'_1=\min(p,q)-x\le A/2.
\]
Since \(x\le\min(p,q)/2\), \(P\ge3(p+q)/4\), so \(pq/[P(P+1)]\le4/9\). As \(p,q,r\ge2\), \(B_i\ge\binom N2\ge(A+4)(A+3)/2\). Thus \((1+s'_i)/B_i\le1/(A+3)\) and
\[
(H_1+H_2)/D\le\frac89[1+1/A+1/(A+3)]<1 \quad(A\ge20).
\]
The unspent coefficient multiplies \(t^2V_0\). Summing both transposition certificates and the cycle proves \(F/t\) in the monoid; multiply by \(t\). No scaling or rational multiplicity occurs.

## Exact finite remainder

For \(a<21\), use the same explicit integer construction with budgets checked exactly for each parameter tuple \(2x\le\min(p,q),2y\le\min(q,r)\). The complete finite remainder has no exceptions. The standard-library checker \`LowOverlap31.py\` enumerates all these shapes, constructs word maps, checks nonnegativity/degrees/caps and compares independently with the six-term determinant, plus literal small fillings. Run beside \`SingletonOuterRow31.py\` and \`ThreeRowRibbon31.py\`:

\`python3 LowOverlap31.py 21\`

Local PASS: 4510 exact non-ribbon word certificates and determinant comparisons, 6 literal filling counts, 116851 compressed terms; widths through 21. Ribbons are delegated to the previous theorem.

The present uniform sector theorem includes all row lengths and both overlaps unbounded and is distinct from the short-row and fully overlapped middle results. General three-row shapes with denser partial overlaps remain open. No original count change.
