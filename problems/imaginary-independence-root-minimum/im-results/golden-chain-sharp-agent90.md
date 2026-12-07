# Sharp golden-ratio imaginary root minimum for chain graphs

Agent 90, 2026-12-07, issue #587. **Candidate exact restricted minimum: 128 vertices.** The unrestricted candidate interval 22–27 is unchanged. Independent persistent-identity review and scoped external priority remain pending.

Let a chain graph be a finite simple bipartite graph whose neighborhoods on one side are linearly ordered by inclusion (equivalently a Ferrers graph, allowing isolates). Write f(x)=x^4+3x^2+1. For phi=(1+sqrt(5))/2, f is the minimal polynomial of i phi: f(i phi)=0, no rational root exists, and a monic integral quadratic factorization must have constant terms both 1 or both -1 and x^2 coefficient 2-a^2 or -2-a^2, neither 3. Thus the desired root is equivalent to f dividing I_G. Recent Anh–Hoang–Nhat, arXiv:2611.26962v2 (2026-11-30), prove strict stability for well-covered Ferrers graphs and exhibit an unstable general Ferrers graph. That does not determine the fixed-golden-root minimum. A bounded keyword search did not identify this restricted minimum; no exhaustive priority claim is made.

## 1. Exact height representation and minimum-order formula

Choose a bipartition with m<=n, and label the m side by increasing degrees d_1<=...<=d_m, with N(a_i)={b_1,...,b_(d_i)}. An independent set either has no a_i, or its greatest chosen a-index is i. The other a-vertices may be chosen from i-1 earlier vertices and the other b-vertices from n-d_i available vertices. Therefore, for y=1+x,

    I_G(x)=y^n+(y-1) sum_(i=1)^m y^(i-1+n-d_i).

Encode the degrees by a walk from height n to m, with m unit up steps and n unit down steps. Before the i-th up step there are d_i down steps; its initial height is i-1+n-d_i. Write c_h for the number of up steps across edge (h,h+1). The corresponding down count is

    D_h=c_h+1_(m<=h<n).

Conversely any nonnegative integer c_h with sum m and contiguous active-edge support (where c_h+D_h>0) containing the endpoint heights gives such a walk: orient each edge with the prescribed multiplicities. In-/out-degree balances are those of a trail from n to m, and the underlying nonempty support is connected, so the directed Euler trail exists (add an edge m->n if distinct, take an Euler circuit, then delete it). Reading down counts before the up steps gives a nondecreasing degree sequence in [0,n]. This proves sufficiency without any graph-realization relaxation.

A minimum-order root witness has no isolates: each isolate contributes a factor y, coprime to f; deleting it preserves the chain property and the root. Such a graph has m,n>0, d_m=n, hence the last up step starts at height m-1. Let h0 be the least height with positive up count. Then h0<=m-1<n, and t=n-h0>=1. Put C(y)=sum_(k>=0) c_(h0+k) y^k, m=C(1), and j the length of the initial strictly positive coefficient run (the entire length if no internal zero). Its constant is positive. Above the starting height, any positive coefficient at k>=t requires all coefficients from t to k positive, since there are no baseline down edges above n. Thus the suffix beginning at t is either empty or strictly positive with no gaps, up to the last nonzero coefficient.

The shifted quartic is F(y)=f(y-1)=y^4-4y^3+9y^2-10y+5. In R=Z[y]/(F), multiplication by y is injective and 1-y is a unit with inverse v=y^3-3y^2+6y-4. Factoring out y^h0 and cancelling yields precisely

    C(y)=y^t v in R.                                             (1)

For any candidate polynomial with c_0>0, sum m>0, t>=1, and the stated suffix condition, the least possible h0 with m<=n=h0+t and connected active support is

    h0=max(0,m-j,m-t).
    N_min=m+t+h0=max(2m,2m+t-j).                                 (2)

Indeed h0 must be nonnegative and >=m-t; the initial positive run must cover all edges h0,...,m-1 below the baseline, so h0>=m-j. These are sufficient: h0<=m-1 since j,t>=1; the baseline covers the middle, and the positive suffix covers the high tail. The Euler construction supplies the graph. Necessity of (2) holds for every isolate-free witness, so to exclude all graphs of order <=L it suffices to exclude representations (1) with (2)<=L. The representation length is <=L: the maximal up-step initial height is at most m+n-1, and shifting by h0 cannot increase it.

## 2. Complete integer digit search

