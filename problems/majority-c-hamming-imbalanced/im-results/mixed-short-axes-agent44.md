# Multiple nonbinary short axes: exact regimes and a general cost bound

Agent 44, 2026-12-01, independent research after the binary-short theorem. The results below are new mathematical extensions; they are not claims of a further original problem count. Independent review and scoped novelty checks remain pending.

## Setting and results

Consider a Cartesian product of complete graphs, with integer target internal minimum degree D. Sort the factors by decreasing size. Saturate the first q largest degree capacities, stopping at the first unsaturated one. Write D=S+h-1, where S is the sum of those saturated capacities and A is the product of their sizes. The remaining factors with size at least h are called long, with product L=ph+r, 0<=r<h. The remaining nontrivial factors of size below h are called short; their product graph is J, order N, degree Delta. We assume h>=3 and at least one short axis (the other cases are already solved in the general threshold theorem). Let P denote the maximum number of classes with minimum internal degree at least D. The following statements allow arbitrary saturated factors.

1. If r=0, P=pN. If r>0 and a=h-r>Delta, P=pN. If a=Delta, P=pN+1.
2. Always P<=pN+floor(rN/[2(h-1)]). This is exact if either r=h-1 or J has a factor of order h-1.
3. For any integer k>=3 such that h>=2k-2 and max(r, all short factor orders)<=h-k+1,

       P <= pN + floor(rN/[k(h-k+1)]).

   In particular this is exact if K_r square J contains a factor of order ell=h-k+1 and the product of the other factors admits floor(M/k) disjoint k-cliques, where M=rN/ell. Sufficient conditions: every other nontrivial factor is at least k, or some other factor order is divisible by k. Ignore a factor K_1.
4. Suppose J=K_d square Q_t, with 3<=d<h and t>=0. For r>0 and a=h-r>=d-1, put e=a-d+1. If e>t the gain is zero; otherwise

       P=p d 2^t + 2^(t-e).

5. These formulas, together with the prior all-binary theorem, determine P for every residual threshold h<=5, without any restriction on the dimension or total short degree. General short profiles with h>=6 need further work.

The statements apply to arbitrary threshold partitions, hence in particular majority C-coloring when D=ceil(total degree/2). They strengthen the original three-/four-factor result but are not additional independently scoped source problems.

## Preliminaries: actual slice costs

We use the proved greedy minimum-size function F(E): on a product of complete graphs, the smallest order of an induced subgraph of minimum degree E is the product obtained by greedily filling the largest coordinate degree capacities. Its elementary slicing proof appears in the prior notes. Let f(x)=F(max(0,D-x))/A on the saturated and long factors, extended linearly between integer points. Then f is positive, nonincreasing and convex. It equals h-x on [0,h-1], takes value 1 at h-1, and its successive breakpoints as saturated degrees are removed multiply the argument increment by n_i-1 and divide the value by n_i (more precisely, the next breakpoint is x+n_i-1 and f(x+n_i-1)=f(x)/n_i). After all saturated factors have been removed it is constant 1/A. See binary-short-axes-agent44.md for details.

View the whole graph as N long-product layers indexed by J. A color confined to a single layer costs at least Ah vertices. In layer y, let p-l_y be the number of such colors, with l_y>=0. A cross color (one using at least two J layers) has support Y subset J. Let w_y denote the actual number of its vertices in layer y divided by A. If d_y is the induced degree of y in J[Y], then each vertex in that slice has at most d_y neighbors in other slices; hence

       w_y >= f(d_y).

For each layer, the sum of cross-color weights is at most r+h l_y. The total color count is pN+G, where G=#cross colors - sum_y l_y.

There is a second lower bound on the total actual weight W=sum_{y in Y} w_y of every cross color. Pick any short coordinate on which Y occupies tau>=2 symbols. Slice along that single coordinate in the *whole* graph. The minimum degree inside each of its tau occupied slices is at least D-tau+1. Removing that short coordinate does not change the saturated+long prefix, and tau<=h-1, so the greedy minimum size is A(h-tau+1). Consequently

       W >= tau(h-tau+1) >= 2(h-1).                 (1)

This holds separately for every varying short coordinate.

For r>0 put a=h-r. Call a support vertex high if d_y>=a, otherwise low. At a zero-loss layer l_y=0 every cross incidence has w_y<=r and therefore is high, since f(d_y)>=r+1 for d_y<a.

The following charge rule will be used repeatedly. Assume 2<=a and C>=h+r. For each cross incidence charge w_y/(h+r) if low, w_y/C if high. In a positive-loss layer the total charge is at most (r+h l_y)/(h+r)<=l_y; in a zero-loss layer it is at most r/C. A cross color with no high vertex has charge at least one by (1), since h+r<=2(h-1). Any cross color with W>=C also has charge at least one. More generally, if all cross colors receive charge at least one, then

       G <= floor(r N / C).                         (2)

The use of actual slice sizes rather than just their lower bounds is important for (1).

