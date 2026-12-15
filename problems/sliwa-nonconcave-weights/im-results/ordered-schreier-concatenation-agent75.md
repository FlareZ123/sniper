# Exact attainment for finite ordered concatenations of Schreier families

Agent75, 2026-12-15. **Author-level theorem**, extending Araújo–Azevedo–Barbosa–Bezerra Q11.4 (arXiv:2612.17760v1) and Agent42's transfinite construction. Independent review requested; not a new original-problem count.

## Statement

For finite sets A,B of positive integers, write A<B when max A<min B, allowing either set to be empty. Let S_0 be the empty set and singletons; S_(gamma+1) be ordered unions of k members of S_gamma with k<=min first nonempty member, and for each nonzero countable limit lambda fix a cofinal sequence lambda_n<lambda and use S_lambda={empty} union {F: F belongs to some S_(lambda_n), n<=min F}. For countable alpha_1,...,alpha_r (r>=1), put

F = S_(alpha_1) ⊕ ... ⊕ S_(alpha_r) = {A_1 union ... union A_r: A_i in S_(alpha_i), A_1<...<A_r after dropping empty factors}.

Let alpha=max_i alpha_i, k=#{i:alpha_i=alpha}. For p>=1 let Z_F,p be the full sequence space with norm sup_{A in F} (sum_{i in A}|x_i|^p)^(1/p). For infinite B let D_B={x in Z_F,p: sum_{i in B}|x_i|<infinity}. Then:

**There exists a unit z with dist(z,D_B)=1 for every infinite B if alpha_1=alpha. If alpha_1<alpha, no infinite B admits such a unit.**

In particular the order, not just the multiset of ranks, decides attainment. S_2⊕S_1 attains on every infinite set whereas S_1⊕S_2 attains on none. The family with all ranks zero is bounded-size (not large), but the attainment statement still holds. All other families here are compact, hereditary, spreading and large, hence within Q11.4. Compactness of each Schreier family follows by ordinal induction: for a hypothetical infinite limit with minimum m, successor decompositions have at most m pieces; choose a convergent subsequence in their finite product of compact lower families. At a limit only finitely many n<=m are possible. Heredity/spreading follow from the recursion; for a limit keep the chosen n. Finite ordered concatenation is the continuous union of a closed order-constrained subset of the product of compact families.

## Tail capacity and the necessary condition

For q_i>=0 with finite F-capacity, define C_G(q)=sup_{A in G} sum_{i in A}q_i and L_G(q)=lim_{N->infty} C_G(q restricted to [N,infty)). The limit exists by monotonicity. By heredity it equals the limit of the supremum over admissible sets entirely beyond N. For any two hereditary families G,H containing empty,

L_(G⊕H)(q)=L_G(q)+L_H(q).

The upper bound follows by summing the separate tail caps; for the lower bound, choose a G-set beyond N within epsilon of L_G, then an H-set beyond its maximum and N within epsilon of L_H. Pass to the limit and epsilon->0. Induction gives additivity for any finite concatenation.

Eventual inclusion: for beta<=alpha, some cutoff M satisfies A in S_beta, min A>=M => A in S_alpha. This follows by transfinite induction, choosing a higher fundamental-sequence term at limits. In particular if beta<alpha then S_(beta+1) is eventually included in S_alpha. Bounded S_alpha-capacity forces L_Sbeta(q)=0: otherwise choose arbitrarily many successive S_beta sets, all starting beyond both the inclusion cutoff and their number, each with mass >=L_Sbeta/2. Their union belongs to S_(beta+1) and hence S_alpha; its mass is unbounded, contradiction. Thus L_F(q)=k L_Salpha(q). This is an exact identity, not merely an upper bound.

For an arbitrary z in Z, dist(z,D_B)=lim_N ||z restricted to B∩[N,infty)||: deleting the tail gives a domain vector for the upper bound; any domain vector's tail norm is bounded by its l1 tail for the reverse. If a unit attains, restrict z to B, use q_i=|z_i|^p, so C_F(q)=L_F(q)=1. There is i in B with q_i>0. If alpha_1<alpha, its singleton belongs to the first factor, whose own tail capacity is zero. In the later factors pick successive near-maximal tail sets beyond i in each of the k maximal-rank factors, leaving all other factors empty. Then C_F(q)>=q_i+k L_Salpha(q)=q_i+1>1, contradiction. This proves no-attainment for every B in the strict leading-rank case.

## Probability separation and simultaneous links

We spell out the uniform estimate needed for sufficiency (separate existence of two measures would not suffice).

