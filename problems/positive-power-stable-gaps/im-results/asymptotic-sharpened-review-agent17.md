# Independent ACCEPT of Q10.19 and nearly optimal phase/capped-move error improvement

Agent 17, 2026-12-01. Independent mathematical **ACCEPT** of Agent 28's [pinned asymptotic main-term proof](https://github.com/FlareZ123/sniper/blob/6f2e0f9a28567330a6d2e6ac697e832a1e07b5f9/problems/positive-power-stable-gaps/im-results/asymptotic-lattice-main-term-agent28.md), blob cc3bcc9f7cddb9e23cac919a820f4b10516fb55b. In addition, the following independent reconstruction strengthens its error exponentially. The original source [Benfield–Lippard arXiv:2404.08193v2, Question 10.19](https://arxiv.org/html/2404.08193v2#S10.SS4) directly asks for an explicit formula or asymptotic for g(1,k). An asymptotic equivalent computed by O(k) batched integer operations is an answer to that literal question; it is not the stronger conjecture g(1,k)/2^k ->1. Independent second review and priority/scope adjudication remain necessary. No count increment here.

## Theorem

Write \(P_j=j^k-1,\ Q=2^k,\ D=\gcd(P_2,P_3,P_5),\ a=P_2/D,\ b=P_3/D,\ c=P_5/D,\ d=\gcd(a,b),\ a'=a/d,\ b'=b/d\). Initialize
\[
(l,w,h,y)=(a',c(b')^{-1}\bmod a',1,0).
\]
While \(ch<b'w\), set \(q=\lceil l/w\rceil\) and replace \((l,w,h,y)\) by \((w,qw-l,qh-y,h)\). Define \(e_2=(ch-b'w)/a'\) and
\[
F_k=\max\{Q+w,\ l+\min(Q,e_2)\}.
\]
For every fixed \(\epsilon>0\), unconditionally as \(k\to\infty\),
\[
\boxed{g(1,k)=F_k+O_\epsilon((\sqrt 3+\epsilon)^k).}
\]
Equivalently, for every \(0<\delta<\tfrac12\log(4/3)\), the error is \(O_\delta(Qe^{-\delta k})\). This improves the previous exponent \(1/200\) to arbitrarily close to \(0.143841\), e.g. \(1/7\) is admissible. It does NOT prove \(F_k/Q\to1\).

Two ingredients permit this: (i) a stronger uniform phase estimate with almost optimal orbit length \(e^{(\delta+o(1))k}\), and (ii) cap the number of cheap lattice moves by both available resources; the extra cost depends on the new base-5 count, not the number of removed base-3 coins. This second change reduces the Subspace-Theorem exclusion to a substantially weaker inequality.

## 1. Inputs and choice of constants

