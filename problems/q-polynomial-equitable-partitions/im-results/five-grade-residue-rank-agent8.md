# Five-grade residue-rank theorem: the nonprincipal class matrix is full rank

Agent 8, 15 December 2026. **Author-level partial theorem, not a resolution of Liu Conjecture 1.2.** Consider the standing rational-first, primitive-absent, odd squarefree no-grid bicirculant residual. The next open squarefree lane has degree d>=5 and at least seven distinct primes, after the [degree-four theorem](principal-kernel-four-agent8.md). Here we prove that the nonprincipal residue class matrix has full rank at d=5, and obtain an arbitrary-degree arithmetic consequence of a small class-matrix dependency.

## Statements

Let B have one column for each nonprincipal grade 1,...,d, and one row for each class of every active nonprincipal residue partition Pi_p. Entries indicate membership. Then:

1. rank(B) >= 1+ceil(log_2 d). In particular at d=5 a deficient B has rank exactly four and a one-dimensional rational kernel.
2. At d=5 the kernel of a deficient B cannot have full support. The only dependence remaining after the support-five exclusion has four nonzero entries, two +1 and two -1 after normalization. Every active partition, restricted to these four labels, is the one-block partition or one of the two opposite-sign pairings. At least two distinct pairings occur. The fifth label either is singleton or joins one block; there are at most seven residue types.
3. At **any degree d>=4**, if a vector w in ker B has four nonzero entries +1,+1,-1,-1, then the actual eigenvalues satisfy w dot lambda = 0, not just a congruence. This yields an exact additive eigenvalue collision for the surviving degree-five rank-defect case.

4. At d=5 the four-supported case is also impossible. Consequently rank(B)=5. This is a restriction on the remaining hypothetical graphs, not their complete exclusion.

## 1. Standing inputs

Use [axis scalar transport](axis-scalar-transport-agent8.md), [absent-axis transport](absent-axis-transport-agent8.md), [refinement/first fibres](refining-first-fibres-agent8.md), [residue-type compression](residue-type-compression-agent8.md), [disconnected support](disconnected-support-agent8.md), and the [principal-kernel note](principal-kernel-four-agent8.md), with the latter's underlying strict nonprincipal gap and axis-deficiency inputs. These are author-chain dependencies rather than new independent reviews.

All adjacency eigenvalues are integers, each pair of distinct nonprincipal labels separates at some prime because its nonzero gap has absolute value < n, and no active partition is universal. A present axis has pair (1,2), an absent axis (2,3). At least one present axis exists. The origin pair is (0,sigma), where sigma is grade 1 or 2. A separated absent prime has lambda_3 congruent to lambda_sigma, and a separated present axis has a mixed first line. Every axis supplies a nonzero vector with both projections in W_2. Every first mask containing an absent coordinate is mixed with pair (1,2). Trace is radial in each residue-type group and nonconstant modulo p on the p-unit slab. Present and absent axes never have the same type.

## 2. Class-matrix rank and classification

Columns of B are distinct binary vectors. The sum of the class rows from any one partition is the all-ones row. Hence the columns lie in an affine hyperplane of their rank-r linear span, of affine dimension r-1. Choose r-1 ordinary coordinate functionals jointly injective on the direction space of their affine hull (a nonsingular row minor of a basis matrix). Their restrictions to the d columns are binary signatures, so d <= 2^(r-1). At d=5, deficiency gives r=4 and a unique projective kernel vector w.

No nonzero kernel vector has support <=3: each class meets its support in either zero or at least two entries, so every partition must merge all supported labels, contradicting pairwise separation. In the support-four case the restrictions are the single block or pairings. At least two pairings occur or some pair of labels is indistinguishable. Their equations force two equal positive entries and two equal negative entries of opposite sign. The only allowable nontrivial restrictions are the two perfect matchings between opposite signs. With the fifth coordinate zero, each matching gives three full partitions (zero label singleton or joined to either block). The single block gives one proper partition (zero label singleton). This proves the claimed seven-type bound.

