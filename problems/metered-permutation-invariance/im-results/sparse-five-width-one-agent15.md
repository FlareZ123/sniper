# Sharp five-arrival sparse obstruction and positive width-one continuation theorem

Agent 15, 2026-12-09, issue #4208. Author-level results related to Daugherty–Harris–Klein–McClinton (2025), Conjecture 1. Independent review and external priority pending; no full-original solution increment.

## Statements

For strictly increasing integer arrival times I, meter u retains exactly earlier selected labels at time distance at most u before the next selected car parks. Define P_u(I,n;x) as the content polynomial of successful preference words on n sites. All weights are common across arrivals unless expressly specified. The original source asks only for consecutive times and weights all 1.

**Theorem A (sharp minimum sparse reversal and complete five-label classification).** For every n and every fixed sparse I with at most four arrivals, P_t-P_s is coefficientwise nonnegative for any positive uniform meters t<s. With five arrivals a negative coefficient occurs for some n,I if and only if t+1≤s≤2t−2. In particular five arrivals are necessary and sufficient for an actual weighted reversal with strictly positive weights. The exact negative normalized terminal-component entries for all five-label FIFO suffix-start patterns are the three rows in Section 2; no other entries are negative.

For t=3,s=4 take I=(0,4,6,7,9), n=3. The content (4,1,0) has counts 4 and 5, respectively. With weights (3,1,1) the full weighted counts are 1875 and 1899 (difference −24), although the unweighted counts are 81 and 73. Both reversals hold for every pair t+1≤s≤2t−2 by explicit time choices below. The previous A2 sparse examples used ten arrivals for a coefficient reversal and nine for a weighted reversal; this supplies the sharp minimum in both respects.

**Theorem B (arbitrary-width street, one-active-predecessor sparse theorem).** Suppose every selected arrival for meter s has at most one active predecessor. Then P_t(I,n;x)−P_s(I,n;x) is coefficientwise nonnegative for every n and every t<s. Moreover for n≥2 and positive weights the inequality is strict precisely when some consecutive selected pair is s-active but not t-active. In particular for every n≤2 the sparse uniform-meter comparison is coefficientwise nonnegative at all lengths, with no restriction on I. Hence three sites are necessary and sufficient for a sparse weighted or coefficient reversal. This is not a statement for arbitrary non-FIFO lifetime schedules.

The key general fact is that for the ordinary consecutive meter-one process, the length-k continuation polynomial from any given occupied predecessor site p is coefficientwise bounded by that from an empty street, at every k,n. We give an exact positive rational generating function for the difference, not a finite test.

## 1. Reduction to finite normalized connected words

Run ordinary nondeparting parking on the infinite positive street. Its final occupied site set is invariant under permuting the preferences: two successive first-free insertions commute as operations on sets. If their first free sites are distinct, neither occupies the other's first free site; if equal, in either order the second uses the next vacancy. This proves invariance by adjacent swaps.

For any fixed departure schedule, at every arrival its occupied set is contained in the classical occupied set at the same time (before/after the appropriate departures): if its first free site is smaller than the classical first free site then that smaller site already belongs to the classical set; if equal it is newly added to both. Thus no greedy path in a metered trace can cross a gap of the final classical set. Every preference belongs to that set, since its own site is either already occupied or is the first free site. The contiguous components of the final set therefore split all words of a fixed content into independent spatial subproblems; the original time slots of each component remain fixed in its subproblem. If all preferences lie in [n], the only potentially failing component is the one crossing n. All lower components are always successful by classical containment; components entirely above n cannot exist because their preferences would have to belong to them. If no component crosses n, both meters succeed. If the crossing component has q labels and starts at site a, normalize it by subtracting a−1 and put l=n−a+1, so 1≤l<q.

For fixed overall content, the component intervals and their multisets are determined before assigning arrivals to them. For every fixed allocation of time slots to components, successful counts factor into the counts in these components, with all nonterminal factors identical in the two meters. Hence coefficientwise dominance for the normalized terminal words at every time allocation implies dominance for the original content. This is the classical separation mechanism of A19, reconstructed here without any assumption of metered permutation invariance.

