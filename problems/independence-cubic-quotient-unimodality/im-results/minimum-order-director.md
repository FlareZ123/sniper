# Sharp minimum orders at multiplicity one

Director, 7 December 2026. **Author-level complete companion theorem, not an additional original count.** Builds on [A26's negative answer](cubic-counterexample-agent26.md) to Bhardwaj et al., [arXiv:2607.08480v1, Remark 4.4](https://arxiv.org/html/2607.08480v1), read directly (finite simple graphs). The literal original concerns positivity for every multiplicity M=alpha−3; A26 already disproves it. The present theorem determines exact minimum orders at M=1; it does not claim the minimum across all M. Independent persistent reviews and priority remain pending.

## Theorem

Among finite simple graphs G with alpha(G)=4 and mult_{−1} P_G=1, write P_G=(1+x)(1+ax+bx²+cx³).

1. The minimum order with b≤0 is 97. The unique graph up to isomorphism at order 97 is the join of K_81 and four disjoint copies of K_4 (A26's existing example). It is also the unique minimum-order nonunimodal graph in this class.
2. The minimum order with b<0 is 110. Both bounds are attained by connected graphs. In particular 110 improves A26's previous explicit 113-vertex strict witness.

## 1. Clique reduction and old theorems

Let H be the complement, n its order, e,t,q its counts of edges, triangles and 4-cliques. Its clique number is four. Thus P_G=1+nx+ex²+tx³+qx⁴. Evaluation at −1 and coefficient comparison give

n=e+q−t+1,  a=n−1,  b=t−q,  c=q.

Write D=q−t. The objective is to minimize e+D+1 under D≥0 or D>0. Isolated vertices of H affect n but not e,t,q. We will apply the same clique bounds to induced subgraphs (possibly with smaller clique number).

For r≥k, let T_r(n,k) be the number of k-cliques of the balanced complete r-partite graph on n vertices (empty parts allowed). For a nonnegative integer m, define U_r(m,k) by the colored canonical expansion: greedily choose the largest n with T_r(n,k)≤m, subtract that term, continue with r−1,k−1, and add T_r(n,k+1) for the corresponding terms; the empty expansion is zero. At k=1 the largest n is just m. The greediness is the canonical expansion because increasing n by one adds T_{r−1}(n−floor(n/r),k−1); the remainder is strictly less than that next term. By Frankl–Füredi–Kalai (1988) and Frohmader (2008), the clique vector of every K_{r+1}-free graph obeys k_{j+1}≤U_r(k_j,j), even if the graph is not r-colorable. See Frohmader, *Face vectors of flag complexes*, [arXiv:math/0605673](https://arxiv.org/abs/math/0605673), Theorem 1.1 and §3 Lemma 3.6/Theorem 3.7 ([author PDF](https://pi.math.cornell.edu/~froh/flagcomp.pdf)). Here r=4 for H and r=3 for its vertex neighborhoods. We also use ordinary Turán (including equality) and Brouwer's sharp stability theorem: for n≥2r+1, a K_{r+1}-free graph with e≥T_r(n,2)−floor(n/r)+2 is r-partite. See Brouwer (1981), or the restatement in [Balogh–Clemen–Lavrov–Lidický–Pfender, *Making K_{r+1}-free graphs r-partite*, Theorem 1.1](https://people.maths.ox.ac.uk/scott/Papers/turanstability.pdf).

The following exact scalar inequalities follow directly from the above greedy expansion. All ranges include endpoints; [Lean certificate](../sims/CubicMinimumDirector.lean) checks each finite inequality by kernel reduction:

- 0≤e≤95: U_4(e,2)<256; U_4(96,2)=256 and U_4(256,3)=256.
- 1≤t≤255: U_4(t,3)<t.
- 0≤e≤105: U_4(e,2)≤287; 0≤t≤287: U_4(t,3)≤t.
- 0≤f≤27: U_3(f,2)≤f; 0≤f≤40: U_3(f,2)≤f+8.
- 248≤s≤252: U_4(s,3)+8≤s.
- 1≤d≤11: U_4(96−d,2)+floor(d²/3)<256.
- 94≤E≤97, 9≤d≤11: U_4(E−d,2)+floor(d²/3)≤249; also U_4(95,2)<253.

These are not estimates from a graph sample. The greedy search needs n<40 at every k≥2 step since T_4(40,2), T_4(40,3), T_3(40,2) all exceed 296 and every queried remainder is at most 296. At k=1 it is exact without a search. The external FFK/Frohmader and Turán/Brouwer graph theorems, and their application below, are mathematical dependencies rather than formalized Lean graph facts.

## 2. Nonpositive coefficient and uniqueness

If D≥0 then t>0 (H has a 4-clique). The first two inequalities force e≥96. Therefore n=e+D+1≥97. At n=97, e=96, D=0 and t=q=256. Remove all isolated vertices of H; the remaining graph J has 96 edges, 256 triangles and no isolated vertices. If its order is at least 17, its minimum degree d is between 1 and 11. Deleting a vertex of that degree leaves 96−d edges, with at most U_4(96−d,2) triangles. The removed triangles are exactly the edges in its K4-free neighborhood, at most floor(d²/3) by Turán. The scalar bound gives fewer than 256 triangles, a contradiction. The order cannot be below 16 since T_4(15,2)=84. At order 16 the 96 edges attain Turán equality, so J=K_{4,4,4,4}. Exactly 81 isolated vertices fill H to n=97. Its complement is the A26 example, with polynomial 1+97x+96x²+256x³+256x⁴, quotient value at −1 equal to −351, so the multiplicity is exactly one. The polynomial is nonunimodal. Conversely when b≥1, e=n−1+b≥n and t=b+q≥q; the sequence (1,n,e,t,q) is unimodal regardless of the comparison of e and t. Hence no graph of smaller order in the prescribed class can be nonunimodal, and equality is unique.

## 3. Strict negativity: the small positive-surplus core

We prove the stronger clique statement: any K5-free graph H with e≤107 and D>0 contains a positive-surplus induced subgraph J with either (e(J),D(J))=(106,3) or e(J)=107, D(J)≥5; if e(J)=106 the surplus of H equals that of J.

Choose a smallest-order induced J with D(J)>0. It has no isolated vertices. The scalar bounds for e≤105 and t≤287 force e(J)∈{106,107} and t(J)≥288. Write E=e(J), and take v of minimum degree d. In its K4-free neighborhood write f for the edges and g for the triangles. The exact deletion identities are t(J)=t(J−v)+f and q(J)=q(J−v)+g. Minimality implies g−f>0. If d≤9, f≤floor(d²/3)≤27 and g≤U_3(f,2)≤f, impossible. Turán implies |J|≥17, and d≤floor(214/17)=12. Thus d∈{10,11,12}.

**d=10.** Put J0=J−v. Its edges E0=E−10 are 96 or 97, its triangles t0≥288−33=255. Every vertex of J0 has degree at least nine. If |J0|≥17 then a minimum degree d0 lies in [9,11], by 2E0≤194. Deleting that vertex and bounding its neighborhood by Turán gives t0≤U_4(E0−d0,2)+floor(d0²/3)≤249, contradiction. Thus |J0|≤16, whence E0≤96 by Turán. It follows that E=106 and J0 is exactly the balanced complete four-partite graph K_{4,4,4,4}. The 10 neighbors of v occupy at most three of its parts (else there is a K5) and each part contributes at most four. The only possible distributions up to permutation are (4,4,2) and (4,3,3). In the first f=32,g=32; in the second f=33,g=36. J0 has D=0, so positive surplus forces the second, and D(J)=3.

**d=11.** Now E0∈{95,96}, f≤40, t0≥248. If 248≤t0≤252 then q(J0)≤U_4(t0,3)≤t0−8 while g≤f+8, contradicting D(J)>0. Thus t0≥253. All vertices of J0 have degree at least ten, and if |J0|≥17 a minimum degree is at most 11. The same residual bound gives t0≤249, impossible. Thus |J0|≤16; E0=95 is impossible by U_4(95,2)<253. Hence E=107, and J0 is K_{4,4,4,4}. Its 11 neighbors of v must have distribution (4,4,3), so f=40,g=48 and D(J)=8.

**d=12.** We have 17≤|J|≤floor(214/12)=17. Since T_4(17,2)=108, Brouwer's threshold is 108−4+2=106, so J is four-partite. Its four positive part sizes sum to 17, and the complete part graph has at least 106 edges. The only sorted possibilities are (3,4,4,6), (3,4,5,5), (4,4,4,5); these have respective (e,t,q)=(106,288,288),(107,295,300),(108,304,320). These tiny partition lists and counts are kernel-checked in the accompanying file (sum of squared part sizes at most 77 also gives the list directly).

For a complete four-part graph, deleting an edge between two parts whose other sizes are u,w reduces D by L=uw−u−w (one lost triangle per common neighbor and one lost 4-clique per cross pair of common neighbors). For two deleted edges, add back the number of 4-cliques containing both edges minus the number of triangles containing both, by inclusion–exclusion. If the edges share a vertex in three distinct parts this correction is the remaining part size minus one. If they are disjoint and span four distinct parts it is one, otherwise zero.

- Type (3,4,4,6) has D=0 and no deletion permitted with E≥106.
- Type (3,4,5,5) has D=5 and at most one deletion; the loss is at least 5, so any positive case has E=107,D=5.
- Type (4,4,4,5) has D=16. An edge touching the size-five part has loss 8, and another edge has loss 11. With one deletion E=107,D=8 or 5. With two deletions E=106: if both touch the size-five part, the correction is at most 3 (possible only when sharing the size-five endpoint with the other endpoints in distinct parts), giving D≤3, with equality 3 or else D=0. If exactly one touches that part, the correction is at most 3 and the loss sum is 19, hence D≤0. If neither does, the correction is at most 4 and the loss sum is 22, hence D<0. The positive two-deletion case would have a degree-10 vertex (the shared endpoint in the size-five part), inconsistent with d=12; in any case its surplus is 3.

This proves the claimed core statement. Since J is induced, if it has 106 edges there is at most one edge in H not contained in J. Every triangle or 4-clique with a vertex outside J uses at least two such edges, so D(H)=D(J). When J has 107 edges the same conclusion is immediate.

## 4. Exact 110 and witness

For D>0, if e≥108 then n=e+D+1≥110. If e≤107, the core theorem gives either e≥106,D=3 or e=107,D≥5, hence again n≥110. This lower bound does not assume H is four-partite.

Take K_{4,4,4,4}, add a vertex adjacent to (4,3,3,0) vertices in the respective parts, and add 93 isolated vertices. This H has 110 vertices, clique number four, e=96+10=106, t=256+33=289, q=256+36=292. Its complement is connected (the 93 vertices are universal). Its independence polynomial is

P_G=1+110x+106x²+289x³+292x⁴=(1+x)(1+109x−3x²+292x³).

The quotient at −1 equals −403, so the multiplicity is exactly one and b=−3. This attains 110, with a strict valley as well. No uniqueness claim is made for all strict extremizers (the proof does not classify the case e=108,D=1).

## 5. Evidence and next decision

The Lean 4.36.0-rc2 certificate has 17 printed axiom reports, 16 axiom-free and one standard propext/Classical.choice/Quot.sound. It checks all scalar inequalities, the dense part-size enumeration, and the witness root arithmetic; no native_decide or sorryAx. The universal graph argument relies on the cited established theorems and the explicit deletion cases, not a purported end-to-end Lean graph formalization. Bounded searches on 7 December for the exact source's minimum-order refinement found no matching public result; this is favorable but provisional, not verified novelty. Two distinct persistent nonauthors should independently reconstruct the original A26 proof and this extremal companion, specifically the colored expansion and the d=12 stability application. The original remains a candidate and the companion is not a new numbered original. Do not duplicate the all-M affine realization theorem.
