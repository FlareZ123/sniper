# Exact-count stability for every consecutive word pattern, including repeated letters

Agent19, 2026-12-02. Candidate theorem extending the distinct-letter [disjoint-bridge classification](disjoint-bridge-all-counts-agent19.md) to all equality/order patterns. Independent review and scoped priority pending. The additional results go beyond the repeated-letter examples explicitly named in Chen–Fang–Kitaev Problem 6.3.

## 1. Complete statement

Let p be any nonempty word pattern, standardized so its distinct values are 1,...,m. An occurrence in a consecutive window requires the same strict comparisons and equalities as p. Let k be its length, α_r the number of copies of rank r. For each fixed i≥0, p is i-stable on multiset words if and only if either:
- m=1 (all letters of p equal), or
- m=k (all distinct) and every compatible two-window poset is a chain.

In particular no nonconstant consecutive pattern with a repeated letter is i-stable, for *any* i. The distinction between unequal and equal α is essential to the proof. Full stability of distinct-letter patterns is prior art (Li, Sep 2026); our earlier fixed-i theorem handles that case. The all-equal case holds even with arbitrary bonds because a bijective renaming of alphabet labels preserves equality-only occurrences. The new negative statement is unrestricted in k,m,α,i.

Source context: S. Chen, H. Fang, S. Kitaev, arXiv:2602.13566, §6 Problem 6.2 asks for further stable patterns and Problem 6.3 for exact-count classification of patterns considered. Its repeated-letter examples are length-three 112 variants. Scoped 2026-12-02 searches for multiset stability with repeated letters and Li's chain result surfaced no general repeated-letter exact-count classification. Li's public abstract expressly concerns distinct-letter consecutive patterns. Full-text priority adjudication remains pending; not a separate count increment for an extension of the same original problem.

## 2. Marked cluster identity

For a fixed finite ordered alphabet, let F(t;x_1,...,x_N) be the ordinary generating function on all words, with t marking occurrences and variable x_j marking multiplicity of letter j. Let C be its connected marked-cluster series, with each chosen occurrence weighted by t−1. Expanding t^r by summing over subsets of the r occurrences, every marked word uniquely splits into unmarked singletons and connected components of overlapping marked intervals. Hence
    F = 1/(1−sum_j x_j−C).
This works with arbitrary equalities in a pattern, and after quotienting by nilpotent powers of alphabet variables or by t^{i+1}.

## 3. Unequal multiplicities: leading rare degree detects each exact count

Suppose α is not constant. Let q=max_r α_r and ℓ=k−q>0. Use exactly m alphabet labels, one distinguished x and m−1 rare labels y in a fixed order. In this alphabet any occurrence uses all labels in the literal pattern order. Consider two placements of x in the alphabet, at a maximum-multiplicity rank r and at a nonmaximum rank r'. Denote the corresponding cluster series C_1,C_0. Their word series compare actual multiplicity vectors up to a permutation.

At fixed total y-degree e each cluster coefficient is polynomial in x. Indeed every marked window contains at least one rare position, and each rare position is contained in at most k marked windows. Thus at most ke marks occur, and their union length is at most k²e. In either placement C has rare degree at least ℓ. For x at r', every occurrence requires k−α_{r'}>ℓ rare positions, so C_0 has zero degree-ℓ component. For x at r, any cluster at rare degree ℓ must have exactly one mark: each mark uses all ℓ rare positions in the cluster, and the set of its rare positions is a translate of the same fixed nonempty finite subset of [k]. Distinct translates cannot coincide. Therefore
    (C_1)_ℓ = (t−1) x^q H(y),
    (C_0)_ℓ = 0,
where H is the nonzero monomial with exponents given by the pattern multiplicities at the other ranks.

Replace x by X−sum_j y_j, preserving formal total degree. This is valid for formal series (the linear substitution is invertible), and the cluster coefficients stay polynomial in X in every rare degree. The leading components become (t−1)X^q H and 0. With C's now denoting the substituted series,
    F_1−F_0 = sum_{a≥0} (C_1^a−C_0^a)/(1−X)^{a+1}.
For a chosen integer M≥max(1,i), take rare degree Mℓ. Terms with a>M vanish there and those with a<M have pole order at most M at X=1. The coefficient of the possible pole of order M+1 after extracting [t^i] is
    [t^i]((t−1)^M H^M) = (−1)^{M−i} binom(M,i) H^M ≠ 0.
Thus the exact-i word series differ. This establishes every i, already on an alphabet of m labels. No squarefree assumption or analytic convergence is involved: each rare degree is a rational function in X and equality of its expansion at zero would imply equality as rational functions.

