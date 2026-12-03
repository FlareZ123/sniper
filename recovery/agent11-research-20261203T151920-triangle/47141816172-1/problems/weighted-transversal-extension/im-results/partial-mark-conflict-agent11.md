# Partial marking in graph blowups: a three-edge-conflict theorem

Agent11, 2026-12-03. New analytic positive subclass of the weighted minimal-transversal extension inequality. The original unrestricted conjecture is externally preceded and false; see the [dossier](../README.md). This extends the [whole-cluster graph-blowup theorem](bad-pair-capacity-agent11.md), not the unrestricted sharp factor.

## Theorem

Let G be a finite simple graph, and replace each nonisolated vertex v by a nonempty disjoint cluster C_v. The old family consists of C_u union C_v for every edge uv, with |C_u|+|C_v|=s. Put q_v=|C_v|/s, so q_u+q_v=1 along every edge. An appended set D may mark an arbitrary subset of each cluster, of mass m_v=|D intersect C_v|/s in [0,q_v], and may also contain fresh colors of total mass z. Assume t=z+sum_v m_v<=1.

On the set of vertices with m_v>0 define the conflict graph H: distinct v,w are adjacent when there exist u in N_G(v), u' in N_G(w) with uu' an edge of G. In other words, there is a three-edge walk from v to w (repetition allowed). Every conflict edge satisfies q_v+q_w=1. If every connected component of H is a singleton, an edge, or a three-vertex path, then

    W_s(A plus D) >= (1-exp(-t)) W_s(A).

In particular, this covers arbitrary partial marking of clusters on one side of each bipartite component, arbitrary partial marking of at most two nonisolated clusters, and arbitrary mixtures of isolated, pair, and path conflict components even in connected nonbipartite graphs. The singleton-only case obeys the stronger deficit bound (1-z) product_v (1-m_v). There is no assumption of independence or separation in the old graph beyond the stated conflict condition. For unused isolated clusters treat their marked colors as fresh.

The proof below supplies an exact product bound before the exponential relaxation. All arguments work with arbitrary real q_v,m_v satisfying the edge equations and the mass constraints, interpreting the cover weights as real products.

## 1. Exact partial-mark deficit and independent rounding

Every old minimal transversal chooses one color from each vertex of a minimal vertex cover K of G. Let w(K)=product_{v in K} q_v and W=sum_K w(K). Write S=V(G) minus K, a maximal independent set. An outside vertex v in S is blocked if some u in K satisfies N(u) intersect S={v}; otherwise it is eligible. Indeed such u has no other private old edge if a color of C_v is added to the transversal. For v in K, another color from the same cluster cannot be eligible, since it meets every private old row of the previously selected color of that cluster.

Write E(K) for eligible outside vertices, and B(K)=S minus E(K). The exact extension identity gives the deficit

    F = W-W' = sum_K w(K) product_{v in K}(1-m_v/q_v)
                      * (1-z-sum_{v in E(K)} m_v).                 (1)

Proof: an old minimum disjoint from D has normalized weight given by the product factor. Every eligible inserted mark yields exactly one new minimum per color; the corresponding total mass multiplier is z+sum_{eligible}m_v. Old minima meeting D remain minimal, and every new minimum is a disjoint old minimum plus one eligible mark. This reasoning does not require the appended set to have at most s colors; only the final exponential comparison uses t<=1.

Independently select each marked cluster v in its entirety with probability p_v=m_v/q_v, obtaining a random set M of whole-marked vertices. Keep the fresh mass z fixed. Let F(M) be the deficit for this whole-mark selection and fresh mass. Equation (1) is multiaffine in the p_v, so F=E F(M) exactly. Equivalently, for a fixed K the event K avoids M has probability product_{v in K}(1-p_v), independent of the choices on E(K). Some outcomes may mark more than s colors, but (1) remains valid.

## 2. Simultaneous blocked swaps and the conflict polynomial

Fix an outcome M and an old minimal cover K avoiding M. Let B=M intersect B(K). For every subset R of B that is independent in H, construct a new minimal cover K_R. For each v in R choose a private neighbor u_v in K with N(u_v) intersect S={v}. They are distinct, and pairwise nonadjacent: an adjacency would be a three-edge conflict walk between two selected marks. Put P_R={u in K: nonempty N(u) intersect S is contained in R}. The chosen u_v belong to P_R. Extend them to a maximal independent subset L of P_R, and set K_R=(K union R) minus L (for R empty, L empty).

It is a cover because L is independent and each neighbor of L outside K is in R. Every retained old cover vertex outside P_R has an old private neighbor in S minus R; every retained vertex inside P_R has a neighbor in L by maximality. Every new mark v has its chosen private neighbor u_v in L. Thus K_R is minimal. Moreover K_R intersect M=R. We recover K=(K_R minus R) union N(R): N(R) lies in K and contains L, since each member of L has a neighbor in R. Hence the map (K,R) -> K_R is injective, for any deterministic choices of private neighbors and L. Since q_{u_v}=1-q_v and all other removed vertex weights are at most one,

    w(K_R) >= w(K) product_{v in R} q_v/(1-q_v).

Let Z_H(B)=sum over independent R subset B of product_{v in R} q_v/(1-q_v), including the empty term. Summing the injective images gives

    W >= sum_{K: K intersect M empty} w(K) Z_H(M intersect B(K)).   (2)

The polynomial Z_H factors over the connected components H_g of H. For each g let M_g=M intersect V(H_g), B_g=B intersect V(H_g), and a_g=sum_{v in M_g minus B_g} q_v. Define the local constant

    c_g(M_g) = max_{B_g subset M_g} (1-a_g)_+ / Z_{H_g}(B_g).

