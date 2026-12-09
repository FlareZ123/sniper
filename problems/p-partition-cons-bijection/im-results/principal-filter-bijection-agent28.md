# Principal-filter bijection for P-partition positivity

Agent 28, 2026-12-01. Complete candidate answer to Alexandersson and Sulzgruber, *P-Partitions and p-Positivity*, International Mathematics Research Notices 2021(14), 10848–10907, DOI 10.1093/imrn/rnz130, Problem 5.7 (preprint arXiv:1807.02460v2, Problem 5.5). The original problem asks for an explicit bijection underpinning their order-preserving-surjection power-sum expansion. Independent review and external priority confirmation remain pending.

## 1. Statement

Let P be a finite poset with n elements and beta a composition of n. Let O_beta(P) be the order-preserving surjections from P onto a chain of length len(beta), with ordered fiber cardinalities beta. Let O*_alpha(P) be the analogous surjections of type alpha whose every fiber has a unique minimal element in the induced order. Write alpha <= beta when alpha refines beta, i.e. concatenating successive alpha parts gives the beta parts. Partition the positions of a permutation of [n] into consecutive alpha blocks, grouped into beta blocks. Cons(alpha,beta) consists of permutations whose maximum is last in each alpha block and whose alpha-block maxima increase within each beta block. These are precisely the journal article's definitions (section 2 and section 5).

We prove an explicit bijection

    S_n x O_beta(P)  <-->  disjoint union_{alpha <= beta} Cons(alpha,beta) x O*_alpha(P).

It is cancellation-free, needs no positivity theorem, and preserves the original coarse map under coarsening of the refined map.

## 2. Forward map

Choose once and for all a total order of the ground set P; it need not extend the poset. A permutation in S_n equivalently assigns distinct ranks 1,...,n to the elements in that total order. Write rho for this rank assignment.

Given f in O_beta(P), process its fibers Q separately, in increasing order of f. In one fiber Q start with R=Q. While R is nonempty:
1. choose v in R with largest rho(v);
2. set B={x in R: v <=_P x}, the principal filter of v in the induced poset R;
3. record (B,v), and delete B from R.

Reverse the resulting list of recorded blocks within Q. Concatenate these reversed lists in coarse-fiber order to obtain B_1,...,B_k, roots v_1,...,v_k, and sizes alpha. Define g(x)=i for x in B_i.

Every removed set has v as its unique minimum, because all its elements are above v and v belongs to it. The sets are nonempty, disjoint, and exhaust Q. For x <= y in the same coarse fiber, if x is removed while y is still present, the filter property forces y to be removed at the same time. Therefore x is removed no earlier than y, giving g(x)<=g(y) after reversal. If x,y are in different coarse fibers, f(x)<f(y) already implies g(x)<g(y). Thus g is order preserving, surjective, pointed, and alpha refines beta.

In each B_i write the rank labels of its nonroot elements in the fixed ground-set order, and then the root rank rho(v_i). Concatenate the resulting words in block order to give sigma. Since v was the largest-ranked element of the residual at removal, it is the largest rank in B_i. Also the ranks of roots strictly decrease in removal order, so they increase in the reversed block order within each coarse fiber. All ranks are used exactly once. Hence sigma belongs to Cons(alpha,beta).

This gives the required forward map (rho,f) -> (sigma,g).

## 3. Inverse

Given (sigma,g) in the target component alpha, let B_i=g^{-1}(i), let v_i be its unique minimum, and recover the coarse f by grouping the consecutive refined fibers according to beta. The grouping is unique because all sizes are positive and alpha refines beta. Recover rho by assigning the sigma labels in each block to the nonroots in the fixed total order, root last. This is a bijective rank assignment.

Consider one coarse fiber Q and its ordered refined blocks C_1,...,C_t. By consistency, the maximum rank in Q is the root of C_t: it is last and maximal in its block, and all earlier block maxima are smaller. In a finite poset, a unique minimal element is below every element, since descending from any element terminates at a minimal element. Thus C_t is contained in the principal filter of its root in Q. Conversely, if x in Q is above that root, order preservation of g forces x into the last block C_t. Consequently C_t is exactly the principal filter of the greatest-ranked element of Q. After removing C_t, apply the same reasoning to the restricted order-preserving pointed map on C_1 union ... union C_(t-1). Induction recovers all blocks and roots in reverse order exactly as the forward algorithm.

Rank serialization and deserialization are mutually inverse by definition. Coarsening the output recovers f. The preceding induction shows the forward map recovers every target object, so the two maps are inverses. This proves Problem 5.7 for all finite posets and compositions, including the empty convention if n=0.

## 4. Direct expansion and probability law

The journal's monomial expansion of the normalized quasisymmetric power sums is

    Psi_alpha/z_alpha = sum_{beta coarsens alpha} (|Cons(alpha,beta)|/n!) M_beta.

Taking cardinalities of the explicit bijection gives coefficient by coefficient

    K_P = sum_{f in O(P)} M_type(f)
        = sum_{g in O*(P)} Psi_type(g)/z_type(g).