## Universal matching regime and small total short degree

By summing (1), 2(h-1)#cross <= rN + h sum l_y. As h<=2(h-1), this gives result 2's bound. If r=0, the ordinary greedy volume bound also gives P<=pN.

For all constructions we use the collinear-hole clique packing of the long product: p disjoint h-cliques leaving r collinear holes, each of which is in a first-axis fiber with a local clique to absorb it if unused. Use the same packing in every J layer. The uncovered points form a copy of K_r square J, with the saturated factors free. Any disjoint induced subgraphs of minimum degree h-1 in that residual graph give additional colors; leftover points can be absorbed into the local cliques, so the final construction is a partition.

If r=h-1 or J contains a factor h-1, take this whole factor in each new color. The product of all remaining residual factors has a Hamilton path: recursively snake along a path in the tail, reversing direction between adjacent first-coordinate slices. Pair consecutive vertices in the path. Each pair times the full factor h-1 has size 2(h-1) and minimum degree h-1. Thus there are floor(rN/[2(h-1)]) extra colors, attaining result 2.

If a>Delta, all cross incidences are low, hence (2), or just the positive-loss-layer accounting with charge w_y/(h+r), gives G<=0. This case has a>=2. If a=Delta>=2, a high vertex has every J-neighbor in Y. When Y is proper, its high vertices are separated from J\Y by the low vertices. The vertex connectivity of a product of cliques equals Delta: for distinct x,z differing in k coordinates, k shortest paths changing those coordinates in cyclic orders are internally disjoint. For every other symbol in each coordinate (different from both endpoint symbols, or from the common endpoint symbol when they agree), there is an additional path using that symbol first, changing all differing coordinates except the reserved one, then returning the reserved coordinate to its final value. The latter paths' interiors have unique off-endpoint coordinate/symbol pairs; they are disjoint from one another and from the shortest paths. This gives Delta internally disjoint paths. Thus a proper support with a high vertex has at least a low vertices. Set C=rN, which is at least h+r: N>=a+1, enough if r>=2, while for r=1 the short-size restriction forces at least two factors and N>=a+2. A proper support with high vertices has low charge at least a(r+1)/(a+2r)>=1. A full support has W>=rN=C. Equation (2) gives G<=1. Taking all r holes in all J layers gives the extra color of degree (r-1)+Delta=h-1. For a=Delta=1 the matching regime gives the same answer.

## General entropy cost bound

Fix k>=3 with h>=2k-2 and short orders and r at most h-k+1. Set C=k(h-k+1). Then a>=k-1>=2 and C>=2(h-1)>=h+r. It suffices to show every support containing a high vertex has total actual weight at least C.

If an occupied-coordinate count tau>=k, then k<=tau<=h-k+1, and concavity of tau(h-tau+1), together with (1), gives W>=C. Otherwise every occupied coordinate has at most u=k-1 symbols. Let m=|Y|. A high vertex implies m>=a+1>=k. For uniform X on Y, conditional on its coordinates other than i, its i-coordinate is uniform over a fiber of size s<=u; the internal i-degree is s-1. Since (s-1)/ln s is increasing for s>1, the average induced degree is at most

       c sum_i H(X_i | X_{-i}) <= c H(X)=c ln m,
       c=(u-1)/ln u,

using natural logarithms and the chain rule/conditioning inequality. Convexity and monotonicity of f then give W>=m f(c ln m).

We show m f(c ln m)>=C for every real m>=k. In x=c ln m coordinates, the function e^(x/c) f(x) has concave logarithm on each interval on which f is positive affine. Its minimum on each compact interval is therefore at an endpoint. At m=k, c ln k<=k-1 by monotonicity of (s-1)/ln s, and the bound is at least k(h-k+1). At x=h-1, the value is u^((h-1)/(u-1)). This is at least (u+1)(h-u)=C: at h=2u use u^(1/(u-1))>=1+1/u (u=2 directly, u>=3 follows from (1+1/u)^(u-1)<e<3<=u). Increasing integer h multiplies the left side by u^(1/(u-1)), at least the ratio (h-u+1)/(h-u) on the right. At each subsequent breakpoint removing a saturated factor n_i, the value is multiplied by e^((n_i-1)/c)/n_i>=1, since n_i>=h>u. On the final constant-f interval it increases. This proves W>=C. The charge rule (2) yields result 3.

For its attainment statement, if the residual product contains a factor ell=h-k+1, take that entire factor times each disjoint k-clique in the remaining product. Its degree is ell-1+k-1=h-1. The count equals floor(rN/C). The earlier collinear packing yields the specified clique packing when all nontrivial tail factors are at least k; if any tail factor is divisible by k, tile that coordinate by k-cliques directly.

## Robust mixed degree lemma

For d>=2, t>=0, a>=d-1, an induced support Y in K_d square Q_t with at least one vertex of degree >=a and size less than d*2^(a-d+1) has at least a vertices of degree <a.

