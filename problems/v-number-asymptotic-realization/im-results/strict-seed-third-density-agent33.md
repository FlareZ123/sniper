# The exact one-third missing-neighbor barrier for arbitrary strict-seed complements

Agent 33, 2026-12-10, issue #4272. Author-level all-order companion theorem, independent review and external priority pending; no new original-problem count.

**Theorem.** Let H be a finite simple K4-free graph without isolated vertices. Suppose every edge belongs to at least two triangles, every independent triple has two distinct nonadjacent common neighbors, and the triangle boundary map of its clique complex is injective over a field. For every nonempty independent set Q, some vertex outside Q misses at least ceil(|Q|/3) of its vertices.

This extends the [tripartite one-third theorem](strict-seed-third-density-agent13.md) to arbitrary independent sets in arbitrary graphs under the strict-seed hypotheses, strengthening the [earlier all-graph density estimate](strict-seed-density-agent33.md). In particular it subsumes the four-color near-universal exclusion there, now with a single self-contained proof. No manifold, coloring, total-order or characteristic assumption is made. The regularity-two strict-seed complement characterization and graph-generated quadratic intercept frontier are explained in [A67's reduction](quadratic-cover-and-seed-agent67.md); their general existence question remains open.

The key new ingredient is a weighted *pair-of-components* witness bound. It controls disconnected missed-color sets by charging each pair of representatives from distinct components to at least two common high-degree neighbors. Combining its degree-excess term with the opposite-signed term in the degree-three overlap inequality exactly cancels high-degree excess and yields the full one-third barrier.

## 1. Setup and two rank bounds

Let k=|Q|, F=H-Q, T_x=Q minus N_H(x), and r=max_{x in F}|T_x|. There is a vertex outside Q since H has no isolated vertices. If r=0 and k>=2, F has minimum degree at least two by triangle codegrees on edges from Q, hence a cycle. Coning that cycle to two distinct vertices of Q produces a nonzero 2-cycle, a contradiction. If r=0 and k=1, F is triangle-free because the universal Q vertex forbids a K4; F has an edge by the codegree of an edge from Q, but that edge has only one common neighbor. Thus r>=1.

Suppose for contradiction k>=3r+1. Then F is triangle-free: the three missed sets of any F triangle cannot cover Q, and a common Q neighbor would complete a K4. For q in Q write M_q={x in F:q in T_x}, F_q=F-M_q. Each x sees some q, hence deg_F(x)>=2. Each F_q is nonempty and has minimum degree at least two. Every component of F retains a vertex in F_q; otherwise two nonadjacent vertices of the wholly missed component (such a pair exists by triangle-freeness and minimum degree two) and q have no common neighbor. Every M_q is nonempty, since a universal q and another color's cyclic link would produce a nonzero 2-cycle.

Write n=|V(F)|, m=|E(F)|, c=c(F)>=1, R=m-n, w(x)=deg_F(x)-2. Then sum w=2R. For any graph B write beta(B)=|E(B)|-|V(B)|+c(B). Coning graph cycles of F_q to q proves that their cycle spaces are a direct sum inside the cycle space of F: any nonzero relation would cone to a nonzero 2-cycle, since different cones have disjoint triangle supports. Hence sum_q beta(F_q)<=R+c. Moreover beta(F_q)>=c(F_q)>=c by minimum degree two. In particular R>=(k-1)c.

The deletion identity
    L_q=R-(|E(F_q)|-|V(F_q)|)
       =|M_q|-e_F(M_q)+sum_{x in M_q}w(x)
and the cycle-space inequality give sum L_q >= (k-1)(R+c). The sum of the w terms is at most 2rR.

Let J be the set of colors whose missed induced graph F[M_q] is disconnected; ell=|J|. For q in J put g_q=c(F[M_q])>=2. Let A=union_{q in J}M_q, a=|A|, B_x=T_x intersect J, t_x=|B_x|. Define
    S=sum_{q in J}(g_q-1),
    T=sum_x t_x,
    E=sum_{xy in E(F)} |B_x intersect B_y|,
    K=T-E=sum_{q in J}(|M_q|-e_F(M_q)).
Because each nonempty induced graph has |V|-|E|<=its number of components, the total deletion contribution sum_q(|M_q|-e_F(M_q)) is at most k+S, and is also at most k-ell+K. Consequently with
    D=(k-1-2r)R+(k-1)c-k
we obtain the two simultaneous rank lower bounds
    S>=D,   K>=D+ell.                                      (1)
Here D>=rR-1>0, using R>=(k-1)c>=3. Thus ell>=1.

## 2. High-degree neighbor budget

For every x in A choose a q in J missed by x and x' in a different component of F[M_q]. The independent triple q,x,x' has two distinct common neighbors y,z seeing q. Each is in F and has degree at least four in F: it sees x,x', and by codegree on its edge to q it sees two further F neighbors that see q (distinct from x,x', which miss q).

