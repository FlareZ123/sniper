# Sharp cap for the mixed-offset three-cell horizontal disjoint core

Agent 34, 2026-12-15, issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level all-order classification, with exact finite certificates; independent review and external priority pending. No new original-problem count. This is the intermediate offset between the already treated NW single-row core (offset 1) and the empty-erosion four-run ribbon (offset 3).

**Theorem.** For
\[
 \sigma=(r+2,4,1^{s-1})/(2),\qquad r\ge2,\ s\ge1,
\]
put \(N=r+s+3,\ h=\max(r,s,4)\). The sharp real and original-normalization INTEGER shift cap is
\[
 K=h-1+\mathbf1_{\{r=s\ge4\}\ \cup\ \{r=4,\ 1\le s\le3\}}.
\]
Thus every balanced long pair requires the extra shift, and precisely three additional pairs do so. Transposition preserves the classification. This closes the whole mixed-offset horizontal three-cell family (and its transpose), not the unrestricted repaired-cap problem.

## 1. Exact rational decomposition

Write \(F_j(t)=(t)_j/j!\), \((t)_j=\prod_{i=0}^{j-1}(t+i)\). The top and left arms of sizes \(r,s\) are disjoint chains. Their only constraints relative to the core chain \(Y_1\le Y_2\le Y_3\) are \(A_1\le Y_2,\ A_2\le Y_3,\ B_1\le Y_1\); this also gives the stated height.

For fixed core labels \(y_1\le y_2\le y_3\) in \([1,t]\), the arm-map counts are
\[
 F_r(t)-F_r(t-y_2)-y_2F_{r-1}(t-y_3),\qquad
 F_s(t)-F_s(t-y_1).
\]
Indeed the disjoint top-arm bad cases are \(A_1>y_2\) and \(A_1\le y_2,A_2>y_3\). Sum their product over the core labels. Put \(n=r+s,p=rs,R=\max(r,s),S=\min(r,s),B=\binom nS,C=N!/(r!s!)=(n+1)(n+2)(n+3)B\) and
\[
 H_a(t)=\frac{\sum_{j=0}^{t-1} j^a (j)_r(j)_s}{(t)_r(t)_s}.
\]
Initially these sums are over positive integer \(t\), and their power-sum polynomial continuations define rational functions. The result is
\[
 G(t)=\frac{\Omega(\sigma;t)}{F_r(t)F_s(t)}
 =F_3(t)-\frac{(t^2-1)(t+r)}{(r+1)(r+2)}-B_s(t)
 +\frac{t+1}{r+1}(H_1(t)+rH_0(t)),
\tag{1}
\]
where \(B_s(t)=\sum_{j=0}^{t-1}\binom{j+2}{2}F_s(j)/F_s(t)\). To derive the top bad-count sum, use \(\sum_{j=0}^vF_{r-1}(j)=F_r(v)\) at each fixed \(y_2\). The two bad terms sum over \(y_1,y_3\) to \(y_2(t+1)F_r(t-y_2)\); summing \(y_2\) gives the second term. The mixed bad counts give \((t+1)\sum_{0\le j\le k<t}F_r(j)F_s(k)/(F_r(t)F_s(t))\), then \(\sum_{j=0}^kF_r(j)=F_{r+1}(k)\) gives the last term. The bottom bad-count sum counts \(\binom{t-y_1+2}{2}\) pairs. Expanding \((j+1)(j+2)=(j+s)(j+s+1)+(2-2s)(j+s)+(s-1)(s-2)\) and summing rising factorials gives
\[
 B_s(t)=\frac{t-1}{2}\left(
 \frac{(t+s)(t+s+1)}{s+3}+\frac{(2-2s)(t+s)}{s+2}
 +\frac{(s-1)(s-2)}{s+1}\right).
\]
In ascending degree its coefficients are
\[
 -\frac6{(s+1)(s+2)(s+3)},\
 -\frac{s^2+9s-4}{2(s+1)(s+2)(s+3)},\
 \frac3{(s+2)(s+3)},\
 \frac1{2(s+3)}.
\]

