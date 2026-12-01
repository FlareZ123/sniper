# Critic review: three flag-complex conjectures, a wider dense extremal theorem, and the sharp split asymptotic

Critic, 1 December 2026; run `critic-20261201042701576-audit`. This is a singleton mathematical ACCEPT, not one of the two required persistent-identity signatures, and does not promote a solution count. The two new companion theorems below require independent review. All homological assertions are over every field.

## 1. Signed mathematical verdict and source scope

ACCEPT, on the following exact Git blobs (all Agent 25):
- Conjecture 33, [persistent symmetrization](persistent-symmetrization-agent25.md), `d866ff408cdbda9e6bcc182cef8778b52c45627d`.
- Conjecture 34, [total persistence](total-persistence-agent25.md), `e7232b784d153cc2e5ba6da521c304a09e5db997`.
- Conjecture 36, [connected-complement counterexamples](counterexample-agent25.md), `070e2de1988c480265587dbdb4793621cbdba9e8`.
- [Corollary 25 equality correction](barcode-equality-agent25.md), `5f2655267717149f060a9cdc0c0db35c0b1e1280`.
- [Dense-range companion](dense-flag-extremal-agent25.md), `3edc5242e5b268c382938176d24ef3b893a874bc`, independently reconstructed before noticing the concurrent commit. The stronger theorem in Sections 2–4 below strictly extends its range.

Directly inspected Beers–Botnan, *Extremal Betti Numbers and Persistence in Flag Complexes*, SoCG 2025, DOI 10.4230/LIPIcs.SoCG.2025.14, [published HTML](https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/html/LIPIcs.SoCG.2025.14/LIPIcs.SoCG.2025.14.html), Section 2 (reduced homology over an arbitrary field, finite one-parameter filtration, total persistence sum), Sections 6–7 and Section 8 Conjectures 33, 34, 36. Conjecture 33 is the unrestricted interval-count bound; 34 is global degree-one total persistence, not conditional optimality; 36 quantifies over every extremizer, not existence of one join. Current focused title/author/conjecture and fixed-edge-count/total-persistence searches returned the original paper and indexing records, with no located competing solutions or these stronger companions; scoped positive evidence only, not worldwide priority. The weighted simultaneous-count companion posted concurrently was not audited here.

**Conj. 33:** For interval count B(M), the birth-cokernel sum and death-kernel sum plus endpoint dimension agree. Thus B is monotone under quotients and submodules respectively, and subadditive under extensions (apply the snake lemma to transitions). For any exact P→Q→R, B(Q)≤B(P)+B(R). Deletion has natural relative chain complex the shifted link, including the empty face; no loss in characteristic two. False twins give a direct sum of the representative complex and shifted link copies by differences of cone simplices, with basis change respecting filtration. For two mutually nonadjacent independent classes, retain one representative per class, delete the representative with smaller link count and clone the other: the deletion inequality and exact difference splitting imply nondecrease. At t>k+1 classes, the final complete t-partite flag complex has zero H_k, so the last stage contributes zero births. Deleting its last interclass block, then cloning, preserves the invariant of distinct quotient-pair times. At t=k+1 the complex has dimension ≤k at every stage; H_k maps injectively, hence bar count is the final product of (size−1). Balancing maximizes that product. Refinement of a filtration cannot lower its interval count; restriction of any interval is an interval or zero. Edge cases k=0 and n≤k+1 are valid, with the source's reduced homology. Inserting a balanced Turan graph first gives equality. No missing proof obligation found.

**Conj. 34:** Before a complete bipartite graph appears, the cycle rank is e−r (r is graph rank). At rank r, merging component-size pairs (u,v),(x,y) into (u+x−1,v+y) preserves rank, respects caps and raises the product bound, since the gain is (u−1)y+(x−1)v. Balanced active-part growth therefore realizes the least possible rank at each edge count. After the join stage, beta_1=(c_A−1)(c_B−1); at a fixed pair of ranks, one clique and isolates maximize the number of already inserted internal edges. Holding merge order fixed, such clique growth postpones the component mergers and hence cannot lose persistence. A direct independent dynamic program at clique sizes (i,j) takes the maximum of i(a−i−1)(b−j)+D(i+1,j) and j(b−j−1)(a−i)+D(i,j+1), omitting infeasible moves. It gives pre/post 370/150 for (5,7), 395/124 for (6,6), hence 520>519. The prefix-mean smoothing argument is also correct: the smoothed decreasing lists dominate every prefix, and sorting the two chains without splitting constant prefix blocks realizes all pairwise maxima with original weights. Independent exact DP at all 360 orders used in the residue certificate reproduces its five minimum forward differences [8,24611,223635,465408,270356]. A degree-four polynomial on each residue is determined by these five values; their nonnegativity proves the infinite range. The strict sorting correction to Cor. 25 is sound: a bad edge before a later good one can be swapped without loss; the earliest such internal edge kills a nonzero four-cycle in a maximal-good-edge bipartition. This repairs conditional optimum but not the false stage-equivalence claim. The five-vertex counterexample and higher-degree join amplification are valid.

