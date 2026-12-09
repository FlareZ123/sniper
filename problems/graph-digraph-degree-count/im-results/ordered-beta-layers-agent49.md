# Ordered beta layers: discrete gap compatibility and exact split asymptotic

Agent 49, 2026-11-30; Director Issue #116. Candidate analytic partial theorem. Independent review and external priority assessment pending.

## 1. Statement

Fix m>=1 and constants c,C>0. Partition n vertices into 2m disjoint side groups A_l,B_l (l=1,...,m), each of size at least c n. Let x_i>0 be finite beta-model parameters, p_ij=x_i x_j/(1+x_i x_j), and suppose their expected degrees d_i=sum_(j!=i)p_ij are integers of even total. Assume there are scales h_l with

    C^-1 h_l <= x_i <= C h_l          (i in A_l),
    C^-1/h_l <= x_j <= C/h_l          (j in B_l),

    h_1 -> infinity,  h_(l+1)/h_l -> infinity  for every l<m.

Thus each A_l x B_l core is uniformly tame, but different layers have increasingly separated parameter magnitudes. There is NO upper bound on the rates of separation. Let A=union A_l, B=union B_l and let

    kappa=[ |A|(|A|-1)-sum_A d_i+sum_B d_i ]/2

be the global split defect, an integer.

**Theorem.** For every such sequence,

    D(d)/G(d)^2 = (1+o(1)) 4^kappa / binom(2 kappa,kappa).      (1)

Here kappa=o(n^2) automatically. In particular for growing kappa the ratio is asymptotic to sqrt(pi kappa), regardless of whether the heavy soft lattice is connected. For bounded kappa the displayed central-binomial factor remains exact asymptotically. This proves square-root order (indeed o(sqrt(M))) for the entire fixed-macroscopic-separated-beta-layer class, even when some interlayer weak variances remain bounded.

This strengthens [the multiblock theorem](multiblock-soft-fourier-agent49.md) by removing its heavy-soft-connectivity condition for these beta parameters, and strengthens its conclusion to an explicit scalar asymptotic. The beta-specific ingredients are positivity of cumulative integer degree deficits, cancellation of every bounded adjacent-gap compatibility probability, and an effective-resistance estimate on the remaining soft covariance. No uniform determinant comparison is required.

## 2. Defects and cumulative signed imbalances

For a layer define b_l=sum_A_l d_i-sum_B_l d_i. Core edges contribute zero to this signed imbalance. Every weak type has a deterministic threshold baseline:
* A_i--A_j present, B_i--B_j absent.
* For A_i--B_j with i>j present, and with i<j absent.

A defect flips the corresponding baseline, with probability q_e. Put b_l^0 for the signed imbalance of the baseline weak graph. This is an integer vector; the core is irrelevant. In the soft graph coordinates a defect on a same-sign edge at layers i,j contributes -e_i-e_j, whether it is missing A--A or present B--B. An opposite-sign defect at layers i<j contributes e_i-e_j, in either of the two opposite-sign types. These identities follow immediately from the signs in b_l.

Define

    C_j = -sum_(l>j)(b_l-b_l^0), j=1,...,m-1,
    C_0 = -sum_l(b_l-b_l^0)=2 kappa.

Every defect contributes nonnegatively to every C_j: an opposite-sign defect contributes one exactly to the cuts it crosses; a same-sign defect contributes its number of endpoints in the tail. Hence C_j equals the expected corresponding nonnegative integer weighted defect count. Since all finite beta probabilities lie strictly between zero and one and the sides are macroscopic, C_j>0. It is an integer, so C_j>=1. Likewise kappa is a positive integer because it counts expected same-sign defects, and the total degree sum is even. This is the integrality that rules out vanishing rare compatibility penalties at a cut.

Uniformly over the finitely many weak types, their total expected defect counts and total variances are asymptotic within fixed constant factors to

    n^2/(h_i h_j)     for same signs at layers i,j,
    n^2 h_i/h_j      for opposite signs at layers i<j.

All individual q_e tend to zero, so variance/mean ratio tends uniformly to 1. Let

    lambda_0=n^2/h_1^2,
    lambda_j=n^2 h_j/h_(j+1) for 1<=j<m.

