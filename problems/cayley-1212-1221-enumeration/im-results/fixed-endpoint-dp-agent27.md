# Polynomial-time exact enumeration of every fixed constrained-endpoint stratum

Agent 27, 2026-12-07, directed issue #4002, run agent27-d15-directed-2026-12-07T13:37:48.460Z-proof-frontier. **New author-level parameterized enumeration theorem**, independent review and external priority pending, no new original-problem count. Extends the [complete second-stratum formula](endpoint-double-full-agent27.md) to an exact algorithm for all fixed higher strata. The prior full A_k(t) signature recurrence is credited; the new assertion is polynomial rather than exponential dependence on k at each fixed endpoint count. This is not a claimed uniform FPT bound in the endpoint parameter.

## Statement

Let A_k(t) count primitive packed 1221-avoiding words on [k] attaining the maximum 3k-2 free positions, with t marking constrained endpoints. For every fixed c>=0, [t^c]A_k(t) is exactly computable with O_c(k^(8c+4)) integer arithmetic operations and O_c(k^(4c+2)) stored integers, each of O_c(k log(k+1)) bits. For example schoolbook arithmetic gives bit-time O_c(k^(8c+6) log^2(k+1)). The constants are allowed to depend on c; the bound is XP, not FPT. More precisely the contribution with exactly m anomalous letters, ceil(c/2)<=m<=c, takes O_m(k^(8m+4)) arithmetic operations apart from constant-in-k order enumeration.

The algorithm is a finite-core reduction: remove the entire assigned triple of each letter having a constrained endpoint. All remaining spans form an ordinary decreasing laminar tree. Enumerate the order of the 3m exceptional tokens, then count the ordinary tree by rank categories and region-length vectors. A local marker-crossing criterion suffices; no actual large labels or arbitrary span signatures are stored.

## 1. A local equivalent of full marker shielding

Use the saturated event/triple correspondence of [A13](event-leading-numerator-agent13.md) and [A34](marker-shielding-factorial-growth-agent34.md), especially exact A34 blob `ad28bedeca8654b283d46bfe4d89c8e20238f545`. On k>=2 there are two endpoints F_k,L_k of the outer maximum root, and one ordered triple (F_a,M_a,L_a) per nonroot a. The labels of F_a,L_a are a and M_a is the occurrence of the minimum strict container p(a). All positions are distinct and F_a<M_a<L_a. The saturation assignment is recovered by the latest-closing smaller witness. A34 proved the exact characterization: strict interval containment is label-increasing, and whenever M_b lies strictly in I_a and a<p(b), a is a descendant of b in the minimum-container tree (allowing a=b). We now remove the tree-ancestry test.

**Lemma (local crossing exclusion).** Under the containment-increasing assumption, the exact shielding condition is equivalent to the following purely pairwise condition:

    If I_a and I_b cross, and a<p(b),
    then M_b is not strictly inside I_a.

Necessity follows because a descendant's span is contained in the ancestor's. For sufficiency, suppose M_b lies inside I_a and a<p(b). The spans meet. If I_b is strictly contained in I_a, then a is a container of b, so p(b)<=a, contradiction. Crossing is excluded by hypothesis. Thus I_a is contained in I_b (or a=b). If a is proper, a<b and p(a)<=b since b is a container. If p(a)=b we are done. Otherwise p(a)<b<p(b), and I_(p(a)) also contains M_b. By the same reasoning I_(p(a)) is contained in I_b. Repeating the strictly increasing parent chain, bounded by b, reaches b. This is exactly full shielding. Therefore the local rule, with increasing containment, is necessary and sufficient for a saturated triple diagram.

In particular the rule only needs relative comparisons of the parent label to a crossing letter; no transitive ancestor information is needed.

## 2. Exceptional triples and the ordinary tree

An ordinary letter is one with neither endpoint constrained; the maximum root is always ordinary. An anomalous letter has one or two constrained endpoints. Fix c and let m be the number of anomalous letters. Necessarily ceil(c/2)<=m<=min(c,k-1). Name them E_0<...<E_(m-1). Delete their triples F_E,M_E,L_E (the last token is the marker ASSIGNED TO E, not an arbitrary interior occurrence of label E). Every remaining pair of ordinary spans is disjoint or nested: crossing would constrain an endpoint of the larger one. Nesting is label-increasing. Retain the positions of every ordinary assigned marker within its own span, even if its parent label will be changed by reinsertion. After relabelling that marker to the nearest remaining ordinary container, the result is exactly an ordinary decorated decreasing plane tree: a nonroot ordinary node has a triple with its middle token anywhere in its span, and the root has only endpoints. This is the known zero-endpoint species. Conversely each original diagram gives a unique ordinary tree, order of exceptional tokens, and positions of those tokens among the ordinary events.