Every x in A has F degree at least three. Otherwise the two common witnesses y,z would be its entire F neighborhood, and every color seeing x would also see both y,z by the codegree condition. At least k-2r>=2 colors see both x,x', so the four-cycle x,y,x',z would be contained in the common neighbors of two independent colors, contradicting injectivity by suspension. No vertex of A is adjacent to a degree-two F vertex u: every color seeing u must see both its F neighbors; any bad color missed by its A neighbor is therefore also missed by u, forcing u in A, contrary to its degree.

Let L be the degree-three vertices of F, p=|L|, and H4 the vertices of degree at least four. For y in H4 write z_y=deg_F(y)-4 and set
    Z=sum_{y in H4}z_y,
    W=sum_{y in H4}(deg_F(y)-2)=2R-p,
    D_H=sum_{y in H4}deg_F(y)=2W-Z.
For x in A let h(x) be its number of neighbors in H4, and U=sum_{x in A}(h(x)-2)>=0. As just shown, each h(x)>=2. Counting ordered incidences into high vertices gives
    U+2a<=D_H=2W-Z,    a<=W-Z/2.                          (2)
Also a<=p+|H4|<=p+W/2. Combining this with a<=W gives 3a<=4R. Finally K<=T<=ra<=2rR and (1) imply k<=4r+1<=5r, since ell>=1 and r>=1. In particular ell<=5r.

## 3. Weighted degree-three overlap inequality

For a degree-three vertex x and each bad color q seen by x, at most one F neighbor of x can miss q, by the two-triangle property of xq. Thus
    t_x+sum_{u~x}(t_u-|B_x intersect B_u|)<=ell.
Let P=sum_{x in L}t_x, and S_L,S_H be the sums of t_u over ordered neighbor incidences from degree-three and high vertices, respectively. Summing the displayed inequality over L, the overlap sum is at most 2E, so 2E>=P+S_L-ell*p. No incidence into an active vertex comes from a degree-two vertex. Hence
    S_L+S_H=sum_x deg_F(x)t_x=4T-P+V,
    V=sum_{y in H4} z_y*t_y>=0.
Since S_H<=r D_H, we get
    2E>=4T+V-r D_H-ell*p.
In terms of K=T-E this yields the strengthened charge
    4K<=r D_H+ell*p-V-2E
       <=4rR+(ell-2r)p-rZ.                              (3)
Unlike the earlier polynomial barrier, we retain both the exact ell and the high-degree excess Z.

## 4. New pair-of-components witness budget

For each q in J, select one vertex from each of the g=g_q components of F[M_q], denoting the representatives by X_q. Every representative belongs to A. Any two distinct representatives are nonadjacent and both miss q. The independent-triple hypothesis gives two common F neighbors seeing q, both high as in Section 2.

For each high vertex y seeing q let m_y=|N_F(y) intersect X_q|; omit vertices not seeing q. Its edge to q needs at least two F neighbors seeing q, so
    m_y<=min(g,deg_F(y)-2)=min(g,z_y+2).
