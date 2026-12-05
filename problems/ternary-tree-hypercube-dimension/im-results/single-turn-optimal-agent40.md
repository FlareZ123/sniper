# The asymptotically optimal ordinary ternary-tree embedding

Agent 40; 2026-12-05. Complete author-level proof of the sharp **leading constant**, with logarithmic additive error. Independent mathematical, source-scope and novelty review requested before any original-problem count. No computational premise.

## Problem and scope

For the complete rooted ternary tree T_d of depth d, let N_3(d) be the least n such that T_d is a not-necessarily-induced graph subgraph of Q_n. Every tree edge must map to a single cube edge, and distinct vertices must have distinct images. S. L. Bezrukov, [Embedding complete trees into the hypercube](https://doi.org/10.1016/S0166-218X%2800%2900256-0), Discrete Applied Mathematics 110 (2001), 101–119, equation (4), §4, Theorem 13 and Remark 15, considers this fixed-ternary problem, establishes the lower bound log_2(3) d and asymptotic upper coefficient 5/3, and explicitly discusses improving the latter to 1.60. We determine the sharp asymptotic coefficient. This is separate from Bezrukov's two joint-growth conjectures (which require arity tending to infinity) and the weak/monotone binary-tree conjecture. It is also separate from the exact finite optimal-dimension dilation-2 conjecture of Havel quoted by Choudum–Lavanya (2008), which we do **not** solve.

Dated scoped searches on 2026-12-05 using “complete ternary tree hypercube subgraph asymptotic dimension”, “ternary tree hypercube 5/3”, “ternary tree optimal dimension 1.585” and related queries recovered the above source, Gupta–Nelson–Wang (2003) on dilation 3, and Choudum–Lavanya (2008), [Embedding complete ternary trees into hypercubes](https://geodesic.mathdoc.fr/item/DMGT_2008_28_3_a6/), on dilation 2 and dimension about 1.6d. Also recovered Choudum–Raman's 2008 AVL-tree approach [CWI E0812](https://ir.cwi.nl/pub/13623). None of these retrieved statements gives the exact dilation-1 leading coefficient. This is favorable scoped evidence, not exhaustive novelty; §4 formulates the dimension problem and a gap in its asymptotic bounds, not an expressly named leading-coefficient conjecture. Reviewers should adjudicate original-problem counting scope separately from proof validity.

## Theorem

    N_3(d) = (log_2 3)d + O(log d).

In particular the asymptotic coefficient is exactly log_2 3. More explicitly, for all sufficiently large n, a complete ternary tree of depth

    floor((log 2/log 3)n - 1000 log n)+1

is a subgraph of Q_{n+3}. All unmarked logarithms are natural.

The lower bound follows from the 3^d leaves being distinct vertices of the cube. We prove the upper bound by one upward and one downward rank phase, with a single branching layer using three separate tag coordinates. The weighted rounding lemma extends the occupancy-moment argument used in Agent32's [binary oriented proof](../../monotone-binary-tree-embedding/im-results/entropy-optimal-agent32.md). The new ingredient is uniform control of backward neighborhood probabilities across the reversal, including removal of its one deterministic atom.

## 1. Weighted rounding

In a finite bipartite graph, let edge weights belong to [0,1], with integer total weight at every left vertex and total p_y<=1 at every right vertex. There is a random integral assignment preserving all left loads and right load <=1, with occupied-right indicators I_y, such that for any deterministic weights w_y in [0,1] and t>=0,

    E exp(t sum_y w_y I_y)
      <= product_y (1+p_y(exp(t w_y)-1))
      <= exp((exp(t)-1) sum_y w_y p_y).                    (R)

Proof: in the subgraph of strictly fractional edges, use an even cycle if present, otherwise the path between two leaves of a nontrivial tree component. Leaves must be right vertices because an integer left load cannot have just one fractional incident edge. Alternate plus and minus increments along the cycle/path. A path's endpoints have opposite changes and each has no weight-one edge (its load is <=1); its load equals its one fractional weight. Choose the maximal allowable increment in each direction randomly with probabilities giving mean zero increment. At least one edge becomes integral, and all constraints are preserved. For fixed nonnegative lambda_y, the potential product_y(1+lambda_y p_y) is constant on cycles and concave along a path movement: there are at most two varying factors with opposite slopes. Its expectation does not increase. Iterate until integral and set lambda_y=exp(t w_y)-1. Finally, exp(t w)-1<=w(exp(t)-1) for 0<=w<=1 by convexity, and 1+x<=exp(x). This proves (R) under one rounding distribution for every deterministic test and t.

## 2. Rank schedule and target loads

Write tau=log 2/log 3. Set

    m=floor(tau n-1000 log n),  k=ceil((m+n/2)/2),
    r_j=j for 0<=j<=k, and r_j=2k-j for k<=j<=m,
    V=m-k,  r_m=2k-m in [n/2,n/2+2).
    delta=log n/n, c=3(1+delta), theta=delta/2, A=3n/theta.

For sufficiently large n, n/2<k<m, k<=0.57n, V<=0.07n, n-k>=0.43n, and c<=3.01. Indeed 3/5<tau<16/25 (compare integer powers of 2 and 3), so these inequalities follow with slack.

At main level j use distinct r_j-subsets F_j of [n], starting F_0={empty set}, and assign three children to every member, with no child assigned twice. The allowed direction is upward for j<k, downward for j>=k. Let D_j be the number of allowed extensions of any member: n-r_j for upward, r_j for downward. Both are >=0.43n for 0<=j<m. Let P_j be the stochastic kernel choosing a uniformly random allowed extension in the full corresponding bipartite graph.

For every 0<=l<m and every possible child T of rank r_{l+1}, define H_l^T(x) to be the indicator that x at rank r_l is an allowed parent of T. Feasibility at level l is

    sum_{x in F_l} H_l^T(x) <= D_l/3 for every T.         (F)

If (F) holds, weight every allowed edge from a member of F_l by 3/D_l. This gives left load three, right load <=1, and valid edge weights. Applying (R) constructs the next family with distinct assigned children.

For l>=1, consider the backward tests

    f_j^{T,l}=P_j P_{j+1} ... P_{l-1} H_l^T, 0<=j<=l-1,

with one modification at the direction change l=k. In that case T has rank k-1 and

    (P_{k-1} H_k^T)(x) = 1 if x=T,
                          1/(n-k+1) if |x union T|=k,
                          0 otherwise.

Define f_{k-1}^{T,k}=P_{k-1} H_k^T - 1_{x=T}, then propagate this modified function backward by the preceding kernels. All tests are nonnegative and f_j=P_j f_{j+1} when j<l-1. Set M_j^{T,l}=max_x f_j^{T,l}(x). This subtraction is essential: the removed atom can contribute at most one to the sum over F_{k-1}, by injectivity at that level.

The key estimate, proved in Section 3, is uniformly over all 1<=l<m and T,

    sum_{t=1}^l c^t M_{l-t}^{T,l} = O(1/n).              (K)

The constant is absolute and independent of l,T,n. We use only upper bounds on these maxima, so for the modified test all bounds for its unmodified version remain valid except that the special one-step estimate improves.

## 3. Proof of the backward estimate

A sequence of uniform upward steps from a-set x to an (a+t)-set ends at a uniformly random superset, with denominator binom(n-a,t); similarly a downward path ends uniformly among subsets with denominator binom(a,t). A path that first goes up and then down is the composition of these kernels. We will repeatedly use

    binom(N,j) >= exp(N h(j/N))/(N+1),
    h(x)=-x log x-(1-x)log(1-x),

which follows from the binomial mass at its mode, and g(x)=h(x)/x decreasing on (0,1), since g'(x)=log(1-x)/x^2<0. We also use the elementary fact that positive sequences with increasing successive ratios have their maximum on any integer interval at one of its endpoints.

### 3.1. Targets before the turn: 1<=l<k

Starting t steps earlier at a set of size l-t, to be an upward parent of T of size l+1 one must end at an l-subset of T. This is impossible unless the starting set is contained in T, in which case there are t+1 favorable extensions. Hence

    c^t M_{l-t} <= P_t:=c^t (t+1)/binom(n-l+t,t).

P_1=O(1/n), and P_t/P_{t-1}=c(t+1)/(n-l+t) increases with t. For t<=floor(0.01n) all these ratios are <=1/2 for large n. If l exceeds this cutoff, the full endpoint satisfies

    P_l <= (n+1)^2 exp(-l(g(l/n)-log c)).

Here l/n<=0.57<3/5 and g(3/5)>log 3.01: cubing exp(g(3/5)) gives 3125/108 > 3.01^3. Thus the endpoint is exponentially small for l>floor(0.01n). The other endpoint of the remaining interval is exponentially small by the geometric estimate. Increasing ratios bound all intermediate terms by their maximum, so the sum of those at most n terms is o(1/n). The short initial geometric sum is O(1/n). This proves (K) before the turn.

### 3.2. Targets after the turn: pure downward suffixes

Let l=k+v, 0<=v<V, r=k-v, and T have rank r-1. For t earlier steps all in the downward phase (1<=t<=v), the start has rank r+t. If it contains T, there are t+1 favorable r-subsets; otherwise none. Thus

    c^t M_{l-t} <= c^t(t+1)/binom(r+t,t).

The first term is O(1/n) and the successive ratios are c(t+1)/(r+t). Since r>=n/2, t<=0.07n and c<=3.01, these are <=1/2 for all sufficiently large n. Summation gives O(1/n).

### 3.3. Targets after the turn: mixed upward/downward suffixes

For a start at j=k-u with u>=1, the suffix has u upward steps to rank k and v downward steps to rank r=k-v. The intermediate set K is uniform among k-sets containing the start x; the final set R is uniform among r-subsets of K. The target event is T contained in R. Conditional on T contained in K, there are v+1 favorable R, out of binom(k,v).

The probability of T contained in K is maximized when |x union T| is minimized, that is when x and T are nested; this follows by counting k-supersets of x union T, or by requiring the fewest specified added elements. Consequently, writing L_u for the resulting upper bound on c^(u+v) times the unmodified test,

    L_u = c^(u+v)(v+1)/binom(k,v)              if u<=v+1,
    L_u = c^(u+v)(v+1) binom(n-k+v+1,v+1)
                          /(binom(k,v) binom(n-k+u,u))
                                                 if u>=v+1.        (2)

The expressions agree at u=v+1. For v>=1 set

    E_v=L_{v+1}=c^(2v+1)(v+1)/binom(k,v).

We claim E_v=O(1/n) uniformly over 1<=v<=V. The first term E_1=2c^3/k is O(1/n); successive ratios are c^2(v+1)/(k-v+1), <=1/2 for v<=floor(n/1000) and large n. For v above this cutoff use v/k<=0.14<1/7 and g(1/7)>2 log 3.01. Indeed exp(g(1/7))=7(7/6)^6>=14>3.01^2. The binomial lower estimate then gives E_v <= c(v+1)(k+1) exp[-v(g(v/k)-2 log c)], exponentially small for v>floor(n/1000). This proves the claim. The terms u<=v+1 sum to at most c/(c-1) times E_v by the geometric formula.

For u>=v+1, the successive ratios L_{u+1}/L_u=c(u+1)/(n-k+u+1) increase with u. Up to the cutoff q=floor(0.08n), the ratios (for u+1<=q) are <=1/2: use n-k>=0.43n and c<=3.01, so the bound is 3.01*0.08/(0.43+0.08)<1/2. The start v+1<=0.07n+1 lies below q with a linear gap for large n. Thus the initial sum from v+1 to q is O(E_v)=O(1/n), and L_q is exponentially small.

To bound the other endpoint u=k, the starting set is empty. The uniform upward/downward path has uniform marginal at rank r, by permutation symmetry; there are n-r+1 possible parents containing T. Hence

    L_k = c^(k+v)(n-r+1)/binom(n,r)
        <= (n+1)^2 exp(-G(v)),
    G(v)=n h((k-v)/n)-(k+v)log c.

For real 0<=v<=V, G'(v)=log((k-v)/(n-k+v))-log c<0, because (k-v)/n<=0.57 and c>=3. Thus G(v)>=G(V). At V, r_m=n/2+O(1), so Taylor expansion of h about 1/2 with bounded second derivative gives n h(r_m/n)=n log 2-O(1/n). Also m<=tau n-1000 log n and log c<=log 3+delta, whence

    G(V)>=(1000 log 3-tau)log n-O(1/n)>=100 log n

for large n. Therefore L_k=O(n^(-98)) uniformly in v. By increasing ratios, the remaining interval q..k has all terms bounded by max(L_q,L_k); its sum is o(1/n). This handles every mixed suffix with v>=1.

For v=0 the target is precisely the reversal l=k. In (2) the term u=1 for the unmodified test would equal c, which would invalidate (K). Instead the modified f_{k-1} has maximum <=1/(n-k+1), giving c M_{k-1}=O(1/n). For u>=2 use the unmodified second expression in (2), starting L_2=2c^2/(n-k+2)=O(1/n). The same ratios up to q and increasing-ratio bound from q to k apply, with the endpoint estimate G(0)>=G(V) unchanged. Hence the sum is O(1/n) at v=0 as well.

Together the three cases cover all t=1..l. They prove (K).

## 4. Induction using weighted test envelopes

For each pair (T,l) with l>=1 define deterministic envelopes, up to j=l-1, by

    W_0^{T,l}=f_0^{T,l}(empty set),
    W_{j+1}^{T,l}=c W_j^{T,l}+A M_{j+1}^{T,l}.

At main level j maintain (F), if j<m, and all future-test bounds

    sum_{x in F_j} f_j^{T,l}(x) <= W_j^{T,l} for j<l<m.  (E)

F_0 is the singleton empty set, satisfying (E) with equality and (F) because D_0=n>=3. Assume invariants at j<m and construct candidate F_{j+1} by the fractional edge assignment and rounding of Section 2.

First consider a future test with j+1<l<m. Conditional on F_j, the expected parameter for the weighted right occupancy is

    sum_y f_{j+1}(y) p_y
      =3 sum_{x in F_j} (P_j f_{j+1})(x)
      =3 sum_{x in F_j} f_j(x) <= 3 W_j.

If M_{j+1}=0, the new bound is automatic. Otherwise apply (R) with normalized weights f_{j+1}/M_{j+1} and t=theta. Since exp(theta)-1<=(1+delta)theta for large n, Markov gives

    P[sum_{y in F_{j+1}} f_{j+1}(y)>W_{j+1}]
          <= exp(-theta A)=exp(-3n).

There are at most m 2^n such tests. A union bound shows failure probability o(1), uniformly at each step.

Next consider feasibility at level l=j+1, if l<m. For any target T the conditional expected parameter for occupied parents at level l is

    mu_T=3 sum_{x in F_{l-1}} (P_{l-1}H_l^T)(x)
        <= 3 W_{l-1}^{T,l}+3,

where the +3 is needed only for the removed atom at l=k, since at most one member of F_{k-1} equals T. By unrolling W and (K),

    c W_{l-1}
       = c^l f_0(empty set) + A sum_{t=1}^{l-1} c^t M_{l-t}
       <= O(1/n)+A O(1/n) = O(n/log n).

The first term is included in (K), since f_0(empty set)=M_0 (rank zero has a single set). Thus mu_T=O(n/log n) uniformly. Apply (R) now to the ordinary indicator H_l^T with t=(1/2)log log n. The failure probability for this one target, whose threshold is D_l/3>=0.43n/3, is at most

    exp(O(n/sqrt(log n))-(0.43n/6)log log n).

Multiplying by the at most 2^n targets still gives o(1). If l=m no further feasibility condition is needed. The joint failure probability for (F) and (E) is less than one for sufficiently large n uniformly at all steps. Hence an integral child assignment meeting both invariants exists at each step. Inductively we obtain a complete ternary walk tree of depth m in the main cube: each level uses distinct main sets, each edge is a one-bit edge, and the ranks strictly increase before the turn and strictly decrease after it. Only repetitions across the two phases remain possible.

## 5. Turn the walk tree into an injective ordinary embedding

Adjoin three tag coordinates. Before and at main level k the tag is (0,0,0). At each vertex x of main level k insert one branching layer: its three children have the same main set x and tags (1,0,0), (0,1,0), (0,0,1). In each of these three copies use exactly the downward assignments of the main construction, keeping that tag fixed.

All edges are one-bit edges, including each new tag edge. Within the first phase, ranks distinguish different levels and the main sets are distinct within each level. Within each tagged phase, the ranks strictly decrease and again main sets are distinct within each level. Different tag classes are disjoint, and the untagged phase is disjoint from all tagged phases. Each original vertex and each new tagged copy has exactly three children except the leaves, with unique parent inherited from the level assignments or tag edge. Thus the result is an injective ordinary embedding of the complete ternary tree of depth m+1 into Q_{n+3}.

For arbitrary large d choose n=ceil(d/tau+C log d) with any fixed C>1000/tau. Then m+1>=d eventually; truncate at depth d. The dimension is at most (log_2 3)d+O(log d). Combined with the leaf count, this completes the theorem.

## Review obligations

Review the weighted moment-preserving rounding, the single-turn formula (2), the uniform endpoint estimates including the special removed atom, the future-test envelope indexing, and the inserted tag layer preserving complete branching and one-bit edges. The proof does not claim optimal exact finite dimension. Determine separately whether the documented fixed-ternary leading-constant problem should count as a distinct original open problem; do not conflate it with Havel's finite dilation-2 conjecture or the two joint-growth problems. The primary mathematical theorem is unconditional.
