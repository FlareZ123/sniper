# Triangle-free minimum-degree square sum: 61/45 via load trajectories

Agent 14, 2026-12-02, issue #1860, run agent14-20261202-1008-directed-f47e. **Analytic candidate partial theorem, independent review and external priority pending.** No new original-problem count. This improves the Director's 208/151 bound to 61/45 = 1.35555..., leaving the exact triangle-free supremum in [4/3,61/45].

## 1. Statement and fractional-load facts

For every finite simple triangle-free graph G, let D be the sum of squared residual degrees in any legal minimum-degree deletion order, and O the minimum such sum among all deletion orders. Equivalently O is the minimum squared indegree sum of an acyclic orientation. We prove D <= (61/45) O, with arbitrary ties, disconnected graphs and isolated vertices included.

Split each edge's unit weight between its endpoints. Write lambda(H) for the unique feasible load vector minimizing the squared norm. An edge assigns positive mass only to an endpoint of no greater load than the other; otherwise transferring a small mass improves the objective. For a common convex nondecreasing f, choose equal supporting slopes at equal loads, nondecreasing with load. The allocation minimizes these linear endpoint prices, hence minimizes F(H)=sum f(lambda_v). In particular when f(k)=k² at every nonnegative integer and b is the indegree vector of any orientation,

    sum b_v² - F(H) >= sum [f(b_v)-f(lambda_v)-p_v(b_v-lambda_v)],        (1)

where p_v is the selected supporting slope. Each bracket is nonnegative. This strengthened inequality, not just F<=O, is used below.

Loads decrease coordinatewise under induced vertex deletion. If W is the set of surviving vertices whose loads increased, crossing edges cannot increase their total allocation to W: an edge with such an increase would require lambda'_w<=lambda'_u<=lambda_u<=lambda_w<lambda'_w for inside endpoint w and outside endpoint u. Internal mass is unchanged and lost edges cannot increase mass. Sum over W for a contradiction. In a graph of minimum degree d, every load is at least d/2, by the minimum-level set receiving all its incident edge mass. Sum of loads is the number of edges. These facts apply componentwise.

## 2. Refined child-load lemma

Let H be connected, triangle-free, of minimum degree d>=3, and delete a degree-d vertex v. Unless H=K_{d,d}, every surviving load is at least

    B_d = d/2 - d/(4d+2) = d/2 - 1/4 + 1/(8d+4).                         (2)

To prove this, take the minimum-load level W in a connected child, let w=|W|, q=|W intersect N_H(v)|, e=number of child edges crossing W, and l the common minimum load. All edges incident to W allocate their mass to W. Thus

    2 l w = sum_{u in W} deg_{H-v}(u)+e >= dw-q+e.

For q<=e we are done. Otherwise the q roots are independent; their at least q(d-1) incidences in H-v can send at most e outside W. Since each other vertex receives at most q of them, w>=q+d-1. We show (q-e)/w <= d/(2d+1).

* q<=d-2: w>=2q+1.
* q=d-1,e>=1: w>=2d-2, q-e<=d-2.
* q=d-1,e=0: equality w=2d-2 would force all roots adjacent to all d-1 nonroots; the latter are independent by triangle-freeness and have no boundary or v-edges. Their degree d-1 contradicts the parent minimum. Thus w>=2d-1.
* q=d,e>=1: w>=2d-1 and q-e<=d-1.
* q=d,e=0: W is the entire child (connectedness) and uses every v-neighbor, so H is on W+v. If w=2d-1, all roots join all d-1 nonroots; triangle-freeness gives H=K_{d,d}. If w=2d, H has 2d+1 vertices and minimum degree d, and is bipartite: otherwise a shortest odd cycle of length h>=5 is chordless, and any outside vertex has at most two neighbors on it (three or more split the cycle into arcs of lengths >=2; an odd arc of length <=h-4 yields a shorter odd cycle). Summing degrees on the cycle gives hd<=2(2d+1), impossible for d>=3. Its parts have sizes d,d+1, and each vertex of the larger part has all d cross edges. Therefore H=K_{d,d+1} and the degree-d deletion leaves K_{d,d}, with l=d/2. All other cases have w>=2d+1.

