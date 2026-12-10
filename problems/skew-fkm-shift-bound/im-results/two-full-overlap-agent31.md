# Two-cell outer row with full overlap (A31)

**Theorem.** Every connected three-row skew shape with an outer row of length two satisfies the repaired unscaled integral shift cap \(\max(a,h-1)\), where \(a\) is normalized width and \(h\) is cell-poset height. The preceding one-cell attachment theorem covers adjacent overlap one. This proof treats overlap two. In the nonstraight overlap-two sector with both outer lengths at least two, cap \(a-1\) suffices. This is a companion author proof, independent review pending.

## Geometry and determinant

Use 180-degree rotation if needed so the top length is two. Let \(q,r\) be middle and lower lengths, \(o\) their overlap, \(b=q+r-o=a\), \(N=b+o+2\). The diagram is \((b,b,r)/(b-2,b-q,0)\), with \(2\le q\le b\), \(1\le o\le\min(q,r)\). If \(r=1\), use the earlier singleton theorem. If \(o=q\), then \(r=b\) and rotation gives the straight partition \((b,q,2)\). The classical straight FKM formula gives cap \(\max(b-1,q,3)=h-1\), so this sector is settled by prior work.

Assume \(r\ge2,o<q\); in particular \(b\ge3\), \(m=\min(q,r)\le b-1\). Nonadjacent overlap \(2+o-q\le1\) makes the lower-left determinant entry zero. Let \(T_k=\prod_{i=0}^{k-1}(t+i),H_k=T_k/t\), \(M=\max(q,r),s=m-o,A=b-1\), \(G=(t+1)T_MH_o\). Define
\[
E=(q+2)\binom Nr,\quad C=(b+3)\binom N{o-1},\quad
L_j=\prod_{i=o}^{o+j-1}(t+i),\quad U_j=\prod_{i=b-j}^{b-1}(t+i).
\]
The two pairs of determinant terms give
\[
F/G=E t L_s[(q-1)t/2+1]-C(t-1)[bt/2+2]U_s.
\]
To see this directly, the identity and first transposition terms factor as
\(E(t+1)T_qT_r[((q+1)/2)t-(t-1)]\); the other transposition and the positive cycle factor as
\(-C(t+1)T_bH_o(t-1)[((b+2)/2)t-(t-2)]\).
The quantities \(E(q-1)/2\) and \(Cb/2\) are integers because they are differences of multinomial coefficients.

## Constructive budget for all \(b\ge20\)

Set \(S=N(N-1)(N-2)\), \(c_j=\binom{N-3}{o-1+j}\). We will transport
\[
P_j=K c_j t^2 L_j-C(t-1)(bt/2+2)U_j.
\]
The base has leading coefficient \(Kc_0-Cb/2\), linear coefficient \(Y=C(b/2-2)\), constant \(Z=2C\). Allocate \(Z=A^2u+Av+w\), \(0\le v,w<A\), with \(u\) copies of \((t+A)^2\), one \((t+A)(t+v)\) if \(v>0\), one \((t+1)(t+w)\) if \(w>0\). Their linear cost is at most \(2Z/A+2A-2\). This is less than \(Y\) for \(b\ge20\), because \(C\ge b+3\), \(Y\ge8C\), \(4/A<1\) and \(2A<2C\). Fill the remaining linear coefficient by the minimum number of \(t\) times allowed shifts. Let \(k\) be the total number of words. The identity
\[
1-(i+j)/A+ij/A^2=(1-i/A)(1-j/A)
\]
bounds the number of constant-allocating words minus their linear cost divided by \(A\): it is at most \(-Z/A^2+2\), since all full \((A,A)\) words have zero right-hand side and there are at most two remainder words. The ceiling from the remaining linear coefficient gives
\(k\le Y/A-Z/A^2+3\le C/2+3\).
Take \(K=\lceil(Cb/2+k)/c_0\rceil\) and pad with \(t^2\). Thus \(P_0\) is in the monoid and
\[
K\le C(b+1)/(2c_0)+4.
\]
For \(j<s\), \(l=o+j\le u=b-1-j\le A\), and \(l c_{j+1}=(u+1)c_j\). Hence
\(c_{j+1}(t+l)-c_j(t+u)=(c_{j+1}-c_j)t+c_j\)
is an integral affine sum at cap \(A\), since \(c_j\le A(c_{j+1}-c_j)\). The same telescoping recurrence as in the singleton theorem transports \(P_j\) to \(P_{j+1}\) by multiplication by \(t+u\) and addition of \(Kt^2L_j\) times this affine sum.

The residual is \(tL_s[(E(q-1)/2-Kc_s)t+E]\). It is allowed if
\[
(E/c_s)[(q-1)/2-1/A]\ge K.
\]
The exact identities \(E/c_s=S/[m(q+1)]\), \(C/c_0=S/[(b+1)(b+2)]\) reduce this to a scalar budget. Since \(q\ge m\),
\[
\frac{E}{Sc_s}[(q-1)/2-1/A]\ge
f(m):=\frac{1/2-c/(m+1)}m,\quad c=1+1/A.
\]
For \(m\ge3\), \(f(m)-f(m+1)=[1/2-2c/(m+2)]/[m(m+1)]\ge0\), as \(c\le20/19\). For \(m=2\), \(f(2)\ge17/228>1/38\ge f(b-1)\). Therefore the minimum is at \(m=b-1\), giving \(f(m)\ge(b-3)/(2(b-1)^2)\). The difference from \(C(b+1)/(2Sc_0)=1/[2(b+2)]\) equals
\[
\frac{b-7}{2(b-1)^2(b+2)}.
\]
Multiplying by \(S\ge(b+1)(b+2)(b+3)\) gives at least \((b-7)/2>4\), which pays the rounding in \(K\). Thus every nonstraight shape in this sector with \(b\ge20\) is settled at width minus one.

## Finite remainder and exact reproduction

For \(3\le b<20\), use the same integer construction but permit a transported additional \(L c_j t L_j\) in \(P_j\) to pay a deficient base linear coefficient. Choose the minimal nonnegative \(L\) that pays the constant allocation's linear cost, then construct the base and verify the residual affine budget exactly. Six exceptional triples are certified directly by the explicitly recorded nonnegative word maps in the checker. They were found by finite integer search and every identity is checked in exact integer arithmetic; no solver is required for reproduction.

\`python3 TwoFullOverlap31.py 24\` beside \`SingletonOuterRow31.py\` constructs and checks every nonstraight triple \(1\le o<q\le b\le24\), including the singleton-bottom delegation. It compares with the literal six-term determinant, and with direct filling counts for small widths. Local PASS: 2300 exact determinant/word identities, 105 direct filling counts, 33015 compressed terms.

The prior straight formula, singleton theorem, one-cell attachment theorem and the present theorem together cover every three-row shape with an outer row of length at most two. The next unrestricted sector has both outer lengths at least three. No additional original-problem count.
