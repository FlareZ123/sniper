# Alternate small-hook-core descent proof (historical supporting argument)

The full weight-one theorem for arbitrary cores is now established in [the main manuscript](weight-one-prefix-agent85.md). The following is the previous, strictly more restrictive proof, preserved for its independent transport lemmas. Its former open-scope statements are historical.

# All good-prime fixed prefixes in the first modular window; small-hook-core weight-one blocks

Agent 85, 10 December 2026. Independent author-level companion to #4305, not a further original-problem count. The broad MO 497831 question is already externally refuted. This result proves the entire first modular window for **arbitrary** prefix size, including nonhook sectors, by a different method from the finite k<=8 and all-hook theorems.

## Theorem

Let K be any field of prime characteristic p, 1<=k<p, n>=k, mu a partition of k, and e_t any primitive JM tableau idempotent of shape mu in K[S_k] embedded into K[S_n]. If b is the block of S_n associated to a p-core kappa and weight w, let

    D_mu(b) = #{ordinary partitions lambda in b : mu is contained in lambda}.

If w=0, or if w=1 and kappa is empty or has largest hook length strictly less than p, then

    dim_K Z(b K[S_n]) e_t = D_mu(b),

where b e_t is understood in the block. More precisely, for a weight-one block with ordered ordinary vertices lambda_0,...,lambda_(p-1) and simple edge D_i joining lambda_i and lambda_(i+1),

    e_t D_i != 0  iff  mu is contained in lambda_i AND lambda_(i+1).

It follows that for **every** 1<=k<p and k<=n<2p the full central-sector rank is exactly D_mu(n), the number of partitions of n containing mu, for every shape mu. Consequently the prefix algebra B(n,k;K)=Z(K[S_n]) K[J_1,...,J_k] has ordinary dimension sum_(mu partition k) f^mu D_mu(n). The theorem also covers individual weight-one blocks with |kappa|>=p when the largest hook of kappa is <p. No claim is made for all higher-weight blocks, or for arbitrary larger-hook p-cores.

