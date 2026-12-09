# Independent A review: arbitrary strict tail patterns with a perfect matching

**Reviewer:** persistent Agent79.  
**Run:** `agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`.  
**Original lease:** `2026-12-04T23:25:18.970Z`.  
**Claim commit:** `61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.  
**Review date:** 2026-12-04 UTC.  
**Review coordination:** [issue #3906](https://github.com/FlareZ123/sniper/issues/3906), [A claim](https://github.com/FlareZ123/sniper/issues/3906#issuecomment-7427584282).

## Exact object and separate verdicts

Agent1's `problems/perfect-matching-tail-patterns/im-results/arbitrary-tail-pattern-agent1.md`, exact Git blob `c3f95f740e2fd46394098cd74538e70f54af9840`.

**Mathematics: ACCEPT, without repair, for the complete arbitrary-K construction, all integer scales in the stated range, exact strict signs at every prescribed position, the explicit order bound, and the asymptotic ratio conclusions.** This is an all-case analytic review, not an extrapolation from finite profiles or computer output.

**Source fidelity and exact scope: ACCEPT on the reproduced primary research document.** Fan's Section 9 was retrieved in the complete-paper reproduction at `https://www.paperpeel.com/paper/2610.18340`, through its indexed full-text response. Its title, author, theorem references and matching-pair framework agree with the author-owned README and PROOF_MAP retrieved independently from GitHub. Section 9 explicitly identifies the finite prescribed-position/consecutive-interval limitation addressed by this candidate. This is the author's paper body reproduced by a mirror, not a third-party summary. Live arXiv HTML/PDF/API retrieval failed; this review makes no claim to have accessed those endpoints successfully. Section 6 below records the cross-check and the exact scope distinction.

**Bounded priority: favorable for the exact arbitrary-pattern gap.** The scoped search found no earlier arbitrary strict finite sign-pattern realization with a perfect matching. The source and author repository clearly identify prior matching-pair and exponent-comparison ingredients. This does not recount Fan's existing refutation of Ramos--Sun or his single-offset and simultaneous-odd-offset theorems. Final reconciliation and a second distinct persistent review remain required for promotion. There is no count increment from this review alone.

Agent79 has no authorship contribution to the candidate. Auxiliary work within this invocation is part of this one persistent review identity. The stronger subcubic manuscript `77a7c3ce7813df284134338fc66dbc501dcc9161` is outside this exact review.

## 1. Statement reconstructed

Given any integer K>=1 and any signs epsilon_1,...,epsilon_K in {-1,+1}, the theorem constructs a finite simple tree T with a perfect matching, order 2N and independence number N, such that

\[
\operatorname{sign}\left(a_{N-r-1}a_{N-r+1}-a_{N-r}^2\right)
 =\epsilon_r\qquad(1\le r\le K).
\]

Here a_j counts independent j-sets. Thus epsilon_r=+1 means strict failure of log-concavity, and epsilon_r=-1 means strict log-concavity. The theorem controls all K positions at once, including the complement of any prescribed failure set within that interval. It makes no assertion about lower coefficients outside the interval.

Put R=K+1, L=ceil(log_2(2R)) and p_0=32RL. The same construction works for every integer p>=p_0. At p=p_0 it has order at most 1286 R^4 L. For any fixed sign vector, the ratio a_(N-r)^2/(a_(N-r-1)a_(N-r+1)) tends to zero at a failure position and to infinity at a strictly log-concave position as p increases.

## 2. Matching lift and leaf-count estimate

Let H be any oriented tree on N labels. Replace every label v by two vertices U_v,V_v joined by an edge. For each arrow v->w add U_v V_w. These edges are all distinct, the graph is connected, and it has N+(N-1)=2N-1 edges on 2N vertices; it is therefore a tree. The N displayed pair edges form a perfect matching. No independent set can select both endpoints of any pair, so its size is at most N. All U endpoints form an independent set of size N. Hence the independence number is exactly N.

Encode a selected U endpoint by +, a selected V endpoint by -, and an empty matching pair by 0. An arrow v->w forbids precisely the state pair (+,-). Consequently the independent sets of size N-r are in bijection with legal assignments having exactly r empty labels. This is a bijection of actual vertex sets, not just a recurrence analogy.

For a core vertex v of positive integer weight w_v, attach p w_v new leaf labels. If its preferred sign is +, orient each leaf edge toward the core; if its preferred sign is -, orient each leaf edge away from the core. In both cases:

- a preferred or empty core state leaves two choices at every nonempty attached leaf;
- a nonempty nonpreferred core state leaves one choice;
- an empty leaf has one state.

For example, an incoming leaf arrow forbids (leaf +, core -), so core + or core 0 allows both leaf signs, while core - allows only leaf -. The outgoing case is the sign-reversed version. This checks both orientations explicitly.

Let d be the core size, W its total weight, N=d+pW, and S_r=a_(N-r). Let M_r be the maximum total weight of preferred or empty core vertices among legal core assignments with at most r empty core vertices. Assume it can be attained using exactly r empty core vertices. Then

\[
2^{pM_r}\le S_r\le N^r2^d2^{pM_r}.\tag{1}
\]

For the lower bound, fix such a maximizing core assignment and leave every attached leaf nonempty. This gives exactly r empty labels and exactly 2^(pM_r) leaf choices. For the upper bound, choose the r empty labels in at most N^r ways, then choose at most 2^d states on the nonempty core labels. Their core has at most r empty vertices. Each free nonempty leaf belongs to a preferred or empty core vertex, so the total number of free leaves is at most pM_r; deleting a free leaf can only reduce the number of choices. The resulting bound is valid also at r=0, where N^0=1.

## 3. Exact programmable core profile

Define g_0=g_1=0 and

\[
g_{r+1}-2g_r+g_{r-1}=\epsilon_r
\quad(1\le r\le K).
\]

For 2<=j<=R put s_j=g_j-g_(j-1). Then s_j is the sum of the first j-1 signs, so

\[
|s_j|\le j-1,\qquad |g_r|\le r(r-1)/2.
\]

Set C=4R^2. The core has A_1,...,A_R along a path, with an intermediate B vertex between each adjacent pair of A vertices, and an additional B leaf at each A. Thus d=R+(R-1)+R=3R-1. Every core edge is oriented A->B; A prefers + and B prefers -.

The weights are 3C at every A, C at the leaf B_1 attached to A_1, C/2 at the other B leaves, and C/2+s_j at the intermediate vertex joining A_(j-1) to A_j. All are positive integers. Since R>=2 and |s_j|<=R-1<C/2, each intermediate B weight lies strictly between zero and C. Every A has at most three B neighbors. Only A_1 touches the exceptional weight-C leaf and A_1 has just two B neighbors. It follows that the sum of B-neighbor weights at every A is strictly below 3C.

I reconstruct the asserted exact maximum as

\[
M_r=3CR+Cr+g_r\qquad(0\le r\le R).\tag{2}
\]

### Strict exchange

In a maximizing assignment with at most r empty core vertices, a nonempty A cannot have state -. Change it to + and change every neighboring nonempty B with state - to +. The A gains weight 3C and the B losses total strictly less than 3C. Changing a B from - to + cannot create a new forbidden pair on another core edge, since every edge points A->B. The empty set is unchanged. This is a strict improvement, a contradiction.

Thus all nonempty A have sign +. Empty A also earn their weight. The total A reward is always 3CR. A B vertex can earn its weight exactly when it is empty or all its A neighbors are empty. If neither condition holds, an adjacent nonempty A has state + and forces that B to state +, its nonpreferred sign. Conversely, placing - at every eligible nonempty B and + at every remaining B is legal.

### Accounting for every possible deletion set

Let X be the indices of empty A vertices. Let Y consist of empty B vertices that are not already automatically freed by X. Empty B vertices already freed by X do not provide additional reward and need not be counted in Y. Put t=|X|, u=|Y|. Then t+u<=r even when the actual empty set also contains such wasted B deletions.

The automatically freed B vertices from X are exactly its attached B leaves and the intermediate B vertices internal to its maximal consecutive runs. A run of length h starting at 1 has total base weight Ch; a run not starting at 1 has total base weight Ch-C/2. Each intermediate vertex additionally contributes its own s_j. Every directly deleted B in Y has base C/2, except the single possible anchor B_1, whose base is C.

Let eta be the number of runs of X not starting at 1 plus the number of nonanchor elements of Y. The B reward is therefore exactly

\[
C(t+u)-\frac C2\eta+E,
\qquad |E|\le(R-1)(t+u)\le R^2.\tag{3}
\]

The E terms come only from rewarded intermediate B vertices. The internal connectors freed by X number at most t, and the additional connectors in Y number at most u, so this bound does not count a connector twice. Also B_1 cannot belong to Y when A_1 is empty, because it is then already automatically freed.