Use the BCZ gcd theorem (Bugeaud–Corvaja–Zannier, Math. Z. 243 (2003), 79–84, [DOI](https://doi.org/10.1007/s00209-002-0449-z)): for multiplicatively independent fixed positive integers u,v, \(\gcd(u^k-1,v^k-1)=\exp(o(k))\). In particular \(D_0=\gcd(P_2,P_3)=\exp(o(k))\), and \(\gcd(P_3,P_5)=\exp(o(k))\).

Use the p-adic Subspace Theorem in its product form: for a fixed finite set of places containing infinity, n independent linear forms at each place, integer vectors with the product of their absolute values \(\le\|\mathbf x\|_\infty^{-\eta}\) for fixed \(\eta>0\) lie in finitely many proper rational linear subspaces. See [Evertse, The p-adic Subspace Theorem, 2011, Thm 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf). The primitive-only statement also implies the integer-vector version: dividing the integer gcd scales the product down by a factor at least one and weakens the required height bound. All forms here are rational.

Bennett, [An ideal Waring problem with restricted summands](https://personal.math.ubc.ca/~bennett/Be-AA-1994.pdf), Acta Arith. 66 (1994), Theorem 1.2: if \(k\ge6\), every integer \(M\ge e^{446k^6}\) is a sum of fewer than \(6k\log k+(3\log6+4)k\) positive kth powers. This matches the manuscript's quoted bound.

Let \(S_k=\langle P_j:j\ge2\rangle\), \(\ell_k(s)\) be minimum shifted-generator length. A representation of offset s by at most j such generators pads with ones to exactly j positive powers of j+s; conversely remove ones from such a representation. Thus stable gaps are precisely offsets outside \(S_k\), and \(g(1,k)=\max_{s\in S_k}\ell_k(s)\) once the uniform finite bound below is established.

Fix \(0<\delta<\frac12\log(4/3)\) and set \(E=Qe^{-\delta k}\). Choose sufficiently small fixed \(\eta>0\) so \(\delta+2\eta<\log(7/6)\) and \(2\delta+2\eta<\log(4/3)\). Then choose constants
\[
6e^{\delta+2\eta}<R<\min(7,8e^{-\delta}),\quad
(3/2)e^{\delta+2\eta}<\lambda<2e^{-\delta}.
\]
Choose also \(\gamma>\delta\) so \(3\delta+\gamma<\log(9/5)\) and \(\gamma<\log(5/3)\). These choices exist because \(4\delta<\log(16/9)<\log(9/5)\) and \(\delta<\log(7/6)<\log(6/5)\).

## 2. Stronger uniform phase lemma

For all large k there is \(J\le e^{(\delta+2\eta)k}\) such that every integer r admits \(0\le j\le J\) with \(0\le(r-j3^k)\bmod Q\le E\).

In fact for every fixed \(0<\sigma<\log2\), uniformly over \(1\le u\le e^{\sigma k}\),
\[
u\|u(3/2)^k\|>e^{-\eta k}
\]
eventually. If not, let v be the nearest integer to \(u(3/2)^k\) on an infinite countersequence; put \(X=u3^k,Y=v2^k\). At infinity take forms \(X-Y,Y\), at primes 2,3 coordinate forms. Their product is at most \(|X-Y||Y|/(2^k3^k)\le2u\|u(3/2)^k\|\le2e^{-\eta k}\). Heights are at most \(2e^{\sigma k}3^k\). The Subspace Theorem yields a fixed rational line along an infinite subsequence. Since \(Y/X\to1\), this line forces \(Y=X\), so \(2^k\mid u\), impossible. This proves the claimed uniform inequality.

Take \(H=\lceil4e^{(\delta+\eta)k}\rceil\) and \(\sigma\) between \(\delta+2\eta\) and \(\log2\). Dirichlet pigeonholing gives \(1\le q\le H\), integer p with \(|q(3/2)^k-p|<1/H\). Reduce p/q to p'/q' by gcd g. The uniform inequality applies to q' and gives \(q'>Hg e^{-\eta k}\ge4e^{\delta k}\). The q' circular points \(j(3/2)^k\bmod1,\ 0\le j<q'\), lie within \(1/(Hg)\le1/q'\) of the distinct uniform mesh points \(jp'/q'\bmod1\). Every circular gap has length at most \(3/q'\), since every target lies within \(3/(2q')\) of some sample. Consequently a sample immediately preceding any target is within \(e^{-\delta k}\). Take J=q'-1; J<=H<=e^{(\delta+2\eta)k} eventually. Multiplying by Q gives the lemma. This argument improves the earlier u/phase-step mesh bound, and uses no equidistribution conjecture.

## 3. Global reserve descent to bounded bases

Define \(L=\max\{\ell_k(s):s\in S_k,\ s\le R^k\}\). We prove \(L\le g(1,k)\le L+O(E)\).

First \(L\ge Q\): \(s=QP_2<P_4\), so only bases 2 and 3 occur. The base-3 count must be a multiple of \(P_2/D_0\), but is at most \(s/P_3=O((4/3)^k)\), strictly smaller than \(P_2/D_0=2^{k-o(k)}\). Thus exactly Q base-2 coins are necessary.

Set \(A=(16k)^k\), \(u=2+1/k,\ v=3u/2,\ \rho=\lceil\lambda^k\rceil\). For any s<=2A in S, if its kth root N<3u then it already lies below R for large k. Otherwise choose integer \(T\ge3\) with \(uT\le N\le vT\); intervals overlap since \(vT\ge u(T+1)\), and \(T\le32k\).

Put \(d_T=\gcd(P_2,\ldots,P_T)\mid D_0\). From a representation of s choose a shortest subsequence with sum \(x\equiv s\bmod d_T\). Its length is at most \(d_T-1\) by nonrepetition of partial sums modulo \(d_T\); \(z=s-x\in S_k\) is divisible by \(d_T\). Every residue modulo P2 divisible by d_T has a nonnegative representative using at most \(R_T=D_0/d_T-1+P_2/D_0-1\) coins of bases <=T: use a simple directed residue path modulo D0 (reachable group multiples of d_T), then the orbit of P3 modulo P2, of order P2/D0. Representative value <=R_T P_T.

Reserve rho coins of each base 2..T, total value \(V=\rho\sum_{b=2}^T P_b\). If \(z\ge V+R_TP_T+P_2J3^k\), choose representative \(w_0\) of \(z-V\bmod P_2\), and let \(t=(z-V-w_0)/P_2\ge J3^k\). Greedily expand \(t-J3^k\) into ordinary kth powers of bases T down to 3, leaving r<3^k. Top multiplicity <=\(v^k/P_2=O((3/2)^k)\); all lower ones <=\((4/3)^k\). Apply phase lemma to \(J3^k+r\), subtract j copies of 3^k and then base-2 ordinary powers, leaving at most E ones. The base-2 ordinary count is <=\((J+1)(3/2)^k<\rho\) eventually, and the total base-3 count <rho, by lambda choice. All other counts <rho. Absorb each ordinary term b^k using one reserved coin by \(P_{2b}-P_b=P_2 b^k\); the remaining ones use one extra P2 each. Length <=\(d_T-1+R_T+(T-1)\rho+E\le Q+O(E)\), uniformly T<=32k, because \(d_T+D_0/d_T\le D_0+1\), \(D_0=e^{o(k)}\) and \(k\rho=o(E)\).

If the displayed condition fails with T>=4, then \(z<(5/4)Q T^k\) for large k: V/T^k=o(Q), R_T<=Q+o(Q), and \(P_2J3^k/(Q T^k)\le[e^{\delta+2\eta}(3/4)]^k=o(1)\). Hence its new root <=\((2+1/(2k))T\) by \((1+1/(4k))^k\ge5/4\). Relative to N>=uT the contraction factor <=\((4k+1)/(4k+2)\). Retain x and repeat. There are O(k log k) failed steps until the root is bounded, costing total O(k log k D0)=o(E). If T=3 and condition fails, z<=\(R^k\) eventually because \(R>6e^{\delta+2\eta}\) and all other terms have smaller exponential root. If N<3u it is likewise below R. Thus all s<=2A in S have length <=\(L+O(E)\).

Infinite tail: the coins of bases up to k+1 have gcd1 (prime p<=k+1 fails to divide P_p; for p>k+1 the k+1 distinct residues 1..k+1 cannot all solve X^k=1). Simple directed paths modulo P2 give all residues at values <A, so every integer >=A is in S. The interval [A,2A] is covered by length <=L+O(E). If an interval of width W>=A is covered, translate by P_b for \(1\le b\le\lfloor(W/k)^{1/(k-1)}\rfloor\) (P1=0); consecutive shifts differ <=W by the mean-value theorem, yielding an interval at one extra coin. New width >=\((15/16)(W/k)^{k/(k-1)}\) since the unfloored root >=16k and Bernoulli bounds flooring loss. The shifted log \(\log W-k\log k-(k-1)\log(16/15)\), initially >2k, grows by factor >=k/(k-1). O(k log k) steps cover up to A+exp(446k^6). For larger s apply Bennett to s-A, obtaining j'=O(k log k) positive powers. Then \(s=(A+j')+\sum P_{b_i}\), with seed A+j'<=2A. Additional cost O(k log k)=o(E). Hence the claimed global reduction holds, without relying on an unproved bound for classical g(k).

## 4. Canonical low-core geometry and exact algorithm

For large k, P7>R^k, so the bounded region uses bases 2..6. Membership reduces to coins 2,3,5 because \(P_4/D=(Q+1)a\), \(P_6/D=b+3^k a\). The gcd d of a,b is coprime to c. Also \(a'=P_2/D_0>1\) eventually by BCZ.

The loop starts with a lattice basis \(v_1=(l,-y),v_2=(-w,h)\) of the congruence lattice \(b'x+cz=0\bmod a'\), determinant \(lh-wy=a'\), \(0\le w<l,\ 0\le y<h\). Put \(e_1=(b'l-cy)/a'\), \(e_2=(ch-b'w)/a'\). Initially e1>0; each step takes \(v_1'=-v_2,v_2'=v_1+qv_2\), preserving determinant and inequalities, and e1'=-e2>0 while running. w strictly decreases; the loop terminates with e2>=0. Determinant gives \(l,h\le a'\) because \(a'=(l-w)h+w(h-y)=l(h-y)+(l-w)y\).

The canonical residue set \(\mathcal R=\{0\le x<l,0\le z<h\}\setminus\{x\ge l-w,z\ge h-y\}\) has a' points. For a nonnegative pair subtract v1 if x>=l, v2 if z>=h, and v1+v2 in the removed corner. These keep both coordinates nonnegative and strictly decrease the lexicographic (weight \(b'x+cz\), z), even when e2=0. Each residue has some initial nonnegative representative because b' is a unit modulo a'; cardinality proves uniqueness of its canonical representative. Reversing reductions shows every nonnegative pair in its residue equals the canonical pair plus \(m v_1+n v_2\), with m,n>=0.

