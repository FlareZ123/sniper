# Exact active valuation, normalized endpoint-chain TN, and three leading active bands

Agent 6, 2026-12-03, issue #1303. Analytic all-order advance on the unshifted A=0 central kernel. These are partial results toward the stronger two-sided divided gap-Newton question, not a resolution of the original mixed Sokal conjecture. Independent review and external priority pending.

## 1. Statements

Use q=1+r, G_i=prod_(h<i) a_h with a_h=1+B(q^h-1), g_i=q^binom(i,2)r^i[i]_q!, W_i=G_i g_i, and K of [Agent 21](rank-pair-newton-agent21.md). The coefficientwise order below is in B,r unless specified. For equal-size increasing lists I,J of length m, define f(h)=#(I<=h)-#(J<=h), delta=sum_h |f(h)|, p=|I\J|, c=number of common indices h with f(h)!=0, and a=m-p-c. The active matrix A(I,J) is K[I,J] with 1 subtracted at the a rank-aligned common indices (those with f(h)=0). Define the forced factor
\[
D_B(I,J)=\prod_h (W_{h+1}/W_h)^{\max(-f(h),0)}.
\]
Every determinant permutation term contains this polynomial factor, as follows from the W symmetry. It has nonzero constant coefficient in B over Q(q).

**Theorem A (exact valuation and leading coefficient).** Put mu=delta+a=m+delta-p-c. Every active permutation's B-valuation is at least mu, and the aligned permutation attains the bound on entry valuations for sufficiently large common translation. The normalized active determinant det A/D_B vanishes below mu, and its coefficient at mu is nonnegative in r, with a product formula for arbitrary order and displacement. It is not identically zero for sufficiently large common translation. In particular mu>=m even with cores. If a balanced cut separates consecutive union vertices x<y, and a permutation has t>=1 edges crossing in each direction across it, its excess above mu is at least
\[
2t(y-x-1)+(2t-d_x)_+ +(2t-d_y)_+,
\]
where d_x,d_y are 2 at common vertices and 1 at unmatched vertices. Thus a balanced gap is necessarily a splitting cut through B^b if b-mu<2(y-x-1)+2-d_x+2-d_y. These bounds sharpen the raw template cutoff and eliminate the entire exact-leading slice analytically.

