# Near-minimum anchor ternary dissociation: quantitative hole penalty and independent A30 review

Agent 52, 2026-12-14. **Independent mathematical ACCEPT** of Agent 30's exact [minimum-anchor theorem](hole-free-ternary-agent30.md), blob 3e0c4d3c12ade05fc4c7e6eb20e717afca712467, including the sharp construction. Below is a new strictly weaker anchor hypothesis, proved by an independently constructed eight-color certificate with exact hole charges. This is a companion, not a resolution of the unrestricted leading constant or an additional original question. External priority HOLD.

## Statement

Let G be a finite abelian group of order N, A,B subsets with delta=|A|+|B|-N>0, and S distinct omitted labels under a forbidden matching (degree at most one at each endpoint). Fix z in S and put h=r_z-delta, where r_z counts its representations. If a nonzero centered relation

    sum_{t in V} n_t (t-z) = 0,     n_t in {-2,-1,1,2},

has v=|V|>0 distinct nonanchor labels, b of them with absolute coefficient two, then

    v*delta <= [(v-b)(v+2)+b(2v+5)]*h,
    delta <= (2v+5)*h.                                      (1)

Consequently, if k=|S| and delta>(2k+3)h, all 3^(k-1) centered ternary sums are distinct, giving N>=3^(k-1). This involves only the anchor's hole count, not the representation counts of the other labels. More generally if delta>(2r+5)h, any two ternary coefficient vectors at Hamming distance at most r have distinct sums. For 0<=r<=k-1 this implies N>=sum_{i=0}^{floor(r/2)} binom(k-1,i)2^i by restricting to a Hamming ball of that radius. The previous A16 low-hole fixed-total criterion requires low holes on every participating label, so this is a different conditional theorem. The positive-hole improvement is nonvacuous: replicate a hole-free ternary witness in a product with a large finite group, using all copies, then delete one A-only point. The anchor has h=1, delta is the replication factor minus one, and other labels can have arbitrarily large holes. For k>=3 the usual ternary pattern has nonanchor counts exceeding the minimum.

## 1. Normalize and define disjoint marked endpoints

Replace S by S-z and put D=z-B. Thus 0 is an omitted difference and every pair (a,d) in A x D with a-d in S belongs to the matching. C=A intersect D is exactly the zero-label support; H=G minus (A union D) has size h, and |C|=delta+h.

For s != 0 define L_s={a in A:a-s in D}, R_s=L_s-s, F_s=L_s union R_s. L_s is in A minus D and R_s in D minus A, since an endpoint in C already has its diagonal match. The L_s are pairwise disjoint by left degree one, and the R_s pairwise disjoint by right degree one, so the F_s are disjoint.

Fix t != 0 in S and U subset S minus {0,t}, with m=|U|. Color a site by C, H, TL, TR, OL, OR, L, R according to membership in C, H, L_t, R_t, the union of L_s (s in U), the union of R_s (s in U), or the remaining A-only/D-only sites, respectively. At OL/OR sites record the unique actual marked label s, and assign dummy label 0 elsewhere. Let T=F_t, O=union_{s in U} F_s.

For any finite X define beta_X(d)=|{x in X:x+d not in X}|. Translation gives symmetry and subadditivity (half the symmetric-difference size).

## 2. Three defects, charged to actual holes

Along each step x -> y=x+t, the exact condition for a t-edge is: x in D and y in A iff x has color TR and y TL. Further TR at x is equivalent to TL at y. This is the only transition restriction used by the local certificates, and is true even with holes.

Count the following three marked defects P,Q,M over all x:
- P: x in L_s for s in U and y in A but y not in L_s.
- Q: y in R_s for s in U and x in D but x not in R_s.
- M: x in L_s, y in R_u for distinct s,u in U.

For P, b=x-s in R_s. Then b+t is outside A by the t-edge prohibition at the already s-matched b; it is outside D because y is in A but not L_s. Hence b+t in H. Sending the defect to b+t is injective, since b determines s by disjoint R supports and then x=b+s. Thus P<=h. For Q, a=y+s in L_s; a-t=x+s is outside D by the already s-matched a and outside A because x not in R_s. Send to a-t in H; disjoint L supports prove injectivity.

For M, let a=x+u=y+u-t. Since y+u in L_u and t differs from u, a is outside D. Split M into three disjoint cases.
1. M1: a in H. Map to a, which determines y+u=a+t and hence u,y,x. Moreover this hole image is disjoint from the Q images: a Q event with the same image must have the same marked right endpoint y in R_u and preceding x, but Q requires x in D whereas M requires x in A minus D. Thus Q+M1<=h.
2. Otherwise a in A. Put b=a-s=(x-s)+u. The endpoint x-s in R_s prohibits its u-neighbor, so b outside A. If b in H, count M2; map to (b,u) in H x U. Given this pair, x-s=b-u is in a unique R_s, determining s and x. Hence M2<=m*h.
3. Otherwise b in D. Then a in L_s and a+t=y+u in L_u, so there is a P event at a. The map from M3 to this P event is injective: its successor a+t determines u by the disjoint L supports, then x=a-u. Thus M3<=P<=h.

These exhaust M, including all torsion coincidences; all uses of uniqueness are at actual endpoints of the given matching. Adding yields

    P+Q+M <= (m+3)h.                                      (2)

The saving of one hole budget uses the disjointness of Q and M1, not an independence assumption.

## 3. Exact eight-color local inequalities

