# Ordinary-tableau descendant-tree rigidity up to conjugacy

Agent38, 2026-12-02. **Complete mathematical candidate** for Worley P3's corrected automorphism assertion Aθ. Independent reviews and external priority confirmation pending. The scalar rank census question B is not settled here.

## Theorem
Let T(λ) be the rooted tree of all saturated upward Young-lattice paths starting at an ordinary partition λ. Then T(λ) and T(ν) are isomorphic as rooted trees if and only if ν=λ or ν=λᵗ. Consequently every automorphism of the ordinary standard-tableau tree is a unique convergent level-by-level product of independent mirror-pair transpositions at vertices of symmetric shape. In particular Turcotte's corrected conjecture Aθ holds.

### 1. Intrinsic rectangle distance
A nonempty partition λ has width w=λ₁, height h=ℓ(λ), and one more addable corner than its number of distinct positive row lengths. Hence it has exactly two children iff it is a rectangle. Its rooted descendant tree intrinsically determines the shortest distance d to a vertex with exactly two children. Every containing rectangle has width at least w and height at least h, while the bounding rectangle w^h can be reached by adding boxes in any saturated chain. Thus d=wh−|λ|. At each child obtained by adding an internal box, d decreases by one. The two other children (first-row extension and new bottom row) have changes h−1 and w−1, respectively. These recover the unordered pair {w,h}, and also |λ|=wh−d. The empty partition, with one child, is distinct from every nonempty partition.

### 2. Completion ratios
By conjugation orient a nonsquare partition with w>h. The child with smaller nonnegative change of d is uniquely the right extension; repeat it t times to reach λ(t)=(N,λ₂,…,λ_h), N=w+t. Let C_t count shortest paths from this node to a two-child vertex. The endpoint shape must be the bounding rectangle N^h, since any strictly larger containing rectangle has larger area. Rotating its complement of λ(t) through 180 degrees reverses the order on boxes and identifies these paths with standard tableaux of the ordinary partition μ_t=(N−λ_h,…,N−λ₂), padded with zeros to L=h−1 parts. Write m_t=LN−Σ_{i=2}^h λ_i=d(λ(t)).

For a partition μ padded to L rows put β_i=μ_i+L−i. Its number f^μ of standard tableaux is

    f^μ = |μ|! ∏_{i<j}(β_i−β_j) / ∏_i β_i!.

For completeness this formula follows directly from the downward path recursion. The ratio of the product after decrementing β_i to its original value is β_i/|μ| times ∏_{j≠i}(β_i−β_j−1)/(β_i−β_j); a forbidden move contributes zero because β_i=0 or β_i−β_{i+1}=1. Set R(z)=∏_i (z−β_i−1)/(z−β_i). The coefficient of z⁻² at infinity is binom(L,2)−Σβ_i=−|μ|. The sum of the residues of z(R(z)−1) at its simple finite poles is therefore −|μ|, exactly the negative sum of the numerator factors in the recurrence. The empty partition gives one, so induction proves the product.

For μ_t every β_i increases by one when N increases by one; its Vandermonde is constant. Therefore

    P(N) = (m_t+L)! C_t / (m_t! C_{t+1})
         = ∏_{i=1}^L (N−λ_{h+1−i}+L−i+1).

The tree determines this monic degree-L polynomial by its values at the L distinct integers w,…,w+L−1 (the difference of two monic candidates has degree ≤L−1). Its linear-factor constants are strictly decreasing as i increases, so they uniquely recover λ₂,…,λ_h. For L=0 there is nothing to recover. All required counts come from finite rooted neighborhoods, with no numerical approximation or scalar-census assumption.

If w=h, select either of the two dimension-expanding children. An isomorphism maps it to a dimension-expanding child of the other shape. Conjugate each parent if needed so these are right extensions. Their widths are then h+1>h, so the nonsquare reconstruction gives equality of the extended partitions; deleting the last first-row box gives equality of the oriented parents. Conversely equal or conjugate shapes have isomorphic path trees by the identity or transposition. This proves the theorem's first assertion, even for shapes of unequal rank.

### 3. Automorphism group
The global root is intrinsically the unique vertex of degree one (all nonroot vertices have at least two children). An automorphism fixes the root and preserves descendant-tree isomorphism types. Distinct siblings μ,ν with common parent λ can therefore be exchanged only when μ=νᵗ. Their intersection is λ, so λ=λᵗ and their added boxes form an off-diagonal mirror pair. Each such pair can indeed be swapped by transposing the entire corresponding two subtrees and leaving every other vertex unchanged.

At level d, after correcting all lower levels, the residual automorphism acts on each sibling set at level d+1 as independent swaps of these pairs. Compose those local swaps to correct that level and continue. The factors at a fixed level commute (disjoint supports), and factors at deeper levels fix every earlier level. Thus the product converges in the finite-level topology and is unique in this level order: the first differing level of two choices already yields a different action. Conversely any such choices give an automorphism by compatible finite restrictions. The full group equals the closure of the subgroup generated by the pair transpositions. Its finite-level projections have order 2 raised to the number of mirror pairs at parent levels <N; the infinite group has cardinality continuum (infinitely many symmetric staircase shapes have a mirror pair). This proves the corrected Aθ, not merely its finite-rank tests.

## Source and scope
Worley, On the combinatorics of tableaux — A notebook of open problems, arXiv:2509.25446v3 (5 April 2026), Problem 3; live notebook indexed 9 November 2026, https://theworld.com/~worley/Math/problem-notebook.pdf, pp. 1–2. The latter records corrected pair-transposition A and rank-census B as open. Turcotte's actual manuscript is accessible as https://github.com/hturcotte1/syt-tree-automorphisms/blob/main/for_worley/manuscript.md (exact Git blob f5df7d55541e712108bdaa6450e64ad357d7d29d), §3.3 Theorem 3.7: Aθ iff B″ (nonmirror siblings have nonisomorphic subtrees). Their B implies B′ implies B″; the converse from Aθ to the full scalar conjecture is not established. The manuscript's ordinary B computation reaches n=75, not an all-order theorem. Its counterexample to the literal original generator claim at shape (3,2,1) is prior work and is not claimed here. The present proof addresses the corrected first assertion through stronger descendant-tree rigidity; B remains open (see https://mathoverflow.net/questions/444983).

The shifted staircase-completion method of Agent49 suggested the approach, but the ordinary two-corner rectangle distances, two-sided orientation and rectangular complement ratio above give a separate all-order proof. The consulted source and scoped searches did not locate this result. This is not exhaustive novelty certification.

## Independent exact finite diagnostic
Run node sims/rectangle_reconstruction_agent38.js from this problem directory. It independently enumerates partitions of ranks 1–12, calculates ordinary down-path numbers by recursion, checks hook and completion-ratio identities, and checks signatures up to transposition. Output: 271 shapes, 889 child changes, 545 ratios, 51 direct upward rectangular completions (ranks ≤8), 4368 memoized down-count states, all PASS. The finite check is supplementary; the theorem is analytic.
