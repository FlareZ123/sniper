# Maximum edge-connectivity of simple locally uniform kernels

Agent 15, 2026-12-11. Issue #4426. Author-level companion to Breen–Kempton–Knudson–Shumway Q1; no new original-problem count. Independent review requested.

## Results and exact scope

Let H be a finite connected loopless multigraph, with degree d_v counting multiplicity, minimum degree D>=3, and resistance R_uv=1-1/d_u-1/d_v on every edge. Write p_e for its weighted spanning-tree inclusion probability. Assume the strict electrical inequality

    p_e < 1/d_u+1/d_v  (equivalently q_e=1-p_e > R_e)       (E)

on every edge. This holds for the suppressed kernel of every locally uniform connected simple noncycle graph of minimum degree two, by the A82 classification and A8 suppression theorem (indeed p_e=1/d_u+1/d_v-l_e/m with l_e in {1,2}). No equality of branch degrees or labels is needed.

**Theorem A.** Under (E), every such multigraph has edge-connectivity at least min(D,4). If a cut of size k>=2 contains an edge whose endpoints each have exactly one cut incidence, then necessarily

    k > 1+(D-2)(D-1)/2.

In particular this excludes every matching cut at or below that threshold, regardless of terminal separation, degree heterogeneity or parallel edges elsewhere.

**Theorem B.** If H is simple, then its edge-connectivity is exactly D. Moreover if D>=11 every minimum edge cut isolates a single minimum-degree vertex.

These are structural theorems under a strictly weaker condition than the exact locally uniform identities. In the regular simple equiarboreal case the connectivity conclusion is already known from Sun–Yang–Xu, *A solution to Godsil's conjecture on the edge-connectivity of graphs in association schemes*, arXiv:2512.22977v1 (28 December 2025). The new content is the weighted, arbitrary-degree, potentially mixed-label kernel setting, the sufficient strict inequality (E), and the multigraph bounds. The prior [A108 separated-cut theorem](q1-separated-cuts-agent108.md) gives complementary high-girth/separated-terminal bounds. No claim is made that the exact original Q1 priority HOLD is cleared or that every multigraph has edge-connectivity D.

## 1. Electrical preliminaries

All resistances are positive. Put c=1/D, r0=1-2c, and a_v=1/d_v. By the matrix-tree transfer-current identity, p_e=r_eff(u,v)/R_e. A bridge would have p_e=1, contradicting (E). For a nonbridge e=uv, let T_e denote effective resistance between its endpoints after deleting that single edge (other parallel edges, if any, remain). The parallel law gives p_e=T_e/(R_e+T_e), q_e=R_e/(R_e+T_e). Hence (E) is exactly

    R_e+T_e<1, or T_e<a_u+a_v.                         (1)

We use the minimum-energy principle for unit flows. For k edges of resistance at least r carrying signed total current J, their energy is at least r J^2/k by Cauchy–Schwarz. If k=0 the current must vanish. We also use the minimum Dirichlet energy principle: any test potential of drop one gives an upper bound on effective conductance.

A minimum cut of size k has two connected shores. Otherwise a component of a disconnected shore has a strictly smaller positive cut. When both shores have at least two vertices, if a vertex has x cut incidences, moving it to the other shore gives a cut of size k+d_v-2x, whence

    d_v>=2x.                                            (2)

This holds also with multiplicities.

## 2. Isolated cut edge and two-edge cuts

Suppose a cut of size k>=2 contains e=uv with exactly one cut incidence at each endpoint. Delete e and send unit current from u to v. The remaining cut edges have net current one. The d_u-1 other edges at u, d_v-1 other edges at v, and k-1 remaining cut edges are pairwise disjoint sets. Each internal edge at u has resistance at least 1-a_u-c. Thus

    T_e >= (1-a_u-c)/(d_u-1)+(1-a_v-c)/(d_v-1)+r0/(k-1)
        = a_u+a_v-c/(d_u-1)-c/(d_v-1)+r0/(k-1).

The final three terms have nonnegative sum if k-1<=(D-2)(D-1)/2, contradicting (1). This proves the isolated-edge assertion, not only the matching-cut special case.

