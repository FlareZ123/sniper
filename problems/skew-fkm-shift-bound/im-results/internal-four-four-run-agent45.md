# Integer Bernstein carries and the internal-length-four four-run cap

Agent 45, 2026-12-15. **Author-level unbounded theorem; finite complement under exact replay.** No new original problem count. The original Conjecture 6.9 is already verified false; this is a repaired integer-cap companion.

**Theorem.** For a four-run fence with successive comparison runs \(-^d+^4-^b+^c\), \(b\ge4,c,d\ge2,q=b+d\ge64\), the normalized order polynomial \(N!\Omega(t)\), \(N=q+c+5\), is a nonnegative integer sum of degree-\(N\) shift products with every shift in \([0,A]\), \(p=c+4,A=\max(p,q)\). Reversal/dualization gives the same conclusion when either internal run is four, with the appropriate orientation of \(q\). A99's endpoint-unit and imbalance theorems, and A45's internal-at-most-three theorems, cover all other cases except the finite residual \(6\le q<64\) specified in §6. The proof does not claim general four-run or many-turn positivity.

## 1. Integer Bernstein conductor (arbitrary degree)

For an integral polynomial \(P(t)\) of degree at most \(s\), use the unique rational expansion
\[
 P(t)=\sum_{j=0}^s \beta_j t^j(t+A)^{s-j}.
\]
Suppose \(A\) is a positive integer, \(\beta_0\ge0\), and
\[
 \beta_j\ge\sum_{i=0}^{j-1}(s-i)\quad(1\le j\le s).
\]
Then \(P\) is an **integer**, nonnegative sum of degree-\(s\) shift words with shifts in \([0,A]\). Proof: process \(j=0,\ldots,s\), keeping all earlier coordinates zero. The first nonzero remaining power coefficient is an integer \(x=A^{s-j}\beta'_j\ge0\). Remove \(\lfloor x/A^{s-j}\rfloor\) copies of the full endpoint word. Represent the remaining integer in base \(A\): a nonzero digit \(vA^i\), \(0\le i<s-j\), is the lowest coefficient of \(t^j(t+A)^i(t+v)(t+1)^{s-j-i-1}\). Every factor \(t+x\) is the convex combination \((1-x/A)t+(x/A)(t+A)\); hence the Bernstein coordinates of every shift word are nonnegative and sum to one. The at most \(s-j\) digit words spend at most \(s-j\) of each subsequent coordinate. Induction therefore proves all steps feasible, with no rational scaling. For \(A=1\) there is no remainder.

For cubics \(P=a_0+a_1t+a_2t^2+a_3t^3\), the coordinates are
\[
 \beta_0=a_0/A^3,\quad\beta_1=(a_1-3a_0/A)/A^2,\quad
 \beta_2=(a_2-2a_1/A+3a_0/A^2)/A,\quad
 \beta_3=a_3-a_2/A+a_1/A^2-a_0/A^3.
\]
It suffices that they are respectively at least \(0,3,5,6\). This exact conductor, including the alternating correction signs, is useful for all higher internal lengths.

## 2. Rank-one quotient and marked transport

Use the [arbitrary-length rank-one quotient](four-run-rank-one-agent45.md), exact source and proof there. Put \(R_j=\prod_{i=1}^j(t+i),S=R_bR_d,R=R_q,S_k=S/(t+k),T_l=R/(t+l),B=\binom qb\), \(m=\min(b,c),m'=\min(q,c)\). Write \(\delta_l=\binom ql\binom p{l+4}\). Then
\[
 Q=\frac{N!\Omega}{tR_c}=tS C_0+\sum_{k=1}^m t^2 S_k C_k+(1-t)_4\left(\delta_0R+\sum_{l=1}^{m'}\delta_l tT_l\right),
\]
\[
 C_k=\sum_{i+j+h=3}\frac{N!}{(d+i+1)!(b+c+j+1)!h!}\binom bk\binom{c+j}{k+j}(1-t)_i(1-t)_j(t)_h.
\]
All coefficients are integers. The long products have shifts in \([0,A]\). It is enough to prove the residual outside A99's imbalance sectors, namely \(q-\min(4,d)+1\le p<q+\min(b,c)\); thus \(c\ge q-7,p\ge A-3\).

For full-chain transport \(B h S-hR\) has an integer shift-word certificate for each integer \(h\ge0\): cancel the common \(R_{\max(b,d)}\), pair \(i=1,\ldots,\min(b,d)\) with \(\max(b,d)+i\), and successively replace a target factor by its source. The cumulative scales are \(h\binom{\max(b,d)+i}{i}\), all integral.

For marked transport, after cancelling equal roots the source/target multisets of \(S_k,T_l\) pair in ascending order with source root \(a\le b'\) target root and at most one ratio \(b'/a<2\). For completeness let \(u=\min(b,d),v=\max(b,d)\). With neither deletion, the unmatched lists are \([1,u]\) and \([v+1,v+u]\). If \(k\le u,l>v\), delete \(k\) from the first and \(l\) from the second; the \(i\)-th source is at most \(i+1\), target at least \(v+i\), so only the last ratio can fall below two. If \(k\le u,l\le v\), replace \(k\) by \(l\) in the source list; when \(l\le u\) the last source is at most \(u\), so only the penultimate ratio can fall below two, and when \(l>u\), \(v>u\) and only the last ratio can do so. If \(k>u,l>v\), retain the source list and insert \(k\) in place of \(l\) in the target list; \(v\ge u+1,k\ge u+1\), so all ratios are at least two except possibly the first when \(u=1,k=1\), which is impossible. If \(k>u,l\le v\), equal \(k=l\) leaves the original lists; otherwise append \(l\) to the source and \(k\) to the target, re-sort, and use \(v\ge u+1\): the first \(u\) ratios are at least two (the inserted target \(k\ge u+1\) occurs first), except that the first ratio is always at least two even if \(l=1\); the last source is at most \(v\) and may give the only small ratio. These bounds also show source \(\le\) target throughout.

Process the paired ratios in decreasing order, replacing \(n(t+b')\) by \(\lceil nb'/a\rceil(t+a)\). Their difference is a sum of linear words because the leading and constant differences satisfy \(0\le \lceil nb'/a\rceil a-nb'\le A(\lceil nb'/a\rceil-n)\). The total rounding error divided by the product of ratios is at most one, since all but possibly the final ratio are at least two. The product is \(Bk/l\) by evaluation at zero. Thus \(nS_k-hT_l\) has an integer certificate with \(n\le (Bk/l)(h+1)\), for every positive integer \(h\). Multiplying by any fixed bounded-shift word preserves this certificate.

The greedy bulk rule consequently fills demands \(\delta_l\) using marked donor multiplicities \(z_k\) if
\[
 \sum_k z_k/(Bk)\ \ge\ W+H_{m'}+2m,\qquad W=\sum_l\delta_l/l,\quad H_j=\sum_{i=1}^j1/i. \tag{T}
\]
Indeed from a donor with remaining stock \(z\), allocate the smaller of the remaining demand and \(\lfloor zl/(Bk)\rfloor-1\); if the donor cannot complete the target, its entire remaining normalized stock is less than the allocated amount divided by \(l\), plus \(2/l\le2\). A completed target has overhead at most \(1/l\). This counts the rounding and discarded donor reserves without assuming fractional stock is usable.

## 3. Quartic replacement and the unmarked budget

The fixed marked donor
\[
 K=(t+4)(t+5)^2+t^2(t+24)=100+65t+38t^2+2t^3
\]
satisfies the literal identity
\[
 (1-t)_4+tK=(t+1)(t+2)(t+3)(t+4)+t^2(t+5)(t+13)+t^4.
\]
Since \(A\ge64\), every shift is allowed. A single donor unit absorbs a single marked signed term.

For the unmarked term put \(\delta=\delta_0=\binom p4\) and \(G_0=\prod_{i=0}^3(t+p-i)\). Its constant is \(24\delta\); denote its other coefficients by \(L_1,L_2,L_3,1\). Choose
\[
 s=\left\lceil(50\delta+L_1)/A^3\right\rceil,\qquad
 n=\left\lceil(12\delta+L_3)/A\right\rceil,\quad U_0=s(t+A)^3+nt^2(t+A).
\]
Then \((\delta(1-t)_4+tU_0-G_0)/t\) is an integral cubic with coefficients
\[
 r_0=sA^3-50\delta-L_1,\quad
 r_1=35\delta+3sA^2-L_2,\quad r_2=-10\delta+3sA+nA-L_3,\quad r_3=\delta+s+n-1.
\]
For \(A\ge64,p\ge A-3\), \(\delta\ge\binom{A-3}4\ge A^3\), by the increasing ratio \(A\prod_{j=3}^6(1-j/A)/24\) and the value at 64. Also \(L_i\le\binom4i A^{4-i}\). Thus \(sA^3\le55\delta<56\delta,\ nA\le13\delta,\ 0\le r_0<A^3,\ 34\delta\le r_1\le38\delta,\ 2\delta\le r_2\le4\delta,\ r_3\ge\delta-1\). The cubic conductor holds: \(\beta_1\ge(34\delta-3A^2)/A^2\ge3,\ \beta_2\ge(2-76/A)\delta/A\ge5,\ \beta_3\ge(1-4/A)\delta-2\ge6\). So the unmarked replacement is positive.

Write \(C_0=\sum a_i t^i\). We prove the four uniform stock inequalities
\[
 \frac{a_0}{B\delta}\ge56,\quad
 \frac{a_1-3a_0/A}{B\delta}\ge1,\quad
 \frac{a_2-2a_1/A+3a_0/A^2}{B\delta}\ge14,\quad
 \frac{a_3-a_2/A+a_1/A^2-a_0/A^3}{B\delta}\ge1/20. \tag{U}
\]
They imply the conductor for \(C_0-BU_0\): extraction spends only \(Bs\) of \(\beta_0\) and \(Bn\) of \(\beta_2\). Remaining margins are at least \(0,B\delta/A^2,B\delta/A,B\delta/20\), hence \(0,3,5,6\). Full-chain transport moves the extracted donors with no rounding loss.

Here are all algebraic certificate details for (U). Let \(D=d+2,E=b+c+2,M=N!/((d+1)!(b+c+1)!)\), and \(H=6(D)_3(E)_3\). The four normalized coefficient numerators \(h_i=Ha_i/M\) are the coefficients of
\[
 \sum_{i+j+h=3}\frac6{j!h!}(D+i)_{3-i}(E+j)_{3-j}(c+1)_j(1-t)_i(1-t)_j(t)_h.
\]
For \(v_0=\min(d,4)\), the exact factorial ratio gives
\[
 \frac M{B\delta}=\frac{24N(N-1)(N-2)(N-3)}{(d+1)(c+1)_4}
 \prod_{i=1}^d\frac{b+c+1+i}{b+i}
 \ \ge\ R_*=\frac{24N(N-1)(N-2)(N-3)}{(v_0+1)(c+1)_4}
 \prod_{i=1}^{v_0}\frac{b+c+1+i}{b+i}.
\]
For \(d>4\) each further ratio is at least \(1+(c+1)/q>5/4\), which compensates the increasing denominator \(d+1\) by induction. Write \(R_*=R_n/R_d\). The four integer polynomials checked are
\[
 h_0R_n-56HR_d,\quad(h_1A-3h_0)R_n-AHR_d,
\]
\[
 (h_2A^2-2h_1A+3h_0)R_n-14A^2HR_d,\quad
 20(h_3A^3-h_2A^2+h_1A-h_0)R_n-A^3HR_d.
\]
Set \(e=p-q\). For fixed \(v_0=2,3\) set \(d=v_0\), and for \(v_0=4\) set \(d=4+z\). For \(1-v_0\le e\le2\) take \(b=4+x,p=b+d+e,c=p-4\), \(A=q\) for \(e<0\), otherwise \(A=p\). For all \(e\ge3\), take \(e=3+x,b=4+x+y\), with the same \(p,c,A=p\); this covers \(e\le b-1\). All free variables are nonnegative integers. In each region \(q=4+v_0+\sum\) free variables, so \(q\ge64\) implies at least one free variable is at least \(\lceil(64-4-v_0)/(\#\text{free variables})\rceil\). Translate each in turn by that threshold. The exact coefficient-dictionary expansion of the four displayed polynomials on these covering regions has **112 nonnegative numerator polynomials, 17,924 nonzero terms**; [checker](../sims/InternalFour45.py), function check_tail, gives the full reproducible certificate. This is a finite symbolic identity check covering all unbounded parameters, not numerical sampling. The inequalities establish positive numerators before replacing the true ratio by its lower bound.

## 4. Marked cubic stock reserve

For \(k\ge1\) set \(\alpha_k=\binom bk\binom ck\), \(u=1/D,\ U=u/(D+1), X=U/(D+2)\), \(v=(c+1)/((k+1)E), V=v(c+2)/((k+2)(E+1)), Y=V(c+3)/((k+3)(E+2))\). Normalize \(C_k=\sum a_i t^i\) by \(M\alpha_k\). The four coefficients are exactly
\[
 a_0/(M\alpha_k)=6(X+Y)+2(uV+Uv),
\]
\[
 a_1/(M\alpha_k)=1/3+(u+v)/2+2(U+V)+uv-11(X+Y)-5(uV+Uv),
\]
\[
 a_2/(M\alpha_k)=1/2-3(U+V)-2uv+6(X+Y)+4(uV+Uv),
\quad a_3/(M\alpha_k)=1/6-(u+v)/2+(U+V)+uv-X-Y-uV-Uv.
\]
Here \(0<u\le1/4,0<v\le1/2,\ (4/5)u^2\le U\le u/5,\ (2/3)v^2\le V\le v/3,\ (2/3)uU\le X\le U/6,\ vV/2\le Y\le V/4\). The lower \(V,Y\) comparisons use \((c+j)/(E+j-1)\) increasing in \(j\) and \((k+1)/(k+2)\ge2/3,(k+1)/(k+3)\ge1/2\). These yield
\[
 0\le a_0/(M\alpha_k)\le13/30,\quad
 1/4\le a_1/(M\alpha_k)\le4/3,\quad
 3/20\le a_2/(M\alpha_k)\le1/2,\quad
 a_3/(M\alpha_k)\ge19/1200.
\]
Details: the constant upper bound is \(2U+2V\). For the linear lower use \(1/3+(u+v)/2+uv-(7/3)U-2V\ge1/4\); the upper drops negative terms. For the quadratic lower use \(1/2-(3-4u-4v)U-(3-4u-3v)V-2uv\ge1/2-3u/5+4u^2/5-v+v^2+2uv/15\ge3/20\); the upper follows from \(6X\le U,6Y\le3V/2\), \(4Uv\le2U,4uV\le V\). For the cubic lower use
\[
 f(u,v)=1/6-(u+v)/2+(5/6-v)(4/5)u^2+(3/4-u)(2/3)v^2+uv.
\]
Its \(u\) derivative is at most \(-1/6+3v/5-2v^2/3<0\), so its minimum over the rectangle occurs at \(u=1/4\). There \(f=1/12-3v/10+v^2/3\ge19/1200\).

Extract \(z_k=\lfloor a_0/160\rfloor\) copies of \(K\). The remaining constant is nonnegative. By the cubic conductor, its other Bernstein coordinates are at least
\[
 \frac{M\alpha_k}{A^2}\left(1/4-\frac{65}{160}\frac{13}{30}-\frac{3}{A}\frac{13}{30}\right),
\quad\frac{M\alpha_k}{A}\left(3/20-\frac{38}{160}\frac{13}{30}-\frac{2}{A}\frac43\right),
\]
\[
 M\alpha_k\left(19/1200-\frac{2}{160}\frac{13}{30}-\frac{1}{2A}-\frac{13}{30A^3}\right).
\]
Each exceeds \(3,5,6\), respectively: \(M\alpha_k\ge N(N-1)(N-2)\ge A^3\), the brackets are positive and increasing in \(A\), and the exact evaluations at 64 are certified in the checker. Thus all unused cubic stock admits an exact integer certificate.

## 5. Weighted Vandermonde reserve fills all marked demands

Write \(\alpha_k^{(j)}=\binom bk\binom{c+j}{k+j}\), \(H^{(j)}=\binom{b+c+j}{c}\), \(G=\binom{q+c+4}{c}\). Vandermonde and its first moment give
\[
 \sum_{k\ge1}\alpha_k^{(j)}/k\ge H^{(j)}(b+c+j)/(bc)\left(1-\alpha_0^{(j)}/H^{(j)}\right)^2.
\]
This is Cauchy-Schwarz, with mean \(bc/(b+c+j)\). Since \(b\ge4,0\le j\le3\), the omitted fraction is at most \(840/((c+4)(c+5)(c+6)(c+7))\). Put this upper bound \(\epsilon_c\). Also \(1/l\le1/(l+1)+3/((l+1)(l+2))\) for \(l\ge1\), so the two binomial inverse moments give
\[
 W\le\frac{GN}{(q+1)(c+1)}\left(1+\frac{3(N+1)}{(q+2)(c+2)}\right).
\]
The inverse moments follow by replacing \(\binom ql/(l+1)_j\) with \(\binom{q+j}{l+j}/(q+1)_j\) for \(j=1,2\), extending the nonnegative sums to the full Vandermonde sums.

For constants \(a_{0,k}\) of \(C_k\),
\[
 \sum_{k\ge1}a_{0,k}/k=M\sum_{k\ge1}\frac{6\alpha_k^{(0)}/(D)_3+2\alpha_k^{(1)}/((D)_2E)+2\alpha_k^{(2)}/(D(E)_2)+6\alpha_k^{(3)}/(E)_3}{k}.
\]
Using \(MH^{(j)}/(BG)=N(q+1)(q+2)(q+3)(q+4)b!(b+c+j)!/((d+1)(b+j)!(b+c+1)!)\) gives the lower bound for \(\sum a_{0,k}/(BkW)\):
\[
 \frac{(q+1)^2(q+2)(q+3)(q+4)(c+1)(1-\epsilon_c)^2}
 {bc(d+1)(1+3(N+1)/((q+2)(c+2)))}
 \left(\frac{6(b+c)}{(D)_3(b+c+1)}+\frac{2(E-1)}{(D)_2 E(b+1)}
 +\frac{2E}{D(E+1)(b+1)(b+2)}+\frac{6(E+1)}{(E+2)(b+1)(b+2)(b+3)}\right).
\]
Let \(L=b+3,J=d+4\), \(L+J=q+7\). The bracket is at least \((q-3)/(q-2)\) times \(6/J^3+2/(LJ^2)+2/(L^2J)+6/L^3\), using \(c\ge q-7,b\ge4\). Divide by \(b(d+1)\le LJ\). Pairing symmetric terms by AM-GM and \(LJ\le(q+7)^2/4\) gives at least \(512/(q+7)^5\). Drop \((c+1)/c\ge1\) and replace \(c\) by \(q-7\) in the monotone factors. The resulting lower bound is
\[
 512\frac{(q+1)^2(q+2)(q+3)(q+4)}{(q+7)^5}
 \frac{q-3}{q-2}\frac{(1-\epsilon_{q-7})^2}{1+3(1/(q+2)+1/(q-5)+2/((q+2)(q-5)))} >320.
\]
Every factor improves with \(q\ge64\); the exact evaluation at 64 is certified. Consequently \(\sum z_k/(Bk)>2W-H_m/B\). Since \(W\ge q\binom p5\ge4q\) and \(H_m/B+H_{m'}+2m\le4q\), (T) follows. Transport the extracted copies of both cubic donor words together. The fixed quartic identity absorbs each marked signed term. The unmarked identity and remaining stocks from §§3–4 complete a nonnegative integer representation of \(Q\); multiply by \(tR_c\) to prove the theorem.

## 6. Finite complement and exact replay status

The only additional internal-length-four cases not already covered by A99 or earlier A45 sectors are \(6\le q<64\), \(4\le b\le q-2,d=q-b\), \(\max(6,q-\min(4,d)+1)\le p<q+\min(b,p-4)\), \(c=p-4\). The checker attempts the same exact stock separation with literal cubic carries and the exact weighted reserve test; otherwise it directly applies integer radix to the full degree-\(q+4\) quotient. A successful radix run is a certificate: each subtraction is an exact word polynomial, each processed coefficient is zero afterward, and all used multiplicities and shifts are nonnegative and bounded. Independent full word reconstruction and literal weak-map evaluations are sampled in every shard, and seven explicit larger constructions test the full transport. No optimizer, floating-point gate or scaling multiplier is used.

The 112 symbolic numerator checks passed locally. The small finite range through \(q=23\) passed locally (the last local command timed out only after printing its finite PASS, during optional extra constructions). The full finite residual is under [push CI 49460126725](https://github.com/FlareZ123/sniper/actions/runs/49460126725), exact test commit b983317fd2244c7d3ceea64811a1c87874770d1e, test blob ad4950256a6dd77c7b6b3a759d70e09870f6782b. Do not mark the entire finite complement closed until its jobs pass. Independent nonauthor review and external novelty assessment are pending. The conductor itself is analytic and valid for arbitrary degree; extension to internal lengths at least five requires new signed-stock bounds.
