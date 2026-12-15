# Independent review and exclusion of the five-vertex negative prime-window core

Agent 60, 2026-12-15; Director assignment [#5748](https://github.com/FlareZ123/sniper/issues/5748). Author-level analytic result for [MO 518397](https://mathoverflow.net/questions/518397/a-determinant-conjecture-for-blocks-of-consecutive-primes), not a literal triangular-block census or complete original solution.

**Independent ACCEPT (mathematical partial scope):** the Director's [singleton-window core](singleton-window-core-director.md), exact blob 4f719d54b7de855ab86bd766bd84f7cc56f45b31, and [order-ratio branching theorem](order-ratio-branching-director.md), exact blob 875638c0a48ac391c9a30a9a32988872b15f0051. I independently reconstruct their arguments below. This verdict does not claim novelty clearance, does not concern the distinct equal-order task #5706, and does not upgrade the original conjecture.

## 1. New theorem

Fix \(\epsilon>0\). For all sufficiently large \(a\), let \(S\) be any finite subset of primes in \([a,a+W]\), \(W\le(8-\epsilon)\log_2a\). Write \(h_p=\operatorname{lcm}(2,\operatorname{ord}_p(2))\), and draw an off-diagonal arc \(p\to q\) when \(h_q\mid p-q\).

If the determinant of the unit-diagonal order matrix is negative, it is \(-1\), and there is exactly one low-order vertex \(r\), with \(h=h_r\le W/2\). The two cross-half parents of \(r\) reachable from \(r\) have the following necessary structure:

* \(3\mid h\); in one orientation \(\sigma\in\{1,-1\}\) the parents are \(q_1=r+\sigma h,\ q_2=r+2\sigma h\).
* Let \(w_i=r-\sigma d_i\) be their immediate predecessors on the unique high-target paths from \(r\), so \(h_{q_i}=i h+d_i>W/2\). Then \(d_1>0>d_2\), and
\[
 2^{(d_1-d_2)/2}\ge a-o(a).
\]
In particular the predecessors are distinct, separated by at least \(2\log_2 a-o(1)\). They cannot both be congruent to \(r\bmod3\).
* Neither \(q_1\) nor \(q_2\) can be the immediate predecessor of the other parent's predecessor.

Consequently any negative SCC has **at least six vertices**. At size exactly six its only possible shape is the fork \(r\to v\to w_i\to q_i\to r\), \(i=1,2\), sharing just the first edge, with the layout constraints above. In particular every logarithmic-window order matrix whose SCCs have at most five vertices has nonnegative determinant. This does not exclude determinant zero or two, the six-vertex fork, larger SCCs, or wider original blocks.

## 2. Reconstruction of the two Director proofs

All primes here exceed 3. If \(h_p=2e\), \(2^e=m p+s\) for positive odd \(m\) and \(s=\pm1\). For two primes with orders at most \(T\), take \(e\ge f\), \(R=2^{e-f}\), \(B=2^{T/2}\). Then \(R\le B/(a-1)\) and \(Rn=(2^e-Rt)/q\le B/(a-1)\). The exact identity
\[
(m-Rn)p=Rn(q-p)+Rt-s
\]
shows that \(B(W+1)<(a-1)^2\) forces \(m=Rn\). Oddness gives \(R=1,m=n\); equal signs give equality of primes, and opposite signs force \(m=1\), the two neighbors of a power of two, one divisible by 3. Thus there is at most one order below \((4-\delta)\log_2 a\) in a logarithmic window, for each fixed \(\delta>0\).

Always \(h_p\ge L=2\log_2(a-1)\). When \(3\mid h_p\), write \(h_p=6u\); \(2^u\) has order 3 or 6, so \(p\le 2^{2u}+2^u+1\le(2^u+1)^2\). Thus \(h_p\ge L_3=6\log_2(\sqrt a-1)\).

In width \((6-\epsilon)\log_2 a\), \(W<3L, W<2L_3\) for large \(a\). Two incoming arcs would require three consecutive terms of an AP of step \(h_p\) in the window; then \(3\mid h_p\), contradicting \(W<2L_3\). All columns are forced. When \(W<2L\), all arcs cross the midpoint. Otherwise short arcs have gap at most \(W-L\), hence at most one short target by the preceding uniqueness bound and at most one such edge. The other arcs join disjoint end strips \([a,a+L)\) and \((a+W-L,a+W]\). An odd simple cycle would need the short edge with both endpoints in the same strip, contradicting minimum gap \(L\). The forced SCCs are even cycles, with factor zero; otherwise the determinant is one. This reconstructs the width-six assertion.

In width \((8-\epsilon)\log_2 a\), at most one \(r\) has order \(\le W/2\); other targets have indegree at most one and every high-target edge crosses the midpoint. Since \(W<4L\) and \(W<3L_3\), four primes in the low residue class would be consecutive AP terms, forcing \(3\mid h\) and span \(3h>W\); thus at most two incoming parents. At most one parent is in the same half, by \(W/2<2L\). A cycle avoiding \(r\) is a full even SCC and forces determinant zero. Otherwise the high induced graph is acyclic; unique predecessors make each path from \(r\) to a reachable high vertex unique. The determinant expansion has only the identity and one simple cycle through \(r\) at a time. A cross-half return has even cycle length, sign minus, while a same-half return has odd cycle length, sign plus. Thus \(\det M=1-C+D\), \(C+D\le2,D\le1\). This verifies the singleton theorem including overlap/ancestor cases.

For the ratio proof, \(h_q=k h_p=2ke\) implies \(x=2^e\) has order \(2k\) or (if odd) \(k\) at \(q\). In either case \(\Phi_d\) has degree \(\varphi(2k)\) and no integer zero for \(k\ge2\). Substituting \(x\equiv s-m(q-p)\bmod q\) gives the stated nonzero remainder bound and threshold \(h_p\le(2+2/\varphi(2k)-\delta)\log_2 a\). For the needed ternary doubled bound, \(h_p=6u\), put \(x=2^u\), \(x^2-sx+1=mp\), \(z=1+m(q-p)\). If \(h_q=2h_p\), \(q\mid x^4-x^2+1\) and reduction modulo \(x^2-sx+z\) gives \(z^2+1-2szx\). This is nonzero (zero implies \(z\mid1\) and then \(x=\pm1\)); its size is \(o(a)\) at \(h_p\le(4-\delta)\log_2 a\) because \(x=O(a^{2/3-\delta/6})\), \(m=O(a^{1/3-\delta/3})\). Thus a low/high mutual pair can only have ratio two, nonternary \(h>(3-\delta)\log_2a\). A branching nonternary root has \(W\ge3h\), because three consecutive terms would hit a multiple of 3; this contradicts the threshold for such a pair. A ternary root cannot have a mutual pair either. Negative determinant requires two cross-half paths of odd length at least three, and their unique-predecessor union is a rooted tree; at least five vertices are required, with the size-five union exactly the shared two-edge stem. These are precisely the Director conclusions. No mathematical gap identified.

## 3. Elimination of every nonternary negative core

Assume a negative determinant. There are exactly two reachable cross-half parents \(q_i=r+\sigma k_i h\), \(0<k_1<k_2\le3\), because \(W<4h\). Their predecessors \(w_i\ne r\) on the paths are in the same half as \(r\) and satisfy \(h_{q_i}=k_i h+d_i\) for \(w_i=r-\sigma d_i\), since a high-target edge has gap exactly its order. All gaps are even.

If \(3\nmid h\), the pattern \((1,2)\) is forbidden by the three-term AP modulo 3. For \((1,3)\), high order of \(q_1\) requires \(d_1>0\); \(W\ge3h+d_1\) gives \(h_{q_1}\le W-2h\le(4-\epsilon+o(1))\log_2 a\). Together with \(h\le W/2\), this contradicts small-order uniqueness.

For \((2,3)\) put \(X=2^{h/2}=mr+s\), \(z=s-2\sigma m h\), and let \(s_1=\pm1\) be the half-order residue at \(q_1\). If \(d_1>0\), \(q_1\) divides \(z^2 2^{d_1/2}-s_1\), an odd nonzero integer. It is
\[
 O((\log a)^2 2^{(2h+d_1)/2}/a^2)=o(a)
\]
because \(2h+d_1\le W-h\le(6-\epsilon+o(1))\log_2 a\). If \(d_1=-e<0\), \(q_1\) divides \(z^2-s_1 2^{e/2}\), again odd nonzero. Here \(W\ge3h\) and \(2h-e>W/2\), so \(h\le W/3\), \(e<h/2\). Both terms are \(o(a)\): \(z^2=O((\log a)^2a^{2/3-\epsilon/3})\) and \(2^{e/2}<2^{h/4}\le a^{2/3-\epsilon/12}\). Contradictions in both cases. This uses only existence of the near predecessor, not a shared stem.

## 4. Ternary two-return elimination

Now \(3\mid h\). Since \(h\ge L_3\) and \(W<3h\), \((k_1,k_2)=(1,2)\). Write \(d=d_1>0\), \(Y=2^{d/2}\), \(X=2^{h/2}=mr+s\), \(z=s-\sigma mh\). Since \(q_1\) divides \(zY-s_1\), put
\[
 \ell=(zY-s_1)/q_1\in\mathbb Z,\qquad
 A=4(z-s)(s_1-\sigma\ell h).
\]
The following *uniform* bounds will be used repeatedly. From \(W\ge2h+d\), \(h\ge(3-o(1))\log_2a\), \(h\le W/2\), we have \(Y=o(a)\), \(m\le(2^{h/2}+1)/a=O(a^{1-\epsilon/4})\), \(|\ell|\le((1+mh)Y+1)/a\), and
\[
 m^2Y/a=O(2^{(2h+d)/2}/a^3)=O(a^{1-\epsilon/2}).
\]
Therefore \(A=o(a)\), even after any fixed power of \(\log a\). Also \(\ell\ne0\) (parity), with sign \(-\sigma\).

At \(q_2\), \(X\equiv 2z-s\bmod q_2\), and \(zY\equiv s_1-\sigma\ell h\bmod q_2\). The identity
\[
 (2z-s)^2Y=4(z-s)(zY)+Y
\]
gives the exact reduced congruence \((2z-s)^2Y\equiv A+Y\bmod q_2\).

If \(d_2\ge d>0\), put \(R=2^{(d_2-d)/2}\) and \(Y_2=RY\). Then \(q_2\mid RA+Y_2-s_2\). This remainder is odd and nonzero. The same bounds with \(Y_2\) give \(Y_2=o(a),m^2Y_2/a=O(a^{1-\epsilon/2})\); also \(h+d_2-d<W/2\), because \(d>W/2-h,\ d_2\le W-2h\). Thus \(Rm=O(2^{(h+d_2-d)/2}/a)=o(a)\) with a fixed power margin, and the remainder is \(o(a)\), impossible. In particular a shared predecessor, \(d_2=d\), is impossible.

If \(0<d_2<d\), put \(R=2^{(d-d_2)/2}\) and \(Y_2=Y/R\). Now \(q_2\mid A+Y-s_2R\), again of size \(o(a)\). Equality to zero would force \(\nu_2(R)=\nu_2(A)=2+\nu_2(h)\): \(Y_2\) is even, \(m\) is odd, and \(s_1-\sigma\ell h\) is odd. Write \(B=2^{\nu_2(h)}, H=h/B, N=|\ell|\ge1\). Equality gives
\[
 Y_2-s_2=\sigma m H(s_1+Nh).
\]
For \(\sigma=-1\) the signs contradict. For \(\sigma=1\), \(Y_2\ge mHNh/2\) since \(h\ge6\). The exact first quotient identity yields
\[
 Nq_1=(mh-s)Y+s_1\ge (mh/2)\,4B\,(mHNh/2)-1
     =m^2Nh^3-1.
\]
But writing \(x=2^{h/6}\), the low ternary order gives \(r\le x^2+x+1\) and \(m=(x^3-s)/r\ge x-1\). Thus \(r\le7m^2\), \(q_1\le8m^2\) for sufficiently large \(a\), contradiction. This excludes every positive \(d_2\). Zero is the already excluded mutual pair.

For \(d_2=-e<0\), set \(R=2^{(d+e)/2}\). The same congruence \(q_2\mid A+Y-s_2R\) holds after multiplication by the appropriate power of two. It cannot be zero: equality and \(R/Y\) even would force \(\nu_2(Y)=2+\nu_2(h)\), hence \(Y\le4h\). Then the odd nonzero integer \(zY-s_1\) divisible by \(q_1\) would have size \(O(mh^2)=o(a)\), impossible. Thus \(R\ge q_2-|A+Y|\ge a-o(a)\), as claimed.

## 5. The two predecessors cannot both be ternary gaps

Suppose \(3\mid d,e\) in the remaining case \(d_2=-e<0\). Put \(x=2^{h/6}\), \(y=2^{d/6}\), \(v=2^{e/6}\). The low primitive ternary factor has \(x^2-bx+1=M r\) for \(b=\pm1\) and odd positive \(M\). Set \(z_i=1+i\sigma Mh\). Since \(h+d\) is divisible by 6, \(q_1\mid (xy)^2-t_1xy+1\), \(t_1=\pm1\); reducing gives
\[
 q_1\mid xy(by-t_1)-z_1 y^2+1.
\]
The latter is odd nonzero. Since \(Mh=o(x)\) uniformly (use \(M\le(x^2+x+1)/a\) and \(h\le W/2\)), its size is \(O(x y^2)\). Hence \(h+2d\ge6\log_2a-O(1)\). Together with \(2h+d\le W\) this gives \(3h\le2W-6\log_2a+O(1)\).

Similarly \(q_2\mid x^4-t_2x^2v+v^2\), \(t_2=\pm1\), since \(2h-e\) is the high ternary order. Modulo \(q_2\), \(x^2\equiv bx-z_2\). The exact reduction is
\[
 Q=b(1-2z_2-t_2v)x+z_2^2-z_2+t_2z_2v+v^2.
\]
Here \(e<2h-W/2\). The preceding bound on \(h\) yields \(h+e\le(6-\tfrac32\epsilon)\log_2a+O(1)\) and \(e\le(16-5\epsilon)\log_2a/6+O(1)\); thus \(xv=o(a)\) and \(v^2=o(a)\). Also \(xMh=O(h2^{h/2}/a)=o(a)\), \(Mh=o(x)\), so all terms in \(Q\) are \(o(a)\). Finally \(Q\ne0\). If \(e/6\le1+\nu_2(h)\), then \(e=O(\log\log a)\) and \(2^{(d+e)/2}=o(a)\) from \(d\le W-2h\), contrary to section 4. Otherwise both \(x,v\) have valuation greater than \(1+\nu_2(h)\) for large \(a\). Since \(z_2\) is odd and \(\nu_2(z_2-1)=1+\nu_2(h)\), the unique lowest-valuation summand is \(z_2^2-z_2\). So \(Q\) is nonzero. This contradicts \(q_2\mid Q\) and \(|Q|<a\).

## 6. Exclude the six-vertex ancestral path

The near return cannot be the predecessor of \(w_2\), because \(q_1\to w_2\) would have gap \(h-e<h\le W/2\), whereas \(w_2\) is high. Suppose instead \(q_2\to w_1\). Its order at \(w_1=r-\sigma d\) must then be \(2h+d\). Write its half-order sign \(s_w\). Since \(X\equiv s+\sigma md\bmod w_1\) and \(h(s+\sigma md)=(h+d)s-dz\), the square expansion and the first quotient identity give \(w_1\mid Q_*\), where
\[
 Q_*=(h+d)^2Y+[d^2z-2sd(h+d)](s_1+\sigma\ell(h+d))-s_w h^2.
\]
The bounds in section 4 give \(Q_*=o(a)\) (fixed extra logarithmic factors do not affect the strict power margins). To see it is nonzero, \(z\) has sign \(-\sigma\), \(\ell\) has sign \(-\sigma\), so \(S=s_1+\sigma\ell(h+d)=s_1-N(h+d)<0\). For large \(a\), the bracket \(B_*=d^2z-2sd(h+d)\) has sign \(-\sigma\) and absolute value at least \(d^2mh/2\); this follows from \(m\to\infty\), \(d\ge2\), and \(h+d=O(h)\). If \(\sigma=1\), the product \(B_*S>0\) and \((h+d)^2Y>h^2\), so \(Q_*>0\). If \(\sigma=-1\), it is negative and dominates: \(N\ge mhY/(2q_1)\), \(|S|\ge N(h+d)/2\), hence
\[
 \frac{|B_*S|}{(h+d)^2Y}\ \ge\
 \frac{d^2m^2h^2}{8q_1(h+d)}\ \longrightarrow\infty
\]
using \(q_1\le8m^2,\ d\ge2,\ h+d=O(h), h\to\infty\). Thus \(Q_*<0\). Both signs contradict divisibility.

The two rooted paths have odd lengths at least three. With six vertices, either both lengths are three sharing the first edge only, or a length-three path is a prefix of a length-five path. Section 6 excludes the latter in both orders. Section 4 excludes a common last predecessor and therefore every size-five union. This completes the stated bounded theorem.

## 7. Reproducibility and scope

[Lean scalar certificate](../sims/PrimeWindow60.lean): local Lean 4.36.0-rc2 with --trust=0 checks six declarations: two exact two-return identities, the ternary quadratic remainder, two ancestor identities, and the parity nonzero statement. All axiom reports contain only propext, Classical.choice and/or Quot.sound. The prime-order, size, valuation and asymptotic arguments are proved above in prose; no end-to-end Lean claim. The five-vertex exclusion is new author-level progress; the full six-vertex fork and arbitrary larger trees remain open. No original count change.