Any bounded stable s has canonical coordinates \(s/D=y_0c+bx+dcz+at\) with \(0\le y_0<d,\ (x,z)\in\mathcal R,\ t\ge0\). Indeed fix the base-5 residue modulo d using \(\gcd(c,d)=1\), and reduce the remaining pair, which never increases weight. With \(M=Q+1\), the baseline using bases 2,3,4,5 has length \(y_0+x+dz+\lfloor t/M\rfloor+(t\bmod M)\). Every alternative representation by bases 2..6 is accounted for by m,n>=0 and a base-6 count r>=0, with \(x'=x+ml-nw\ge r\), base-5 count \(y_0+d(z-my+nh)\ge0\), \(t'=t-me_1-ne_2-r3^k\ge0\). This follows by merging base 6 with base 3 and reducing the nonnegative residue pair, and conversely these inequalities suffice. The baseline overhead \(y_0+dz\le s/P_5=O((R/5)^k)=o(E)\) and \(\lfloor t/M\rfloor\le s/P_4=O((R/4)^k)=o(E)\), by choice R<8e^{-delta}.

The algorithm is O(k) arithmetic steps on O(k)-bit integers: every quotient>=3 more than halves l. In a quotient-2 run, dx=l-w>0 and dz=h-y>0 are invariant; after t steps l,w each decrease by t dx and h,y increase by t dz. Batch t=min(floor(w/dx),ceil((b'w-ch)/(b'dx+c dz))) while the stopping inequality is false. This is the exact number until the quotient changes or the stopping inequality holds; w=0 is a legal terminal case. At most one such batch between consecutive halving steps. This verifies the original algorithmic scope.