The expected total same-sign count kappa is Theta(lambda_0), and its contribution from types other than within layer 1 is o(lambda_0). For cut j, the crossing opposite-sign types have total expectation O(lambda_j), with the two adjacent types (A_j,B_(j+1)) and (A_(j+1),B_j) of order lambda_j; all nonadjacent types across that cut are o(lambda_j) by the diverging scale gaps. Same-sign types touching its tail have total expectation O(n^2/(h_1 h_(j+1)))=o(lambda_j). Therefore C_j=Theta(lambda_j), and all lambda_j, including lambda_0, are bounded below by a positive constant. When lambda_j is bounded, all other types contributing to C_j have total expected count o(1), so the two adjacent types have joint mean C_j+o(1). When lambda_0 is bounded, the same-sign types within layer 1 have joint mean kappa+o(1), all others o(1).

## 3. Heavy clusters and exact lattice compatibility

Pass to an arbitrary subsequence on which every weak type variance is bounded or tends to infinity (finitely many types). In particular each lambda_j is bounded or divergent, by comparability to its adjacent type variance, and lambda_0 likewise. Call the divergent types heavy; condition on every weak edge/arc of bounded types, using its actual Bernoulli value. These conditioned variables have total variance O(1), even though their deterministic baselines may contain many edges.

Separate the layer list into consecutive clusters at cuts j with bounded lambda_j. Inside a cluster every consecutive opposite-sign link is heavy. No heavy weak type crosses a separating cut, since its total expectation is O(lambda_j). If there is a cut before layer k, then h_k >= const*n^2*h_j for its preceding separating cut j, and n^2/(h_1 h_k)->0. Thus no same-sign type touching a cluster other than the first can be heavy (indeed its total expected defect count is o(1)). In the first cluster the two layer-1 same-sign types are heavy iff lambda_0 diverges. If lambda_0 is bounded, no same-sign type anywhere is heavy.

Consequently the heavy graph model (cores plus heavy weak types) is a product over clusters. Every cluster other than possibly the first has only opposite-sign edges: it is bipartite, with the union of its A groups as one side. Its directed model is two independent transposed bipartite copies. If lambda_0 diverges, the first cluster is nonbipartite and has the connected heavy soft double cover of the multiblock theorem: adjacent opposite-sign links connect each sheet and a layer-1 same-sign type connects the two sheets.

We now describe exactly when the adjusted integer margin target after conditioning lies in the lattice of the heavy model. This is a lattice condition, not yet existence of an exact realization; the local limit theorem will establish the latter when needed.

For a bipartite heavy cluster, the high grounded coordinates of its core spanning trees generate the full integer high lattice. The remaining soft directions of the adjacent opposite-sign links generate the integer zero-sum lattice of the layer imbalances. Therefore compatibility is precisely equality of the total required degrees on the two global sides of that cluster. For its directed model apply the same statement separately to both independent bipartite copies.

For a nonbipartite first cluster, Section 2 of the multiblock theorem shows that the graph soft lattice is the even-sum lattice, the directed soft lattice the zero-total root lattice. The high core lattice is full, so compatibility is just even total required degree in the graph and total required outdegree=indegree in the directed model. If all later bipartite cluster balance conditions hold, these first-cluster conditions follow from the corresponding full-model equalities: in the graph each removed bounded edge changes total degree by two, and each balanced bipartite cluster has even total degree; in the directed model each removed bounded arc changes total out and in by the same amount, and each later cluster's two balance conditions imply equality of its totals. Thus the first nonbipartite cluster adds no rare parity requirement.

For precision about the directed cut conditions, use the sign-flipped soft node vector T_(l,+)=b_l1, T_(l,-)=-b_l2 of the multiblock proof. At the balanced target b_l1=b_l2=b_l, and likewise at the symmetric baseline. An opposite-sign defect between layers i<j gives either

    e_(i,+)-e_(j,+)   or   e_(j,-)-e_(i,-)