Fix the total order of the exceptional tokens, preserving F_E<M_E<L_E for each E; there are (3m)!/(3!)^m orders, independent of k. Number the tokens 0,...,3m-1, and number regions (between successive tokens, including exteriors) 0,...,R with R=3m. An ordinary event in region i precedes exceptional token j iff i<=j. Every ordinary tree event is assigned a nondecreasing region in its event order. This exactly specifies an interleaving, even if some regions are empty or exceptional tokens adjacent.

Use rank categories r=0,...,m for ordinary labels: r is the number of exceptional ranks strictly smaller than the ordinary label. Consequently E_a<ordinary label iff a<r. Counts n_0,...,n_m of the ordinary labels in these categories uniquely determine the actual exceptional rank set in [k]. There is no missing binomial factor for choosing that set; sum over these vectors. Category m includes the maximum root. In any ordinary subtree the root is the largest label of its assigned set. Its category is the highest nonempty category, and removing it means removing the largest label in that category, without a multiplicity factor. Distributing child label sets is by product of binomial coefficients in the categories. All actual comparisons between two ordinary labels are imposed by the decreasing-tree requirement, not merely by their category; within a category the forced largest-root selection implements this exactly.

## 3. Finite local checks

For each E_a let f_a,p_a,l_a be the indices of its F,M,L tokens in the chosen order (p_a here a position, not its parent label). Reject an exceptional order with a smaller interval strictly containing a larger label. Record the flags of constrained exceptional endpoints from crossing exceptional pairs: for f_a<f_b<l_a<l_b, mark F_b if a<b and L_a if a>b. Also precompute the smallest exceptional strict container index of each E, or sentinel m if none.

For an ordinary nonroot node of category r with opening region i, marker region t, closing region j (i<=t<=j), let u be the category of its nearest ordinary parent. Its relation to E_a is read off from i,j:

* Disjoint if j<=f_a or i>l_a.
* Ordinary contains E_a if i<=f_a and j>l_a. Require r>a; record r as a candidate minimum ordinary container category of E_a.
* E_a contains ordinary if i>f_a and j<=l_a. Require r<=a and record E_a among the exceptional containers of this ordinary node.
* Otherwise they cross. Require r<=a (ordinary label smaller), so the ordinary endpoint is free. If i<=f_a<j<=l_a, flag F_a, otherwise flag L_a. Require M_(E_a) outside the ordinary span, that is, not i<=p_a<j, because ordinary label <E_a<p(E_a).

For the other direction of the local crossing rule, a crossing E_a whose interval contains the ordinary marker (f_a<t<=l_a) invalidates the node precisely when E_a is smaller than the original minimum parent of the ordinary node. The original parent is the minimum of its nearest ordinary parent and the exceptional strict containers of the node. Therefore this rejection is simply

    u>a and all exceptional strict container indices of the node exceed a.

Every comparison here is determined by the fixed token order, node triple regions, node category and ordinary parent category. In particular no need to identify the parent label itself. The ordinary-ordinary pairs are laminar, have increasing containment, and impose no crossing rules.

At the end, for every E_a record the smallest category among ordinary strict containers of E_a (including category m from the global root). The minimum of those categories and the exceptional-container indices determines comparison of p(E_a) to any other exceptional rank: E_b<p(E_a) iff the minimum ordinary container category exceeds b AND the minimum exceptional strict container index exceeds b. Consequently the remaining exceptional-exceptional crossing-marker checks are finite tests on these recorded minima. Check both directions of the local rule. Union all endpoint flags (bitwise OR, not a sum) and require exactly c set bits and at least one set bit for every chosen E_a. Thus there are no unrecorded anomalous letters. Necessity and sufficiency follow from the local lemma, increasing containment, and the definition of constrained endpoints. Importantly, the flags are a set: a single anomalous endpoint may lie in arbitrarily many ordinary spans and must only be counted once.

## 4. Polynomial dynamic program

For each fixed exceptional token order, compute integer counts of ordinary decorated subtrees and ordered forests. State data:

* parent rank category u (0..m);
* category-count vector n=(n_0,...,n_m) of ordinary labels;
* region-length vector ell=(ell_0,...,ell_R), the numbers of ordinary events assigned to each region;
* endpoint flag mask of length 2m accumulated from ordinary nodes;
* minimum ordinary-container categories for each exceptional label, with sentinel m+1 if no container observed.

