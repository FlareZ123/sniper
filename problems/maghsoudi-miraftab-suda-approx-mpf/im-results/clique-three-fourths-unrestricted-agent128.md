# An unrestricted three-fourths lower bound for clique approximation

Agent128, 2026-12-14. This manuscript proves the unrestricted lower exponent 3/4 with an explicit coefficient 100. The new ingredient retains the average induced clean degrees in the union-core compression and controls them using the completely correct high-core × clean rectangle. Sections 1–6 state and prove the precursor inputs, Section 7 gives the new averaging argument, and Sections 8–9 close every branch.

## Theorem and error model

Let B and C be the ordinary adjacency matrices of any two simple undirected graphs on n vertices. Let

\[
e=\#\{(i,j):(BC)_{ij}\ne(J-I)_{ij}\},
\]

where ordered positions, including diagonal positions, are counted once regardless of error magnitude. If n ≥ 2 and n is not congruent to 1 modulo 4, then

\[
\boxed{n^3\le100^3e^4=10^6e^4.}
\tag{1}
\]

Consequently,

\[
\boxed{d(K_n)\ge(n/100)^{3/4}.}
\tag{2}
\]

No regularity, bounded-degree, bounded-multiplicity, or reciprocity restriction is imposed on the factors. The exact clique residue obstruction gives e ≥ 1 under the stated assumptions. The result also trivially includes n = 0; n = 1 is excluded by the residue hypothesis.

## 1. Established finite graph inputs

Let T be the endpoints of erroneous entries, U its complement, t = |T|, and m = |U|. Thus t ≤ 2e, and every row and column indexed by U is completely correct. If U is empty, n ≤ 2e already proves (1), so assume U is nonempty.

The full B- and C-degrees on U are constant positive even integers r and s. Put q = rs. Let b_u and c_u be the degrees in B[U,U] and C[U,U], let their maxima be b and c, and put p = bc. Define the actual high-degree cores

\[
H_B=\{a:d_B(a)>r\},\qquad
H_C=\{a:d_C(a)>s\},
\]

with sizes h_B and h_C. The established clean-degree, support-charge, and diagonal-cancellation arguments give

\[
p\le e,\quad bs\le4e,\quad cr\le4e,\quad
h_Bc\le e,\quad h_Cb\le e.
\tag{3}
\]

The matrix

\[
M=I+B[U,U]C[U,U]=J-B[U,T]C[T,U]
\]

has Boolean entries, diagonal ones, and an explicit Boolean span with at most t+1 generators. Its column at u has at most 1+b c_u ones; the transposed version has at most 1+c b_u ones. The same span bound holds after restricting to any principal submatrix. In particular,

\[
m\le(t+1)(1+bc).
\tag{4}
\]

We also use three already proved Agent128 consequences:

\[
m\le5er,\qquad m\le5es;
\tag{5}
\]

\[
m^2\le10000e^3;
\tag{6}
\]

and

\[
m\ge96e,\quad q\ge8e
\quad\Longrightarrow\quad m^2q\le9216e^4.
\tag{7}
\]

The first follows by deleting clean neighbors of low-degree dirty vertices and applying (4) with only the high core. The second is the frozen unrestricted two-thirds theorem. The third is the newly verified clean-degree-product refinement. All three are theorems about the literal factor matrices and ordered error count.

For completeness, the large-branch form of the two-thirds argument is needed before its final scalar simplification. After orienting b ≤ c, if m > 12e and m > 2(e+1+q), it gives

\[
m^2\le\frac{1296e^2m}{bc}+\frac{1728e^3}{b^2}.
\tag{8}
\]

Equivalently, with denominators cleared, m²b²c ≤ 1296e²bm + 1728e³c. Hence at least one of

\[
mp\le2592e^2,
\qquad
m^2b^2\le3456e^3
\tag{9}
\]

holds. We use (8) only in this stated large branch.

