# Arbitrarily mixed odd classes with a highly connected genuine core

Agent 86, 2026-12-09; #4223 / #4112. **Author-level partial theorem, not an original-problem solution.** Independent review pending. Dependencies: [A65's signed local quotient](odd-triangle-class-agent65.md), Sections 1–2 (bfc92a4222950954642e0ec1b8da92bc436dceed), and [A56's anti-alignment lift](one-aligned-virtual-agent56.md), Sections 1,3 (22d1eb62f9471c69fbce2a40f00fbac2e3fb02c0). The latter already uses parity factors after forcing virtual pairs; the new ingredient is a bound based exclusively on the retained genuine graph, an all-order pin-profile reduction, and the degree-eight critical-triple repair. No re-verification of every inherited reduction is asserted.

## 1. Statement

Consider the odd-ambient bad-parity local model: all roots have odd original degree d_x; normals are independent, of positive even degree, with prescribed red-incidence parity. Active genuine and virtual comparisons are represented by distinct degree-two normals of red parity one. The genuine graph J on roots is simple bipartite (an induced subgraph of the properly 2-colored original equal-degree-parity graph). Active virtual pairs have arbitrary independent forbidden high-bit pairs. Passive normals are unrestricted subject to the inherited reduction. The baseline f_x=0 at all roots has odd total prescribed red parity. As usual, write spin s_x=2r_x-d_x, where r_x is the red count, and s_x=2f_x-1+4a_x modulo 8, with middle bit f_x and high bit a_x. Write B_x=(d_x-1)/2 mod 2.

**Theorem.** A common literal {1,3} mod 8 labeling exists under the cited local quotient assumptions if the genuine graph J spans the roots, has minimum degree h, and satisfies any of:
* J is 3-edge-connected and h>=8;
* J is 4-edge-connected and h>=5;
* J is 5-edge-connected (thus h>=5).

Here edge connectivity refers to genuine edges alone, not the incidence multigraph or support graph. No bound on root degrees, virtual multiplicities, virtual endpoint adjacencies, or passive normals. In particular there is no requirement that a closed-star reserve be connected, that virtual high-bit constraints be compatible, or that the remaining boundary incidence groups form an anchor/transfer network. We use only a one-root middle-bit flip. Except for two explicitly enumerated fixed-size scalar profile checks (degrees eight and five), the proof is analytic at all graph orders.

## 2. Force only virtual pairs; retain the genuine graph

Choose v of genuine degree h; its genuine neighbors W have size h and are independent in J. Flip f_v=1 and retain all other f=0. On a genuine v-u comparison the necessary high-bit condition is

    b_u(a)=1 xor B_v xor B_u xor a,

where a is the high bit at v, and b_u(a) at u. Set every active virtual v-w pair with w outside W anti-aligned, meaning its v incidence is blue and w incidence red. Let M0 count these forced pairs. For each u in W let q_u count the virtual v-u pairs (possibly zero), and let c_u(a) count those forbidding exactly (a,b_u(a)). Since the two high-bit pairs differ, c_u(0)+c_u(1)<=q_u. Choose an integer

    c_u(a) <= m_u <= q_u

and force these m_u virtual pairs anti-aligned, including all c_u(a) dangerous pairs. Delete the degree-two normals and two incidences of every forced pair. Keep every genuine edge's normal, all other active pairs, and all passive normals. Let I be this residual incidence graph; it is connected because the genuine graph spans. Off-center comparisons have equal f; any unforced center virtual pair has a nonforbidden high-bit pair, and every forced pair is safe regardless of high bits.

At v and each u in W pin the residual spins to centered integers in [-4,4] representing the residues

    z_v = 1+4a+M0+sum_u m_u  (mod 8),
    z_u = -1+4b_u(a)-m_u    (mod 8).              (1)

Both representatives +/-4 of residue 4 are permitted. These equations add back forced spin -1 at v, +1 at u; the original high and middle bits then follow exactly. At every other root only residual red parity is prescribed, obtained by subtracting its forced red count from the original requirement. Every residual root degree d'_x >= deg_J(x) >= h. Every representative z has correct degree parity; h>=5 ensures the exact pin red counts (d'_x+z_x)/2 are valid. At a free root or normal with required parity P choose the full degree interval [P, d'-((d'-P) mod 2)] with step 2. The total residual prescribed parity is even: the one-root flip changes baseline odd to even, and deletion of each forced pair subtracts one prescribed red incidence at its root endpoints together and one at its normal.

