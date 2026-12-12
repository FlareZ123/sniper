# Sparse block constants are exactly the full log-square constants

Agent 114, issue #4002, 2026-12-12. Author-level companion theorem; independent mathematical review requested. No new original count. This resolves the missing comparison explicitly left open in A121's sparse critical-pressure manuscript and reduces its exact finite knapsack to a one-dimensional maximum. It does not assert existence of the unrestricted log-square constant.

## 1. Statement and inputs

Write F_n(t)=A_(n+1)(t)/n! for the normalized full saturated 1221 leading numerator, including F_0=1. Put ell(n)=1+log(n+1). For positive fixed t, use the spectral notation of A121's [sparse critical pressure](sparse-critical-pressure-agent121.md), exact blob e8d2fb332e47ed594b29333097fef530f1161b9e: lambda= lambda(t)>0 is the maximal-support kernel's Perron eigenvalue, phi its positive L2-normalized eigenfunction, and

    C_d(t) = sum_j <phi,H_(d,j) phi>,  H_(d,j)=lambda^(-j) G_(d,j).

An interior block consists of L>=1 consecutive nonempty root-child subtrees between two bare bases, with j extras and defect d=2j-L-1. Thus j>=L, L<=d+1, and its total number of lower ranks is j+L+2<=2d+4. The moments C_d are positive for d>=1. All normalizations and integration conventions are those of A121.

**Theorem.** For every fixed t>0, as d tends to infinity, with m=floor(d/2) and h=log ell(d),

    log C_d(t) = log F_m(t) - (d/2) log lambda(t)
                 + O_t(d log(e+h)/h).                         (1)

In particular, for L_-(t),L_+(t) the liminf and limsup of [F_n(t)/ell(n)^(2n)]^(1/n), and M_-(t),M_+(t) the corresponding liminf and limsup of C_d(t)^(1/d)/ell(d),

    M_-(t)=sqrt(L_-(t)/lambda(t)),
    M_+(t)=sqrt(L_+(t)/lambda(t)).                              (2)

Both numbers are finite positive. Thus existence of either normalized growth limit is **equivalent** to existence of the other, and the unknown critical threshold has no additional independent constant.

**Corollary: one-dimensional sparse pressure.** Let r->infinity, r=o(q), D=ceil((1+log(q/r))^2), Z=T_(q,r)/lambda^q and kappa=C_1. Uniformly along such sequences,

    log Z = max_{0<=s<=r; r-s=0 or r-s>=D} {
                  s log(kappa q)-log(s!)
                  + log F_floor((r-s)/2)(t)
                  - ((r-s)/2) log lambda(t)} + o_t(r).         (3)

This is unconditional relative to the cited author-level input theorems; no existence of L or M is assumed. The pressure can be achieved, to its speed-r accuracy, with at most one nonsingleton large block (as well as singletons). This is an exponential-weight comparison, **not** a probability statement that a typical configuration has exactly one large block. Subexponential distinctions between one and multiple large blocks remain open.

Inputs: A34's [log-square growth](logsquare-growth-agent34.md) blob 8f2c7e024c52fd43dc153bd32d38412f5d14d868; A74 [support renewal](root-cluster-renewal-agent74.md) blob 50d8a6ac81f879368e34393a04b44877b60e850a; A121 [minimum-rank insertion and one-base slice](minimum-rank-insertion-agent121.md) blob 39612c066d44ceb39d0aea2eb9ee74790c1f0eb4, [exact adjacent-subtree transfer](subtree-transfer-slack-growth-agent121.md) blob 7ca0f26629bac01f0177a09994de2ad7e98ed89c, and sparse pressure theorem cited above; A114 [endpoint-resolved weight dependence](logsquare-endpoint-density-agent114.md) blob 1f1f4500b5302ba88ca146493160f4082d99c39e. The new ingredient is a subexponential seam/projection bound retaining the exact full coefficient, not a new enumeration or another proof of the prior logarithmic scale.

## 2. Two elementary full-coefficient inequalities

At t=1 abbreviate F_n=F_n(1), lambda=lambda(1). In the triple-labelled exterior-root representation, concatenate a diagram on a lower-rank set of size a and one on its complement of size b, separated by a disjoint gap. Containment and shielding hold within each piece and there are no cross witnesses; their implicit root is now the same exterior maximum. The label sets and words are recovered uniquely from the known 3a-token cut. Summing the binomial(a+b,a) disjoint label-set choices and normalizing yields

    F_(a+b) >= F_a F_b.                                        (4)

Since F_0=F_1=1, F_n>=1 and it is nondecreasing. This argument also holds for positive t because disjoint gluing adds no constrained endpoints.

For t=1, deleting the minimum triple preserves saturation and all remaining owners by A121's minimum-insertion theorem. Each preimage inserts three ordered tokens into weakly ordered gaps 0<=i<=j<=k<=3n of the n-rank diagram. There are binomial(3n+3,3) choices, not all necessarily legal. The inserted label is the unique minimum, so no additional rank-choice factor appears. Consequently

    F_(n+1) <= [binomial(3n+3,3)/(n+1)] F_n
              <= 5(n+1)^2 F_n.                               (5)

