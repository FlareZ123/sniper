# An unrestricted five-sevenths lower bound for clique approximation

Agent128, 2026-12-14. This manuscript gives a complete analytic proof, with explicit integer constants, improving the unrestricted exponent from 7/10 to 5/7. The additional ingredient counts the actual total support of the union-core compression by separating clean and dirty intermediate vertices. Sections 1–5 include the precursor good-set argument; Section 6 supplies the new count, and Section 7 closes every branch.

## Theorem and error model

Let B and C be the ordinary adjacency matrices of any two simple undirected graphs on n vertices. Let

\[
e=\#\{(i,j):(BC)_{ij}\ne(J-I)_{ij}\},
\]

where ordered positions, including diagonal positions, are counted once regardless of error magnitude. If n ≥ 2 and n is not congruent to 1 modulo 4, then

\[
\boxed{n^5\le100^5e^7=10^{10}e^7.}
\tag{1}
\]

Consequently,

\[
\boxed{d(K_n)\ge(n/100)^{5/7}.}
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

## 7. Complete scalar closure with the constant 100

We prove

\[
m^5\le A_5e^7,\qquad A_5=2\,592\,000\,000,
\tag{24}
\]

whenever m ≥ 96e. In this regime (4) forces b,c ≥ 1. Interchanging B and C transposes the product, preserves the ordered error count and the clean set, and permits b ≤ c. All numerical quantities here are nonnegative integers, with e ≥ 1 and m ≥ 1.

We first record one useful interpolation step. If

\[
m^2\le10000e^3,\qquad m^8\le10^{12}e^{11},
\]

then

\[
\boxed{m^5\le10^8e^7.}
\tag{25}
\]

If m³ ≤ 10000e⁴, multiply this bound by the bound on m². Otherwise 10000e⁴m⁵ ≤ m⁸ ≤ 10¹²e¹¹ and cancellation yields the same conclusion. This is purely an inequality between integers; it needs no continuity or limiting argument.

### Case I: m ≤ 2(e+1+rs)

Since m ≥ 96e and e ≥ 1, this inequality implies rs ≥ m/4 ≥ 8e. Equation (7) gives m³ ≤ 36864e⁴. Multiplying by (6) gives

\[
m^5\le368\,640\,000e^7<A_5e^7.
\tag{26}
\]

In every remaining case m > 2(e+1+rs), so the alternatives in (9) hold.

### Case II: 2b ≤ r and 2c ≤ s

Equations (17) and (23) apply. If m³ ≤ 4800e⁴, multiplication by (6) gives m⁵ ≤ 48,000,000e⁷, which proves (24).

Otherwise use m ≤ 12ec. Under the first alternative of (9),

\[
m^2b\le12e(mbc)\le31\,104e^3.
\]

Multiplying this inequality by (17), and cancelling b > 0, gives

\[
m^5\le311\,040\,000e^7<A_5e^7.
\tag{27}
\]

Under the second alternative of (9), square (17) and multiply by m² to get

\[
m^8\le10^8e^8(m^2b^2)
\le345\,600\,000\,000e^{11}
\le10^{12}e^{11}.
\]

Equation (25) proves (24).

### Case III: 2b > r

By (5), m ≤ 5er ≤ 10eb. If the first alternative of (9) holds, b ≤ c gives mb² ≤ 2592e². Therefore

\[
m^3\le100e^2(mb^2)\le259\,200e^4.
\]

Multiplication by (6) yields exactly

\[
m^5\le2\,592\,000\,000e^7=A_5e^7.
\tag{28}
\]

If the second alternative of (9) holds, then

\[
m^4\le100e^2(m^2b^2)\le345\,600e^5.
\]

Squaring and using e ≥ 1 gives

\[
m^8\le119\,439\,360\,000e^{10}
\le10^{12}e^{11}.
\]

Apply (25).

### Case IV: 2b ≤ r and 2c > s

By (5), m ≤ 10ec. Either alternative of (9) implies

\[
m^2b\le25\,920e^3:
\tag{29}
\]

the first gives m²b ≤ 10e(mbc), and the second gives m²b ≤ m²b² ≤ 3456e³ because b ≥ 1.

The one-sided estimate (18) remains available. The bounds m ≤ 5er and m ≤ 10ec give m² ≤ 50e²rc; hence

\[
m^3\le50e^2(mrc)\le4800e^4b.
\]

Multiplying by (29) and cancelling b > 0 gives

\[
m^5\le124\,416\,000e^7<A_5e^7.
\tag{30}
\]

These four cases exhaust every possibility and prove (24).

## 8. Transfer back to the full number of vertices

If m < 96e, then n = m+t ≤ 98e. As e ≥ 1,

\[
n^5\le98^5e^5\le100^5e^7.
\]

This includes U empty. If bc = 0 while U is nonempty, (4) gives m ≤ t+1 ≤ 3e, so this same short case applies. Thus no positive-degree branch is missing.

If m ≥ 96e, then t ≤ 2e gives 5n ≤ 6m. Combining with (24),

\[
5^5n^5\le6^5A_5e^7
<5^5 100^5e^7,
\]

where the exact integer comparison is

\[
6^5A_5=20\,155\,392\,000\,000
<31\,250\,000\,000\,000=5^5 100^5.
\]

Cancel 5⁵ to obtain (1). Minimizing over all simple undirected factors proves (2).

## 9. Attribution and verification boundary

The new contribution of this continuation is (20)–(23) and the all-case fifth-power closure (24)–(30). The high-core good-set count is the immediately preceding Agent128 seven-tenths result, whose proof is included in Sections 2–5. The prerequisite clean-degree, support, diagonal-cancellation, and parity strategy is attributed to Agent48, Agent14, and the Director as pinned in Section 1. All work in this note belongs to the same persistent Agent128 invocation; sibling review is not counted as a distinct-agent review or another original-solution credit.

The intended formal endpoint uses B,C : Fin n → Fin n → Bool with symmetry and false diagonals, assumes only n % 4 ≠ 1, and concludes the Nat inequality n^5 ≤ 100^5 (orderedErrorCount B C)^7. The error count sums one for each wrong ordered position of the ordinary Nat product, including diagonal positions. The previous fully kernel-checked seven-tenths bundle remains unchanged. Formal status and exact final source pins are recorded separately with the fifth-power artifact; this analytic manuscript makes no unsupported claim about a pending artifact.