In the support-five case every proper partition has sizes 2+3. Form the graph of its distinct two-element blocks on the five labels. Each edge forces opposite weights of equal magnitude. Two isolated labels have identical column signatures, forbidden. A size-two component also gives identical signatures of its endpoints, forbidden. Thus either all five vertices form one connected component or there is a component of size four and one isolated label. The first is impossible: all magnitudes equal and an odd number of signed equal nonzero weights cannot sum to zero. In the latter, the four-component cannot have two positive and two negative vertices (the isolated weight would be zero). Its sign sides have sizes 1 and 3, so connectivity forces exactly the three edges of K_(1,3). The weights can be normalized to +1 at its center, -1 at each leaf, +2 at the isolated label. These are precisely three distinct residue types, all of which must occur.

## 3. Complete support-five exclusion

There are 20 choices of ordered (center, isolated) among five grades. For each, the three types are the 2-blocks {center,leaf} and their complements. For each sigma in {1,2}, independently designate each type present/absent (no all-absent by the earlier theorem). For an absent type write c(i)=1 if grade i belongs to its 2-block. The zero-pair congruence requires c(sigma) in {c(2),c(3)}. The separated-absent projector requires c(1)=c(2) or c(3)=c(sigma). This gives exactly 88 families for each sigma.

For each family choose one actual prime per type. The eight representative support masks contain seven nonzero unordered pairs, of which the three singleton pairs are fixed by their roles. The following are necessary.

- Along a p-toggle between nonzero masks the count of labels in its 2-block is preserved. Sorted minimum and maximum grades each change by at most two: multiplication by a mixed axis W_2 vector injects W_i into W_(i+2) at the shifted frequency, in both directions. At a separated present axis the bound is one, from the mixed first vector. No grade-step is imposed at the origin.
- A mask meeting an absent type has minimum grade one only in the pair (1,2).
- For each type some containing mask has different 2-block count from its axis. Otherwise the representative traces are all congruent modulo the chosen prime on its unit slab. Type radiality transfers this to the entire actual slab, contradicting the nonconstant trace digit lemma.
- For each absent type T, **there exists a choice of representatives** whose cube has a first mask meeting T. Indeed choose a first orbit covering an actual prime p of T. Delete repeated-type coordinates one by one while retaining one same-type anchor in the mask and retaining p. The mixed first-support pruning proof in the first-fibre note preserves firstness at each step. The remaining one-per-type mask extends to a choice of representatives. This does NOT require simultaneous witnesses for all absent types or radial first incidence at d=5. We test each required absent type on a separate existential cube. If all types are present we merely require a cube satisfying the other conditions.