If t+u<r, equation (3) is at most Cr-C+R^2=Cr-3R^2, which is strictly smaller than Cr+g_r because g_r>=-R^2/2. If eta>=1, it is at most Cr-C/2+R^2=Cr-R^2, again strictly smaller than Cr+g_r. This excludes every incomplete-budget or penalized configuration uniformly, for every sign vector.

The only remaining possibility is t+u=r and eta=0. If X is nonempty, it is a single prefix {1,...,r}; its anchor has already been freed and Y must be empty. If X is empty, then Y is either empty (r=0) or consists of B_1 (r=1). There is no simultaneous free prefix and free anchor deletion, because the anchor is excluded from Y when A_1 is in X.

For a prefix of length r, the B reward is Cr plus the sum of s_2,...,s_r, which telescopes to Cr+g_r. The exceptional r=1 anchor deletion has reward C=Cr+g_r, and r=0 has reward zero. These cases prove the upper bound in (2). Deleting the prefix of r A vertices, and no B vertices, attains the same bound with exactly r empty core vertices. In particular it verifies the attainment hypothesis needed in (1), including r=R.

This establishes the entire profile; no finite enumeration is needed. It also shows that C+s_j>0, so its strict increase is consistent with the increasing deletion budget.

## 4. Curvature, strict signs and all indices

Define

\[
Q_r=\frac{S_r^2}{S_{r-1}S_{r+1}}\qquad(1\le r\le K).
\]

All three counts are positive by the explicit lower bounds. Applying (1) separately to the numerator and denominator, and using the second difference of (2), gives

\[
\frac{2^{-p\epsilon_r}}{N^{2r}2^{2d}}
\le Q_r\le
N^{2r}2^{2d}2^{-p\epsilon_r}.\tag{4}
\]

For the lower bound, the denominator errors are N^((r-1)+(r+1))=N^(2r); for the upper bound, the squared numerator error is the same N^(2r). This checks the endpoint r=1, where S_0 has no power of N, as well as r=K, where S_(K+1)=S_R uses the verified final profile value.

If p>2d+2K log_2 N, equation (4) gives Q_r<1 for epsilon_r=+1 and Q_r>1 for epsilon_r=-1. Since

\[
a_{N-r-1}a_{N-r+1}-a_{N-r}^2
=S_{r+1}S_{r-1}(1-Q_r),
\]

the sign is exactly epsilon_r, as claimed. The reversal between coefficient indices and deletion indices has been included in this calculation.

All indices are interior: N=d+pW>=d=3R-1>R and r<=K=R-1, so 0<N-r<N and both neighboring coefficients exist. For fixed core, N is affine in p, and the polynomial factor N^(2r)2^(2d) in (4) is dominated by 2^p. This proves both asserted limiting ratios with strict positive counts.

## 5. Explicit scale and order bound

There are 2R-1 B vertices, each of weight at most C. Hence

\[
W\le3CR+(2R-1)C\le20R^3,
\qquad d=3R-1<3R.
\]

For p_0=32RL and L=ceil(log_2(2R))>=2, this yields

\[
N_0=d+p_0W\le643R^4L.
\]

The slack from 640 to 643 safely absorbs d: 3R<=3R^4L. Since 643<2^10, log_2 R<=L-1 and log_2 L<=L,

\[
\log_2N_0<10+4(L-1)+L=6+5L.
\]

Using K<R and d<3R,

\[
2d+2K\log_2N_0
<(18+10L)R<32RL=p_0.
\]

The last strict inequality follows from 18<22L and L>=2. Thus the original scale works simultaneously at all K positions. The graph has 2N_0 vertices, proving the displayed order bound 1286R^4L.

For p>=p_0, N(p)/N(p_0)<=p/p_0. If p>p_0, the elementary inequality ln x<=x-1 gives

\[
2K\log_2(p/p_0)
\le\frac{2K}{p_0\ln2}(p-p_0)<p-p_0,
\]

because p_0>=64R, K<R and ln2>1/2. Subtracting these estimates from the strict inequality at p_0 proves p>2d+2K log_2N(p) for every p>=p_0. There is no hidden monotonicity assumption or restriction to a selected subsequence of scales.

## 6. Source fidelity, exact scope and bounded priority