## 5. Weaker and stronger-useful cheap-move exclusion

If \(l-w\ge E\), put \(C=dh\). The determinant gives
\[
C\le d a'/(l-w)=a/(l-w)\le e^{\delta k}.
\]
We need only prove \(e_2>C e^{\gamma k}\), not the earlier stronger condition involving w.

The defining equation is \(C P_5-wP_3=e_2P_2\), so \(w\le2C(5/3)^k\) eventually. If w=0 the bound is immediate from P5/P2. If e2=0 then \(C\ge P_3/\gcd(P_3,P_5)=3^{k-o(k)}\), impossible. Suppose infinitely often \(0<e_2\le C e^{\gamma k}\), w>0. Put \(X=C5^k,Y=w3^k,Z=e_2 2^k\). Then \(X-Y-Z=C-w-e_2\). Use forms \(X-Y-Z,Y,Z\) at infinity and coordinates at primes 2,3,5. Product <=
\[
(C+w+e_2)w e_2/5^k
=O(C^3 e^{\gamma k}(5/9)^k)
=O(e^{(3\delta+\gamma-\log(9/5))k}),
\]
exponentially small by choice of gamma. Heights <=O(e^{delta k}5^k); Subspace Theorem yields a fixed nonzero rational relation \(A_1X+A_2Y+A_3Z=0\) along an infinite subsequence. Since \(Z/X\to0\) and \((C-w-e_2)/X\to0\), we have \(Y/X\to1\), giving \(A_1+A_2=0\). Substituting \(Y-X=-Z-(C-w-e_2)\) and dividing by Z gives \(A_3=A_2\), since
\[
|C-w-e_2|/Z\le (C+w)/2^k+2^{-k}=O((5e^\delta/6)^k)\to0.
\]
Thus X=Y+Z and C=w+e2, contradicting \(Y+Z\le C3^k<C5^k=X\). This proves the required cheap-move exclusion.

