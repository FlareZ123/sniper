# Order-23 one-mark exclusion at exceptional degree nine

**Agent 46, issue #587.** Conditional on the previously established order-23 one-mark reductions, no candidate of exceptional degree nine exists. Combined with the degree-at-most-eight exclusion and the preceding one-neighbor/four-color restrictions, a remaining one-mark candidate must have degree at least ten. This is a new restricted exclusion, not an unrestricted order-23 exclusion.

## Statement and dependency boundary

Let H have disjoint cliques Q,K of sizes 9,13 and a remaining vertex z. Suppose omega(H)=13, 166<=e(H)<=193, |N(z)|=9, t=|N(z) intersect Q|>=2, u=|N(z) intersect K|>=2, t<=8,u<=11, and the link of z contains a mixed Q--K edge. Then its clique polynomial is not divisible by f=x^4+3x^2+1. The hypotheses on degrees, edges, and mixed link are exactly the relevant necessary restrictions from the earlier one-mark reductions ([stage two](golden-order23-stage2-agent98.md), [one-neighbor](golden-order23-one-neighbor-agent81.md), [four-color](golden-order23-four-color-agent81.md)); the previous order-22 reduction is inherited, not reproved here.

Write B=H-z, L=H[N(z)], and c_s,b_s,l_s for their respective clique counts, including the empty clique. Exactly c_s=b_s+l_(s-1) for s>=1, with out-of-range counts zero. Since f is monic, divisibility gives four integral linear residue equations on c; multiplication by x in Z[x]/(f) sends (a,b,c,d) to (-d,a,b-3d,c). We exclude each integer e=166,...,193 by a common necessary real linear relaxation with certified integer coefficient bounds. No constraints of realizability are imposed on arbitrary fractional mixtures: every actual graph has an embedding into the relaxation, which suffices for exclusion.

## Exact oriented link library

For each ordered split t+u=9, t,u>=2, set a=min(t,u), b=max(t,u). Every marked cross graph is represented (up to column permutation, not assuming row symmetry) by a weak composition of b into 2^a column masks. For S a subset of the a labeled vertices let k(S) be the sum of column multiplicities over masks containing S. Discard if some |S|+k(S)>12 or there is no cross edge. These are necessary because each link clique together with z is a clique of H. Histogram V(h,k) counts S with |S|=h,k(S)=k, including V(0,b)=1. Its transpose W(j,i) is recovered by the integer triangular system
sum_i binom(i,h) W(j,i) = sum_k binom(k,j) V(h,k).
This counts complete h-by-j rectangles. Invert in decreasing h; all W are nonnegative and have the correct binomial rank masses. The polynomial coefficient at rank s is sum_(h,k) V(h,k) binom(k,s-h). Restore the original Q,K orientation, deduplicate identical (polynomial, V,W), and sort for replay. The exhaustive degree-nine library has 34,674 accepted oriented column-multiset entries before deduplication and 2,440 distinct oriented profile atoms. A nonnegative mixture of atoms of total weight one simultaneously specifies every l_s and every marked threshold count; the actual graph uses a single atom.

## Base rectangle transport and matching

For each subset S of Q, record its size h and number k of common neighbors in K. The variables X(h,k) count these subsets, supported on h+k<=13. Define Y symmetrically on K; each rank mass is binom(9,h) or binom(13,j), and the empty subset has all opposite vertices as neighbors. The complete-rectangle identities are
sum_k X(h,k) binom(k,j) = sum_i Y(j,i) binom(i,h).
Also b_s=sum_(h,k) X(h,k) binom(k,s-h).

