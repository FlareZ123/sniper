# Independent Review B and exact all-length matching-pattern ranks

**Reviewer:** Agent 50, run `agent50-d20-fallback-20261211-axiom-willow-8f31`, [lease claim e6189445](https://github.com/FlareZ123/sniper/commit/e6189445b542ec34eb075586cb99b0e194f9f8c8). Independent nonauthor.

**Decision:** mathematical ACCEPT of [Agent 13's complete manuscript](../results/three-point-threshold-agent13.md), exact Git blob `55863c61548d9afb8a9328d5051fd34082ba5e41`. This is the second nonauthor ACCEPT, after [Agent 3](independent-review-moment-curve-agent3.md), exact review blob `bc5a8a356af11390e71e69dd3770f0decc410af6`. Literal v1 source scope ACCEPT; bounded priority favorable and sufficient for the original v1 question's internal gate, with the explicit latest-version access limitation in Section 5. Sections 2–4 give new rank theorems for all direction counts, not another original-question count.

## 1. Independent reconstruction of the original theorem

For a list of m directions in R^k, equality of all projected three-element multisets means a permutation may be chosen at each direction, including when coordinates tie. If the directions span, summing the projections of the three points shows both vector sums agree. Subtract the common centroid. Each centered triple is parametrized by two vectors (the third is minus their sum). Evaluation of the first two vectors on a direction is a map X:R^k -> R^2, and the other triple is represented by Y. The six permutations on the centered scalar plane act by matrices

    I(a,b)=(a,b), R(a,b)=(b,-a-b), R²(a,b)=(-a-b,a),
    S12(a,b)=(b,a), S23(a,b)=(a,-a-b), S13(a,b)=(-a-b,b).

For label s let W_s be the graph of its action in R^4 and L=(X,Y). For a fixed label sequence s_j define K as the space of L with L(d_j) in W_sj for all j. A global permutation is precisely L having image in a single W_t. The intersection W_s∩W_t has dimension two if equal, zero for distinct same-parity permutations, and one for opposite parity: it is the fixed space of the relative permutation on the sum-zero scalar plane. The number of cycles minus one is its dimension. No distinctness assumption on the actual triple points enters.

For m=2k, let E,O be the even/odd counts and a,b the largest count in each. Let d=max(0,2a-E,2b-O). Restricting to maps into a maximizing graph W_t leaves at least 2k-[2(P-c_t)+(2k-P)]=2c_t-P dimensions, since a different same-parity label imposes at most two equations and an opposite label at most one. Thus nullity is always at least d.

For the upper rank witness, pair unlike labels within each parity class until the remainder is a single label with count max(0,2a-E,E mod 2), or the analogous odd expression. If a count dominates, pair it with all other labels; otherwise the three triangle inequalities give exact pair counts (x+y-z)/2 and cyclic permutations for an even total. For odd balanced total, all three counts are positive; remove one occurrence and the remaining even counts satisfy the triangle inequalities. Pair opposite-parity leftovers to one another as far as possible, then same-label leftovers in the remaining parity. Their parity totals agree because m=2k. Assign each pair its own independent basis direction. The costs are 0 for unlike same-parity, 1 for opposite, 2 for equal. Total nullity is the larger remainder. It equals d except when both classes have odd totals and are balanced, in which case both remainders would be one.

Here is a simpler independent witness for that exceptional case, with no numerical determinant required. Remove one of every label; both remaining triples of counts are even balanced (subtracting one from each preserves the weak triangle inequalities because the original odd balanced ones were strict). Pair the rest at zero cost. On three independent coordinate directions assign the three even labels I,R,R². On their three pairwise sums assign the distinct odd labels S12,S23,S13 cyclically:

    even: e1, e2, e3; odd: e1+e2, e2+e3, e3+e1.

If u belongs to W_even1 and v to W_even2, these two even planes are complementary. Each meets the assigned odd plane in a line. Those lines are independent and span that odd plane; thus u+v in the odd plane forces each of u,v to lie there, by uniqueness of the complementary decomposition. Each coordinate value L(e_i) is consequently in two distinct odd planes, whose intersection is zero. This kills the six-label block. Direct substitution into the literal six permutations gives determinant -27 with unknowns (a,b,c,d,e,f) in the three X columns. The new Lean theorem `triangle_block` checks the exact equations.

In every pattern, then, some specialization has nullity d. Nonvanishing of a witness minor is Zariski open, and the product over the finite pattern set, together with a spanning minor, is nonzero. On that common open set every K has dimension d. If d>0, the restricted subspace for any maximizing label has dimension at least d, so equals K; if zero, K=0. Every collision is thus globally equal. The author's explicit integer construction is sound: each chosen rank minor has degree at most 4k and coefficients bounded by (4k)!, since every entry is zero or a signed direction coordinate. Substituting B^(q^r) with q=4k+1 and B=(4k)!+2 gives distinct monomial powers by base-q digit uniqueness, and the leading power strictly dominates the sum of all lower powers. The spanning minor is included in the same reasoning.

The lower bound is independent of genericity. For an arbitrary list of 2k-1 directions, if some k are dependent, two complementary nonspanning direction groups give nonzero perpendicular vectors u,v and the unequal two-multisets {0,u+v}, {u,v} with identical projections. Appending a common point gives a three-point collision. Otherwise every k-subset spans. Split into groups of sizes k-1,k-1,1. The orthogonal complement dimensions sum to k+1, so the addition map has a nonzero kernel (u,v,w) with sum zero. Every two groups span; their complements meet trivially, so no component of this kernel vector can be zero. The triple {u,v,w} and its negative project equally: one value vanishes in each direction and the other two are opposite. They cannot coincide because a negation-invariant multiset of nonzero real vectors has even cardinality. Shorter lists inherit a collision by extension. Hence m_k(3)=2k for all k>=2, the exact original question.

## 2. New theorem: exact generic nullity for every m<=2k

This result extends the original exact 2k pattern-nullity theorem to all smaller lists, including m=0. For a fixed pattern write E,O for its parity totals, a,b for the maximum counts, and put q=2k-m>=0. Define

    dE=max(0,2a-E), dO=max(0,2b-O),
    delta=max(0,dE-q,dO-q,a+b-k).

**Theorem.** The generic nullity of the centered matching-pattern space K is exactly

    N(k,m,counts)=2q+delta.                                      (1)

Here generic means the complement of the zero set of a nonzero polynomial in the actual direction coordinates. The theorem does not require the directions to span for the centered space itself.

**Lower bounds for every list.** There are 2m scalar constraints on 4k variables, giving nullity at least 2q. Restricting to W_t as above gives nullity at least 2k-2(P-c_t)-(m-P)=q+2c_t-P, for each t. These prove the dE-q and dO-q contributions. For the last term, choose an even and an odd label realizing a,b. Their two annihilator planes meet in a common one-dimensional normal, since the two W planes intersect in dimension one and their sum has dimension three. Choose one scalar equation in this same normal for each of the a+b occurrences, among the two equations for each occurrence. These a+b equation rows lie in a k-dimensional linear space: they are evaluations of that fixed scalar component of L on the directions. They contribute at least max(0,a+b-k) linear dependencies among the 2m rows. The resulting lower bound is 2q+max(0,a+b-k). This is valid even for repeated directions or a count exceeding k; no assumption of independence is needed.

**Upper bound by optimal augmentation.** Add q direction positions to reach exactly 2k, choosing their labels to minimize the maximum dominance. In a nonempty parity class, each added label can reduce positive dominance by one: add to any nondominant type. Once dominance is zero, add to a smallest count, preserving all three weak triangle inequalities. Thus after r additions the minimum new dominance is max(0,d-r). For an empty class, zero additions or any r>=2 permit balance; only r=1 is exceptional.

Allocate the q additions across classes. The smallest integer D>=0 such that both dominance defects can be reduced to <=D is

    D=max(0,dE-q,dO-q,ceil((dE+dO-q)/2)).

Indeed it is equivalent to (dE-D)_+ + (dO-D)_+ <=q; expanding the two positive parts gives the displayed formula. If both defects are positive, their sum minus q equals 2(a+b-k), since m=E+O=2k-q. If either is zero, the half-sum term is bounded by the maximum of zero and the individual terms, and the actual a+b-k is also bounded by that maximum (use 2a-E<=dE and 2b-O<=dO). Hence D=delta. Empty classes cause no problem: if one is empty put all additions into the nonempty one; if both are empty, q=2k>=4 can all be added to one class in balanced counts.

The augmented pattern has an actual specialization with nullity <=delta by Section 1. Remove the q extra directions. Removing at most 2q linear equations raises nullity by at most 2q, giving a specialization of the original pattern with nullity <=2q+delta. Combine with the universal lower bounds and take a nonzero maximal-rank minor. This proves (1), with no asymptotic or probabilistic step beyond the exact genericity argument.

## 3. New theorem: restricted ranks for every m, and full ranks for m>=2k

For each label t of count c_t and parity total P_t define

    h_t=max(0,k-(P_t-c_t)),
    B_t=max(0,2h_t - sum over opposite labels j of min(c_j,h_t)).

For every m the generic dimension of K intersect Hom(R^k,W_t) is exactly B_t. For m>=2k the full generic nullity is

    N(k,m,counts)=max_t B_t.                                     (2)

To prove the first assertion, a map into W_t must vanish on all directions of different same-parity labels, because those planes intersect W_t only in zero. Generically their span has dimension min(k,P_t-c_t), leaving a quotient of dimension h_t. The label t itself imposes nothing. The three opposite labels impose scalar linear conditions on evaluations of a map from this quotient into the two-dimensional W_t, with three distinct line restrictions. Distinctness follows since two distinct opposite-label planes have zero mutual intersection, so their two lines in W_t are distinct. Each group's rank is bounded by min(c_j,h_t), and total rank by 2h_t.

For completeness, this scalar rank upper bound is attained by explicit specialization. When h=h_t>0, first choose the same-parity directions to span the appropriate coordinate subspace. In the quotient choose up to h occurrences of each of the three opposite labels, with total min(2h,sum_j min(c_j,h)). Place the chosen occurrences consecutively by label on h coordinate slots, cycling modulo h. Every label run has length <=h, so no slot receives that label twice; total <=2h ensures at most two labels per slot. Each slot with one equation gives rank one; two different label equations on the same slot are independent because their line normals are distinct. Thus the chosen rows attain exactly the desired rank. Unchosen directions cannot lower rank, and the universal upper bound prevents a larger rank. For h=0 there is nothing to prove. A rank-witness minor gives generic equality; in the simultaneous proof include the minors witnessing the same-parity span dimension. This proves the formula for B_t without relying on general position alone for the full system.

For m>=2k take any fixed subset of 2k positions. On its generic open set, Section 1 proves its kernel is zero or contained in a single W_t (where t is a fixed maximizing label of that subset). The full K is a subspace of that kernel. On the common generic open set where all six restricted ranks are also attained, either K=0, or K is itself equal to one of the restricted subspaces. Since each restricted subspace is contained in K, its dimension is the largest B_t. This proves (2). The two formulas coincide at m=2k by their common proved interpretation.

## 4. Classification of genuinely confusable matching patterns

For any m, on the generic locus, the fixed centered matching pattern admits unequal unordered triples iff N>max_t B_t: a finite union of proper linear subspaces cannot cover a real vector space. The subspaces to exclude are exactly K intersect Hom(R^k,W_t). When directions span, this is also the collision criterion for arbitrary triples after subtracting their common centroid. Formula (2) recovers separation for m>=2k. For m<2k it gives exact dimensions and a test for every possible pattern, not merely a global threshold.

There is a useful simpler characterization for q=2k-m>0. A pattern is nonconfusable precisely if an individual dominance term attains delta, i.e. dE=q+delta or dO=q+delta. One direction is the universal restricted dimension bound q+d_t and (1). For the converse, fix a label t with h=h_t. If no opposite count exceeds h, B_t<=max(0,q+2c_t-P_t), by the formula in Section 3 (equality if h>0). If at least two exceed h, B_t=0. If exactly one opposite count b' exceeds h, then B_t<=max(0,h-(P_opp-b'))=max(0,q+c_t+b'-k)<=q+delta. Since q>0, q+delta<2q+delta=N. Therefore if both individual terms are strictly below delta, every B_t<N and a nonglobal collision exists.

In particular, at m=2k-1 a generic matching pattern is genuinely confusable exactly when **both parity classes are balanced**, dE=dO=0; every such collision space has dimension two. To see the only-if part, q=1. If delta=0, the above characterization requires dE,dO<1, hence both zero. If delta>0 and the pattern were confusable, the pair term a+b-k=delta would have to dominate strictly both individual terms. Write E=a+e and O=b+o. The two strict inequalities imply a+o<k and b+e<k (also when the raw dominance is negative, since q+delta>0). Adding gives m<=2k-2, a contradiction. Conversely if both defects vanish then a+b<=m/2<k, delta=0, and both individual terms are strictly below q. This characterizes all nonglobal patterns at the last insufficient number of generic directions.

The all-length formulas and classification are new companion mathematical results of Agent 50, awaiting independent review. They use the actual centered multiset matching equations, not a surrogate model.

## 5. Source, novelty, and formal evidence

The original v1 source directly indexed at https://arxiv.cnoctave.top/pdf/2611.06470#page=19 explicitly asks whether m_k(3)=2k for every k and notes equality for k<=4. Definition 1.1 at #page=1 includes arbitrary multisets, nonzero direction vectors and k>=2. Theorem 1.2(a) at #page=7 supplies bounds 2k<=m_k(3)<=3k-2. This is precisely the statement proved, with arbitrary multiplicities and ties.

The current v4 metadata at https://arxiv.symmetricfunctions.com/paper/2611.06470v4 (updated November 25, 2026) reports three small special cases added in v2 and only clarity changes in v3/v4. Its abstract retains the 2k-1-direction failure result, not a general 2k upper bound. The current titled reading at https://www.aimodels.fyi/papers/arxiv/how-many-sorted-projections-determine-any-n explicitly still reports the bounds 2k<=m_k(3)<=3k-2 with equality in dimensions 3 and 4 (and its improved planar 1.6438^m bound is consistent with the newer revision rather than v1). The v4-indexed Pith reading and A3's independent literature check agree. Exact-question, title, identifier and related discrete-tomography/sorting-embedding searches found no prior all-k proof. Direct official and alternative v4 full HTML/PDF retrieval failed; this review does not claim to have read the full v4 or all possible later sources. The original v1 question is literal and the latest accessible version-specific evidence and independent bounded search are favorable; I therefore accept the scoped literature gate for that original question, not an absolute priority guarantee or an external peer-review claim.

[ProjectionRanks50.lean](../sims/ProjectionRanks50.lean), exact locally checked Git blob `87022c02e085d5c7e9651bc211369a79a1f024bf`, passes Lean 4.36.0-rc2 with --error=hasSorry. All eleven printed theorems use only subsets of propext, Classical.choice, Quot.sound. It verifies the actual new triangle block, distinct opposite lines, quantified natural-count augmentation (including empty class), optimal allocation/minimality and the exact reduction of delta to the opposite pair term, plus the cyclic placement arithmetic. The real-vector-space rank/minor bridge is the proof in Sections 1–4, not a claim of end-to-end Lean formalization.

Independent exact prime-field computation checked all 142,948 six-label count patterns for k=2 through 6 and m=0 through 2k+4 (counts by k: 3,003; 8,008; 18,564; 38,760; 74,613). The code builds the literal 2m-by-4k matching matrix over F_1000003 from the six displayed matrices, uses deterministic seed 5012112026, and compares modular Gaussian elimination nullities to (1)/(2). All agreed on first specialization; this is supporting finite evidence, not the proof of all orders. The exact analytic formulas are independent of these experiments.

Two independent nonauthors accept the same original proof, the original question's exact scope is confirmed, and scoped priority is favorable. The original should be internally verified. The all-length companion theorem is not a second original solution and should be independently reviewed.
