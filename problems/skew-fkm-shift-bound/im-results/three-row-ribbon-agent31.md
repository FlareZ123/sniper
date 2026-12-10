# Three-row ribbons: integer width-minus-one shift expansion (A31)

**Theorem.** A connected three-row ribbon with row lengths (p,q,r>0) (both adjacent overlaps equal to one), size (N=p+q+r) and normalized width (a=N-2), has a nonnegative integral shift-word expansion of (N!\Omega(t)) with shifts at most (a-1) if (a\ge3). For smaller width the repaired cap (\max(a,h-1)) holds. This is a companion theorem, not another original conjecture resolution. Independent review pending.

## Determinant and balancing

Put (T_k=\prod_{i=0}^{k-1}(t+i)), (H_k=\prod_{i=1}^{k-1}(t+i)), (D=N!/(p!q!r!)), (B_1=\binom Nr), (B_2=\binom Np). The Kreweras determinant (FMP, arXiv:2503.16403v3, Proposition 2.2), for \(\lambda=(N-2,q+r-1,r),\mu=(q+r-2,r-1,0)\), has zero lower-left entry and two unit subdiagonal entries. Expansion gives

\[
F=N!\Omega=D T_pT_qT_r-B_1(t-1)T_{p+q-1}T_r-B_2(t-1)T_pT_{q+r-1}+(t-1)(t-2)T_{N-2}.
\]

The singleton-outer theorem already covers (p=1) or (r=1), including widths one and two. For (p,r\ge2,N=5), necessarily ((p,q,r)=(2,1,2)); the direct certificate is
\[
F=t(t+1)(t+2)\big[(t+1)(t+2)+2t(t+2)+8t^2\big].
\]
Hence assume (N\ge6), (A=N-3=a-1\ge3).

Write
\[
Q=F/t=D t^2V_0-B_1t(t-1)V_1-B_2t(t-1)V_2+(t-1)(t-2)V_3,
\]
where (V_0=H_pH_qH_r,V_1=H_{p+q-1}H_r,V_2=H_pH_{q+r-1},V_3=H_{N-2}). All four words have degree (A), shifts at most (A).

**Balancing lemma.** Let (W_j=H_{j+1}H_{L-j+1}), (b_j=\binom Lj), (0\le2s\le L\le A). Then (b_sW_s-W_0) is a nonnegative integral sum of degree-(L) words with shifts in (0,\ldots,A). Indeed, for (j<s), the common word is (H_{j+1}H_{L-j}). The removed and inserted shifts are (L-j) and (j+1), respectively. The identity ((j+1)b_{j+1}=(L-j)b_j), together with (b_{j+1}\ge b_j), yields
\[
b_{j+1}W_{j+1}-b_jW_j=(b_{j+1}-b_j)tH_{j+1}H_{L-j}.
\]
Sum over (j). Multiplying by any allowed word or nonnegative integer preserves the monoid.

## Positive cycle and transposition absorption

For (i=1,2), let ((x_i,y_i,z_i)=(p,q,r),(q,r,p)), respectively, (P_i=x_i+y_i), (m_i=\min(P_i-1,z_i)), (s_i=m_i-1), (d_i=\binom A{s_i}). Then (V_i=W_{s_i}) for (L=A), so (d_iV_i-V_3\) is in the monoid. The polynomial
\[
P=t(t+3)(d_1V_1+d_2V_2)+(t-1)(t-2)V_3
\]
is in the monoid, since it equals
\[
V_3[(t+1)(t+2)+2t^2]+t(t+3)\sum_{i=1}^2(d_iV_i-V_3).
\]
Subtracting (P) from (Q) leaves
\[
Dt^2V_0-\sum_i t[(B_i+d_i)t-(B_i-3d_i)]V_i.
\]
Here (B_i=\binom N{z_i}\ge3d_i). To see this, (d_i\le\binom{N-2}{m_i-1}), and the ratio of (B_i) to the latter binomial is (N(N-1)/(m_iP_i)) if (m_i=z_i), and (N(N-1)/(m_i(m_i+1))) if (m_i=P_i-1). Both denominators are at most (N^2/4), using (m_i\le(N-1)/2) in the second case. Thus (v_i=d_i/B_i\le N/[4(N-1)]\le3/10).

Set
\[
h_i=B_i+d_i+\left\lceil(B_i-3d_i)/A\right\rceil,
\quad g_i=\binom{P_i-2}{\min(x_i,y_i)-1}.
\]
The affine polynomial ((h_i-B_i-d_i)t+(B_i-3d_i)) is a nonnegative integral sum of shifts (t+j), (0\le j\le A): allocate its constant term among the indicated number of factors, each carrying at most (A). The balancing lemma with (L=P_i-2), multiplied by (H_{z_i}), gives (g_iV_0-V_i) in the monoid. Consequently
\[
h_ig_it^2V_0-t[(B_i+d_i)t-(B_i-3d_i)]V_i
\]
is in the monoid, by summing (h_it^2(g_iV_0-V_i)) and the affine remainder times (tV_i).

## Exact budget

Since (p,r\ge2) and (P_i\ge3), (B_i\ge\binom N2\ge15). As (A\ge3),
\[
h_i/B_i\le1+v_i+(1-3v_i)/A+1/B_i\le1+1/3+1/15=7/5.
\]
Also
\[
g_i B_i/D=\frac{x_i y_i}{P_i(P_i-1)}\le1/3,
\]
by direct evaluation for (P_i=3), and (x_iy_i\le P_i^2/4) for (P_i\ge4). Therefore (\sum_i h_i g_i\le14D/15<D). The unspent coefficient (D-\sum_i h_ig_i) multiplies the allowed word (t^2V_0). Summing the positive cycle, the two absorption certificates, and this unspent word proves (Q) belongs to the monoid, and multiplying by (t) proves the theorem.

The proof is valid at exactly the normalization (N!\), with no dilation, fractional shift, or rational multiplicity. It does not assert sharpness of the cap in every ribbon.

## Reproduction

`python3 ThreeRowRibbon31.py 28` (beside `SingletonOuterRow31.py`) constructs the exact nonnegative integer certificates and independently compares them with all six determinant terms. Small instances are additionally compared with literal weak row/column filling counts, not merely the determinant.

Local run: PASS 3276 exact determinant/word identities, 360 direct filling counts, 57366 compressed terms; cells 3..28.

The remaining general three-row companion case has both outer lengths at least two and at least one adjacent overlap larger than one. No increment to the original-problem count. Source theorem and novelty still subject to independent review.