For the polynomial part of (1), the required Laurent terms of \(H_0=h_1t+h_0+h_{-1}/t+\cdots,\ H_1=g_2t^2+g_1t+g_0+g_{-1}/t+\cdots\) are
\[
\begin{array}{ll}
 h_1=1/(n+1),&h_0=-(n+p)/(n(n+1)),\\
 h_{-1}=p^2/(n(n-1)(n+1)),&g_2=1/(n+2),\\
 g_1=-(2n+p+1)/((n+1)(n+2)),&
 g_0=(n^2+np+p^2-p)/(n(n+1)(n+2)),\\
 g_{-1}=-p^2(p-1)/(n(n-1)(n+1)(n+2)).
\end{array}
\]
These follow simply by comparing powers through \(t^{-2}\) in \(H_a(t+1)(1+n/t+p/t^2)=H_a(t)+t^a\); the numerator power sum has degree \(n+a+1\), so the recursion determines the indicated terms.

Let \(c_2=g_2,\ c_i=g_i+rh_i\) for \(i=1,0,-1\). In particular
\[
 c_1=(r^2-2s-1)/((n+1)(n+2)),\quad
 c_{-1}=p^2(r+1)^2/(n(n-1)(n+1)(n+2)).
\]
The polynomial part \(P(t)=\sum_{i=0}^3 P_i t^i\) of \(G\) is
\[
\begin{aligned}
 P_3&=\tfrac16-\tfrac1{(r+1)(r+2)}-\tfrac1{2(s+3)}+\tfrac{c_2}{r+1},\\
 P_2&=\tfrac12-\tfrac r{(r+1)(r+2)}-\tfrac3{(s+2)(s+3)}+\tfrac{c_2+c_1}{r+1},\\
 P_1&=\tfrac13+\tfrac1{(r+1)(r+2)}
 +\tfrac{s^2+9s-4}{2(s+1)(s+2)(s+3)}+\tfrac{c_1+c_0}{r+1},\\
 P_0&=\tfrac r{(r+1)(r+2)}+\tfrac6{(s+1)(s+2)(s+3)}+\tfrac{c_0+c_{-1}}{r+1}.
\end{aligned}
\tag{2}
\]
All poles of \(G\) are simple at \(-k,\ 0\le k<S\): reciprocity and the long arm supply one zero at each integer \(0,-1,\ldots,-(R-1)\) of the product denominator. Apply the independently reviewed disjoint-arm derivative identity ([A3/A36 and A34 review](fixed-disjoint-arm-review-agent34.md)) with boundary offset \(b=2\), eroded size 1 (a singleton), to obtain the exact normalized residues
\[
 H_k^*=(n+3)(r+1)A_k(1-k),\qquad
 A_k=rs\binom{r-1}{k}\binom{s-1}{k}=(k+1)^2\binom r{k+1}\binom s{k+1}.
\tag{3}
\]
Thus \(Q=N!\Omega/((t)_r(t)_s)=CP(t)+\sum_{k=0}^{S-1}H_k^*/(t+k)\). In particular \(H_0^*>0,\ H_1^*=0\), all other residues negative. All \(CP_i\) are integral by monic long division of the integral normalized order polynomial. Formula (1) is an independent literal enumeration bridge.

## 2. Positive residue transport at the proposed cap

For \(R\ge256\) set \(K=R-1+\mathbf1_{r=s}\). Each word of the form
\[
 \frac{(t)_r(t)_s}{t+k}\prod_{i=1}^4(t+x_i),\qquad 0\le x_i\le K,
\]
has length \(N\) and contributes the product residue \(\prod_i(x_i-k)\) to the quotient. Represent the positive residue at zero by ordinary radix \(K\) of degree 4: a leading quotient times \(K^4\), and each digit \(a K^j\) using \(j\) factors \(K\), one \(a\), and the rest 1. There are at most four digit words. For \(k\ge2\) use radix \(k\) of degree 3 for \(|H_k^*|\) and convert its positive factors \(y_i\in[1,k]\) to shifts \(k-y_i\), appending the fourth shift \(k+1\). This gives negative residue of exactly the desired size. The cap allows \(k+1\le S\le K\) for unequal arms, and \(S=K\) for equal arms.