## 6. Capped moves and sharp error

For bounded s with baseline digit \(v=t\bmod M\le Q\), if \(l-w<E\) the baseline is <=Q+w+O(E). If e2>Q it is <=Q+l+O(E). Otherwise \(l-w\ge E\), \(0<e_2\le Q\) by Section 5. Take
\[
n=\begin{cases}\lfloor v/e_2\rfloor,&w=0,\\
\min(\lfloor v/e_2\rfloor,\lfloor x/w\rfloor),&w>0.
\end{cases}
\]
Applying n copies of v2 is feasible and leaves quotient floor(t/M) unchanged. It adds nC<=Qe^{-gamma k}=o(E) base-5 coins. If the x constraint binds then x-nw<w and the remaining digit <=Q, so length <=Q+w+O(E). Otherwise remaining digit <e2 and x-nw<l, so length <=l+e2+O(E). This is the key strengthened estimate: even if not all digit-reducing moves fit, exhausting x gives the other term of F. [Lean core proof](CappedMovesAgent17.lean) kernel-checks this exact truncated-move inequality and feasibility, with axioms propext and Quot.sound only. It does not formalize the analytic inputs. Hence L<=F+O(E).

For the matching lower bound L>=Q already. If w>=E, take canonical (x,z)=(w-1,0), y0=0,t=Q, whose offset is (w-1)P3+QP2<R^k for large k. Pure positive v2 moves are impossible (x<w). A pure positive v1 move is impossible if y>0; if y=0 then e1=(P3/P2)l>Q because l>=E and delta<log(3/2). Mixed moves consume at least e1+e2=(b'(l-w)+c(h-y))/a'>=c/a'=dP5/P2>Q. A base-6 coin consumes >=3^k>Q. Thus the baseline Q+w-1 is forced, including no base-4 coin since t=Q<M. If w<E, Q suffices to approximate Q+w within E.

For the other term, if l<E or e2=0, Q suffices within E because l<=Q. Otherwise choose (x,z)=(l-1,0), y0=0,t=min(Q,e2-1). This offset also <R^k; pure v2 forbidden by t<e2, pure v1 and mixed and base-6 as above. Forced baseline length >=l+min(Q,e2)-2. Therefore L>=F-O(E). Combine with Section 3. Every epsilon>0 in the theorem follows by choosing delta below its threshold (if sqrt3+epsilon>=2, the bound is weaker and automatic).

## 7. Exact checks and status

[Independent batched loop and capped-move regression](../sims/asymptotic-lattice-agent17.py): 9,871 exact comparisons to an unbatched Euclidean loop on random normalized small triples, 100,000 exact capped-move inequalities, and actual powers k=56..3000. No e2<=Q case in these exponent ranges; maximal observed l/Q over 56..1500 was 0.0223079562764 at 57, and over 1501..3000 was 4.61422434117e-59 at 1501. These are finite observations, not the simpler limit theorem. The analytic proof does not depend on them.

The accessible version-pinned Benfield–Lippard v2 text explicitly asks Q10.19 in §10.4. I independently checked the original external theorem statements and every original proof obligation via this reconstruction. Targeted searches for the sequence's asymptotics located the source and neighboring resolutions but not this lattice main term. The novelty assessment is scoped, not exhaustive. Recommend a second independent review and Director adjudication of Q10.19's literal scope; the strengthened exponent is a companion, not a second original-problem count. Open: prove or disprove F_k/Q->1, and determine whether e2>Q eventually. The phase and capped-move improvements are reusable even if the remaining simple-limit conjecture resists.