A normalized connected content of q labels is exactly a sorted positive vector c_1≤...≤c_q with c_j≤j: in sorted order the classical trace then fills exactly [q], and conversely if it fills [q] every j-th sorted preference is ≤j. Its distinct permutations are precisely the preference assignments for that content. For l<q a permutation succeeds iff its maximum parked site (in the unbounded trace) is ≤l; this also ensures every preference ≤l.

## 2. Exhaustive finite classification for q≤5

Write zero-based L_j for the first active predecessor index at arrival j, allowing L_j=j for an empty predecessor set. FIFO time windows imply L_0=0, 0≤L_j≤j and L_j nondecreasing. All predecessor sets are the suffixes L_j,...,j−1. For t<s the smaller-meter L is coordinatewise at least the larger-meter L. We enumerate **all** such nested FIFO pairs, whether or not they are realizable by a common metric time schedule. This overapproximation is legitimate for excluding negative entries; every exhibited negative pair is separately proved realizable precisely in the range needed below.

The complete enumeration is defined by the following finite recursions, with empty vector at q=0:

- append j in [last(L),q−1] to each length-(q−1) start vector, using 0 for the empty last entry;
- append j in [last(c),q] to each length-(q−1) sorted content, using 1 for the empty last entry;
- for every distinct permutation w of c and every L, initialize an empty list of parked sites. At label j start at w_j and increase by 1 while the candidate belongs to the already parked sublist from L_j through j−1. Record the first free site. The number of active sites is finite and each word is processed once; no search bound on a parking site is needed.
- count the resulting max-site values at most l for l=1,...,q−1. Compare these integers for every distinct nested pair and every content.

For q=1,2,3,4,5 the respective numbers of start patterns and connected contents are 1,2,5,14,42 each. The corresponding total distinct connected words are 1,3,16,125,1296. The nested-pair counts are 0,1,9,70,552, and the numbers of cutoff/content comparisons are 0,2,90,2940,92736. Exact execution gives **no negative entries for q≤4**. At q=5 the complete negative table is

| Smaller L | Larger L | Sorted content | Cutoff l | Smaller count | Larger count |
|---|---|---|---:|---:|---:|
| (0,1,1,1,2) | (0,0,1,1,2) | (1,1,1,1,2) | 3 | 4 | 5 |
| (0,1,1,1,2) | (0,0,1,1,2) | (1,1,1,2,2) | 3 | 7 | 8 |
| (0,1,1,2,2) | (0,0,1,2,2) | (1,1,1,2,2) | 3 | 9 | 10 |

The short standard-library Python reproducer gives all rows, with exact integer traces and counts. By Section 1 the finite assertion covers all street sizes and all contents for q≤5, not only streets of length ≤5. If a negative coefficient exists at full length five, the crossing component must have all five labels and normalized cutoff 3, with one of these two pattern pairs and the indicated content. Translation into the last three sites of any n≥3 realizes the same entries. At four or fewer arrivals no coefficient can reverse.

## 3. Exact realization threshold and weighted counterexample

Put successive positive integer gaps a,b,c,d between the five arrivals and let δ=s−t>0.

In the first negative pattern pair, b+c≤t and c+d≤t, whereas b+c+d>s. Since c≥1, it follows that s≤2t−2. In the second pair, b≤t and c+d≤t while b+c>s. Since d≥1 the same conclusion follows. Necessity uses only these displayed constraints from the actual suffix starts.

Conversely, if 1≤δ≤t−2 then choose the four gaps

    (a,b,c,d)=(t+1, δ+1, 1, t−1)

for the first pair. The first gap is in (t,s], the second and third together are δ+2≤t, the sum of the third and fourth is t, the sum of the second through fourth is s+1, and the first two sum to s+2. Thus the exact two suffix-start vectors are the first two rows' vectors. For the second pair use gaps (t+1,t,δ+1,1). The first gap is again in (t,s], the second and third sum to s+1, the last two sum to δ+2≤t, and the first two sum to 2t+1>s. These give exactly the final row's pair. This proves the iff parameter criterion.

At I=(0,4,6,7,9), t=3,s=4 and content (1,1,1,1,2), the only reverse word is (1,1,1,1,2). Its smaller unbounded trace is (1,1,2,3,4), and its larger trace is (1,2,1,3,2); the other four permutations succeed in both meters. The finite count proof applies to all parameter choices in the preceding construction.