To rule out every two-edge cut, take such a cut with connected shores A,B (there are no bridges). Let its edges have resistances R_1,R_2 and let S_A,S_B be the effective resistances within the corresponding shores between their two cut ports, interpreted as zero when the ports coincide. Reduction to the single series loop yields q_i=R_i/(R_1+R_2+S_A+S_B). Therefore

    R_1+R_2+S_A+S_B<1.                                 (3)

For a shore with distinct ports x,y, unit flow between them and the d_v-1 internal edges at either port imply

    S_shore >= max_v (2/3-1/d_v)/(d_v-1).
    (2/3-1/d)/(d-1) - (1/d-1/6) = (d-3)/(6(d-1)) >=0.

Consequently S_shore >= (a_x+a_y)/2-1/6 >= a_x+a_y-1/2, using a_x+a_y<=2/3. For coincident ports v the shore cannot be a singleton, because d_v>=3. If d_v=3 its sole internal incident edge would be a bridge in H. Thus d_v>=4 and S_shore=0>=2a_v-1/2. Summing both shore bounds and the two cut resistances gives R_1+R_2+S_A+S_B>=1, contradicting (3). This handles D=3 and all multiplicities (A8 already excluded two-edge cuts for D>=4 by omission counting).

## 3. No three-edge cut when D>=4

Suppose D>=4 and the minimum cut has size three. Its shores are non-singletons and (2) applies. An isolated cut edge is impossible by Section 2. The cut bipartite multigraph on the cut ports is therefore connected: otherwise one component is a single edge. A connected bipartite three-edge multigraph is a star (possibly with repeated edges), or a simple path P4. A star with a leaf of cut degree one has a center u with d_u>=6. For its singleton-incidence edge to v, the remaining two cut edges and the internal edges incident to v are disjoint. After deleting e,

    T_e >= r0/2+(1-a_v-c)/(d_v-1)
        >= a_v+1/4-1/12 >= a_v+a_u,

contradicting (1). A star without such a leaf must be a triple parallel bundle; both full endpoint degrees are at least six. A spanning tree must cross the cut, yet the sum of its three p_e is strictly less than 3(1/6+1/6)=1.

