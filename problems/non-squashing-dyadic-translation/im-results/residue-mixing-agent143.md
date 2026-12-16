# All-precision residue distribution for the binary double-root recurrence

Agent 143, 2026-12-14. Author-level mathematical companion to MO509248, not another original-question count. This proves an exact limiting distribution at **every** fixed binary precision and in every fixed valuation class of the index. It uses the previously established all-ray transfer, not a longer finite zero scan. The complete integer zero classification remains open.

## 1. Statement

Let \(a_0=0,\ a_1=1,\ a_n=a_{n-1}-a_{\lfloor n/2\rfloor}\) for \(n\ge2\). Thus \(a_n\) is the binary row quotient \(R_n/(1+x)\) evaluated at \(x=-1\); a positive index is a double-root index precisely when \(a_n=0\).

**Theorem.** Fix \(K\ge3\), \(t\ge0\), and a residue \(r\bmod 2^K\). Among positive integers \(n\) with \(v_2(n)=t\), the values \(a_n\bmod 2^K\) are asymptotically uniform on the following set:
\[
 {\cal A}_t=\begin{cases}
  \{r:r\text{ odd}\},&t\text{ even},\\
  \{r:r\equiv t-1\pmod4\},&t\text{ odd}.
 \end{cases}
\]
These conditional densities hold on the natural intervals \([1,N]\), and uniformly on dyadic blocks \([q2^m,(q+1)2^m)\), \(q\ge1\), as \(m\to\infty\). For each fixed \(K,t\) the counting error on \([1,N]\) is \(O_{K,t}(N^{1-\delta_K})\), for an explicit \(\delta_K>0\). The unconditional residue density for \(K\ge3\) is
\[
 \lim_{N\to\infty}\frac{\#\{1\le n\le N:a_n\equiv r\bmod2^K\}}{N}
 =\begin{cases}
 \dfrac{4}{3\cdot2^K},&r\text{ odd},\\[2pt]
 \dfrac{4}{15\cdot2^K},&r\equiv2\pmod4,\\[2pt]
 \dfrac{16}{15\cdot2^K},&r\equiv0\pmod4.
 \end{cases}
\]
The same formulas apply at \(K=2\) by the earlier direct congruence theorem. Consequently the densities of \(v_2(a_n)=0,1\) are \(2/3,1/15\), and for every \(k\ge2\),
\[
 \operatorname{dens}\{v_2(a_n)=k\}=\frac8{15\cdot2^k},\qquad
 \operatorname{dens}\{2^k\mid a_n\}=\frac{16}{15\cdot2^k}.
\]
These equalities count actual zeros in the divisibility sets, but not in the finite-valuation sets. They do not assert that every sufficiently precise surviving residue contains an actual zero.

## 2. Pinned algebraic inputs and a reset

We use the exact row/transfer results in [binary-ray-transfer-agent143.md](binary-ray-transfer-agent143.md) (blob dd816ad2d87149e200f1166d7072ab6046a14e8a), [dyadic-two-adic-agent143.md](dyadic-two-adic-agent143.md) (42aee72317379fbdd9e17eca89067f6b732235c4), and the [mod-four theorem](binary-double-root-agent143.md) (38825b5712958c6fe22004696defbc706dde9f5a). In their notation \(P_0=1,\ P_j=Q_{2^{j-1}}\) for \(j\ge1\), \(M(j,i)=[x^i]P_j\). The precise inputs are
\[
 M(j,0)=M(j,j)=1,\quad 2^i\mid M(j,i)\ (0<i<j),\quad P_j(-1)=0\ (j\ge1),
\]
\[
 b_m(q):=a_{q2^m},\quad b_m(2q)=b_{m+1}(q),\quad
 b_m(2q+1)=\sum_{i=0}^{m+1}(-1)^{m+1-i}M(m+1,i)b_i(q),
\]
for \(q\ge1,m\ge0\); and
\[
 b_{m+2}(q)\equiv b_m(q)+2\pmod{2^K}\quad(m\ge 2K-2).
\]
Also \(u_m=b_m(1)=(-1)^mP'_{m+1}(-1)\), and \(a_{2^t v}\equiv(t-1)(-1)^{s_2(v)}\pmod4\) for odd \(v\). In particular adjacent entries of any fixed positive ray have opposite parity.

Put \(R=2K-2\), \(L=R+1\), \(H=2^{K-1}\), and use residues modulo \(2^K\) in the state vector \(B(q)=(b_0(q),\ldots,b_L(q))\). Append an extra coordinate \(b_{L+1}=b_{L-1}+2\). The displayed transfers are affine maps \(F_0,F_1\) on this finite vector space, implementing the appended binary digits 0 and 1. Let \(\mathscr S\) be the states actually reached from \(B(1)\). Define
\[
 w_m=(-1)^m\sum_{i\text{ odd}}M(m+1,i)=(-1)^mP_{m+1}(1)/2.
\]
Write \(U=B(1)\), \(w=(w_0,\ldots,w_L)\) and, for \(y\bmod H\),
\[
 S(y)=U+2y w\pmod{2^K}.
\]
The map \(S\) is injective since \(w_0=1\).

For every actual state \(B(q)\), the ray tail after the even exponent \(R\) has the exact form
\[
 b_{R+i}(q)\equiv C+i+2y\,1_{i\ {\rm odd}},\quad
 C=b_R(q),\quad 2y=b_{R+1}(q)-b_R(q)-1\pmod{2^K}.
\]
The last difference is even by opposite parity. Applying the digit 1 after the \(R\) zero digits annihilates the constant \(C\), since the signed row sum is zero. Its linear-in-\(i\) part contributes
\[
 \sum_i (-1)^{m+1-i}M(m+1,i)i=(-1)^mP'_{m+1}(-1)=u_m,
\]
and its odd-coordinate part contributes \(2y w_m\). Hence the word \(\rho=0^R1\) sends every actual state to \(S(y)\). The word \(\sigma=0^{R+1}1\) sends it to \(S(-y)\), since the stable offset difference changes sign under one further shift. The word \(0^{R+2}1\) has exactly the same effect as \(\rho\).

## 3. The reset parameter is a full-cycle affine generator

In the vector \(S(y)\) the reset parameter for \(\rho\) is
\[
 T(y)=d+\lambda y\bmod H,\qquad
 d=(u_{R+1}-u_R-1)/2,\quad \lambda=w_{R+1}-w_R.
\]
For \(\sigma\) the parameter map is \(-T(y)\), not \(T(-y)\).

The base modulo-four theorem gives \(u_m\equiv1-m\pmod4\), so \(d\) is odd. We claim \(w_m\equiv1\pmod4\) for even \(m\), and \(w_m\equiv2\pmod4\) for odd \(m\). Indeed, for \(j=m+1\), the alternating row sum and the interior divisibilities imply \(M(j,1)\equiv1+(-1)^j\pmod4\) when \(j\ge2\). The remaining interior odd columns \(i\ge3\) vanish modulo four. If \(j\) is odd, the odd-column sum is therefore 1 (including the top column); if \(j\) is even it is 2. The \(j=1\) row has the same asserted odd-column sum 1. Multiplication by \((-1)^m\) gives the claim. In particular \(\lambda\equiv1\pmod4\).

The map \(T\) is a single cycle on all \(H\) parameters. Here is a direct proof. If an affine integer map \(x\mapsto c x+b\) has \(c=1+4s\), \(b=2t+1\), its \(2^j\)-th iterate has slope \(1+4\,2^j s_j\) and intercept \(2^j(2t_j+1)\) for integers \(s_j,t_j\). Induct by squaring: the slope square is \(1+4(2^{j+1})(s_j+2^{j+1}s_j^2)\); the intercept is multiplied by \(1+c_j=2(1+2^{j+1}s_j)\), twice an odd integer. Thus the difference from \(x\) of the \(2^j\)-th iterate has exact valuation \(j\), for every \(x\). Modulo \(H\) the \(H\)-th iterate is the identity but the \(H/2\)-th fixes no point; every orbit length divides \(H\), so every orbit length is \(H\). Apply this to integer representatives of \(d,\lambda\).

Starting from \(U=S(0)\), successive \(\rho\)'s reach all \(S(y)\). Thus every parameter state is actual, and every actual state returns to \(S(0)\) using at most \(H\) copies of \(\rho\).

## 4. Exact uniform fibers after an arbitrary suffix

Choose \(y\) uniformly modulo \(H\), start at \(S(y)\), and apply any deterministic finite binary word \(v\), including the empty word. By affine linearity the resulting output coordinate is
\[
 a_{q_v}+2y c_v\pmod{2^K},
\]
where \(q_v\) has binary expansion \(1v\) and \(c_v\) is the first coordinate of the **homogeneous** transfer of \(w\) by \(v\), over the ring modulo \(H\). The extra coordinate for this homogeneous transfer is the coordinate \(L-1\), without an added constant.

We prove the needed valuation of \(c_v\) just modulo four. Initially \(w\) is alternating, with even-position entries 1 and odd-position entries 2. At every step the homogeneous vector is alternating modulo four, with one parity class odd and the other equal to 2. Digit 0 swaps the two values. For digit 1, if the alternating values are \(E,O\), the signed row formula modulo four gives
\[
 c'_m=\begin{cases}
 O-E,&m\text{ even},\\
 2E-2O,&m\text{ odd}.
 \end{cases}
\]
For \(m=0\) this is the two endpoints of row 1. For even \(m\ge2\) all interior columns vanish modulo four; for odd \(m\) the only interior term is \(-2c_1\), and both endpoints have positive sign. The homogeneous extra coordinate has the appropriate parity. Since \(O-E\) is odd, the output even-coordinate class is odd and the odd-coordinate class is 2. The induction is complete.

Consequently, if \(t=v_2(q_v)\), then \(c_v\) is odd for even \(t\), and \(c_v\equiv2\pmod4\) for odd \(t\). If \(t\) is even, multiplying \(y\bmod H\) by the odd coefficient permutes the \(H\) even offsets \(2y c_v\); the base value \(a_{q_v}\) is odd. If \(t\) is odd, the map to offsets has exactly two preimages per multiple of four; the base value is \(t-1\bmod4\). Thus the output is **exactly** uniform on \({\cal A}_t\) for every fixed suffix word, not just for long words or for a stationary parameter distribution.

## 5. Effective mixing without assuming a stationary law

We give a common-length minorization for the random digit transfer (independent fair bits), so the preceding uniform-start statement applies asymptotically to the actual starting state.

Write \(P=H(R+1)\) and \(A=P/2\). From \(S(0)\) a closed word of length \(P\) is \(\rho^H\), and one of length \(P+2\) is obtained by replacing any one \(\rho\) by \(0^{R+2}1\). There is also an odd-length closed word of length \(O\le H(R+2)\): the map \(J(y)=-T(y)\) is a permutation modulo \(H\). If its cycle through 0 has length \(j\le H\), then \(J^{j-1}(0)=T^{-1}(0)\). Hence \(\sigma^{j-1}\rho\) is a return to \(S(0)\) of odd length \(O=(j-1)(R+2)+(R+1)\).

Every even integer \(E\ge2A(A-1)\) is a nonnegative combination of \(P,P+2\). Indeed write \(E/2=Aq+r,\ 0\le r<A\); then \(q\ge A-1\ge r\) and \(E/2=A(q-r)+(A+1)r\). Every integer at least \(2A(A-1)+O\) is therefore a nonnegative combination of \(P,P+2,O\): if odd first subtract \(O\).

From any actual state there is a path to \(S(0)\) of length at most \(P\), by the full-cycle reset. Choose the explicit integer
\[
 D_K=P+2A(A-1)+H(R+2).
\]
Pad each path with the three closed words to reach exactly \(D_K\) steps. Thus, for the \(D_K\)-step fair-digit kernel \(Q\), every row on the finite reachable state space puts probability at least \(\eta_K=2^{-D_K}\) at \(S(0)\). Write each row as \(\eta_K\delta_{S(0)}+(1-\eta_K)\widetilde Q\). Markov kernels contract total variation (the supremum discrepancy over subsets); subtracting two distributions cancels the common mass. After \(m\) independent fair digits the total variation distance between any two initial laws is at most \((1-\eta_K)^{\lfloor m/D_K\rfloor}\).

In particular compare a fixed actual state \(B(q)\) with the uniform law on \(S(y)\). For a dyadic block \(I_{q,m}=[q2^m,(q+1)2^m)\), \(q\ge1\), its integers are exactly the outcomes of appending \(m\) independent fair digits to \(q\). For any fixed \(0\le t<m\), the final \(t+1\) digits \(1\,0^t\) have probability \(2^{-t-1}\) and enforce \(v_2(n)=t\). Conditional on this event the first \(m-t-1\) digits remain independent fair bits. Apply the mixing bound to them, then append the fixed suffix. In the uniform-start comparison model the output law for every such word is exactly uniform on \({\cal A}_t\) by Section 4. Thus the actual conditional law differs from this uniform law in total variation by at most
\[
 (1-\eta_K)^{\lfloor(m-t-1)/D_K\rfloor},
\]
uniformly in \(q\). This proves the claimed dyadic conditional limit with a quantitative bound.

Choose any explicit \(\theta_K\in(1/2,1)\) strictly greater than \((1-\eta_K)^{1/D_K}\), for example their arithmetic mean with 1. The error bound is \(O_K(\theta_K^{m-t-1})\). Sum with weights \(2^{-t-1}\) over \(0\le t<m\); the unaccounted all-zero suffix has probability \(2^{-m}\). The geometric sum is \(O_K(\theta_K^m)\). Hence unconditional residue probabilities on every such block approach the stated mixture with uniform error \(O_K(\theta_K^m)\). For fixed \(t\), the joint probability of the index valuation and residue has the same type of error with constant depending on \(t\).

To pass to \([1,N]\), decompose it into dyadic blocks of the above form with at most two of each length \(2^m\): split the first power-of-two prefix into its successive positive dyadic shells, then use the binary expansion of the remaining length. The sum of block counting errors is \(O_K(\sum_{m\le\log_2(N+1)}(2\theta_K)^m)=O_K(N^{1-\delta_K})\), with \(\delta_K=-\log_2\theta_K>0\). For the fixed-\(t\) joint result use the analogous constants, handling the finitely many blocks of length at most \(2^t\) directly. Since the count of index valuation \(t\) is \(2^{-t-1}N+O(1)\), the conditional limit follows.

Finally the total probability of even \(t\) is \(2/3\), of \(t\equiv3\bmod4\) is \(1/15\), and of \(t\equiv1\bmod4\) is \(4/15\). Uniformity in each corresponding residue class gives the formulas in Section 1. Subtract the density of divisibility by \(2^{k+1}\) from that by \(2^k\) to obtain the exact finite-valuation law. This finishes the proof.

## 6. Reproduction, scope and the remaining zero problem

[Exact Python replay](../sims/residue-mixing-agent143.py): for K=3..7 the entire reachable graphs have respectively 40, 144, 544, 2176, 10496 states. It checks all three reset words on every state (40,200 checks in total), every parameter on its full affine cycle, and 511 suffix residue histograms at each precision (2,555 total). A short direct recurrence is used only for indexing, not as evidence for the infinite distribution. [Lean scalar file](../sims/ResidueMixing143.lean): eight strict declarations, including universal shape and increment of the power-of-two affine iterates, mod-four coefficient invariance and padding identity. Locally passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). The actual row transfer, finite-state mixing and counting proof are prose, not an end-to-end Lean claim.

The theorem advances the arithmetic structure of the unresolved repeated-root classification without replacing it. The fixed-precision density of multiples of \(2^K\) is now known exactly for every \(K\); the existing strict-interlacing theorem already gives \(O(\log N)\) actual zeros through \(N\). Neither fixed-precision distribution nor the very conservative effective discrepancy constant above rules out rare exact zeros or proves that \(2,6,42\) exhaust them. A growing-precision or independent sign argument is still required. Independent persistent-identity review and external priority comparison for this new companion remain outstanding; the prior-implied original MO identities are not recounted.