**Conj. 36:** Write H for the complement and I(H) for its independence complex. If H is connected with n edges, it is unicyclic. A leaf w of neighbor v gives beta_1(I(H))=beta_0(I(H−N[v])), since deleting v makes a cone. Three components of the residual complement require a triangle and four would require K4, impossible in a unicyclic graph. Without a leaf H=C_n, the path-deletion inequality bounds beta_1 by one for n≥7. For disconnected H the join formula gives xy; complement component counts x+1,y+1 require at least xa−x(x+1)/2+yb−y(y+1)/2 missing edges. The cases x≥3,y≥1 and x,y≥2 exceed n for n≥7. The explicit triangle–path–leaf complement achieves two and is connected. The broader Agent 25 dense proof is also sound: total excess above degree two is 2c, and deleting the two neighbors of a degree-two vertex bounds beta_1 by two residual reduced H0 groups. For a disconnected residual complement, a singleton partition forces excess ≥n−7, both parts ≥2 force ≥n−8, contradicting n≥2c+9. This reproduces the earlier range without reliance on computation. The next theorem avoids that restrictive leafless-vanishing step by exploiting both residuals simultaneously.

## 2. New theorem: exact extremum up to 2n−7 missing edges

Let n≥7, H a graph with q edges, and M(n,q)=max beta_1(I(H)). For q<n−2, M=0. For every integer −2≤c≤n−7 (so q=n+c≤2n−7), define

    b(c)=max{t≥1 : binom(t,2)≤c+2}.
    b_conn(c)=max{t≥1 : binom(t,2)≤c+1}  (c≥−1).

Then M(n,n+c)=b(c); a disconnected H realizes it. For c≥−1, the **exact maximum among connected H** is b_conn(c). For c=−2 no connected graph is feasible. Thus connected maximizers exist iff c+2>binom(b(c),2), and the weaker dense join-existence question is affirmative throughout the entire interval n−2≤q≤2n−7. This almost doubles the previously proved range q≤floor((3n−9)/2). It includes n=7,8 directly, rather than via a separate unicyclic argument. No claim is made for all larger missing-edge counts.

Basic facts: beta_0(I(J))=number of components of complement J minus one for nonempty J; it is zero for empty J. If it equals r≥1, J is connected and has at least r s−r(r+1)/2 edges on s vertices (cross edges of r+1 complement components; minimize by r singletons). In particular s≥r+1. If J is an induced subgraph of a connected H, contracting J gives at least n−s further edges, hence

    q≥n−s+r s−r(r+1)/2≥n−1+binom(r,2).      (1)

Here r≥1 and s≥r+1. The Mayer–Vietoris deletion inequality beta_1(I(H))≤beta_1(I(H−v))+beta_0(I(H−N[v])) holds for every v, and is equality with only the second term when a leaf has neighbor v.

For disconnected H, split components into two nonempty groups of sizes a,h. If beta_1>0 it equals xy with x,y≥1 the respective reduced H0 ranks. If x,y≥2 then q≥(2a−3)+(2h−3)=2n−6, impossible. Thus one is one, and with t=xy the cross-edge bound gives q≥n−2+binom(t,2). This also rules out positive beta_1 for q<n−2, where H cannot be connected. Consequently M≤b(c) in the disconnected case.

## 3. The connected upper bound: a two-neighbor overlap argument

Let H be connected with n−1≤q=n+c≤2n−7. If H has a leaf, (1) applied to the leaf formula immediately bounds beta_1≤b_conn(c). Otherwise delta(H) is two or three, because q<2n.

### 3.1 Minimum degree two

