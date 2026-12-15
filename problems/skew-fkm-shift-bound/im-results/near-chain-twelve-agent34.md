# Near-chain sharp integer shift cap at twelve quadratic defect

Agent 34, 2026-12-15. Issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). Independent reconstruction of A70's quadratic theorem, with a stronger author-level quantitative result. No new original-problem count. External priority and independent review of the improvement remain pending.

**Theorem.** A connected skew Young diagram with a marked row of length \(L\) and \(k\ge2\) other cells has sharp original-normalization INTEGER shift cap \(L-1\) if \(L\ge12k^2\). Its quotient by the length-\(L\) rising factorial lies in the integral length-\(k\) word monoid at shifts \(\{0,1,A\}\), where \(A=k^2\) for one nonempty external side, \(A=3k^2\) for two. Consequently for height \(h\) and defect \(k=N-h\ge2\), the sharp cap is \(h-1\) whenever \(h\ge12k^2\). In particular all height-cap exceptions of positive defect \(k\ge2\) lie below this threshold.

This strengthens A70's \(160k^2\) threshold by a factor \(40/3\), using the actual parent of each negative contribution rather than charging the worst binomial coefficient to all parents. The difference between one- and two-sided endpoint conductors is essential to the stated proof.

## 1. Independent reconstruction of determinant and flag inputs

Take the marked row to be row \(r\); let \(p,q\) count the rows above and below it. Normalize \(\lambda/\mu\) with all rows nonempty and successive rows overlapping. Since \(L>2k\), the upper and lower portions are incomparable to one another: the upper portion lies within \(k\) columns of the right end, the lower portion within \(k\) columns of the left end. Each nonempty portion is connected. Write their order polynomials \(P,S\), with the empty polynomial 1.

Use Kreweras's determinant \(M_{ij}=\binom{t+\lambda_i-\mu_j-1}{\lambda_i-\mu_j-i+j}\), with negative lower index giving zero. Its blocks are \(U_0,u,X;v,a,w;0,y,V_0\). Every nonzero permutation term uses exactly one entry whose row index is \(\le r\) and column index \(\ge r\), because the lower rows cannot use upper columns. Laplace expansion by this entry (or Schur elimination of the two outer blocks) gives the quotient
\[
Q_L=(L+k)!\Omega(t)/(t)_L
=\sum_{a=0}^p\sum_{b=0}^q D_{ab}H_{ab}(t)J_{a+b}(t)U_a(t)V_b(t),
\]
where \((t)_L=\prod_{j=0}^{L-1}(t+j)\), \(U_0=P,V_0=S\), \(m=a+b,\ s_a=\lambda_{r-a}-\lambda_r,\ s'_b=\mu_r-\mu_{r+b},\ s=s_a+s'_b\), and
\[
 D_{ab}=m!\prod_{i=s+m+1}^k(L+i)\prod_{i=0}^{s-1}(L+i),\quad
 H_{ab}=\prod_{i=0}^{s-1}(1+t/(L+i)),\quad J_m=\prod_{i=1}^m(1-t/i).
\]
Here \(s+m\le k\). Indeed the entry at \((r-a,r+b)\) has lower binomial index \(L+s+m\); cancellation with \((t)_L\) leaves the displayed long/short factors and scalar, with the sign \((-1)^m\) from the signed cofactors. This is A60's exact long-row determinant reduction. Integrality of \(Q_L\) follows independently from the natural-label descent expansion of \((L+k)!\Omega\): each linear extension has an increasing subsequence of length \(L\), hence at most \(k\) descents, and every length-\((L+k)\) shifted rising word in that expansion is divisible by \((t)_L\).