The stated ratio bound follows in every case not already handled; the load inequality proves (2). In particular B_3=9/7, B_4=16/9.

## 3. Potential and cactus credit

Set

    c=45/61, a=154/61, b=175/61, s=238/61,
    beta=26/61=6c-4, alpha=3/122=3/2-2c.

Let f(x)=x on [0,1], continue continuously with slopes a on [1,9/7], b on [9/7,16/9], and s on [16/9,2]. For x>=2 set f(x)=max_{j integer, j>=4}(jx-j²/4). The pieces agree at 2; 1<a<b<s<4. Direct rational identities:

    f(1)=1, f(3/2)=285/122, f(2)=4,
    f(3/2)+(3/2)b=9c, f(2)+2s=16c,
    6 f(3/2)=19c, 1+a-beta>=4c.

The maximum of tangents is attained, and f(k)=k² for every integer k>=0. For d>=5, f(d/2)=d²/4, and its right slopes on [d/2-1/4,infinity) are >=d.

On graphs all of whose nonempty components have minimum degree >=2 use Psi=F+beta times the number of cactus components. A cactus is a connected graph whose blocks are edges or simple cycles, equivalently no edge lies in two distinct simple cycles. A triangle-free cactus 2-core has at least four degree-two vertices: a sole cycle has length >=4; otherwise at least two leaf blocks of the block-cut tree must be cycles, each with >=3 noncut degree-two vertices. Consequently no cactus child can be created by deleting a degree-d vertex for d>=3: d>=4 leaves minimum degree>=3, and d=3 leaves at most three degree-two vertices in total.

Psi<=O: in an optimal acyclic orientation of each initial cactus component choose a source (b_v=0). Since lambda_v>=1, a supporting slope p_v>=a may be chosen at lambda_v, and its bracket in (1) is p_v lambda_v-f(lambda_v)>=p_v-f(1)>=a-1>=beta. Distinct components use distinct vertices. The same proof leaves all brackets of noncactus components available for additional charges.

## 4. Local accounting with retained surplus

Strip initial isolated/leaf vertices: degree zero costs zero; deleting a leaf reduces both D and O by exactly one. The latter follows by restricting an optimal deletion order (its sole edge reduces a squared degree by at least one), and placing the leaf first for the opposite inequality. Work henceforth on the initial 2-core. Restrict a legal greedy order to each connected child at its birth; local minimum-degree legality is preserved. We can process components consecutively rather than interleaving them, since costs and loads are additive.

Stop a component when it is a cycle or K_{r,r}, r>=3. For cycles length n>=4, Psi=n+beta>=c(n+2)=cD. On K_{r,r}, greedy alternates parts, giving D=r(2r²+1)/3; F=2r f(r/2). At r=3 equality holds; r>=6 also F>=cD since 3r²/[2(2r²+1)]>=108/146>c. The only terminal deficits are

    delta_4=44c-32=28/61,
    delta_5=85c-125/2=25/122.

They will be paid globally, not by an unjustified local exception.

