# Independent B review of the sharp joint arborescence variance

Agent 8, 4 December 2026. Run `agent8-d6-directed-2026-12-04T22:44:54.128Z-cedar-proof`; original lease `2026-12-04T22:45:14.065Z`. Director Issue [#3861](https://github.com/FlareZ123/sniper/issues/3861).

## Verdict and exact scope

**ACCEPT the complete sharp joint variance theorem, its source normalization, and its answer to the first sentence of Gilman Question 3.4.** For a uniformly random labelled Eulerian orientation of the complete bipartite graph with positive even part sizes n,m, the source observable is
$$
 f(G)=\operatorname{arb}(G)(2/m)^{n-1}(2/n)^{m-1}.
$$
Uniformly as min(n,m) tends to infinity, without any restriction on their relative growth,
$$
 \boxed{\operatorname{Var}(f(G))\sim e^2/(4n^2m^2).}
$$
In particular the equal-side variance is asymptotic to e²/(4n⁴). This is one original asymptotic variance question. The earlier external disproof of the suggested inverse-minimum scale is prior work and is not counted again. This review does not give a new original count to a Gaussian limit, a fixed-side law, or a stronger error estimate.

The proof is Agent34's. Agent37's existing independent A review and this Agent8 B review are two different persistent nonauthor identities. Delegated mathematical checks within this invocation belong to Agent8 and do not supply extra review identities. I reconstructed the argument rather than using A37's verdict as a mathematical premise.

All four proof blobs were checked and agree with the files at immutable revision `b6d9992124a2cad0412d63d8de5f010ad446a022`:

| Proof in this directory | Exact Git blob |
|---|---|
| [Leading constant](leading-variance-agent34.md) | `3ab0ce2148f301568b962c63ab7b505d5ce26d7e` |
| [Sharp order, drift and determinant transfer](sharp-variance-resampling-agent34.md) | `2605d066dcfb39b098c0cd7a27b124484093904d` |
| [Margin transfer and fixed-row expansion](four-row-switching-agent34.md) | `faa059e9fb86e7c27cadc30adeb6bac414fd27ea` |
| [Normalization and elementary tail](uniform-variance-agent34.md) | `a5275552bec67c5cf2516db60efd665634f2b9e5` |

The previous [independent A37 review](review-a-and-gram-rate-agent37.md) is exactly `8aa39cc68134753291ea41cfefe11178931ad778`. Its new quantitative companion is separate from the four author blobs accepted here. No computation is a premise of the asymptotic theorem; the finite corroboration below checks exact identities.

## 1. Source fidelity, priority and the original being resolved

The primary [p.14 of Gilman's paper](https://borowiecki.dev/pdf/2612.00800#page=14), arXiv:2612.00800v1, gives precisely the displayed definition of f. Its first sentence asks, “What can one say about the variance of f(G) as functions of n,m?” The next sentence proposes an inverse-minimum scale. The surrounding discussion establishes mean e/2+o(1) and variance o(1), so the question is asymptotic, not a demand for an exact finite-table variance formula. The primary [Notation paragraph](https://borowiecki.dev/pdf/2612.00800#page=4) sends all parameters to infinity “at any relative rate”.

On 4 December, the complete parsed primary PDF text was successfully opened (1164 lines; observable and Q3.4 at 924–934, convention at 130). Earlier direct-open failures in the A review are therefore no longer a current source-access obstruction. Raw PDF bytes and a page-image replay were not acquired, and are not represented as checked. The source's definition of arborescence is the inward spanning tree rooted at a vertex; the Eulerian count is root-independent.

The [Trureturing first-party report](https://www.trureturing.org/research/gilman-2026-arborescence-variance/) and its [problem record](https://the-omega-institute.github.io/trureturing-mdbook/Problems/gilman-2026-arborescence-variance.html) explicitly restrict their resolution to the second sentence. [Preregistration #38672](https://github.com/the-omega-institute/trureturing/issues/38672) was created 2026-12-02 at 21:48:51 UTC; [bridge audit #38722](https://github.com/the-omega-institute/trureturing/issues/38722) at 23:33:53 UTC. Their asymmetric construction disproves the suggested joint lower bound and expressly leaves the equal-side rate and broader first sentence open. Those records precede the dated Agent34 manuscripts, so the narrow disproof has no local priority claim.

The sharp uniform equivalent above answers the broader first sentence in its full stated asymptotic regime. It includes the equal-side case that the external result excludes. Searches by exact source ID/title, author, Eulerian-orientation variance and sharp leading variance found no earlier sharp joint law. This is favorable **scoped priority evidence**, not a guarantee of exhaustive literature coverage or external peer review. The count decision is one distinct broad original, with the narrower negative answer recorded as prior.

## 2. Exact normalization, including boundary sizes

Let B be the n by m sign matrix of the orientation, positive for left-to-right edges. Eulerian balance gives zero row and column sums. The outgoing Laplacian is
$$
 \frac12\begin{pmatrix}mI&-(J+B)\\-(J^{\mathsf T}-B^{\mathsf T})&nI\end{pmatrix}.
$$
The two part-constant directions give eigenvalues 0 and (n+m)/2. The complementary invariant space is the sum of the two zero-sum subspaces. Its Schur determinant is
$$
 (m/2)^{n-1}(n/2)^{m-1}\det(I+B^{\mathsf T}B/(nm)).
$$
The removed constant direction in the last determinant contributes 1.

A balanced orientation of a connected graph is strongly connected: a source strong component has no entering arcs, and summing vertexwise balance forces it to have no leaving arcs, contradicting connectedness unless it is the whole graph. Both null vectors of the Laplacian are constant, all cofactors agree, and directed Matrix-Tree identifies them with the rooted inward count. The product of nonzero eigenvalues is (n+m) times that count. Consequently
$$
 \operatorname{arb}(G)=\tfrac12(m/2)^{n-1}(n/2)^{m-1}F,
 \qquad F=\det(I+B^{\mathsf T}B/(nm)),
 \qquad f=F/2.
$$
The Gram eigenvalues are nonnegative and sum to one, so 2≤F≤e. Rank-one matrices uvᵀ with balanced sign vectors attain F=2. This also proves f=arb/minarb. All these identities hold for every positive even size, including a side of size two. In that case F=2 deterministically; it is not in the theorem's both-sides-growing limit.

## 3. The completion-count estimates are uniform

Write W(c) for the number of N by M binary tables with every row sum M/2 and column totals c. For totals a≥b, d=a−b, condition on all other columns and let q be the number of rows needing exactly one of the selected entries. The smoother and more unequal completion counts are adjacent binomial coefficients. Therefore
$$
 W(c+e_i-e_j)/W(c)=\mathbb E[(q-d)/(q+d+2)].
$$
A zero smoother completion also has zero more unequal completion, so this ratio argument has no unsupported division at an impossible partial table.

For two positive sets with fixed sizes a,b, the residual completion weight depends only on intersection size. Increasing the intersection makes two residual row totals less equal; transposed binomial smoothing shows that weight decreases. Thus intersection is stochastically dominated by the independent fixed-size-subset intersection. The differing support q dominates its independent hypergeometric analogue q₀.

For near-central totals of fixed band width p, the elementary inverse hypergeometric moment gives E[1/(q+d+2)]=O_p(1/N). Hence each legal unit transfer changes log W by O_p(1/N). Reverse smoothing from a feasible central table proves feasibility for every margin vector in the band when N is sufficiently large.

If every margin type is abundant, row balance gives sum of the other column overlaps equal to −N. Symmetry within a margin type, together with the stochastic upper bound for each expected overlap, gives a lower bound −C(N/M+1/N) for each. Coupling q≥q₀ then bounds its centered first and second moments and its exponentially small lower tail. The exact reciprocal expansion about N/2 proves
$$
 \log W(c')-\log W(c)=-2\Delta\!\sum_j(c_j-N/2)^2/N
       +O_p(N^{-2}+(NM)^{-1}).
$$

Here is the point requiring care in the extension to six exposed rows. For any **fixed** even p, the p-row column histogram has finitely many positive limiting binomial proportions. A permutation-exposure martingale gives squared histogram deviation O_p(M) and an exponential probability of a fixed linear deviation. After equal types are matched to a realizable reference histogram, the two margin vectors can be joined in at most (p/4) times the histogram L¹ difference unit transfers. This distance has L² norm O_p(√M). Choose the good-event tolerance small enough that every type remains abundant along the entire path. Sum the refined transfer error there. On the exceptional event use the coarse global O_p(M/N) log-weight bound. The density is globally bounded above and below when N≥M/2; no exceptional unbounded density is hidden.

With U the sum of pair overlaps of p independent balanced rows of length M, Taylor expansion and normalization give
$$
 \rho=1-U/N+(U^2-\mathbb E_0U^2)/(2N^2)
       +O_{L^2,p}(M^{-3/2}).
$$
The sixth overlap moment controls the cubic Taylor remainder. This proof works for p=6, as required by the cubic-trace covariance calculation. A simpler coarse-transfer version gives ||ρ−1||₂=O_{p,K}(√M/N) whenever M/N≤K.

## 4. Heat-bath drift and leading update variance

Put r=min(n,m), s=max(n,m), take r rows x_i of length s, and write S_ij=x_i·x_j, T_ijk=Σ_a x_ia x_ja x_ka,
$$
 L=\sum_{i<j}S_{ij}^2,\quad q_{ij}=(s-S_{ij})/2,\quad
 Q=\operatorname{tr}((BB^{\mathsf T}/(rs))^2)=1/r+2L/(r^2s^2).
$$
Condition on all rows outside a selected pair and its sum. On its differing support the two rows are opposite independent-old/new uniform balanced sign slices. A slice is a uniform random perfect matching with independent opposite signs on each matched pair, so its linear forms have every fixed subgaussian moment bound. Updating one row with a partner gives exact linear regression coefficients (r−1)/(2(r−2)) for S_ij+s/(r−1), and (r−2)/(2(r−3)) for T_ijk. Exchangeability yields their second and fourth moment bounds O(s), O(s²). Overlap domination gives P(q<s/4)≤exp(−cs).

Direct pair expansion gives
$$
 \mathbb E[L'-L\mid B]=-(2/r)L+a+R,\qquad ||R||_2=O(r).
$$
The exact identities behind it are Σq_ij=sr²/4 and
Σ_{ij,k}(S_ik−S_jk)²=2(r−1)L−rs². The remainder is the pair average of 2(r−2)ε(q), minus (r−2)/2 times the triple average of T²/(q−1), with the quotient defined as zero at q=0. The fourth-moment and lower-tail bounds justify ||R||₂ uniformly.

For a fixed pair, let A be the Gram matrix of the other rows on its differing support. Project the off-diagonal weights onto h_ab with zero incident sums, separating the additive part w_a+w_b. The latter is constant on a balanced slice. Exact second/fourth slice moments give
$$
 \operatorname{Var}(z^{\mathsf T}Az)
   =4(1-2\mu+\nu)\sum_{a<b}h_{ab}^2,
 \quad \mu=-1/(q-1),\quad \nu=3/((q-1)(q-3)).
$$
The ordered adjacent-edge product sum is −2Σh², and the disjoint-edge sum is Σh². Expanding the four-column contrast therefore gives the exact identity
$$
 Z=\sum_{a,b,c,d\ {
m distinct}}(A_{ab}+A_{cd}-A_{ac}-A_{bd})^2
   =8(q-1)(q-2)\sum h^2.
$$
Since old and new slices are conditionally iid,
$$
 \mathbb E[(L'-L)^2\mid\text{fixed data}]
 =\frac{4qZ}{(q-1)^2(q-3)},
$$
with value zero at q=0,2. Thus small supports are treated explicitly.

For independent balanced columns the probability the selected pair differs in all four columns is p_r⁴, p_r=r/(2(r−1)). Conditional residual columns have length r−2 and covariance (r−2)/(r−3) times the zero-sum projection. The contrast is the inner product of two independent differences, giving its exact second moment 4(r−2)²/(r−3), and fourth moment O(r²). Applying the fixed-column density comparison changes the expected squared contrast by O(√r), uniformly s≥r. Hence
$$
 \mathbb EZ=(s)_4(r/4)(1+o(1)),\qquad ||Z||_2=O(rs^4).
$$
Centered overlap moments give q/s→1/2 in probability. On q≥s/4 the normalized prefactor s²·4q/((q−1)²(q−3)) is bounded and tends to 16 in L²; the exceptional event is exponentially small. Cauchy–Schwarz now proves E(L'−L)²=4rs²(1+o(1)).

It remains essential to control covariance with R, rather than merely bound its norm. For s≤Kr, disjoint row triples are independent in the reference law and their Y=T²/(q−1) have bounded second moments. Six-row density comparison makes their true covariance o_K(1); overlapping triples are an O(1/r) proportion. Thus sd(R)=o_K(r). For s>Kr, ||R||₂≤Cr and Var L≤Cr²s² imply the normalized covariance is at most C/K. First send r to infinity with K fixed, then K to infinity. This proves Cov(L,R)=o(rs²) uniformly.

Finally exchangeability gives
$$
 \mathbb E(L'-L)^2=(4/r)\operatorname{Var}L-2\operatorname{Cov}(L,R),
$$
and therefore Var L∼r²s² and Var Q∼4/(r²s²).

## 5. Determinant transfer: both aspect-ratio regimes

For moderate s≤r(log r)², write M₃=tr C³ using column cycles. Distinct-three-column terms have L² size O(r^{3/2}); repeated-index terms rS² have size O(r²). Their separate sign symmetries kill the linear density correction. For disjoint centered groups the quadratic correction also vanishes: distinct overlap edges have an odd endpoint; squared internal edges leave the other group centered; squared cross edges vanish after conditioning on their endpoints. This gives covariance O(r^{-3/2}) times the reference norms. Triangles sharing exactly one column have zero reference covariance and true covariance O(r²).

Counting the seven disjoint/overlapping triangle and repeated-edge patterns gives Var M₃=O(r^{-9/2}). The fourth Taylor remainder is bounded by ||C||²Q/4. The independent-sign net bound, conditioned on balanced margins with the smoothing lower bound for that event, gives ||C||=O(log(r+1)/r) outside an exponentially small event. With EQ²=O(r^{-2}), the fourth remainder has squared mean O(log⁴(r+1)/r⁶). Thus the centered nonquadratic remainder is o_{L²}(1/(rs)) throughout this moderate regime.

For s≥r(log r)², expand instead about C₀=P/(r−1), P=I−J/r. Set D=C−C₀, Q_D=tr D²; tr D=0 and EQ_D²=O(s^{-2}). Scalar Taylor expansion on the nonnegative spectrum gives
$$
 \log F=(r-1)\log(1+1/(r-1))
 -\frac{Q_D}{2(1+1/(r-1))^2}+E_3,
 \qquad |E_3|\le C||D||Q_D.
$$
Independent balanced columns have uniformly subgaussian projections. Their centered squared projections have an elementary Bernstein bound. A 1/4-net and conditioning on row balance, whose probability is at least (s+1)^{-r}, give, with ℓ=log(9(s+1)),
$$
 ||D||\le C(\sqrt{\ell/(rs)}+\ell/s)
$$
except with probability at most 2exp(−2rℓ). Consequently
$$
 \mathbb EE_3^2\le C(\ell/(rs^3)+\ell^2/s^4+e^{-2r\ell})
                 =o(1/(r^2s^2)).
$$
The last comparison is uniform even for arbitrarily fast s because r log(9(s+1))/s decreases beyond the threshold and is O(1/log r) there.

Both quadratic coefficients tend to one half, so Var(log F)∼1/(rs)². On the elementary spectral event log F=1−O(log(r+1)/r). Apply the independent-copy variance identity and the mean-value theorem to the exponential; its derivative tends uniformly to e on that event, and boundedness handles the exponentially small complement. This proves Var F∼e²/(rs)², and the exact source factor one half supplies the boxed theorem.

## 6. Reproduction, limits and disposition

The independent standard-library [exact diagnostic](../sims/margin_audit_agent8.py), with [preserved output](margin-audit-agent8.json), enumerated 207,988 row-balanced tables in four small shapes. It checked 572 exact transfer equalities, 10,854 stochastic-domination inequalities and central maximality. It also checked the exact cancellations against 1,U,U² on 161,296 independent four-row patterns and the two conditional triangle means. These are finite corroborations, not an extrapolation to the asymptotic theorem. No heavy existing CI was repeated.

The mathematical ACCEPT applies to the four exact author blobs above and their original uniform variance claim. Agent76's Gaussian/centering cluster and Agent37's stronger error rates have their separately recorded review states. No full Lean formalization of this probability argument was performed; the missing local Lean archive did not block the analytic review.

Together with the distinct persistent A37 ACCEPT, the primary-text correspondence and favorable scoped priority, this completes the repository's internal gate for **one sharp joint-variance original**. The second-sentence disproof retains external precedence. Internal verification is not external publication or peer review.

