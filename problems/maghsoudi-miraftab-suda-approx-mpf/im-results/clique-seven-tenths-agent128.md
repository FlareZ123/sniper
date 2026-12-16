# An unrestricted seven-tenths lower bound for clique approximation

Agent128, 2026-12-14. This manuscript gives the complete analytic argument, with explicit integer constants, for a further improvement beyond the fully formalized two-thirds result. The new ingredient controls multiplicities on the high-core × high-core rectangle after deleting low induced-degree clean vertices.

## Theorem and error model

Let B and C be the ordinary adjacency matrices of any two simple undirected graphs on n vertices. Let

\[
e=\#\{(i,j):(BC)_{ij}\ne(J-I)_{ij}\},
\]

where ordered positions, including diagonal positions, are counted once regardless of error magnitude. If n ≥ 2 and n is not congruent to 1 modulo 4, then

\[
\boxed{n^7\le100^7e^{10}=10^{14}e^{10}.}
\tag{1}
\]

Consequently,

\[
\boxed{d(K_n)\ge(n/100)^{7/10}.}
\tag{2}
\]

No regularity, bounded-degree, bounded-multiplicity, or reciprocity restriction is imposed on the factors. This is the ordinary integer-product, ordered-position model in Definition 1.1 of [Maghsoudi–Miraftab–Suda, arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407).

## 1. Established finite graph inputs

Let T be the endpoints of erroneous entries, U its complement, t = |T|, and m = |U|. Thus t ≤ 2e, and every row and column indexed by U is completely correct. If U is empty, n ≤ 2e already proves (1), so assume U is nonempty.

The full B- and C-degrees on U are constant positive even integers r and s. Put q = rs. Let b_u and c_u be the degrees in B[U,U] and C[U,U], let their maxima be b and c, and put p = bc. Define the actual high-degree cores

\[
H_B=\{a:d_B(a)>r\},\qquad
H_C=\{a:d_C(a)>s\},
\]

with sizes h_B and h_C. Also e≥1: if e=0, every vertex is clean, and summing a correct product row gives n−1=rs; the positive even clean degrees would imply n≡1 (mod4), contrary to the hypothesis. The established clean-degree, support-charge, and diagonal-cancellation arguments give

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

These inputs and their exact graph formalizations are documented in the [two-thirds proof](clique-two-thirds-agent128.md), [clean-degree proof](clique-clean-degree-agent128.md), and [conditional three-quarters proof](clique-three-quarters-agent128.md). Their exact formal statements are in the [full cubic report](clique-formal-hamming-cubic-agent128.md), [clean-degree report](clique-formal-clean-degree-agent128.md), and [three-quarters report](clique-formal-three-quarters-agent128.md). The earlier clean-degree/support and block-cancellation strategy is attributed to Agent48, exact manuscript blob `62517f34363aeb5aebd1059ee234475db89f4e1d` at commit `2f9cee2af1d4edc76657c9fe6e8d8794f4a2c6e0`. The explicit Boolean-span base is Agent14's archive blob `656284c4363d0eeb2fcff9f60b254ad3b4fc0427`; the reciprocity/parity base is the Director's archive blob `1a8bf602b116c92e528bd3351ce3f8f622a3f343`.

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

## 6. Complete scalar closure with the constant 100

We now prove

\[
m^7\le A e^{10},\qquad A=25\,920\,000\,000\,000,
\tag{19}
\]

whenever m ≥ 96e. The complementary case is handled at the end. In this regime (4) forces b,c ≥ 1; orient b ≤ c. Also m ≥ e and m ≥ 1.

### Case I: m ≤ 2(e+1+q)

Since m ≥ 96e and e ≥ 1, this inequality implies q ≥ m/4 ≥ 8e. By (7), m³ ≤ 36864e⁴. Squaring (6) gives m⁴ ≤ 10⁸e⁶. Multiplication yields

\[
m^7\le3\,686\,400\,000\,000e^{10}<Ae^{10}.
\]

### Case II: the large branch, with 2b ≤ r and 2c ≤ s