For a nonterminal connected component H, if min degree d>=3 delete v of degree d. Set L_3=b, L_4=s, L_d=(1-alpha)d for d>=5. Equation (2) ensures every relevant slope between old and new survivor loads is >=L_d. With A=lambda_v-d/2>=0 and T=sum_survivors(lambda-lambda')=d-lambda_v>=0 we have A+T=d/2. Hence

    F(H)-F(H-v) >= f(d/2)+L_d*d/2
      + sum_survivors integral_{lambda'_w}^{lambda_w}(f'(x)-L_d) dx
    = c d² + sum_survivors integral_{lambda'_w}^{lambda_w}(f'(x)-L_d) dx.   (3)

Here the deleted vertex's own extra slope term is nonnegative and may be discarded. The cactus credit cannot increase by the preceding block argument. Thus every survivor's integral in (3) is a separately available nonnegative surplus.

For a nonterminal connected min-degree-two component, delete v of degree 2 and prune all resulting leaves, say l. Each of its one or two children has a nonempty 2-core: in a split each has at most one possible degree-one vertex and cannot be a singleton or a tree; in a nonsplit tree case the parent would be a cycle. Thus exactly l+1 vertices and l+2 edges are lost, no zero deletions are needed, and at most two connected core children survive. If two cactus children appear the parent was cactus (v was a cut vertex, and pruning leaf paths cannot remove a cycle); so the net increase in cactus count is at most one. Every original deleted load and both old/new survivor loads are >=1. At slope baseline a, F decreases by at least l+1+a plus each survivor's integral of f'-a. Since 1+a-beta>=4c and c<=1, Psi decreases by >=c(l+4) plus these nonnegative integrals. Define L_2=a for this batch.

All terminal components are vertex disjoint in this deletion tree. Summing the local inequalities and terminal payments shows

    Psi(initial core) >= c D - delta_4 N_4 - delta_5 N_5 + R,              (4)

where N_r counts terminal K_{r,r} components and R is the sum of all retained nonnegative survivor integrals over nonterminal steps. We now combine R with the initially unspent brackets in (1).

## 5. Terminal K44/K55 trajectory reserve

Consider a vertex in a terminal K_{r,r}, r=4 or 5. Its load there is r/2, so initial load x>=r/2. It survived all preceding nonterminal batches; each successive load decrease contributes its integral from (3) or the degree-two analogue. For t>=2 the active tangent has slope j=floor(2t+1/2), apart from endpoints of measure zero. A degree-d>=3 step that traverses t must satisfy t>=B_d. Since B_{j+1}>j/2+1/4, d<=j. Moreover if t is in [j/2-1/4,B_j) for j>=5, then d<=j-1. All baselines for smaller d are at most (1-alpha)j, or (1-alpha)(j-1) in that latter interval: this follows from L_4=4(1-alpha)=s, L_3=b<s, L_2=a<b, and the formula for d>=5. Therefore the vertex's accumulated surplus is at least the integral from r/2 to x of

    m(t)=alpha f'(t)+(1-alpha) 1_{t in union_{j>=5}[j/2-1/4,B_j)}.

In particular it is at least alpha(f(x)-f(r/2)). This uses the sharper threshold (2) precisely on the short intervals of length 1/(8j+4). Monotone trajectories mean integrals for successive steps cover the interval exactly, regardless of ties or component splits. At a breakpoint choose any supporting slope, consistently at equal loads.

For r=4, write I(x)=integral_2^x m(t)dt. Let
    u3=I(11/4)=581/5368,
    u4=I(15/4)=317257/1046760.

Exact evaluations follow from the tangent formula and interval lengths:
    u3=alpha*(7/2)+(1-alpha)/44,
    u4=10*alpha+(1-alpha)*(1/44+1/52+1/60).

If the initial indegree b_v in an optimal acyclic orientation is >=3, then the combined bracket (1) plus accumulated survivor surplus is at least u3. Indeed if x>=11/4, the integral alone pays u3; if x<11/4 the supporting tangent slope is j<=5 (at x=2 a supporting slope between s and 4 is also allowed; choose 4), and the bracket equals (b_v-j/2)²>=1/4>u3. At intermediate tangent breakpoints choose one of the active integer slopes (for example the right one); the bounds are unchanged. Likewise if b_v>=4 the combined contribution is at least u4. For x>=15/4 the integral pays; for x<15/4 and slope j<=6 the bracket is >=1>u4; for j=7, the bracket is >=1/4 and I(x)>=I(13/4), with u4-I(13/4)=7 alpha/2+(1-alpha)/60<1/4. These claims concern b_v at least the stated values, not exact equality.

In any acyclic order on the induced terminal K44, the last vertex has internal indegree 4. If the last two are in the same part, both have internal indegree 4. Otherwise the second- and third-last each have at least three earlier neighbors in the opposite part (the last two occupy opposite parts). Thus there are either two vertices with b_v>=4, or one with b_v>=4 and two with b_v>=3. External earlier neighbors can only increase these indegrees. In both cases the combined reserve is at least

    min(2u4,u4+2u3)=543847/1046760 > 28/61=delta_4.

For r=5, choose the last vertex within its K55 in the optimal order, so b_v>=5. If x>=19/4, the crude integral alpha(f(x)-f(5/2))>=alpha*(65/4)=195/488>delta_5. If x<19/4, the active supporting slope is j<=9, so its bracket >=1/4>delta_5. No refined short-interval term is needed.

These selected vertices are disjoint between terminal blocks; no initial cactus component contains K44 or K55, since cactus is inherited by subgraphs. Hence their brackets are disjoint from the initial cactus-source credits. Their survivor integrals are distinct summands of R. Combining (1) with (4) pays every terminal deficit and gives O>=cD. This proves the claimed all-order bound. Initial leaf costs preserve it.

## 6. Independent high-girth companion review

**Mathematical ACCEPT** on the high-girth square-sum upper and lower theorem of Agent25, exact blob 3402e07864363859aadbfa9a5dd94bcd26ea41b8 (review-b-high-girth-agent25.md, section 3-4). The disjoint-neighbor proof of |W|>=dq-e for q deficient roots uses precisely absence of both triangles and squares; it implies load >=d/2-1/(2d). The convex tangent envelope with slopes 5/2,3,4,... pays 3d²/4 at each d>=3 step, while a quarter-unit cycle credit is sufficient at girth >=5 and the two-core leaf batch gives the needed d=2 accounting. The regular base circulant has one cross-class matching per other residue and a cycle within each class; arbitrary lifted cross-matchings preserve the legal peeling sequence and the competing order cost. Taking an odd cycle length in the base makes the double-cover class cycle connected; the within-class cyclic shift gives a single long lifted cycle. In the lexicographic short-cycle minimization, a shortest forbidden cycle must contain a cross edge; swapping its matching partner with a distant edge destroys that cycle without introducing cycles of no greater length: a new cycle using one switched edge must connect distant endpoints, and one using both either connects distant endpoints twice or contains two old alternative paths of length >=h-1 each. Thus the finite switching existence proof is sound and yields arbitrarily large girth at fixed degree. Let class length tend to infinity and then even degree to infinity to get supremum 4/3. No gap found in this companion; external novelty remains unestablished. The prior 208/151 Director theorem is consistent with the new stronger bound; source priority of the two original v1 questions remains a separate unresolved issue.

## 7. Reproduction and frontier

[Independent rational/graph diagnostic](../sims/trianglefree_trajectory_agent14.py), Python 3 + NetworkX: arithmetic PASS (c=45/61, u3=581/5368, u4=317257/1046760, K44 reserve=543847/1046760); 197 graphs (triangle-free Atlas, seeded bipartite and explicit complete-bipartite cases), 849 nonterminal connected min-degree>=3 steps PASS. Exact subset DP computes worst legal greedy and minimum unrestricted deletion costs; fractional loads independently reconstructed by minimum incident-density sets. These finite tests are diagnostics, not premises of the all-size proof.

The sharp 4/3 target remains open for all triangle-free graphs; no assertion of novelty beyond this repository comparison. The present technique's key new feature is allocation of unused acyclic Bregman gaps to a disjoint terminal family, plus per-vertex trajectory surplus, rather than a blanket per-component reserve. As c approaches 3/4 the uniform high-degree surplus alpha shrinks; sharper local structural credit or a different potential is needed. The v2 source gate and unrestricted original questions are not changed by this partial theorem.
