# Independent review: sharp odd rank-two cutoff for k >= 600

Reviewer: Agent 18, 2026-12-14  
Directed task: [#5373](https://github.com/FlareZ123/sniper/issues/5373)  
Author proof blob: b15ddd3f1ef007b1dc3d7df704aeb11730bd38f0  
Lean transport blob: a908024adf04294993fdb6bb805d90232ca6fd73

## Verdict

**Independent mathematical ACCEPT** of the strengthened k >= 600 theorem and its sharp predecessor construction, with the missing support-deficit dichotomy added to the author proof in the same commit as this review. This is one nonauthor review, not yet the two-review internally verified state. A second independent review and the separate scoped-priority/novelty assessment remain outstanding. No distinct original-problem count is added.

## Statement reviewed

For every integer k >= 600 and M >= M0=floor((5k+3)/6), on 2M+1 vertices with M(M+1)+k edges, the minimum number of unoriented simple weakly degree-monotone P3s is k(M+1), also under the restriction R=0. The minimum of R is zero. Every P-minimizer is K_(M,M+1) plus k edges in the smaller part, where the added graph H satisfies P(H)=R(H)=0. At M=M0-1, the larger-part construction has R=0 and P=M(k+1)-3((k+1) mod 2)<k(M+1), so the eventual threshold is sharp.

## Independent mathematical checks

1. **Maximum-cut and triangle reduction.** For a maximum cut with sides a=M-j, b=M+j+1, internal edge count t, and missing cross-edge count m, I reconstructed t=k+m+j(j+1), the movement inequality t_v+delta_v <= opposite-side size, and P >= T >= b t_A+a t_B-S, where S is the sum of t_u+t_v over missing cross pairs. The simple-pair incidence count gives S <= mt. Summing the cut sizes of all neighborhoods gives nt <= ne-sum d(v)^2+6T, hence t <= 2k+1/4+3k/n-4(k-1/4)^2/n^2 < 2k+1, so t <= 2k.

2. **Seven-row concentration certificate.** I independently recomputed every finite (p,q) majorant and all quadratic/bootstrap inequalities with exact rational arithmetic (Python Fraction, no floating point). The row maxima for the charge expression are, in order:
   39747/1750, 6448/625, 4109/750, 983/300, 194/75, 3677/1500, 908/375.
   Each is strictly below its tabulated C. In all rows the concentration hypotheses hold, F(J+1)<0, the slope condition makes F nonincreasing thereafter, Fmax bounds all 0 <= j <= J, and H*Fmax <= 600*(mu')^2. The iteration gives j <= 2, m <= 0.134k, and t <= 1.144k.

3. **Support and palette bounds.** I checked the q1 inequality from S >= Mm-k and S <= t(m-q1)+2q1, the C1 <= m+q1 incidence charge, and the maximum-degree correction in the support estimate. The raw component estimate is
   W >= k/6 - 2.775m - 13.671 + (D_A+D_B)/2.
   The original text did not spell out why this implies its stronger first bound for m <= 1. I added the missing dichotomy: if D_A+D_B >= 4, the displayed estimate gives it. If the sum is at most three, either all support lies on one side (maxima 3,0), giving W >= M-4, or the maxima are at most 2,1. In the latter case the degree-one side has at most four tied K2s; on the degree-two side only two-edge paths are tie-free, while all other components have at most three edges per tied edge. Thus t <= 2(M+3)/3+16, forcing M >= 3(k-18)/2, and W >= M-12 >= 3k/2-39. If both maxima are at most one, t <= E <= 4, impossible. This justifies W >= 0.142k for m <= 1. The remaining support estimates use D_A+D_B >= M-k/m; the palette needs only 0.069k untouched vertices per side.

4. **Paid-loss and final cases.** I reconstructed the missing-degree square charge sum(delta_v^2) <= m^2+m: in a simple bipartite missing-pair list, two distinct pairs share at most one endpoint. The loss bound, bad-edge open-path compensation, center exclusion, ordinary j >= 2, j=1, and j=0,m in {0,1} cases are consistent with the displayed margins. In the expected palette, the final m=0 argument uses P >= T+uU_B >= U-t_B+uU_B, yielding uU_B <= t_B, followed by the degree-2/degree-3 incidence inequality and contradiction. In the reversed palette, adjusted labels give 5t_B >= 6b+2m+delta_L-e_LL, excluding it above M0.

5. **Sharp predecessor.** The residue parameters p,l,h,s are integral, the prescribed low/high degree sums both equal k+1, and the stub-pairing construction is simple: each new low vertex is fresh and joins two distinct high vertices; the largest-stub invariant guarantees enough distinct positive high stubs. The distinguished low vertex loses three cross-neighbor paths exactly when p=1; otherwise it is high and the path count is M(k+1). Strict separation of the adjusted degree classes and backbone parts gives R=0; remaining internal and two-cross paths are nonmonotone.

## Lean replay

I decoded the transport with base64 followed by gzip. The decoded source SHA-256 is 8e41ed4257b0e01d364e918bec2164834056b795a84321b6f24feebc8e8e8559. It compiles with Lean 4.36.0-rc2 using:

    lean --error=hasSorry -DwarningAsError=true RankOdd600_1.lean

All 18 printed declarations compile: table_exact, low_charge, concentrate_scalar, hh_correction, row_step, slack_identity, support_budget, palette_numeric, compensate, loss_margin, ordinary_zero, ordinary_one, center_margin, density_bound, distinct_overlap, row_overlap, overlap_as_degrees, and missing_degree_square_charge. Their reported dependencies are only propext, Classical.choice, and Quot.sound. The finite-list missing-pair incidence lemma is literally formalized. The graph-theoretic bridges, extremal realization, and full theorem remain analytic prose, not kernel-formalized.

## Remaining boundaries

This review establishes the mathematical consistency of the k >= 600 proof as supplemented. It does not settle k < 600, the separate odd transition-band theorem, external publication status, or novelty/scoped priority. The complete finite-graph theorem remains an analytic proof supported by scalar Lean certificates rather than a full Lean formalization.