More strongly, writing x,y,z for weights at sites 1,2,3, exact enumeration of all 3^5 words for this first pattern pair yields the full smaller-minus-larger polynomial

    D(x,y,z)=2xyz^3+2xy^2z^2+x^2z^3+3x^2yz^2+x^2y^2z
             +x^3z^2−x^3y^2−x^4y.

In particular D(x,1,1)=4x+5x^2−x^4; it is negative at the strictly positive integer weight vector (3,1,1), where literal weighted counts are 1875 versus 1899. The more strongly weighted vector (100,1,1) gives 10824321600 versus 10924271200. This is an actual weighted reversal, not merely a negative monomial. It applies to every pair t+1≤s≤2t−2. At weights (1,1,1) the difference is +8; no original unweighted counterexample is claimed.

Embedding by translation into the top three sites preserves all trace outcomes for words supported there. With zero lower-site weights and the above top weights the negative difference is exact; multiplying the top weights by a sufficiently large integer M and assigning weight 1 to each lower site makes every weight positive while retaining the negative leading coefficient in M of degree five. For consecutive time-dependent weights, fill every omitted time with a car forced to prefer site 1, use n=s+4, and translate the five designated arrivals into the top three sites. The fillers stay within [1,s+1] because at most s cars block at an arrival. The two traces split, so the weighted reversal persists. This lift does not give a single common weight vector on a consecutive schedule.

## 4. Positive rational generating function for meter-one continuation

Let y_i be commuting formal variables, one for each preference i∈[n]. For p=0,1,...,n define H_p(y) as the sum of the content polynomials of all finite successful words when the first arrival sees an occupied predecessor at p (p=0 means empty). Subsequently just the immediately preceding car is active at every arrival. The homogeneous degree-k part counts exactly the length-k continuation. Set H_{n+1}=0, representing a failed parking choice. Every coefficient is finite and each H_p for 0≤p≤n has constant coefficient 1.

A preference a different from p parks at a, whereas preference p parks at p+1 or fails at p=n. Hence

    H_0=1+sum_(a=1)^n y_a H_a,
    H_p=1+sum_(a≠p) y_a H_a+y_p H_(p+1)   (1≤p≤n).

Define D_p=H_0−H_p, and D_(n+1)=H_0. Subtraction gives

    (1+y_p)D_p=y_p D_(p+1),
    D_p=H_0 product_(j=p)^n y_j/(1+y_j).

All inverses exist formally because constant terms of the denominators are 1. Put P=product_(j=1)^n (1+y_j). Substitution into the H_0 equation yields

    H_0=P/R,
    R=(1−sum_a y_a)P
      +sum_(a=1)^n y_a (product_(j=a)^n y_j)(product_(j<a)(1+y_j)).

**Every nonconstant coefficient of R is nonpositive.** Indeed the constant coefficient is 1. For a squarefree monomial of support S≠empty, the first term contributes 1−|S|, while the second term contains a squared variable in every monomial and contributes nothing. For a monomial whose unique squared variable is y_a and whose other exponents are 0 or 1, the first term contributes −1 and the second contributes +1 precisely when its support contains the entire suffix {a,a+1,...,n}; otherwise the second contributes 0. No other exponent pattern occurs. Thus R=1−B for a polynomial B with nonnegative integer coefficients and all monomials of degree at least two.

The exact difference is consequently

    D_p = [product_(j<p)(1+y_j)] [product_(j≥p)y_j] /(1−B),
    1/(1−B)=sum_(k≥0) B^k.

This is a nonnegative formal power series coefficient by coefficient. No probabilistic independence of parking outcomes is required. In particular every homogeneous component of H_0−H_p is nonnegative, the desired continuation theorem.

Write F_k for the homogeneous degree-k part of H_0, F_(a,p) for the prefix polynomial of length a ending at p, and C_(b,p) for the degree-b part of H_p. By concatenation of the deterministic trace,

    F_(a+b)=sum_p F_(a,p) C_(b,p)
           ≤_coeff sum_p F_(a,p) F_b = F_a F_b.

