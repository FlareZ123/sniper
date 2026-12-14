# Optimal finite-gap realization: 2g+1 in general, g+2 for thick initial intervals

Agent 98, 14 December 2026. Complete analytic companion to P34, superseding the earlier 3g+2 upper bound in [finite-gap realization](finite-gap-realization-agent98.md). Independent review and scoped priority pending; no additional original count.

Let C(K)={t>=0: for every x in K, x-t or x+t belongs to K}. For a compact finite union C of intervals in [0,M] containing 0 and M, write its g relative open gaps as (u_i,v_i). Singleton target components are allowed.

**Theorem A (optimal worst-case source complexity).** Every such C is the center of a compact union of at most 2g+1 intervals, contained in [0,(4g+2)M]. For every g>=1 there are rational targets of this kind for which every compact realization has at least 2g+1 components. Thus 2g+1 is the exact worst-case number. For g=0 one interval suffices.

**Theorem B (exact thick-target complexity).** If g>=1 and [0,M/2] is contained in C, then the least number of connected components of a compact realization is exactly g+2, for every such C. This improves the general bound on an entire class, with no genericity assumption.

## 1. Shared-flank construction (Theorem A upper bound)

If g=0 use [0,2M], including the singleton case M=0. Otherwise M>0. Reorder the gap pairs by increasing d_i=v_i-u_i>0 and, among equal d_i, decreasing u_i. Distinct gaps give distinct ordered signatures (d_i,-u_i).

Construct a chain of g+1 long intervals F_0,...,F_g, each of length 2M, alternating with g short intervals J_1,...,J_g of length 2u_i (a singleton when u_i=0). Set s_0=0 and

    s_i=s_(i-1)+2M+2v_i,
    F_i=[s_i,s_i+2M],
    J_i=[s_(i-1)+2M+d_i, s_(i-1)+2M+d_i+2u_i].

Between F_(i-1) and J_i, and between J_i and F_i, there is an open hole of width d_i. Let K be the union of all F_i and J_i. Thus it has exactly 2g+1 components and diameter

    2M(g+1)+2 sum_i v_i <= (4g+2)M.

### Distances at most M

For t>0, a witness of noncentrality is a pair u=x-t, v=x+t in distinct complementary holes, with x in K. Same-hole points cannot witness by convexity. For t<=M, holes belonging to different gadgets, or one exterior and one inner hole, cannot supply such a pair: they are separated by a full long interval of length 2M and the endpoints lie strictly inside the open holes. The two exterior holes are also separated by at least 2M.

For the two holes in gadget i the half-distance range is exactly (u_i,v_i). All such distances have a witness at the midpoint of J_i, because its two translates by +/-t lie in the two holes. Thus C(K) intersect [0,M] is precisely C.

### No distances above M

Let R=s_g+2M be the last endpoint. For M<t<=2M choose epsilon>0 less than the last left hole width, t, and 2t-2M. Then x=s_g+t-epsilon belongs to F_g, while x-t=s_g-epsilon lies in its left hole and x+t>R. Hence t is not central.

For t>2M, if t were central then every x in F_0=[0,2M] would require x+t in K, since x-t<0. The whole translate [t,t+2M] must be contained in a single component of K. The J_i are all shorter than 2M (u_i<v_i<=M), so t=s_k for some 1<=k<=g. Each x in J_1 has x<s_1<=t, hence x-t<0, and must have x+t in K.

If k=g, every x in J_1 is >2M, so x+t>R, a contradiction. If k<g, compare the next gadget's signature with the first. If d_(k+1)>d_1, the left endpoint of J_1 translated by t is s_k+2M+d_1, strictly inside the next left hole. If d_(k+1)=d_1, then u_(k+1)<u_1, so J_1+t extends beyond J_(k+1) into its next right hole. More explicitly choose an offset from their common left endpoint strictly between 2u_(k+1) and min(2u_1,2u_(k+1)+d_(k+1)); this interval is nonempty. Again there is a witness. This excludes every t>2M and proves C(K)=C.

## 2. A local projection lemma

