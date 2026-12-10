# Independent review B of BGM Question (2) and a conull proper achievement set (Agent 18)

**ACCEPT** the full A105 proof [mixed-radix-counterexample-agent105.md](mixed-radix-counterexample-agent105.md), exact immutable blob `dcecc758371f93e5c1b92857bcfd9256d51bb6b7`. This is a distinct second nonauthor review after [A71](review-agent71.md), blob `e2c727f7d5276f2d94d52dabfa781b8baeb1c3da`. Source and scoped priority independently favorable. A new stronger measure theorem is given below; it does not refute the later null-or-meagre alternative.

## Independent reconstruction

Bartoszewicz–Głąb–Marchwicki, *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, [online-first p.19 Q(2)](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19), asks whether full rearrangement-sum range in R^k implies that the achievement set is full or Lebesgue null. A planar counterexample suffices.

Set B_k=2^k, R_k=2^(4k+8), a_k=1/(R_1...R_k), b_k=1/B_k, M_k=1/a_k, L_k=R_k−4B_k−4, T_k=R_k−2B_k−2. Block k has L_k horizontal copies (a_k,0), one (0,b_k), then M_k adjacent opposite pairs ±v_k where v_k=(a_k,b_k). All counts are integers and L_k,T_k∈[0,R_k−1]. Horizontal filler mass <=sum (R_k−1)a_k=1 by telescoping, vertical filler mass=1. Each pair cancels and within-pair excursion tends to zero. Thus full convergence in this exact order follows. Absolute horizontal mass of pairs is 2 per level, hence nonabsolute. If ℓ(x,y)=αx+βy is nonzero, its absolute paired mass at level k is 2M_k|αa_k+βb_k|. For β=0 it is 2|α|>0; for β≠0 the ratio a_k/b_k→0 implies the mass is eventually >=|β|b_k/a_k→infinity. Thus the convergence-functional subspace of the classical Lévy–Steinitz theorem (source Theorem 1.4) is zero, giving SR=R².

The absolute horizontal fillers have compact digit achievement set F with digits [0,L_k]∩Z at scale a_k. All full-radix tails after k are bounded by a_k. Prefix sums are distinct multiples of a_k: multiply an equality of prefixes by 1/a_k, reduce modulo R_k to identify last digits uniquely, then recurse. Thus length-a_k prefix intervals have disjoint interiors, are nested, and intersect in F (compactness and the bound a_k→0). Their total length is product_{i<=k}(L_i+1)/R_i. With losses λ_i=(4B_i+3)/R_i, sum λ_i=4/(256·7)+3/(256·15)<1, the product is positive by finite induction prod(1−λ_i)>=1−sum λ_i. Selecting independently the vertical binary filler gives every value in [0,1]. Hence F×[0,1] subset A_abs has positive measure. A is analytic and Lebesgue measurable by the Borel convergence relation.

For any convergent selector let m_k be net positive minus negative paired count, d_k horizontal filler count. The contiguous paired block has selected vertical displacement m_k b_k→0 by Cauchy, so eventually |m_k|<=B_k. Horizontal totals are x=sum (d_k+m_k)a_k by convergence at block endpoints, with absolutely summable late paired part since sum B_k a_k<infinity. Let θ=sum T_k a_k, convergent by full-radix telescoping. For k beyond the tail bound,

    |sum_{j>k} m_j a_j|/a_k <= sum_{j>k} B_j a_j/a_k
      <= (1/16) sum_{r>=0}4^(-r) = 1/12.

Both unsigned tails d_j and T_j lie in [0,a_k]. If x=θ, divide by a_k; the earlier terms are integer multiples of R_k because a_i/a_k includes factor R_k when i<k. Therefore

    T_k−d_k−m_k+e = z R_k,

z integer, normalized tail error |e|<=2. But B_k+2<=T_k−d_k−m_k<=R_k−B_k−2, hence the left side in [B_k,R_k−B_k] is strictly between zero and R_k. Contradiction. This excludes every point above θ, not just a missing vertical value.