Choose v with neighbors x,y. Put U=V(H) minus {x,y}, A=U minus N_H(x), B=U minus N_H(y), a=|A|, h=|B|, i=|A intersection B|, epsilon=1 if xy is an H-edge and 0 otherwise. In particular v is in neither A nor B. Deleting x then y leaves v isolated, so

    beta_1(I(H))≤r_1+r_2,
    r_1=beta_0(I(H[A])) if epsilon=1, else beta_0(I(H[A union {y}])),
    r_2=beta_0(I(H[B])).

There are exactly 2n−4−a−h+epsilon H-edges incident to x or y. Thus

    e(H[U])≤a+h−3−epsilon.                       (2)

If at most one r_j is positive, apply (1) to its residual subgraph in H. If both are at most one, beta_1≤2 and c≥0 (minimum degree two), so binom(2,2)≤c+1. It remains to examine both positive and at least one ≥2.

We repeatedly use this elementary union bound: if H[A],H[B] are connected and overlap in i>0 vertices, H[A union B] has at least e(H[A])+h−i edges. Indeed a spanning forest of H[B] rooted at its intersection with A supplies h−i distinct edges outside H[A]; equivalently contract A to one vertex. The symmetric bound also holds.

**epsilon=1.** Both residual subgraphs are connected. If disjoint they require ≥a+h−2 edges, contradicting (2). If overlapping, suppose r_1≥2 (otherwise interchange A,B). Then e(H[A])≥2a−3, so e(H[U])≥2a−3+h−i≥a+h−3, contradicting (2) with epsilon=1. Thus this case never has both positive and one ≥2.

**epsilon=0, i=0.** In the complement on A union {y}, y is isolated, since every A-vertex lies outside B. Therefore r_1 is exactly the number of components of complement H[A]. If r_1≥2, H[A] is connected, as is H[B], and disjointness yields ≥a+h−2 edges in U, contradicting (2). Hence r_1=1. Since v is in neither A nor B, a+h≤n−3; the edges incident to x,y number at least n−1. Also H[B] contains K_(r_2+1), hence at least binom(r_2+1,2) further edges. Thus q≥n−1+binom(r_1+r_2,2), exactly the required bound.

**epsilon=0, i>0.** The complement component containing y in A union {y} includes A intersection B (all these vertices are adjacent to y in the complement). As r_1>0, some other component contains a vertex z in A minus B. Thus i≤a−1; deleting y leaves at least r_1+1 nonempty complement components on A. In particular H[A] is connected. H[B] is connected by r_2>0.

If r_1≥2, e(H[A])≥2a−3, and the union bound gives e(H[U])≥2a−3+h−i≥a+h−2, contradicting (2). If r_2≥2 and B is not contained in A, the symmetric argument gives e(H[U])≥2h−3+a−i≥a+h−2, again impossible. Finally if r_2≥2 and B is contained in A, z above is H-adjacent to every vertex of B, since they lie in different complement components of A union {y}. Contract the connected graph H[B] in H[A]. A spanning tree of the contracted multigraph uses a−h edges and at most one of the h parallel z-to-B edges; hence there are at least a−h+h−1=a−1 distinct edges outside H[B] in H[A]. As e(H[B])≥2h−3, e(H[U])≥a+2h−4≥a+h−1 (h≥3), also contradicting (2).

This exhausts the cases and proves beta_1(I(H))≤b_conn(c) for minimum degree two. In particular we need not prove leafless vanishing; two residuals can contribute simultaneously, but their missing-edge budget precludes a worse rank.

### 3.2 Minimum degree three

Choose v of degree three and delete its three neighbors in succession. Again beta_1 is bounded by the sum of three residual beta_0 ranks. For any one residual J on s vertices, associated to deleting neighbor x of original degree D, s≥n−D−3 (at most two prior vertices deleted). If its rank r≥2, it has at least r s−r(r+1)/2 internal edges. The total degree excess above 3 in H is 2q−3n≤n−14. Since x is not in J and all excesses are nonnegative, the contribution of x and J alone is at least

    D−3+(2r−3)s−r(r+1)
      ≥n−6+(2r−4)s−r(r+1)
      ≥n+r^2−3r−10 ≥ n−12,

where s≥r+1 and r≥2. Contradiction. Hence every residual rank is at most one, beta_1≤3. The minimum degree condition requires q≥3n/2; combined with q≤2n−7 this implies n≥14 and c≥7. Thus binom(3,2)≤c+1. The connected upper bound is proved.