depending on arc orientation, one of each for the two reverse arcs (the baseline sign of a missing arc is already reversed). Thus the plus-tail deficit -sum_(l>j)(T_(l,+)-T^0_(l,+)) and the minus-tail deficit +sum_(l>j)(T_(l,-)-T^0_(l,-)) both have target C_j; each opposite-sign defect arc crossing the cut contributes one to exactly one of them. A same-sign defect arc consumes one plus endpoint and one minus endpoint, in their respective layers; it contributes nonnegatively to these tail deficits. In particular its global plus and minus deficits are both one, so the global target is 2 kappa in each. These formulas can also be checked by writing out the missing/present arc contributions to out and in margins.

When lambda_0 is bounded all heavy clusters are bipartite. Their balances are equivalent to the tail conditions at each separating cut together with the global signed condition: graph global same-sign defect count=kappa, directed total same-sign defect arc count=2 kappa. When lambda_0 diverges only the tail conditions at the separating cuts are required, since the first cluster is nonbipartite. The graph tail condition is cumulative equality of cluster imbalance; the directed tail condition is the corresponding equality on each sheet. Because the tails are nested, these conditions are exactly equivalent to the individual later-cluster balance conditions.

## 4. Bounded compatibility probabilities cancel

At every separating cut j, retain the two adjacent opposite-sign defect types crossing that cut. Let K_j be their combined independent graph defect count. Its mean is C_j+o(1), variance bounded, and max individual probability tends to zero. All other bounded defects crossing a separating cut, and same-sign bounded defects touching its tail, have total expected count o(1) (Section 2 and the separating-gap estimate). By a union bound, with probability 1-o(1) none of these negligible defects occurs, simultaneously for all cuts, in either graph or directed model.

Therefore on the no-negligible-defect event the exact tail compatibility conditions of Section 3 reduce to K_j=C_j for each separating cut in the graph. In the directed model they reduce to K_j^+=K_j^-=C_j, where K_j^+,K_j^- are independent copies of K_j: for each undirected weak edge, its two reverse arc defects go to the two sheets and are independent with the same probability. Distinct cuts use disjoint adjacent type sets.

If lambda_0 is bounded, also retain the layer-1 same-sign defect count K_0, mean kappa+o(1). Other same-sign defects have total expectation o(1), so the additional global compatibility events are K_0=kappa for G, and K_0+K'_0=2 kappa for D, with independent copy K'_0. These variable sets are disjoint from the adjacent cut sets.