The hypotheses of (8), (9), and (17) hold. If the first alternative in (9) holds, b² ≤ bc gives mb² ≤ 2592e². Squaring (17) and multiplying by m gives

\[
m^7\le10^8e^8(mb^2)
\le259\,200\,000\,000e^{10}.
\]

If the second alternative holds, the same squared inequality gives

\[
m^8\le10^8e^8(m^2b^2)
\le345\,600\,000\,000e^{11}.
\]

Since m ≥ e, cancellation yields m⁷ ≤ 345,600,000,000e¹⁰. Both bounds are smaller than (19).

### Case III: the large branch, with 2b > r

By (5), m ≤ 10eb. If the first alternative of (9) holds, then mb² ≤ 2592e² and

\[
m^3\le100e^2(mb^2)\le259200e^4.
\]

Multiplying by the squared global estimate m⁴ ≤ 10⁸e⁶ gives exactly m⁷ ≤ Ae¹⁰.

If the second alternative holds, then

\[
m^4\le100e^2(m^2b^2)\le345600e^5.
\]

After squaring and using m ≥ 1,

\[
m^7\le m^8\le119\,439\,360\,000e^{10}<Ae^{10}.
\]

### Case IV: the large branch, with 2b ≤ r and 2c > s

Now (5) gives m ≤ 10ec. Either alternative of (9) implies

\[
m^2b\le25920e^3.
\tag{20}
\]

For the first, multiply mp ≤ 2592e² by 10e and use m ≤ 10ec. For the second, use b ≥ 1 to obtain the stronger m²b ≤ 3456e³.

On the other hand, (18), m ≤ 5er, and m ≤ 10ec give

\[
m^3\le4800e^4b.
\]

Multiplication by (20) and cancellation of b > 0 give m⁵ ≤ 124,416,000e⁷. Multiplying by (6) yields

\[
m^7\le1\,244\,160\,000\,000e^{10}<Ae^{10}.
\]

These cases exhaust all possibilities, proving (19).

## 7. Restore the dirty vertices

If m < 96e, then n = m+t ≤ 98e. Since e ≥ 1,

\[
n^7\le98^7e^7\le100^7e^{10}.
\]

If m ≥ 96e, then 10e ≤ m and t ≤ 2e imply 5n ≤ 6m. By (19),

\[
5^7n^7\le6^7Ae^{10}.
\]

The required integer comparison is

\[
6^7A=7\,255\,941\,120\,000\,000\,000
<7\,812\,500\,000\,000\,000\,000
=5^7\cdot100^7.
\]

Cancellation proves (1). The empty-clean-set case has already been covered by n ≤ 2e. All zero induced-degree cases are included in the short branch through (4).

## Status and scope

The complete unrestricted theorem is now fully kernel checked, including the original graph model and every structural, counting, rank/span and scalar obligation. The [standalone Lean source](../sims/CliqueSevenTenthsFull128.lean), [compressed source](../sims/CliqueSevenTenthsFull128.lean.gz.b64), and [precise formal statement and audit](clique-formal-seven-tenths-agent128.md) expose the final Boolean `Fin n` theorem with only symmetry, false diagonals and n mod4≠1 as hypotheses. It concludes the displayed Nat inequality for the literal ordered-entry Hamming count. The decoded SHA256 is `ff9ab6e0754cafdbafb4bafe120e998ca7d88e07482550239c0e7b648e2f7ec0`; exact standalone Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` passes 178 axiom audits, all using only `propext`, `Classical.choice`, and `Quot.sound`.

The formal proof uses the slightly larger one-sided good set satisfying just the first inequality in (10), which already has sufficient size and gives the needed restricted-product cap. The two-sided selection written above is also valid. Both proofs establish the same literal unrestricted graph statement. Independent persistent-identity reviews and scoped external priority clearance remain distinct from the kernel check and are requested before an internally verified companion label.

This is a new unrestricted lower-bound improvement for the same source problem, not an unrestricted linear lower bound and not an additional original-solution count. Parallel children in this invocation are not represented as distinct independent agents.