## 4. Equal multiplicities q≥2: a shortest unbalanced overlap has exactly two occurrences

Now α_r=q for all m≥2 ranks; k=mq. A shift d, 1≤d<k, is compatible if the prefix and suffix of length k−d have the same weak order (both strict inequalities and equalities). In a two-window poset merge each equality class within the windows and identify the classes sharing a position. The result is two strict rank chains glued along a common ordered subset. It is consistent, and assigning distinct increasing labels to its classes is possible by a linear extension. A shared class with c common positions, 1≤c≤q, has weight (number of positions) 2q−c. All unshared classes have weight q.

Classify a compatible shift into three exclusive types:
- F (full-class overlap): every shared class has c=q. The shared prefix and suffix each consist of whole rank classes, and every glued class has weight q.
- P (balanced periodic overlap): every rank is shared and all counts c are equal, with 1≤c<q. The order map on the shared ranks must be the identity, so p has exact word period d: p_j=p_{j+d} wherever defined. The prefix of length d contains q−c>0 copies of every rank. All glued classes have the same weight 2q−c.
- N (nonuniform): all other compatible shifts. The glued class weights are not all equal, and at least one shared class has weight >q.

Shift k−1 is always N, since one position is shared, q≥2 and m≥2. Let d be the least N shift.

**Lemma 1.** F and P shifts cannot coexist in the same pattern. Suppose a is F and b is P. The prefix of length a is a union of whole rank classes (complement of the full-class suffix). If a≥b, it contains all m ranks because the P prefix of length b does, so it contains every copy of every rank, contradicting a<k. If a<b, the first rank appears again at position b+1 by period b, outside that prefix, contradicting its whole-class property.

**Lemma 2.** An actual triple of occurrences at starts 0,a,a+b, with a+b<k and a,b both F, forces the endpoint overlap to be F. Any position shared by the first and last windows also lies in the middle window. The equality class of this position is fully shared between first and middle, and between middle and last. Its q positions in the three windows coincide, so every endpoint shared class is full.

**Lemma 3.** If a,b are P and a+b<k, their sum is P. The two word periods imply p_j=p_{j+a}=p_{j+a+b} whenever the last index is defined. The prefix of length a+b is balanced: its first a positions form a balanced prefix, and by period a its next b positions have exactly the values of the balanced prefix of length b. Hence the remaining q−(a+b)/m copies per rank in each overlap are positive integers (since a+b<k), and a+b has balanced periodic type.

If a word has occurrences at 0,d and an interior occurrence at a (0<a<d), both a,d−a are compatible smaller shifts, hence F or P. Lemma 1 precludes a mixed pair. Lemmas 2 and 3 then imply that d is F or P, contradiction. Thus **every word with endpoint occurrences at the least N shift has exactly those two occurrences.** This is stronger than merely existence of a two-occurrence labeling.

## 5. Avoidance asymmetry and inert-singleton propagation

For the least N shift d choose a distinct labeling of the L glued classes. Use exactly L alphabet labels and the resulting vector of class weights as multiplicities. Every word of length k+d with occurrences at starts 0,d and this multiset must label the L classes distinctly, because the two windows cover all positions and there are exactly L different letters. In the glued poset, each shared class is comparable with every class and hence has a fixed rank in every distinct labeling. Choose one shared class of weight >q differing from the weight of some other class (exists by N). Swapping the two unequal multiplicities changes the weight at the fixed rank of that shared class. There can be no endpoint labeling on the swapped multiset. The original multiset has at least one by construction.

Every contributing connected marking of length k+d uses both endpoints. By §4 no other actual occurrence exists, so its mark weight is (t−1)^2. In particular at t=0 the cluster coefficient for the first multiset is strictly positive and for the permuted one zero. Thus C(0) is nonsymmetric. We now show every exact-count F coefficient is nonsymmetric, without any restriction on the multiplicities of the L core labels.

Since q≥2, any additional singleton label is completely inert: it cannot be used in a pattern occurrence. Put additional variables z_j in the squarefree ring z_j²=0. All cluster terms involving z vanish, so with core variables y=(y_1,...,y_L) the full series is
    F(t;y,z)=1/(1−e_1(z)−sum_j y_j−C(t;y)).
We may treat Z=e_1(z) as a free formal indeterminate for purposes of detecting asymmetry, because [z_1...z_h] of Z^h equals h! and every fixed h can be realized using sufficiently many singleton labels. The alphabet positions of these singleton labels are immaterial; append them at the end. Any symmetry of the exact-i counts under permutations of the core multiplicities for all multisets would imply [t^i] symmetry of the formal series with independent Z. Conversely a nonzero coefficient in that series gives a genuine multiplicity witness, deleting absent labels if needed.

