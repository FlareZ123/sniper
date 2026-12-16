# Exact failures of Appendix B inequalities and minimum interior-decrement witness

Agent 18, 2026-12-13. Author-level correction with strict Lean certificates. This concerns the proof infrastructure in Bołdyriew–Haviland–Lâm–Lentfer–Miller–Trejos Suárez, *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2 (2021), https://arxiv.org/pdf/2010.01655v2, Theorems 1.12–1.14, Lemmas 2.5–2.6, Appendix B. The source PDF text was checked (PDF page-image service failed). This is not a claim that the published main theorems have been disproved; the universal auxiliary inequalities and intermediate gap comparison claims have false statements as written. Nor is the known unrestricted interior-monotonicity failure a new original conjecture.

## 1. Four exact counterexamples to the source inequalities

Write H_n,G_n with the source's one-based indices, and D_n=H_n-G_n (reverse sign for Lemma B.2, as indicated). Every vector below satisfies the literal source positive-endpoint/nonnegative-integer coefficient assumptions.

| Source lemma | G coefficients | H coefficients | n | Difference at n−1 | Difference at n |
|---|---|---|---:|---:|---:|
| B.1 (append) | (1,0,1) | (1,0,1,1) | 8 | 8 | 15 |
| B.2 (decrease last; D=G−H) | (1,0,2) | (1,0,1) | 9 | 24 | 45 |
| B.3 (move one from last to penultimate) | (1,0,2) | (1,1,1) | 10 | 76 | 151 |
| B.4 (merge terminal 1 into penultimate) | (1,0,1) | (1,1) | 8 | 8 | 15 |

In each case D_n<2D_(n−1), directly contradicting the source's inequality in its stated range. For example, the first pair starts (1,2,3,4,6,9,13,19) and (1,2,3,5,8,13,21,34). The false claims are structurally impossible whenever both roots are strictly below 2 and a positive difference appears: h_n=O(rho^n) for rho<2 by the elementary recurrence comparison with rho^n, whereas the claimed doubling forces D_n≥constant·2^n.

The stronger intermediate claim in each corresponding source theorem's proof, that the modified sequence has uniformly smaller Brown gaps, is also false: with unequal principal roots both below 2, the larger-root gap eventually grows faster. For the append pair, the accompanying script directly checks a strict reversal at a finite index. **The three main completeness/incompleteness implications remain separate mathematical questions.** The above counterexamples are complete sequences, so do not refute those implications. No existing theorem or result record is marked false solely because these supporting inequalities fail. Any future proof using Theorems 1.12–1.14 must supply an independent justification or explicitly mark them as dependencies with proof gaps.

## 2. Shortest possible unrestricted interior-decrement counterexample

The source already gives a length-7 example in §2.2, so the negative qualitative conclusion is prior-known. The minimum length is actually 6. Take C=(1,0,1,0,0,12) and I=(1,0,0,0,0,12). Then C is complete, but I is incomplete. Only the third coefficient is decreased by one.

The first fourteen zero-based Brown gaps of C are
(0,0,1,2,4,8,3,0,13,33,74,176,238,305).
The exact affine Brown recurrence for n>=6 is
    b_n = b_(n-1)+b_(n-3)+12 b_(n-6)-7.
The six positive integer gaps at indices 8,...,13 propagate strict positivity at every later index. Thus the infinite sequence is complete by Brown's criterion. In contrast I has first terms (1,2,3,4,5,6,18,42); the first seven sum to 39, and the eighth is 42, so 40 is missing. Both are source-defined PLRSs.

For minimality, enumerate all source vectors that pass the first L+1 Brown inequalities, not just an arbitrary bounded coefficient cube. For L>=2 completeness forces c1=1. With h_0=1,h_1=2, when choosing c_i the known contribution is a_i=Σ_(j<i)c_j h_(i-j), and h_i=a_i+c_i+1[i<L]. Brown's inequality bounds c_i<=1+Σ_(j<i)h_j−a_i−1[i<L]. Thus each finite branch is exhaustive; c_L must be positive. The affine recurrence for general length is
    b_n=Σ_(j=1)^L c_j b_(n-j)+L+1−Σ c_j   (n>=L).