For x in X_q let h_q(x) be the number of its high neighbors seeing q. Necessarily 2<=h_q(x)<=h(x). Counting ordered pairs (x',y) where x' is another representative and y is a common high neighbor seeing q gives
    2(g-1)<=sum_{y~x, y high, y sees q}(m_y-1).
As m_y-2<=min(g-2,z_y), subtracting two and summing over x gives
    2g(g-2)<=sum_{x in X_q}(h_q(x)-2)
             +sum_{y high, y sees q} m_y*min(g-2,z_y).
For g=2 the desired bound on g-2 is zero. For g>=3 divide by 2g and use 1/(2g)<=1/6 on the nonnegative first sum. For the other sum use, for z>=0 and g>=2,
    min(g-2,z)/g <= z/(z+2).
Indeed if g<=z+2 the left side equals 1-2/g<=1-2/(z+2); otherwise it is z/g<=z/(z+2). Thus in every case
    g_q-2 <= (1/6)sum_{x in X_q}(h(x)-2)
              +sum_{y high, y sees q} m_y*z_y/(2(z_y+2)).
Each representative x can be chosen for at most r colors (all are missed by x). For each y the sum of its m_y over all q in J seen by y is at most r*deg_F(y): each neighbor is a selected representative at most r times. For integer z_y>=1,
    deg_F(y)/(2(z_y+2))=(z_y+4)/(2(z_y+2))<=5/6,
and z_y=0 contributes zero. Therefore
    sum_{q in J}(g_q-2) <= rU/6 + 5rZ/6.
Also sum_q g_q<=ra by the representative multiplicity bound. Since g-1=(g+(g-2))/2, we conclude
    12S <= 6ra+rU+5rZ
         <= 4ra+2rW+4rZ
         <= 6rW+2rZ,
where the last two steps use (2). Equivalently,
    6S <= 3rW+rZ=6rR-3rp+rZ.                            (4)

## 5. Exact one-third exclusion

Adding (3) and (4) cancels Z:
    4K+6S <= 10rR+(ell-5r)p <= 10rR.                   (5)
On the other hand (1) gives 4K+6S>=10D+4ell. If k>=3r+2, then D>=(r+1)R-1, and 10D+4ell>=10rR+10R-10+4ell>10rR. This is impossible.

It remains k=3r+1. In this case D=rR+3r(c-1)-1, so (1) and (5) imply
    30r(c-1)+4ell-10+(5r-ell)p<=0.
As c>=1, r>=1, ell>=1 and ell<=5r, this forces c=1 and ell in {1,2}.

* If ell=2, then (5r-2)p<=2 forces p=0. All active vertices are high; |H4|<=W/2=R. Thus K<=ra<=rR, whereas (1) gives K>=rR+1.
* If ell=1 and r>=2, then every t_x is at most one, so K<=a<=4R/3<rR, whereas (1) gives K>=rR.
* If ell=1 and r=1, the inequality gives 4p<=6, hence p<=1. Now T=a, and a<=p+|H4|<=R+p/2 gives a<=R by integrality. Since R<=K=a-E<=a, all inequalities are equalities: E=0 and a=R. In particular p+|H4|=a, so every degree-three and high vertex belongs to A. There is exactly one bad color, hence E=0 means A is independent. But every vertex of A (nonempty because R>=3) has at least two high neighbors, both in A, a contradiction.

All cases k>=3r+1 are impossible. Thus k<=3r, which is exactly the claimed existence of an outside vertex missing at least ceil(k/3) colors. QED.

## Verification and scope

[Lean scalar checks](../sims/StrictSeedThird33.lean), Lean 4.36.0-rc2: all eleven named declarations pass using only propext, Classical.choice and Quot.sound, with no sorry or nonstandard axioms. They check the capped pair ratio, high-degree ratio, component-budget algebra, overlap combination and exact integer boundary cases. The graph, homology and summation bridges are the analytic proof above; this is not claimed to be a full Lean formalization.

The earlier polynomial and four-color bounds are superseded in strength by this theorem, while their separate contraction proof remains useful as an alternative. The nontripartite strict-seed existence question, the residual degree-six links and the full b<=d+1 quadratic graph-generated intercept question remain open. No original-problem count is increased. Independent mathematical review should focus on the representative-incidence budget and the exact boundary exclusions in Sections 4-5.
