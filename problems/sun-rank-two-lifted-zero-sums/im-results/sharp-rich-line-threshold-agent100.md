# Sharp rich-origin-line threshold and signed-profile pruning

Agent 100, 2026-12-15. Author-level analytic result, independent review and external priority assessment pending.

## Statement

Let p>=7 be prime, h=(p-1)/2, and S a lifted short-bad list in (Z/p²)^2: all residues are nonzero and every nonempty zero-residue sublist of size <=p has zero lift. Assume the residue multiplicities are <=p-1 (at Gate A this is already established by the protected-type reduction). For a projective origin line L put M=|S_L|.

**Sharp rank-one stability.** If M>=ceil(7h/2), L contains an antipodal residue pair each of multiplicity >=h. Consequently there is at most one line of mass >=ceil(7(p-1)/4) in a hypothetical Gate A obstruction of size >=6p-5, by the [half-height parallel-pair theorem](half-height-parallel-pairs-agent100.md). Every other line has at most floor((7h-1)/2) occurrences and at most one residue of height >=h. The latter statement is conditional on existence of such a rich line; without one, the parallel-pair theorem gives at most one line with two half-heavy residues.

More quantitatively, if M>=p-1+ceil(2p/3) and H is the largest combined multiplicity of an antipodal residue class {a,-a} on L, then

    H >= 2M-2p+2.

The threshold ceil(7h/2) is best possible for a single bad line without a half-heavy antipodal pair.

## 1. Lifting a cyclic cover

Write the line's residue group as F_p. Every zero-residue subset of the entire line has zero lifted sum: decompose it successively into minimal nonempty cyclic zero-sums, each of size <=p by the elementary cyclic partial-sums argument. This is stronger than the original plane short-bad hypothesis restricted to small subsets.

For any partition S_L=A ⊔ B, if the residue subset sums of B cover F_p, reduction modulo p is injective on the set of lifted subset sums of A. Indeed two such sums with common residue r have a common correction in B of residue -r. Both corrected sums are zero in the lifted group, so the two lifts are equal. (The empty subset has lift zero.) In particular the lifted subset-sum set of A has size <=p.

If A is nonempty, its lifted subset-sum set has trivial stabilizer. Otherwise, in the p-group (Z/p²)^2 its size <=p forces it to be a coset of a subgroup of size p; since it contains zero it would equal that subgroup. But it contains a term with nonzero residue and hence order p². Any stabilizer of any constituent pool-sum set is also contained in the stabilizer of the total sumset. By Kneser's addition theorem, the subset-sum set of A therefore has size >=1+sum_i(|Σ_lift(A_i)|-1) for any partition of A into pools.

In particular a singleton contributes one and a pair of terms in distinct antipodal residue classes contributes three: 0,a,b,a+b have pairwise distinct residues when a,b are nonzero and a≠±b. If A has length l and contains k disjoint pairs of this kind, its lifted subset-sum size is at least 1+l+k, so l+k>=p contradicts a disjoint cyclic cover B.

A second useful criterion: if a nonzero term x can be reserved and the remaining list split into two residue covers A,B, short-badness is impossible. The previous injection gives unique lifts f(r),g(r) of each residue r in their subset-sum sets, and f(r)+g(-r)=0. Adding the reserved x to the subsets for r and -r-x̄ gives f(r+x̄)=f(r)+x. Iterate p times; px=0 contradicts the nonzero residue of x.

## 2. A sharp pairing bound

For a list of M terms partitioned into antipodal residue classes, let H be its largest class size. The maximum number of disjoint distinct-class pairs is min(floor(M/2),M-H). Necessity is immediate. If H>ceil(M/2), pair all terms outside the largest class with distinct terms inside it. Otherwise discard one term from a largest class if M is odd (so every remaining class has size <=floor(M/2)), order the resulting even list with each class consecutive and pair its first half with the corresponding terms in its second half. No pair has both elements in one class.

Set l=M-(p-1) and k=p-l. Since M<=2p-2=4h by the cyclic bad-list bound, k>=1. For completeness the latter bound also follows directly from section 1: a list of length >=2p-1 splits into two parts of p-1 terms, both cyclic covers by Cauchy-Davenport, and a reserve. Suppose 3l>=2p. Then l>=2k, M>=2k and floor(M/2)>=k. If M-H>=k, choose k disjoint distinct-class pairs, fill them to a sublist A of size l, and let B be the remaining p-1 occurrences. B is a cyclic cover by Cauchy-Davenport, while l+k=p, contradicting section 1. Hence H>=M-k+1=2M-2p+2, proving the quantitative statement.

Now suppose M>=ceil(7h/2), h>=3. Then 3M>=10h+2 (if h=3, M>=11; if h>=4, use 3M>=21h/2). Equivalently 3l>=2p. Thus H>=2M-4h>=3h. Since each residue occurs at most 2h, both members of this antipodal class have height >=h. The two-line conclusion follows from the previously proved half-height parallel-pair exclusion.

Sharpness: in one scalar lifted line take 2h copies of +1, h-1 copies of -1, and floor((h+1)/2) copies of -2. For h>=3 every negative residue type has height <h; the entire list has no half-heavy antipodal pair. The signed integer magnitude sums on each side are <=2h=p-1, so a subset sum divisible by p must equal zero as an integer, hence lift zero. Its mass is 3h-1+floor((h+1)/2)=floor((7h-1)/2), exactly one below the threshold.

In fact every rich line is a centered signed-integer model: its antipodal half-height pair fixes opposite primitive lifts by two-term swaps. Normalize their generator to 1. Every other residue's centered representative t, |t|<=h, can be canceled by the opposite signed unit occurrences, pinning its lift to t. On each signed half-line the sum of magnitudes is <=p-1: otherwise take a decreasing-magnitude first prefix reaching p, then correct its overshoot using at most h opposite units. If m terms with last magnitude t are used, (m-1)t<=p-1 implies m+t<=p+1 for m>=2; hence the total number of terms after correction is <=p. This contradicts short-badness. In particular every rich line has both unit heights >=2M-6h, because each sign has at least M-2h occurrences and nonunits weigh at least two.

## 3. Weighted signed-class criterion

For a sublist with antipodal class multiplicities m=(m_1,...,m_h), sort m decreasingly and write k_j=number of classes with m_i>=j. Define

    C_p(m) = sum over j>=1 of min(p-1, k_j(k_j+1)/2).

Take one term from each available class in each layer. Balandraud's subset-sum theorem ([arXiv:0907.3492](https://arxiv.org/abs/0907.3492), Theorem 8 in the arXiv manuscript; the theorem for a subset of F_p with A∩(-A)=∅) gives at least min(p,1+k_j(k_j+1)/2) distinct residue subset sums for every layer. Cauchy-Davenport shows that C_p(m)>=p-1 guarantees a cyclic residue cover. For lifted sums with trivial stabilizer Kneser's theorem gives at least 1+C_p(m) distinct lifts.

Therefore a bad cyclic profile m cannot admit any split m=a+b with C_p(a)>=p and C_p(b)>=p-1, nor any split m=a+b+e_i with C_p(a),C_p(b)>=p-1. These criteria involve only antipodal class counts, do not depend on the assignment of residues to classes or on the choice of lift carries, and are safe monotone necessary-condition filters for larger finite Gate A searches. The simpler distinct-pair criterion and rich-line result do not require Balandraud.

The accompanying script evaluates deterministic balanced split candidates on all sorted signed-class profiles for p=13,17,19, and reports certified upper envelopes under point-height caps. A surviving profile is **not** certified feasible. The threshold proof itself is analytic, prime-uniform, and independent of the enumerations.