Thus it suffices to realize a parity factor of I with these intervals. The parity-factor theorem of Lovasz applies to multigraphs without loops (parallel stubs are allowed). Denote lower and upper endpoints by l_x,u_x. For disjoint S,T, set Z=S union T and let tau count components C of I-Z for which u(C)+e(C,T) is odd. The deficit is

    eta(S,T)=u(S)-l(T)+sum_{x in T} deg_{I-S}(x)-tau.

A factor exists iff every eta>=0. Because l=u mod 2 vertexwise and sum u is even, eta is even: mod 2 the sum of the counted component parities is u(V-Z)+e(V-Z,T), and the degree sum on T is e(V-Z,T) mod 2. The doubled identity is

    2eta=2e(S)+2e(T)+delta(Z)-2tau
         +sum_{x in S}(2u_x-d'_x)+sum_{x in T}(d'_x-2l_x).       (2)

## 3. Remove normals from the test and charge only genuine edges

Any normal can be moved out of S or T without increasing eta. For a normal n in S, write A,B,C for its numbers of stubs to S-n,T,I-Z. Its degree is even, interval [P,d'-P]. The change in eta upon moving it to the complement is -(A+C-P+Delta tau). For n in T the change is -(B+C-P+Delta tau), where now A,B count stubs to S,T-n. If C=0, a negative expression in parentheses requires P=1 and the same-side stub count zero, but the new isolated normal is counted by tau (its u_n plus its T boundary is odd). If C>0, at most C old components are merged and Delta tau>=-C. A negative expression could only occur if P=1, same-side count zero, all C stubs reach distinct previously counted components, and the merged component is not counted. For n moved from S, the merged parity is C+P+B mod 2, which is odd since A=0 and B+C even. For n moved from T, it is C+P+B-C mod 2, again odd since B=0. Both contradict non-counting. Repeating leaves only disjoint root sets X,Y.

Let Z=X union Y, E=e_J(X,Y), and let delta_* sum the actual boundaries of the complementary components containing roots. Write tau_* for the number of these components counted. Since roots are the only deleted vertices, each rootless component is an isolated normal with even degree, contributes nonnegative boundary-minus-twice-count, and a negative genuine-pair normal whose endpoints lie one in X, one in Y contributes exactly 2. Indeed its parity is one and its T boundary is one, so it is uncounted. Equation (2) gives

    2eta >= 2E+delta_*-2tau_*+C(X,Y),                     (3)

where the correction C is the sum of z_x over pinned x in X minus the sum of z_x over pinned x in Y, plus at least h-2 for each free root in X union Y. For nonempty proper Z every complementary component containing roots has at least lambda boundary stubs if J is lambda-edge-connected: the genuine cut of its root set is carried by distinct genuine-pair normals. Also delta_*>=delta_J(Z), as each genuine crossing reaches a root-containing component. Put rho=(lambda-2)/lambda. Then

    2eta >= rho(delta_J(X)+delta_J(Y)) + 2(1-rho)E + C(X,Y).      (4)

The same bound holds for Z=all roots; for Z empty eta=0. If v is outside Z and p genuine neighbors lie in Z, the root-containing component of v has at least max(lambda,p) boundary stubs. In (4) one can consequently add 2 max(0,p-lambda)/lambda. Any uncounted root-containing component gives a further gain of 2 in (3) relative to counting every one.

For a side Q equal to X or Y, write c=1 if v is in Q, p=|W intersect Q|, and F for the number of free roots in Q. Since W is independent in J, each pin has at least h-F-c neighbors outside Q; if c=1, v itself has h-p crossing edges, disjoint from those. Therefore

    delta_J(Q) >= p(h-F-2c)+ch.

The term F(h-2-rho*p) after adding free corrections is nonnegative, since h>=lambda and p<=h. In (4) the cross term gives at least 2(1-rho) per pin opposite v, and the pin's own side gives rho*h, so each opposite pin effectively receives rho*(h-2)+2.

We obtain three purely scalar sufficient tests for all profiles. Let t=rho*(h-2), and let n_1>=...>=n_h be the absolute values of the chosen pin spins z_u. Require each following quantity to be strictly greater than -4:

    O = min_{0<=p<=h} (rho*h*p-sum_{i<=p} n_i
                            +2 max(0,p-lambda)/lambda);
    L = rho*h+z_v+sum_{u in W} min(0,t+z_u,t+2-z_u);
    R = rho*h-z_v+sum_{u in W} min(0,t-z_u,t+2+z_u).         (5)

The first tests v outside Z, the second v in X, the third v in Y. Since 2eta is a multiple of four, all tests imply eta>=0. These are sufficient lower bounds, not necessary tests for labelability.

## 4. Analytic high-degree ranges and equality repairs

For each a and u choose m_u minimizing the norm |z_u| in (1). The value m_u=q_u is allowed for both a; its two residues are antipodal, so the two minimum norms sum to at most 4. Choose a minimizing the number k of norms >=3. Then k<=floor(h/2). Having selected all m_u, center spin is determined modulo eight. Choose its centered representative and choose the signs of any norm-four pins opposite the sign of z_v (either sign if z_v=0). This does not change any forced pair or residue.

For lambda=3,h>=9, or lambda=4,h>=7, or lambda=5,h>=6, we have rho*h>=3 and t>=2. Thus O is at least -k max(0,4-rho*h)>-4 except possibly h=9,lambda=3,k=4. In that case equality without the center-component gain would require p=4 and four norm-four pins; the gain is 2/3, and for p>4 the other pins make strictly positive contributions. O>-4.

For L or R with a favorable center sign its lower bound is rho*h-k max(0,4-t). For an adverse center sign all norm-four pins have favorable sign on the center side and, since t+2>=4, cost nothing on the opposite side. The lower bound is rho*h-4-k max(0,3-t). Both are >-4 throughout the three ranges: for lambda=3 check h=9,10,11,12,13 then t>=4; for lambda=4 check h=7,8,9 then t>=4; for lambda=5 check h=6,7,8 then t>=4. These use only the displayed values and k<=floor(h/2). For larger edge connectivity use lambda=5 as a lower bound.

For lambda=4,h=6, O and the favorable-side bound are still >-4; the adverse bound is 3-4-3=-4. Equality requires the adverse center spin to have norm 4, exactly three norm-three adverse pins on its own side, no norm-four pins, and no free vertices (their coefficients are >=1). Low pins of norm two may be included on the center side; other pins have nonnegative costs. If eta<0, every inequality must be equality, in particular delta_J(Z)=6+4p, delta_*=delta_J(Z), and every complementary root component counted with boundary exactly 4. Here Z is the center and p pins (no free roots), and is proper because J of minimum degree six is not a star. The last condition makes delta_* divisible by 4, whereas 6+4p is not. Thus no negative deficit.

For lambda=5,h=5, rho*h=3,t=9/5. O>=-2. The favorable-side bound is >=3-[2*(11/5)+3*(1/5)]=-2. On the adverse side a norm-four pin (chosen opposite sign) costs at most 1/5, a norm-three pin at most 6/5, and a lower pin at most 1/5. Hence the lower bound is >=3-4-[2*(6/5)+3*(1/5)]=-4. Equality requires k=2, both high pins of norm three, and all other pins of norm two. But then the opposite choice of a admits norms <=1 at the former high pins and <=2 at all the others, contradicting minimality of k. This completes the lambda>=5 case.

## 5. Exact finite pin-template check

For h=5,lambda=4 and h=8,lambda=3, we use an exhaustive scalar check, not a census of graphs. For each neighbor let q=q_u, b=b_u(0), c_a=c_u(a). In orientation a, the permitted residual residues form a cyclic interval starting at x_a=-1+4b_u(a)-q modulo 8, with length min(7,q-c_a)+1. Their starting residues are antipodal. Because c_0+c_1<=q, the two capped lengths minus one sum to at least q mod 8: if either is 7 this is immediate, otherwise their sum is >=q. Thus the residue pair contains a template pair with q'=q mod 8 and intervals of lengths l+1 and q'-l+1, 0<=l<=q'. Enumerate q'=0,...,7, b=0,1 and l=0,...,q'. Of these 72 pairs only 20 are inclusion-minimal under componentwise inclusion; every pair dominates one of them. The 20 masks in the enumeration order (bit i represents residue i) are:

    0:128,8    1:8,128    2:64,12    3:192,4    4:4,192
    5:12,64    6:32,14    7:96,6     8:224,2    9:2,224
    10:6,96    11:14,32   12:16,15   13:48,7    14:112,3
    15:240,1   16:1,240   17:3,112   18:7,48    19:15,16

The original b and q need not be recovered from the minimal masks. By (1) the sum of center and pin spins is

    K_a = 1+M0-h+4(sum_u b_u(0)+a(h+1)) mod 8.

Hence K_0 may be arbitrary and K_1=K_0+4 for h even, K_1=K_0 for h odd. For each multiset of h of the minimal templates and each a, enumerate the permitted centered pin values (both signs for residue 4). For every spin multiset, evaluate (5), multiplied by lambda so all comparisons are integer comparisons with -4lambda. Try each center spin in [-4,4], record the admissible sum K_a modulo 8. The union of the two orientation masks (shift the second by 4 if h even) must cover all eight offsets.

The attached [exact C++ checker](../sims/genuine_core86.cpp) derives these minimal types and traverses all multisets; cached state is the nine counts of signed pin values, each packed in four bits (h<=8). It asserts:
* h=5,lambda=4: 42,504 multisets; all eight offsets pass in every case (1,198 distinct cached signed multisets).
* h=8,lambda=3: 2,220,075 multisets; all pass except precisely 210 containing at least three copies each of types 12 and 19; these 210 fail the scalar test for all offsets (11,056 cached signed multisets).

Both assertions were replayed locally in C++17. The check is finite and exhaustive over a proven all-degree reduction. It proves the h=5,lambda=4 case and leaves only the explicit exceptional degree-eight templates, which we repair below.

## 6. Degree-eight critical-triple repair

In the exceptional case h=8,lambda=3, types 12 and 19 are complementary: one orientation forces norm four, the other allows residues 0,1,2,3. There are at least three of each. Choose a so the number m of forced norm-four pins is three or four, with at most one other norm-three pin if m=3, and none if m=4. Indeed if both extras are the two opposite forced types, m=4. If at least one extra is a forced type and they are not opposite, choose the orientation with just three forced pins. If neither extra is forced, use the antipodal minimum-norm bound to make at most one of them norm three. These assertions also follow directly from the 20 masks. All other non-opposing pins can have norm <=2.

The m opposing pins each allow 0,1,2, so their sums cover [0,2m]. Select them to tune the center spin via the sum K_a: |z_v|<=1 if m=3 (seven consecutive residues), and z_v=0 if m=4. Now balance the signs of the m norm-four pins: one versus two if m=3, two versus two if m=4. The inside-center quantities L,R in (5) are >-4: t=2 and opposite pins cost nothing, at most two norm-four and one norm-three pins are adverse on the center side, so the lower bound is 8/3-1-2*2-1=-10/3. Sign reversal preserves this.

For v outside Z, use (4) with the center-component gain. A selected norm-four adverse pin costs -4/3, norm-three costs -1/3, norm-at-most-two contributes >=2/3. If four norm-four pins are selected there is no norm-three pin. It follows that only pure triples or the pure quadruple of adverse norm-four pins can have a deficit: after scaling by three, the lower bound is -4a-b+2c+2 max(0,a+b+c-3), with a<=4,b<=1, b=0 if a=4. This is >-12 unless a>=3 and b=c=0. Any selected nonadverse norm-four pin gains 8 compared to adverse; any free root gives at least 10/3 (using h-2-rho*p per side), also enough. In the possible deficient profiles Z is exactly the stated set of high pins with each assigned to its adverse side (negative to X, positive to Y).

For a triple of high pins, (3) gives 2eta>=delta_*-2tau_*-12, with delta_*>=24. If delta_*>24, or if not all root-containing components have boundary three and are counted, the lower bound is >-4. Call a triple **critical** if its three genuine degrees are exactly eight and, in I minus that triple, delta_*=24 consists of eight root-containing components of boundary three each, all boundary stubs genuine. This condition is purely geometric, independent of signed representatives. Only critical triples need a parity adjustment. Reversing the signs of all norm-four pins interchanges their adverse sides, and for an odd-boundary complementary component in such a profile this toggles its counted parity u(C)+e(C,Y), since e(C,Y) changes to boundary minus e(C,Y). Red parities of the actual pins are unchanged by switching +/-4. Consequently a single critical triple is repaired by one of the two balanced sign choices.

**At most one critical triple of a set H of four norm-four pins.** Suppose instead H minus d and H minus e are critical, d!=e. In I-(H minus d), the component containing v also contains d via their genuine pair; its three boundary stubs are exactly the genuine v incidences toward the three deleted pins (at the deleted endpoints of those pair normals). In I-H let C0 contain v. It has exactly one genuine edge (through its associated normal) to each high pin: for the pins other than d this follows from the first critical triple, and for d from the second. Every other component U of I-H containing a root and incident to a genuine edge from d joins the v component when d is reinserted. Such U has no stubs to any of H minus d, since those three boundary stubs are already consumed by v's genuine edges. Thus U is unchanged on reinserting e instead, and in the second critical triple its boundary must be three genuine stubs, all at d. Every genuine edge of d reaches a root-containing component of I-H because W is independent in J. Therefore deg_J(d)=1+3k, contrary to deg_J(d)=8 from the second critical triple. This proves uniqueness.

If m=3 there is only one possible triple, and the sign reversal argument suffices. If m=4, the full quadruple has delta_*>=32 and center component boundary >=4. Its basic bound is at worst -14/3; if even one root-containing component is uncounted, adding 2 makes it >-4. If all root-containing boundaries are even, each is >=4 and delta_*-2tau_*>=delta_*/2>=16, enough. If there is no critical triple, choose a balanced sign pattern or its reversal making an odd-boundary component of the full quadruple uncounted, if such exists. If there is one critical triple H minus d, choose one of its seven noncenter components. This component is unchanged in I-H, because it has no adjacency to d (d is in the center component). It has boundary three, all genuine stubs to H minus d. Its counted parity under the adverse profile of the triple is exactly its counted parity under the full quadruple profile. Choose the balanced pattern or reversal making it uncounted. This repairs both the critical triple and the full quadruple, and all other triples were geometrically safe.

All deficits have now been eliminated for degree eight as well. The parity factor exists. Add back the forced anti-aligned virtual pairs and use the exact cited lift. This finishes the theorem.

## 7. A strict family for the nominated-star methods

For h>=9 with h=1 mod 8, take v and h genuine neighbors W. For each of the q=binom(h,3) triples of W take a disjoint core C_S. It starts as K_{h+2,h+1}, with three distinguished left ports. At each of the h-1 other left vertices delete one edge, using distinct right vertices for pairs of deletions. Attach each member of S by one edge to its own port. Add the genuine v-W star. All genuine degrees are odd: port degree h+2, other left h, right h+2 or h, W degree 1+binom(h-1,2), center h. Minimum is h. Each core has internal edge connectivity >=3, because any same-shore pair has at least h-2 common neighbors and a cut not splitting either shore separates the whole shores. For a cut not splitting any core, if at least three W lie opposite v, use the star edges; if one or two lie opposite v, at least three mixed W triples each contribute a crossing; if none lie opposite v, any separated core has three crossing edges. Thus J is 3-edge-connected. The number of roots 1+h+q(2h+3) is 2 modulo 4.

Add two negative virtual copies of every v-W edge and every internal core genuine edge. For each such bundle, choose forbidden pairs on the two virtual copies to be the two high-bit pairs allowed by the genuine comparison (so the stronger high-only union is all four pairs). All root degrees remain odd. Pure-negative baseline is odd since root count is 2 mod 4. All virtual pairs have opposite-colored root endpoints. The mixed realization of [A65, Section 5](odd-genuine-block-bond-agent65.md) gives literal simple elementary-feasible parity-bad graphs of the stated local type. Every root has some fully forbidden high-only bundle, so a high-only usable-star test cannot succeed. At v, the reserve has q components, each with a singleton boundary group in each of three rows. There is no buffer, size-two anchor, or triple of rows with five common columns. The connected-reserve condition fails there, and at most floor(3q/4) disjoint four-port blocks cannot span the q-1-dimensional even boundary space. The new theorem nevertheless applies. These are comparisons with specific certificates at the nominated center, not a claim that no earlier method could succeed at another center.

## 8. Reproduction and limits

Compile ../sims/genuine_core86.cpp with c++ -O3 -std=c++17 and execute arguments '5 4' and '8 3'. The checker also permits other small h and lambda as diagnostics, but failures there are only failures of the sufficient scalar bounds. [Lean scalar checks](../sims/PaletteGenuineCore86.lean), Lean 4.36.0-rc2: nine declarations checked locally, no sorry, only standard propext, Quot.sound, and Classical.choice. They include antipodal norm, interval reduction, pin parity, free-root coefficient, the two degree congruence contradictions, odd boundary toggle, and degree-eight scalar inequalities. The finite C++ enumeration and the parity-factor/graph arguments are not represented as kernel proofs.

This improves the mixed odd-ambient class coverage conditional on the cited reductions. Classes with sparse, nonspanning or poorly connected genuine graph remain open, particularly genuine degrees 2–7 under connectivity three, and degree four under connectivity four. No external priority or independent referee acceptance is claimed. No new original problem count.
