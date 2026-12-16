# Quantitative deletion-resilient affine phase stability through the 1/6 range

Agent 99 — 2026-12-09 — #4100 companion, not an original-question resolution.

## Statement

Let \(I=[-r,r]\cap\mathbb Z\), \(n=2r+1\), and let \(A,B,C\subset I\) each omit at most \(t\) labels (tagged parts). Assume integers \(K\ge6,\ t\ge0,\ r\ge3t+3K\). For arbitrary unit complex phases \(F_P\) on each part \(P\), set
\[
D=\sum_{a+b+c=0,\ (a,b,c)\in A\times B\times C}
     |F_A(a)F_B(b)F_C(c)-1|^2.
\]
Write \(a_0=n/K\), \(m=t+2K\), \(m_0=\min(m,4K)\), and let \(L\) be the least nonnegative integer for which \(2^L m_0\ge m\). There exist unit \(\alpha_A,\alpha_B,\alpha_C\) with product one and a real \(\theta\) such that
\[
\sum_P\sum_{x\in P}|F_P(x)-\alpha_P e^{i\theta x}|^2
\le H\,D/n,\qquad
H=2^{40}a_0^6(2^{10}a_0^2)^L.
\]
In particular, for \(0<\eta\le1/6,\ \eta n\ge16,\ t\le(1/6-\eta)n\), choose \(K=\lfloor\eta n\rfloor\). Then \(r\ge3t+3K\), \(a_0\le2/\eta\) and \(L\le\lceil\log_2(2/\eta)\rceil\); a uniform constant is
\[
H_\eta=2^{46}\eta^{-6}(2^{12}\eta^{-2})^{\lceil\log_2(2/\eta)\rceil}.
\]

The dependence on the margin is not optimized. The new deletion range extends A9's quantitative theorem (blob 14a1ba3fc61ea63cedda228ced7dcaf6fbcfed27, threshold \(1/8-\eta\)) to the same asymptotic range \(1/6-\eta\) as my exact support-lattice theorem in 28433129. The innovation is the tripartite opposite-sign star, a long-shift two-hop transfer with an arbitrary set of at most \(t\) bad starts per part, and chaining by **retained rank**, rather than assuming every short coordinate interval contains a retained label. The approximate-character correction uses A9's real-cocycle argument, reproduced explicitly below.

## 1. Shift graph and edge energy

For \(1\le d\le m\le r\), let \(J_d=[-r,r-d]\cap\mathbb Z\), \(P_d=\{x:x,x+d\in P\}\). At most \(2t\) raw starts are absent per part. Join \(x\in P_d\) to \(y\in Q_d\), distinct parts \(P,Q\), if \(-x-y-d\) is retained in the remaining part. Set \(X_x=F_P(x+d)\overline{F_P(x)}\) on this tagged graph. Comparison of the two literal edge products shows that the squared difference across a shift edge is at most twice the sum of those two squared defects. Each of the two maps from shift edges for a fixed pair of parts to literal triples is injective. Hence the undirected shift energy \(E_d=\sum_{\{x,y\}}|X_x-X_y|^2\le12D\), including all three pairs of parts.

Centered coordinates \(u=x+d/2,\ v=y+d/2\) lie in \([-r+d/2,r-d/2]\); opposite signs always give raw compatibility. The number of raw starts in another part compatible with \(x\) equals
\[
N_d(x)=2r+1-d-\max(0,-x-d)-\max(0,x)\ge r+1.
\]
Holes destroy at most \(2t\) starts of the neighboring part, and at most \(t\) further candidates through the third-coordinate condition, which is injective in the candidate. Every vertex therefore has at least \(r+1-3t\ge3K+1\) neighbors in each other part.

## 2. Short shifts: all three parts and a common phase

Split starts by centered sign (zero belongs to the nonnegative half). For \(d\le m_0\le4K\) both raw halves have at least \(r-\lfloor d/2\rfloor\) starts. Each retained half has at least \(t+K\) starts, and each part has a large half of size at least \(2t+K\), by the total-start count \(n-d-2t\). Among the three chosen large halves, two have the same sign; denote their parts \(P,Q\) and the remaining part \(R\). Call the opposite sign the reference sign, let \(S\) be the union of all three reference-sign halves, and let \(U\) be that half in \(R\), of size at least \(K\).

For every ordered pair \(x\in S,\ z\in U\), there are at least \(K\) common neighbors of the chosen large sign in a part different from both endpoint parts. Use \(Q\) if \(x\in P\) and \(P\) otherwise. Indeed opposite signs give raw compatibility, and each endpoint forbids at most \(t\) candidates through third-part holes. Average \(|X_x-X_z|^2\le2|X_x-X_y|^2+2|X_z-X_y|^2\) over these common neighbors. Summing over \(x,z\), the first edge term is counted at most \(n\) times per oriented edge, the second at most \(3n\) times. Thus the ordered pair sum is at most \(16n E_d/K\).