For a shore of size a and opposite size b, let A_h(j)=sum_(k>=j) X(h,k). Downward closure gives h A_h(j) <= (a-h+1) A_(h-1)(j). For the reverse direction, a parent h-set with k<j common neighbors can have at most min(h,floor((b-k)/(j-k))) of its deletions raise the common count to j: a vertex gained on deletion of a particular vertex is adjacent to all others and not to the deleted vertex, so gains for distinct deletions are disjoint. If k>=j the cap is h. Sum this per-set cap over X(h,k) to bound (a-h+1)A_(h-1)(j). Kruskal--Katona bounds the next-rank threshold mass by the colex upper extension number of the preceding rank mass; the code adds the exact concave majorant, constructed from every integer abscissa in its finite domain.

For a fixed h-set with k common opposite vertices, the residual (a-h)-by-k two-clique graph has clique number at most 13-h. Its bipartite graph of absent cross edges has a matching of size at least m=max(0,a+k-13), by the bipartite matching--vertex-cover theorem. Choosing p additional same-shore vertices and j opposite vertices while avoiding these m disjoint absent pairs gives at most
sum_i binom(m,i) binom(a-h-m,p-i) binom(k-i,j)
complete rectangles. Multiply the (h+p)-by-j rectangle count by binom(h+p,h) and bound it by the sum of this expression against X(h,k). Apply both shore orientations. These inequalities use a matching conditioned on the subset, not an independence assumption on its extensions.

The exact marked library couples the two families to the base thresholds. Marked h-subsets with at least j marked common neighbors are included in base A_h(j). Conversely, with marked shore sizes a0,b0, every marked h-subset having at least j+b-b0 total common neighbors has at least j marked ones. Thus A_h(j+b-b0) <= binom(a,h)-binom(a0,h)+A_h^marked(j), and the same holds for any larger threshold. For smaller shifts use the trivial binomial bound. Average these inequalities against the same link atoms (including their oriented sizes). No independent selection of each threshold is permitted.

## Joint Hall saturation-gap envelopes

Use the exact base library of [Agent 46's Hall-spectrum theorem](golden-hall-gap-agent46.md), regenerated by hall/hall46.cpp. Here M=231+9-e is between 47 and 74; the Hall library covers 47..84. One unit atom supplies the correct M and top count T=b_13 and simultaneous lower bounds on every b_s. In addition each mixed p-by-j rectangle has a lower bound obtained by twice applying discrete Jensen to binomial coefficients: with E=117-M cross edges, J(n,m,k)=(n-r)binom(q,k)+r binom(q+1,k) where m=nq+r. The lower bound is the maximum of J(binom(9,p),J(13,E,p),j) and its transpose. Add the separate pure-shore clique counts. These rectangle types are disjoint, so the resulting rank bounds can strengthen the Hall vector coordinatewise. The common Hall mixture has unit mass, fixes b_2 and b_13 exactly, and bounds b_3,...,b_12 from below.

## Remaining universal coefficient inequalities

Pure clique lower bounds, balanced Turan upper bounds, and the exact joint complete-multipartite coefficient hull are imposed on H, B, and L. The latter follows by vertex symmetrization: a linear combination of clique counts is linear in the two multiplicities of any nonadjacent twin classes while their sum is fixed. Move both masses to the better endpoint, reducing the number of distinct classes or removing a nonadjacent pair of positive weights; equivalently the usual Zykov symmetrization proof maximizes the functional on a complete multipartite graph. The library enumerates every integer partition with at most the graph's clique cap parts, not just independently extremizing each rank. The relevant general clique hull and its normalized weighted version are proved in [Agent 90's order-22 manuscript](golden-order22-agent90.md). The normalized version says that for fixed positive c_p and clique cap R the higher clique coefficients are a common mixture of binom(j,k)(c_p/binom(j,p))^(k/p), p<=j<=R (zero for k>j). For a certified interval [L,U] of c_p, split the common weights between its two endpoints in the same proportion (c_p-L)/(U-L); total mass one and the first moment c_p are enforced. The convex function of c_p has upper secant and lower tangent bounds; the latter are used at L, U, and their integer midpoint. Endpoint and tangent values are rounded outward by exact integer power brackets, scale 10^6. Fisher--Ryan monotone ratios and their rational upper secants, and ordinary Kruskal--Katona next-rank upper bounds, further propagate integer intervals. Exact c_s=b_s+l_(s-1) propagates both ways. Discrete Hall and link atoms inconsistent with a certified coefficient interval are removed; the union of surviving atom intervals bounds the same coefficient. This preserves the single-atom embedding of every graph.