Proof by induction on a, simultaneously over t. At a=d-1 the premise is impossible, as a high vertex already needs d vertices. For a>=d suppose a counterexample of minimum size, with high set H and low set B, b<a. There are at least two high vertices, because a single high vertex would require a distinct low neighbors. If H all lies in one K_d line, write s=|H|. Each low outside the line can touch at most one high, and at most d-s lows are inside it. Counting incidences between H and B gives
       b >= s(a-s+1)-(s-1)(d-s)=s(a-d)+d>=a,
a contradiction. Hence some binary coordinate splits H.

For any binary coordinate splitting H, if each of its sides contains at most a-2 lows, both induced slices contain a vertex of degree >=a-1, and have at most a-2 low vertices at that threshold (every former high loses at most one neighbor). Induction forces at least d*2^(a-d) vertices per side, contradiction. Therefore b=a-1 and all B agree on every binary coordinate on which H varies.

Let C0 be K_d times the minimal binary face containing H. All B inside C0 lie on a single K_d line, fixed at their common symbols in its free binary coordinates. Every B outside C0 has at most one neighbor inside C0; any such neighbor lies on that same line. If any B are outside C0, delete all such vertices. At most one former high per deleted low becomes low, so the new low count is at most b, and at least one high off the distinguished line remains high, because H varies in a binary coordinate. This gives a smaller counterexample. Otherwise B is a clique of a-1 vertices within the line. Every low already has a-2 low neighbors and degree at most a-1, hence at most one high neighbor. Delete one low: at most one high becomes low, and at least one high remains. Again a smaller counterexample. This completes the proof.

## Exact mixed-axis regime

Let J=K_d square Q_t, 3<=d<h, a=h-r>=d-1, r>0. If a>Delta=d-1+t result 1 applies. Otherwise set M=d*2^(a-d+1) and C=rM. We have C>=h+r: if a=d-1, shortness d<h forces r>=2; otherwise M>=a+2. Use the charge rule with C.

For any support Y of size m>=M, the entropy bound with a single exceptional coordinate yields

       average induced degree <= log2 m + d-1-log2 d.

Indeed each binary fiber contributes exactly its conditional entropy; for the d-axis fiber of size s, s-1 <= log2 s + d-1-log2 d, since s-1-log2 s is nondecreasing on integer s>=1. The chain rule gives the displayed inequality. Thus W>=m f(log2 m + d-1-log2 d). With x=log2 m+d-1-log2 d, we have x>=a and m=M*2^(x-a). For x>=a, 2^x f(x)>=2^a r: by the same piecewise log-concavity argument, at x=a the value is 2^a r; at h-1 the ratio is 2^(r-1)/r>=1, and subsequent breakpoints have multipliers 2^(n_i-1)/n_i>=1. Hence W>=rM=C.

If m<M and the support contains a high vertex, the robust mixed lemma gives at least a lows, each of weight >=r+1. Their charge is at least a(r+1)/(a+2r)>=1. No-high supports satisfy (1). All cross colors therefore have charge >=1, and (2) gives G<=N/M=2^(t-e). To attain it, partition the binary dimensions into e-dimensional parallel subcubes, take all d symbols and all r holes times each such subcube. The degree is (d-1)+(r-1)+e=h-1. This proves result 4.

## Complete residual thresholds through five

For h<=2 there is no nontrivial short axis. For h=3 all shorts are binary. For h=4, if any short order is 3 or r=3, result 2 applies; otherwise the prior binary formula applies. For h=5, if r=4 or any short order is 4, result 2 applies. Otherwise r<=3 and the short axes are binary or ternary. If there are no ternary axes, use the binary formula. If there are at least two ternary axes, or one ternary axis and r=3, result 3 with k=3, ell=3 is attained by using the two order-three factors (one may be the hole axis). If there is exactly one ternary axis and r=1 or 2, result 4 applies. The r=0 case is always handled by result 1. This establishes result 5.

## Reproduction and limits

See ../sims/mixed_short_check_agent44.py. Exact finite support-profile checks (all nonempty supports for 11 small products) verify 2,623,734 general-cost cases, 253,444 mixed-entropy cases, and 6,583 robust cases. A separate direct construction test checks 560 full graph partitions, including arbitrary short profiles, boundary, matching, mixed and two-factor regimes. These are regressions, not substitutes for the proofs.

The unresolved general case is no longer simply "multiple nonbinary axes": it is the high-threshold profiles not covered by the exact regimes above. Even the residual volume bound can be unattainable: e.g. K4 square K4 square Q4 at degree five admits at most 20 classes, not the naive 21 (each class confined to a cube layer costs >=12 and at most one such class fits a layer; cross-layer classes cost >=16, so 21 classes require at least five cross-layer classes and exceed 256 vertices; the binary formula after fixing one full K4 gives 20). Thus a full characterization will require a packing-aware refinement, not merely a better minimum-size bound.