For \(a>0\), \(U_a\) is the determinant of the upper portion with row \(r-a\) replaced by the marked-row entries, moved to the end and with its cofactor sign corrected. Equivalently shorten the last \(a\) outer endpoints to \(\lambda_{j+1}-1\), keep the inner endpoints, and set flags \(f_j=1\) on these last rows (zero elsewhere). The determinant counts weak order maps with row bounds \(t+f_j\). To see the flagged identity, use monotone lattice paths from \((\mu_j-j,j)\) to \((\lambda_i-i,t+i-1+f_i)\); the single-path count is the flagged binomial entry. The decreasing horizontal coordinates and increasing vertical coordinates of both ordered endpoint sequences imply that reversed matched endpoints force intersection. The identity matching's disjoint paths encode weak row/column maps. Thus LGV counts exactly those maps. Splitting at label \(t\), the cells at most \(t\) are an ideal and the remaining cells have their unique extra label \(t+1\). Hence \(U_a\) is a positive sum of order polynomials of ideals \(I\) of the original upper portion that contain all unflagged cells and lie in the shortened outer shape. The lower cofactor \(V_b\) follows by rotation and transpose of the corresponding block. Every omitted suffix \(D=U\setminus I\) has exactly \(a\) nonempty rows; neighboring suffix rows overlap at \(\lambda_{j+1}\) and \(|D|\ge s_a+a\). The identical statement applies below.

The connected-flag identity is
\[
 j![t^j]\Omega(T;t)=\sum_{\mathcal F}\prod_{C\in\mathcal F}\ell(C),
\quad \ell(C)=[t]\Omega(C;t),
\]
where the flags partition \(T\) into an ordered sequence of nonempty connected ideal differences. This follows by extracting the multilinear coefficient in the multivariate order-map decomposition over successive label intervals. Disconnected blocks have zero linear coefficient; for a connected skew block of width \(W\) and height \(H\), FMP Proposition 4.1 gives \(\ell(C)=(W-1)!(H-1)!/(W+H-1)!\). Its perimeter satisfies \(W+H-1\le |C|\). Thus for blocks in a \(k\)-cell portion \(\ell(C)\ge k^{-H}\), and also \(\ell(C)\ge 4^{-(|C|-1)}\). These identities establish nonnegative coefficients.

For \(1\le e\le a\), extend a flag of \(I\) by partitioning the \(a\) omitted rows into \(e\) consecutive groups, appending top to bottom. This gives connected blocks and weight at least \(k^{-a}\); the factorial ratio costs at most \(k^e\). At fixed initial flag length the extension is injective (the prefix recovers \(I\)). Thus coefficientwise
\[
 t^eU_a\preceq k^{a+e}P.
\]
To extend by \(a+l\) blocks, split every omitted row into horizontal chains with \(l\) additional cuts. Each of the \(\binom{|D|-a}{l}\ge\binom{s_a}{l}\) choices has weight at least \(k^{-(a+l)}\), since a chain's linear coefficient is its reciprocal length. This proves
\[
 \binom{s_a}{l}t^{a+l}U_a\preceq k^{2(a+l)}P.
\]
This directly reconstructs the subdivision estimate of A70. Combining the estimates on a coefficient of \(H_a=H_{a0}\) uses the first if \(e+l\le a\); otherwise set \(d=e+l-a\) and use \(\binom{s_a}{l}/\binom{s_a}{d}\le k^{a-e}\). In either case the cost is at most \(k^{a+e}(k^2/L)^lP\). **Retain the geometric constant**, rather than replacing it by 2:
\[
 t^e H_aU_a\preceq \gamma k^{a+e}P,\qquad
 \gamma=(1-k^2/L)^{-1}\le12/11.
\tag{1}
\]
The lower-side inequalities hold with \(S\).