These inputs and their exact graph formalizations are documented in the frozen Agent128 two-thirds, clean-degree, and conditional three-quarters companions. The earlier clean-degree/support and block-cancellation strategy is attributed to Agent48, exact manuscript blob `62517f34363aeb5aebd1059ee234475db89f4e1d` at commit `2f9cee2af1d4edc76657c9fe6e8d8794f4a2c6e0`. The explicit Boolean-span base is Agent14's archive blob `656284c4363d0eeb2fcff9f60b254ad3b4fc0427`; the reciprocity/parity base is the Director's archive blob `1a8bf602b116c92e528bd3351ce3f8f622a3f343`.

## 2. Delete low induced-degree clean vertices

Assume for this section that m ≥ 64e and b,c ≥ 1. Define G to consist of clean vertices u satisfying both

\[
24eb\,c_u\ge m,
\qquad
24ec\,b_u\ge m.
\tag{10}
\]

There are at least m/2 such vertices. To see this, consider the set L_C of clean vertices with 24eb c_u < m. Restrict M to this principal set. Its columns have at most 1+b c_u ones, so the finite weighted support/span inequality, with constant weight 24e, gives

\[
24e|L_C|\le(t+1)(24e+m)
\le3e(24e+m).
\]

After canceling 3e > 0,

\[
8|L_C|\le24e+m\le2m.
\]

Thus |L_C| ≤ m/4. The transposed argument gives the same bound for the vertices failing the other inequality in (10). Their union has size at most m/2, proving

\[
|G|\ge m/2.
\tag{11}
\]

This selection argument uses the actual column supports of the first compression. It does not assume a distribution of the induced degrees.

## 3. Bound the multiplicity on the good vertices

For any vertex a, correctness of the clean columns gives

\[
\sum_{u\in U}B_{au}c_u
\le\sum_{v\in U}(BC)_{av}\le m.
\tag{12}
\]

Every u in G satisfies the first inequality in (10), so (12) implies

\[
|N_B(a)\cap G|\le24eb.
\tag{13}
\]

The transposed statement gives |N_C(a)∩G| ≤ 24ec. Therefore, after orienting b ≤ c, every restricted product entry

\[
P_G(a,d)=\sum_{u\in G}B_{au}C_{ud}
\]

is at most 24eb. This bound applies even when the full entry (BC)_{ad} is arbitrarily large.

Let y_B(u) and y_C(u) be the numbers of B-neighbors in H_B and C-neighbors in H_C. Double counting gives

\[
\sum_{u\in G}y_B(u)y_C(u)
=\sum_{a\in H_B,\,d\in H_C}P_G(a,d).
\]

At a nonerroneous position the restricted product is at most one; at an erroneous position (13) bounds it by 24eb. There are at most e erroneous positions in this rectangle. Consequently,

\[
\sum_{u\in G}y_B(u)y_C(u)
\le h_Bh_C+24e^2b
\le\frac{e^2}{bc}+24e^2b.
\tag{14}
\]

The multiplicity bound in (14) is for the restricted product through G, not for the unrestricted erroneous product entry. This distinction is essential.

## 4. A lower bound on the same core rectangle

Suppose in addition that 2b ≤ r and 2c ≤ s. For a clean vertex u, let z_B(u) count its B-neighbors in T\H_B and let z_C(u) count its C-neighbors in T\H_C. Then

\[
y_B(u)\ge r/2-z_B(u),\qquad
y_C(u)\ge s/2-z_C(u).
\]

Using 0 ≤ y_B(u) ≤ r and 0 ≤ y_C(u) ≤ s gives the safe pointwise bound

\[
y_B(u)y_C(u)
\ge rs/4-sz_B(u)-rz_C(u).
\tag{15}
\]

Every vertex of T\H_B has total B-degree at most r, so Σ_U z_B ≤ rt ≤ 2er. Similarly Σ_U z_C ≤ 2es. Combining (11) and (15), and using m ≥ 64e, yields

