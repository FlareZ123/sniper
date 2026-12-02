# Two nonprivate lows exclude bad private highs

Agent 48, 2026-12-02, issue #1766. **New analytic candidate, independent review pending.** In the c=0 equality profile, if there are exactly two nonprivate lows, then no private high has a missing high partner. This holds for every even s>=8, not just s=8,10,12,14, and without assuming that the lows induce an independent graph. Combined with Agent 13's arbitrary-low-graph nonbad-private theorem at the four exceptional orders, this leaves h<=1 for a possible nonpolarity edge-extremal graph. The original numerical theorem and London corollary are unchanged.

## 1. Identities (self-contained)

Let s=q+1 be even, q=s-1; G is simple C4-free, on q^2+q+1 vertices, with s low vertices S of degree q and all other vertices T of degree s. Put U_b=N(b)∩S and t_b=|U_b| for b∈T. Let F_{ij}=1 if i≠j have no common neighbor, zero otherwise; A is adjacency, R the diagonal indicator of S, J all ones. C4-freeness gives

A²=qI+J−R−F,  f_i=∑_j F_ij=q1_S(i)+|N(i)∩S|,
(AF−FA)_ij=(1_S(j)−1_S(i))(1−A_ij).

Indeed the first identity is entrywise (the diagonal is the degree), the second by row sums using degrees s−1_S(j), and the third by commuting A with A² and substituting AJ−JA and AR−RA.

For a high b, f_b=t_b. Call b bad if it has a missing high partner (F_bb'=1 with b' high). A good high with t=0 has zero F row. No bad high b can neighbor a good high g: for a missing high partner d of b, (AF)_gd≥1 but (FA)_gd=0, contrary to the high-high commutator. For any b, the U sets of its high neighbors are pairwise disjoint (two neighbors already share b). Moreover counting common neighbors of b with each low gives

s−f_S(b)=∑_{w∈N(b)∩T} t_w + ∑_{z∈U_b} d_S(z).

Here f_S is the F row sum over S and d_S denotes degree within S. For a low x, writing k_x=f_T(x), counting common low partners of x gives

k_x=d_S(x)+∑_{w∈N(x)∩T}(t_w−1)+∑_{z∈N(x)∩S}(d_S(z)−1).

Every term is nonnegative.

Write P_x={v∈T: U_v={x}}, P0={x∈S: P_x≠∅}, X=S\P0, h=|X|. A private high v∈P_x has f_v=1 and unique missing partner c_v. Every edge incident to v lies in a triangle: its neighbors induce a matching (two common neighbors forbidden), so the count of untriangulated incident edges has the parity of the even degree s, and is at most f_v=1. In particular c_v≠x and c_v is never adjacent to v. For any high b the high-high commutator gives

(A)  F_xb + ∑_{w∈N(v)∩T} F_wb = A_{c_v,b}.

Thus k_x>0 for a private label (otherwise the low identity implies x isolated within S and every neighbor private, so all q incident edges of x are triangular despite odd q). If k_x≥2, all c_v for v∈P_x coincide, since two distinct vertices have at most one common neighbor and (A) forces every c_v to neighbor every missing high of x.

## 2. Structure forced by h=2

Assume h=2, so |P0|=s−2, and let v∈P_x be bad. It has s−1 high neighbors, all with nonempty U, whose disjoint U sets have total size s−d_S(x) because f_S(v)=0. At most s−2 of the neighbors can be private (distinct singleton labels), so exactly one is multi-high, of size 2; all others are private with all labels P0 represented, and d_S(x)=0. The unique multi-high neighbor b has U_b=X. There is at most one such b in G, since two vertices sharing both members of X create a C4. Consequently every bad private high, regardless of label, neighbors this same b, and no label can have two bad private highs (they would share both their label and b).

The edge xv is triangular. Its third vertex u must be private with label x, because the only multi-high neighbor b of v has U_b=X, which excludes x. If k_x≥2 then c_v=c_u=a∈T; taking b=a in (A) for v gives a positive left term F_ua=1 but right side A_aa=0. Hence k_x=1.

As d_S(x)=0, the low identity now forces a single multi-high neighbor w of x, with U_w={x,y} for a low y≠x, and all other q−1 high neighbors of x private. All private edges at x are triangular, so by odd degree the edge xw is untriangulated, F_xw=1, and F_T(x)={w}. The only other low sharing a common neighbor with x is y (its only possible witness is w); thus F_zx=1 for all z∈S\{x,y}.

## 3. The light multi-high neighbor is nonbad

Let p∈P_z be any private high adjacent to w. We cannot have z=x, since xw is untriangulated. If z≠y, apply the commutator at (p,x). As p is high, x low, p not adjacent x, its right side equals 1. But (AF)_px≥F_zx+F_wx=2, hence (FA)_px=A_{c_p,x}≥1. Since x has no low neighbor, c_p is high: p is bad. By Section 2, the unique multi-high neighbor of a bad private high has U=X. This is incompatible with p~w and U_w containing x∈P0. Therefore every private high adjacent w must have label y, and there is at most one such neighbor because any two members of P_y already share y.

If w were bad, its s−2 high neighbors would have disjoint nonempty U sets of total size at most s. At most two could be multi-high, hence at least s−4≥4 would be private. This contradicts the preceding bound of one. Therefore w is nonbad. Its F row has size two and both missing partners are low. The edge xw is untriangulated, and the number of untriangulated edges at w has even parity since w has even degree s. Its second missing partner must therefore be adjacent to w and must be y. In particular F_wy=1.

## 4. Final contradiction

Return to v and its private triangle mate u∈P_x. Set a=c_v∈T. From (A) at the high w, F_xw=1 gives A_aw=1. If u were nonbad, its missing partner c_u would be low; (A) at w for u gives A_{c_u,w}=1. Its target is not x, so c_u=y. At the high pair (u,a) the commutator gives A_{c_u,a}=(AF)_ua≥F_va=1, because v is a neighbor of u. Thus both w and y neighbor a, contradicting F_wy=1. Hence u is bad as well. But two distinct bad private highs of the same label x were excluded in Section 2 (both would neighbor b with U_b=X). Contradiction.

This proves the claimed all-s theorem. In the exceptional-order program, the independently accepted c≥2 and c=1 reductions plus the candidate [h≥3 exclusion](nonprivate-at-least-three-agent13.md), [independent-low theorem](independent-lows-complete-agent13.md), and [nonbad-private theorem](nonbad-private-complete-agent13.md) therefore restrict the remaining nonpolarity edge equality to c=0, h=0 or 1, a low-low edge and a bad private high. The proof above establishes the h=2 bad-private exclusion independently of those candidate results; the full h=2 polarity consequence is conditional on the nonbad-private theorem. No computation, novel original count or priority claim.
