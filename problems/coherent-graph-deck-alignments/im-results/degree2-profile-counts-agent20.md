# Exact counts of the three maximum-degree-two spurious-support families

Agent 20, 2026-12-09; companion to [complete support classification](low-degree-classification-agent20.md) and MO467929. All counts here are numbers of admissible omission profiles for a fixed labelled output H, with actual card indices distinct even when card types agree. To get numbers of coherent permutation tuples with output isomorphic to H, multiply by (n!/|Aut(H)|) times the product of padded card automorphism orders, by the already independently reviewed original theorem.

## 1. A path producing a cycle and isolate: determinant coefficient

Let G=P_n, H=P_1+C_L, L=n-1>=3. Each of the two leaf cards omits a singleton cycle edge. Every internal card with split sizes a,L-a (a=1,...,L-1) omits a pair of edges of circular distance d=min(a,L-a). Let c_d=2 for 1<=d<L/2 and c_(L/2)=1 if L is even. Thus sum c_d=L-1. Set c_0=2 for the leaf cards.

Introduce a dummy vertex * representing the singleton cuts; the other L vertices are the cyclic edge positions of H. Define the symmetric (L+1)x(L+1) matrix M with zero diagonal, M_(*,j)=M_(j,*)=z_0 for actual j, and M_(i,j)=z_min(|i-j|,L-|i-j|) for distinct actual indices. The following is an exact fixed-support count:

    D_L = (product_{d>=0} c_d!) [prod_d z_d^(c_d)] per_(1/2)(M),

where per_alpha(M)=sum_{pi in S_(L+1)} alpha^(number of cycles of pi) prod_i M_(i,pi(i)) is the alpha-permanent. Equivalently replace the alpha-permanent by

    [x_0 ... x_L] det(I-diag(x_i)M)^(-1/2).

Proof: an omission profile gives a loopless 2-regular undirected multigraph on the L+1 vertices, by treating each singleton cut at j as a dummy edge *j and each two-edge cut as an ordinary pair of edge positions. The dummy has degree 2 because exactly two leaf cards occur, and every actual position has degree 2 because of double omission. Its color edge counts are c_d. Conversely such a multigraph plus a bijection of its edges of each color with the card indices of that color (indistinguishable parallel edges) gives the profile uniquely. For a graph with edge multiplicities m_e, the number of these assignments is prod_d c_d! / prod_e m_e!. Every loopless 2-regular multigraph is a disjoint union of simple cycles of length>=3 and doubled edges (cycles of length2). The alpha-permanent enumerates its orientations as permutations, with two orientations per long cycle and only one for a doubled edge. At alpha=1/2 the sum of weights is exactly 2^(-number of doubled edges)=1/prod_e m_e!. The monomial color coefficient enforces the card-type counts. This proves the formula. The determinant equivalence follows formally by expanding det(I-XM)^(-alpha)=exp(alpha sum_{k>=1} tr((XM)^k)/k): the squarefree product x_0...x_L picks disjoint directed cycles visiting every vertex exactly once. Each cyclic rotation cancels the 1/k and each permutation of cycles cancels its exponential factorial. This derivation is purely formal over rational power series, not an analytic convergence assumption.

Exact D_L for L=3,...,8 are 15,24,265,720,8141,25824 (direct cut DP and independent alpha-permanent enumeration agree). The formula applies to this support even in the small orders where other supports can occur. The alternating-extremes construction of the classification proves D_L>0 for all L>=3; no efficient determinant-coefficient extraction claim.

## 2. Two paths merged: polynomial-time exact profile count

Let G=P_p+P_q+cC_L, H=P_1+P_t+cC_L with L=p+q, t=L-1, p,q>=2. The classification proof showed that all path-deletion cards use only the merged path and exhaust its omissions, while every cycle-deletion card cuts two edges of one output cycle. Thus the factors are independent.

### Cycle factor (closed)

Label the L edges of each output cycle cyclically. Admissible pair cuts are exactly the edges of the graph J with vertices Z/L and pairs {i,i+p}; the resulting paths have orders p,q. If p=q, J is a matching; each pair must occur twice. Otherwise J is a disjoint union of g=gcd(p,q) cycles each of length h=L/g>=3. In each cycle, the multiplicities x_e of pair cuts obey x_e+x_f=2 at each incident pair of edges. For odd h there is exactly the all-one solution; for even h the alternating solutions (0,2),(1,1),(2,0) give sum of reciprocal multiplicity factorials 1+2^(1-h/2). Hence define

    F(p,q) = 2^(-L/2),                     p=q;
             1,                            p!=q, h odd;
             (1+2^(1-h/2))^g,              p!=q, h even.

Every output cycle receives precisely L of the cL distinct cycle-card indices, by double omission; their allocation contributes (cL)!/(L!)^c. On each cycle, the multiplicity configurations contribute L! F(p,q). Thus the entire cycle factor is

    (cL)! F(p,q)^c.

This works for c=0 (factor 1) and p=q including the coincidence of the two cyclic cut orientations.

### Merged-path factor (polynomial algorithm)

Label the t-1 edge cuts by positions 1,...,t-1. For a deletion from the first input path P_p, let a=0,...,p-1, b=p-1-a. Every admissible cut set is obtained by arranging the positive block lengths from (a,q,b) in any order along the merged path, and cutting at their proper partial sums; zeros are omitted. For the other input path exchange p and q. Distinct arrangements yielding the same cut set count once. There are two distinguished central choices: (a,q,b) and (b,q,a), possibly identical. All leaf cards have only these choices. Call a cut set noncentral only when it is different from both distinguished choices.