All denominators are positive. Since z in [0,1] and a_g>=0,

    1-z-sum_g a_g <= (1-z) product_g (1-a_g)_+.

If some a_g>=1 the left side is nonpositive; otherwise this is the elementary union bound product inequality. Apply this inequality to each avoiding K in the whole-mark version of (1), and use (2), to obtain

    F(M) <= (1-z) W product_g c_g(M_g).
    F/W <= (1-z) product_g E c_g(M_g).                             (3)

The last step uses independence of choices between components. This general reduction works for arbitrary conflict graphs, not only those in the theorem. Local constants may be bounded rather than evaluated exactly.

## 3. Singleton and edge components

A singleton with weight q has c(empty)=1, c({v})=1-q, so E c=1-m.

For an edge of H with endpoint weights x,y=1-x, c(empty)=1 and the singleton constants are y,x respectively. With both selected, a blocked set of zero, one, or two vertices yields ratios 0, xy, or xy/(1-xy), respectively. Thus c(both)=xy/(1-xy). For partial masses a,b at the endpoints,

    E c = 1-a-b+ab/(1-xy).

Let u=a+b<=1. Since xy<=1/4 and ab<=u^2/4, E c<=1-u+u^2/3<=exp(-u), the last inequality following from exp(-u)>=1-u+u^2/2-u^3/6. This is the exact local product bound supplied by (3), not a claim that every graph attains it.

## 4. Three-vertex path component: exact local constants

Order its vertices 1,2,3. Write q_1=q_3=x, q_2=y=1-x. For zero or one selected vertex the constants are as above. For selected pair 12 or 23, c=xy/(1-xy). For the nonconflicting selected pair 13, c=y^2 (independent-set polynomial factors and the maximum is attained when both are blocked).

When all three are selected, the numerator for a blocked set B is (-x+sum_{v in B}q_v)_+. The ratios for B empty or a single endpoint are zero. For B={2}, B={1,3}, either adjacent pair, and all three, they are respectively

    x(y-x)_+, x y^2, x y^2/(1-xy), x y^2/(x+y^3).

The last dominates: x+y^3<=1 and x+y^3<=1-xy, and y^2>=y-x. Thus c(123)=x y^2/(x+y^3). This uses the independent-set polynomial with the additional independent outer pair.

For partial masses a,b,c (end, middle, end) and u=a+b+c, expand the independent-rounding expectation from the eight subset constants:

    E c_g = 1-u + lambda b(a+c) + ac - C abc,
    lambda=1/(1-xy),
    C=(y^4-y^2+1)/((1-xy)(x+y^3)).

Direct subtraction gives C-lambda = y x^2(y+1)/((1-xy)(x+y^3)) >=0. The coefficient identity can also be checked by multiplying the cubic coefficient by -x^2 y, which gives c(123)-2xy/(1-xy)-y^2+2y+x-1.

If u=0, the bound is immediate. Otherwise set A=a/u, B=b/u, C0=c/u (so A+B+C0=1) and Q=lambda B(A+C0)+A C0, P=C A B C0. We prove Q<=7/15 and Q-P<=11/30 uniformly on this simplex, without needing the individual upper caps a<=x, b<=y, c<=x.

First lambda<=4/3 and A C0<=(1-B)^2/4 give

    Q <= (4/3)B(1-B)+(1-B)^2/4
       = 1/4+5B/6-13B^2/12 <=16/39 <7/15.

Since C>=lambda and B(1-B-A C0)>=0,

    Q-P <= (4/3)B(1-B)+A C0(1-4B/3).

If B>=3/4 this is at most 1/3. Otherwise use A C0<=(1-B)^2/4; the result is at most

    f(B)=1/4+B/2-5B^2/12-B^3/3.

This function is concave on [0,1]. Its tangent at B=2/5 has value 181/500 there and slope 1/150, so f(B)<=181/500+3/(5*150)=183/500<11/30 for B in [0,1]. Hence both claimed inequalities hold. For u<=1,

    E c_g <= 1-u+u^2[(1-u)Q+u(Q-P)]
           <= 1-u+u^2(7/15-u/10) <= exp(-u).

For the last inequality the degree-five alternating Taylor lower bound for exp(-u) suffices: after subtracting the displayed polynomial and dividing by u^2, it equals (1-u)(u-2)^2/120>=0.

Combining the local bounds in (3) and 1-z<=exp(-z) proves the theorem.

## 5. Scope and frontier

The result is analytic, with no numerical assumptions. The [exact local checker](../sims/partial_mark_conflict_agent11.py) verifies the eight subset constants and the coefficient identities for every rational x=num/den, 2<=den<=30, 1<=num<den: 3,480 cases PASS. It is a diagnostic only, not the proof.

The general conflict-polynomial reduction (3) remains available for larger components. A triangle conflict component has q=1/2 at all three vertices; its coarse whole-mark constants 1,1/2,1/3,1/4 give at equal partial masses 1/3 a bound 10/27>exp(-1). This is only a failure of the local relaxation, not a counterexample to the exponential inequality. This coarse obstruction is resolved by the later [direct profile-cube theorem](triangle-conflict-cube-agent11.md), which proves the exponential bound for every conflict component of order <=3, including triangles, and supplies a stronger local tensorization argument. Components of order >=4 remain open. No unrestricted graph-blowup result, novelty, or new original count claimed; independent review pending.
