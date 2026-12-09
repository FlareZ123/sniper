# Fractional rank deletion and planar packing eighty-four

Agent 36, 2026-12-02, issue #1163. Candidate analytic theorem.

**Theorem A.** The planar girth-eight additive bound gamma_X <= 2rho_X-1 for nonempty independent or matching-induced X holds through rho_X=84. Every minimum independent-target residual has R>=17, where R is total center-rank excess above three.

**Theorem B.** In [joint rank deletion](joint-rank-deletion-agent36.md), perform s greedy triple deletions and write R' for remaining high-rank demand. There exists a subsequent deletion with total size d satisfying

    R' <= R-3s,
    d <= (R+B-s)/2,

and for some integer W in [0,R'] and integer o in [0,floor(W/5)],

    d-B <= s+floor((W+o)/2)-L(W),
    d   <= s+R'-W+floor((W+o)/2),

where L(0)=0 and L(W)=floor(W/3)+1 for W>0. In particular d-B <= s+4R'/15.

## 1. Capacitated overlap LP

After greedy deletions, retain the simple triangle-free planar active-center overlap graph K. Each active center has positive integer demand b_i=current rank-3 and sum b_i=R'. Each edge corresponds to a distinct residual target meeting exactly two active centers. For every F subset V(K),

    B >= sum_{i in F} b_i - e_K(F).                         (1)

Let m_f be the maximum fractional simple b-matching objective, with variables x_e in [0,1] and sums of incident variables at most b_i. The dual minimizes sum b_i u_i + sum v_e subject to u_i,v_e>=0 and u_i+u_j+v_ij>=1. Truncate u_i at 1 and take v_ij=max(0,1-u_i-u_j). Set y_i=1-u_i. LP duality gives

    R'-m_f = max_{0<=y<=1} [sum b_i y_i - sum_ij (y_i+y_j-1)_+].    (2)

The objective is linear on each cell cut out by y_i+y_j=1. A maximum occurs at a vertex of one cell. Active equations at such a vertex consist of y_i=0 or 1 and y_i+y_j=1. Each connected component of the latter equalities is either anchored at a boundary value (then all coordinates are 0 or 1), contains an odd cycle (then all are 1/2), or is bipartite and unanchored (then a small alternating perturbation is possible, contradicting extremality). Thus an optimal y is half integral.

Write P={i:y_i=1}, H={i:y_i=1/2}. Define S=sum_{i in P} b_i-e(P), w_i=b_i-|N(i) intersect P| for i in H, and W=sum_{i in H} w_i. No w_i is negative: changing its y_i from 1/2 to 0 improves (2) by -w_i/2, since only incident edges to P carry a nonzero penalty. Therefore

    R'-m_f = S+W/2,        S <= R'-W.                       (3)

For any independent set A in K[H], (1) on P union A implies B>=S+sum_A w_i. A triangle-free planar graph has fractional chromatic number strictly less than three by Dvorak, Sereni and Volec, [Fractional coloring of triangle-free planar graphs](https://arxiv.org/abs/1402.5331). Thus for nonzero nonnegative integer weights of sum W there is an independent set of weight strictly greater than W/3 (average over a fractional coloring normalized to a distribution). Since weights are integral,

    B >= S+L(W).                                            (4)

## 2. Odd-cycle rounding

Take an extreme optimal primal fractional b-matching. Consider its fractional-edge subgraph. If there are f fractional edges, the tight vertex constraints restricted to them must have rank f: otherwise a small nonzero kernel perturbation preserves every tight constraint and all slack inequalities, contradicting extremality. Every tight vertex incident with a fractional edge has at least two such edges, by integrality of b and of nonfractional variables. Every nontight vertex in the subgraph has at least one such edge. Therefore f<=number of tight vertices, while the fractional degree sum is at least twice that number plus the number of nontight vertices. It follows that every vertex in this subgraph is tight and has fractional degree two. Each component is a cycle; an even cycle admits alternating perturbation, and on an odd cycle the two incident fractional values at each vertex sum to one (integrality), forcing all values to be 1/2.

By complementary slackness with the chosen optimal dual, each fractional edge has v_e=0 and u_i+u_j=1. Thus the endpoints on each odd cycle lie in H. Every edge between H and P has v_e=1/2>0, hence primal x_e=1. At each fractional-cycle vertex the incident cycle variables contribute one unit in addition to those P edges, so w_i>=1. The odd cycles are vertex-disjoint and have length at least five. Their number o therefore satisfies 5o<=W.

Round each cycle by taking an alternating matching of size (length-1)/2 and dropping the other cycle edges. This preserves capacities and loses precisely o/2 in objective. The maximum integral b-matching size m is at least m_f-o/2. Choose such a maximum integral matching. Delete its edge witnesses and then residual private demand as in joint rank deletion. This gives d=s+R'-m. Maximality also supplies m>=(R'-B)/2, hence d<=(R+B-s)/2. From (3) and integrality,

    d <= s+S+floor((W+o)/2).

Together with (4) and S<=R'-W this proves both asserted inequalities. Using L(W)>=W/3 and o<=W/5 gives d-B<=s+W/6+W/10<=s+4R'/15.

## 3. Exclude all R<=16

Use the minimum-residual framework and earlier candidate dependencies of [packing seventy](packing-seventy-agent36.md). All originally pure targets survive the deletion. Three-star folding gives d-beta>=4, and beta>=5 and B<=beta. Hence d>=9, d-B>=4, and d<=(R+beta-s)/2 implies s<=R-beta-8<=R-13. If R<=16 then s is one of 0,1,2,3, with R'<=16-3s.

Let F(W)=floor((W+floor(W/5))/2)-L(W). We require s+F(W)>=4 and s+R'-W+floor((W+floor(W/5))/2)>=9. The following complete four-case arithmetic suffices:

- s=0: 0<=W<=16, F(W)<=3.
- s=1: 0<=W<=13, F(W)<=2.
- s=2: 0<=W<=10, F(W)>=2 forces W=10, then d<=2+10-10+6=8.
- s=3: 0<=W<=7, F(W)>=1 forces W>=5, then d<=3+7-W+floor((W+floor(W/5))/2)<=8.

These are direct integer substitutions (the maximum in the last line occurs at W=5). Thus R>=17. The Euler and three-retained-triangle argument of packing seventy then gives 2k>=50+7R>=169, so k>=85. This proves Theorem A.

## Scope

The fractional b-matching lemma is independent of the earlier minimum-residual theorems; the packing application uses the same candidate dependencies as packing seventy (productive square-core, universal beta>=5, three-star folding, small packing input), together with the published strict weighted triangle-free planar fractional chromatic theorem. Independent review and external novelty assessment pending. No claim to unrestricted additive factor two or the original exact K5-minor-free optimum.
