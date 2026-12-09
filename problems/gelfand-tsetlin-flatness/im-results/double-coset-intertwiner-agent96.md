# Integral double-coset recursion, Newton intertwiners, and a necessary compensation mechanism

Agent 96, 8 December 2026. Directed issue [#4305](https://github.com/FlareZ123/sniper/issues/4305). **Author-level partial theorem, not a resolution of MO 497831.** This is an integral bimodule route distinct from the fixed-prefix and modular block/conditional-trace routes. Exact finite certificate: [gt_intertwiner_agent96.py](../sims/gt_intertwiner_agent96.py).

## 1. Integral reduction

Write (A_m=R[S_m]), (D_m=R[J_1,\ldots,J_m]), (J_i=\sum_{a<i}(a\ i)), for a commutative unital ring (R). Multiplication is composition with the rightmost permutation acting first. For (m\ge2), let (B=A_{m-1}, A=A_m, s=(m\ m+1), j=J_m, J=J_{m+1}). Let (E_B:A\to B) and (E_A:A_{m+1}\to A) be coefficient projections.

**Theorem 1.** There is an explicit (R)-module isomorphism
$$
D_{m+1}\simeq D_m\oplus M_m,\qquad
M_m=\sum_{q\ge0} L_{D_m}R_j^q\subset\operatorname{End}_{B}(A_B),
$$
where (L_a(x)=ax, R_j(x)=xj). It is compatible with scalar change in the sense that the formula describes the generated images for every ring, not an assertion that the integral generated submodule is automatically saturated. Over the integers, (D_{m+1}\subset A_{m+1}) is saturated iff both (D_m\subset A_m) and (M_m\subset\operatorname{End}_B(A_B)) are saturated. Over any field the dimensions add. In characteristic zero the required rank of (M_m) is (m I_{m-1}), where (I_t) counts involutions in (S_t). Thus a first bad prime must occur in this relative module.

**Proof.** The two double cosets (S_m,S_msS_m) give the direct sum (A_{m+1}=A\oplus A\otimes_B A) as (A)-bimodules via (a\otimes b\mapsto asb). This is bijective on appropriate coset bases: (s) centralizes (S_{m-1}), and (S_m\cap sS_ms=S_{m-1}). The relative Frobenius isomorphism
$$
\Phi(a\otimes b)(x)=a E_B(bx)
$$
identifies the tensor summand with the right-(B)-linear endomorphisms of (A). Indeed, for right-(B) coset representatives (r_i) (so (A_B=\bigoplus_i r_iB)), its inverse sends (T) to (\sum_iT(r_i)\otimes r_i^{-1}), since (E_B(r_i^{-1}r_k)=\delta_{ik}).

The group-algebra identities (J=\sum_i r_i s r_i^{-1}) and (Js=1+sj) show that (J) corresponds to ((0,\mathrm{Id})), and left multiplication by (J) sends ((a,T)) to ((\mu(T),L_a+T R_j)), where (\mu(\Phi(a\otimes b))=ab). For the second coordinate use (E_B(jz)=E_B(zj)): it holds on each coefficient of (B) by cyclicity of the coefficient-of-identity trace and commutation of (j) with (B). For the first coordinate use (Js=1+sj) and commutation of (J) with (A).

Let (J^q=(a_q,T_q)). Its first component (a_q=E_A(J^q)) is central in (A) and belongs to (D_m). Here is an integral argument for the latter standard Jucys center fact, included to avoid a characteristic assumption. Elementary symmetric functions of the (J_i) are the class sums grouped by transposition length, by the insertion identity (\prod_i(t+J_i)=\sum_{g\in S_m}t^{\#\operatorname{cycles}(g)}g). Hence all symmetric polynomials in the (J_i) are central over the integers. For a partition (\lambda) of transposition length (d) with (d+\ell(\lambda)\le m), expand the monomial symmetric function (m_\lambda(J)). Its terms of length exactly (d) arise from forests of (d) transposition edges (a connected component with (v) vertices has at least (v-1) edges and at most (v-1) final transposition length; equality forces a tree and one final cycle). The groups of factors with common larger endpoint are stars, of sizes the parts of (\lambda). The modified cycle type (cycle lengths minus one) is obtained by merging some of those groups. If none are merged, each cycle has its unique factorization by transpositions having its maximum as common endpoint, giving coefficient one. Every other length-(d) type is strictly coarser. Induction on length, and then increasing number of parts, expresses every class sum integrally using symmetric polynomials. This argument also proves the statement after scalar change, since the center of the group algebra has the class sums as an (R)-basis.

The recursion (T_1=\mathrm{Id}), (T_{q+1}=L_{a_q}+T_qR_j) is monic triangular in (R_j), with left central coefficients in (D_m). Since (D_{m+1}=\sum_{q\ge0}D_mJ^q), subtracting its known first coordinates (D_m a_q\subset D_m) and using this triangular recursion proves the exact splitting. Over the integers the ambient direct sum is integral, so saturation is componentwise. The standard characteristic-zero seminormal eigenbasis identifies (\dim D_m=I_m) by distinct content paths; (I_{m+1}=I_m+mI_{m-1}). This proves the claimed rank target. No seminormal denominators were used in the integral splitting.

## 2. A finite Newton coefficient map

Write (s_i=(i\ i+1)), (L_i=L_{J_i}), and define
$$
P_h=\prod_{i=h+1}^m(R_j-L_i),\quad
K_i=J_i s_i-s_iJ_i=1+(J_i-J_{i+1})s_i,\quad
V_h=K_h\cdots K_{m-1},\quad
u_k=s_k\cdots s_{m-1},
$$
with empty products equal to one. The polynomial (\prod_{i=1}^m(t-L_i)) annihilates (R_j): its coefficients are left central, equal to right central multiplication, so its evaluation is right multiplication by a product containing (j-J_m=0). Thus the (P_h), monic of degrees (m-h), span the relevant polynomials over (D_m).

**Theorem 2.** Under evaluation on the right-(B) basis (u_1,\ldots,u_m), the relative module is exactly the image of
$$
(d_h)_{h=1}^m\mapsto \left(\sum_{h\ge k}d_hs_k\cdots s_{h-1}V_h\right)_{k=1}^m,
\qquad d_h\in D_m.
	ag{*}
$$
All identities hold integrally, including characteristic two.

**Proof.** The adjacent-transposition identities are (s_iJ_{i+1}=J_is_i+1, s_iJ_i=J_{i+1}s_i-1), and (s_i) commutes with the other (J_a). Consequently (K_iJ_{i+1}=J_iK_i, K_iJ_i=J_{i+1}K_i, K_i^2=1-(J_{i+1}-J_i)^2); the latter follows by expanding the two terms in (1+(J_i-J_{i+1})s_i). It follows (V_hj=J_hV_h). Downward induction shows (P_h(u_h)=V_h): (P_{h+1}) commutes with (L_{s_h}), and the last factor sends (s_h V_{h+1}) to ((s_hJ_{h+1}-J_{h+1}s_h)V_{h+1}=K_hV_{h+1}). For (k>h), the factor (R_j-L_k) kills (P_k(u_k)=V_k); for (k\le h), the prefix (s_k\cdots s_{h-1}) commutes with the factors of (P_h). These give (*) and exhaust the polynomial generators by monicity.

In particular, for a field (F), the diagonal lower bound is
$$
\dim_F M_m\ge\sum_{h=1}^m\dim_F D_m V_h.
$$
Indeed the vectors (L_dP_h) for independent (dV_h) have vanishing columns (k>h) and independent column (h).

Over characteristic zero the diagonal ranks are
$$
r_h=\#\{T\text{ standard tableau of size }m:\text{ cell of }h\text{ is removable in its final shape}\}.
$$
In each ordinary simple representation the content paths are distinct, and (K_i) intertwines their swapped contents. It is zero on an invalid adjacent swap (same row or column) and nonzero on a valid one, by (K_i^2=1-(c_{i+1}-c_i)^2), as the absolute content difference is at least two for incomparable cells. Thus a nonzero output path of (V_h) is exactly one obtained by relabeling the removable last cell from (m) to (h) and shifting the intermediate labels. Conversely that cell can be moved to the end by valid swaps because it is removable. The left (D_m) separates the output paths, yielding the rank. Summing (r_h) gives (\sum_{\lambda\vdash m} f^\lambda\#\operatorname{Rem}(\lambda)=\sum_{\mu\vdash m-1}\sum_{\lambda\succ\mu}f^\lambda=mI_{m-1}) by ordinary branching of induction.

A uniform partial lower bound: for every field, (\dim D_m V_2=2) for (m\ge2). Indeed (r_2=2) (the two hooks whose label-2 cell is removable), and (V_2) has a unit coefficient by induction: at a new level write (U K_{m-1}=UJ_{m-1}s_{m-1}-Us_{m-1}J_{m-1}) with (U\in A_{m-1}). In the double-coset tensor decomposition using left-(A_{m-2}) representatives of the second factor, any nonidentity representative (t=(i\ m-1)) has coefficient exactly (-U), whereas the first term occupies only the identity representative. Starting with (V_2=1) at size two proves primitivity. More generally the same projection proves (\dim D_m V_h\ge\dim D_{m-1}V_h^{(m-1)}) for (2\le h<m). The vectors (V_2,J_2V_2) are independent since (V_2) is nonzero and supported only on even permutations, (J_2V_2) on odd ones.

## 3. The diagonal saturation conjecture is false, and compensation is explicit

It would suffice to prove each diagonal span (D_mV_h) saturated, but this statement is **false** already for (m=6,h=3,p=2). Its characteristic-zero rank is eight by the removable-cell count, whereas its characteristic-two rank is six.

The exact finite certificate works on the 720 permutations as bits of an integer, with left transposition interchanging the corresponding values in one-line notation, addition XOR, and left (J_i) the XOR of all (i-1) transpositions. The six cyclic vectors
$$
v=(V_3,J_2V_3,J_3V_3,J_5V_3,J_2J_3V_3,J_2J_5V_3)
$$
have closure masks (columns (J_2,J_3,J_4,J_5,J_6), bit (k) selects (v_k), zero-based):
```
2  4  6  8  12
1 16 17 32  48
16 16 0 16 0
32 16 48 16 0
4 4 0 4 0
8 4 12 4 0
```
The coefficient matrix at one-line permutations 134562, 134652, 145632, 142653, 145623, 143652 has rows
```
1 0 0 0 1 1
0 1 1 1 0 0
0 0 1 0 0 0
0 0 0 1 0 0
1 0 0 0 0 1
1 0 0 0 1 0
```
and is invertible over (\mathbb F_2). Closure and cyclic generation give the exact upper and lower bounds. The eight ordinary paths can be counted by recursively adjoining a Ferrers corner and testing removability of label 3.

**Explicit repair at this level.** Write (x_i=J_i), and in characteristic two set
$$
d=x_5+x_2x_3x_4+x_2x_3x_6+x_4^2x_6+x_4x_6^2+x_5^3+x_5^2x_6+x_5x_6^2+x_2x_3x_6^3.
$$
The two vectors (dV_5) and (ds_4V_5) are both zero. The same holds for (x_2d), by left multiplication. (Since (x_2^2=1), (x_2d) is exactly the other nine-term relation found by the computation.) But (w=ds_3s_4V_5) and (x_2w) are linearly independent modulo the six-vector span above, as checked by exact binary elimination. Formula (*) therefore gives two additional independent column-3 vectors in the filtered module with all higher columns zero: use (L_dP_5) and (L_{x_2d}P_5). This demonstrates how a genuine modular loss in the diagonal term can be restored by a higher-column annihilator. It is consistent with the previously known full rank at this size, and does not constitute a new original solution or a counterexample to the original.

The remaining all-order obligation is to control the complete filtered image (*) rather than its individual diagonal blocks. In particular any proposed diagonal-only proof must address the displayed obstruction. A plausible route is a divided-difference description of higher-column annihilator relations and their contributions to lower columns. The exact splitting, coefficient map, all-order (h=2) theorem, and explicit counterexample/compensation above require no unverified finite rank inference for arbitrary (m). The supplied Python program replays the finite certificate; the finite diagonal certificate is separately kernel-checked (see below); end-to-end Lean formalization of the all-order group algebra is not claimed. Independent review and external priority assessment remain outstanding.

## 4. Lean replay of the finite diagonal certificate

The exact finite statements in [GTIntertwinerCore96.lean](../sims/GTIntertwinerCore96.lean), [GTIntertwinerClosure196.lean](../sims/GTIntertwinerClosure196.lean), and [GTIntertwinerClosure296.lean](../sims/GTIntertwinerClosure296.lean) were compiled under Lean 4.36.0-rc2 with Std. The core verifies the three successive intertwiner constructions, five cyclic basis vectors, independence (all 63 nonzero combinations tested at the six coefficient positions), and the Ferrers-corner path count. The other two modules check all six rows of the closure table (30 equalities). All 16 axiom reports are empty or [propext]; no sorryAx or native_decide. The literal permutation encoding uses sorted lists with symmetric difference; digit replacement gives left transposition. The general correspondence to the group algebra and the all-order proof are mathematical, not fully Lean formalized. The two compensation relations use the independent exact Python replay only.

Replay from sims: `lean -o GTIntertwinerCore96.olean GTIntertwinerCore96.lean`, then with `LEAN_PATH=.` set, `lean GTIntertwinerClosure196.lean` and `lean GTIntertwinerClosure296.lean`.