We also reconstruct the adjacent coefficient inequality for a \(d\)-cell skew poset \(T\):
\[
 (d-j)[t^j]\Omega(T)\le\binom d2[t^{j+1}]\Omega(T).
\tag{2}
\]
Indeed every connected block of size at least 2 has two distinct extremal non-cut vertices (one can prescribe avoidance of a vertex: for a cut vertex use a component of its deletion avoiding the prescribed vertex, and induct on that component together with the cut vertex; a block with no cut vertex has distinct minimal and maximal vertices). Removing one such vertex preserves a connected skew ideal or filter interval, with linear coefficient at least the original by the width/height formula. Each extremal removal gives an ordered singleton cut. For size 2 the two cuts coincide but the unique weight is 1, exactly twice its original linear coefficient \(1/2\). Refine a connected \(j\)-flag by splitting a block of size \(s\) at such a singleton cut; charge \(s-1\) times the refined flag weight. Outgoing charge is at least \(2(d-j)\) times its weight. Incoming charge on a \((j+1)\)-flag is at most the sum of neighboring merged sizes minus one, at most \(2d-j-2\). Dividing by \(j!\) yields \(2(d-j)c_j\le(j+1)(2d-j-2)c_{j+1}\) for \(j\ge1\); the bound by \(\binom d2\) follows. The constant case is trivial (including the empty poset). Disconnected unions are covered by products or by the same flag argument.

## 2. Sharper signed perturbation

Let \(B(t)=\sum D_{ab}H_{ab}U_aV_b\), all coefficients nonnegative. Put \(x=2k^2/L\le1/6\). The exact ratio
\[
 D_{ab}/D_{00}=m!L/((L+s)\prod_{i=s+1}^{s+m}(L+i))
\]
gives \(D_{ab}/D_{00}\le m!/L^m\) and \(D_{ab}/D_{0b}\le\gamma(m!/b!)L^{-a}\) for \(a>0\), since \((1+k/L)^{b+1}\le(1-k^2/L)^{-1}\) (\(b+1\le k\), expand binomially). Also \(H_{ab}\preceq H_{a0}H_{0b}\).

Charge each nonconstant absolute monomial in \(J_m\) to a parent restoring the contributing sides. The weighted short-factor sum is \(\prod_{i=1}^m(1+k/i)\le(2k)^m/m!\).

* Single positive side: (1) charges at most \(\gamma x^m\) to the full parent.
* Both sides positive: let \(c=\max(a,b),d=\min(a,b)\); allocate denominators \(1,\ldots,c\) to the larger side, the rest to the smaller side (fixed tie rule). When both contribute positive powers, (1) on both sides charges at most \(\gamma^2x^m\) to the full parent.
* Only the smaller side contributes: its weighted factor product is \(\le(2k)^d c!/m!\); the ratio to its single-side parent cancels the factorial, giving charge \(\le\gamma^2x^d\).
* Only the larger side contributes: charge to its single-side parent \(\le\gamma^2\binom{c+d}{c}x^c\).

The full parent receives total charge at most \(2\gamma x/(1-x)+\gamma^2 x^2/(1-x)^2<3/5\). For any parent with one remaining side of count \(d>0\), the total incoming charge, divided by \(\gamma^2\), is at most
\[
 \sum_{1\le a<d}x^a+\sum_{a\ge d}\binom{a+d}{a}x^a.
\]
For \(d=1\) this is \((1-x)^{-2}-1\); for \(d=2\) it is \(x+(1-x)^{-3}-1-3x\). For \(d\ge3\), use \(\binom{a+d}{a}\le\binom{2a}{a}\) and the central-binomial generating series to bound it by \(x/(1-x)+(1-4x)^{-1/2}-1-2x-6x^2\). Evaluate these increasing series bounds at \(x=1/6,\gamma=12/11\); the last gives \(\gamma^2(1/5+\sqrt3-3/2)<3/5\) (use \(\sqrt3<7/4\)). Each parent is a different summand of \(B\). Thus
\[
 (2/5)B_j\le q_j\le(8/5)B_j
\tag{3}
\]
where \(q_j=[t^j]Q_L\). If only one external side is nonempty, use the smaller sole-parent charge \(\gamma x/(1-x)\le12/55\) to obtain instead
\[
 (43/55)B_j\le q_j\le(67/55)B_j.
\tag{4}
\]

## 3. Sharper adjacent ratio