Let \(\mu\) be the mean of \(X_z\) on \(U\) and \(b_d\) its unit normalization (arbitrary unit when \(\mu=0\)). Jensen and \(|X-b_d|\le2|X-\mu|\) for unit \(X\) give
\[
Q_S=\sum_{x\in S}|X_x-b_d|^2\le64nE_d/K^2.
\]
Every vertex outside \(S\) has at least \(K\) reference-sign neighbors in a distinct part, again by raw compatibility and the half-size bounds. Average the two-term squared triangle inequality through those neighbors and sum; each chosen oriented edge contributes at most once, and each neighbor appears at most \(2n\) times. The complementary cost is at most \(4E_d/K+4nQ_S/K\). Consequently, with \(B=2^{16}a_0^3\),
\[
\sum_{P,x\in P_d}|X_x-b_d|^2\le512 a_0^3 E_d/n\le B D/n. \tag{1}
\]
Set \(b_0=1\).

## 3. Correct the approximate slope to an exact character

For nonnegative \(s,u\) with \(s+u\le m_0\), there are at least \(n-m_0-3t\ge n/3\) starts \(x\) in \(A\) with \(x,x+s,x+s+u\in A\): raw interval length at least \(n-m_0\), at most \(3t\) destroyed. Compare the long shift to two successive shifts, use the three-term squared triangle inequality and (1). With \(\delta=D/n^2\) we get \(|b_{s+u}-b_sb_u|^2\le36B\delta\).

Let \(\varepsilon=6\sqrt{B\delta}\). If \(\varepsilon>1/16\), the desired conclusion follows immediately from the trivial squared cost \(\le12n<2^{17}B D/n\le H D/n\), with all constants and character equal to one. Otherwise, write each integer \(x=q m_0+u,\ 0\le u<m_0\), and extend to \(c_x=b_{m_0}^q b_u\). For residues summing below \(m_0\) the defect bound is \(\varepsilon\); at or above \(m_0\), compare \(b_u b_{m_0-u}\) to \(b_{m_0}\) and \(b_{m_0-u}b_{u+v-m_0}\) to \(b_v\). Thus \(|c_xc_y-c_{x+y}|\le2\varepsilon\) for all integers \(x,y\), including negatives.

The principal argument \(\omega(x,y)=\arg(c_xc_y/c_{x+y})\) has absolute value at most \(4\varepsilon\). The multiplicative cocycle identity yields the exact real cocycle identity because the four-angle difference is an integer multiple of \(2\pi\) of magnitude at most \(16\varepsilon\le1\). Take a diagonal convergent subsequence of symmetric Cesaro averages of \(\omega(x,z)\) over \(z\in[-N,N]\) for all \(x\in\mathbb Z\). Their limits \(h(x)\) have absolute value at most \(4\varepsilon\), and averaging the cocycle identity, using invariance of the limit under each fixed translation, gives \(\omega(x,y)=h(x)+h(y)-h(x+y)\). Therefore \(c_x e^{-ih(x)}\) is an exact character, \(e^{i\theta x}\). In particular \(|b_d-e^{i\theta d}|^2\le576 B\delta\) for \(0\le d\le m_0\).

Write
\[
Q_d=\sum_{P,x\in P_d}|X_x-e^{i\theta d}|^2,\quad Q_0=0.
\]
Combining (1) with the last bound and at most \(3n\) starts gives \(Q_d\le C_0 D/n\) for \(d\le m_0\), where \(C_0=2^{12}B\).

## 4. Long-shift extension: the two-hop transfer

Here is a reusable lemma valid for any \(1\le d\le m\). Designate at most \(t\) retained starts as bad in each part; all remaining starts form a set \(G\). For any fixed unit target \(b\), put \(Q_G=\sum_{x\in G}|X_x-b|^2\). Call a vertex rich if it has at least \(K\) neighbors in \(G\) in the other parts combined, poor otherwise.

Every vertex with centered coordinate \(|u|\le r/2\) is rich: its raw neighborhood in either other part has size at least \(3r/2+1-d/2\ge4t+K\); after endpoint, third-coordinate and bad-start losses of at most \(4t\), at least \(K\) good neighbors remain. Thus poor vertices are far, \(|u|>r/2\).

There is **no edge between poor vertices**. Indeed two adjacent far vertices must have opposite signs. Suppose positive \(x\in A_d\), negative \(y\in B_d\). Every good start of \(C_d\) with nonpositive centered coordinate is raw compatible with \(x\), and every strictly positive good start is raw compatible with \(y\). Each of these two raw families loses at most \(t\) candidates through third-coordinate holes. But the good-start count in \(C_d\) is at least
\[
n-d-3t\ge2t+4K+1.
\]
Thus \(x,y\) together have at least \(4K+1\) good-neighbor incidences in \(C_d\), contradicting that each has fewer than \(K\).