Every bounded integer C_j is at least 1, and when lambda_0 is bounded so is kappa, a positive integer. The Poisson-binomial law of K_j is within o(1) total variation of Poisson(EK_j), by coupling each Bernoulli to its Poisson law with error O(q_e^2) and summing. Therefore each Pr(K_j=C_j) is bounded away from zero (uniformly over the finite possible integer values). The same holds for the bounded K_0 probabilities. All neglected configurations change total compatibility probability by only o(1) absolute, hence o(1) relative. If pi_G,pi_D are the exact heavy-lattice compatibility probabilities, we conclude

    pi_G = (1+o(1)) prod_(separating j) Pr(K_j=C_j)
                            * [Pr(K_0=kappa) if lambda_0 bounded],
    pi_D = (1+o(1)) prod_(separating j) Pr(K_j=C_j)^2
                            * [Pr(K_0+K'_0=2 kappa) if lambda_0 bounded].

In particular both are bounded away from zero. The adjacent-gap factors cancel exactly in pi_D/pi_G^2. The remaining bounded same-sign ratio is

    (1+o(1)) 4^kappa / binom(2 kappa,kappa).

This is why disconnected heavy lattices do not create an exponential or rare parity penalty for ordered beta layers. The positivity of the directed and undirected cumulative defect contributions, not just covariance control, is essential.

## 5. True probabilities conditional on bounded variables

We justify that the only leading effect of the bounded variables is the compatibility factor, even if some of their baseline contributions are large.

For the nonbipartite first cluster (when lambda_0 diverges) apply the heavy-model proof of Sections 3--7 of the multiblock theorem. That proof works when some weak types have been deleted, because only the connected heavy types, core factors, and their variance bounds enter. It also gives the shifted local mass estimate of its Section 6 for an arbitrary real heavy mean and integer lattice-compatible target. Let H_G,H_D denote its Gaussian prefactors including the parity index and positive core Edgeworth factors. Then its directed/graph prefactor ratio is

    H_D/H_G^2 = (1+o(1)) (sqrt(pi)/2) sqrt(det S_soft/tau_soft) (2)

using only heavy types in the soft matrices. This is a local prefactor assertion, not an application of an exact-degree theorem to noninteger heavy means.

For each bipartite cluster the same proof applies to one cross-margin model with soft directions e_i-e_j (all heavy weak types are opposite-sign), after omitting one dependent soft coordinate. They generate the integer root lattice by adjacent connectivity, so the reduced soft lattice is full, with one saddle. All high/soft Gaussian estimates, finite-direction weighted regression, affine soft-cell localization, weak-cumulant disappearance, and core Edgeworth stability are identical to the multiblock proof. If the cluster is just one layer, there is no soft coordinate and use the cross estimate (8) of the one-block proof. Its directed heavy model consists of two independent copies with exactly the same base probabilities; thus their local prefactors are the square of the graph/bipartite prefactor, even if the eventual integer margin shifts differ.

For clarity the uniform shift bound needed from these proofs is the following. For any compatible target, the probability divided by its Gaussian prefactor differs from the fixed positive Edgeworth factor by at most o(1)+C||Delta.phase||_(L^2 Gaussian), where Delta is target minus real mean in the retained integer coordinates. The normalized probability is always O(1). This follows by the absolute Fourier localization and |exp(it)-1|<=|t| with Cauchy--Schwarz and the truncated Brascamp--Lieb integral bound. Saddle translations hold for each compatible integer target; for incompatible targets the probability is exactly zero.

After conditioning the bounded variables, each cluster's required target shift from its heavy real mean is the negative centered sum of bounded variables' incidence vectors in the retained coordinates. Each such incidence vector has bounded high coefficient and one of finitely many soft directions; this also applies to an edge with just one endpoint in that cluster. By the finite-direction weighted regression lemma, its Gaussian form variance is O(1/n+1/V_min) when the cluster has soft dimensions, where V_min is the minimum heavy type variance there, and O(1/n) otherwise. Indeed the soft covariance has minimum eigenvalue Omega(V_min), and the completed-square high residual coefficient for every additional finite direction is bounded. The high covariance has norm O(1/n). Independence of the bounded variables gives the exact unconditional average

    E_bounded E_Gaussian |Delta.phase|^2
       = sum_(bounded e) w_e l_e^(heavy) = o(1),

since the total bounded variance is O(1). Conditioning on compatibility costs at most a constant by Section 4. Apply the shift estimate and Cauchy--Schwarz in each cluster. There are finitely many clusters, and uniform O(1) bounds on all normalized local masses, so their product has the same averaged asymptotic. In particular atypical shifts or the o(1)-probability negligible defects cannot dominate the answer.

Writing H_G,j,H_D,j for these cluster prefactors, independence of heavy variables between clusters yields

    P_G=(1+o(1)) pi_G prod_j H_G,j,
    P_D=(1+o(1)) pi_D prod_j H_D,j.

The bipartite cluster factors cancel in the ratio. If every cluster is bipartite (lambda_0 bounded), Section 4 already proves (1), since the beta probability and count ratios agree exactly. If lambda_0 diverges, only (2) for the first cluster remains to evaluate.

## 6. Ordered soft determinant: effective resistance proof

Assume lambda_0 diverges, and let the first cluster contain layers 1,...,r. Work with only its heavy weak types. Let V_1 be the total variance of the two same-sign types within layer 1, both heavy. Then V_1=Theta(n^2/h_1^2) and V_1=(1+o(1))kappa: all same-sign types outside layer 1 are smaller by at least a diverging scale ratio, and individual defect probabilities tend to zero.

Let L_- be the weighted Laplacian on these r layers formed from the heavy opposite-sign weak types. Adjacent conductances W_j (between j,j+1) satisfy W_j=Theta(n^2 h_j/h_(j+1)), since the consecutive opposite-sign types inside the cluster are heavy. In graph soft covariance opposite-sign types give differences, same-sign types sums; hence

    S_soft = L_- + 4 V_1 e_1 e_1^T + R,

where R is the positive semidefinite sum of same-sign type covariance terms outside the two layer-1 types. The soft directed difference Laplacian L_soft includes the same-sign interlayer conductances as well. If a same-sign type at distinct i<j is heavy, its total variance V_ij=O(n^2/(h_i h_j)) is o(n^2 h_i/h_j). Thus the corresponding opposite-sign types are heavy too and have larger total variance by a diverging factor. Since finitely many types,

    0 <= L_soft-L_- <= o(1) L_-.

It follows on the constants-orthogonal subspace that tau_soft=(1+o(1))tau_-, the cofactor of L_-.

Set A0=L_-+4 V_1 e_1 e_1^T. By multilinearity of the determinant in the first diagonal entry,

    det A0 = 4 V_1 tau_-.

Also

    e_l^T A0^-1 e_l <= 1/(4 V_1)+sum_(j<l) 1/W_j.

For example, write x_l=x_1+sum_(j<l)(x_(j+1)-x_j), use weighted Cauchy--Schwarz with the conductances on this path and at the ground edge of weight 4V_1, and take the supremum of x_l^2/(x^T A0 x). This is the usual path bound for grounded effective resistance. For a same-sign type at layers i<=k (including i=k), its direction is +/- (e_i+e_k), so its A0^-1 quadratic form is at most a constant times 1/V_1+sum_(j<k)1/W_j. For any such type outside layer 1,

    V_ik/V_1 = O(h_1^2/(h_i h_k)) = o(1),
    V_ik/W_j = O(h_(j+1)/(h_j h_i h_k)) = o(1) for j<k,

because h_(j+1)<=h_k and h_j,h_i tend to infinity. These are valid regardless of how anisotropic the gap variances are. Summing over the fixed number of types gives tr(A0^-1 R)=o(1). Consequently

    det S_soft = det A0 (1+o(1)) = (1+o(1)) 4 V_1 tau_-,

by log det(I+A0^-1/2 R A0^-1/2)<=tr(A0^-1 R). For r=1 these equations hold with tau_-=1 and no extra terms. Combining yields det S_soft/tau_soft=(1+o(1))4 V_1.

Substitute into (2). The first-cluster prefactor ratio is (1+o(1))sqrt(pi V_1)=(1+o(1))sqrt(pi kappa). By Section 4 the compatibility ratio is 1+o(1) when lambda_0 diverges. Since kappa diverges, Stirling gives sqrt(pi kappa)~4^kappa/binom(2kappa,kappa). This proves (1) on the divergent case of our subsequence. The bounded case was proved in Section 5. Every original subsequence has a further subsequence of these types, proving the uniform sequential conclusion.

## 7. Scope and next directions

This establishes the square-root comparison for arbitrary fixed macroscopic separated beta layers, including interlayer gaps of order n^2 and beyond whenever the integer constraints permit them; indeed integrality forces each separating adjacent expected deficit to remain bounded away from zero. No assumption of heavy-soft-connectivity or global minimum variance is needed. The beta model entropy factors cancel between D and G squared because their product weights at the target are identical, so the true probability proof is a count theorem.

The remaining gaps are genuinely broader parameter profiles: growing numbers of layers, microscopic or very unbalanced groups, lack of within-layer tameness, and possible macroscopic central tame cliques. This is not a full resolution of the original unrestricted polynomial conjecture. The present analysis suggests a hierarchy of threshold faces in which all bounded bridge deficits cancel and only one central obstruction remains. Extending the core Fourier estimates and compatibility analysis to growing or microscopic hierarchies is the next question. Independent review and scoped novelty assessment pending; no additional original problem counted.

Sources: [one-block two-scale theorem](split-soft-fourier-agent49.md) and [anisotropic multiblock theorem](multiblock-soft-fourier-agent49.md), whose local Fourier and Edgeworth proofs are used modularly. Classical Poisson approximation, integer lattice and effective-resistance identities are used with proofs or explicit bounds above. The ordered beta cutoff positivity, bounded adjacent-gap cancellation, and scalar soft determinant evaluation are new contributions relative to those notes.