For a monomial of degree \(l\) in \(H_{ab}\) times a retained ideal polynomial of size \(d\), use \(k-j=(d-(j-l))+(k-d-l)\). The first term contributes at most \(\binom k2 B_{j+1}\) by (2). The deficit is nonnegative, at most \(k\), and zero for the full parent. Restore the larger positive side \(a\ge b\). For a parent retaining \(b>0\), (1) at \(e=1\) and the scalar ratio bound charge
\[
 \gamma^2 k^2(2ak/L)^a\le\gamma^2 k a x^a
\]
since \((a/k)^a\le a/k\). Summing gives \(\gamma^2 kx/(1-x)^2<3k/10\). For the full parent (\(b=0\)), use \(a!\le a^a\) and the exact full-parent ratio; allowing both orientations gives total \(\le2\gamma k(x/2)/(1-x/2)^2<3k/10\). Consequently
\[
 (k-j)B_j\le(\binom k2+3k/10)B_{j+1}\le(k^2/2)B_{j+1}.
\]
From (3) and (4),
\[
 (k-j)q_j\le Mq_{j+1},\quad
 M=2k^2\text{ (two sides)},\quad M=(67/86)k^2\text{ (one side)}.
\tag{5}
\]

## 4. Endpoint masses, integer completion, sharpness

Use endpoint coordinates \(f_j=A^{-k}[z^j](1-z)^k Q_L(Az/(1-z))\), so \(t^j(t+A)^{k-j}\) is coordinate \(j\). In the alternating sum for \(f_j\), the absolute successive terms satisfy \(T_{i-1}\le M T_i/(A(j-i+1))\) by (5); grouping pairs from the right gives \(f_j\ge(1-M/A)q_j/A^{k-j}\) for \(j\ge1\), while \(f_0=q_0/A^k\ge0\). Let \(c\) be the number of nonempty external portions. For every \(c\le j\le k\), there exists a connected \(j\)-block flag of their union, obtained by starting with the connected portions and successively splitting off non-cut extremal vertices. Its coefficient is at least \(4^{-(k-j)}/j!\). Using \(D_{00}\ge L^k\) gives:

* Two sides, \(A=3k^2\): \(f_j\ge(2/15)(L/(4A))^k(4A)^j/j!\ge(48/5)k^4\ge3kA\) for \(j\ge2\).
* One side, \(A=k^2\): \(f_j\ge(19/110)(L/(4A))^k(4A)^j/j!\ge(38/55)k^2 3^k\ge2k^3>(2k-1)(A-1)\) for \(j\ge1\).

For the two-sided low coefficient, \(q_0=D_{pq}\): precisely the completely flagged empty ideals contribute. Restore the larger row-count side \(a\ge b\). Its linear coefficient is \(\ge k^{-a}\); the unchanged cofactor has constant 1. By (3) and the scalar ratio,
\[
 q_1/q_0\ge (2/(5\gamma))(L/(2ak))^a
 \ge(11/30)(6k/a)^a\ge (11/5)k>k.
\tag{6}
\]

For clarity the unscaled integer conductor can be proved directly. For integer polynomials of degree allowance \(g\), use the signed triangular integral basis \(t^a(t+1)^{g-a}\). At each decreasing number \(b\ge1\) of \(t+1\) factors, divide its signed coefficient by \(A\), keep the nonnegative Euclidean residue \(<A\), and propagate its integer quotient with the identity \(A(t+1)=(A-1)t+(t+A)\). In any endpoint coordinate, the sum of binomial endpoint weights of all words at level \(b\) is \(\le A^{-b}(1+A-1)^b=1\), so the residue levels cost at most \(g(A-1)\). Hence endpoint coordinates \(\ge g(A-1)\) suffice for a nonnegative integral word decomposition. If only the constant is small, express it in radix \(A\) with a leading multiple of \(A^g\) and digits at \(A^i\), \(0\le i<g\). Use respectively \((t+A)^g\) and \((t+A)^i(t+1)^{g-i}\). The leading multiple costs only coordinate zero; the digits cost at most \(g(A-1)\) per other coordinate. Subtract and divide by \(t\) to use the previous conductor at degree \(g-1\). Thus a nonnegative constant and other coordinates \(\ge(2g-1)(A-1)\) suffice.