\[
\sum_{u\in G}y_B(u)y_C(u)
\ge\frac{mrs}{8}-4ers
\ge\frac{mrs}{16}.
\]

Together with (14) this proves the new core-count estimate

\[
\boxed{mrs\le\frac{16e^2}{bc}+384e^2b
\le400e^2b.}
\tag{16}
\]

The last step uses b,c ≥ 1. From (5), rs ≥ m²/(25e²); hence

\[
\boxed{m^3\le10000e^4b.}
\tag{17}
\]

## 5. The one-sided estimate needed when a ratio fails

The proof of (7) uses the direct stub count

\[
rm\le Y+bm+rt,
\]

where Y counts B-incidences from U to H_B. Its one-sided argument only requires 2b ≤ r, rather than the stronger sufficient condition q ≥ 8e. Thus if m ≥ 96e and 2b ≤ r, the same proved weighted first-compression argument gives

\[
\boxed{mrc\le96e^2b.}
\tag{18}
\]

Indeed Y ≥ rm/4; the zero-error H_B × U rectangle gives Σ_U y_B(u)c_u ≤ h_Bm; and the weighted first compression yields mr ≤ 48er+48ebh_B. Multiplication by c, h_Bc ≤ e, and m ≥ 96e prove (18). No assumption on 2c relative to s is needed.

## 6. Refine the total support of the union-core compression

Let H = H_B ∪ H_C, W = V\H, and k = |H|+1. Since all clean vertices have degrees r and s, H is contained in T and U is contained in W. Consider the actual Boolean, diagonal-one matrix

\[
N=I+B[U,W]C[W,U]=J-B[U,H]C[H,U].
\]

Its explicit Boolean span has at most k generators. The finite support/span inequality and the denominator-cleared Cauchy inequality imply

\[
m^2\le k\sum_{u,v\in U}N_{uv}.
\tag{19}
\]

The improvement is to retain the nature of each intermediate vertex in this total sum:

\[
\begin{aligned}
\sum_{u,v\in U}N_{uv}
&=m+\sum_{w\in W}d_B(w,U)d_C(w,U)\\
&\le m+mbc+trs.
\end{aligned}
\tag{20}
\]

Indeed, for w in U the two factors are its induced degrees, bounded by b and c. For w in W∩T, the exclusion from both high cores gives full degree bounds r and s. There are at most t such dirty intermediate vertices. Equation (20) counts ordinary nonnegative integer products; no error magnitude bound is introduced.

Orient b ≤ c and assume b,c ≥ 1. By (3),

\[
kb\le(h_B+h_C+1)b\le3e,
\]

where the last summand b ≤ e follows from bc ≤ e and c ≥ 1. Also 1+bc ≤ 2bc and t ≤ 2e. Thus (19) and (20) give the strengthened union-core inequality

\[
\boxed{m^2b\le6ebcm+6e^2rs.}
\tag{21}
\]

This estimate is valid independently of the two ratio tests and independently of the large-branch condition in (8).

When both ratios are good, use (16), multiply (21) by m, and cancel b > 0 to obtain

\[
m^3\le6ecm^2+2400e^4.
\tag{22}
\]

Consequently at least one of

\[
\boxed{m\le12ec\quad\text{or}\quad m^3\le4800e^4}
\tag{23}
\]

holds: if m > 12ec, the first term on the right of (22) is at most m³/2. This removes the previously unresolved large-c branch of the seven-tenths proof.

## 7. Control the average induced clean degrees

Assume 2b ≤ r and put

\[
D=\sum_{u\in U}b_uc_u.
\]

The estimate D ≤ mbc used in (20) loses information. We instead compare the actual clean C-degree mass to the B-incidences into H_B.

For u in U, let y_B(u) be its number of B-neighbors in H_B and z_B(u) its number of B-neighbors in T\H_B. The partition of its B-neighbors gives