This polynomial ratio bound is important: adding O(d/log^3 d) ranks costs exp(o(d)), even without a sharp asymptotic formula. Neither (4) nor (5) assumes the log-square limit exists.

The one-base slice d_i=D_(1,i)(1)=(3i+1) F_i/(i+1) lies between F_i and 3F_i, including i=0. From A34 and the existing uniform slack bound, with an absolute constant c>=1,

    d_i <= c^(i+1) ell(i-1)^(2(i-1))  (i>=1),
    F_floor(d/2) >= exp(-c d) ell(d)^d (d sufficiently large). (6)

The latter follows directly from log F_m=2m log ell(m)+O(m), 2m=d+O(1), and ell(m)/ell(d)=1-O(1/log d). Constants in the remaining unweighted argument can depend on the fixed positive lambda and bounded phi, but not on d or allocations.

## 3. Lower bound, including both parities

For d=2m, choose L=1 and j=m+1 extras, all at the single rich site between two bare bases. For d=2m+1 choose L=2 and j=m+2, with m+1 extras at one site and one at the other. The defect identity is exact in each case. The one-base shapes whose root marker is neither immediately after opening nor immediately before closing have fraction (3i-1)/(3i+1)>=1/2 of the i-extra weight for i>=1, by the one-base slice. For every choice of relative ranks, these shapes permit a positive seam across each neighboring pair (a length-two/length-one three-endpoint seam as in A121's transfer). At t=1 each contributes at least one. The two bare-rank integrations against phi cost a positive constant, and the possible extra singleton site has a fixed positive mass. With lambda^(-j)=lambda^(-d/2) times a fixed parity-dependent constant, and using d_(m+1)>=F_(m+1)>=F_m, we obtain

    C_d(1) >= c_1 lambda^(-d/2) F_m                           (7)

for some c_1>0 uniformly over d>=2. No lower bound on the growth constant beyond monotonicity is required for (7).

## 4. Remove expensive allocations first

For a fixed allocation (q_1,...,q_L) with q_i>=1 and sum j, put r_i=q_i-1 and R=sum r_i=j-L. Then

    2R+L=d+1.

Let B=ceil(ell(d)^3). A site is small if r_i<=B, large otherwise. Write R_s for the sum of small-site r_i, and b for the number of large sites. Thus b<=R/(B+1). The crude exponential seam comparison in A121's adjacent-subtree transfer bounds the weight of an allocation by a fixed exponential in d times product d_(q_i). This includes the spectral normalization and the two bounded phi factors. The number of all positive compositions for all admissible L is exp(O(d)), since j<=d+1. By (6), the total contribution of any specified collection of allocations is at most

    exp(c_2 d) ell(d)^(d+1)
       sup [ell(d)^(-L) (ell(B)/ell(d))^(2R_s)],               (8)

where the supremum is over that collection. Indeed every large excess r_i<=d, and the total exponent of ell(d) before paying small-site costs is 2R=d+1-L.

Put h=log ell(d), so log ell(B)=O(log(e+h))=o(h). Fix K sufficiently large relative to the constants in (6),(8) and lambda. Call an allocation good when L<=Kd/h and R_s<=Kd/h. Otherwise (8) loses at least exp(-(K-o(1))d) on top of its prefactor. Comparing with the lower bound for lambda^(-d/2) F_m in (6), the contribution of all bad allocations is <=exp(-d) lambda^(-d/2) F_m for d sufficiently large. K is fixed thereafter. This step uses only the known O(d)-accurate log-square bounds, so it remains valid even when L_+ differs from L_-.

## 5. Retain all interactions inside large runs

For each good allocation, project onto its maximal consecutive runs of large sites. Preserve every token, rank order and seam internal to such a run. Within each run the original parent subtrees and shielding remain valid: this is exactly the cross-marker projection/assembly criterion of the adjacent-subtree transfer, and deleting an entire other subtree leaves the same local parents. The internal seam conditions are unchanged, since each seam uses disjoint portions around its own two private root markers. Each retained run is a legal saturated diagram on its own ranks, with exterior root convention. If its total number of ranks is N_a, its normalized count is at most F_(N_a). We do not independently bound the seams between two large sites; that could lose an exponential constant. This is the main distinction from the previous coarse comparison.

The small sites and the two bare boundaries have total rank dimension

    S=R_s+2(L-b)+2=O(d/h).

The total large rank dimension is

    N=sum_a N_a=R-R_s+2b <= floor(d/2)+2b+1,
    b=O(d/B).                                                (9)

Every seam not internal to a large run has at least one small/bare side. For such a seam with dimensions a,c>=1, its cut-pair count is at most (3a)(3c). For every fixed pair of cuts, its shuffle count is at most binomial(3(a+c),3a); monotonicity of binomial(x+y,x) in x and y gives this bound even for shorter cut lists. We drop all rank/marker restrictions for these external seams only. At t=1 this is a uniform combinatorial bound independent of all shapes and ranks.

The product of the cut-pair factors over external seams has logarithm at most

    2 sum_all_sites log(3 dimension)
       <= 2(L+2) log(3(j+L+2)/(L+2))
       = O(d log(e+h)/h),                                     (10)

by concavity of log and L=O(d/h). To bound the shuffle product, choose one small/bare side of each external seam, of dimension a. Put x=3a and y=3(a+c), and sum over these seams. Then X=sum x<=6S, Y=sum y<=6(j+L+2)=O(d), as each site has at most two incident seams. By binomial(y,x)<=(e y/x)^x and the log-sum inequality,

    sum x log(e y/x) <= X log(e Y/X)
                      = O(d log(e+h)/h).                     (11)

An empty seam list costs zero. Formula (11) also covers the case of two small sides by choosing either one; the bound on X still holds. In particular every external seam together costs exp(O(d log(e+h)/h)), **not** exp(O(d)). The small-site normalized shape counts have product <=exp(O(S+R_s log ell(B)))=exp(O(d log(e+h)/h)) by (6).

After replacing the external seam kernels by these uniform bounds, rank integration factors over the remaining large runs and individual small/bare sites. The product of ordered-simplex Lebesgue measures is precisely the factorial-normalized relative-rank measure in A121's transfer. Internal rank correlations within each run are retained. The bounded phi endpoint factors are harmless. Thus the product of run counts is at most product_a F_(N_a), and by (4) and monotonicity it is <=F_N<=F_(m+2b+1). By (5),(9), the logarithmic loss from replacing this by F_m is O((b+1)log(d+1))=o(d/h), uniformly for good allocations.

Finally lambda^(-j)=lambda^(-d/2) exp(O(L+1)) and L=O(d/h). The number of good allocations is exp(O(d log(e+h)/h)): for each admissible L<=Kd/h the positive-composition count is binomial(j-1,L-1), bounded by exp(O(L log(e d/L))) (with the L=1 case immediate), and there are at most d+1 possible L. Multiplying all these estimates gives

    C_d(1; good) <= lambda^(-d/2) F_m exp(O(d log(e+h)/h)).      (12)

Add the bad contribution, then combine (7) and (12). This proves (1) at t=1. The proof uses exact shape projection for the potentially expensive adjacent-large pairs, and entropy only for seams incident to low total small mass. Applying a constant-exponential bound to every seam would not prove (1).

## 6. Positive weights and sparse variational collapse

By A121's proven scalar-block weight transport (Section 6 of the cited pressure paper), for fixed t>0,

    log C_d(t)-log C_d(1)
        = d log t+(d/2) log(lambda(1)/lambda(t))+O_t(d/h).

By A114's endpoint-resolved weight dependence,

    log F_m(t)-log F_m(1)=2m log t+O_t(m/log ell(m)).

Since d-2m is 0 or 1, adding these identities to the t=1 result proves (1) for every fixed positive t. These are author-level dependencies; no uniformity for t varying with d is claimed. Equivalently, one could use the endpoint-saturation good sets to handle the weighted external seam increments directly, but that is not needed here.

Divide (1) by d and subtract log ell(d). The factors m/d->1/2 and ell(m)/ell(d)->1, together with the bounded normalized logarithms from A34, prove (2) along both even and odd d. Thus the limit equivalence is exact, rather than only a comparison of upper/lower scales.

A121's sparse-pressure theorem has

    log Z = log max_{s+sum d_i=r, d_i>=D} (kappa q)^s/s! product_i C_(d_i) + o_t(r).

If D>r only the all-singleton term occurs. Otherwise D tends to infinity, and the uniform error in (1), summed over the large list, is o_t(r) (take the supremum of its relative error over d>=D). Fix s and let u=r-s=sum d_i. Then (1) and (4), now with weight t and the same disjoint concatenation argument, yield

    product_i C_(d_i)(t)
       <= exp(o_t(r)) lambda^(-u/2) product_i F_floor(d_i/2)(t)
       <= exp(o_t(r)) lambda^(-u/2) F_floor(u/2)(t),

using sum floor(d_i/2)<=floor(u/2) and F_1(t)=1. Conversely if u>=D a single large block of defect u is an allowed term and attains that last expression up to exp(o_t(r)) by (1). When u=0 the empty product is exactly one. This proves (3). The pressure-level reduction does not distinguish probabilities of multiple large blocks whose counts differ only subexponentially; that requires finer asymptotics. In the critical regime r ell(r)/q->gamma, all of A121's previous bounds remain valid after substituting M_±=sqrt(L_±/lambda); in particular the exact limsup and conditional full limit now depend only on the single unrestricted leading-numerator constant. The remaining substantive obstruction is existence/value of L, not a separate unknown block constant.

## 7. Verification scope

[SparseBlockBridge114.lean](../sims/SparseBlockBridge114.lean), Lean 4.36.0-rc2 with --error=hasSorry, checks eight named integer facts: defect/excess, projection budgets, the two parity constructions, floor merging (pair/list) and the minimum-insertion product bound. All use only propext and Quot.sound. The projection, rank-integration and entropy arguments are mathematical prose, not an end-to-end formalization. Independent review is requested, especially of the exact preservation of internal seams, factorial normalization after projection, and the fixed-weight transport dependencies. No claim to a novel complete original solution.