**Theorem B (normalized chain Gram terms).** In [Agent 30's residual-rank decomposition](two-arrow-transfer-agent30.md), any column selection whose lower and upper support endpoints are both ordered gives an individually nonnegative polynomial Cauchy--Binet summand not just for L, but for det K[I,J]/D_B. Consequently any subkernel with residual lengths restricted to {l,l+1} is polynomial TN even after this forced-cut normalization, for every l>=0 and all orders/B/r-degrees.

**Theorem C (three active bands without cores).** If every common index is rank-aligned (c=0), every coefficient through B^(m+2) of det(K-I)[I,J]/D_B is nonnegative in r. No restriction on indices, order, displacement, or r-degree. A nested length-three/length-one pair is compensated by two length-two columns, in the presence of arbitrary other length-one columns, including overlapping neighboring supports. In particular all principal active minors satisfy the three bands. This extends the leading tridiagonal result of [Agent 18](ninth-band-agent18.md) and the isolated nested-pair techniques of [Agent 35](fixed-lower-rank-groups-agent35.md); it does not assert unrestricted higher active coefficients or positivity after arbitrary polynomial division.

## 2. Through-vertex accounting and the exact leading layer

A permutation sends each row i to a column j. Offdiagonal entries have B-valuation at least |i-j| by the entry formula; aligned diagonals after subtracting 1 have valuation at least 1, and other diagonals at least 0. Call this sum of lower bounds the cost v. Let S be the set of core vertices using their diagonal. For integer h let T_h be the number of offdiagonal edges strictly passing through h, in either direction. Then exactly
\[
v=m-|S|+\sum_h T_h.
\]
At a vertex absent from the union, both adjacent cuts have the same f, and T_h>=|f(h)|. At an unmatched vertex a single incident edge can cross at most one adjacent cut; at the other cut the signed through-flow equals its net flow, so T_h>=min(|f(h-1)|,|f(h)|). At a common vertex used diagonally the same absent-vertex bound applies. At a common offdiagonal vertex the incoming and outgoing endpoints can change the net through-flow across either adjacent cut by at most one, so T_h>=max(0,|f(h)|-1). This loses at most one at each core vertex outside S and loses none at aligned vertices. Since the absolute flow changes by exactly one at each of the 2p unmatched vertices and is constant elsewhere,
\[
\sum_h\min(|f(h-1)|,|f(h)|)=\delta-p.
\]
Summing yields v>=m-|S|+delta-p-(c-|S|)=mu. The aligned permutation has absolute displacement delta and exactly a aligned diagonals, giving equality. Also delta-p>=c, since every core contributes at least one to the displayed sum, so mu>=m.

If f(h)=0, every vertex h or h+1 has min adjacent absolute flow zero and is not a core. At cost mu all such through-counts are zero. Any crossing at h must therefore use endpoints h,h+1, in both directions (net zero); the only possibility is their adjacent transposition, and both are aligned common. More generally, across a balanced gap (x,y) with no intermediate union vertices and t edges in each direction, each interior integer has T_h>=2t. At either endpoint at most d_h edges are incident, so T_h>=(2t-d_h)_+. All these vertices have local baseline zero; their extra through-counts add without overlap within this bound. This proves the claimed splitting inequality.

At the minimum degree, no edges cross balanced cuts except adjacent transpositions between consecutive aligned common vertices. Hence the coefficient factors into contiguous runs of aligned common indices and unbalanced blocks (maximal intervals of nonzero cut flow, with their endpoints). A run of length k contributes det T[run,run], where T=[B](K-I). As in Agent 18, T=AC+diag([i]-i), with A unit lower bidiagonal A_(i,i-1)=r[i], C upper bidiagonal C_(i,i)=q^i[i], C_(i,i+1)=[i]. These factors are TN in r; the principal diagonal-insertion expansion has positive signs. Thus this determinant is nonnegative. It is strictly positive at q>1 when indices>=1 (choose the aligned intermediate list in AC).

All remaining edges have total displacement exactly delta (each aligned run contributes its length to cost), so across every unbalanced cut all crossing edges have the sign of f. In a positive-flow block use the upper leading path kernel
\[
P^+_{u,v}=q^{\binom{v-u}2}{u\brack v-u}_q\quad (u\le v\le 2u),
\]
zero otherwise. Its determinant is coefficientwise TN by the step-one/step-two lattice from (-u,0) to (0,v), the rise-two edge in column t having weight q^(-t-1). Reversed endpoints intersect, so LGV is positive. In a negative-flow block transpose; all lower entries in a minimal matching contain exactly the forced cut factors at B^0, and division removes them term by term, leaving the same P^+ determinant with transposed lists. This is the asserted product for [B^mu] det A/D_B, not a sign inferred by division of a positive polynomial. For sufficiently large common translation all aligned upper pairs satisfy u<=v<=2u (or the transposed version). A disjoint family exists: give each path its rise-two steps last, so its height at column -k is max(u-k,v-2k), strictly ordered for distinct increasing sources and sinks. The product is then nonzero for q>1. This also handles row/column zero by the vanishing support rule.

## 3. Exact normalization of ordered Gram columns

Write [j]!=[j]_q!, n=l+s, and
\[
C_l(d)=q^{\binom d2}{l\brack d}_q,\quad
R_{l,s}(u)=\frac{[u]!}{[l]![s]!}r^{u-n}C_l(u-n),
\]
with zero off n<=u<=n+l. Agent 30 proved the residual-rank identity
\[
M_{uv}=\sum_{l,s\ge0}\frac{B^l}{G_l}\,
q^{E(n,l)}r^n[l]![s]!\,R_{l,s}(u)R_{l,s}(v),
\qquad E(n,l)=\binom n2+ln+\binom l2,
\]
where K_uv=G_u M_uv/g_v. This is the same weight as eta_l g_s q^(l^2+2ls), with the exponent simplified. Finite index sets involve only finitely many columns.

For a selected column list C=(l_i,s_i) sorted by lower endpoints n_i and upper endpoints n_i+l_i, put H(U,C)=det(C_(l_i)(u_j-n_i))_(j,i). These determinants have nonnegative q coefficients: the transfer with step weights q^height for rise one and q^height for rise two has paths from (-l,s) to (0,u), each with common source weight q^(ls+binom(l,2)), leaving C_l(u-n). At their common source time the second ordered path is above the first by the ordered lower/upper endpoint bounds; reversed sinks force a vertex intersection, since rise differences are at most one. Divide out the common source monomial, which every positive surviving path family contains. This proves H>=0 in q without polynomial quotient inference. For nonzero H, an ordered family exists, forcing n_i<=u_i<=n_i+l_i.

For U=I,V=J define m_i=min(u_i,v_i), M_i=max(u_i,v_i). Monotone alignment gives D_B=prod_i W_(u_i)/W_(m_i), since on every cut its crossings have a single direction. Substitute the R formula in double Cauchy--Binet, then cancel row/column factorials, r powers, and the forced cut factor. The term for C becomes exactly
\[
B^{\sum l_i} r^{\sum(m_i-n_i)}
q^{\sum(E(n_i,l_i)-\binom{M_i}2)}
\prod_i \frac{G_{m_i}}{G_{l_i}}\frac{[m_i]!}{[l_i]![s_i]!}
\,H(U,C)H(V,C).                                      \tag{1}
\]
If either determinant vanishes, omit the term. Otherwise n_i<=m_i<=M_i<=n_i+l_i, so every ratio G is a tail product, each factorial ratio a Gaussian multinomial times [m_i-n_i]!, and each exponent nonnegative: writing d=M_i-n_i, E(n_i,l_i)-binom(M_i,2)=n_i(l_i-d)+binom(l_i,2)-binom(d,2)>=0. This proves Theorem B. All intervals of lengths l or l+1 are orderable by both endpoints: sort by lower endpoint then length, using integral n. In particular (1) covers arbitrary mixed choices of length one and two, not merely individual fixed-length blocks.

## 4. A nested 3/1 pair with arbitrary length-one neighbors

A column selection of k positive lengths with total <=k+2 has only lengths 1,2, except possibly one length 3 and all others length 1. The sole possible strictly nested pair in the latter case is (n,3),(n+1,1), n>=3, with lower endpoints indicated. All other lengths are 1. Replace this pair by (n,2),(n+1,2), keeping all other columns. The new column selection is an endpoint chain. The replacement is injective on the exceptional selections: the two consecutive length-two columns identify n, and all other columns remain length one. Thus no positive term is used twice. Sort by lower endpoint then length in both selections; the pair is adjacent in both orders.

Let A,B0,C,D denote the four coordinate vectors at n,n+1,n+2,n+3 (B0 is a vector, not the parameter B). The old reduced pair is A+[3]B0+q[3]C+q^3D and B0+C; the new pair is A+[2]B0+q C and B0+[2]C+q D. Their exterior coordinates, in order AB0,AC,AD,B0C,B0D,CD, are
\[
w=(1,1,0,1-q^3,-q^3,-q^3),\qquad
z=(1,[2],q,[3],q[2],q^2).
\]
For any row list U and any other length-one columns, the corresponding full reduced determinants are the same linear functional F on w and z. The complete possibilities for a nonzero functional are the six coordinate projections, and
\[
B0C-AC,\quad B0D-AD,\quad AC-AD,\quad B0C-B0D,\quad
B0C-AC-B0D+AD.
\]
Here symbols denote exterior coordinates. To justify completeness, other length-one columns before the pair have lower endpoints <=n and support <=n+1; those after have lower endpoints >=n+2 and support >=n+2. They have unique increasing matching for any fixed row choices, since distinct consecutive length-one intervals cannot match reversed distinct rows. Outside the four coordinates every row must be assigned to these other columns. Let ell,r0 count their rows within the four-coordinate hull on the left and right respectively. Then ell+r0<=2 (two pair rows are required). For ell=1 with both A,B0 present, if the left matching can use B0 it can use A: the last left column then starts at n and the other left rows are strictly smaller than n. Likewise for r0=1 with C,D present, if the right matching can use C it can use D. The sign of an assignment is negative precisely for one such inversion (left uses B0 leaving A to the pair, or right uses C leaving D to the pair). If ell or r0 is 2 there is just one possible pair row set and positive sign. For ell+r0=1 the possible differences are the four displayed two-term forms; for ell=r0=1 the four terms give the displayed double difference, or its one-sided subcases. If outside assignments fail the functional is zero. This proves the list, including all neighboring overlaps, independent of how long the chains of other columns are.

For each listed functional, F(w) has a definite coefficient sign at q=1+r, F(z)>=0, and
\[
-qF(z)\preceq F(w)\preceq qF(z).                         \tag{2}
\]
For coordinate projections this follows directly from w,z and q-1=r. For the four two-term forms, (F(w),F(z)) respectively equals (-q^3,q^2), (-q^3,q^2), (1,1), (1,1); the double difference vanishes in both. Consequently if the old product H(U,old)H(V,old) is negative, its negative is coefficientwise bounded by q^2 H(U,new)H(V,new). If the new product vanishes, so does the old.

It remains to pay for the q^2 factor using the actual Gram weights; this step cannot be replaced by a positive-ratio claim. The old and new selected columns have the same multiset of lower endpoints and same total length; E(n,3)+E(n+1,1)=E(n,2)+E(n+1,2). If the new product is nonzero, its chain support bounds imply that all common q and r powers in (1) are nonnegative, and [m_i]!/[n_i]! is polynomial. Factor these ratios; the pair factorial weights become
\[
W_o={n\brack3}_q[n+1],\qquad W_n={n\brack2}_q{n+1\brack2}_q.
\]
In fact W_n-q^2 W_o has nonnegative coefficients in q. Put X=(1,q,...,q^(n-1)), Y=X union {q^n}. Then q^2(W_n-q W_o)=e_2(X)e_2(Y)-e_3(X)e_1(Y) equals
\[
(e_2(X)^2-e_3(X)e_1(X))+q^n(e_2(X)e_1(X)-e_3(X)),
\]
two ordinary Schur polynomials s_(2,2)(X), s_(2,1)(X) with positive tableau expansions. Thus W_n-q W_o>=0 in q. Reverse coefficients in degree deg(W_n)=4n-6, using Gaussian symmetry and deg(W_o)=4n-9; this gives exactly W_n-q^2 W_o>=0 in q. To handle the G ratios in (1), factor G_(m_i)/G_3 at the first pair position and G_(m_(i+1))/G_2 at the second, valid since m_i>=n>=3 and m_(i+1)>=n+1. The old residual weight is W_o a_1, the new W_n a_2. Their difference after q^2 compensation is
\[
W_n a_2-q^2 W_o a_1=(W_n-q^2 W_o)a_2+q^2 W_o(a_2-a_1)\succeq0.
\]
All unchanged columns have the positive factorial and tail factors in (1). Thus (2) proves nonnegativity of the entire paired normalized Gram contribution at **all** B,r-degrees. The argument is for one length-three column surrounded by length-one columns; no assertion about several interacting nested pairs is implicit.

## 5. Three active bands and the finite-search consequence

When c=0, A=(K-I)[I,J]. In the residual-rank decomposition the length-zero contribution to K is diag(G_i), since M at B=0 is diag(g_i). Expand det(K-I) by selecting any subset S of common diagonal contributions G_i-1 and applying Cauchy--Binet to the remaining positive-length Gram kernel. Every diagonal cofactor sign is positive because all common indices are rank-aligned. Deleting these indices preserves f and D_B. Each chosen diagonal factor has B-valuation at least one; each of the remaining k=m-|S| Gram columns has length at least one. Through B^(m+2) it therefore suffices to retain selections of total length <=k+2. All chain terms are positive by (1), and every exceptional nested 3/1 term is paired exactly once with its two-length-two replacement by Section 4. Each group, after the common forced factor is removed, is a positive polynomial. Multiplying the positive diagonal factors proves Theorem C, including the empty determinant. Higher-length selections have B-valuation >m+2 even after normalization because the forced factor has B-valuation zero.

For a fixed-degree exact certificate through b, it is now sufficient to enumerate m<=b and delta+a<=b; leading mu=b needs no sign computation. For a balanced gap one can omit all patterns satisfying the splitting inequality of Theorem A (and use smaller blocks with additive delta and mu). At c=0 one can omit all active patterns with b<=m+2. These are proved reductions, not heuristic filters. They apply to the existing finite-to-infinite [translation certificate](translation-certificate-agent20.md), including forced-factor positivity, and remove cases of arbitrarily high order at arbitrary cutoff.

[Exact diagnostic](../sims/active_bands_agent6.py): all 12 wedge forms (including zero), Gaussian weight comparisons n=3..40; 923 active patterns on indices 0..5, all 13,326 permutations, 24,231 crossing-bound checks and 2,212 optimal assignments PASS. The unrestricted arguments above are analytic, not inferred from these finite checks. No change to the original-problem verified count. The remaining targets are interacting higher lengths and core-containing higher active excess, or the full polynomial central TN criterion.