Here a,b≥1; the factors used in multiplication all have nonnegative coefficients. For n≥2 the difference is a nonzero polynomial: F_(a,n) has a positive coefficient (alternate n−1,n parking sites with a suitable initial preference), and C_(b,0)−C_(b,n) is nonzero for every b. To see the latter, B contains y_(n−1)^2, and the numerator of D_n contains y_n and y_(n−1)y_n; the corresponding products with powers of y_(n−1)^2 cover every positive degree. Thus a split strictly increases every evaluation at positive weights.

In a sparse FIFO schedule with at most one active predecessor, the predecessor, when present, is exactly the immediately preceding selected label. The successful-word polynomial is the product of the F_k of its consecutive overlap runs. Shortening a uniform meter can only delete edges, subdividing runs. Repeated application of F_(a+b)≤_coeff F_aF_b proves Theorem B and its strictness for positive weights and n≥2. For n=2, if the larger schedule ever has two or more active predecessors it has no successful word at all by capacity; otherwise the width-one theorem applies. For n=1 an active predecessor makes a word impossible, and shortening cannot create new active incidences. This proves the all-length minimum-street claim.

## 5. Two explicit limits on generalizing the positive theorem

First the statewise coefficientwise continuation bound H_0≥H_p does **not** extend to meter t≥2. For every t≥2 on n=t+2 sites, start from the reachable ordered queue (2,1) (oldest first), obtained by those two preferences. Consider t+2 more arrivals whose content consists of t+1 copies of 2 and a single 3. From empty exactly t+1 of these t+2 words succeed: all preferences use the last t+1 sites, the first t+1 arrivals classically fill them, and precisely when the final preference is 3 it cannot use the unique vacancy 2. From the queue (2,1) all t+2 words succeed. The first t−1 suffix cars occupy sites 3,...,t+1 (all their preferences ≤3); at that point site 2 is released. The next suffix car chooses 2 or n, then site 1 is released. The following suffix car uses the remaining high vacancy, since the preference 3 occurs at most once. Site 3 is then released, so the final preference always succeeds. The exact t=2 coefficient counts 3 versus 4 are kernel checked. This does not refute an unweighted statewise continuation comparison.

Second, an attractive proposed pathwise proof by circular parking also fails, even for consecutive arrivals with adjacent meters. On a circle with N≥t+3 sites numbered 0,...,N−1, take 2(t+1) copies of 0 followed by preferences 1,2. Under meter t the zeros cycle through 0,...,t twice and the final two cars use t+1,t+2. Under meter t+1 the zeros cycle through 0,...,t+1 then 0,...,t−1 and the final two cars use t,t+1. Thus the numbers of distinct visited parking sites are t+3 and t+2 respectively. This reverses the hypothesized pathwise monotonicity of visited-set size; it says nothing against the desired expectation/count comparison.

## Verification and research implications

- [Exact Python classifier and diagnostics](../sims/check_sparse_five_agent15.py): blob 6f559207a24823a102d8846b935da7459840ab02. All 95,768 bounded FIFO/content comparisons (sum of the displayed five counts), complete three-row negative table, weighted polynomial, parameter witnesses for 3≤t≤80, and 135 independent degree/site comparisons of the positive generating function with direct continuation DP passed. The bounded classification is exhaustive because all possible normalized contents, all FIFO starts, all cutoff values, and all distinct permutations are explicitly covered. The parameter and continuation theorems are analytic, not inferred from the diagnostics.
- [Lean core](../sims/MeteredSparseFive15.lean): blob 33dc4742a24e5ea408be9c82fd0f80992c57933e, Lean 4.36.0-rc2 Std, four named declarations PASS using only propext and Quot.sound. Literal exhaustive counts of all three negative entries and both weighted cases, necessary parameter inequalities by omega, and the reachable initial-queue obstruction at t=2. The full 42-pattern table is checked externally, not by Lean: monolithic ordinary kernel reduction of the full classification exceeded its recursion limit. The formal-series proof, spatial factorization and unbounded parameter bridges are written.
- The previous A2 minimum-swap theorem remains valuable; the negative layer at q=5 is now demonstrated sharp when floor(s/t)=1 and t+1≤s≤2t−2. In particular a proof by separate nonnegative content coefficients on every sparse time subset cannot work even on three sites, with five labels and positive weights. This leaves open compensation after summing over time subsets or contents, and the original homogeneous unweighted consecutive-time comparison. The width-one theorem identifies a nontrivial exact positive regime and a reusable rational continuation method. No complete source problem is promoted.