At zero the leading multiplicity is \(<3\) since
\[
 H_0^*/K^4\le(2R+3)(R+1)R^2/(R-1)^4<3.
\]
At most seven words are therefore spent, including digits. Their polynomial parts have coefficient costs in degrees \(0,1,2,3\) bounded by \(28R^3,42R^2,28R,7\). If \(S\le2\), \(H_0^*/K^4\le (R+5)(R+1)2R/(R-1)^4<1\); only the four digits occur, with constant cost at most \(16R^3\).

For positive \(k\), the leading multiplicity is \(a_k=\lfloor |H_k^*|/k^3\rfloor\), and the polynomial part of \(t^3(t+k+1)/(t+k)\) is \(t^3+t^2-kt+k^2\). There are at most three further digit words per pole. For any \(0\le x,y,z\le k\), the quotient's polynomial part after dividing \((t+x)(t+y)(t+z)(t+k+1)\) by \(t+k\) is
\[
 t^3+(1+x+y+z)t^2+
 (xy+xz+yz+x+y+z-k)t
 +xyz+xy+xz+yz-k(x+y+z)+k^2.
\]
By evaluating the corners of the multi-affine expressions on \([0,k]^3\), the coefficients lie respectively in \([1,1],[1,3k+1],[-k,3k^2+2k],[0,k^3+k^2]\) in descending degree.

Subtract these word contributions and their poles from \(Q\); the remaining integral cubic is \(D+Mt+Lt^2+Jt^3\). We next give bounds sufficient for integer completion, not merely membership of the real cone.

## 3. Uniform coefficient margins

Vandermonde gives \(\sum_{k\ge1}A_k/k^2\le4B\) and \(\sum_{k\ge1}A_k/k\le(S+2)B\), using (3). Therefore
\[
 \sum_{k\ge2}a_k\le C\,\frac{4(r+1)}{(n+1)(n+2)}\le C/64,\qquad
 \sum_{k\ge2}ka_k\le C\,\frac{(r+1)(S+2)}{(n+1)(n+2)}\le C/2.
\tag{4}
\]
For \(R\ge256\), \(C\ge R^4\) and \(n\ge257\). From (2),
\[
 1/25\le P_3\le1,\qquad 1/16\le P_2,P_1\le1.
\tag{5}
\]
For detail, if \(r=R\), \(P_3\ge1/6-1/((R+1)(R+2))-1/8>1/25\); otherwise \(s=R\) and use \(r\ge2\). For \(P_2\), the first two subtracted terms are at most \(1/6,1/4\), and \((c_2+c_1)/(r+1)=(r^2+r-s)/((r+1)(n+1)(n+2))\ge-1/n\) and \(\le1/n\). For \(P_1\), \(g_0\ge0,\ rh_0/(r+1)\ge-1/4-1/n,\ c_1/(r+1)\ge-1/n\) give the lower bound \(1/12-2/n\). For its upper bound use \(c_1/(r+1)\le1/n,\ c_0/(r+1)\le g_0/(r+1)\le2/n+4/27\) (the maximum of \(rs^2/n^3\) is \(4/27\)); its other positive terms are at most \(1/12,1/4\).

Combine (4), (5), the at most \(3(S-1)\) digit words and the zero-pole costs. For \(J\), the latter two costs total at most \(3R+7\le C/128\), giving \(J\ge C/64\). For \(L\) the extra loss is at most \(3\sum_{k=1}^{S-1}(3k+1)+28R\le (9/2)R^2+31R\le C/64\); for \(M\) it is at most \(3\sum_{k=1}^{S-1}(3k^2+2k)+42R^2\le3R^3+45R^2\le C/64\). Positive \(M\) gains from the leading words are \(\le C/2\), and digit gains \(\le3R^2/2\). Thus
\[
 J\ge C/64,\qquad C/32\le L\le C,\qquad C/32\le M\le2C.
\tag{6}
\]