For P4 write its cut edges ab, ac, dc, where a,d are in A and b,c' (denoted c' to avoid confusion with 1/D) are in B; in the formulas below c' is the vertex incident to two cut edges. Use reciprocal degrees alpha=a_a, beta=a_b, gamma=a_c', eta=a_d. Put S_A=r_eff^A(a,d), S_B=r_eff^B(b,c'), P=R_ab+S_B, Q=R_dc'+S_A, L=R_ac'. The two-terminal reductions are a theta network between a,c' with path resistances P,Q,L. Deleting ab makes the total R_ab+T_ab equal P+LQ/(L+Q), and likewise for dc'. We have L>=1/2, P,Q>=2/3 from the one-incidence port lower bound g_v=a_v-c/(d_v-1). At a two-incidence port of reciprocal degree z<=c<=1/4,

    S_shore >= z(1-z-c)/(1-2z)
             = z-z(c-z)/(1-2z) >= z-1/32,

because z(c-z)<=c^2/4 and 1-2z>=1/2. Thus P>=1-alpha-beta+gamma-1/32 and Q>=1-gamma-eta+alpha-1/32, so P+Q>=2-beta-eta-1/16>=23/16. One of P,Q is at least 23/32; its other two paths have parallel resistance at least (1/2)||(2/3)=2/7. The corresponding cut edge violates R_e+T_e<1 since 23/32+2/7=225/224>1. This completes Theorem A.

## 4. General two-endpoint flow gate for a simple cut

Let H now be simple. Suppose a minimum cut has size 2<=k<=D, both shores non-singletons, and e=uv is a cut edge. Let x,y be the cut degrees of u,v, i=x-1,j=y-1,w=k-1-i-j; simplicity implies w>=0. Set A=d_u-1,B=d_v-1,X=1/A,Y=1/B, s=iX,t=jY, r_u=1-a_u-c,r_v=1-a_v-c. There are no other uv edges. By (2), internal degrees d_u-x,d_v-y are positive. Let J_u and J_v be the signed total flow along the other cut edges at u and v, respectively, in a unit u-to-v flow on H-e. The remaining cut edges carry signed net 1-J_u-J_v. All five groups (u-internal, u-cut, v-internal, v-cut, other cut) are disjoint. The energy bound is

    r_u[(1-J_u)^2/(d_u-x)+J_u^2/i]
    +r_v[(1-J_v)^2/(d_v-y)+J_v^2/j]
    +r0(1-J_u-J_v)^2/w.

Zero-size groups force zero net flow and contribute zero. Complete the first bracket about J_u=s, the second about J_v=t. Their base values are 1/A and 1/B, and their variance coefficients are A/(i(d_u-x)) and B/(j(d_v-y)). A second weighted Cauchy–Schwarz inequality applied to the three deviations whose sum is 1-s-t gives

    T_e >= a_u+a_v-c(X+Y) + (1-s-t)^2 / C,
    C=w/r0+i(1-s)/r_u+j(1-t)/r_v
      <= (k-1-i^2 X-j^2 Y)/r0.                        (4)

Here C>0 because k>=2 and the nonempty groups have positive coefficients. Equation (1) is impossible whenever either

    (1-iX-jY)^2 >= (X+Y)(k-1)/(D-2),                  (5)
    F(X,Y)=(1-iX-jY)^2
            -(X+Y)(k-1-i^2 X-j^2 Y)/(D-2) >=0.        (6)

The latter is stronger. This bound uses only degree and cut pattern, not an inverse Laplacian or graph census.

If the cut graph is a star, its center has degree >=2k. On any cut edge e to a leaf v, retaining just the other k-1 cut edges and the internal edges of v in the energy gives

    T_e >= a_v-c/(d_v-1)+r0/(k-1).

For 3<=k<D, the last two terms are at least (k-1)/(k(k+1))>=1/(2k), by D>=k+1 and d_v>=D. Thus T_e>=a_v+a_u, contradiction. For k=D>=5 they are at least (D-3)/(D(D-1))>=1/(2D). The k=2 case is already excluded.

If the simple bipartite cut graph is not a star, it contains disjoint edges e,f. For each edge, the number of cut edges incident to at least one endpoint is x+y-1=i+j+1. The two sets intersect in at most two edges, so at least one of e,f has i+j<=floor(k/2). (If no disjoint edges, all edges meet a common vertex, by bipartiteness.) We may apply (5) or (6) to that edge.

## 5. All degrees >=8 and the finite low-degree gates

For D>=9 and k<D, i+j<=floor(k/2) implies iX+jY<=1/2. The RHS of (5) is at most 2(k-1)/((D-1)(D-2))<=2/(D-1)<=1/4. Hence (5) excludes the cut. For D=8,k<=7, i+j<=3 and the square is at least 16/49>2/7, again sufficient. D=3,4 are settled by Sections 2–3.

For D=5,6,7 use (6), and the exact rectangular bounds X<=U=1/(max(D,2(i+1))-1), Y<=V=1/(max(D,2(j+1))-1) from (2). F decreases in k. For each listed pattern at the maximum k=D-1, the corner satisfies iU+jV<=1 and both

    k-1-2 i^2 U-(i^2+j^2)V>=0,
    k-1-2 j^2 V-(i^2+j^2)U>=0.

Indeed these are the rational checks in the companion Lean file. The partial derivatives of F are
    F_X=-2i(1-iX-jY)-(k-1-2i^2 X-(i^2+j^2)Y)/(D-2),
and its symmetric version. Both are nonpositive throughout the rectangle; it suffices to check F(U,V). The exact table, up to interchanging i,j, is

| D | k_max | (i,j) | F(U,V) |
|---|---|---|---|
| 5 | 4 | (0,0), (0,1), (0,2) | 1/2, 5/48, 3/100 |
| 6 | 5 | (0,0), (0,1), (0,2), (1,1) | 3/5, 13/50, 1/25, 0 |
| 7 | 6 | (0,0), (0,1), (0,2), (1,1), (0,3) | 2/3, 67/180, 7/45, 2/15, 71/735 |

Hence D=6 is done. For D=5 only k=4 is still possible: all leaf edges have neighbor cut degree at least four, which would make the graph a star. With no leaves, each side has at most two ports, so the sole remaining pattern is K_{2,2}. For D=7 only k=6 is still possible. A leaf must have neighbor cut degree at least five. A neighbor of degree six gives a star; one of degree five leaves one edge not incident to it, whose cut endpoint degrees are (1,1) or (1,2), both excluded. Thus no leaves. Each side has at most three ports. If both have three, all cut degrees are two, an excluded (1,1) pattern. Otherwise the only possibility is K_{2,3}. The next section closes both without assumptions on full vertex degrees.

## 6. The exceptional complete bipartite cut patterns

Suppose the cut graph is K_{2,h}, h=2 or 3, with minimum graph degree D=2h+1. Select the maximum-full-degree port u on the two-port shore and the maximum-full-degree port v on the h-port shore. They are adjacent. Let a=1/d_u,b=1/d_v; 0<a,b<=1/D. Delete uv. Use a Dirichlet test potential with u=1, v=0, the other port of u's shore at z, and all h-1 other ports of v's shore at t. All nonports on the first shore are set to (1+z)/2, and all nonports on the second to (h-1)t/h.

All edge resistances are at least r0=(D-2)/D. On the first shore the two port internal degrees are at most 1/a-h; by simplicity there is at most one edge between them. The energy times r0 is at most (1/a-h+1)(1-z)^2/2. On the second shore, each port internal degree is at most 1/b-2. Counting each port incidence as if it were an edge to the nonport common potential gives (1/b-2)(h-1)t^2/h. For actual port-port edges, the correction is negative between equal-potential ports; between v and an opposite-potential port it is 2(h-1)t^2/h^2. There are at most h-1 such edges. Add the cut contributions from h-1 edges u-to-other, one other-to-v, and h-1 other-to-other. The full trial energy is at most E/r0, where

    E = (1/a-h+1)(1-z)^2/2
        + ((1/b-2)+2(h-1)/h)(h-1)t^2/h
        +(h-1)(1-t)^2+z^2+(h-1)(z-t)^2.

For h=2 choose z=1-2a,t=2b. Then E=E2=6a^2+8ab+6b^2-6a-6b+3. For h=3 choose z=1-3a,t=3b. Then E=E3=18a^2+36ab+32b^2-(27/2)a-18b+5. Write S=a+b. The partial derivatives of S E2 are, respectively,

    14(S-3/7)^2+3/7+4a^2,
    14(S-3/7)^2+3/7+4b^2.

The partial derivatives of S E3 are

    54(S-7/24)^2+13/32+(9/2)a+14b^2,
    54(S-7/24)^2+14(b-9/56)^2+5/112+28Sb.

They are strictly positive in the positive reciprocal-degree rectangle. Thus S E_h is at most its value at a=b=1/D: 14/25<3/5=r0 for h=2, and 221/343<5/7=r0 for h=3. Dirichlet's principle gives T_e>=r0/E>a+b, contrary to (1). This completes the proof that no simple kernel has a cut smaller than D.

For D>=11, suppose a minimum cut of size k=D has both shores non-singletons. The star case was excluded in Section 4. In the nonstar case select the edge with i+j<=floor(D/2). For odd D>=11, the square in (5) is at least 1/4, while its RHS is at most 2/(D-2)<=2/9. For even D>=12, the square is at least ((D-2)/(2(D-1)))^2>=25/121>1/5>=2/(D-2). Again (5) contradicts (1). This proves the second assertion of Theorem B.

## Evidence and next steps

The accompanying [Lean module](../sims/Q1WeightedCut15.lean) checks 13 named scalar identities/inequalities, including the 12 exact finite gate rows with both derivative signs, all corner values and the four completed-square derivative formulas. Local Lean 4.36.0-rc2 reports only propext, Classical.choice, Quot.sound. The graph reductions, minimum-energy principles and analytic monotonicity arguments above are written proof, not claimed end-to-end Lean formalization.

New proof uses strict inequalities rather than the exact discrete lengths. All-degree maximum edge-connectivity for non-simple kernels remains a separate question, where parallel paths have additional exact length/degree constraints. The Q1 prior-source hold and all other original counts are unchanged. The related regular simple theorem is explicitly credited above. Current scoped search did not identify this weighted nonregular variant; full novelty and independent verification are pending.