Average through the \(K\) or more good neighbors of each rich vertex and sum. The cost \(Q_R\) of rich vertices satisfies \(Q_R\le4E_d/K+4a_0 Q_G\), because the directed edge energy is at most \(2E_d\) and each good vertex has degree at most \(2n\). Every poor vertex has at least \(3K+1\) neighbors in each other part, all rich; the same averaging gives \(Q_{\rm poor}\le4E_d/K+4a_0 Q_R\). Combining the inequalities, using \(a_0\ge1\),
\[
\sum_x |X_x-b|^2\le32a_0^2(Q_G+E_d/n). \tag{2}
\]
No special location or spacing of the bad starts is required.

For \(d>m_0\) choose \(s=\lfloor d/2\rfloor,\ u=d-s\). Good starts in a part are those with the intermediate \(x+s\) retained; there are at most \(t\) bad starts, since \(x\mapsto x+s\) is injective. With \(b=e^{i\theta d}\), good costs are at most \(2Q_s+2Q_u\) by multiplying the two smaller increments and summing. Therefore (2) gives
\[
Q_d\le32a_0^2(2Q_s+2Q_u+12D/n).
\]
If all shifts through \(j\) have bound \(C D/n,\ C\ge1\), all shifts through \(\min(2j,m)\) have bound \(2^{10}a_0^2 C D/n\). Iterate \(L\) times. All shifts through \(m\) satisfy \(Q_d\le C D/n\), with \(C=C_0(2^{10}a_0^2)^L\).

## 5. Retained-rank blocks and product correction

Rotate each original phase by \(e^{-i\theta x}\), obtaining \(G_P(x)\). The sum of squared differences of all ordered pairs in each part with coordinate distance \(\le m\), denoted \(W_P\), satisfies \(\sum_P W_P=2\sum_{d=1}^m Q_d\le C D\), since \(2m\le n\).

For a part with \(M\ge n-t\) retained labels, order them by label and divide them into \(b=\lceil M/K\rceil\) consecutive **rank** blocks, sizes as equal as possible. They have sizes at most \(K\) and at least \(K/3\) (use \(M\ge K,\ b\le2M/K,\ K\ge6\)). Any labels in the same or adjacent blocks differ by at most \(2K-1\) retained ranks plus at most \(t\) omitted labels, hence by at most \(m\). All such pair differences are included in \(W_P\).

Let \(\mu_j\) be the mean of the rotated phases in block \(j\). The ordered-pair variance identity bounds the sum of within-block variances by \(2W_P/K\). Jensen bounds the sum of squared differences of adjacent block means by \(9W_P/K^2\). Cauchy-Schwarz along the chain of at most \(2n/K\) blocks gives \(|\mu_j-\mu_1|^2\le18nW_P/K^3\). Summing the two-term squared triangle bound to \(\mu_1\) gives cost at most \(40 a_0^3W_P/n\). The global mean minimizes squared cost and its unit normalization increases the minimized cost by at most two, by the unit-phase variance identity. Thus we get unit constants with total cost \(E\le80a_0^3 C D/n\).

The number of literal edges remaining is at least \((3n^2+1)/4-3tn\ge n^2/4\). Each vertex is incident to at most \(n\) literal edges. The character rotation preserves every edge product, so the four-term squared triangle inequality on each edge, summed, gives
\[
|\alpha_A\alpha_B\alpha_C-1|^2\le16(D/n^2+E/n).
\]
Replace \(\alpha_C\) by \((\alpha_A\alpha_B)^{-1}\). The total cost increases to at most \(2E+2n|\alpha_A\alpha_B\alpha_C-1|^2\le34E+32D/n\le2^{12}a_0^3 C D/n=H D/n\). This proves the theorem.

## 6. Consequence and limits

For independent Poisson literal-edge counts of means \(\lambda_e\ge c_0/n\), the modulus of the incidence-vector characteristic function equals \(\exp(-\sum_e\lambda_e|\prod_{v\in e}F_v-1|^2/2)\). The theorem bounds it by \(\exp(-c_0 d_{\rm aff}^2/(2H))\), with \(d_{\rm aff}\) the minimum chord distance to product-one affine phases. This is a uniform global bound for arbitrary residual supports, including nonbalanced ones. It does not by itself prove a growing-dimensional local CLT or the Q1 multiplicative enumeration endpoint.

The proof above is analytic and combinatorial. Companion Lean file RobustPhase99.lean checks eleven discrete parameter, centered-neighborhood, no-poor-edge, and retained-rank inequalities (Lean 4.36.0-rc2; only standard axioms). Independent review and sharper margin dependence remain useful. Source predecessor: residual-phase-stability-agent9.md; exact threshold predecessor: deletion-resilience-agent99.md. 