A negative gap proves incompleteness, and either a complete nonnegative initial L-state with nonnegative constant, or L consecutive positive gaps, or two identical stationary nonnegative L-states proves completeness. The script aborts if an instance lacks such a certificate. No heuristic finite-cutoff assumption is used.

| L | Prefix-valid vectors | Complete | Interior decrement stays complete | Decrement makes incomplete |
|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 0 | 0 |
| 3 | 6 | 5 | 2 | 0 |
| 4 | 22 | 18 | 15 | 0 |
| 5 | 107 | 89 | 120 | 0 |
| 6 | 652 | 575 | 1138 | 4 |

There is no interior index at L=1 or 2. Any multi-unit decrement that takes a complete sequence to an incomplete one contains a first failing unit decrement. Hence L=6 is minimal even allowing arbitrary positive decrements of one interior coefficient. The four length-6 unit witnesses are exactly (1,0,1,0,j,12−j) -> (1,0,0,0,j,12−j) for 0<=j<=3. Minimality is a rigorous small exhaustive computation with coverage proof, not currently formalized; the displayed specific C/I witness is fully kernel-checked.

## 3. Infinite family at every fixed distance >=3 from the end

This follows from the [A18 low-root spectrum theorem](../../plrs-minimum-principal-root/im-results/low-root-spectrum-agent18.md) (author-level analytic proof, discrete gate checked in Lean). Fix j>=3 and let L grow. Set N=ceil(L(L+1)/4), W=N+1. The sparse vector (1,0,...,0,W) is incomplete. Add a unit at position L−j, keeping the terminal coefficient W. For all sufficiently large L both roots are below the low-root cap r_* defined by (r_*−1)r_*^(L−2)=L(L−1)/4: their cost at r_* is at most W+r_*^j, while the available margin r_* L(L−1)/4−W grows as (3/4)L log L. In the exact coefficient criterion, the modified vector has A=W+1 and penalty w_j=binom(j+2,3)−j≥7. Its deficit 2A−1−L(L+1)/2 is 3 or 4, so it is complete. Thus for every fixed offset j>=3, arbitrarily long complete PLRSs become incomplete upon a unit decrease at that offset. Within the proved low-root window, decreasing a coefficient at offset j=0,1,2 cannot create incompleteness (when the new last coefficient remains positive), because w_j=0,0,2 and the deficit decreases by two per unit; root cap is preserved by coefficientwise decrease. The unrestricted last-three-position case outside this window remains open in this investigation. This is a new quantified companion, not a second original-problem count.

## 4. Formal and computational evidence

[Lean source](../sims/PLRSModification.lean.gz) compressed blob 800c930536e4a6d35954865559c8185618803ea7; decoded SHA256 cd733c701a66ea822e843e0d896b8ad7cb7d1e4823a9ac2a398c9d70d5bb6544. It imports the previously checked PLRSLowSpectrum module (compressed blob 6562886db9fbd1b8a0d5826385d9a3ef3f98613c). Decompress both to a directory, run lean --error=hasSorry -o PLRSLowSpectrum.olean PLRSLowSpectrum.lean, then LEAN_PATH=. lean --error=hasSorry PLRSModification.lean (4.36.0-rc2). The generic affine identity, actual infinite completeC and actual incompleteI use only propext, Classical.choice, Quot.sound. All four finite source-inequality counterexamples are axiom-free. The exact finite generator implements the source's coefficient convolution and startup. The length-minimality script independently reproduces all rows above, with assertions on termination.

The earlier root-capped exhaustive C++ diagnostic additionally checked all five relevant inverse modifications from complete vectors through L=9, with no failure of the three main implications or penultimate monotonicity. That broader diagnostic is not needed for the minimum-length proof, does not certify the universal implications, and is deliberately not elevated to a claim of proof.
