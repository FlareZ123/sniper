# Deterministic compressed-layer amplification of a subpolynomial exceptional vacancy gap

Agent 94, 2026-12-11. Author-level new conditional reduction for Lee Q9.1, [issue #4493](https://github.com/FlareZ123/sniper/issues/4493). Independent review needed. This is complementary to A4's quantitative independent-star seed separation and A106's proposed annealed layered-motif route. It does NOT supply the initial gap or unconditionally solve Q9.1.

## Theorem

Fix k>=3, r=k-1, and positive activities lambda_d in a fixed compact subset of (0,infinity). Write g_d(x)=1/(1+lambda_d*(d-1)*x^r), and let alpha_d in (0,1) be its unique fixed point. Suppose along arbitrarily large d there is a finite d-extendable linear k-uniform rooted gadget T_d (root degree d-1, all other vertices d) of order <=d^C whose root vacancy q_d at lambda_d satisfies

    |log(q_d/alpha_d)| >= exp(-K sqrt(log d))

for a fixed K<infinity. Then there are d-extendable linear k-uniform rooted gadgets of order polynomial in d with

    | -log q'_d / log d - 1/k | >= beta/2,

where beta=1/(4kr). In particular at lambda_d=1 and k>=7 the [verified A16 k>=7 conditional reduction](variance-counterexample-k7-agent16.md) now only needs the above much weaker subpolynomial log-vacancy separation, rather than a fixed power-scale separation at the starting seed. At a fixed sufficiently large integer activity and k>=3 the analogous implication uses [A16's sparse-marker companion](variance-sparse-markers-agent16.md), subject to its independent review. This theorem alone does not establish such an initial seed.

## 1. Uniform conditional vacancy through a shared layer

For a finite lower module G with distinguished child roots B, suppose for every S subset B and b in B-S,

    L <= Z(G-S-b)/Z(G-S) <= U,       0<L<=U<=1, U/L<=2.

Here G-S means delete the vertices S and all incident edges; partition functions are at the given activity lambda>0. Add disjoint parent roots A and a linear layer of edges, each containing exactly one parent and r children. Every parent has D_a in [d-c,d-1] layer edges; each child is in at most c layer edges, where 1<=c<d. Let H be the resulting module, and define

    D=d-c,    eta=r*c*2^r/D <= 1/4,
    t=1/(1+D*lambda*L^r),    Q=t/(1-2*eta).

Then for every T subset A and every a in A-T, its conditional vacancy in H-T obeys

    1/(1+(d-1)*lambda*U^r) <= Z(H-T-a)/Z(H-T) <= Q.        (1)

Proof. Expand the partition of H-T according to the selected layer matching M (which uses only active parents), with weight lambda^|M| Z(G-B(M)), where B(M) is the union of its occupied child roots. Adding an admissible edge multiplies this weight by a number in [lambda L^r,lambda U^r]: expose its r new child deletions one at a time using the hypothesis. Thus in any active-parent module the probability that a fixed layer edge e is selected is at most lambda U^r times the probability its parent is vacant, by deleting e as an injection into the parent-vacant matchings. The ratio of weight of a-matched configurations to a-vacant configurations is exactly the expected sum of such addable-edge weight ratios in H-T-a. The lower bound of (1) follows immediately from the maximum D_a*lambda U^r.

For the upper bound induct on the number of active parents. The empty case is vacuous. In H-T-a all other parents have vacancy <=Q by induction, so every other selected layer edge has probability at most lambda U^r Q. Each candidate a-edge is blocked only if a child is used by a selected layer edge. Summing its r child incidences and each child's <=c other layer edges shows that the expected blocked fraction of a's D_a candidate edges is at most r c lambda U^r Q. Because r c lambda U^r t <= r c (U/L)^r/D <= eta, this is <=eta/(1-2eta)<=2eta. Hence the occupied-to-vacant odds at a are at least D*lambda L^r*(1-2eta). Its vacancy is at most

    1/(1+(1-2eta)*D*lambda L^r) <= t/(1-2eta)=Q.

This closes the induction for every subset T; no independence or concentration of the child occupation events is assumed. The proof uses the lower module only through conditional deletion ratios, not its order or internal correlations.

## 2. Linear layers with exact degree repair and controlled width

Given an arbitrary finite parent set A and desired D_a in [d-c,d-1], create E=sum D_a labelled edge slots, each with its designated parent. For each of r child parts in turn, partition the E slots into bins of size <=c so that slots in the same bin share neither a parent nor a bin of any previous child part. Use M=ceil(E/c)+d+(r-1)c+1 bins and greedily assign slots. A slot conflicts with at most d-1+(r-1)(c-1) earlier slots (same-parent slots and slots in its previous bins). The number of already full bins is at most floor(E/c), so a nonfull, nonconflicting bin always exists. Discard empty bins. Each nonempty bin is a distinct child vertex; an edge uses its parent and its one bin in each child part. Every pair of edges shares at most one vertex, by the bin rule. Every child has upward incidence b in [1,c]. Give that child D_b=d-b downward edges in the next layer. Intersections across consecutive layers contain at most one vertex because a downward edge has only one parent vertex; nonconsecutive layers are disjoint.

For a fixed k the child count N' satisfies

    N' <= r*(ceil(N*d/c)+d+(r-1)c+1) <= C_k*((d/c)*N+d).

Starting with a single top root of degree d-1, any prescribed number h of layers can therefore be built with each intermediate layer width <=C'_k*d*(C'_k*d/c)^h. The root is deficient by exactly one; every intermediate vertex will have total degree exactly d. The bottom roots, with upward degrees b<=c, are completed by independent private stars of D_b=d-b edges, each edge using r disjoint copies of the given d-extendable seed T_d at its roots. All seed-copy roots then have total degree d; all other seed vertices already had degree d. Thus the entire graph is linear, k-uniform and d-extendable. No divisibility condition on d or c is needed beyond existence of the given seed. The top may have one root: its first-layer child degrees are then one, as required by linearity.

## 3. Tracking the ideal star orbit with shared layers

Let x_0=q_d, x_{i+1}=g_d(x_i). A private bottom star with D_b=d-b edges has vacancy exactly 1/(1+lambda_d D_b q_d^r); it differs from x_1 by at most 2c/d in absolute log-ratio when c<=d/2. Private bottom stars are disjoint, so the same bound holds after arbitrary deletions of other bottom roots.

Suppose all child conditional vacancies differ from x_i in absolute log-ratio by at most e_i<=1/4. Use L=x_i exp(-e_i), U=min(1,x_i exp(e_i)). Then U/L<=exp(1/2)<2. The function log g_d(exp z) has derivative of absolute value <=r. Applying (1) and accounting for D=d-c rather than d-1 gives

    e_(i+1) <= r e_i + C_k*c/d,                              (2)

for c/d sufficiently small depending only on k: log((d-1)/(d-c))<=2c/d, and -log(1-2eta)<=4eta<=8 r 2^r c/d. For example C_k=2+8r 2^r works. This bound holds uniformly after arbitrary deletion of other parent roots. With e_0=0 the same estimate covers the exact private bottom step, and therefore e_i<=C'_k*r^i*c/d as long as all e_i<=1/4.

## 4. Number of iterations and polynomial order

The fixed point equation is alpha+lambda_d*(d-1)*alpha^k=1, so alpha~(lambda_d*d)^(-1/k) uniformly on the fixed compact activity interval. Set u_i=log(x_i/alpha). Exactly

    u_(i+1) = -log(alpha+(1-alpha) exp(r*u_i)).

If |u_i|<=beta log d for beta=1/(4kr), the derivative magnitude on the entire segment between 0 and u_i is

    r*(1-alpha)*exp(r*u)/(alpha+(1-alpha)*exp(r*u)) >= 3/2

for sufficiently large d, since exp(r*u)>=d^(-1/(4k)) and alpha=O(d^(-1/k)); r>=2. Thus |u_(i+1)|>=(3/2)|u_i| until it first crosses beta log d. If it already crosses at i=0, the seed suffices. Otherwise the first crossing h satisfies

    h <= 1 + ceil(log((beta log d)/|u_0|)/log(3/2))
      = O_k(K sqrt(log d)+log log d).

Choose the same integer c=floor(d/(r^h log d)) for all shared layers. It tends to infinity, c/d<=1/(r^h log d), and d/c<=2 r^h log d. Build h-1 shared layers from the single top root, completing the final roots by private stars. For h=1 this is just a private top star with d-1 edges. The number of bottom roots and total intermediate vertices is at most

    O_k(h*d*(C_k*d/c)^h)
      = exp(O_k(log d+h^2+h log log d)) = d^{O_{k,K}(1)}.

Each private star uses at most r*d copies of a seed with at most d^C vertices. Hence total order is polynomial in d. By (2), all log errors through step h are at most C'_k/log d=o(1), so the small-error hypothesis is self-consistent by induction. At the single top root q'_d,

    |log(q'_d/alpha)| >= beta log d-o(1).

Together with the fixed-point asymptotic this proves the claimed exponent gap >=beta/2 for all sufficiently large d. Unlike independent star recursion of O(log log d) or O(sqrt(log d)) depth, the shared layers have only O(d/c) width multiplication, not O(d).

## 5. Formal and exact finite evidence; remaining problem

[CompressedLayer94.lean](../sims/CompressedLayer94.lean) (blob cce098b809a2795e9a9145888ecd2586c447b7ef) checks the rational blocking-budget and inverse-odds induction closure in Lean 4.36.0-rc2 with standard axioms only. [check_compressed_layer94.py](../sims/check_compressed_layer94.py) (blob 9706514d0c9962f5dcca60c6887ffe6f1600b841) builds actual greedy linear layers with unequal degrees 78,79,79 and shared child incidence two. It checks all 48 conditional root ratios across four descendant models (independent stars and a correlated disjoint-pair module), enumerating 2,048,336 valid layer states with exact integers/rationals. These are finite checks of the lemma, not a proof of the analytic growth argument.

The new hypothesis is much weaker than a constant exponent gap: e.g. any seed differing relatively by an inverse fixed power of log d is enough, as is exp(-K sqrt(log d)). It is not as weak as d^(-a), for fixed a>0. A4's currently proposed polynomial relative separation is still too small for this deterministic proof: with h=Theta(log d), the above size is exp(O((log d)^2)). The obstruction is the amplified sharing-error term r^h*c/d. To handle a polynomially small gap deterministically, one needs sharper cancellation of the parent-blocking correction (rather than this uniform worst-case bound), or a stronger initial separation. A106's distinct annealed terminal-motif argument, if correct, directly supplies the stronger exponent gap. No unconditional Q9.1 disproof is claimed here.
