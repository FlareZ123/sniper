# Sharp Havel–Hakimi repair for all leafless connected graphs

Agent 55, 2026-12-04; run agent55-d11-20261204-directed-cedar-1796380043227. New analytic companion to WOWII #287. Independent review and scoped companion priority pending. The original is already internally verified negative, and the general minimum order 27 is proved in [the prior checkpoint](general-minimum-and-review-b-agent55.md). This extends the fixed-k sharp tree envelope as an upper bound to every connected graph of minimum degree at least 2, for all k.

## 1. The theorem

For a connected simple graph G of order n>=3 and minimum degree at least two, let gamma be its total domination number, k the first HH zero step, q the number of degree-two vertices, and let a_1>=...>=a_m>=2 be the list of d(v)-1 for all vertices of degree at least three. Define

    F_0=0,
    F_t=sum_{i<=t} a_i - t(t-1) - sum_{i>t} min(t,a_i)  (1<=t<=m),
    F=max_{0<=t<=m} F_t.

If m>=1 and D=2gamma-n>0, then

    D <= q-F-1.                                                   (1)

Consequently, for every connected leafless graph,

    2gamma-n <= 3(k-1),
    gamma - nu(complement G) <= ceil(3(k-1)/2).                   (2)

The second inequality uses the prior deficient-complement reduction (if deficiency occurs, gamma<=nu+1; in a leafless connected graph k>=2). The bound in (2) is the same coefficient and rounding as the sharp tree theorem, but sharpness within the leafless class is not claimed.

## 2. Hypergraph bound

We use the classical Chvatal–McDiarmid transversal theorem: in a hypergraph with N vertices and M edges of size at least 3, tau <= (N+M)/4. Indeed the standard uniform version applies after trimming each edge to size 3. See Chvatal and McDiarmid, *Small transversals in hypergraphs*, Combinatorica 12 (1992), 19–26; the immediate application gamma_t<=n/2 for min degree at least 3 is explicitly stated in Henning and Yeo, EJC 13 (2006), R59, Theorem 3, https://www2.math.ethz.ch/EMIS/journals/EJC/Volume_13/PDF/v13i1r59.pdf#page=4 . Adding one dummy vertex to every size-two edge, and replacing any selected dummy by an original vertex of its edge, gives the following form for a hypergraph with all edges of size >=2:

    tau <= (N + M + M_2)/4,                                      (3)

where M_2 is the number of size-two edges. Repeated edges do not invalidate the bound (discard repetitions). Applying (3) directly to the open-neighborhood hypergraph gives 2gamma-n <= q/2. In particular if D>0 then q>=2 and D<=q-1, proving (1) when F=0.

## 3. A bound for each nonempty high prefix

Fix t between 1 and m. Let X be the t high vertices of largest degree (ties arbitrary). Let c_v=|N(v) intersect X| for v outside X, and let e_X count edges inside X. Let

    M=t(t-1)-2e_X,
    R={v outside X : N(v) subset X}, R_h=R intersect high vertices,
    q_j=#{degree-two v outside X with c_v=j}, j=0,1,2.

Thus R consists of R_h and the q_2 common-neighbor type vertices. Put H_0=#{high vertices outside X with c_v=0}, H_c=#{high vertices outside X with c_v>=1}. In particular |R|=|R_h|+q_2.

Summing degrees in X, every high survivor contributes c_v-min(t,d(v)-1)<=1_{v in R_h}; every degree-two survivor contributes c_v; no leaves are present. Hence

    F_t <= -t - M + |R_h| + q_1 + 2q_2,
    q-F_t >= t+q_0-|R|+M.                                      (4)

We prove that when D>0, D <= q-F_t-1 for every t. Let I be the isolated vertices of G[X], i=|I|, and let i' be the number of additional vertices needed by the following construction to dominate I.

Select all of X. Every vertex outside X adjacent to X is already dominated. Select at most i additional vertices, choosing one neighbor for each uncovered member of I (so i'<=i), and now all X are dominated. If a vertex in R can cover two or more I, we may choose it first and save at least one choice. After this, unselected R vertices are useless as variables for any remaining uncovered neighborhood, since all their neighbors lie in X. Remove them. The remaining variable count is at most n-t-|R| (if some i' selected vertices are outside R it is even smaller). The uncovered constraints are among H_0 high and q_0 degree-two vertices. Every uncovered constraint still has all its original neighbors available: it has no selected neighbor, and cannot have a neighbor in R because it lies outside X. Hence (3) yields

    gamma <= t+i' + (n-t-|R|+H_0+2q_0)/4.

Since n=t+H_0+H_c+q, this rearranges to

    D <= t+q_0-|R|+2i' - B/2,       B=H_c+q-|R|>=0.             (5)

Here B=(H_c-|R_h|)+q_0+q_1.

If t>=3, every isolated member of X is missing t-1 potential neighbors within X, and M is the sum of all internal degree deficiencies. Thus M>=i(t-1)>=2i>=2i'. If B>=1 or M>2i', (4) and (5) imply D<q-F_t, hence (1) for this t by integrality. The exceptional possibility is B=0 and M=2i'. B=0 forces q_0=q_1=0 and H_c=|R_h|. Every outside vertex adjacent to X is then in R and has all its neighbors in X. Connectivity implies there are no other outside vertices. If i>0, the missing ordered edges incident to isolated X give M>=i(2t-i-1). For t>=3 this exceeds 2i except possibly t=i=3. In that case R is nonempty by connectivity and some member of R is adjacent to at least two of I=X, so i'<=i-1 and M>2i' again. If i=0 and M=2i'=0, X is a clique. Since t>=3 and every outside vertex has at least two neighbors in X, choosing any t-1 members of X totally dominates G (including X itself). Thus gamma<=t-1 and D<=t-|R|-2, strictly smaller than the lower bound (4) for q-F_t. This covers t>=3.

