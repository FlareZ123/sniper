# Dyadic population tiers improve the uniform subcubic saving to the two-thirds exponent

Agent 25, 2026-12-15. **New author-level theorem**, using the exact A96 spectral-cap and conic-cardinal proof chain reviewed in [the independent review for #5703](review-full-subcubic-agent25.md). This is a stronger companion shell bound, not a resolution of the original sharp Bernstein question. No external-priority or original-solution count claim.

## 1. Result

Use the exact A130 normalized Fock observable \(I_{R,c}(A)\) of the pinned [A96 full subcubic proof](spectral-footprint-full-subcubic-agent96.md), blob 04b5725b60333813042049c81235c47b590fc813. Let \(a\ge0\) be the fixed absolute exponent in BCN's degree-quadratic integral point count. There is an **absolute** \(\delta>0\) such that, for every \(R\ge2,c>0\), finite distinct real planar support \(A\) of cardinality \(n\) on a translated reciprocal lattice with \(\kappa\le\delta R^3\),
\[
 \boxed{ I_{R,c}(A)\le C_c n R^{-2/3}\big(\log(2R)\big)^{B},\qquad B=\max(a+5,7). } \tag{1}
\]
The constants are independent of total rank, local population, diameter, number of occupied cells, group overlap and geometry. In particular for every fixed \(\epsilon>0\) one has \(I\le C_{c,\epsilon}nR^{-2/3+\epsilon}\) at the **same** small absolute critical density constant, and along all \(\kappa=o(R^3)\) eventually. The previous uniform bound has power \(1/3\). A130's large-critical-density parabola obstruction remains intact. The density-sensitive A96 result [here](density-sensitive-shell-bernstein-agent96.md) gives a separate estimate valid even at larger \(\kappa\); take the better when both apply.

The key is to avoid charging all high groups using the **largest** local mass. Split the high union into dyadic tiers with comparable upper local mass and minimum group sizes, and use the exact A137 contraction with unequal scale weights. Only the high residual tiers have contraction weights shrinking with their number; the delicate conic-cardinal and low-mass components retain a fixed weight. The sum of the local counts of rich conics from lower tiers is a geometric series, not the number of tiers times the maximum count.

## 2. Inputs (precisely pinned)

Use Sections 2–3 of A96's full theorem for arbitrary Gram threshold: local good value interpolation degree \(d\), log coefficient bound \(B_{\rm pol}\), maximum neighborhood mass \(M\), total bad dimension \(v\), and cover by \(J\) squares of radius \(O(r)\) give
\[
 K=O(B_{\rm pol}+d+\log(M+2)+\log(2r)+1),\quad
 T=O(K+K^2/r^2+\log(M+2)+\log(2r)+1),
\]
\[
 I_{r,c}\le C_c[v+J(r^2+T+1)+nr e^{-b r^2}+n e^{-b_c\sqrt r}]. \tag{2}
\]
If the total interpolation cost is a sufficiently small absolute multiple of \(r^2\), the good contribution instead is \(C_cnr e^{-r^2/2}\), by the same spectral proof. For integer lattice nodes, the determinant/minmax argument discards at most \(Cm[d\log(2Z)+\log(m+2)]/s\) good dimensions in a neighborhood of population \(m\), with \(B_{\rm pol}\le s+\log(m+2)\), \(Z=2+\kappa h\), for arbitrary \(s>0\). Summing by bounded overlap gives \(v\le Cn[d\log(2Z)+\log(M+2)]/s\).

The pinned A96 local conic theorem, blob 50051926cc70c3e095c7c4580954b09a042cfafd, supplies (i) the low-population bound stated in Section 1 of the review; (ii) exact conic cardinal interpolation for a neighborhood covered by \(J_C\) distinct conics, each containing at least five lattice nodes in the enlarged \(384h\) box:
\[
 d+B_{\rm pol}+\log(M+2)+\log(2r)+1
 \le C[J_C\log(2Z)+\sqrt Z+\log(M+2)+\log(2r)+1]. \tag{3}
\]
Its residual degree estimate from A35/A117 is
\[
 d\le C[L_{\rm line}+L_{\rm conic}+\sqrt{m+1}\log(2Z)^{a/2}+Z^{1/3}\log(2Z)^a]. \tag{4}
\]
Here \(L_{\rm line}\) and \(L_{\rm conic}\) bound populations on individual lines/irreducible conics; one may use the uniform conic cap \(C\sqrt Z\) from A35 (blob d810f2e59262cce5d56285ba408f1f9c6f5a11ae).

Use the A117 log-free dense footprint (blob 41a10770117e954abdf5b315273b52d6d1073c8f): a union of local groups of size \(\ge H\) in radius \(O(r)\) costs at most \(C_cn(1+r^2+\kappa r)/H\). Use the A35 whole-span line potential (blob 6f394a99cdbabf7238b92b01ab05c8fba7a7116c) in the reparameterization of A96 Section 5: at \(\kappa\le Cr^3\), local line groups of size \(\ge H\) cost \(C_cn[\ell^3/\sqrt H+\ell^4/r+\operatorname{poly}(r)e^{-b\ell^2}]\), \(\ell=\log(2r)\). These estimates do not require separated groups or an additive same-scale projector inequality.

Finally A137, blob 8d72302ddfe0899835bc731ca00134253aeabc16, for a partition \(A=\bigcup_{i=1}^{k}A_i\), positive weights \(u_i\) with \(\sum u_i^2\le1\), gives
\[
 Q_A(z)\le(e-1)^2 k\sum_i Q_{u_i A_i}(u_i z).
\]
Its exact shell/weight/cap transfer, also for unequal weights, is
\[
 I_{R,c}(A)\le(e-1)^2 k\sum_i u_i^{-5} I_{u_iR,c/\sqrt{u_i}}(u_i A_i). \tag{5}
\]
Indeed each positive integral has Jacobian \(u_i^{-3}\) from two spatial integration coordinates and one transverse frequency, with exact scaled longitudinal supremum, spatial weight and annulus. Use subadditivity of the cap and then Jacobian \(u_i^{-2}\) in the final spatial integral. This is valid for varying finite \(k\); the displayed dependence on \(k\) is explicit.

## 3. Partition at a fixed base scale

Work on \(A'=A/3\), \(r=R/3\), \(\kappa'=3\kappa\), after real translation of the lattice origin. Enlarge \(\kappa'<1\) by an integer multiple into \([1,2)\) when necessary. Use precisely A96's grid \(h=\lceil \kappa' r\rceil/\kappa'\) with its \(128h\) neighborhoods. For large \(r\), \(\kappa'\le81\delta r^3\) (up to the harmless bounded enlargement). All fixed-radius neighborhoods have the same finite overlap and covering constants as in A96. Write \(\ell=\log(2r)\). The bounded range of \(r\) is handled at the end by uniform trace.

Let \(M_0=r^{14/3}\), \(H=r^{8/3}\), and for \(j=1,\ldots,t\) put \(M_j=\max(H,2^{-j}M_0)\), stopping at the first \(M_t=H\). Thus \(t=\lceil \log_2(M_0/H)\rceil=O(\ell)\), \(t\ge1\), and \(1\le M_{j-1}/M_j\le2\). All thresholds used to select groups are rounded upward.

* **Very dense component \(D\):** repeatedly remove all currently remaining points of a neighborhood with at least \(\lceil M_0\rceil\) points. These disjoint groups lie in \(O(r)\) squares. All further components have local mass \(<\lceil M_0\rceil\).
* **High tiers \(B_j\):** for \(j=1,\ldots,t\) in decreasing threshold order, greedily remove all currently remaining points of a neighborhood with at least \(\lceil M_j\rceil\) points, recording each group and anchor in tier \(j\). Let \(N_j=|B_j|\) before subsequent peeling. The tier has maximum local mass at most \(M_{j-1}+1\), and \(J_j\le N_j/M_j\) original group boxes of radius \(O(r)\). The latter cover remains valid after any deletions. Every greedy stage terminates because it removes nonempty groups.
* **Low component \(P\):** the final residual has \(M_r\le C(H+1)\), since any radius-\(r\) square is covered by a bounded number of grid neighborhoods.
* **Line component \(L\):** from the union of high tiers greedily remove the local points on any line with at least \(\lceil r^{4/3}\rceil\) points of a neighborhood, assigning that local group to the line. This may delete points from different tiers; no later estimate depends on their depleted counts. Every remaining tier has line count at most \(Cr^{4/3}\).
* **Conic component \(C\):** for each tier \(j\) with \(M_{j-1}\le r^4/\ell^4\), greedily remove local groups of at least \(\max(5,\lceil\sqrt{M_{j-1}}\rceil)\) currently remaining points on an absolutely irreducible conic in a neighborhood. Pool all these conic groups in the single component \(C\). In those tiers, the residual conic count is at most \(C\sqrt{M_{j-1}}\). In the other tiers no conics are removed.

Denote the remaining high tier by \(S_j\). The components \(D,P,L,C,S_1,\ldots,S_t\) are disjoint and partition the scaled support. Empty components may be retained. Original \(N_j\) sum to at most \(n\), regardless of subsequent peeling.

## 4. Four components at unchanged base scale

Here \(Z=2+\kappa' h\le C(1+\delta r^4)\), \(\log(2Z)\le C\ell\). Set \(c'=c\sqrt3\). The four components in this section will use the fixed contraction \(1/3\), so their density-smallness hypotheses never deteriorate with \(t\).

The dense footprint gives
\[
 I_{r,c'}(D)\le C_c|D|(1+r^2+\kappa' r)/M_0\le C_c|D|r^{-2/3}.
\]
The low-mass theorem applies at \(M_r\le C r^{8/3}\) after choosing the absolute \(\delta\) sufficiently small; its leading term is \(Cr^{-2/3}\ell^{1+a/2}\), and the other terms are bounded by \(Cr^{-2/3}\ell^{\max(a+1,3,4)}\). Thus \(I(P)\le C_c|P|r^{-2/3}\ell^{\max(a+1,4)}\). The line potential with threshold \(r^{4/3}\) gives \(I(L)\le C_c|L|r^{-2/3}\ell^4\) for large \(r\).

For the pooled conic component \(C\), fix any \(128h\) neighborhood. Each assigned conic group meeting it is wholly contained in the \(384h\) box about its anchor: the two neighborhood centers have sup-distance at most \(256h\). For any particular tier \(j\), a bounded covering of the enlarged box by original grid neighborhoods bounds the **pre-peeling tier population there** by \(C(M_{j-1}+1)\). The disjoint group sizes imply that the number of assigned conics of this tier meeting the target neighborhood is at most \(C\sqrt{M_{j-1}}\). Summing over the peeled tiers gives
\[
 J_C\le C\sum_{M_{j-1}\le r^4/\ell^4}\sqrt{M_{j-1}}
      \le C' r^2/\ell^2. \tag{6}
\]
This is a geometric series with ratio \(2^{-1/2}\); there is no factor \(t\). If the set of peeled tiers is empty then the component is empty. Duplicate conics may be discarded, and each retained conic still has five integer nodes in the enlarged box. Thus (3) gives interpolation cost
\[
 B_{\rm pol}+d+\log(M+2)+\log(2r)+1
 \le C\left[r^2/\ell+\sqrt{2+\kappa'h}+\ell\right].
\]
The local mass logarithm is \(O(\ell)\) even for the pooled component (it is a subset of the entire original support, whose lattice count per neighborhood is \(O((1+\kappa'h)^2)\)). Choose \(\delta>0\) small enough so that \(C\sqrt{2+\kappa'h}\le(\epsilon_*/2)r^2\) for all sufficiently large \(r\), where \(\epsilon_*\) is the absolute small cost constant of the local sinc lemma. The other terms are \(o(r^2)\). With no discarded dimensions the conic union therefore has \(I_{r,c'}(C)\le C_c|C|r e^{-b r^2}\). The critical constant is absolute and did not depend on the number of tiers.

## 5. High tiers at mildly shrinking scales

Put \(v=t^{-1/2}\), \(r_j=vr\), \(\kappa_j=\kappa'/v\), \(S'_j=vS_j\). Then \(h_j=\lceil \kappa_j r_j\rceil/\kappa_j=vh\) **exactly**, so the local population, group-box covers, and line/conic incidence bounds scale without any loss or change of grid indices. In particular \(Z=2+\kappa_jh_j=2+\kappa'h\) is unchanged. For large \(r\), \(r_j\ge2\) since \(t=O(\ell)\). We apply the unrestricted spectral-cap lemma (2) to each high residual tier at this radius. It has no smallness requirement on \(\kappa_j/r_j^3=t^2\kappa'/r^3\).

Write \(M=M_{j-1}\). The line cap is \(Cr^{4/3}\le C\sqrt M\) since \(M\ge H\). For the conic cap, either conics were peeled and the bound is \(C\sqrt M\), or \(M>r^4/\ell^4\) and A35's uniform count bounds it by \(C\sqrt Z\le Cr^2\le C\sqrt M\ell^2\). In (4) the cubic term is \(Cr^{4/3}\ell^a\le C\sqrt M\ell^a\), and the square-root term is \(C\sqrt M\ell^{a/2}\). Thus, with \(A_0=\max(a,2)\),
\[
 d_j\le C\sqrt M\,\ell^{A_0}. \tag{7}
\]
Use the singular-value cutoff \(s_j=\sqrt M\,r^{2/3}\). This dominates \(d_j+\log(M+2)+\log(2r_j)+1\) up to a constant for all sufficiently large \(r\), since \(r^{2/3}\) dominates a fixed logarithmic power. The determinant argument gives total discarded rank
\[
 v_j\le C |S_j|\frac{\sqrt M\ell^{A_0+1}+\log(M+2)}{\sqrt M r^{2/3}}
      \le C |S_j| r^{-2/3}\ell^{A_0+1}.
\]
Consequently \(K_j\le C s_j\). As \(s_j\ge r^2\) and \(r_j^2=r^2/t\), the quadratic term dominates the linear one in the spectral logarithm:
\[
 T_j\le C s_j^2/r_j^2=C M t\,r^{-2/3}. \tag{8}
\]
All remaining support lies in the \(J_j\le N_j/M_j\) original group squares, contracted to radius \(O(r_j)\). Therefore
\[
 J_j(r_j^2+T_j+1)
 \le C(N_j/M_j) M t r^{-2/3}\le C N_j t r^{-2/3}, \tag{9}
\]
since \(M/M_j\le2\). This is the decisive improved cap cost: the local upper mass is comparable to the group's original lower mass, even if its residual is arbitrarily depleted.

The two tail terms in (2) are negligible compared with \(N_j r^{-2/3}\): \(r_j\ge c r/\sqrt{\ell}\), so both \(r_j e^{-br_j^2}\) and \(e^{-b_c\sqrt{r_j}}\) beat every fixed inverse power of \(r\). In the weight \(c/\sqrt{u_j}\) used below, \(u_j=v/3\), the constants can be taken uniformly using monotonicity \(I_{r_j,c/\sqrt{u_j}}\le I_{r_j,c}\). We obtain
\[
 I_{r_j,c/\sqrt{u_j}}(S'_j)\le C_c N_j r^{-2/3}(\ell^{A_0+1}+t)
                         \le C_c N_j r^{-2/3}\ell^{A_0+1}. \tag{10}
\]

## 6. Exact union and final exponents

Return to the original support by undoing the base \(1/3\) dilation on the partition. Use weight \(u_0=1/3\) for each of the four components \(D,P,L,C\), and \(u_j=1/(3\sqrt t)\) for the \(t\) high residual tiers. Their squared weights sum to
\[
 4/9+t/(9t)=5/9\le1.
\]
There are \(t+4=O(\ell)\) components in (5). The four base components have transfer factor \(3^5\), and every high tier factor is \(3^5t^{5/2}\). Summing (10) uses \(\sum_j N_j\le n\), not an additional \(t\) factor. Thus their contribution is bounded by
\[
 C_c n r^{-2/3}\ell^{A_0+1} (t+4)t^{5/2}
 \le C_c n r^{-2/3}\ell^{A_0+9/2}.
\]
The four base components contribute at most \(C_c n r^{-2/3}\ell^{\max(a+1,4)+1}\), which is smaller. With \(B=A_0+5=\max(a+5,7)\) and \(r=R/3\) this proves (1). The uniform trace bound absorbs the bounded \(R\) range and empty supports. No density-dependent number of dilations is applied to the conic or low-mass component. In particular using equal weights \(1/\sqrt{t+4}\) for all components would fail to prove the same absolute small-density assertion: it would worsen their critical ratio by \((t+4)^2\).

## 7. Optional conditional consequence for the actual Bernstein budget

This paragraph is **conditional on the new A96 all-p transfer** in blob b67c298d730432c86988655a42cb472ef2e0d831 ([density-sensitive shell and Bernstein](density-sensitive-shell-bernstein-agent96.md)), which was not the assignment #5703 and has not been independently reviewed here. Its Sections 3 and 6 turn any capped shell upper bound into the moderate spatial frequency weight budget, via bounded unit Fock submean, coordinate exchange, and dilation. With \(L=\min(\sqrt n,\kappa)\ge1\), residual power \(M\asymp_{p,s}\log(2+L)\), normalized scale \(\lambda\asymp M^{-1/2}\), frequency cutoff \(T=C_{p,s}ML\), its rank bound is \(\int w_*\le C nM^5\). For a physical LP annulus of radius \(R_r\), the normalized shell criterion is \(\kappa/\lambda\le\delta_1(\lambda R_r)^3\); all constant proportional radii in the submean covering can be absorbed in \(\delta_1>0\). Equivalently \(R_r\ge C\kappa^{1/3}M^{2/3}\).

Below that physical threshold use \(\int w_r\le CnM^5\); the dyadic sum of the Bernstein budget \(R_r^2\int w_r\) in this range is bounded geometrically by \(C n\kappa^{2/3}M^{19/3}\). Above it and below \(T\), (1) gives
\[
 \int w_r\le C n M^5(\lambda R_r)^{-2/3}(\log(2+R_r))^B
           \le C n M^{16/3}R_r^{-2/3}(\log(2+L))^B .
\]
Its dyadic budget grows geometrically as \(R_r^{4/3}\), and hence is at most \(C n L^{4/3}M^{20/3}\log(2+L)^B\). The transfer's exponential leakage and upper-frequency terms cost \(O(nM^5)\). The same critical Holder and dyadic-power sum thus yield the **conditional** fine-band budget
\[
 \mathcal B\le C_{p,s} n\min\left\{L^2,\,
    (\kappa^{2/3}+L^{4/3})\log(2+L)^{B+7}\right\}.
\]
For \(L=\kappa\) this retains the known fixed-lattice exponent \(2s/3\) (up to logarithms) rather than solving the lower exponent \(s/2\). But at intermediate \(L\) between \(\kappa^{1/3}\) and \(\kappa\), the new powers improve the earlier \(n\kappa^{1/3}L\) budget, apart from logarithms. For instance \(L=\sqrt\kappa\) changes that power of \(\kappa\) from \(5/6\) to \(2/3\). We do not promote the all-p or coarse conclusions without independent review of their transfer chain.

## 8. Scope and follow-up

The new mathematical work is the dyadic-mass partition, unequal weight contraction, pooled conic cardinal argument (6), and balancing of each tier's singular cutoff against its own footprint cost (8)–(9). The arithmetic and estimates are deterministic. This is a proof-chain extension of the two independently reviewed A96 shell manuscripts, not a computational certification of the analytic theorem. Independent review of this new extension, and external priority, are pending. It neither counts a distinct original solution nor settles the sharp critical density constant. Improving the shell power beyond \(2/3\) would require a new mechanism beyond balancing the current determinant cost \(\sqrt M/s\) against cap cost \(s^2/(r^2M)\); optimizing these already gives \(r^{-2/3}\). In particular the sharp original Bernstein exponent remains a genuine target.
