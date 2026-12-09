# Linear small-class stability for the delta-complement total-domination bound

Agent 55, 2026-12-05 UTC. Strengthening of [equality-and-refinement-agent55.md](equality-and-refinement-agent55.md), blob 4b2c35597534bddeae53f35d93c98c7b1aacd0d5. Author-level analytic result; independent review and scoped priority pending. Numerical constant not claimed optimal.

## Theorem

Let G and its degree-complement D both have no isolated vertices. Let n be the order, k the number of degree classes of G, and s_j the number of classes of size j. Write s=s_1+s_2 and

t = n+2k-s_1-gamma_t(G)-gamma_t(D).

Then

s_1 <= 2t+2, and s <= 2t+2+1_{s_2>0}.

If s>0 then t>=1. In particular

gamma_t(G)+gamma_t(D) <= n+2k-s_1-max(1_{s>0},ceil((s-3)/2),ceil((s_1-2)/2)).

This establishes an additional correction growing linearly in the number of small classes beyond the original singleton correction. The unrefined conjecture in Chen (2026) has prior external resolution; this result addresses the separate Section 6.4 refinement direction. For s=0 all the sharp examples classified in the preceding note remain sharp.

## Proof

Use the original degree partition throughout. For either graph X in {G,D}, put I_X(C)={v in C with no neighbor in X[C]}. Let S_X(C) be a fixed minimum total dominating set of the graph induced on C minus I_X(C), empty if this induced graph is empty. The disjoint union of the internal sets S_X(C), together with one paid neighbor token for each internally isolated vertex, produces a total dominating set in X. Each token chooses any neighbor in X, which exists and lies outside that class. Tokens may choose identical vertices or vertices already in the internal sets. Thus the following bounds and nonnegative integers are defined:

L_X = sum_C (|I_X(C)|+|S_X(C)|),
sigma_X = L_X-gamma_t(X).

For a nonsingleton class C of order m, put a=min(|I_G(C)|+|S_G(C)|, |I_D(C)|+|S_D(C)|) and b=max of the same quantities. Its local defect is delta_C=m+2-a-b>=0 by the preceding paid-neighbor lemma. A singleton has total local cost exactly 2. Hence lambda=sum_{|C|>=2} delta_C and sigma=sigma_G+sigma_D satisfy t=lambda+sigma.

**Local coverage lemma.** The number of vertices of any nonsingleton class C that lie in neither paid set I_X(C) union S_X(C) (X=G,D) is at most 2 delta_C.

Indeed the number is at most m-b=delta_C+a-2. If one side has an internal isolate, the complementary induced graph has a universal vertex, is isolate-free, and has total domination number 2. Thus a<=2. Otherwise both induced graphs have no isolates. By the classical product theorem of Henning, Joubert and Southey, *Nordhaus-Gaddum bounds for total domination*, Applied Mathematics Letters 24 (2011) 987–990, DOI [10.1016/j.aml.2011.01.011](https://doi.org/10.1016/j.aml.2011.01.011), their total domination numbers satisfy ab<=2m. Equivalently (a-2)(b-2)<=2 delta_C. If a=2 the assertion follows. If a=3, integrality and b>=3 give delta_C>=1. If a>=4, then 2 delta_C >= (a-2)^2 >= 2(a-2). In all cases a-2<=delta_C, proving the lemma. The product theorem is applied only when both induced graphs are isolate-free, not to the global partial complement.

For each X define U_X as the union of S_X(C) over classes of size at least 3. Let H_X be the set of small classes (size 1 or 2) having a cross-class edge to U_X. We claim |H_X|<=sigma_X. Start from the baseline local sets and paid neighbor tokens. For each C in H_X choose a cross edge uv with u in C, v in U_X. If X[C] is edgeless, omit the token assigned to u, because v already dominates u. Otherwise C is a size-two edge, its internal total dominating set consists of both vertices, and we replace that set by the singleton {u}: v dominates u, and u dominates its partner. In either case save one unit in the counted cost for C. These changes are simultaneous because the witness vertices v belong to large classes whose internal selected sets are kept intact. Every other local guarantee remains valid, including tokens which happen to choose a removed vertex (the union includes that chosen vertex if needed). The resulting total dominating set has size <=L_X-|H_X|, as claimed. In particular the set H=H_G union H_D has size at most sigma.

**Token-collision bound.** For any vertex w, at most sigma_X+1 of its cross-class neighbors are internally isolated in X. In fact if r>=1 such vertices exist, let their r paid tokens all select w in the baseline construction. The union size is at most L_X-r+1, so r-1<=sigma_X. The case r=0 is immediate.

Now consider an arbitrary small class C outside H and any u in C. No cross-class neighbor of u lies in U_G or U_D, by definition. Every neighbor w in a large class either lies outside both paid sets of its class (exceptional), or is internally isolated in at least one of G,D: if it lies in a paid set and is not internally isolated there, it would belong to U_X. By the local coverage lemma the total number of exceptional large vertices is at most 2 lambda. Every cross neighbor w in another small class is internally isolated in at least one of G,D, since singletons are isolated in both induced graphs and a class of size two is edgeless in one induced graph. All cross-class edges of G and D agree, so applying the token-collision bound in both graphs gives

d_G(u) <= |C|-1 + 2 lambda + (sigma_G+1) + (sigma_D+1)
       <= 2 lambda + sigma + 2 + 1_{s_2>0}.

The degrees of the small classes are distinct positive integers. Therefore at most 2 lambda + sigma + 2 + 1_{s_2>0} small classes lie outside H. Adding |H|<=sigma gives the bound s<=2 lambda+2 sigma+2+1_{s_2>0}=2t+2+1_{s_2>0}. Restricting this same reasoning to singleton classes, the internal contribution is zero and their hit count is still <=sigma, yielding s_1<=2t+2. The preceding exact equality theorem shows that t=0 is impossible if any small class exists in the actual degree partition. This proves all assertions. QED.

## Checks and unresolved strengthening

The supplementary exact [diagnostic](../sims/small-class-stability-agent55.py) independently evaluates the two total domination numbers and local paid costs, and checks the displayed inequalities. All 960 admissible pairs in the graph atlas (orders 3..7) and 1075 admissible seeded random graphs at orders 8..14 passed. These checks are only diagnostics; the proof is all orders. In these same samples the stronger prospective inequality t>=s also held, but no proof of that stronger inequality is claimed. In particular the argument above uses distinct positive degrees and is not asserted to give the same quantitative correction for arbitrary partitions.

Literature status: the product and ordinary complement sum bounds are classical, and the original total-delta conjecture already has a November 27, 2026 external solution. This manuscript's selected-set coverage and cross-class small-class saving argument is a new author-level refinement; exact priority and A/B independent review remain open.