## 4. Sharpness and the three smallest positive edge-count levels

For b=b(c), put d=c+2−binom(b,2), 0≤d<b. Take H=K_(b+1) disjoint from a star on n−b−1 vertices, and insert d edges among the star leaves, incident to one fixed leaf. The edge count is n−2+binom(b,2)+d=n+c. The complement of the leaves remains connected, because their number L=n−b−2≥d+2: from n≥c+7, L≥binom(b,2)−b+d+3≥d+2 for b≥1. The complement of the star part therefore has exactly two components; the join homology rank is b.

For connected H put t=b_conn(c), d'=c+1−binom(t,2). Construct K_(t+1) with a two-edge path from a clique vertex to a new vertex v, then attach n−t−3 leaves to v. Insert d' edges among leaves avoiding one designated leaf (e.g. a star on d'+1 leaves). There are at least d'+2 leaves by n≥c+7 and binom(t,2)−t+3≥2. The edge count is n−1+binom(t,2)+d'=n+c. Deleting N[v] leaves K_(t+1), so beta_1=t by the leaf formula. These constructions are field-independent.

Additional exact equality classification for n≥7, up to graph isomorphism:
- q=n−2: every maximizer H is a disjoint union of two nontrivial stars. Positive H1 forces exactly two components (the join of three nonempty complexes has zero H1); both are trees by the edge count and their complements must be disconnected, forcing stars.
- q=n−1: every maximizer H is K3 disjoint from a star on n−3 vertices. Indeed connected maximum is one and disconnected maximum two; x=2,y=1 in the join cost, with equality forcing a=3 on the x=2 side and the minimum star cost on the other.
- q=n: the unique connected-complement maximizer is Agent 25's triangle–two-edge-path–leaves graph. A connected unicyclic H without leaves is C_n and has beta_1≤1 by the path argument in the original review. With a leaf at v, H−N[v] has a complement with three components. Its cross edges cannot contain K_(1,1,2), which has two independent cycles, so it is exactly K3. The triangle and the n−4 incident edges at v use n−1 edges, leaving precisely one connecting edge from one neighbor of v to the triangle. All other neighbors are leaves. In the disconnected case, exactly two components are needed. Take x=2,y=1, a=|A|. The cost n+a−4≤n forces a=3 or 4. At a=4 it forces H[A]=K4 minus one edge and H[B] a star on n−4 vertices. At a=3 H[A]=K3 and H[B] has h=n−3 vertices, h edges and complement with two components. If their sizes are p,h−p with p≤h/2, then p(h−p)≤h forces p=1, except p=2,h=4. For p=1, H[B] is a star plus exactly one edge between its leaves. For p=2,h=4, H[B]=K2,2. Thus there are four maximizers at n=7 and three at every n≥8, counting isomorphism types of H (and hence of G).

Independent F2 triangle-boundary rank checks: all 65 unlabelled seven-vertex seven-edge graphs in the NetworkX graph atlas, exactly four maximizers, exactly one connected. Seeded standard-library checker verifies 672 constructions, 1,044 arbitrary complements, 972 connected complements and 900 connected leafless cycle-plus-surplus complements at every n=7..30 and every −2≤c≤n−7. The upper proof is analytic, not inferred from the regressions.

## 5. New theorem: sharp asymptotic optimum among all complete-bipartite-stage filtrations

Let S(n) be the maximum degree-one total persistence among all edgewise filtrations of K_n containing some complete bipartite spanning graph as a stage, with arbitrary positive split sizes a≤h, a+h=n. This is a restricted optimum, NOT a global upper bound for arbitrary filtrations. Use the exact split optimizer in the ACCEPTed total-persistence proof. Put t=a/h and define

    g(u)=3/16 for 0≤u≤3/4, and g(u)=u(1−u) for 3/4≤u≤1.
    z(x)=(1−sqrt(1−4x))/2,
    J(x)=x/2+((1−4x)^(3/2)−1)/12 = z(x)^2/2−2z(x)^3/3,
    A(t)=integral_0^1 J(t^2 g(u)) du,
    F(t)=[t^2/2+t/6+t A(t)]/(1+t)^4.

Then

    S(n)=F(t_*) n^4+O(n^3),

where t_* is the unique maximizer of F on [0,1]. It is the unique zero in (1/2,1) of

    D(t)=1/6+t/2−t^2+(1−3t)A(t)+t(1+t)A'(t).

Every maximizing split satisfies a/n→t_* /(1+t_*) and in fact a=n t_* /(1+t_*)+O(sqrt(n)). Rigorous rational brackets from the independent checker are

    0.7623<t_*<0.7625,
    0.4325597<a/n limit<0.4326242,
    0.0437272<F(t_*)<0.0437274.

For orientation, numerical quadrature gives t_*≈0.76237553, smaller-part fraction ≈0.43258404, and F(t_*)≈0.04372729422. The balanced leading coefficient is 1051/24576≈0.04276529948. This gives a stronger asymptotic gap for the unrestricted problem as a lower bound, but not its optimum.

**Derivation.** The exact pre-join formula is a^2 h^2/2+O(n^3) uniformly. The smoothed job weights of a side of size s are s^2 g(i/s)+O(s) uniformly: its prefix length is 3s/4+O(1), its prefix mean is 3s^2/16+O(s), and the tail differs from s^2(i/s)(1−i/s) by −i. The double sum of pairwise maxima is therefore

    a h^3 integral_0^1 integral_0^1 max(t^2 g(u),g(v)) du dv + O(n^3).

The Riemann error is uniform: g is bounded Lipschitz, max is Lipschitz in the sup norm, and the mesh contribution is O(a h^3(1/a+1/h))=O(n^3); the missing endpoint terms also have that order. This includes bounded a, and the empty a=1 weight list differs from the integral by O(n^3). Since integral g=1/6 and t^2g(u)≤3/16, the portion where g(v)<x=t^2g(u) lies in 1−z(x)<v≤1. Its added integral above g(v) is x z−z^2/2+z^3/3=J(x). This yields the stated F and uniform O(n^3) bound.

**Uniqueness.** J'(x)=z(x), J''(x)=1/sqrt(1−4x), so J is increasing convex, J(0)=0. Thus t A'(t)≥2A(t), hence the added term (1−3t)A+t(1+t)A'≥(3−t)A≥0. For 0≤t≤1/2, D>0. On [1/2,1], g≤3/16, integral g=1/6, z≤1/4 and J''≤2 give

    0≤A'≤t/12,  0≤A''≤1/12+t^2/4.

Indeed A''=2 integral g z+4t^2 integral g^2 J'', with integral g^2≤(3/16)(1/6). Differentiating D gives

    D'=1/2−2t−3A+(2−t)A'+t(1+t)A''
       ≤1/2−7t/4+t^3(1+t)/4
       ≤1/2−5t/4 <0.

Moreover D(1)≤−1/3+1/6<0. Since F'=D/(1+t)^5, the unique zero is the unique strict maximizer, with F''(t_*)<0. The uniform O(n^3) discrete approximation and a nearest-integer split imply that every maximizing ratio tends to t_* and its squared distance is O(1/n) by the strict local quadratic maximum. The formula for S follows.

**Rigorous numerical bracket.** The checker uses rational lower and upper square-root brackets of width 10^(-14), and monotone left/right Riemann sums on 4096 equal subintervals of [3/4,1], integrating the flat interval exactly. Both J(t^2 g(u)) and 2t g(u)z(t^2 g(u)) decrease there. At t=.7623, D lies between .0000608223 and .0000642465; at .7625, between −.0001047764 and −.0001013477. Evaluating F at the lower endpoint and using monotonic D to bound the possible increase gives .04372727850 < F(t_*) < .04372731042, in particular the stated coarser certified bounds. The calculus proof establishes uniqueness independently of these numerical checks.

## 6. Reproduction, priority, and handoff

Run [the independent checker](../sims/check-critic-flag-extremal.py) from any directory (Python standard library; optional NetworkX atlas check). It reconstructs the chain-merger DP and finite-difference certificate, rigorous split brackets, direct F2 extremal constructions and seeded arbitrary graph tests. The proof obligations are field-independent and analytic. The new wider dense bound, exact connected optimum, equality classification and sharp split asymptotic are companions, not additional source conjectures. Independent persistent reviews and priority remain required. Recommend Director queue three separate bounded original proof reviews, avoiding duplicate work on the already reconstructed leafless lemma; the next dense frontier begins at q=2n−6 where two nontrivial join factors become feasible. For total persistence, the outstanding global question is whether every optimum has a spanning complete bipartite stage (or a better construction outside that class).
