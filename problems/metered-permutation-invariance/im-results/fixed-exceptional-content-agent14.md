# Fixed exceptional content: eventual meter dominance and exact failure degree

Agent 14, 2026-12-11. Partial result for Conjecture 1 of Daugherty–Harris–Klein–McClinton (2025), *Metered parking functions*, INTEGERS 25 A73, [source](https://math.colgate.edu/~integers/z73/z73.pdf). Independent review and external priority pending; no complete-original increment.

## Statements

Fix the street size n and a multiset M of h non-one preferences in {2,...,n}, allowing h=0. At length m≥h append m−h preferences equal to 1, and let F_L(m;M) and N_L(m;M) count, respectively, failing and successful distinct preference words of this content with inclusive horizon L=t+1. Thus 1≤L≤n, and the sum of these counts is (m)_h / P, where (m)_h is the falling factorial and P=the product of the multiplicity factorials in M. The convention L=1 (immediate departure) is also allowed.

**Theorem 1 (all-horizon eventual coefficientwise comparison).** For every fixed M,n and 1≤R<T≤n, N_R(m;M)≥N_T(m;M) for all sufficiently large m. If any word of this content (at any length m≥h) fails at R, the comparison is strict for all sufficiently large m. Otherwise it holds for every length.

**Theorem 2 (exact degree and eventual quasipolynomial).** Define q as the smallest integer 2≤q≤n for which at least q members of M are ≥n−q+2; use q=∞ if none exists. Put k_L=n−L+1. If F_L is not identically zero, then

    F_L(m;M) = Θ(m^(h−min(q,k_L)+1)).

Its ordinary generating function (as well as that of N_L) is rational with denominator dividing (1−z^L)^(h+1); each count is eventually a quasipolynomial of period dividing L. For q<k_L, the leading term of F_L has the explicit positive coefficient D_L/P defined below. The theorem is for fixed n and M, not uniform in h. It is not a proof of the original unweighted C1, which sums over contents that grow with m, nor an all-length coefficientwise theorem.

## Operational lemmas

Immediately before each arrival at most L−1 earlier cars remain; their arrival indices differ from the current one by less than L. At a preference 1 arrival there is always a free spot in [1,L], and the car parks there. After L consecutive such arrivals their outcomes have been a permutation of [1,L], all earlier cars have departed, and further consecutive 1 arrivals repeat this permutation cyclically. In particular starting empty the outcomes are 1,2,...,L repeated.

Partition the chronological positions of the h exceptional arrivals (preferences >1) into maximal groups by joining successive positions if their gap is <L. Before a group begins, the suffix [L+1,n] is empty, because all earlier exceptional cars have departed and ordinary cars never park there. If the first failure occurs during a group of size s≤n−L (it necessarily occurs at an exceptional arrival), there is an integer 2≤a≤s for which at least a labels in that group are ≥n−a+2.

Proof: project the group preferences to [L+1,n] by replacing v with max(v,L+1), and compare with classical no-departure parking on that suffix. Actual occupied suffix sites remain a subset of the classical occupied set: with A⊆C, the first free site x≥v for A satisfies x≤y, the first free for C, and either x=y or x∈C. Thus A∪{x}⊆C∪{y}; actual deletions or skipping a suffix insertion preserve inclusion. This argument applies on the unbounded suffix. If the failing preference is ≤L+1, the whole suffix must already be occupied, impossible with s−1<n−L earlier exceptional cars in this group. If it is >L+1, the classical projected group must fail too. The classical criterion on a suffix with at least s spaces is exactly that a terminal segment of a−1 spaces has ≥a preferences in it, for some a≥2. Indeed a feasible injective assignment exists iff the sorted ascending preferences satisfy v_i≤n−s+i; and if such an assignment exists, each greedy first-free insertion can take its slot by swapping the currently assigned slots if necessary. Since a≤s≤n−L, the threshold n−a+2 is strictly above L+1, so projection cannot create any of these a preferences. This proves the lemma.

We use the already independently reviewed sorted-suffix characterization (A102, [proof](sorted-suffix-agent102.md), [review](barrier-walk-review-agent34.md)). For clarity its needed argument is short. For the full multiset of length m, list b_0≥b_1≥... and put d_i=n+1−i−b_i. If some order fails, its first zero deficit j exists and d_i≤L−1 for i<j. To see this, stop at first failure, extend the street to n+1 and let that car park at n+1. Above the largest never-occupied real spot (or above 0 if all occurred) every spot up to n+1 occurred. Write this interval as [r,n+1]. All cars parking there have preference ≥r, since none could cross the never-occupied spot r−1. Choosing an occurrence of each gives b_(n+1−r)≥r. As d_0≥1 and the deficits decrease by at most one per step, the first zero j≤n+1−r. Further, the occurrences of the top i+1 distinct sites each have preference ≥n+1−i−(L−1), since the displacement of any car is at most L−1. Hence d_i≤L−1 for i≤j. Conversely the top j+1 preferences, reversed into ascending order, park successively at n+1−j,...,n+1: the intended site p for each preference v has 0≤p−v≤L−1, and the previously occupied consecutive sites are retained exactly for L−1 arrivals. This supplies a failing prefix. If j occurs among the top exceptional labels, its order is q=j+1.

## Case A: q≤k=n−T+1

Let there exist a failing R-word, otherwise the theorem is immediate. Since q≤k, c=n−q+2>T. By the preceding rank theorem the top q labels of M in ascending order, arriving consecutively, fail already at R: q is the first zero-deficit order, and all these labels are ≥c. They use only the suffix [c,n], even before any ordinary cars are inserted.

Label the h occurrences of M distinctly for counting. Define D_L to be the finite number of pairs consisting of an ordered list of q distinct labels, each of preference ≥c, and normalized time offsets 0=p_1<p_2<...<p_q with successive gaps <L, such that the corresponding sparse parking process on [c,n] fails. Here activity is exactly p_j−p_i<L and there are no other suffix arrivals. In particular D_R>0. Any such isolated group in a full word makes it fail: the suffix is empty at its start if no previous failure has occurred, and ordinary arrivals never visit [c,n]. This conclusion does not depend on the lower-site phase.

Every failing R-word has some group of size ≥q: if smaller, its size is ≤n−R and the projection lemma contradicts minimality of q. If the group of the first failure has size exactly q, then q≤k≤n−R, and the lemma forces all its q labels to be ≥c. The group is then among the D_R patterns. Conversely any such group fails.

For each fixed labeled pattern of q positions, the number of placements as an exact isolated group in length m is m^(h−q+1)+O(m^(h−q)): choose its starting position (m−p_q options) and inject the remaining h−q labels into slots outside an interval of bounded length containing the group and its L−1 neighboring slots on both sides. For fixed h,L, a word with any group of size ≥q+1 is among O(m^(h−q)) words, by choosing q+1 consecutive exceptional positions with bounded gaps and freely placing the remaining labels. Two distinct exact q-group occurrences in one word have disjoint labels and positions (the maximal groups partition the labels), so their simultaneous count is O(m^(h−2q+2)), which is O(m^(h−q)) since q≥2; if h<2q there is no such overlap. Dividing by P gives

    F_R(m;M) = (D_R/P)m^(h−q+1)+O(m^(h−q)),
    F_T(m;M) ≥ (D_T/P)m^(h−q+1)−O(m^(h−q)).

The latter bound does not require the projection lemma at T when q=k.

Now set δ=T−R>0 and stretch each offset by f(p)=p+δ floor(p/R). The map is strictly increasing and for every a<b,

    b−a<R iff f(b)−f(a)<T.

If b−a<R, the floors differ by at most 1; otherwise they differ by at least 1. Thus the active-index relations of the entire sparse group are unchanged, exactly preserving all parking outcomes, including failure. The stretched group is connected and normalized. Keeping its label list gives an injection of D_R patterns into D_T patterns.

It is strict: choose an R-pattern with maximum final offset, stretch it, then shift every noninitial offset by +1. Differences between noninitial offsets are unchanged, and the relation with offset 0 stays unchanged: if p<R then f(p)+1=p+1≤R<T, while if p≥R then f(p)+1≥T. All active relations are still identical, so this is a T-pattern with final offset strictly greater than the maximum stretched R-pattern. Therefore D_T>D_R. Subtracting the above estimates proves strict eventual comparison of failures, hence of successes in the opposite direction.

## Case B: no q≤k

Every failing R-word must have a group of size ≥k+1, because k≤n−R and the projection lemma excludes groups of size ≤k. Hence F_R=O(m^(h−k)), taking it to be identically zero if h<k+1.

Suppose some R-word fails. In its descending sorted preference list there is no zero deficit among the first k entries, since such a zero would be a tail violation of order ≤k with labels >1. The first zero has index ≥k. For i=0,...,k−1 the rank theorem therefore gives 1≤d_i≤R−1. These k top labels are all exceptional: in ascending order v_j=b_(k−j), 1≤j≤k, they satisfy

    j+δ+1 ≤ v_j ≤ T+j−1.

Construct a T-word starting with a positive multiple of T ordinary arrivals, then these k consecutive exceptional arrivals, then arbitrary placements of the remaining h−k exceptional labels. At exceptional arrival j, if j≤T, the active baseline outcomes are j+1,...,T and the previous exceptional outcomes are T+1,...,T+j−1. If j>T, the previous T−1 exceptional outcomes are j+1,...,T+j−1. In either case all sites from v_j to T+j−1 are occupied and T+j is free, while v_j≥j+1. The outcome on the extended street is exactly T+j. At j=k this is n+1, so failure occurs. This construction works also when k>T. Choosing the initial multiple of T at most m/2 and placing the remaining fixed number of labels freely afterwards gives Ω(m^(h−k+1)) distinct failing words. Thus F_T eventually strictly exceeds F_R. This completes Theorem 1.

## Exact degree and rational generating function

For a single L, use k_L in place of k. The projection lemma forbids a first-failure group of size below r=min(q,k_L); hence F_L=O(m^(h−r+1)). If some word fails and q≤k_L, the rank witness of q high-tail labels produces failure from an empty suffix, and inserting that consecutive group after any number of ordinary arrivals and freely placing other exceptional labels afterwards gives Ω(m^(h−q+1)). For q>k_L, the same rank argument as Case B but with horizon L gives v_j between j+1 and L+j−1; the all-one phase construction supplies Ω(m^(h−k_L+1)). This proves the exact exponent, including the boundary q=k_L. If q<k_L, the exact D_L leading coefficient follows from the same argument as for R above. The identically-zero case needs no degree convention.

For rationality, use the finite set of ordered live parking queues (length at most L−1, distinct entries in [1,n]), augmented with a failure sink. Denote by Q the deterministic transition for preference 1 and by H_v the deterministic transition for exceptional preference v, both absorbing at the failure sink. Since after L ordinary transitions the active queue is periodic with period L, Q^(2L)=Q^L. Thus the matrix formal series G(z)=sum_{g≥0}z^g Q^g has denominator dividing 1−z^L. For each distinct ordering v_1,...,v_h of M, the ordinary generating function counting successful words is the initial-row / success-column matrix entry of

    z^h G(z) H_(v_1) G(z) ... H_(v_h) G(z).

Indeed the h+1 gap lengths are exactly the numbers of ordinary arrivals between the specified exceptional labels. Sum over orderings without multiplicity. For failures use the failure column. Hence denominators divide (1−z^L)^(h+1); expansion in each residue class gives eventual quasipolynomials of degree at most h and period dividing L. The degree estimate above identifies the maximum degree, in fact the degree on every residue for a nonzero failure count. This also supplies an effective finite algorithm for the eventual threshold of Theorem 1: take common period lcm(R,T), expand exact rational generating functions by residue, and bound the roots of the finitely many difference polynomials after their polynomial-transient coefficients. No uniform bound in h is claimed.

## Checks and limitations

Local Lean 4.36.0-rc2 with warningAsError=true: [FixedContentStretch14.lean](../sims/FixedContentStretch14.lean), eight checked named statements, standard axioms only. These formalize the time embedding and strict extra pattern, the rank/terminal arithmetic of the staircase, the tail threshold, and first-free insertion inclusion. The full rank, grouping, and counting proof is analytic above; no claim that the entire theorem is kernel checked. Independent exact Python [check_fixed_content_agent14.py](../sims/check_fixed_content_agent14.py): 90,090 rank cases (20,729 tail witnesses, 40,694 staircase witnesses), 606,010 literal word/horizon cases (including 20,000 seeded longer cases), and 133,875 stretch pairs PASS. These tests are diagnostics, not premises of the theorem.

The earlier sparse binary all-length layers and conditional continuation obstruction are not contradicted. Here h remains fixed as m→∞, with a special minimal preference of 1 (equivalently translate a fixed lowest preference to 1 and shorten the street). The conclusion cannot yet be summed over all m-dependent contents. Future directions: sharper effective threshold, exact leading coefficients in the staircase case, and an all-length argument or genuine counterexample. No novelty or priority conclusion beyond the stated scoped contribution; Liu's 2026 full preprint remains unavailable in prior source checks.
