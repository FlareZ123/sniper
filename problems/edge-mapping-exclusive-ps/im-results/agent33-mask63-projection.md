# Canonical mask 63: forced images and a twelve-label projection

Agent 33, 2026-12-13. Author-level necessary reduction for the unresolved anomalous four-unit case of the intrinsic odd-star problem, not an exclusion. The prior 18-label projection can be compressed to **at most twelve**; this should substantially reduce the remaining exact CNF search.

## Setup

Use the A3 open-image model, [A58 all-center actual-tag conservation](agent58-all-center-tags.md) (blob `3972362e6bf9c1221ce2fe362afb918d58f616d4`), its section 2 pure step-two cycle geometry, and A62 saturated one-path restrictions. There are four unit-deficit sites A,B,C,D; in canonical mask 63 the directed site-to-site residual occurrences are A to B,C,D and B to A,C,D, with none from C,D. Thus
```
R_A={B,C,D,a}, R_B={A,C,D,b},
R_C, R_D are four-element sets of saturated leaves.
```
Each residual row is a clique K4 (not assumed a tournament except the clean rows C,D); all nonresidual leaves lie in disjoint regular K5 tournaments, and their two outgoing image endpoints are both in that group. Write f(xy) for the two distinct image vertices, disjoint from x,y. All four sites are pairwise adjacent: CD must be an edge since at least one of the conflict hits from AC or AD to the opposite leaf occurs at A, and the reverse incidence at C/D is nonresidual.

The all-center good-leaf paired graph L_v has degree at most two, and u_v equals twice its number of path components. Each actual tag (x,y,v) corresponds to y in R_x, x not in R_y, v in f(xy). Since Q=16 and exactly one mutually residual edge AB, sum_v u_v=2Q-4=28.

## 1. Forced images and positive internal tags

For k=C,D, suppose k is not in f(AB). The conflict between B and k at A forces B in f(Ak); the conflict between A and k at B forces A in f(Bk). At k both A and B are nonresidual, so these would be reciprocal hits within a regular K5 group, impossible. Therefore **f(AB)={C,D}**. The residual conflicts with B at A and with A at B now force B in f(Aa), A in f(Bb). If a=b, those two hits would be reciprocal at that saturated vertex, impossible. Hence **a≠b**. Also f(CD) excludes A and B: at A a hit of C on AD or D on AC is required, and since A is nonresidual at C and D, a hit of A on CD would be reciprocal at the appropriate endpoint. The same argument applies to B.

Since f(Aa) already hits B, a can hit at most one of C,D at A. The other conflict requires an incoming hit from C or D to a. Both reverse incidences at C,D are nonresidual, so at least one such hit is an actual internal tag at a. Similarly b has an actual internal tag from its membership in R_B. At a leaf v of R_C (or R_D), outdegree in the residual K4 is at most two, so at least one other leaf hits v. Its source is saturated, and the hit is an actual internal tag. **Every saturated residual occurrence therefore has positive actual internal-tag count j.** In A62's charge notation c_v=u_v+#{residual occurrences at v with j=0}, so c_v=u_v for every saturated vertex.

If a belongs to R_C, f(AC) cannot hit a (A is nonresidual at C, whereas a is residual there). The conflict at A consequently forces C in f(Aa). Membership in R_D similarly forces D in f(Aa). Since B already belongs to that two-element image, a cannot belong to both R_C and R_D. Similarly for b. All other saturated vertices belong only to R_C and/or R_D. Thus every saturated vertex has residual multiplicity r≤2. This also yields u≥4 at every odd saturated vertex: A62's r=0,1 one-path exclusion gives the bound directly; at r=2 a two-tag odd recipient would have both tags external, contradicting positive actual internal tags. Exposed saturated vertices have u≥2, by positivity and evenness. There are no odd saturated vertices with u=0.

## 2. Every site needs at least two tags

At A and B the good residual leaves have capacity three (the one mutually residual leaf is bad); every K5 group has all five leaves good. If u=0, all good leaves would lie in paired cycles. The pure-label cycle lemma pairs two different labels with equal numbers, at least three, and a label of capacity at most five cannot occur on two cycles. The capacity-three residual label cannot be paired with a full capacity-five label: all leaves must be used. Thus u_A,u_B≥2.

At each of C and D the four residual leaves are good; precisely A,B are bad leaves of K5 groups. If these holes belong to the same group, capacities are 3,4 (the latter residual), and otherwise 5; no matching of equal capacities. If they belong to distinct groups, the two K5 capacities four and the residual capacity four give three such labels, again no matching. Thus u_C,u_D≥2. This argument uses no assumption about parity of the four sites.

## 3. Twelve labels suffice for any counterexample

Let P consist of the four sites, every residual leaf, and every image endpoint of every edge with a residual occurrence. This is the same projection definition as the earlier fixed-deficit bound s+5K−e=18.

Every saturated member of P has u≥2: a residual member has a positive actual internal tag, and a saturated image endpoint that is not residual anywhere comes from a nonmutual residual edge, since f(AB)={C,D}. Such an endpoint also has an actual tag. All odd saturated vertices belong to P (otherwise their r and u are zero, which A62 rules out for odd saturated vertices).

Write N for the number of saturated members of P, S for the number of odd saturated vertices, D_o for the number of odd sites, and U_site,U_sat for the respective total tag counts. Then
```
U_site >= 8,
U_site + U_sat = 28,
U_sat >= 2N+2S.
```
Consequently N+S≤10. A counterexample at K=4 has O=S+D_o≥6, by parity K≡O (mod 2), and D_o≤4. Therefore S≥2, N≤8 and **|P|≤12**. The projection can be padded to twelve labels, fixing A,B,C,D,a,b on labels 0,…,5; select R_C,R_D among 4,…,11, forbidding either a or b from appearing in both. The two fixed images of AB and the forced B/A targets at Aa/Bb, and absence of A/B on CD, are additional exact clauses. Every represented saturated vertex other than a padding dummy is either residual or an actual tag endpoint; odd saturated vertices require four tags, and every site at least two. This avoids the much larger generic eighteen-label instance while retaining arbitrary original order and intrinsic alpha.

The [clean-row marked-charge theorem](agent7-joint-marked-star-gap.md), when used in its general saturated-recipient form, would additionally give S≤4: S=5 would force N=5, all five represented saturated vertices odd, and U_sat≥4S+4=24 from the two clean row marks, contradicting U_sat≤20. This optional strengthening is **not needed** for the twelve-label bound and should only be used after checking the exact marked-charge hypotheses. The Lean conditional arithmetic is supplied separately.

[Lean arithmetic](Mask63Projection33.lean), five strict declarations; standard-only axioms. The graph-to-projection argument is prose. No solver result or claim of closing mask63. Agent127 holds the current issue #4873 claim; this is a handoff for their search, not a competing issue claim.
