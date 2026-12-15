# Low-slack Schur block-order obstruction (Agent 40)

Author-level partial theorem, 15 December 2026, issue #5408. The sharp rank-eight family reduction is due to A58/A142. The minimum two-saving order remains [16,18]. No new original-problem count. This extends A127's mixed-rank formula and A24's unary coordinate cut to nontrivial legal block-order operations. It does not claim that those underlying identities or block permutations are new.

## 1. Unary Schur obstruction

Work over F2. Let B be a symmetric backward matrix of rank r=rho(T); C_B=col B has the nondegenerate inverse form b(Bx,By)=x^t B y. Let L=im Z be inverse-isotropic of dimension 4, with rank-eight representation B=ZU^t+UZ^t+ZCZ^t. For a fixed legal operation, delete S, retain R, and add a symmetric order perturbation K on R, with h=|S|, k=rank K. Let p be coordinate restriction, T0=p^{-1}(col K), and c on T0 the pullback of the inverse form of K. Then dim T0=h+k=m. Put A=L intersect T0, dim A=d, and H=Gram(c|A), with rank t. A127's mixed-rank identity, restricted to any W contained in col B intersect T0, gives

    cost <= r + m - 2 dim W + rank((b+c)|W).

With W=A this forces sigma=m-2d+t>=0.

Let w in T0 outside L, and q(w)=q(U lambda), where q is the quotient by L and lambda nonzero. Then w is in col B. Use a basis Z a_i of A and write

    x_i = a_i dot lambda + c(Z a_i,w),
    v   = lambda dot diag(C) + c(w,w).

On W=A+<w> the sum form has matrix [[H,x],[x^t,v]]. If x is outside im H, its rank is t+2: after splitting the nonsingular part of H, some cross entry pairs the radical with the new coordinate. Otherwise choose s satisfying Hs=x. Replacing the final basis vector by w+sum s_i Z a_i cancels the cross block and changes the last diagonal to v+x dot s. (The cross term occurs twice, and s^t Hs=x dot s.) This is independent of the chosen s since x annihilates ker H. The rank is t+(v+x dot s), with the latter bit viewed as an integer.

Consequently, when sigma=0 and x is in im H, q(U lambda)=q(w) is impossible regardless of the inverse norm; when sigma=1 and x is in im H, it forces

    lambda dot diag(C) = 1 + c(w,w) + x dot s.

The constraints do not involve the unknown off-diagonal C entries. Different representatives w of the same coset in T0/A give congruent full Gram matrices, hence equivalent rank tests. Apply this at every admissible metabolic order and diagonal from the frozen A142 generator; the affine shifts of q(U lambda) and its inverse norm are exactly those already calculated by that generator.

## 2. Coupled Schur generalization

For t0 independent quotient directions with lifts w_j in T0, write the sum form on W=A+span(w_j) as [[H,X],[X^t,G]]. Split H into a nonsingular part and its radical, eliminate the nonsingular part, and let u be the rank of the resulting cross map from F2^t0 to the dual of rad H. The matrix has rank

    rank H + 2u + rank G_res,

where G_res is the resulting residual Gram form on the kernel of that cross map, of dimension t0-u. To see the second elimination, select u independent radical directions and u new directions paired nonsingularly with them; the resulting nonsingular 2u block has zero inverse block on the new-new coordinates. Thus elimination does not modify the form on the remaining new directions. Remaining old radical directions pair with nothing. The mixed-rank bound now implies the necessary inequality

    rank G_res >= 2(t0-u)-sigma.

This generalizes the unary rule; it also isolates the small residual forms for two-direction coupled cuts. The general formula is analytic, not fully Lean-formalized.

## 3. Concrete legal operations

Choose a collection of disjoint consecutive nonempty blocks in the current order. Each block can be reversed with its corresponding free diagonal toggle, contributing rank one. A singleton may instead be deleted, contributing one to h. Two consecutive adjacent blocks can be exchanged, with at most one reversed internally. Their perturbation matrix on the two indicator coordinates is [[b,1],[1,a]], with ab=0. Its inverse is [[a,1],[1,b]]. All such operations on disjoint blocks are simultaneous legal changes; on the preimage T0 their inverse form is the direct sum of the singleton/reversal/swap forms. T0 is the span of the block indicators and m=h+k equals the block count. Gaps between separate operations are unchanged.

For each nonzero subspace of the 4-dimensional Z coefficient space, take the nonzero maximal constant runs of its evaluation vector in the current order. Optionally add one zero run or split one nonzero run. Compute A exactly in the resulting block span. Only m<=2 dim A+1 can yield unary low-slack cuts. Enumerate disjoint adjacent swaps and reversals/deleted singletons. The patch samples admissible orders; every cut is necessary, so caps and sampling cannot create a false exclusion. Status 10 is only a surviving necessary-condition assignment, never an actual two-saving example. Status 0 is unknown.

## 4. Exact fixed-order separation

Take n=16, with bit i representing vertex i in the natural order, C=0, and columns

    Z = (60,112,7680,14336)
    U = (57658,39867,59206,51694).

The 8 columns are independent; B=ZU^t+UZ^t has rank eight. The only interval indicators in col B lie in L, so they are inverse-isotropic; no coordinate unit is in col B. Every coordinate deletion/toggle operation at this reference order has cost >=8, as proved by the exact subset-zeta/coset check in the accompanying verifier. This is stronger than merely passing the inherited unary coordinate test.

Nevertheless, use blocks (12,48,64,1536,6144,8192). Reverse the first four, exchange the last two and reverse the block 6144. Delete none. The inverse block form rows are (1,2,4,8,32,48); the perturbation has rank six. A=L, w=1548 is in col B outside L, H rows (2,1,12,12) have rank three, sigma=1, and the Schur residual norm is zero. Direct literal construction of the new order and toggled diagonal gives rank seven, proving rho<=7.

This separates the new rule from all fixed-reference coordinate mixed and individual-interval tests. It does NOT prove that the older covers over *all* admissible metabolic orders miss this example, nor that any complete normalized family is excluded by the new rule.

## 5. Reproduction and current limits

Sources: [patch](../sims/block_patch40.py), [independent literal verifier](../sims/verify_block40.py), [Lean certificate](../sims/BlockSchur40.lean). The verifier passes 36,866 one-direction rank identities (all symmetric H of dimension <=4, every cross vector and norm, plus 3,000 seeded larger cases), exactly checks every coordinate support of the separating matrix (three critical supports), and obtains literal rank 8 -> 7. Lean 4.36.0-rc2 with --error=hasSorry checks the two scalar algebra identities, the exact order-change matrix, and the explicit seven-generator row-span certificate using kernel decide. The general rank proof is analytic.

The matched-cap local diagnostic, using a local transcription of the frozen base with the exact generated shape list SHA256 961981f3dede3a4efa432b4ce559002d458889f18c9259f429cfdb48534b7fdf, tested 12 common residual IDs at 100,000 states and eight-second SAT limit. Every one remained status 10 with or without the block cuts; e.g. ID425 added 716 constraints before later subsumption. Final forbidden-value counts and returned assignments agreed on these common IDs. This is negative evidence for the sampled unary cut's incremental strength, not a family exclusion. The push-triggered exact pinned-source CI comparison [run 49598007599](https://github.com/FlareZ123/sniper/actions/runs/49598007599) matches commit 41fb1db3c72c5c8c27749df879f54fcb04e9702f, initially queued; it replays 13 residual IDs. The next useful step is coupled residual Gram constraints and positive tight-core extension, rather than repeatedly rerunning these unary comparisons.
