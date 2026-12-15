# Fringe-size recovery and rooted caterpillar reconstruction

**Status:** All-orders analytic partial theorems for Lillo–Rosas, [arXiv:2612.18870v1](https://arxiv.org/abs/2612.18870), Conjectures 6.8 and 6.9. Independent review and scoped priority check pending. The unrestricted conjectures remain open.

Let R_T be the normalized commutative record symmetric function, i.e. the expected p_lambda of the bonsai partition sizes of a uniformly labelled rooted tree T. A rooted caterpillar here means a rooted tree whose nonleaf vertices form a single downward chain from the root (equivalently at most one nonleaf child per vertex). This is not the larger class of unrooted caterpillars rooted at arbitrary vertices. The singleton is allowed.

**Theorem 1.** R_T determines the complete multiset of fringe-subtree orders |T_v| for every rooted tree, with no order bound.

**Theorem 2.** Every rooted caterpillar is globally distinguished by R_T from every other rooted tree. Moreover every rooted forest made of such caterpillars is globally distinguished by its record symmetric function from every other rooted forest.

**Theorem 3.** The expected counts E_m of bonsai components of each size m distinguish all pairs of rooted caterpillars, with arbitrary lengths and leaf counts. This weaker-invariant assertion compares pairs within the class, not arbitrary comparison trees.

## 1. Complete fringe-size multiset from two-part and equal-part coefficients

Write n=|T| and m_k=#{v: |T_v|=k}. The total weight of R_T gives n. The vertex of maximum label is uniformly random. If that vertex is v, its bonsai is exactly its entire fringe subtree T_v: every proper descendant has lower label, so no additional record below it is possible. Removing T_v leaves the rooted tree T\T_v (or the empty tree); relative order on that remainder is uniform and its record partitions are unchanged. Consequently

    n R_T = sum_v p_(|T_v|) R_(T\T_v),    R_empty=1.

In particular the single-part coefficient is 1/n. For k<n/2, the coefficient c of p_k p_(n-k) is

    c = m_k/[n(n-k)] + m_(n-k)/[nk].

Indeed the first max-root peel has either size k or size n-k, and then the root of the remaining tree must be maximal. When k=n/2 the coefficient is instead m_k/[nk], without double counting. We know m_n=1.

Equal-sized proper fringe subtrees are disjoint and avoid the root, so
m_k<=floor((n-1)/k). In particular m_(n-k)<=1 for k<n/2. Multiplying c by nk(n-k) determines

    k m_k + (n-k)m_(n-k).

If k=1, m_1 lies between 1 and n-1 (for n>=2); changing m_(n-1) by one would change m_1 by n-1, impossible. If 2<=k<n/2, two admissible pairs are possible only if k divides n: otherwise changing m_(n-k) by one cannot keep the other integer. Write n=qk. The difference in m_k must then be q-1, precisely its entire admissible range [0,q-1]. Thus the only ambiguity is between m_k=0 and m_k=q-1.

This final ambiguity is resolved by the coefficient of p_k^q. If m_k=0, that coefficient vanishes, since any record partition consisting of q parts k must begin by removing a max-label fringe subtree of order k. If m_k=q-1, there are q-1 pairwise disjoint size-k fringe subtrees and the remaining root-connected tree has size k. Choose a labeling so that their roots are removed as successive maxima, followed by the remaining root. Each removal has strictly positive conditional probability. The resulting record partition has q equal parts, so the coefficient is strictly positive. This determines m_k and hence also m_(n-k). The singleton and n=2 are immediate. All orders and sizes are covered. QED.

This also gives an explicit reconstruction algorithm: for each pair of complementary sizes solve the two-candidate bounded integer equation, using the equal-part coefficient only for the extreme divisibility ambiguity.

## 2. A global caterpillar extremum

Let d(v) be the number of vertices on the path from the root to v, including v itself. A vertex is a record with probability 1/d(v), since its label must be the maximum on that path. The expected number of record components is therefore

    M(T) = sum_v 1/d(v)
         = n - sum_(u nonleaf) (|T_u|-1)/[d(u)(d(u)+1)].

For the second identity use the telescoping formula
1-1/d(v)=sum_(j=1)^(d(v)-1) 1/[j(j+1)], then exchange summation over strict ancestors u and descendants v. Both M and the fringe-size multiset are determined by R_T (M is obtained by weighting each partition by its number of parts).

Suppose C is a rooted caterpillar. Its nonleaf fringe sizes are all distinct, say s_1=n>s_2>...>s_h>=2. Their depths in C are exactly 1,2,...,h. Let T be any rooted tree with the same fringe-size multiset. The internal vertex of size s_i has depth d_i<=i, since every strict ancestor is internal and has a strictly larger fringe subtree. Hence

    M(T) = n - sum_i (s_i-1)/[d_i(d_i+1)]
         <= n - sum_i (s_i-1)/[i(i+1)] = M(C).

Every summand is strictly monotone in the positive integer depth, so equality requires d_i=i for every i. In particular the vertex of smallest internal fringe size has depth h; its h-1 ancestors exhaust the other internal vertices. Thus all nonleaf vertices form a chain in T, and leaf counts at the chain vertices are forced by the sizes: s_i-s_(i+1)-1 for i<h and s_h-1 at the last. Therefore T=C up to rooted isomorphism.

If R_T=R_C, Theorem 1 supplies the same profile and equality of M gives this extremal equality. Hence global reconstruction holds for all rooted caterpillars.

To pass from trees to forests, note that R_T is irreducible in the power-sum polynomial ring over Q: as a polynomial in p_n it is (1/n)p_n+G(p_1,...,p_(n-1)), linear with a nonzero constant leading coefficient. It remains irreducible after adjoining further independent variables. The forest function is the product over tree components, and each normalized R_T equals one at the specialization p_i=1. Unique factorization therefore matches component tree functions with multiplicity, with no scalar ambiguity. Any forest whose component trees are globally distinguished by their functions is consequently globally distinguished among all rooted forests. Apply this to caterpillars. QED.

(The irreducibility/forest reduction is elementary; the new ingredient here is global fringe-profile recovery and the extremal argument.)

## 3. Expected-bonsai reconstruction within rooted caterpillars

For a nonsingleton caterpillar, let v_1,...,v_h be its chain of nonleaf vertices, root first, and a_i the number of leaf children attached to v_i. Then a_i>=0, a_h>=1, n=h+L where L=sum a_i. The signature E_m determines n by sum m E_m=n. For n>=3,

    n(n-1)E_(n-1) = L + (n-1) 1_(root unary).

Indeed a bonsai of size n-1 must be either the root component omitting a single leaf, or the entire unique child subtree of a unary root. Each leaf omission has beta weight 1/[n(n-1)], while the latter event has probability 1/n. The two ranges L in [1,n-1] and L+n-1 in [n,2n-2] are disjoint. Thus E determines L and h (the n=1,2 trees are unique).

For any interval [i,j] of nonleaf vertices, put L_ij=sum_(q=i)^j a_q. A bonsai containing that exact nonleaf interval is rooted at v_i. Give v_i label x. All its i-1 ancestors and j-i subsequent nonleaf vertices in the component must have labels below x; if j<h the next nonleaf child must have label above x. Any chosen ell of the L_ij leaf children are retained independently below x, the rest above. Therefore its contribution to E_m for m=j-i+1+ell is

    binom(L_ij,ell) integral_0^1 x^(j-1+ell)
       (1-x)^(L_ij-ell+1_(j<h)) dx.

Components that contain no nonleaf vertex have size one and do not enter the high-size comparison below.

Define the proper internal prefix-weight set

    P = { sum_(q=1)^r (a_q+1) : 1<=r<h },
    S = { n-p : p in P }.

The caterpillar is determined by P and n (successive differences give the weights a_i+1). For two distinct caterpillars of equal signature we already know common n,h,L. Their P sets differ. Let k be the smallest element of the symmetric differences P xor P' or S xor S'. Since the two sets are complementary under p -> n-p, we have k<=n/2. Write m=n-k (so m>=2 whenever a distinct pair is possible).

A contribution from interval [i,j] leaves outside it exactly p+s vertices, with p in P union {0} the prefix weight of the i-1 omitted nonleaf vertices, and s in S union {0} the suffix weight of the h-j omitted nonleaf vertices. It contributes only to component orders <=n-p-s. If p+s<k, then p and s belong to the same prefix/suffix sets in both caterpillars. Their ranks within those sets agree, since all smaller weights agree. Thus the numbers of omitted nonleaf vertices at both ends agree, giving identical i,j,L_ij and identical beta contributions for all leaf choices. These contributions cancel. The same holds for p+s=k with p,s both positive (each is <k), and when p=k or s=k is present in both (its rank agrees).

Only unmatched p=k,s=0 or p=0,s=k remain. A prefix of weight k, with r omitted nonleaf vertices, contributes to E_m when every leaf of the remaining interval is retained. The exponent in x is m+r-1 and there is no ending boundary, so its contribution is 1/(m+r). A suffix of weight k instead has exponent m-1 and one ending boundary, so its contribution is 1/[m(m+1)]. Each of these unmatched possibilities occurs in exactly one of the two trees, and has signed multiplicity +1 or -1. Consequently their first high-size difference is exactly

    E_m(C)-E_m(C') =
       (signed prefix discrepancy)/(m+r)
       + (signed suffix discrepancy)/[m(m+1)],

omitting a term if its discrepancy is zero. At least one term is nonzero. If both terms occur, r<=k<=m, and therefore m+r<=2m<m(m+1) for m>=2. The prefix term has strictly larger magnitude, so cancellation is impossible. This contradicts equal signatures. Hence E_m determines the caterpillar within the class. QED.

The same argument shows the first differing high-order coefficient is at order n-k and provides an explicit comparison formula, not merely a census.

## Diagnostics

The companion exact Python script uses a separate max-label pruning recursion, integer labeling counts and rational arithmetic. It checks Theorem 1 by reconstructing fringe profiles on every rooted type through order 12 (7,813 types), Theorem 2 by comparing M with the unique chain for every profile with distinct nonleaf sizes (3,425 comparisons), and Theorem 3 by matching the interval integral to the exact full record-partition distribution for 2,047 nonsingleton caterpillars and checking the first-difference formula on 124,453 equal-order/equal-internal-count pairs through order 12. The proofs above are unbounded; finite tests are independent checks of formulas, not substitutes for the arguments.

## Scope and next target

Theorem 1 reduces general Conjecture 6.8 to separating trees with the same fringe-size multiset; it does not assert that this multiset is itself complete. Theorem 2 covers comparison with arbitrary forests, while Theorem 3 only compares rooted caterpillars with each other. In particular, Theorem 3 must not be used to claim global recovery from the weaker expected-count invariant. A natural next question is whether high-order coefficients can recover the placement of nonleaf branching beyond a single chain.