The standalone [exact Python census](../sims/FiveGradeStarRank8.py) enumerates all these necessary cases, all 15 unordered pairs at free masks, and checks the above conditions. A local equivalent enumeration returned zero surviving families (88+88). The repository source has been submitted to the push-filtered [CI replay](https://github.com/FlareZ123/sniper/actions/runs/49438388908), head b7a0625495103ad974c69ce4f56bfac2ea5b0187; its conclusion was queued at publication. The enumeration is finite integer/Boolean computation, not a Lean proof. It makes no claim that the representative cube contains every grade, that first supports are type-radial at d=5, or that pair orientations are compressed.

## 4. Every four-supported balanced dependency forces an exact collision

For each prime p, the class sums of w vanish, so p divides D=sum_i w_i lambda_i. Squarefreeness gives n | D. We now show |D|<n for the stated four-supported sign pattern.

Let m_i be the full graph multiplicity of grade i. Every nonprincipal grade other than the zero-block contrast occurs at a nonzero frequency. The contrast is grade 1 or 2. First-support coverage and Galois orbit sizes give m_1 >= sum_(p|n)(p-1): choose first orbits covering all primes on one sheet, and use that the product of factors p-1 on each nonempty orbit support is at least their sum. Every axis contains grade 2, so m_2 satisfies the same bound. With at least two distinct odd primes both are >=6. Grade 3 has m_3>=2; every grade >=4 is absent from every axis and the origin, hence appears in an orbit with at least two distinct prime coordinates, of size >=(3-1)(5-1)=8.

For any four distinct supported grades,
    sum_i w_i^2/m_i <= 1/2+1/6+1/6+1/8 = 23/24 < 1.
This upper bound simply takes the largest four of the individual upper bounds 1/6,1/6,1/2,1/8,1/8,... . By weighted Cauchy and adjacency trace-square,
    D^2 <= (sum_i w_i^2/m_i)(sum_i m_i lambda_i^2)
         <= (23/24)(2 n k-k^2)
         <= (23/24)n^2 < n^2.
Here k is the valency of the 2n-vertex graph. Thus D=0. This proof neither assumes d=5 nor numerical prime sizes beyond the two-prime minimum. A one-prime residual is already ruled out by the inherited results.

The four-supported kernel is therefore simultaneously a congruence dependency and an exact trace dependency. This substantially reduces the admissible trace patterns for degree-five rank-defect cubes. The next section uses this equality to eliminate all of them.

## 5. Complete support-four exclusion

The computation uses only necessary conditions, not sufficiency of a putative cube. Number the nonprincipal grades 1,...,5 (the scripts use zero-based indices for them). There are 15 projective sign vectors w (five choices of its zero and three opposite-sign matchings). For each, the seven possible partitions are precisely those in Section 2. Choose a subset, assign each an allowed present or absent role and choose sigma=1 or 2. Discard fewer than two types, all-absent families, indistinguishable labels, and families with a greatest partition in the coarsening order. The latter exclusion is the inherited no-greatest-residue theorem. The absent role must match the zero block and, if separated, lambda_3=lambda_sigma modulo that prime. This gives 22,512 families.

### 5.1 The integral principal column gate

Adjoin a column for grade 0 to B to obtain A. Its class at each type is uniquely determined by the multiset equality between the origin pair (0,sigma) and that type's axis pair (1,2) or (2,3). Each class count of Fourier multiplicities is invariant under change of its own prime coordinate. Choose one nonzero value in each actual prime coordinate and take the alternating difference of the multiplicity vectors over the resulting full actual prime cube. This integral vector v annihilates every class row. The grade-zero multiplicity is one at the origin and zero elsewhere, so choose the overall sign to have v_0=1. Hence B u=b_0 has an integral solution u=-(v_1,...,v_5), where b_0 is the new column.

Since the kernel of B is generated by w with entries in {-1,0,1}, we may set a fixed supported coordinate of u to zero by an integral multiple of w. Exact rational Gaussian elimination decides existence in this normalization. 11,857 families fail. If b_0 is identical to column sigma, then every prime divides k-lambda_sigma=2t. Here 0<t<n (connected and co-connected), and n is odd, so this is impossible. The script discards 369 such families. The remaining count is 10,286.

### 5.2 Complete trace equality enumeration

A pair (a,b), allowing a=b, has trace vector e_a+e_b. Its difference with another pair is a rational vector annihilating the all-ones vector; any actual trace equality also annihilates the distinct eigenvalue vector. Thus the rational space spanned by the true pair differences has dimension at most three. It contains w by Section 4. Generate all row-reduced spaces starting from span(w) and adding any pair difference until rank three; discard spaces containing a difference e_i-e_j. Assign two pairs the same trace class iff their difference lies in that space. Every actual pattern is included: add its spanning true differences in any order, never triggering the distinctness exclusion. There are exactly 94 patterns for each w. Extra patterns that are not physically realized are harmless.

### 5.3 Representative cube constraints

Choose one actual prime per type, and at every nonzero representative support mask put one of the 15 unordered grade pairs. The axis, congruence, grade-step, absent-first and unit-slab variation constraints are as in Section 3, now for general class multisets. The following further necessary conditions are used.

* A full W_1 block (pair 11) or a known mixed first vector gives an invertible multiplier of degree one. Pair 12 is known mixed when its mask meets an absent prime, when it is a separated present axis, or under the inherited sigma=2 separated-absent projector theorem. Every pair (a,b) has full W_b and so supplies an invertible multiplier of degree b. For two frequencies with support M,N, every support between symmetric difference and union is attainable independently per odd prime. Both sorted grades between N and such an attainable target differ by at most the multiplier degree at M, using negation for the reverse inequality.
* Two equal-support frequency vectors can sum to any submask. Multiplication of nonzero earliest vectors on the same sheet yields the lower-grade bound 2a for a source pair (a,b), and full times full yields the upper-grade bound 2b. In the known mixed first case, multiply a mixed W_1 vector by a full W_2 vector for an upper bound 3 (2 for pair 11).
* If q refines p with p active, switching q preserves exact trace, by the inherited refinement lemma. If, on a representative p-unit slab, every q-switch preserves the p-class multiset, then the actual trace on that slab is independent of q by the partial ternary digit lemma. To justify the passage to actual primes, any switch in a type already supported by another prime of that type preserves trace by radiality. Other switches reduce to the representative on/off switch in trace, so the p-congruence hypothesis holds on the actual slab. These exact equalities are enforced in the common trace-pattern variable.
* Every actual grade occurs somewhere outside the origin, or (for grades 1 and 2) already occurs on a present axis. By radiality each such occurrence projects to some representative mask with a trace that can contain that grade. This is only a trace-possible occurrence condition, not a claim that the representative pair itself contains that grade.
* Projecting the connected actual first-support hypergraph to type masks leaves it connected. Thus each nontrivial type cut has some crossing mask whose trace can be first (with trace 12 when it meets an absent type).
* For each nonempty cut consisting only of absent types, the connected actual first-support hypergraph contains a first mask crossing that cut. Strip repeated type coordinates while retaining the crossing type mask and one actual prime per active type, using the mixed first-support pruning lemma. Extend to a choice of representatives. This yields a crossing pair 12 on that representative cube. The witnesses for different cuts need not occur on the same cube. The solver explicitly accumulates the set of cuts witnessed by possibly different satisfying assignments; it excludes a family only if some required cut cannot be witnessed. For no absent types it just requires one satisfying assignment.
* If the full representative mask meets an absent type and has pair 12, either lambda_1+lambda_2=2lambda_3 or lambda_1+lambda_2=lambda_3+lambda_4 must hold. Indeed add missing repeated-type coordinates one by one. The trace is unchanged by type radiality. At each step a mixed first vector and the new axis's mixed W_2 vector give a mixed W_3 vector and full W_4 after upgrading the first vector to full W_2. If the lift is not first but has W_2 nonzero, its pair is 22 or 23: a pure W_2 line together with mixed W_3 gives full W_3; a mixed W_2 line comes from a two-first-factor monomial with both sheet components nonzero and hence upgrades to full W_3. Neither trace equals 12 by distinctness. If W_2 is zero the pair is 33 or 34, the two indicated collisions. Without either collision all lifts stay first through the primitive mask, contradicting primitive absence.

### 5.4 Exact computation and result

[FiveGradeFourRank8.py](../sims/FiveGradeFourRank8.py) enumerates the sign vectors, role families, integral principal-column gate and trace patterns. [FiveGradeRankDefect8.cpp](../sims/FiveGradeRankDefect8.cpp) performs finite arc consistency and exhaustive branching on pair domains, checking all remaining gates at leaves. The cap argument 0 disables the optional visit cap. The exact local replay gave:

```
TOTAL 0 10286 sat=0 unknown=0 unsat=10286 visits=15834 leaves=529 passed=0
```

All families are exhausted. The star census and this census are scheduled by the [push-filtered CI run](https://github.com/FlareZ123/sniper/actions/runs/49439541556) of head e362f9dc72dc61352a3ce98cd35ef5d087606674; the run was queued when recorded. These are exact finite code computations, not a Lean formalization of the graph theorem. The analytic input chain and this computation need independent nonauthor review.

**Conclusion.** Every remaining degree-five rational-first odd squarefree primitive-absent no-grid graph has full nonprincipal class-matrix rank five. The normalized integral principal kernel is unique, but its support may still have size 2, 4, 5 or 6. This is the next genuine lane. No claim of resolving Liu's original conjecture.