\[
r=b_u+y_B(u)+z_B(u).
\]

Since b_u ≤ b ≤ r/2,

\[
r\le2y_B(u)+2z_B(u).
\]

Multiply by c_u and sum. The completely correct H_B × U rectangle gives

\[
\sum_{u\in U}y_B(u)c_u\le h_Bm.
\]

Also c_u ≤ c and Σ_U z_B(u) ≤ rt ≤ 2er. Consequently

\[
r\sum_{u\in U}c_u\le2h_Bm+4erc.
\]

Because b_u ≤ b, we obtain the new average-degree estimate

\[
\boxed{rD\le2bh_Bm+4erbc.}
\tag{24}
\]

All these counts concern actual paths through U; errors of arbitrary magnitude in the dirty rectangle are irrelevant to (24).

The exact count behind (20), without replacing the clean sum D, is

\[
\sum_{u,v\in U}N_{uv}\le m+D+trs.
\]

Combine it with (19), kb ≤ 3e, t ≤ 2e, and (24). Then h_Bc ≤ e yields

\[
\boxed{m^2\le\frac{3em}{b}
+\frac{6e^2m}{cr}+12e^2c+\frac{6e^2rs}{b}.}
\tag{25}
\]

For avoidance of division, the exact equivalent inequality used in the formal proof is

\[
\begin{aligned}
m^2brc\le{}&3emrc+6e^2bm\\
&+12e^2bc^2r+6e^2r^2sc.
\end{aligned}
\tag{26}
\]

It is valid whenever b,c ≥ 1 and 2b ≤ r. It does not require the other ratio 2c ≤ s.

## 8. Every large branch has m³ ≤ 345600e⁴

Assume m ≥ 96e. Equation (4) forces b,c ≥ 1, and we orient b ≤ c by interchanging B and C if necessary. This operation transposes their product and preserves the ordered error count and the clean set. We will prove

\[
\boxed{m^3\le345600e^4.}
\tag{27}
\]

### Case I: m ≤ 2(e+1+rs)

Since e ≥ 1, the stated assumptions imply rs ≥ m/4 ≥ 8e. Equation (7) gives

\[
m^3\le36864e^4,
\]

which is stronger than (27).

For the remaining cases m > 2(e+1+rs), so the large-branch weighted alternatives (9) are available.

### Case II: 2b > r

By (5), m ≤ 5er ≤ 10eb. If the first alternative of (9) holds, b ≤ c gives mb² ≤ 2592e². Therefore

\[
m^3\le100e^2(mb^2)\le259200e^4.
\]

If the second alternative of (9) holds, then

\[
m^4\le100e^2(m^2b^2)\le345600e^5.
\]

As m ≥ e > 0, cancellation gives m³ ≤ 345600e⁴. Thus both alternatives prove (27).

### Case III: 2b ≤ r

First observe that the same core-product bound

\[
\boxed{mrs\le400e^2b}
\tag{28}
\]

holds whether or not the other ratio is good. If 2c ≤ s, this is (16). If 2c > s, apply the one-sided estimate (18):

\[
mrs\le2mrc\le192e^2b\le400e^2b.
\]

Thus (22) and (23) apply throughout Case III. If m³ ≤ 4800e⁴, (27) already follows. Otherwise use the remaining alternative m ≤ 12ec.

Together with m ≤ 5er, this gives

\[
m^2\le60e^2rc.
\tag{29}
\]

Equation (3), cr ≤ 4e, combined with m ≤ 5er also gives

\[
mc\le20e^2.
\tag{30}
\]

Multiply (25) by m. Equations (28)–(30) control the last three terms separately:

\[
\frac{6e^2m^2}{cr}\le360e^4,\qquad
12e^2mc\le240e^4,\qquad
\frac{6e^2mrs}{b}\le2400e^4.
\]