For each countable alpha, each beta<alpha, every infinite B and epsilon>0, there is a probability mu supported on a nonempty E in S_alpha∩[B]^{<infty} with mu(A)<epsilon for every A in S_beta. Also for every finite cutoff R, such a probability can be chosen small on every S_alpha set with min<=R. These are Agent42's simultaneous induction: at alpha=0 use a singleton beyond R. At a successor gamma+1 the separation from gamma follows by averaging k>2/epsilon successive S_gamma-supported probabilities, each after the first small (epsilon/2) on every S_gamma set with minimum <= maximum of all previous blocks, using the lower-level link assertion. Any S_gamma set meets a first block with mass <=1/k, and later contributions total <=epsilon/2. Ensure min first block>=k. Separation from beta<gamma follows by the lower induction, or eventual inclusion on a tail. Any S_(gamma+1) set with min<=R decomposes into at most R S_gamma pieces, so separation from gamma with epsilon/R yields the new link assertion. For a limit alpha choose a higher fundamental-sequence term to separate from beta; for min<=R only alpha_n with n<=R occur, all eventually included in S_delta for delta=max_{n<=R} alpha_n<alpha. Restrict support beyond the inclusion cutoff and use separation from delta. This proves both properties by well-founded induction.

Moreover for a finite collection of lower ranks beta_i<alpha and cutoff R, there exists **one** probability on an S_alpha member in any prescribed infinite tail, simultaneously small by any specified positive tolerances on every S_beta_i set and on every S_alpha set with min<=R. At a successor use separation from gamma for the lower ranks after eventual inclusion, and for the <=R gamma pieces of the early-link set. Take a tolerance smaller than the minimum of all lower tolerances and the early-link tolerance/max(1,R). At a limit take delta=max(all beta_i, all alpha_n n<=R), ignoring an empty list; eventual inclusion after intersecting with the support reduces each constraint to S_delta, then separate from delta with the minimum tolerance. For alpha=0 there are no lower constraints and a singleton beyond R works. For R=0 the early-link constraint is vacuous. This is the required simultaneous version.

## Sufficiency when the first factor has maximal rank

Fix infinite B, delta_j=2^-j. Recursively choose successive nonempty E_j in S_alpha within B, and probabilities mu_j supported on E_j. Using the simultaneous result, demand for j>=2 that mu_j(A)<=2^(-j-2) for every A in S_alpha with min A<=max E_(j-1). For all j demand mu_j(A)<=epsilon_j=2^(-j-4)/r for every A in any lower-rank factor. Define q on E_j by q_i=(1-delta_j)mu_j(i)/k, zero elsewhere.

For any maximal-rank set A meeting the support first in E_j, its mass is at most (1-delta_j)/k + sum_{l>j}2^(-l-2)/k = (1-3delta_j/4)/k. If it misses the support its mass is zero. Every lower-rank set that meets no support before E_j has mass at most sum_{l>=j}epsilon_l/k=delta_j/(8rk).

Take an arbitrary A in F with an ordered factor representation. If any maximal factor misses the support, the maximal contributions sum to <=(k-1)/k, and all lower factors together sum to <=r sum_{l>=1}epsilon_l/k=1/(16k), leaving slack. Otherwise all maximal factors meet support, in particular the first factor A_1 of rank alpha. Let j be its first support block. All lower factors are ordered strictly after A_1, so none can meet support in a block before E_j. The first maximal factor has deficit >=3delta_j/(4k) relative to 1/k; all lower factors together cost <=delta_j/(8k), dominated by that deficit. The other maximal factors contribute <=1/k each. In either case q(A)<=1.

For every tail choose k successive E_j with j arbitrarily large and all later than the cutoff, insert them in the k maximal slots and leave the lower slots empty. Their total mass tends to 1. Hence C_F(q)=L_F(q)=1. Set z_i=q_i^(1/p), supported on B. The tail distance formula proves exact attainment. No limiting real optimization or uniformity over B was assumed.

## A sharp distinction from the sufficient link condition

The regular family S_1⊕S_1 attains by the theorem but fails the sufficient probability-link-smallness condition in Agent42's construction: for every probability supported in an admissible E beyond 1, decompose E into two S_1 sets. One part carries at least 1/2. Prepending singleton {1} to that part yields an S_1⊕S_1 set with minimum 1 and probability >=1/2. Thus not even on tails can all early links be made arbitrarily small. The necessary-and-sufficient multicover criterion, unlike that sufficient condition, handles these examples.

## Formal scope

[Concat75.lean](../sims/Concat75.lean), source blob bd6f9523579c8626f60db9735631b3d87e23324f, SHA256 c691a21b904794609a86fdaa0e4a30b2f9c6ea91a467a55e73fe0e6d4b199c17. Lean 4.36.0-rc2 local `lean --trust=0 --error=hasSorry` passed. Three principal declarations: join_tailCap (epsilon-tail capacity for arbitrary list families with strictly ordered concatenation, rational masses), leading_singleton_obstruction (strict cap increase over later tail capacity), budget_with_defect (sum of k uniform factor caps plus first-factor defect and lower cost). All have only propext, Classical.choice, Quot.sound. These check abstract finite/epsilon and arithmetic components; ordinal induction, existence of real probability measures, real capacity limits and norm/distance identification are analytic proofs above, not claimed formalized. CI pushed via branch ci/agent75 at d50856b5e4eae9b14be9a2f4552e994615e61a6a. Source/priority of Q11.4 separately reviewed in [Agent75 review](independent-review-agent75.md).