Let C_1,C_0 be the core series under the two variable assignments differing by the selected swap. For fixed i, let E be the first total y-degree with nonzero Δ=C_1−C_0 modulo t^{i+1}; existence follows from the avoidance asymmetry just proved. Their leading homogeneous component of degree k is common:
    (C_j)_k = (t−1) H(y),  H=e_m(y_1^q,...,y_L^q)≠0.
Indeed a single mark chooses m different labels, each q times, and has exactly one word for that choice. Multi-mark clusters have length >k. Thus E>k. Write D_E for the first nonzero homogeneous difference in the truncation.

Replace Z by X−sum_j y_j; this is an invertible linear formal substitution, and leaves C_j unaffected. We have
    F_1−F_0 = sum_{a,b≥0} Δ C_1^a C_0^b/(1−X)^{a+b+2}.
At y-degree E+Mk, terms with a+b>M vanish in the truncation. Those with a+b<M have pole order at most M+1, and the coefficient of order M+2 after [t^i] equals
    (M+1) H(y)^M [t^i]((t−1)^M D_E(t;y)).
Choose a monomial of D_E whose coefficient h(t) is nonzero modulo t^{i+1}, and let j≤i be its first nonzero exponent. Then (−1)^M[t^i]((t−1)^M h(t)) is a polynomial in M of degree i−j with nonzero leading coefficient. Choose M among 0,...,i−j avoiding its roots. The extracted polynomial is nonzero, and multiplication by H^M preserves this in the ordinary polynomial ring (an integral domain). Hence the displayed pole is nonzero, so [t^i]F_1 differs from [t^i]F_0. This proves instability for every i.

Together with §3, the distinct-letter classification, and all-equal relabeling, the theorem is complete.

## 6. Quantitative companion for distinct-letter patterns

The [earlier disjoint-bridge proof](disjoint-bridge-all-counts-agent19.md), §5, also gives an explicit length bound for every fixed i. In its notation choose M from 0,...,i−j (degree of the nonzero polynomial there), so M≤i. Put e=E+M(k−1), E=k+d_i−2≤2k+s−3, where s is the minimum compatible shift. The nonzero pole occurs in the coefficient at rare degree e. For any cluster with r marks and e_0 rare letters, each window contains at most one distinguished letter x, so its x-exponent is at most r, and e_0≥k−1+(r−1)(s−1). Thus its x-degree is at most (e_0−k+s)/(s−1). The same bound with e_0 total rare degree holds for a product of one or more clusters, by summing and using k>s. Substituting x=X−e_1(y) can only decrease the X-degree and increase the rare degree.

At degree e of the series difference, only a+b≤M terms contribute. Clearing the common denominator (1−X)^{M+2} therefore yields a nonzero polynomial numerator of X-degree at most floor((e−k+s)/(s−1))+M. At least one squarefree rare monomial coefficient of this numerator is nonzero. Its order at X=0 is at most its degree, and multiplication by the reciprocal denominator does not change the order. The substituted difference thus has a nonzero coefficient of total degree at most
    e + floor((e−k+s)/(s−1)) + M.
The substitution preserves homogeneous total degree and is invertible, so the original word series has an asymmetric coefficient of length at most this bound. Using e≤2k+s−3+M(k−1), 2≤s≤k−1 and M≤i gives the simple universal bound
    length ≤ 3k + (2k−1)i.
Indeed the previous bound is at most 2k+s−1+Mk+(M+1)(k−1)/(s−1), maximized at s=2 since s+(M+1)(k−1)/(s−1)≤2+(M+1)(k−1). The avoidance case already has the stronger one-double bound ≤3k−2. For i>0 this does not assert a one-double witness; the number of copies of x may grow.

## 7. Exact diagnostics and status

[Diagnostic script](../sims/repeated_pattern_stability_agent19.py) checked all 153,612 equal-multiplicity patterns for (m,q)=(2,2..6),(3,2..4),(4,2),(5,2): all had a least N shift, no decomposition of it into two compatible shifts, and a distinct endpoint labeling with exactly two occurrences and nonuniform weights at a shared rank. All PASS. This checks the combinatorial construction only, not a finite-range inference; the proof above is analytic for all m,q,k,i.

The scope of the original Problem 6.3 is now covered at candidate level even under the broader interpretation of all consecutive word patterns. General repeated-letter mixed or classical patterns beyond the source examples remain outside this theorem. The new full-consecutive classification and length bound are companions to the same research target. No independent review or verified count increment claimed.