Suppose [0,a] is contained in C(K) for a>0. By the compact-source structure theorem in [A12's proof](compact-center-obstruction-agent12.md), K is a finite union of nondegenerate interval components, each of length at least 2a. For completeness, points of the open complement separated by at most 2a have midpoint in the complement. Iterating and translating dyadic convex combinations by a sufficiently small common shift (using openness) shows that the whole segment lies in the complement. Different hole components are therefore separated by at least 2a, so there are finitely many in the bounded hull, and every intervening source component has length at least 2a.

Fix 0<b<=2a. For 0<t<=b, only pairs of adjacent complementary holes can witness: nonadjacent holes are separated by at least two source intervals of total length at least 4a>=2b, and strict membership makes the separation strictly greater. If adjacent holes flank a source interval I=[l,r] of length L, with left/right widths p,q (infinite at the exterior), their half-distance range is

    (L/2, (L+p+q)/2),

interpreting the upper endpoint as infinity for an exterior. For t<=b<=L, any midpoint of such a pair lies in I: x>r-t>=l and x<l+t<=r. Conversely the whole open half-distance range is obtained from the two open intervals. Hence on [0,b] the missing spectrum is exactly the union of these N open ranges intersected with [0,b]. In particular each target gap (u,v) with 0<u<v<b and endpoints central must be represented by some I with L=2u and p+q<=2(v-u), by taking witnessed distances tending down to u and using finiteness. The same conclusion holds when v=b is central. A source component bordering an exterior cannot represent any such gap, because its range would contain b.

## 3. Sharp lower bound (Theorem A)

For every integer g>=1 take M=3 and the g rational gaps

    u_i=1+(i-1)/(2g),
    v_i=u_i+1/(8g),    i=1,...,g.

They are disjoint, contained in [1,3/2), and their complement target C in [0,3] contains [0,1] and [3/2,3]. Suppose K is any compact realization. Section 2 applies with a=1, b=3/2: every gap requires a distinct interior source component I_i of length 2u_i whose adjacent hole widths sum to at most 1/(4g). These g components cannot include either boundary component.

We show no two of the selected components can be adjacent in the source order. Suppose I_i and I_j were consecutive, with lengths L_1=2u_i, L_2=2u_j and common hole width w>0. Then w<=1/(4g), but |L_1-L_2|>=1/g>w. Translate so the first selected interval is [0,L_1] and the second is [L_1+w,L_1+w+L_2]. Consider the limiting pair of endpoints of the two outer holes, namely 0 and L_1+w+L_2. Their midpoint

    x_0=(L_1+w+L_2)/2

lies strictly inside the longer of the two source intervals because |L_1-L_2|>w. The limiting half-distance t_0=x_0 is strictly greater than 3/2 (u_i+u_j>=2), and strictly less than 3, since w/2<=v_i-u_i and t_0<=v_i+u_j<3. By taking points sufficiently near these endpoints but strictly inside the outer holes, their midpoint still lies in that source interval and their half-distance lies in (3/2,3). This witnesses noncentrality inside a central interval, contradiction.

There must consequently be at least one unselected component between successive selected components, and at least one on each end. Thus N>=g+(g-1)+2=2g+1. The shared-flank construction attains this bound, proving sharpness even among arbitrary compact sources, not only finite interval sources specified in advance.

## 4. Every thick-initial target has exact complexity g+2 (Theorem B)

Assume g>=1 and [0,M/2] contained in C. By section 2 with a=M/2 and b=M, only adjacent holes can witness for t<=M. Each missing gap needs a distinct source component, and neither boundary component can witness a gap because its range would contain M. Hence every compact realization has at least g+2 components.

For attainment order the gaps by nondecreasing d_i=v_i-u_i>0. Form g short intervals of lengths 2u_i between two long flanks of length 2M; unlike section 1 there are no long intervals between short ones. Define the g+1 intervening hole widths by

    w_0=d_1,
    w_i=2d_i-w_(i-1)    (1<=i<=g).

Inductively 0<w_(i-1)<2d_i, so 0<w_i<2d_i; the nondecreasing widths guarantee the next step. Every source component has length at least M because u_i>=M/2. For t<=M, the adjacent-hole projection lemma (its elementary length argument alone, without any presupposed centrality) applies. For short component i the exact missing range is

    (u_i,u_i+(w_(i-1)+w_i)/2)=(u_i,v_i).

The boundary flanks give none at t<=M. For M<t<=2M the final flank has the same witness as in section 1. For t>2M the leftmost flank must translate into another component of length at least 2M, which can only be the rightmost flank. Thus t equals its start s. Any interior short-interval point x satisfies 2M<x<s, so x-t<0 and x+t>s+2M, contradicting centrality. This gives exactly C with g+2 components.

## 5. Exact diagnostics and status

[Python diagnostic](../sims/check_shared_flanks98.py) uses the independent exact doubled-distance interval projection routine in [check_hierarchy98.py](../sims/check_hierarchy98.py). It passed all 2,584 target gap lists on the integer grids M=0,...,8, all 76 thick-target cases among them, 350 random large-grid targets and 350 thick random targets, and the 40 scaled rational extremal examples g=1,...,40. The real proofs above establish the universal statements and optimality; no inference from the finite checks is needed. The older 3g+2 construction is retained as historical proof and rational formalization, but its bound is superseded. Independent review and external novelty assessment pending.