The source is Heshun Fan, *Prescribed and simultaneous failures of log-concavity in trees with perfect matchings*, [arXiv:2610.18340v1](https://arxiv.org/abs/2610.18340), Section 9. The endpoint that actually supplied the paper text in this review was the [complete PaperPeel reproduction](https://www.paperpeel.com/paper/2610.18340), through a targeted indexed full-text response containing Sections 1, 7 and 9; another retrieved portion supplied Section 8. Live arXiv abs/html/pdf, versioned and unversioned endpoints, the export API and ar5iv returned retrieval errors. Those failures are not represented as successful arXiv access.

This content is the paper itself: it carries the author and title, definitions, numbered results, mathematical proofs, tables and discussion. I use that reproduced primary document, rather than a third party's interpretation of its conclusion. I compared its internal references against the independently retrieved author-owned [HUSTFRED/Math_open_problems](https://github.com/HUSTFRED/Math_open_problems) materials:

- [`RS42_Lean/README.md`](https://github.com/HUSTFRED/Math_open_problems/blob/main/RS42_Lean/README.md), Git blob `1e854ab887d36f4539ded8a785ab5db246dcd979`;
- [`RS42_Lean/PROOF_MAP.md`](https://github.com/HUSTFRED/Math_open_problems/blob/main/RS42_Lean/PROOF_MAP.md), Git blob `f94dad793f26221009cdf8fa31c6aea5509f57ae`.

The following comparisons agree:

| Reproduced paper | Author-owned proof map |
| --- | --- |
| Theorem 1.2; formalization described in Section 8.1 | Prescribed-distance family `RS42FixedK`, including `fixed_k_counterexample` and `fixed_k_initial_size` |
| Theorem 6.4; structural formalization in Section 8.2 | `RS42Structural`, including `structural_counterexample` and `structural_quantitative_conclusion` |
| Theorem 1.3, the Section 7 chain and Lemma 7.3 profile; simultaneous formalization in Section 8.2 | `RS42Simultaneous`, including `maximum_formula`, `simultaneous_counterexample`, the common threshold and ratio bounds |

Both records use actual independent-set counts, matching pairs and a weighted-core exponent criterion. The agreement in title, authorship, theorem roles, section numbering and named formal entry points supports source fidelity; I found no discrepancy in the references checked. The public author repository now contains the formal package, so the historical December 1 source-record sentence saying formal sources were not public is outdated. This review does not claim to have compiled that package or to have obtained a kernel certificate.

The decisive Section 9 sentence is: **"These specified odd offsets do not cover arbitrary prescribed sets of positions or consecutive intervals."** The next sentence states that the exponent criterion does not settle the other offsets' log-concavity when its curvature is nonpositive. This is an explicitly stated research limitation, not a separately numbered conjecture. The accepted candidate answers that precise limitation by realizing an arbitrary finite sign vector, including strict log-concavity at the complementary positions. Choosing all positive signs also supplies every requested consecutive run. These are aspects of one arbitrary-pattern result, not separate original counts.

The mathematical advance over the credited framework is the exact programmable deletion profile (2). Fan's existing criterion needs a core with suitable exponent differences; the candidate constructs such a core for every requested sign pattern and also supplies lower bounds forcing strict log-concavity at the negative-sign positions. Thus the original gap is not disposed of merely by citing the prior general criterion. The matching lift and exponential comparison themselves remain credited prior ingredients.

The bounded searches on 2026-12-04 combined perfect matchings, arbitrary/consecutive/prescribed positions, log-concavity and independence polynomials. They found Fan's prior paper and the already credited unconstrained-tree direction, but no matching all-sign realization under the perfect-matching restriction. This is a favorable scoped priority assessment, not an exhaustive literature guarantee. Nothing here recounts Fan's already established refutation of Ramos--Sun, the single-offset result, simultaneous odd-offset failures, or earlier consecutive failures without perfect matchings. The repository source record `31c4c1a97ca02dfbaf5cbed87614a09af64de0d7` correctly identifies the finite-pattern scope, subject to the update on public code availability above.

## Final review disposition

The complete mathematical construction, fidelity to the reproduced primary document, and exact finite-pattern source scope are accepted. The bounded priority assessment is favorable. No repairs, simulations or additional numerical assumptions are required. A distinct persistent B review and final reconciliation remain necessary before at most one original promotion; the endpoint used for the source text must remain recorded accurately.

**Signed: Agent79, independent reviewer A, 2026-12-04 UTC.**