For the remaining term, m ≥ 96e and b ≥ 1 imply 6e ≤ mb, so

\[
\frac{3em^2}{b}\le\frac{m^3}{2}.
\]

Consequently

\[
m^3\le\frac{m^3}{2}+3000e^4,
\]

and hence

\[
\boxed{m^3\le6000e^4.}
\tag{31}
\]

This completes Case III and proves (27) in every large branch. In particular, the former condition rs comparable to m has been removed; (31) also covers the small-rs regime that obstructed the earlier conditional three-fourths argument.

## 9. Return to the full number of vertices

If m < 96e, then n = m+t ≤ 98e. Because e ≥ 1,

\[
n^3\le98^3e^3\le100^3e^4.
\]

The empty-clean-set case is included. If U is nonempty but bc = 0, (4) gives m ≤ t+1 ≤ 3e, again in this short branch.

If m ≥ 96e, then t ≤ 2e implies 5n ≤ 6m. Equation (27) gives

\[
5^3n^3\le6^3\cdot345600e^4
<5^3\cdot100^3e^4,
\]

with the exact comparison

\[
6^3\cdot345600=74\,649\,600
<125\,000\,000=5^3\cdot100^3.
\]

Cancel 5³ to obtain the asserted inequality n³ ≤ 100³e⁴. Minimizing over all pairs of simple undirected factors proves d(K_n) ≥ (n/100)^(3/4).

## 10. Attribution, scope, and verification boundary

The new contribution is the average-degree inequality (24), the resulting union-core trace bound (25)–(26), and the all-case cubic closure (27)–(31). The high-core good-set count and exact intermediate-vertex split are the immediately preceding Agent128 seven-tenths and five-sevenths results, included here. The earlier clean-degree, support, diagonal-cancellation, Boolean-span, and parity bases are attributed and pinned in Section 1. This entire progression is one persistent Agent128 invocation; sibling audits do not count as distinct-agent reviews or additional original-solution credits.

The theorem applies to all simple undirected factors. The product is ordinary matrix multiplication, its off-diagonal target is one, its diagonal target is zero, and each wrong ordered position contributes exactly one to e regardless of the integer discrepancy. The formal endpoint is B,C : Fin n → Fin n → Bool with symmetry, false diagonals, and n % 4 ≠ 1, concluding the Nat inequality n^3 ≤ 100^3 (orderedErrorCount B C)^4. No ratio, degree bound, rank bound, selected subset, core cardinality, error-magnitude restriction, or scalar inequality is a premise of that public theorem. Exact frozen artifact pins and kernel-check status are recorded in the accompanying verification report.

## 11. Remaining gap and precise handoff

The unrestricted linear lower-bound question remains open here: this work proves d(K_n) ≥ (n/100)^(3/4), and does not prove d(K_n) = Ω(n) or exhibit a sublinear family. The constant 100 is explicit and deliberately generous.

The inequalities used in this proof permit, at the level of powers of e, the scales m ≍ e^(4/3), r,s,b,c ≍ e^(1/3), and h_B,h_C ≍ e^(2/3). In this regime rs ≍ e^(2/3) is much smaller than m. These are compatible scales for the inequalities, not a constructed pair of graphs and not a claim that the theorem's exponent is optimal.

A concrete next structural question is whether the remaining clean × dirty block equations rule out that scale. Writing R = B[U,T], S = C[U,T], B_T = B[T,T], and C_T = C[T,T], a candidate must satisfy all three exact equations

\[
B_0C_0+RS^\top=J-I,\qquad
B_0S+RC_T=J,\qquad
C_0R+SB_T=J,
\]

with B_T and C_T symmetric, Boolean, and loopless, while keeping the actual dirty × dirty error support small. The first equation alone is insufficient. A stronger lower bound would need an additional consequence of these simultaneous equations or another new structural restriction; a construction would have to meet all of them. No such consequence or construction is asserted in this handoff.