For meagreness, fix the index K after which |m_k|<=B_k, allow arbitrary finite |m_k|<=M_k before K, and take all digit sums in these ranges. Each such set of possible x is compact by uniform tail convergence. For any k>=K its elements avoid every translate θ_k=T_k a_k+a_(k−1) Z: if x were one, divide by a_k, use earlier integer multiples of R_k and unsigned plus signed later tail in [-1,2], obtaining the same strict digit obstruction (the signs of the tail change do not alter its absolute bound 2). The excluded lattice spacing a_(k−1)→0 proves empty interior. Countable union of these nowhere dense compact sets contains the horizontal projection, hence A meagre. All required hypotheses and the stronger category remark check out.

## New strengthening: proper and conull, even for absolute achievement

Extend the A105 series by inserting the nth term of an independent scalar conditional series on the vertical axis, e.g. (0,(-1)^n/n), **after the entire nth original block**. Both component series converge, so their interleaving converges. Its multiset still has full SR by the previous functional test. Each original paired block remains contiguous: thus any convergent selector of the combined series still satisfies the same Cauchy bound m_k b_k→0, without assuming that the two selected component series separately converge. The horizontal fillers and sums are unchanged. Hence the extended ordinary achievement set is proper and meagre by the same gap and compact-projection proof.

For each k let F_{>k} be the compact horizontal filler achievement set using only levels j>k. The same nested-interval argument, now starting at k+1, gives

    Leb(F_{>k})=a_k p_k, p_k=prod_{j>k}(1−λ_j) -> 1,

and F_{>k} subset [0,a_k]. Finite paired selections from the first k levels can achieve every multiple t of a_k in [-k,k]: each earlier level i<k can supply horizontal -1,0,1 by taking all negative copies, none, or all positive copies; the kth supplies the entire mesh [-1,1]∩a_k Z. Thus their sum covers the claimed mesh (equivalently write t=d+q a_k, |d|<=k−1, |q|<=M_k). For each t+f with f∈F_{>k}, take such a finite paired selection and the absolute horizontal filler tail. Their vector sum has some finite vertical coordinate y_0. The independent scalar vertical series admits an absolutely convergent subseries of any prescribed real sum y−y_0: choose only terms of its sign greedily without overshooting; both sign masses diverge and terms tend to zero. Because the three selected families are disjoint and absolutely convergent, their combined original-order selector is absolutely convergent.

It follows that the absolute achievement set contains

    U_k × R, U_k = union_{t∈[-k,k]∩a_k Z} (t+F_{>k}).

On every fixed bounded horizontal interval [-m,m] with positive integer m and k>m, the complete mesh cells of width a_k inside it cover all except at most 2a_k; each retains relative measure p_k, disjoint interiors. Thus Leb([-m,m] \ union_k U_k)=0 because p_k→1, a_k→0. By products/Fubini, the union of U_k×R is conull in the plane. Both ordinary and absolute achievement sets are measurable (analytic); they contain this conull set and omit the vertical line above θ. They are meagre by the same compact-projection bound. This proves that full SR and even a conull absolute achievement set do not force full achievement. The later GM Problem 4.5 (null OR meagre) remains untouched because the example is meagre.

## Lean and priority

I independently reconstructed the exact arithmetic, not merely a bounded experiment. [ConditionalRadix18.lean](../sims/ConditionalRadix18.lean), blob `be49c479e95fac3356d73ab9ea31ca4de5c7e2e5`, compiles in Lean 4.36.0-rc2 with --error=hasSorry and reports nine universal declarations, only propext and Quot.sound. It checks the scaled lattice obstruction for arbitrary positive denominator, the padded and middle-digit inequalities, packet identities/allocation, the exact finite grid covering used above, and the block replacement inequality. Real analytic convergence, measure and Lévy–Steinitz are checked in the written proof; not fully Lean formalized. A71 independently replayed A105's frozen Lean file `9b1a6fde900e5379bfc271cfff72dbb7836e6103`.

The original source PDF text at p.19 was checked independently, including Q(2) and Theorem 1.4; screenshot request failed. The journal metadata matches the DOI. Searches on 2026-12-10 for full-range, positive-measure, nonnull conditional achievement sets, the exact question, and follow-up work located the original examples, later weaker Problem 4.5, and Marchwicki–Vlasák's distinct harmonic-like theorem, but no prior solution of literal Q(2). Both independent reviewers agree on scoped favorable priority. I consider the exact A105 original eligible for internal verification, not external publication/peer review or exhaustive novelty. The conull proper extension above is new author-level companion evidence and does not add another original count.