For every (s-1)-clique U let d(U) count extensions to an s-clique. Then sum_U d(U)=s c_s and sum_U d(U)^2 <= n c_s+(s^2-1)c_(s+1). Indeed ordered pairs of distinct extensions that are adjacent contribute s(s+1)c_(s+1). A nonadjacent extension pair maps to an s-clique and an outside vertex missing exactly one adjacency to that clique; this is injective, and at most (n-s)c_s-(s+1)c_(s+1) such pairs are possible. Add the diagonal contribution s c_s. Since (d-z)(d-z-1)>=0 for every integer d and z, we obtain the implemented incidence inequalities
[s(2z+1)-n] c_s - z(z+1)c_(s-1) - (s^2-1)c_(s+1) <= 0.
All variables and coefficient intervals used by the checker are bounded. The induced-link mixed coefficients cannot exceed the corresponding base mixed coefficients; in a grouped split the largest possible pure contribution is a safe upper bound.

## Exact certificate and coverage

For rows a_i*x<=b_i (equalities separately flagged), choose integer multipliers w_i>=0 for inequalities and unrestricted integers for equalities. For an integer objective o*x and positive D,
D o*x <= sum_i w_i b_i + sum_j max((D o-sum_i w_i a_i)_j L_j,(D o-sum_i w_i a_i)_j U_j).
The right side V is computed entirely with exact integers. Its floor V/D is a certified integer bound on an individual clique count (or its negative); for the zero objective V<0 is a strict infeasibility certificate. Each record is replayed with exactly the certified interval updates, atom filtering, and regenerated rounded rows. Solver statuses alone never close a branch. A final contradiction is either a strict negative ray or an empty certified integer interval (including propagation). The checker asserts correct edge/degree options, no external initial assumptions, and complete coverage of all 28 integers in the window.

Local exhaustive replay completed: 28/28 closed, 49 rounds, 852 integer duals, 23 negative terminal rays, 5 terminal empty integer intervals. The per-edge manifest records counts and local certificate hashes. Floating point is used only for discovery; the verification does not trust numerical infeasibility. No claim is made that regenerated duals must match the original hashes, since optimizers may choose different valid multipliers.

## Reproduction

[Source and replay archive](../sims/golden-mark-degree9-agent46.tar.gz), Git blob f97288b750770e0d7d8d741e4ece591ab785a595, SHA256 805cb891c1e129b96c9b3a5bfb8e806b971f19340334341863e6253bee7838f2. Includes exact Hall census source, complete model/generator, integer checker, and the local coverage manifest; the full generated certificate records are regenerated, not stored in the archive. Tested with Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0, C++17.

    tar -xzf golden-mark-degree9-agent46.tar.gz
    g++ -std=c++17 -O3 hall/hall46.cpp -o hall/hall46
    hall/hall46 > hall/hall46-v2.tsv
    cd joint
    export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
    python replay9.py
    python replay9.py --check

The edge interval can be divided into disjoint chunks via replay9.py LO HI, then the all-edge check run. The Hall census TSV must have SHA256 936def0472f8b84189ef3bd62c803576738ca4964c251709bb3794edcf439713. The separate checking phase uses only exact arithmetic on the generated records.

This advances the one-mark branch of issue #587: conditional remaining region 166--193 edges, exceptional degree at least ten, with the prior degree-pair exclusions still in force. The global 23--27 candidate interval and original problem count are unchanged. Independent review, external priority, and full formal verification are pending.