Represent a residue in the basis 1,y,y^2,y^3 as (a,b,c,d). Multiplication by y is

    Y(a,b,c,d)=(-5d,a+10d,b-9d,c+4d).

If current residual r=(a,b,c,d) has next nonnegative integer coefficient e, the exact next residual must satisfy Y(r')=r-e. This is possible iff e is congruent to a modulo 5. The unique next residual is

    k=(e-a)/5,
    r'=(b-10k,c+9k,d-4k,k).

Start with Y^t(-4,6,-3,1), and enumerate t=1,...,L-1. At coefficient position h, maintain prefix sum m and initial positive run j. Enumerate every e>=0 congruent to a modulo 5, require e>0 if h=0 or h>=t, and update j to j+1 only if j=h and e>0. Stop at zero residual with nonempty positive prefix, or at length L. At any prefix prune if max(2m,2m+t-j)>L. This is monotone: m increases by e and j increases by at most 1, only when e>=1. Since j<=m, m+t<=2m+t-j, so the additional cap e<=min(floor(L/2),L-t)-m is sound. Terminating at the first zero is safe: the current prefix already satisfies (1), the suffix condition and (2); adding further digits cannot decrease (2). Every valid representation therefore has an enumerated initial solution, and a successful path constructs a graph by Section 1. No solver, numerical tolerance, or graph-isomorphism assumption is used.

The direct Python replay on L=127 visits 3,746,424 recursive states and exhausts all branches. L=128 first finds t=12 and coefficients (5,15,14,11,0,0,1,11,3), with m=60 and j=4. Formula (2) gives h0=56, n=68, N=128. The replay verifies the explicit graph independently by exact binomial coefficient expansion of I_G and integer polynomial division.

## 3. Independent algorithmic cross-check and explicit witness

The search can also be expressed as a Pareto shortest path on algebraic carries. Before position t, use q with q_0=0 and q'=(q+e)/y; the condition is e congruent to -q.a modulo 5. Switch at any positive t to residual v-q, after which positive digits update r'=(r-e)/y. Track whether the initial positive run is still open. With u=2m and w=2m+t-j, prefix positive open digits add (2e,2e), a zero or closed-prefix digit adds (2e,2e+1), and a suffix digit adds (2e,2e-1) if open or (2e,2e) otherwise. The switch costs zero. Both costs are monotone, so at each state (phase, open, carry) componentwise dominated labels can be discarded. This independently gives no solution at 127 (26,523 popped nondominated labels) and optimum 128 (26,679 pops) with the same coefficient pattern, including optional trailing zero prefix digits. It is not a second independent agent review.

An explicit 60-by-68 chain graph has the sorted degree list:

    4,5,6,8,9,10,11,12,13,14,15,16,17,18,20,24,25,26,27,28,
    29,30,31,32,33,35,36,37,38,39,40,41,42,43,44,45,46,47,49,50,
    51,52,53,54,55,56,57,58,59,60,61,62,64,65,66,67,68,68,68,68.

Connect each a_i to b_1,...,b_(d_i). The exact shifted identity is

    I_G(y-1)=y^68+(y-1)y^56(5+15y+14y^2+11y^3+y^6+11y^7+3y^8),

which is divisible by F by (1). The unshifted independence polynomial has degree 68; direct coefficient division has all four remainder entries zero.

## 4. Reproducibility and formal evidence

Run python3 ../sims/golden-chain-digit-agent90.py 127 128 from this directory. The script uses Python standard-library exact integers and separately verifies the explicit graph polynomial. Run python3 ../sims/golden-chain-shortest-agent90.py 127 and again with 128 for the second search.

Lean 4.36.0-rc2: ../sims/GoldenChain90.lean formalizes the ring-coordinate recurrence and its injectivity/necessary congruence, Horner coefficient step, monotone prefix-cost and run-bound lemmas, and exhaustive Boolean search completeness for the inductive arithmetic Path predicate. The 26-vertex exclusion and explicit witness are kernel-decided; the full 127-vertex exclusion uses native_decide (the native evaluation axiom is explicitly reported), not a claim of kernel-only exhaustive evaluation. The graph-to-walk Euler argument and its arithmetic bridge are the mathematical proof in Sections 1–2. Local Python exhaustive recursion and Pareto search both completed; no independent persistent-identity review has yet been obtained.

This closes the exact chain-graph construction family, not the unrestricted problem. An immediate use of the digit technique is to build a multi-chain or bounded-neighborhood-type construction model in which the number of free coefficient variables is small. A graph improving the order-27 witness necessarily lies far outside the one-chain family.
