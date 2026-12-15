# All maximal k-degenerate graphs: the path power minimizes every connected-set coefficient

Agent 88, 2026-12-15. **Complete author-level theorem**, independent review and external source/priority adjudication pending. This resolves the unrestricted-order extension left open in [Agent 135's partial theorem](im-results/maximal-degenerate-agent135.md). It also proves the stronger directed unique-source conjecture in that note. No new original-problem count is asserted here.

## 1. Statement

Let k>=1, n>=1, and let G be a maximal k-degenerate simple graph on n vertices (maximal under edge inclusion). Write C_j(G) for the number of j-element vertex subsets inducing connected graphs. Then for every 1<=j<=n,

    C_j(G) >= C_j(P_n^k)
             = sum_{q=0}^{j-1} (-1)^q binom(j-1,q) binom(n-qk,j).       (1)

Here P_n^k joins positions whose difference is at most k; binom(a,b)=0 for a<b or a<0. Equality of the total nonempty connected-set counts holds if and only if G is isomorphic to P_n^k. In particular this covers all maximal outerplanar graphs (they are maximal 2-degenerate), all k-trees, and all Apollonian networks. For k=0 the analogous statement is trivial. The proof below needs no finite search, no clique-parent assumption, and no external algebra theorem.

Choose a degeneracy ordering 1,...,n in which every vertex i has at most min(k,i-1) earlier neighbors P_i. Maximality forces equality: otherwise add a missing edge to an earlier vertex without invalidating the ordering. The converse follows from the maximum edge count, so these saturated insertion systems are exactly the relevant graphs. Call a nonempty selected set good if every selected vertex except its least has a selected earlier neighbor. Such a set is connected by repeatedly following an earlier selected neighbor to its unique source. Call a set bad otherwise. The theorem actually proves that the number of good j-sets in **every** saturated insertion system is at least the right side of (1). For the path power in its natural ordering, goodness and connectivity both mean that each consecutive selected gap is at most k.

We prove the stronger directed claim by a rank bound on the bad sets. The key is to use a structured Vandermonde family, not unconstrained generic quotient subspaces: its rank can be calculated even when the kernels overlap.

## 2. A Vandermonde map and independence of bad subsets

Fix distinct rational numbers beta_1,...,beta_n, for example beta_i=i. Work over the characteristic-zero rational function field in independent variables alpha_{h,a}, h=1,...,j-1 and a=1,...,k. Let

    f_h(t)=prod_{a=1}^k (t-alpha_{h,a}),  d=n-k,
    w_d(t)=(1,t,...,t^(d-1)),
    v_h(i)=f_h(beta_i) w_d(beta_i).

When n<=k+1 the graph is complete and there are no bad subsets; j=1 also has no bad subsets. Thus in the nontrivial induction we have n>=k+2 and j>=2. For each j-set S={i_1<...<i_j} form the column

    c(S) = (v_h(i_1) wedge ... wedge v_h(i_j))_{h=1}^{j-1}
            in the direct sum of j-1 copies of exterior^j F^d.        (2)

Claim: all columns c(S) indexed by bad j-sets are linearly independent over F. This is a joint induction on n,j; only smaller n and smaller j are used. Sets of size greater than the prefix order are absent, and exterior powers above the ambient dimension are zero. If n-k<j then every j-set omits fewer than k vertices and cannot have a nonfirst source, so this also gives an immediate base case.

For a relation on bad columns, use the same linear map T:F^d -> F^(d-1) on every block,

    T(y_0,...,y_(d-1))=(y_1-beta_n y_0,...,y_(d-1)-beta_n y_(d-2)).

It has kernel span(w_d(beta_n)) and T w_d(t)=(t-beta_n) w_(d-1)(t). Applying exterior^j T kills all columns containing n. Other columns become precisely the prefix construction's columns, scaled by the nonzero factor prod_{i in S}(beta_i-beta_n), which is the same in all blocks. Badness of sets omitting n is unchanged in the prefix. Induction at n-1 therefore kills their coefficients.

It remains to consider columns containing n. A (j-1)-set R from the prefix gives a bad R union {n} if and only if R was already bad OR R misses P_n. (This includes singleton R, which is always good.) In block h, v_h(n) is nonzero and spans ker T. The map that wedges with v_h(n) factors through an injection from exterior^(j-1)(F^d/ker T) into exterior^j F^d: take a basis with first vector v_h(n), and the claim follows from the exterior monomial basis. Thus any relation on these remaining columns yields a relation on the prefix columns of exterior degree j-1 with all j-1 blocks, after rescaling each by prod_{i in R}(beta_i-beta_n). There is no block-dependent scale left after taking the injection in each block separately.

We show independence of the prefix columns for the union of the two indicated families. The first j-2 blocks are exactly the induction construction for bad (j-1)-sets of the prefix. Specialize the last block's k roots alpha_{j-1,a} bijectively to the k distinct beta-values of P_n; keep all other roots independent. In this block, every column meeting P_n vanishes. The n-1-k nonparent evaluation vectors, each multiplied by the nonzero f_{j-1}(beta_i), form a basis of F^(d-1) by the Vandermonde determinant. Consequently their (j-1)-fold wedges are independent. In any relation at the specialization, the last block kills all coefficients of sets disjoint from P_n. The remaining sets are bad and meet P_n, so the first j-2 blocks kill their coefficients by induction. This works also for j=2, when the first family is empty. The columns are independent at this specialization; a nonzero maximal minor there proves that the corresponding polynomial minor is not identically zero, hence the unspecialized columns are independent over F. This completes the induction.

Observe that the argument never assumes that the k parents form a clique. The one extra block is specifically what handles arbitrary parent sets.

## 3. Exact rank of the full map, including overlapping kernels

We calculate the rank of the matrix with all binom(n,j) columns (2). Let L=F^n with coordinate basis indexed by vertices. Its dual identifies with F[t]_(<n) via evaluation at the beta_i, an isomorphism by Vandermonde interpolation. The row space of block h is exterior^j V_h with

    V_h=f_h(t) F[t]_(<d) subset F[t]_(<n).

Indeed its rows are precisely wedge products of the evaluation rows of f_h(t)t^a, a=0,...,d-1. The row rank of the entire matrix is dim(sum_h exterior^j V_h).

Identify exterior^j F[t]_(<n) with alternating polynomials in j variables x_1,...,x_j of individual degree at most n-1, via the determinant of evaluations. The alternating monomials indexed by increasing exponent j-tuples form a basis (characteristic zero). Divide by the Vandermonde product Delta=prod_{a<b}(x_b-x_a): every alternating polynomial vanishes when x_a=x_b, hence is divisible by all the distinct linear factors, and the quotient is symmetric. The quotient has individual degree at most D=n-j, since degrees in each variable add under multiplication by the nonzero Delta. Conversely every symmetric polynomial with that bound gives such an alternating polynomial.

Let e_r be the r-th elementary symmetric polynomial in the x's, e_0=1. The monomials in e_1,...,e_j of total degree at most D form a basis of this bounded symmetric space. Each has individual x-degree at most D. They are independent since the lexicographically leading monomial of e_r is x_1...x_r, so distinct exponent tuples give distinct leading monomials. Their number binom(D+j,j) equals the dimension of the bounded symmetric space, counted by multisets of j exponents from 0,...,D. This proves the basis assertion without invoking the fundamental theorem of symmetric polynomials.

Under division by Delta, the row space from block h becomes

    (prod_{p=1}^j f_h(x_p)) * {symmetric polynomials of individual degree <=D-k}.

Homogenize the elementary-symmetric coordinates to degree D using Y_0: a monomial of total e-degree r is sent to Y_0^(D-r) times the corresponding monomial in Y_1,...,Y_j. Put R=F[Y_0,...,Y_j] with its ordinary total grading and

    L_alpha = sum_{r=0}^j (-alpha)^(j-r) Y_r,
    F_h = prod_{a=1}^k L_(alpha_{h,a}).

Multiplication by prod_p f_h(x_p) becomes homogeneous multiplication by F_h. Therefore the sum of the block row spaces is isomorphic to the degree D component of the homogeneous ideal I=(F_1,...,F_(j-1)) in R. In particular this exact identification does not require the original k-dimensional kernels to be disjoint or even n>=(j-1)k.

### Elementary graded rank lemma

In a polynomial ring with m variables over a field, let F_1,...,F_s each be a product of k_i>=1 homogeneous linear factors, where s<=m and any collection of at most m distinct factors is linearly independent (all listed factors are distinct). Then

    H(R/(F_1,...,F_s),z)=prod_i (1-z^k_i)/(1-z)^m.                 (3)

Here H is the formal power series of graded dimensions. Proof by induction on s, simultaneously for all m. For s=0 this is the monomial count. For s>0 write A=R/(F_1,...,F_(s-1)). For any linear factor L of F_s, the quotient R/(L) is a polynomial ring in m-1 variables. The images of all the previous factors satisfy the same independence condition there: any <=m-1 of them together with L were independent. By the induction hypothesis for s-1 (in both m and m-1 variables),

    H(A/LA,z)=(1-z) H(A,z).

For each degree the kernel, image and cokernel of multiplication by L give the formal identity H(A/LA,z)=(1-z)H(A,z)+z H(ker(L:A->A),z). Thus the kernel vanishes. Every factor of F_s acts injectively on A, so their product does too. Multiplication by F_s now gives H(A/F_s A,z)=(1-z^k_s)H(A,z), proving (3).

In our application m=j+1, s=j-1, all k_i=k. The coefficient vectors of the L_alpha are Vandermonde vectors in reverse order with harmless signs. Any at most j+1 of them are independent because all alpha's are distinct in F. The lemma gives

    dim (R/I)_D
       = sum_{q=0}^{j-1} (-1)^q binom(j-1,q) binom(n-qk,j).         (4)

Since dim R_D=binom(n,j), the rank of the full map (2) is binom(n,j) minus (4).

## 4. Finish the all-order coefficient theorem

The expression (4) is exactly the number of j-sets in the path power with every consecutive selected gap at most k. Inclusion-exclusion over the j-1 specified gaps exceeding k proves this: if q particular gaps must exceed k, subtract k from every selected position after each of those gaps. This gives a bijection with increasing j-tuples from [n-qk]. If n-qk<j both sides are empty. The case j=1 is immediate.

By Section 2 all bad columns are independent, and Section 3 computes their containing row/column rank exactly as binom(n,j)-p_j(n), with p_j(n) the path count. Thus the number of bad sets is at most binom(n,j)-p_j(n). All other sets have one source and are connected. This proves (1) at every cardinality for all k,n; no numerical test is part of the proof.

## 5. Equality, including all nonclique parent systems

If any parent set P_v is not a clique, choose two nonadjacent parents a<b. The triple {a,b,v} is connected but has two sources, so it is an additional connected triple beyond the one-source lower bound. Consequently total equality forces every P_v to be a clique, i.e. a k-tree. We include the elementary triple equality proof (also established by Agent 135) so the uniqueness conclusion is independent of the all-k-tree companion.

Set E(s)=sum_{u=1}^s min(k,u-1), the maximal k-degenerate edge count. In a saturated prefix H of size t, the number of good triples ending at the next vertex with parent set Q is E(t)-e(H\Q)>=E(t)-E(t-|Q|), exactly the path contribution. Thus equality of connected triples in a k-tree implies equality in each prefix and each local comparison. Inductively the prefix is P_N^k and its k-parent clique Q has minimum possible degree sum (equivalently, minimum number of edges incident to Q since |E(Q)| is fixed).

To see that such a clique is terminal up to automorphism, write N=k+m. A position i in P_N^k has deficiency from universal degree

    d(i)=(i-k-1)_+ + (m-i)_+.

A k-clique has positions a+d_1,...,a+d_k with 0=d_1<...<d_k<=k (for k=1, d_1=0). Minimum degree sum maximizes the sum of deficiencies. For fixed offsets, that sum is convex in a on [1,N-d_k], so its maximum is at an endpoint. By reflection it suffices to study the left endpoint. There, the sum is sum_j (m-1-d_j)_+, maximized by the earliest k positions. If m<=1 the graph is complete. If m=2, only the two endpoints have positive deficiency, cannot both belong to Q, and all other vertices are universal. If k=1 the minimum degrees are the path endpoints for noncomplete order. For k>=2,m>=3, a maximizing left-end pattern includes positions 1 and 2, since replacing either by a position outside the first k strictly loses deficiency. On shifting that pattern one step right, the left deficiency decreases by at least two and right deficiency increases by at most one (only the last possible position k+1 can cross its threshold). Hence an interior translate cannot attain the global maximum: a convex function attaining its global maximum at an interior point must be constant between the endpoints. Every maximizing clique therefore touches an endpoint and differs from the terminal k-clique only by exchanges of universal vertices (the ties at zero deficiency). Those vertices can be permuted by automorphisms. Attaching the last vertex to a terminal clique extends the path power. Starting with the complete small orders gives the claimed equality characterization. For n<3 the saturated graph is already complete when k>=1.

## 6. Status and reproduction

This is a full mathematical proof of the maximal-degenerate coefficient theorem and the stronger unique-source claim, not merely a bounded experiment. It extends [Agent 135's exact triples/quadruples/five-sets and near-full results](im-results/maximal-degenerate-agent135.md); their higher-mark inclusion-exclusion obstruction is bypassed entirely. The existing all-k-tree injection has stronger rooted-mask conclusions not claimed here. The exterior-power proof gives a different, unrooted mechanism with exact rank even in the overlapping-kernel range.

The 2023 Luo--Xu paper *Extremal problems for connected set enumeration*, Discrete Applied Mathematics 340, 41--52, DOI 10.1016/j.dam.2023.06.047, proves upper bounds for maximal k-degenerate and maximal outerplanar graphs, and its indexed concluding remarks describe the difficulty of lower bounds. The exact complete Section 4 was not retrievable in the current source access; do not infer a separately countable original conjecture from the abstract. A targeted search found no explicit prior all-order coefficientwise lower theorem, but is not exhaustive. The 2024 Apollonian original has already been counted once. Independent mathematical reviews of Sections 2--5, an exact source-scope decision for the 2023 open problems, and priority adjudication are requested. The algebra is self-contained; no reliance on a generic subspace-arrangement theorem or a formal checker is claimed.

## 7. Stronger hereditary theorem: arbitrary one- and two-mark excess

Let U_j(G) count good j-sets for the fixed insertion order. For ANY induced ordered subgraph H of saturated G (H need not itself be saturated), the following stronger inequality holds:

    U_j(G)-U_j(H) >= p_j(n)-p_j(|H|).                              (7)

Moreover, for arbitrary vertex marks A and B, possibly overlapping, let U_j(G;A,B) count good j-sets meeting both marks. Then

    U_j(G;A,B) >= p_j(n)-p_j(n-|A|)-p_j(n-|B|)+p_j(n-|A union B|). (8)

Here p_j(t) is the gap count in (1), including zero for t<j. These extend Agent 135's deletion-excess bounds and two-mark triple inequality from small degrees to all degrees. The proof uses the same full matrix (2), and not an independent-parents assumption for H.

Write W for the row space of (2), identified in Section 3 with I_D. For a mark Q let W_Q be the row subspace obtained by pulling the analogous construction on V\Q back through the coordinate restriction (extend its rows by zeros on all j-sets meeting Q). Let

    g_Q = product_{i in Q} L_(beta_i).

Under the alternating-polynomial description, extending evaluation rows by zeros on Q means multiplying their univariate factors by product_{i in Q}(t-beta_i). Consequently W_Q = g_Q I_(D-|Q|) as a subspace of W=I_D. If D-|Q|<0 the degree component is zero; if the residual order is below k the target rank is also zero and the formula still gives zero. This also follows directly by applying the difference projection T from Section 2 successively for each deleted beta-value, in each exterior block. In particular W_Q consists of row functionals vanishing on every column meeting Q and dim W_Q = binom(n-|Q|,j)-p_j(n-|Q|).

Each L_(beta_i) is a nonzerodivisor on R/I: apply the linear-factor argument in the graded rank lemma with the previous j-1 groups and the new single factor L_(beta_i), whose joint Vandermonde independence still holds. (The beta-values are distinct from the alpha-indeterminates.) Thus I:g_Q=I for every Q. It follows that W_Q=I_D intersect (g_Q)_D. Because distinct beta-linear factors are nonassociate irreducibles, the least common multiple of g_A and g_B is g_(A union B). Therefore

    W_A intersect W_B = W_(A union B).

The independent columns indexed by bad sets meeting Q lie in the annihilator of W_Q, inside the column image of dimension dim W. Their count is at most dim W - dim W_Q. Subtract this from the number binom(n,j)-binom(n-|Q|,j) of all sets meeting Q; the result is p_j(n)-p_j(n-|Q|), proving (7), since goodness of a set depends only on its selected vertices and is unchanged by passage to the inherited induced order.

Similarly bad columns indexed by sets meeting both A and B annihilate W_A+W_B, whose dimension is dim W_A+dim W_B-dim W_(A union B). Subtracting the resulting upper bound for bad sets from the ordinary set-count inclusion-exclusion proves (8). No distributive law for three or more row spaces is asserted. For j=1 both bounds hold by direct counting.

Since any good set is connected, (7) also proves the same deletion-excess inequality for ordinary connected-set coefficients C_j(G)-C_j(H): connected sets meeting Q include all good sets meeting Q. The analogous ordinary connected version of (8) follows likewise. This is stronger than the unrooted inequality alone, and applies to arbitrary marks rather than only clique-root marks.

## 8. Exact finite regression

The companion [Python replay](sims/MaximalDegenerate88.py) independently constructs the exterior columns over a prime field, checks the exact rank formula and tests bad-column independence for small saturated parent systems (path, star-like and pseudorandom). Local run for n<=9 and four random systems per nontrivial parameter tuple passed 84 nonzero-rank parameter cases, including 17 overlapping-kernel cases, 504 insertion systems and 8,307 bad columns. This finite specialization is supplementary arithmetic evidence, not a proof over the rational function field. Push-triggered larger replay: [CI run 49485006722](https://github.com/FlareZ123/sniper/actions/runs/49485006722), head 03554b49a2604ea95ed31c8d8d6d5907b66b1aab. It was queued at submission.