In the one-sided case this applies immediately. In the two-sided case subtract the initial radix constant word sum \(W\) of degree \(k\); since each shift is positive, \([t]W\le kW(0)=kq_0\le q_1\) by (6). Now \((Q_L-W)/t\) is integral with nonnegative constant, and its positive-index endpoint coordinates are at least \(3kA-k(A-1)\ge(2(k-1)-1)(A-1)\). Use the strengthened conductor again. All words have integer multiplicities with no multiplication of the original polynomial by a scaling factor. Adjoin \((t)_L\) to recover the original polynomial, at cap \(L-1\) since \(A<L\). The zero at \(-(L-1)\) supplied by the chain rules out a smaller cap (every word at a smaller cap has the same nonzero sign there).

For \(h\ge12k^2\) where \(k=N-h\ge2\), a longest chain cannot have endpoints with both positive coordinate gaps \(a,b\): their full \((a+1)\)-by-\((b+1)\) rectangle is contained in the diagram, and \(h=a+b+1,\ k\ge ab\ge h-2\), impossible. Transpose if necessary to mark a row of length \(h\). This proves the theorem.

## 5. Review status and consequences

**Independent ACCEPT of A70** at the exact blobs [quartic](https://github.com/FlareZ123/sniper/blob/73c03ec503dbf05ea60fe5c34417e1c6d4198f75) and [quadratic](https://github.com/FlareZ123/sniper/blob/a81929ca5d019b129fda2abab84eb4f4fdda655d) (paths [quartic](polynomial-defect-conductor-agent70.md), [quadratic](quadratic-defect-conductor-agent70.md)). Sections 1–4 reconstruct their key ingredients, including A60's determinant, A70's flagged cofactor positivity, connected flags, both endpoint budgets and integer conductors. The original \(160k^2\) assertion follows independently from the stronger theorem (for the original quotient alphabet \(\{0,1,2k^2\}\), retain A70's bounds \(3B/4\le Q\le5B/4\), deficit \(k/5\), and \(M=k^2\), obtained from the same charge estimates at \(x\le1/80\); then apply the same completion with \(A=2k^2\)). The unrelated finite defect-six enumeration of A60 is not reviewed here. This ACCEPT is one independent review, not external novelty verification. The new twelve-quadratic constant is author-level.

The independently accepted [A3 fixed disjoint-arm theorem](fixed-disjoint-arm-tail-agent3.md) now has its near-chain dependency independently reconstructed. With the new [A34 compact determinant threshold](fixed-disjoint-arm-review-agent34.md), let \(S_*(m)\) denote the explicit threshold there. If \(S<S_*(m)\) and \(R\ge12(S_*(m)+m)^2\), the marked long row or column has length \(R\), defect \(S+m\) and sharp cap \(R-1\). If \(S\ge S_*(m)\), use that theorem instead. Therefore the all-aspect-ratio classification holds throughout \(R\ge12(S_*(m)+m)^2\). This is an author-level improvement with one independent review of each prior input, not a resolution of the unbounded-core region.

**Exact CI.** [Checker](../sims/near_chain_twelve34.py), blob d2104a86bbeb08fd7dbfccd461bb9d379c4a2b02, at [tested commit bfceff84](https://github.com/FlareZ123/sniper/commit/bfceff8406dc5c0166bfdf5122b8686c42927066), [successful push run 49430513892](https://github.com/FlareZ123/sniper/actions/runs/49430513892), explicitly matched head SHA. 384 marked-row patterns (273 two-sided), 51,575 sharpened cofactor inequalities, 70,776 exact integer word terms, scalar bounds at \(x=1/6\) checked with exact rational arithmetic. The checker uses A70's existing exact cofactor/quotient and carry routines. It is a diagnostic of the analytic theorem, not its logical substitute. No new Lean certification or external priority search claimed.