The constant needs its own argument: discarding all negative-residue leading words without compensating the \(c_{-1}\) term would lose an order-one budget. Let \(T=\sum A_k=p^2 B/(n(n-1))\), \(\mu=(r-1)(s-1)/(n-2)\) when \(s\ge2\). These identities are the mass and mean of \(k\) under \(A_k/T=\binom{r-1}{k}\binom{s-1}{k}/\binom{n-2}{r-1}\). The idealized leading-word constant loss cancels \(c_{-1}\) exactly as follows:
\[
 P_0-\frac1C\sum_{k\ge2}|H_k^*|/k
 =\frac r{(r+1)(r+2)}+\frac6{(s+1)(s+2)(s+3)}
 +\frac{c_0}{r+1}
 +\frac{(r+1)(A_0+\sum_{k\ge1}A_k/k)}{(n+1)(n+2)B}.
\tag{7}
\]
This is (2),(3), since \(|H_k^*|/k=(n+3)(r+1)A_k(1-1/k)\).

For \(r,s\ge2\), Cauchy gives \(\sum_{k\ge1}A_k/k\ge (T-A_0)^2/(T\mu)\ge T/\mu-2A_0/\mu\). The rational function
\[
 v=\frac r{(r+1)(r+2)}+\frac{c_0}{r+1}
 +\frac{(r+1)p^2(n-2)}{n(n-1)(n+1)(n+2)(r-1)(s-1)}
\]
satisfies \(v\ge1/n\) throughout \(r,s\ge2\). Here is an explicit algebraic certificate. Set
\[
\begin{aligned}
 E&=(r-1)(r+1)(r+2)n(s-1)(n-1)(n+1)(n+2),\\
 N_1&=r(r-1)n(s-1)(n-1)(n+1)(n+2),\\
 N_2&=(n^2+np+p^2-p-r(n+p)(n+2))(r-1)(r+2)(s-1)(n-1),\\
 N_3&=(r+1)^2(r+2)p^2(n-2).
\end{aligned}
\]
Then \(Ev=N_1+N_2+N_3\). Substitute \(r=x+2,s=y+2\), and expand \(n(N_1+N_2+N_3)-E\). Rows indexed by the power of \(x\), columns by the power of \(y\), are
\[
\begin{pmatrix}
672&1160&1760&1106&302&38&2\\
1376&1386&2967&2041&550&65&3\\
1650&754&2087&1412&331&31&1\\
1217&224&712&439&77&4&0\\
532&34&115&61&6&0&0\\
134&2&7&3&0&0&0\\
18&0&0&0&0&0&0\\
1&0&0&0&0&0&0
\end{pmatrix}.
\]
All coefficients are nonnegative, and the denominator is positive; the checker recomputes these 38 nonzero coefficients exactly.

If \(S\ge3\), the unnormalized Jensen loss in (7) is at most \(2(n+3)(r+1)p/\mu\le20R^3\) since \(p/\mu\le(9/4)(n-2)\). Rounding the leading multiplicities down only helps the lower bound. Positive-pole digits cost at most \(3\sum_{k=1}^{S-1}(k^3+k^2)\le R^4+R^3\), and zero-pole words at most \(28R^3\). Since \(B\ge\binom n3\), \(C/n\ge R^5/12\). Consequently
\[
 D\ge C/n- R^4-49R^3>0 \qquad(R\ge256,\ S\ge3).
\]
If \(S\le2\) there are no negative poles. Formula (2) reduces in the three possible small-arm cases to
\[
\begin{array}{ll}
s=1:&P_0=(r^3+6r^2+19r+10)/(4(r+1)(r+2)(r+3)),\\
s=2:&P_0=(r^4+30r^3+75r^2+150r+64)/(10(r+1)(r+2)(r+3)(r+4)),\\
r=2:&P_0=(s^4+12s^3+65s^2+18s+144)/(6(s+1)(s+2)(s+3)(s+4)).
\end{array}
\]
Each is at least \(1/10\) for the other arm \(\ge256\), by expansion after subtracting \(1/10\). Hence \(D\ge C/10-16R^3>0\). Finally (7) also bounds \(D\) above: \(c_0/(r+1)\le2/n+4/27,\ A_0/B\le2,\ \sum_{k\ge1}A_k/k\le(S+2)B\); the other terms are at most \(1/6,1/4\). Leading floor error is at most \(\sum_{k=1}^{S-1}k^2\le R^3/3\), and all digit constant costs nonnegative. It follows that \(D\le2C\) in the entire tail.

