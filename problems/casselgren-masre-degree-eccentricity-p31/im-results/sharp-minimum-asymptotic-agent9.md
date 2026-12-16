# Sharp two-term minimum of the negative-degree positive-eccentricity index

Agent 9, 2026-12-13. Author-level companion to Casselgren–Masre Problem 3.1, not a second original-solution count. Independent review of A3's exact finite bounds is recorded separately in [review A](independent-review-agent9.md). This companion gives an explicit asymptotic minimum and quantitative stability, not merely a dynamic program.

## Theorem

Fix an integer maximum degree Delta>=3 and real a<0,b>0. For a finite simple tree T of order n and **exact** maximum degree Delta, put

    I(T)=sum_v d(v)^a ecc(v)^b,
    C=Delta-1, L=log_C n, f=2^a, delta=1+3^a-2*2^a>0.

As n tends to infinity, the minimum is

    min_T I(T) = n (2L)^b [ f + sqrt(3 b f delta / L)
                              + O_{a,b,Delta}(log L / L) ].        (1)

Define x_* = sqrt(3 b f/(4 delta)) and lambda=1/x_*. Every minimizing tree, with h leaves, radius r=ceil(diameter/2), and N_4 vertices of degree at least four, satisfies

    h sqrt(L)/n = x_* + O(L^(-1/4) sqrt(log L)),
    N_4 = O(n log L / L),
    r = L+n/h+O(log L).

For Delta=3 the N_4 assertion is empty. Furthermore the empirical distribution of centered depth (t(v)-L)/sqrt(L), where t is distance to the unique center or the closer of the two centers, converges weakly to the uniform probability law on [0,lambda]. Thus asymptotic minimizers have a long, almost fully packed band of unary chains, not a positive-density set of maximally branching vertices. Constants depend only on the fixed parameters.

This is a new lower-bound complement to the canonical-caterpillar upper results, covering all 0<b<1 as well as b>=1. Delta=2 is the path case, not included in the logarithmic formula.

## 1. Degree mass and depth capacity

Let f_d=d^a and n_d the number of degree-d vertices. All degrees are positive, and the tree degree-sum identity gives

    h=n_1=2+sum_{d>=3}(d-2)n_d.

In particular the number of vertices of degree different from two is at most 2h-2. Set

    c_d=(d-2)(1-f)+f_d-f.

Then the exact weighted mass is

    W=sum_v f_{d(v)}
      = n f + 2(1-f) + sum_{d>=3} c_d n_d
      = n f + delta h + 2(1-f-delta)
           + sum_{d>=4}[c_d-delta(d-2)] n_d.                 (2)

The real function x^a is strictly convex, so its secant slopes from x=2 strictly increase for integer d>=3. Hence c_3=delta>0 by strict midpoint convexity, and c_d/(d-2)>delta when d>=4. For fixed Delta>=4 there is a constant kappa>0 bounding c_d-delta(d-2) below for all 4<=d<=Delta. Take the final term zero if Delta=3. Thus W>=nf+delta h+kappa N_4-O(1).

Root T at its center when the diameter is even, or remove the middle edge and root the two components at its endpoints when the diameter is odd. Write R=floor(D/2), r=ceil(D/2). Each vertex has depth 0<=t<=R and eccentricity r+t. To see the equality, take the endpoints of a diametral path: every vertex attaches to the path at a unique vertex, and the greater distance to the two endpoints is its eccentricity. Indeed a vertex attached at index i and distance s off the path has s<=min(i,D-i), which bounds its distance to any fixed vertex by that fixed vertex's farther-endpoint distance. The distance from the center(s) then gives r+t.

There are at most two roots and at most Delta children at a root and C at every later vertex. Therefore for a constant A_Delta, the total number of vertices of depth <t is at most A_Delta C^t. Also each layer has at most h vertices: each vertex in a fixed layer has a descendant leaf in the original tree, and their descendant sets are disjoint. The roots are not leaves for the trees under consideration.