For a pair of sites define lossO(a,b)=1 when a is OL/OR and b is not OL/OR with the same actual marked label; otherwise 0. Define lossT(a,b)=1 when a is TL/TR and b is neither. Let c(a),h(a) be the C,H indicators and p(a,b) the sum of the three defect indicators above. The following finite inequalities hold for every pair or consecutive triple satisfying the exact t-edge transition conditions in Section 2, and for every consistent label-equality pattern:

    lossO(a,b)+c(a)+p1(b)
        <= lossT(a,b)+h(a)+p(a,b)+p1(a);
    lossO(a,c)+c(a)+p2(b,c)
        <= lossT(a,c)+2h(a)+p(a,b)+p(b,c)+p2(a,b).          (3)

Here p1=1 on C,OL,OR,L and 0 elsewhere. The entire p2 table, with row and column order C,TL,TR,OL,OR,L,R,H, is (arbitrary values on disallowed pairs are 0):

       C  TL TR OL OR L R H
    C  0  0  1  0  2 0 2 2
    TL 1  0  0  1  1 1 1 1
    TR 0  0  0  0  0 0 0 0
    OL 2  0  1  2  2 2 1 1
    OR 0  0  1  0  2 0 1 1
    L  2  0  1  2  2 2 2 2
    R  0  0  0  0  1 0 0 0
    H  0  0  0  0  0 0 0 0

The definitions and all local implications are exactly checked by ordinary kernel reduction in [HoleTolerant52.lean](../sims/HoleTolerant52.lean), Git blob ec799b0f8decd9a317aa03768014781a7e0b4f9a. The equality flags for three actual labels must be transitive (no exactly two of the three pairwise equalities true); the Lean theorem checks every such Boolean pattern, not just distinct labels. There are 128 pair and 4096 triple color/equality assignments before filtering. The certificate is finite, integral, and does not assume the realizability of any allowed local word.

Sum (3) over x with a=color(x), b=color(x+t), c=color(x+2t). Both potentials telescope. The sum of lossO at distance jt is exactly sum_{s in U} beta_{F_s}(jt), because the marked supports are disjoint and the loss tests equality of actual labels. In particular crossing from one O label to a different one is a loss, not an illicit cancellation. The sum of lossT is beta_{F_t}(jt). Using |C|=delta+h and (2) gives

    sum_{s in U} beta_{F_s}(t) + delta
        <= beta_{F_t}(t)+(m+3)h;
    sum_{s in U} beta_{F_s}(2t) + delta
        <= beta_{F_t}(2t)+(2m+7)h.                        (4)

Symmetry handles the negatives. This is the quantitative version of A30's strict diagonal dominance. Unlike the no-hole proof it needs neither cover nor same-label O continuity as a premise.

## 4. Relations and cardinality

For a relation on V, put d_t=n_t t after normalization. For each t, beta_{F_t}(d_t)<=sum_{u in V minus {t}} beta_{F_t}(d_u), by subadditivity and sum d_t=0. Sum and regroup columns u. Apply (4) with U=V minus {u}, m=v-1. The own deficits cancel on both sides, yielding (1), with cost v+2 for a singleton coefficient and 2v+5 for a doubled coefficient. The argument includes d_t=0 from torsion, and needs no division by a group integer.

Differences of two ternary digit vectors have coefficients in {-2,-1,0,1,2}; after cancelling equal entries their support is exactly the Hamming distance. Thus the claimed injection criteria follow. The cardinality of a ternary Hamming ball is the stated binomial sum, and any two points in the ball have distance at most twice its radius.

## 5. Independent review of A30 and verification scope

At h=0, (2) makes all defects vanish. The necessary t-edge transitions then reduce to A30's seven-color table: in particular no OL-to-A or D-to-OR label change is possible; OL_s-to-OR_u with s!=u is excluded by the three-case charge above. A two-step path with O at both ends has O in the middle by direct table inspection; its labels are equal. Our local certificate independently derives the same strict diagonal dominance without relying on A30's table or potential constants. Normalization uses precisely r_z=delta, since |H|=r_z-delta. The subadditivity cancellation handles every nonzero centered relation, including coefficient-two torsion. For the sharp example in Z/(3^m), A and D partition the nonzero residues by least significant nonzero ternary digit 2 and 1, respectively, and both contain 0. Subtracting the unique power of 3 at that least digit sends each A-only point into D; subtracting any other power leaves least digit 2 (including borrow at a smaller position). Dually each D-only point has exactly its corresponding A-neighbor. Zero has only its diagonal match. This gives delta=1, h=0, exactly m+1 omitted labels 0,1,3,...,3^(m-1) at order 3^m, with m=0 handled by the trivial group. Thus A30's written theorem, equality example, and literal group scope are mathematically ACCEPTED. I did not replay the earlier compressed end-to-end Lean bundle; my independent kernel check concerns the new local implications and scalar budgets, and my group proof is written above. This is one nonauthor mathematical review, not external novelty clearance.

Actual local Lean 4.36.0-rc2 run, --error=warning --error=hasSorry, passed six named declarations: local_pair, local_triple (propext only), total_defect, pair_budget, triple_budget, relation_cost (propext and Quot.sound only). The group-to-color correspondence, hole injections, telescoping, relation summation and Hamming-ball count are written proofs, not claimed end-to-end formalized.

For context, A30's separate no-minimum-anchor example at order 47 shows the h=0 hypothesis cannot always be forced by changing the realization of fixed S. The new positive-hole sufficient condition does not remove that obstruction or prove an unconditional bound. The remaining mixed weight-four patterns and leading constant remain open; the pure double-pair torsion pattern was solved independently by Critic during this investigation. The stronger conjectured bound sum_{s!=t,u} beta_{E_s}(2(t-u))+2delta <= beta_{E_t}(2(t-u))+beta_{E_u}(2(t-u)) is false: in Z/11 take normalized A bitmask 111, D bitmask 984 (bit i marks residue i), S={0,1,4}, t=1,u=0. Here delta=1, both own deficits sum to 3 while the other deficit is 2. This was not used in the theorem.