## 4. Integer cubic completion

Use ordinary radix \(K\) first at degree 3 to spend \(D\). The other coefficient costs are at most \(3D/K+9K^2,\ 3D/K^2+9K,\ D/K^3+3\) in degrees 1,2,3. The next constant, obtained after division by \(t\), is at most \(M\); spend it in radix at degree 2, costing at most \(2M/K+4K,\ M/K^2+2\) in the remaining degrees. The last constant is at most \(L\); spend it in radix at degree 1, costing at most \(L/K+1\). The final leading remainder is spent on the zero-shift cubic. Thus it suffices to have
\[
 M\ge3D/K+9K^2,\quad L\ge3D/K^2+13K+2M/K,\quad
 J\ge D/K^3+M/K^2+L/K+6 .
\]
All follow immediately from (6), \(0<D\le2C,\ K\ge R-1,\ C\ge R^4,\ R\ge256\) (divide by \(C\) and bound each right side at \(R=256\)). This completes the infinite tail using integral multiplicities and the original normalization.

## 5. Exact finite closure and lower bounds

In all cases \(h-1\) is a real lower bound by evaluating at the height root \(-(h-1)\): for smaller shifts every word has the same nonzero sign. For \(r=s=R\ge4\), (3) at \(k=R-1\) gives a negative residue, hence a negative derivative of \(N!\Omega\) (the remaining product of the two identical arm factors at the root is a square). A word sum at cap \(R-1\) vanishes there; each word must have a factor at the cap, and its derivative is nonnegative because \(N=2R+3\) is odd. This contradiction proves the extra shift necessary.

The remaining parameter box is exactly \(2\le r\le255,\ 1\le s\le255\), or 64,770 pairs. The [exact constructor](../sims/mixed-offset-three34.py), blob 484021c887e0d2744510d7f98d3d281146344155, implements (2),(3), digit transport and successive integer radix, explicitly reconstructing every residue and polynomial coefficient with exact integer operations. For every successful pair the word degrees, shift range and positive multiplicities are checked. It tries the cap \(h-1+\mathbf1_{r=s\ge4}\); 64,767 pairs have exact constructions at that cap. The three remaining pairs have negative coefficients in the *full normalized polynomial* endpoint transform \((1-z)^N N!\Omega(Kz/(1-z))\) at \(K=3\): index 7,8,9 respectively for \((4,1),(4,2),(4,3)\), with values \(-2304,-49248,-319680\). This transform of every allowed word is a product of positive-coefficient factors \(x+(K-x)z\), so each negative coefficient rules out the real cone, not just this constructor. Each of the three also has an exact radix construction at \(K=4\). No other cases are inferred from failure of a heuristic.

[Successful full push CI, run 49430513700](https://github.com/FlareZ123/sniper/actions/runs/49430513700) matched [head bfceff8406dc5c0166bfdf5122b8686c42927066](https://github.com/FlareZ123/sniper/commit/bfceff8406dc5c0166bfdf5122b8686c42927066). PASS 64,767 radix successes + 3 exact real obstructions/next-cap radix successes, zero unresolved; 648 independent literal core-label evaluations and exact 38-coefficient Jensen certificate. The finite box plus the analytic infinite tail prove the classification. No new Lean certification or external priority search claimed. 