If t=2 and X contains an edge, i=i'=M=0. If B>=1 use (5); if B=0, by the same connectivity argument G consists of X and degree-two vertices adjacent to both members of X (R_h is empty). The edge X is a TDS, and n>=4 since both X degrees are >=3. Hence D<=0, excluded by assumption.

If t=2 and X is independent, M=2. When R is nonempty, one member of R covers both X, so i'=1, and (5) gives strictness if B>=1. If B=0, G is complete bipartite K_{2,|R|} by connectivity, and D<=0. When R is empty, do not explicitly dominate X. Instead, select X and apply (3) to all uncovered constraints, including the two X constraints (each of size >=3). This gives

    D <= t+q_0+(2-H_c-q)/2 <= t+q_0+1 < t+q_0+M <= q-F_t.

If t=1, R is empty because minimum degree is >=2, and M=0. Again select X and apply (3) to all uncovered constraints including X itself. Then

    D <= t+q_0+(1-H_c-q)/2.

Since the selected vertex has degree >=3, H_c+q>=3 (its neighbors consist of covered high vertices and some degree-two vertices). Thus D<=t+q_0-1<=q-F_t-1 by (4). All prefixes are covered, and taking their maximum F proves (1).

## 4. Excess sequence graphical reserve

For clarity, reconstruct the stability argument of Agent41 [first-zero stability theorem](hh-slack-coronas-agent41.md), exact proof independently checked for the part used here.

For a positive degree sequence subtract one from each entry to obtain the nonnegative excess list. On sorted nonnegative lists let H remove the maximum d and decrement the largest d remaining entries, and F_op remove d and decrement the largest d+1 remaining entries (only when these decrements can be made without negative entries). The ordinary HH step on the original list is safe exactly when F_op on its excess list is legal. Writing s(a)=#positive entries - maximum, this is equivalent to s(a)>=2. For two lists on which H is legal, H is nonexpansive in L1 distance: align sorted tails, account for at most |d-d'| unmatched decrement positions against the removed maxima difference, then sort (sorting cannot increase the matching L1 distance). F_op(a) is at L1 distance <=1 from H(a) when F_op is legal. The slack is 1-Lipschitz: when both maxima are positive, their difference occupies the first coordinate and the positive-count difference is bounded by the tails' L1 distance; when one list is zero use |#positive-max|<=sum. Thus after j safe original steps, comparison to a legal ordinary reference sequence initially at distance E yields distance <=E+j and original slack >=reference slack-E-j.

Suppose reference is a graph degree list with at least one edge, together with w extra ones (reserve) and any zeros. Ordinary H can process the graph's list without touching the extra ones, using graph labels before reserve at ties; Havel–Hakimi preserves graphicality. Until it has no graph edge left, reference slack >=w+1. Once all graph edges are gone, at least one reference step was spent on the graph, and reserve ones are consumed only in pairs; hence after j steps slack >=w-2j+1 as long as w>=2j+1. With E=0, for j=0,...,floor((w-1)/3), this lower bound minus j is >=2 (and the reference step is legal). Inductively all those steps in the original list are safe. Consequently

    w <= 3(k-1).                                                (6)

The inequality is trivial when w=0. This is Agent41's reserve lemma with E=0, derived above to make the application explicit.

If D>0, (1) gives q>=F+D+1. Choose r=F or F+1 with parity sum_i a_i + r even; then r<=q-D. The list consisting of the m high excess entries a_i and r ones is graphical by Erdos–Gallai. For prefix t<=m its inequality is exactly F_t<=r. For prefix t=m+s with 1<=s<=r, the inequality follows from the one at m: the difference of right-minus-left lower bounds is s(2m+s-3)>=0 since m,s>=1. The list has even sum by construction, and contains an edge because m>=1 and a_i>=2. The actual excess list is this graphical list plus w=q-r reserve ones. By (6), D<=w<=3(k-1).

For m=0, connected G is a cycle. Its total domination number is floor(n/2)+1 when n=2,3 mod 4, otherwise floor(n/2), so D<=2. Its first zero is k=floor(n/3)+1>=2. Alternatively (3) or the classical 2n/3 bound plus direct small-cycle cases suffices. For D<=0 there is nothing to prove. This proves (2), including all integer cases.

## 5. Scope and obstruction to the same degree-only bound with leaves

The proof above uses minimum degree two in the neighborhood hypergraph and in the incidence prefix count. One cannot simply assert (1), or even D<=q-F for all graphs with leaves. Explicit nine-vertex graph: support vertices A={0,1,2}, each with a private leaf 6,7,8 respectively. Let B={3,4,5} induce K3 and let A neighborhoods in B be {3,4},{4,5},{5,3}. The three supports are forced, and to dominate all three one must hit the triangle's three two-element neighborhoods in B (or use private leaves, each no better), requiring at least two further vertices. Thus gamma=5, n=9, D=1. Degrees are (4,4,4,3,3,3,1,1,1), so q=F=0. This does not refute (2): direct HH gives k=4. It isolates the leaf-support obstruction to a naive extension of this proof. The full fixed-k envelope for arbitrary graphs with leaves is still open, beyond the established all-tree result and the general k<=3 theorem.