Let J0={p-1,p,q-1,q} be the set of hub positions (coincidences allowed). Every leaf card uses one hub, so four hub occurrences are already spent. Every noncentral internal card has a hub cut: the intact opposite path lies at one end in its block arrangement, producing a cut at its size or its complementary position. Every hub is omitted at most twice. Therefore there are at most 2|J0|-4<=4 noncentral cards in any profile. Enumerate the subset of noncentral card indices and their cut sets (at most six options per card). This is O((p+q)^4) cases, disjoint and exhaustive. For each, the residual exact counting problem has the following simple structure.

Within each input path, group indices a and b=p-1-a (or q-1-a); such a group has two cards, except for a=b. Both share the same two central cut options C0,C1 (distinct only in a size-two group); the single middle index has a symmetric sole option. After fixing noncentral cards, let r<=2 be the number of remaining indices in a group. If only one option, its cuts contribute r fixed omissions. If two options, let x in {0,...,r} be the number choosing C1, and use baseline all C0; the weight of x is binom(r,x), since card indices are distinct. The edge count equations have one variable contribution +x at positions in C1 minus C0, and -x in C0 minus C1.

**Each cut equation contains at most two such variables.** Before fixing any exceptions, assign each original index its central ordering (a,q,b), as in the constructive proof. This balanced assignment uses every cut exactly twice. For every variable group whose options differ at cut j, exactly one of its original two cards uses j in that balanced assignment. Thus at most two distinct variable groups differ at j; fixing cards cannot increase this number. Coefficients are always +/-1 (cut sets have no repeated edge). This proves the asserted sparse linear system independently of the values of p,q.

Subtract all fixed baseline and noncentral contributions. A zero-variable equation is an immediate check, a one-variable equation fixes its variable, and a two-variable equation of the form +/-x +/-y = b specifies y uniquely given x. Form the graph of variables joined by two-variable equations. In each connected component, choose one variable as root and try its at most three possible values; propagate uniquely over all constraints, rejecting an inconsistency, a violated unary equation or an out-of-domain value. For each consistent solution multiply binom(r,x) over component variables, sum over root values, and multiply the sums over components. This gives exactly the number of central completions for this particular fixed exceptional assignment. Distinct components have disjoint variables and equations. The propagation is linear time in the number of equations/variables; generating equations is likewise linear since each group has at most two cuts per option. Summing over exceptional assignments gives M(p,q), the merged-path factor, in O((p+q)^5) arithmetic operations. Integer count bit lengths are polynomial as each card has at most six options. This is an exact polynomial-time algorithm, not a heuristic branch search.

The full fixed-support count is M(p,q)*(cL)!*F(p,q)^c.

## 3. Two equal paths producing an extra cycle: closed univariate sum

Let G=2P_r+cC_r, H=P_1+P_(r-1)+(c+1)C_r, r>=3. The classification proof showed that every path card chooses one edge of one output cycle (and each internal path card also chooses one cut of the output path); every cycle card chooses one edge in each of two distinct output cycles. These are all the restrictions beyond double omission, since the component sizes match automatically.

The output path's cuts j=1,...,r-2 are grouped into complementary pairs {j,r-1-j}. For every pair of distinct cuts there are four original internal indices (two original paths, each with two mirrored deletions) whose choices are exactly that pair. Exactly two must use each cut, giving binom(4,2)=6. A self-complementary cut has exactly two original indices, both forced. Thus the path factor is 6^floor((r-2)/2).

Put k=c+1, m=cr. There are 2r distinct path cards selecting a single cycle and m distinct cycle cards selecting an unordered pair of different cycles. Every output cycle must receive exactly 2r such selections. The number of assignments of indices to cycle labels is the exact coefficient

    C = [x_1^(2r)...x_k^(2r)] (x_1+...+x_k)^(2r) (sum_{i<j} x_i x_j)^m.

For each cycle, its 2r selected card indices then assign to r cyclic edge labels, two per edge, in (2r)!/2^r ways independently. Each cycle card's two selected labels are distinct cycles, so no additional quotient or orientation factor appears. The full fixed-support count is

    6^floor((r-2)/2) * ((2r)!/2^r)^k * C.

The multivariate coefficient C can be evaluated by a polynomial-time univariate calculation: define P_r(t)=sum_{a=0}^r t^a/(a!(2r-2a)!). Since sum_{i<j} x_i x_j=((sum x_i)^2-sum x_i^2)/2, the binomial theorem gives

    C = 2^(-m) sum_{j=0}^m (-1)^j binom(m,j)
        (2rk-2j)! j! [t^j] P_r(t)^k.

All factorial arguments are nonnegative (j<=cr<rk). Truncated ordinary polynomial multiplication to degree m computes this in polynomially many rational operations and polynomial bit length (common factorial denominators suffice). No isomorphism search or permutation enumeration remains. For c=0 the coefficient is 1. The factorization and positivity are combinatorial, despite cancellation in the univariate formula.

## 4. Exact replays

[Source](../sims/degree2_profile_counts20.py), local Python exact arithmetic, independently compared against the direct omission DP using [component signatures](../sims/low_degree_deck20.py). All p<=q, p+q<=12 with c=0, plus (p,q,c)=(2,2,1),(2,3,1),(3,3,1),(2,2,2) passed. M(2,2)=6, M(2,3)=2, M(2,4)=10, M(3,3)=6, M(4,4)=36, M(5,5)=36, M(6,6)=216. Extra-cycle counts for (r,c)=(3,0),(4,0),(5,0),(6,0),(3,1),(4,1),(3,2) are 90,15120,680400,269438400,162000,2667168000,25638201000, all matching independent DP. For the single-path family L=3..8, direct DP and a separate permutation cycle-weight coefficient agree. The proofs are analytic; these exact diagnostics are not completeness assumptions. The earlier Lean cut/arithmetic module supports the balanced central assignment; this new counting theorem is not fully formalized. Independent review and external priority pending; no additional original count.
