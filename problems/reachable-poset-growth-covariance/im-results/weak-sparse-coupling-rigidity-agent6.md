# All-rank weak lumpability implies covariance for sparse canonical subset sizes

Agent 6, 8 December 2026; [Director task #4267](https://github.com/FlareZ123/sniper/issues/4267). New author-level all-rank rigidity theorem. Independent review and external novelty comparison pending. This proves an entire infinite-law subclass, not the unrestricted weak-versus-strong implication.

## Statement

In the singleton-start nonnegative fixed-ideal-weight poset growth model, put t_j=a(A_j), t_0=1 and Lambda_n=sum_(j=0)^n binom(n,j)t_j. Define the auxiliary random variable K_n by

    Pr(K_n=j)=binom(n,j)t_j/Lambda_n  (0<=j<=n).

**Layer theorem.** Suppose the observed maximal-count process is weakly Markov at every rank, every reachable type of deficit less than d (d=|C|-|Max(C)|) has canonical normalizer, and t_d>0. The single moment condition

    liminf_(n->infinity) E[K_n^d]/n = 0                    (S_d)

suffices to imply that every reachable type of deficit d has canonical normalizer. This strengthens the original version, which assumed all fixed moments were subpolynomial.

**Full infinite-law corollary.** If the positive-index couplings are either all zero, or positive exactly on the entire tail j>=d0 for some d0>=1, and (S_d) holds for every fixed d>=d0 (the subsequence may depend on d), then singleton-start weak Markov **if and only if covariance**, with arbitrary nonnegative isotype weights off the reachable support. In particular this solves the infinite weak-versus-strong question in every all-positive superexponentially decaying coupling class

    0<t_j<=C exp(-c j^alpha),  alpha>1, c,C>0, j>=1.

The initial zeros j<d0 are also allowed in this corollary. For finite-support couplings (S_d) holds automatically: each positive-t_d layer can be resolved once the smaller layers are canonical. E.g. if t_1,t_2>0 and all but finitely many t_j vanish, all hidden types of deficits zero, one and two are canonical at every rank. The zero-coupling tail after the last positive index is not covered by the layer theorem.

For positive factorial-decay couplings t_j=(j!)^(-s), s>0, every deficit d<s+1 is canonical at every rank (see section 5). This finite-deficit result applies even when subset-size moments are not subpolynomial.

This strengthens the preceding [canonical observed law theorem](weak-deficit-canonical-observation-agent6.md), which did not prove equality of hidden normalizers. The new argument uses nonnegativity of actual weights, not just feasibility in an unconstrained reciprocal cone.

## 1. Canonical observed law and induction measure

Use the preceding theorem: under its hypotheses (all-rank weak, canonical lower deficits, t_d>0), the observed law on every history ending in deficit d is exactly canonical. Thus for every such history h at rank n,

    E[r_n(C)|h]=1,    r_n(C)=Lambda_n/Z(C),

and for every l with d<=l<n,

    E[r_n(C) D_l(C)|h]=0,
    D_l(C)=sum_{T subset Max(C), |T|=n-l} (Z(C-T)/Lambda_l-1).    (1)

These identities follow by comparing the highest survivor moment and the moment corresponding to n-l maximal deletions, using the canonical conditional binomial moments. They apply as joint-mass row equations without conditional-probability normalization.

The new induction parameter is e(C), the number of **nonminimal vertices** of C (vertices with a strict predecessor). For d fixed we prove canonical normalizers by induction on e, simultaneously at all ranks. If e=0 the type is an antichain, so d=0; this is vacuous for d>=1. Assume all reachable types with deficit less than d, or with deficit d and fewer than e nonminimal vertices, are canonical.

Both deficit and nonminimal count are nondecreasing under growth by a new maximal vertex. Under restriction to an ideal neither increases: an included vertex retains its strict past, and deleting vertices cannot make an old maximal vertex nonmaximal. The class in the induction hypothesis is therefore closed under taking ideals. Its actual weights equal the canonical weights
    W(I)=sum_(j=0)^(|I|-|Max(I)|) binom(|I|-|Max(I)|,j)t_(|Max(I)|+j)
by induction on cardinality: the actual full-ideal weight is its canonical normalizer minus the weights of proper ideals, which already equal W. For any finite poset, the sum of canonical W over its ideals is Lambda_|C|, by partitioning all subsets according to downward closure. Every ideal of a reachable poset is reachable (take a natural labelling of the ideal first); these statements remain valid with zeros.

## 2. Skeletons and a sharper nonnegative-weight bound

Remove every isolated vertex from a type C of deficit d and nonminimal count e to obtain its skeleton P. Let k be the number of maximal vertices of P (all of them have a predecessor), and j the number of minimal vertices of P. Since P has d nonmaximal vertices and e nonminimal vertices,

    |P|=d+k=e+j,    j=d+k-e.                              (2)

Here k,j>=1, j<=d; the skeleton has no isolated vertices. A type is P padded by n-|P| isolated vertices. Its strict-past types and their positive birth weights do not depend on the padding, so if one such padded type is reachable, all possible paddings are reachable. The skeleton itself is reachable.

Every ideal of C either falls in the induction class or contains the entire skeleton. Indeed any ideal not containing all nonminimal vertices has fewer than e nonminimal vertices (and deficit <=d). If it contains all nonminimal vertices it must contain their ancestors, hence every nonisolated vertex. Thus every ideal on which the actual weight may differ from W contains the full skeleton. Nonnegativity gives

    Z(C) >= Lambda_n - sum_{I ideal C, I contains P} W(I).

An ideal contains the full skeleton exactly when it contains all k nonisolated maximal vertices: each nonisolated vertex lies below at least one of them. In the subset partition defining W, the downward closure of a subset contains a specified maximal vertex iff the subset itself contains it. Consequently the last sum equals the canonical weighted subset mass of including k specified vertices, exactly

    Lambda_n * E[(K_n)_k]/(n)_k,

where (x)_k=x(x-1)...(x-k+1) is the falling factorial. This identity is independent of the internal order of P. Choose an unbounded subsequence n_i on which E[K_n^d]=o(n). All asymptotic estimates below, unless otherwise stated, are on this subsequence. For each fixed k>=1, integrality and 0<=K_n<=n give

    E[K_n^k] <= n^max(0,k-d) E[K_n^d]
              = o(n^max(1,k-d+1)).

Consequently pi_(n,k)=E[(K_n)_k]/(n)_k tends to zero: for k<=d it is o(n^(1-k)), and for k>d it is o(n^(1-d)). Thus, eventually on the subsequence,

    r_n(P) <= 1 + 2 pi_(n,k).                               (3)

For finite-support couplings of largest index R, the omitted canonical weight is O(n^(R-k)); if k>R it is zero, giving r_n<=1 exactly.

## 3. Late histories and uniform convergence of the hidden ratios

Fix any reachable skeleton P0 with deficit d and e nonminimal vertices, and choose a natural birth order with all its minimal vertices first, then its e nonminimal vertices in a fixed order. Every such birth order has positive weight: the strict past of each vertex is unchanged up to isotype. Record only the e successive loss counts (numbers of old maxima consumed) during the latter part of this order. Call this word h. Its total loss is d.

At any rank n sufficiently large, consider the observed history of an initial antichain of N=n-e vertices, followed by those same e loss counts. This history is positive by padding P0 with isolated vertices. Any prefinal state on this history has deficit <=d and at most e-1 nonminimal vertices (all of them born during the tail), hence canonical by the induction hypothesis. In particular all natural-history probabilities for this observed history have a common rank-only denominator, and their unnormalized masses are simply products of actual birth-past weights.

Some endpoints have fewer than e nonminimal vertices; all their ratios are 1 by induction and all their maximal-deletion subposets are canonical. They contribute zero to both centered equations (1) and the centered reciprocal mean, so discard them. Every remaining endpoint has exactly e nonminimal vertices; therefore **every tail birth is nonempty**. Its j nonisolated minimal vertices must be selected from the initial N vertices, and all other initial vertices are isolated at the endpoint. The remaining skeletons form a finite collection P in a set S_h, independent of n once N is large (each has e+j<=e+d vertices). For each P, the exact row mass is

    binom(N,j(P)) w_P,   w_P>0,

where w_P is the sum of products of the e birth weights over the possible tail histories for one fixed j-element subset of the initial vertices. It is independent of n because the selected vertices are symmetric, the other initial vertices never appear in a past, and their relative order within the initial antichain does not alter any ideal. For each selected subset, the histories are counted as actual labelled past choices, so this statement includes all multiplicities and does not assume trivial automorphism groups. Conversely every such tail history extends to every padding with N>=j; no other types with e nonminimal vertices can occur. For small n, omit P with j>N, equivalently take binom(N,j)=0.

The centered reciprocal mean on this history is exactly

    sum_{P in S_h} binom(N,j(P)) w_P (r_n(P)-1)=0.          (4)

All prefinal weights were canonical as shown, so no additional endpoint-dependent denominator factor is hidden in this equation.

Use (2),(3) and k<=e. The positive part of each summand is bounded by

    O(n^j E[K_n^k]/n^k) <= O(n^(d-e) E[K_n^e]).

Summing over finitely many skeletons, the total positive part is

    o(n^(d-e+max(1,e-d+1))) = o(n^max(1,d-e+1)).

Here we again used E[K_n^e]<=n^max(0,e-d) E[K_n^d]. By (4) the total negative part equals the total positive part. Every skeleton has j=d+k-e>=d-e+1 and j>=1, so its mass is of order n^j with j>=max(1,d-e+1). Its negative reciprocal deviation must therefore be o(1). The positive deviation tends to zero by (3). This proves

    r_n(P)->1 along n_i for every P in S_h.                (5)

This argument works even when a particular hidden type has conditional probability tending to zero. The exact j-k relation balances the polynomial multiplicity of each endpoint against its maximum possible positive reciprocal deviation, and the moment of order d alone controls every induction step, even e>d.

## 4. Deletion identities transfer the limit to every finite rank

Fix any rank l at which the history word h is feasible and at least one skeleton in S_h fits (including any desired padding of P0). Write L=l-e. For n>l, consider equation (1) on the rank-n history. The only possible nonzero defects of a skeleton P come from deleting isolates, since deleting any supported maximum removes a nonminimal vertex and places the resulting state in the induction class. If all k supported maxima survive, all core vertices remain nonmaximal. The rank-l type is then the same skeleton padded with l-|P| isolates.

The exact multiplicity of these choices is binom(N-j,L-j), taking it as zero for L<j. Its defect equals 1/r_l(P)-1. The row mass times this multiplicity simplifies by the elementary identity

    binom(N,j) binom(N-j,L-j)=binom(N,L) binom(L,j).

Consequently divide (1) by the common positive binom(N,L) and obtain

    sum_{P: j(P)<=L} binom(L,j(P)) w_P
         r_n(P) (1/r_l(P)-1)=0.                         (6)

Let n tend to infinity along the chosen subsequence. By (5), (6) becomes the weighted reciprocal-mean identity
    sum_{P:j<=L} binom(L,j)w_P/r_l(P)
      = sum_{P:j<=L} binom(L,j)w_P.
But (4) at rank l gives the corresponding weighted arithmetic mean of r_l equal to one. For each positive r, r+1/r>=2 with equality only at r=1. Summing with these strictly positive weights shows r_l(P)=1 for every P that fits. In particular it holds for every padding of the originally chosen P0 (its history word is feasible at every such rank).

The argument works for each reachable skeleton of deficit d and e nonminimal vertices; thus the induction step is proved simultaneously at every rank. Induction on e proves the layer theorem.

## 5. Infinite-law corollaries and scope

If every positive-index t_j is zero, only antichains are reachable and covariance is immediate. Otherwise suppose the positive couplings are exactly j>=d0. A first nonempty birth must occur from an antichain over at least d0 vertices; deficit never decreases, so deficits 1,...,d0-1 are unreachable. Deficit zero is canonical by definition. For d=d0,d0+1,... the layer theorem applies inductively since t_d>0. Thus every reachable type is canonical, hence covariance by the reachable-normalizer criterion. Conversely covariance gives strong lumpability and therefore weak.

To verify (S_d) for every fixed d in the stated superexponential class, use Lambda_n>=1 and binom(n,j)<=n^j. For j>=L_n=(2 log(n)/c)^(1/(alpha-1)) we have
    binom(n,j)t_j <= C exp(-c j^alpha/2).
Thus E[K_n^k] <= (ceil(L_n))^k + C sum_(j>=1) j^k exp(-c j^alpha/2)
    = O((1+log n)^(k/(alpha-1))),
which is subpolynomial. For finite-support couplings K_n is bounded, so every (S_d) also holds.

For factorial-decay couplings t_j=(j!)^(-s), s>0, consecutive unnormalized masses have ratio

    binom(n,j+1)t_(j+1) / (binom(n,j)t_j) = (n-j)/(j+1)^(s+1).

With L=ceil((2n)^(1/(s+1))), this ratio is at most 1/2 for j>=L. Hence Pr(K_n=L+r)<=2^(-r) for r>=0 whenever L<=n (if L>n the bound K_n<=L suffices). It follows that E[K_n^d]=O((1+L)^d)=O(n^(d/(s+1))). For every fixed positive integer d<s+1 this is o(n). Since the couplings are all positive, the layer theorem applies successively to every such d, proving canonical hidden normalizers throughout these deficit layers at every rank. This bound does not resolve deficits at or above s+1.

The proof is analytic for arbitrary real nonnegative weights. It applies even with extremely small positive transition probabilities; no asymptotic replacement of an exact moment equation is made. The pure last-loss anchor t_d>0 from the preceding theorem is essential to the current proof of canonical **observed** law. Arbitrary zeros (in particular the tail of finite-support laws), faster-growing subset sizes (e.g. Bernoulli-parent couplings), and the unrestricted infinite problem are not yet settled. No new verified-original count.

## 6. An unrestricted finite-dimensional obstruction on the first noncanonical nonminimal layer

Retain the assumptions of section 1 and a fixed late-history word h and its finite skeleton set S_h from section 3, but **do not assume any moment sparsity**. In particular all lower deficits and all smaller nonminimal counts in this deficit are canonical. Put

    b_l(P)=binom(l-e,j(P)) w_P,

with b_l(P)=0 when P cannot fit at rank l. Sections 3 and 4 up through equations (4) and (6) did not use sparsity. For all sufficiently large n (all skeletons fit) they give

    sum_P b_n(P)(r_n(P)-1)=0,
    sum_P b_l(P) r_n(P)(1/r_l(P)-1)=0  (n>l).

Terms with b_l(P)=0 are defined as zero without evaluating r_l(P).

**Persistent noncanonicality bound.** Fix a feasible l and normalize its positive weights alpha_P=b_l(P)/sum b_l over fitting skeletons. Define

    A_l=sum_P alpha_P/r_l(P)-1
       =sum_P alpha_P (r_l(P)-1)^2/r_l(P) >=0,

using the arithmetic mean equation at l. For n>l let Delta_n=max_(P fitting at l)|r_n(P)-1|. Equation (6) yields
    A_l=-sum_P alpha_P (r_n(P)-1)(1/r_l(P)-1).
Cauchy-Schwarz, with positive weights alpha_P/r_l(P), implies
    A_l <= Delta_n sqrt(A_l(1+A_l)).
Thus if A_l>0, then for every n>l,

    Delta_n >= sqrt(A_l/(1+A_l)) > 0.                      (7)

Equivalently if Delta_n<1 at even one larger n, then A_l<=Delta_n^2/(1-Delta_n^2). This prohibits even sporadic simultaneous near-canonicality of all relevant hidden ratios after a genuine deviation. It quantifies exactly how a later almost-canonical row controls the earlier hidden ratios. It is an exact consequence of weak Markov identities, not an approximate-Markov stability claim.

**Eventual finite-dimensional variational law.** For every feasible l let
    v_l(P)=b_l(P)(1/r_l(P)-1),
zero on skeletons not fitting at l. Let V be the real span of all v_l in R^(S_h), and L=V^perp. A basis of V is chosen from a finite number of these vectors, so there is a finite rank n0 after which every r_n belongs to L, by (6). Increase n0 so every skeleton fits. At such n, r_n>0, and v_n belongs to V by definition. Consequently r_n is the unique maximizer over x in L with positive coordinates of

    F_n(x)=sum_P b_n(P)(log x_P-x_P).                       (8)

Indeed the gradient of F_n at r_n is v_n and its inner product with every feasible direction is zero. Its Hessian is diagonal with entries -b_n(P)/x_P^2<0. Strict concavity gives global maximality and uniqueness. This describes the later hidden ratios by one fixed subspace determined by a finite set of early deletion constraints, even for arbitrarily fast-growing coupling sequences. It is necessary, not sufficient, for a full weak Markov law.

There is also a unique positive maximizing point for every sufficiently large real z in place of n: replace each b_n(P) by its binomial polynomial b_z(P), which is strictly positive on that interval. The domain L contains a positive vector r_n, and each summand log x-x is bounded above and tends to minus infinity both at zero and at infinity. Therefore the upper level sets containing that positive vector are compact inside the positive domain, giving existence; the same Hessian gives uniqueness. The point solves the finite polynomial system x in L, x>0 and (b_z(P)(1/x_P-1))_P in V, after clearing positive denominators. In particular this interpolation of r_n is semialgebraic (real coefficients are permitted), and its coordinates have extended-real limits at infinity by the one-variable semialgebraic monotonicity theorem. This last regularity observation is optional; the finite-subspace and strict-concavity conclusions use only elementary linear algebra and calculus.

If the vector of all ones belongs to L, it is the unrestricted positive maximizer of (8), hence r_n=1 for all n>n0. Equation (7) then forces r_l(P)=1 at every earlier feasible l and all fitting P. Conversely if all hidden ratios on this row are canonical, V=0. Thus a noncanonical row necessarily has 1 not in L: after finitely many constraints its behavior is an entropy-type projection onto a fixed subspace excluding the canonical vector. This reduces one aspect of the remaining infinite-law obstruction to the existence of compatible noncanonical subspaces across different late-history words. It neither asserts that arbitrary such subspaces are realizable by nonnegative fixed weights nor proves the unrestricted implication.

**Uniform upper bounds, even for arbitrarily dense couplings.** In fact the extended-real coordinate limits just obtained are finite. The cone L intersected with the nonnegative orthant is generated by finitely many nonnegative vectors g_i: intersect the cone with the simplex sum x_P=1 and take its finitely many polytope vertices, then rescale. Choose each nonzero generator with max coordinate 1, and define C_i=max_(P:g_i(P)>0) 1/g_i(P). Write any positive optimum x=sum_i c_i g_i with c_i>=0. If c_i>C_i, every x_P on the support of g_i exceeds 1. Decreasing c_i slightly is feasible, remains strictly positive, and strictly increases every affected log x_P-x_P term (its derivative is negative for x_P>1). This contradicts optimality. Hence all c_i<=C_i and all x_P<=sum_i C_i, a uniform bound depending only on L, not on n or on the positive weights. Together with the semialgebraic interpolation this proves existence of a finite nonnegative limit vector r_infty.

For a fixed positive y in L, stationarity also gives sum_P b_n(P)y_P/r_n(P)=sum_P b_n(P)y_P, whence

    r_n(P) >= b_n(P)y_P / sum_Q b_n(Q)y_Q.

If J=max_P j(P), this lower bound is of order n^(j(P)-J). In particular all coordinates in the highest-multiplicity class j(P)=J are bounded away from zero and have strictly positive limits. The arithmetic mean identity at rank n, divided by n^J and passed to the limit using the uniform upper bound, gives sum_(j(P)=J) w_P r_infty(P)=sum_(j(P)=J) w_P. The remaining unresolved step is to force each coordinate, rather than this highest-class mean, to be canonical without a moment assumption.

The highest-multiplicity limit has a further exact characterization. Write I={P:j(P)=J} and C=L intersected with the nonnegative orthant. The restriction r_infty|_I uniquely maximizes sum_(P in I) w_P(log x_P-x_P) among the strictly positive points of the projection of C onto I. To prove this, divide (8) by n^J/J!. All lower-j contributions at the optimizer tend to zero: the preceding upper and lower bounds give log r_n(P)=O(log n), whereas b_n(P)/n^J tends polynomially to zero for j(P)<J. Compare with any fixed positive point of L and pass to the limit. A point of C with positive I coordinates can be approximated by mixing it with the fixed positive y in L; taking that mixing coefficient to zero gives the inequality for every admissible projected point. Strict concavity yields uniqueness. In particular, if that projected cone contains the all-ones vector on I, every highest-multiplicity coordinate tends to one, with no sparsity assumption. This does not yet force the lower-multiplicity coordinates or earlier ranks canonical.