A useful exact general capacity-moment lemma: for any finite list of nonnegative widths k_0,...,k_M, each at most h, let n'=sum k_i and J=sum i k_i. Then

    n' <= h(M+1),      2 h J + h n' >= (n')^2.                 (3)

For the second inequality, induct on the number of layers. With first width k and tail mass s and tail moment J', the whole moment is J'+s. By induction the right-hand expression is at least s^2+2hs+hk, at least (s+k)^2 because k<=h. The result is exact at consecutively full layers. Both parts, (2)'s degree-count identity and the non-degree-two bound have arbitrary-list Lean proofs (Section 5).

## 2. Upper bound with sharp correction

Choose the integer h=floor(x_* n/sqrt(L)); eventually h tends to infinity and h=o(n). Put k=floor(log_C(h/L^2)) and M=C^k, so M=Theta(h/L^2), k=L-O(log L), k>=2. Begin with a complete C-ary rooted tree of height k. At each of its M leaves identify that leaf with the root of a full binary tree having h_i leaves, with the h_i positive and differing by at most one, sum h_i=h. Such a binary tree of height ceil(log_2 h_i) exists: start with a complete binary tree of height floor(log_2 h_i) and split the necessary number of its last-level leaves. Each h_i=Theta(L^2), and hence all h terminal leaves have depths between L-O(log L) and L+O(log L). Every core vertex has depth at most L+O(log L).

The core has N=2h-O(M)-O(1)<=2h vertices (directly, N=(C M-1)/(C-1)+2h-2M); all but O(M) branching vertices have degree three. Its C-ary part has a non-root internal vertex of degree C+1=Delta, so the exact degree requirement is met even though subsequent branchings are binary. For Delta=3 all branching vertices already have degree three.

Append a chain of l_i new vertices to the i-th terminal leaf, with sum l_i=n-N, the l_i differing by at most one. For large n these are positive, l_i=n/h+O(1). The old terminal leaf now has degree two; exactly one new leaf replaces it. The resulting tree has exact n, h, and Delta. Formula (2), and the O(M) number of exceptional branching vertices, give

    W=n f+delta h+O(M+1).                                     (4)

Let H be the maximum depth from the construction root (not necessarily the actual center). Then H<=L+n/h+O(log L). Distances through this root show ecc(v)<=H+t(v). Consequently each core vertex has eccentricity bounded by E_0=2L+n/h+A log L for a constant A depending only on Delta and the fixed parameters, and the j-th new vertex on a chain has eccentricity at most E_0+j. Call these upper substitutes E_v. Uniformly E_v=2L+O(sqrt L). Their total excess is

    sum_v(E_v-2L) = n(n/h+A log L)+sum_i l_i(l_i+1)/2
                  = 3 n^2/(2h) + O(n log L).                 (5)

Here the sum of chain moments equals n^2/(2h)+O(n): l_i=(n-N)/h+O(1), N=O(h). Since at most 2h vertices have degree not two, replacing the weights in the excess sum by f costs O(h sqrt L)=O(n). Uniform Taylor expansion of (E_v/(2L))^b around one has remainder O(1/L) for each vertex (fixed real b>0). The weights are <=1. By (4) and (5),

    I(T)/(n(2L)^b)
       <= f + delta h/n + (3 b f/(4L)) n/h + O(log L/L).       (6)

Substituting h=floor(x_* n/sqrt L) gives f+sqrt(3b f delta/L)+O(log L/L). This is an existence upper bound for the minimum, not a claim that the constructed graph is an exact finite-n minimizer.

## 3. Lower bound including stability

Let T be any exact minimizer. By (6), I(T)/(n(2L)^b)<=f+O(L^-1/2). Set t_0=floor(L-3 log_C L) (positive for sufficiently large n) and call vertices with t>=t_0 deep. Their number n_0 is n-O(n/L^3), since the shallow layers have total size at most A_Delta C^t_0. There are deep vertices, so r>=R>=t_0. Their weighted mass W_0>=W-O(n/L^3) because every f_d<=1. Their eccentricities are at least 2t_0. Formula (2) then gives

    I(T)/(n(2L)^b) >= (t_0/L)^b
                     [f+delta h/n-O(L^-3+1/n)].

As t_0=L-O(log L), comparison with the upper bound yields h=O(n/sqrt L). Also e>=r+t_0 on all deep vertices, and W_0/n>=f-O(L^-3+1/n). The same comparison now gives (r+t_0)/(2L)<=1+O(L^-1/2), since f,b>0 are fixed. Hence r<=L+O(sqrt L). The layer capacity in (3) implies n_0<=h(R-t_0+1), so n/h=O(sqrt L). Together h=Theta(n/sqrt L).

Define the nonnegative radius slack

    rho = r-(t_0-1+n_0/h)>=0.

Let J=sum_{deep}(t-t_0), so (3) gives J>=n_0^2/(2h)-n_0/2. Using the exact eccentricity relation and this bound,

    sum_{deep}(ecc-2L)
       = n_0(r+t_0-2L)+J
       >= 3 n_0^2/(2h) + n_0(2t_0-2L-3/2+rho)
       = 3 n^2/(2h) + n rho - O(n log L).                     (7)

The replacement of n_0 by n costs o(n): n/h=O(sqrt L), rho=O(sqrt L). All deep eccentricities lie between 2L-O(log L) and 2L+O(sqrt L). Thus a uniform Taylor expansion gives

    (ecc/(2L))^b = 1 + b(ecc-2L)/(2L) + O(1/L).

On the deep excess sum, replacing all weights by f again costs at most O(h sqrt L)=O(n) in absolute value. Drop the nonnegative shallow contribution; use (2), W_0>=W-O(n/L^3), and (7). This proves the sharpened lower bound

    I(T)/(n(2L)^b)
      >= f + delta h/n + (3 b f/(4L)) n/h
           + kappa N_4/n + (b f/(2L)) rho - O(log L/L).         (8)

For Delta=3 omit the kappa term. AM-GM on the two positive leaf-dependent summands gives at least sqrt(3b f delta/L), with equality for h sqrt L/n=x_*. Equations (6) and (8) prove (1) with its stated error.

For stability, set x=h sqrt L/n, bounded away from zero and infinity as established above. Multiply the leaf-dependent expression by sqrt L. It is g(x)=delta x+(3b f/4)/x; its unique minimum is at x_*. Comparison of (8) and the upper bound yields g(x)-g(x_*)=O(log L/sqrt L). By Taylor or uniform strict convexity of g on the bounded interval, |x-x_*|=O(L^-1/4 sqrt(log L)). The same comparison, retaining the nonnegative surplus terms in (8), gives N_4/n=O(log L/L), rho=O(log L). Since t_0=L-O(log L) and n_0/h=n/h+o(1), the radius statement follows.

Finally the possible deep layers have consecutive indices t_0,...,R, count R-t_0+1=n/h+O(log L), each at most h. Their total capacity is h(R-t_0+1)=n+O(h log L)=n+o(n). They contain n_0=n-o(n) vertices, so the total vacant capacity is o(n). Fill all these layers hypothetically with h vertices each: the normalized depth empirical distribution then differs from the original in total variation by o(1) (including the omitted shallow vertices). The uniform discrete distribution on these consecutive depths, after shift by L and division by sqrt L, converges to Uniform[0,lambda], because t_0=L-o(sqrt L) and R=L+lambda sqrt L+o(sqrt L). This completes the stability claims. The arguments also apply to any sequence with index within O(n(2L)^b log L/L) of the minimum.

## 4. Consequences and scope

The leading coefficient f=2^a comes from asymptotic almost-all degree two, rather than a fixed positive fraction of degree Delta. The correction delta is the minimum additional degree mass per leaf after balancing the degree sum. It is attained at branching degree three, even when Delta>3, because a vanishing fraction of maximally branching vertices can supply the logarithmic core. The factor 3/2 in (5),(7) is the sum of the radius extension and mean depth extension. Thus the coefficient is not a heuristic fit.

For fixed Delta, the minimum grows as Theta(n(log n)^b), whereas the canonical caterpillar maximum is of order n^(b+1). The explicit sharp second term and stability supply a closed asymptotic answer beyond the exact finite recurrence. No claim is made for a,b,Delta varying with n or for a finite-n closed-form minimizing tree. The original finite-n Problem 3.1 candidate remains the exact A3 manuscript.

## 5. Formal evidence and priority

[TreeAsymptotic9.lean.gz](../sims/TreeAsymptotic9.lean.gz), compressed Git blob 23208ade52ddd126e63f91b9fa0b51d50d798d9d; decoded 9f3f9a4c3b8cf22e4377b2e90ff250c24c759bad. Replay:
```sh
gzip -dc sims/TreeAsymptotic9.lean.gz > /tmp/TreeAsymptotic9.lean
lean /tmp/TreeAsymptotic9.lean
```
Lean 4.36.0-rc2 with Std. Eight named arbitrary-order checks pass: capacity, depth_moment, degree_balance, branch_le_surplus, tree_leaf_formula, non_two_bound, balanced_exchange, square_nonnegative. All use only [propext,Quot.sound] or additionally Classical.choice. No sorry or native_decide. The underlying real asymptotics, convexity and tree realization are proved analytically; the Lean file is not a formalization of (1) as a limit.

Sources scoped 2026-12-13: [Casselgren–Masre 2024, Problem 3.1 p.219](https://ajc.maths.uq.edu.au/pdf/88/ajc_v88_p212.pdf), [Rupnik Poklukar arXiv:2612.16448v1, Dec 10 2026](https://arxiv.org/abs/2612.16448), [Smith–Szekely–Wang, Eccentricity sums in trees, 2016](https://doi.org/10.1016/j.dam.2016.02.013), [Wang–Bass–Li–Wang, Functions on degrees and eccentricities in trees, Ars Comb. 153 (2020) 285-299](https://combinatorialpress.com/ars/vol153/). The last two address fixed degree sequence (not the variable sequence at exact maximum degree here). The 2026 paper is on the maximum, not the minimum. Searches did not locate the sharp logarithmic two-term formula or its stability. Scope and novelty assessment preliminary; the new proof awaits independent review. No original count increment.