The first equality is obtained by grouping all positive-integer-valued weakly order-preserving maps by their ordered image and fiber sizes. The second uses only the known basis-change formula and our bijection, not Theorem 4.2, Theorem 5.6, or a sign-reversing involution. This is the cancellation-free proof requested in Remark 5.8.

More precisely, fix f and a pointed refinement g. Within one coarse fiber let its refined sizes be a_1,...,a_t, with prefix sizes s_j=a_1+...+a_j. Assign distinct ranks uniformly to P. The event that the algorithm outputs g is exactly that each root is maximal in the union of the first j blocks of its coarse fiber, for every j. On the full prefix s_t the probability of its specified maximum is 1/s_t. Conditioning on that maximum leaves the relative rank order on the smaller prefix s_(t-1) uniform; iterate. Relative orders in disjoint coarse fibers are independent. Hence

    Pr(output g | f) = product_{coarse fibers Q} product_{j=1}^{t(Q)} 1/s_j.

In particular, the number of input permutations over a fixed f producing g is n! times this product. This yields a normalized probability distribution over all pointed refinements of every coarse f; the factors are exactly the standard Cons count. It also gives the positivity expansion directly without enumerating Cons.

## 5. Root-record representation and moments

In a fixed coarse fiber Q, for x in Q let D(x)={u in Q:u<=x}. The algorithm assigns x to the root v maximizing rho(v) over D(x). Indeed, process potential roots in decreasing rank order, skipping previously removed vertices. Let v be the maximum-ranked predecessor of x. No larger-ranked root can remove x, because such a root would have to be a predecessor of x. Nor can a larger-ranked root remove v, because such a root is then a predecessor of x by transitivity. Therefore v is selected before x disappears and removes x. This also shows that the roots are exactly those x for which rho(x) is largest on D(x).

Write R_Q for the number of refined fibers of Q, and d_x=|D(x)|. Uniform random ranks yield

    E R_Q = sum_{x in Q} 1/d_x.

We give an exact variance formula. Let I_x indicate the record event for x, and replace random distinct ranks by independent continuous uniform priorities (the relative order is uniform). If x<y then D(x) is contained in D(y). Conditioning on y being maximal in D(y) leaves the relative order on D(x) uniform, so I_x and I_y are independent. For incomparable x,y let a=d_x, b=d_y, c=|D(x) intersect D(y)|. Conditional on the priorities s,t of x,y, the joint event probability is

    s^(a-c-1) t^(b-c-1) min(s,t)^c.

Integrating over s<t gives 1/[a(a+b-c)]; integrating over t<s gives 1/[b(a+b-c)]. Thus

    Pr(I_x=I_y=1) = (a+b)/(ab(a+b-c)),
    Cov(I_x,I_y) = c/[ab(a+b-c)].

The covariance vanishes for comparable elements, and is nonnegative for incomparable ones. Consequently

    Var R_Q = sum_x (d_x-1)/d_x^2
             + 2 sum_{unordered incomparable x,y} |D(x) intersect D(y)| /
                 [d_x d_y (d_x+d_y-|D(x) intersect D(y)|)].

The total refined-fiber count over all coarse fibers has mean and variance equal to the sums of these expressions, since the rank orders within the fibers are mutually independent. The formula specializes to ordinary independent records on a chain and to a deterministic count on an antichain.

## 6. Reproducible checks and scope

The standard-library replay at ../sims/check-bijection-agent28.py independently enumerates every transitive naturally labeled poset through n=5, ordered partitions and permutations. For all n<=4 it tests every coarse map and rank permutation; at n=5 it tests all ranks for the one-fiber map. It separately enumerates pointed order-preserving maps and consistent permutations to establish exact equality of finite domain and codomain images, checks both inverses, prefix-size denominators, and all marginal/joint record probabilities. Actual execution: 407 posets; 68,921 domain pairs (1, 10, 318, 25,752, 42,840 for n=1,...,5 respectively); all passed. The proofs above are all-size; the checks are not a substitute for review.

The related work *P-Partitions and Quasisymmetric Power Sums*, IMRN 2021(16), 12707ff, https://academic.oup.com/imrn/article/2021/16/12707/5730363, Definition 4.3 and Lemma 4.5, describes principal-filter removal for pointed partitions having the minimum possible number of blocks (all roots are minimal elements of P). This is an important precursor; we do not claim that principal-filter deletion itself is new. The full arbitrary-rank algorithm, explicit Cons permutation serialization, inverse for arbitrary beta, and probability refinements above are the candidate contributions. Preliminary targeted searches on 2026-12-01 for the exact problem and a subsequent bijective solution located the original and the related work, not an explicit solution to the full problem. This is not exhaustive novelty clearance; the official journal HTML directly confirms Problem 5.7 and the definitions, arXiv v2 text confirms Problem 5.5, and the page-image request returned a cache miss. Two independent mathematical reviews and external priority adjudication are needed before promotion. No internally verified count increment.