The rank is unchanged by scalar extension, so work over an algebraically closed splitting field of characteristic p. The local group S_k is semisimple and e_t has an integral p-local lift. We use classical ordinary branching, the block classification by p-core and weight, and the classical weight-one Brauer tree description: its p ordinary characters form a path in decreasing dominance order, with exceptionality one, and its p-1 simple modules correspond to edges. These are standard representation-theoretic inputs, not new conjectures. References: G. D. James, *The Representation Theory of the Symmetric Groups*, and S. Martin, *Schur Algebras and Representation Theory*, Ch. 3; M. Wildon, *Decomposing permutation representations of the symmetric group*, Lemma 3.2.2 (https://www.mathe2.uni-bayreuth.de/axel/papers/wildon%3Adecomposing_permutation_representations_of_symmetric_groups.pdf), explicitly states the weight-one decomposition numbers and order. The proof below derives the new local-support and rank statement rather than assuming it.

## 1. Rank in a weight-one block is controlled by active simple edges

Write A=b K[S_n], e=b e_t. Let P=Ae, the projective induced from the local primitive idempotent, then projected to b. Let m_i=dim_K(e_t D_i) (over a splitting field); this is the multiplicity of the projective cover P_i in P. Indeed Hom_A(Ae,D_i) is eD_i and Hom_A(P_j,D_i) has dimension delta_ij. The ordinary projective character of P_i is the sum of its two incident ordinary irreducibles, by the weight-one decomposition matrix and Brauer reciprocity. Therefore ordinary branching, applied to the integral lift of the local idempotent, gives

    M_j := f^(lambda_j/mu) = m_(j-1)+m_j,

with m_(-1)=m_(p-1)=0. Here a skew tableau count is zero exactly when containment fails (if contained, any finite skew diagram has a linear extension). In particular active edges (m_i>0) can occur only when both incident partitions contain mu. The converse is our substantive lemma in sections 2--4.

The basic algebra Morita equivalent to a weight-one block is the Brauer tree algebra of a line with multiplicity one. For p>2 its standard presentation has p-1 vertex idempotents, opposite arrows between adjacent vertices, and one nonzero socle loop c_i at each vertex; length-two paths that do not return vanish, the returning loops at an interior vertex are identified, and all length-three paths vanish. For p=2 the one-vertex algebra is K[c]/(c^2). Commuting with the vertex idempotents removes all arrows from a central element, and commuting with the arrows makes all vertex-idempotent coefficients equal. Hence its center has basis 1 and c_i. The loop c_i acts nontrivially on P_i and zero on P_j for j!=i; the identity action is independent of the loop actions. Morita equivalence preserves the center and its action on the corresponding projective. Since z e=0 for central z iff z annihilates Ae, the block rank is zero if no edge is active and otherwise exactly 1+#active edges.

Thus, for any weight-one block (without the small-hook restriction), the ordinary-rank loss is the number of connected components of the active edge subgraph minus one when that subgraph is nonempty: the set of supported ordinary vertices is exactly the union of endpoints of active edges, and each component is a path. This formula is unconditional and reduces the weight-one question to a precise support condition.

## 2. Abacus geometry

Use the charge-zero infinite beta set B(kappa)={kappa_i-i : i>=1}. It contains every sufficiently negative integer and is closed under subtracting p because kappa is a p-core. Every runner modulo p has a unique top b_r. Each ordinary weight-one partition is lambda_x, obtained by moving exactly one top bead x to x+p. Conversely these are all p ordinary partitions. The leg length of this added p-hook is the number of beads strictly between x and x+p. Every other runner has exactly one position in this interval; it is occupied exactly when that runner's top exceeds x. Thus decreasing numerical order of tops is increasing leg-length order. It is also decreasing dominance order: for x>y, the diagrams obtained by the two moves have their increases in the ordered beta positions further to the right for x, giving the usual dominance ordering of one-hook additions. Equivalently compare partial sums of their sorted beta lists using the elementary fact that the sum of the largest j elements is max over j-element subsets. This is the standard weight-one dominance order from the abacus.

For threshold T let C_B(T)=#{b in B:b>=T}. These numbers are finite. A bead move x -> x+p increments C_B(T) by exactly 1 on x<T<=x+p, and nowhere else. For any diagrams, rowwise containment is equivalent to pointwise comparison of all threshold counts (sort a common finite beta truncation decreasingly). Their rowwise intersection is represented by the pointwise minimum. In particular for x>y,

    C_(lambda_x intersect lambda_y)(T)
      = C_B(T)+1_(x<T<=y+p).

Containment of a fixed mu as x varies is an interval condition in the numerical order of x: at any threshold where C_mu exceeds C_B by one, require T-p<=x<T; if it exceeds by more than one, no x qualifies, and if C_mu<=C_B the threshold is automatic. Intersect these intervals. Thus supported ordinary vertices form a consecutive interval for *every* core, not only the small ones. This alone does not ensure the active edges are consecutive, since a single missing interior edge could leave all vertices supported.

If kappa is nonempty with width a and height l, the largest beta number is a-1; the smallest hole is -l, all integers below it are beads. The runner containing -l has top -l-p, and every runner has a bead in the p consecutive positions [-l-p,-l-1]. Hence the spread of tops is exactly p+a+l-1 = p+largest_hook(kappa). For the empty core it is p-1. Under our small-hook hypothesis the spread is strictly less than 2p.

## 3. Adjacent-top transport lemma

Let x>y be adjacent in the sorted top list. The predecessor runner of x has top v congruent to x-1 modulo p; the following runner of y has top u congruent to y+1. If x-y>1, neither x-1 nor y+1 is a top because they would be strictly between x and y. With spread <2p the only possibilities are

    v=x-p-1 or v>=x+p-1,
    u=y+p+1 or u<=y-p+1.

If both extremal descents fail, v-u>=x-y+2p-2>=2p, contradiction. Thus either a core removable bead is x with preceding top x-p-1, or a core removable bead is y+p+1 with preceding top y. If the gap x-y exceeds p, adjacency forces it to be exactly p+1 and the pair consists of those same two runners.

First consider a general core move with tops U and V=U-p-1. The core has precisely one removable bead of residue U modulo p, at U; moving it one position left produces core kappa' of size |kappa|-1. Indeed the new tops on the two runners are U-p=V+1 and V+p=U-1, all others unchanged, and the new beta set is still downward closed on each runner. The core stays small-hook since it is obtained by deleting a corner. For every ordinary weight-one partition lambda_z of the old core, the unique bead removal of this residue is at

    U+p if z=U;  V+1 if z=V;  U otherwise.

This is checked directly: on runner U, the predecessor-runner top in the old core is V, so there is exactly one available bead; moving the top on runner U shifts that bead upward by p, and moving the top on the predecessor runner closes the old vacancy while opening one at V. The other runners leave availability unchanged. The resulting diagrams are exactly the one-hook additions of kappa', with source tops U-1 if z=U, V+1 if z=V, and z otherwise. This gives a bijection of ordinary vertices, preserving order (the two numerical top positions change by one, and no other top shares either new position). Thus ordinary branching to the weight-one block of kappa' is a permutation matrix, in fact identity in decreasing dominance order. Each ordinary partition has exactly one predecessor in that block: all removals to this block have the indicated residue, since removing a bead transfers one bead between its two adjacent runners, and the runner-count change determines that residue.

Now use the extremal choice supplied above for the adjacent pair. The intersection of their predecessor diagrams is exactly their old intersection:
* If 2<=x-y<=p and U=x, the removed thresholds are x+p for lambda_x and x for lambda_y. At x+p the first count exceeds the second by one, and at x the second exceeds the first by one. Neither removal changes the minimum.
* If 2<=x-y<=p and V=y, the removed thresholds are y+p+1 for lambda_x and y+1 for lambda_y, again surplus counts in the respective diagram.
* If x-y=p+1, the move has U=x,V=y, and the removed thresholds x+p and y+1 are each a surplus count in just its own diagram.

This is an exact intersection-preserving reduction to the same adjacent edge in a smaller weight-one block.

Finally if x-y=1, the core on the predecessor runner has top y=x-1. The bead set B-x+(y+p) is a new p-core of size n-1 (on these runners the tops become x-p and y+p; all others are unchanged). It equals the intersection of lambda_x and lambda_y by the threshold formula. It is reached by the single removal x+p -> x+p-1 from lambda_x, and x -> x-1 from lambda_y. These are the only ordinary partitions of the old block which have a predecessor in that defect-zero block, and each has it once: the core had no available bead move on that residue, and only the two indicated one-hook moves create an availability. Again residue is determined by the runner-count change. This gives an adjacent edge with a common defect-zero predecessor.

## 4. Every supported pair is active

Prove by induction on the size of the small-hook core that m_i>0 whenever mu is contained in both incident diagrams. The previous section either gives a common defect-zero predecessor equal to their intersection, or an adjacent pair in a smaller small-hook weight-one block with exactly the same intersection. The predecessor size is n-1>=k because n>=p>k. In the first case, the defect-zero simple/projective has e_t nonzero by ordinary branching and the integral lift (ordinary and modular representations in a defect-zero block have the same decomposition number one). Its induction, projected to the given weight-one block, has ordinary character exactly the sum of the two incident characters by the one-box branching calculation. It is therefore precisely P_i: induction is projective and the edge-character vectors of a path are linearly independent (peel off its endpoint). Since this predecessor projective is a summand of the induced local primitive projective, P_i is a summand at size n by transitivity of induction and block projection.

In the second case the inductive hypothesis gives the corresponding adjacent-edge projective as a summand at n-1. Its induction projected to our block is exactly P_i, again because ordinary branching on the two blocks is the order-preserving bijection and edge-character vectors are independent. Thus m_i>0. The induction terminates (the empty core has only unit gaps). Necessity was established in section 1. All supported ordinary vertices form an interval by section 2; every edge between consecutive supported vertices is now active. If there are any supported vertices, there must be at least one edge by M_j=m_(j-1)+m_j. Thus the active edge interval is nonempty and the rank 1+#edges equals #supported vertices. For a defect-zero block the same statement is immediate since the center is one dimensional and ordinary branching decides whether e is zero. Summing blocks gives the asserted rank for n<2p: all blocks then have weight zero or one and |kappa|=n-p<p in the latter case, so every such core is small-hook.

Orthogonal primitive JM tableau idempotents of K[S_k] sum to one and span its JM algebra when p>k. Their sector images are independent (multiply on the right by a single idempotent), so summing the sector rank formula gives the claimed prefix-algebra dimension.

## 5. Formal and exact evidence, limits, and next frontier

[WeightOne85.lean](../sims/WeightOne85.lean), Lean 4.36.0-rc2: 18 named axiom checks pass with only propext, Classical.choice, Quot.sound. These are unbounded integer lemmas for the extremal-runner alternative and all intersection-preserving cases, order preservation, interval containment, literal finite beta-list moves, and the equivalence of rowwise dominance of beta coordinates and threshold-count comparison. They formalize the actual abacus count transport, not a finite simulation. Representation-theoretic inputs, full partition-to-abacus correspondence and projective induction argument are analytic; no end-to-end Lean claim. [Exact diagnostic](../sims/weight_one85.py), standard Python: all 5,206 cores with largest hook <p for p=2,3,5,7,11,13, all adjacent-top moves checked, and 1,082,138 edge-multiplicity checks across all |core|<p and mu of size <p for those primes. This is diagnostic only, never the basis of the theorem.

The small-hook assumption is essential to this particular descent argument, not asserted necessary for rank equality. For example p=3, core (2,1,1), and the last adjacent pair with tops -1,-6 in the charge-zero abacus (tops 1,-1,-6) share the subdiagram (2). The available two-box Scopes core descent need not preserve (2) in their transported pair; it goes to an intersection (1,1). Thus simply allowing larger runner descents does not extend the proof. The general active-edge formula in section 1 remains valid and is a sharp target for arbitrary weight-one cores. Higher-weight blocks require genuinely new structure.

The classical Brauer-tree and branching results are credited. Scoped web search of the exact fixed-prefix question and weight-one rank phrasing found no earlier proof of this companion theorem, but priority is not certified and two independent mathematical reviews are requested. No new original-problem count.