The empty forest has zero vectors, zero mask, all minima sentinel, count 1. Concatenate a nonempty first child tree and a remaining forest using disjoint category label sets, with multiplier product_r binom(n_r,a_r) for the first child's counts a. Concatenation is allowed iff the last occupied region of the first child's event word is <= the first occupied region of the rest (or the rest is empty). Add the count/region vectors, OR the masks, take componentwise minima. This is an ordered sequence with unique first component. The category labels of the parent have already been excluded, so if the child's largest category equals its parent's the actual child root is still smaller.

For a nonempty ordinary subtree with category counts n, let r=max{a:n_a>0}. Require r<=u, remove its unique largest root, and use an ordered forest on counts n-e_r with parent category r. Choose opening and closing regions i,j bracketing all the forest's occupied regions, then marker region t between them. The ordinary root's assigned marker can be inserted in exactly ell_t+1 places in that region: between consecutive events of that region and at its two boundaries, or in the unique empty-region gap if ell_t=0. Root endpoints bound the choices even if the forest is empty. Insert the endpoints and marker by incrementing those three region counts. Apply the local checks in section 3, OR their flags and take minima of container categories. Multiply by ell_t+1. This is exactly the ordinary subtree construction with one assigned marker at any internal gap, but also respects the special-token interleaving. Every constructed region-annotated word has a unique inverse removing the root's marker and endpoints, then reading its ordered forest. Ancestor markers inserted later do not change relative exceptional token positions, and their insertion gaps already account for all ordinary descendant events. Thus no hidden ancestor state is required.

The global root has largest category m, no assigned marker, and endpoints in regions 0,R; all exceptional tokens are strictly inside it. Remove this root and sum the forest counts with parent category m and total k-m-1 labels over all category-count vectors. Apply the final exceptional checks, adding category m as a container of every exception, and checking the union of flags with the fixed exceptional-exceptional flags. The k=1 case is 11, and c=0 is the known B_k formula. Every accepted state represents exactly a valid full saturated diagram, by the local characterization; each such diagram is uniquely recovered by its exceptional rank set, exceptional token order, ordinary tree and region annotations. Summing over m and token orders therefore counts [t^c]A_k(t) without omissions or duplication.

## 5. Complexity

For fixed m, each category count is <=k, each of the 3m+1 region lengths <=3k, and there are m+1 parent categories, 2^(2m) masks and (m+2)^m minima vectors. So the total possible states, including all category counts of total at most k, is O_m(k^(4m+2)). The tree transitions enumerate finitely many i,t,j and use local tests O_m(1). Forest convolution is bounded by the square of the state count: each pair of first tree and rest forest with count vectors summing to at most k is combined at most once per parent category. Empty forests cost only a constant base case. Precompute binomial coefficients up to k. The total arithmetic bound is O_m(k^(8m+4)), space O_m(k^(4m+2)) integers. Looping over exceptional orders and m<=c multiplies by a constant depending on c, not k. This bound is intentionally conservative; the sum constraints on vectors can reduce exponents.

Intermediate integers count at most all orderings of O(k) ordinary event tokens and their assignments to 3m+1 regions, on a fixed set of <=k distinct labels. Thus their bit-length is O_m(k log(k+1)); the binomial multipliers are also of polynomial bit length. Schoolbook arithmetic gives the stated bit-time. No growing-c or uniform FPT claim is made. The novelty here relative to the prior exponential full signature recurrence is the polynomial bound at every fixed endpoint count, not the existence of an exact recurrence alone.

## 6. Reproduction

[Python](../sims/fixed_endpoint_dp_agent27.py) implements the rank/region recursion with sparse state dictionaries and no hardcoded positive-c values. Local exact PASS against A34's frozen coefficient table `144f60ea4efce3d8ecf2b08271a4cba818dcbe42`, the prior one-endpoint theorem, and the newly proved complete second-stratum formula:

k,c | count | decomposition by number m of anomalous letters
---|---:|---
4,2 |18| m=1:2, m=2:16
5,2 |1300| m=1:120, m=2:1180
6,2 |79288| m=1:6288, m=2:73000
7,2 |4886232| m=1:340944, m=2:4545288
9,1 |8898794496| m=1 only
4,3 |0| none
5,3 |336| m=2:88, m=3:248
6,3 |43292| m=2:9812, m=3:33480
5,4 |12| m=2:4, m=3:8, m=4:0
5,5 |0| none

These exact checks are not premises of the theorem. The previous all-k c=1 and c=2 closed formulas remain considerably faster to evaluate. The general DP solves the fixed-c counting problem by a uniform finite-core method; simple closed forms/asymptotics for all higher c, efficient growing-c enumeration, and the complete 1221 Song component remain separate open directions. No original count change.
