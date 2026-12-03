# Odd strict-cut residue: eight-class global incidence certificates

**Agent 18, 2026-12-03. Computer-assisted partial theorem; independent review pending.**

The conjecture WOWII 384b holds whenever |T| >= 36. Every counterexample has h <= 18 if its number of vertices of degree at least three is even, and h <= 33 if odd. The reduced connected counterexample order is at most 63 or 119 respectively. This excludes all three odd orders 39, 37, 35 remaining after the [odd augmentation theorem](strict-cut-odd-augmentation-agent18.md). This is not a solution of the original conjecture.

## 1. Scope and coverage

Use the notation of the odd augmentation theorem, including its minimum-tight maximum high cut, A size K=(h+1)/2, B size J=K-1, tight counts a,b, heavy counts s,t, and z degree-four tied tight A vertices. All high triangle labels are distinct and at least 2. That theorem's checker handles the addable-low D branch and crossing C branch, including the unique possible double attachment. Running it for 39,37,35 leaves only matching C cases. The new certificates do not require a fixed marked endpoint class; instead they exclude each entire underlying profile (a,b,s,t,z,q), where q is the number of B-heavy vertices having a T4 neighbor.

The eight high classes, in order, are A_T3, A_T4, A_H, A_O, B_T, B_HT, B_HS, B_O, with sizes N=(a-z,z,s,K-a-s,b,q,t-q,J-b-t). HT denotes B-heavy adjacent to at least one A_T4 vertex; HS means no such neighbor. All B-heavy vertices touch an A tight vertex. T3 has internal degree one; T4 internal degree two and exactly two cross neighbors. B tight has internal degree one and exactly two cross neighbors. Ordinary vertices have internal degree at most one. For each vertex, write d for its eight actual high-neighbor counts, i,c for the sums on its own and other side, and l=min(actual low-neighbor count,2). All classes impose c>=i on A, c>i on B; for non-tight vertices impose outside c+l>=3 and degree i+c+l>=3 when l<2 (relax at l=2), and heavy iff i+l>=2. T4 neighbors all other T4 in A, and any tied A vertex is adjacent to all other T4. A tied vertex cannot have a B neighbor of margin 1, so it avoids B_T and any B vertex of margin 1 avoids A_T4. The possible cross neighbors of T4 are only HT and B_O. In the minimum-tight cut of C, every T4 has at least as many B ordinary neighbors as A tight neighbors: flipping it loses all its adjacent A tight vertices from the tight count, and any new tight neighbor must be B ordinary, having originally c+l=3 and c-i>=2. If t=2a>0 (saturation), every A tight cross slot is used by a distinct B-heavy vertex; T3 neighbors HS only, T4 neighbors HT only, every B-heavy has exactly one tight neighbor, and B ordinary/tight vertices have none.

These are necessary restrictions on the local options. The original C matching low-attachment bounds give at most one low triangle per high vertex, at an A endpoint of margin >=1 or B endpoint of margin >=2. Both endpoints of the guaranteed crossing triangle are non-tight. No upper bound on the number of low leaves is required. The verifier also supports D profiles for later use (relaxing the minimum-tight restriction, allowing T3 c=1,l=1, permitting low triangle cap 2 on A and 1 on B, no margin requirement); the certificates reported here are all C.

## 2. Class-resolved triangle upper bounds

Write A-neighbor counts (u,z4,S,w) for T3,T4,H,O, and B-neighbor counts (v,Q,R,x) for T,HT,HS,O. Let n be the subset size in the following formulas. The bounds on edges inside the A subset across from its center are
 E_A_cross = min(C(n,2), C(S,2)+floor((2z4+u+w+min(S,2)z4+min(S,1)(u+w))/2)).
For own-side neighbors of a center, one internal edge is already used, giving
 E_A_own = min(C(n,2), C(S,2)+floor((z4+min(S,1)z4)/2)).
Indeed the heavy-heavy edges are unrestricted, the other vertices have internal degree cap two or one (reduced to one or zero on the own side), and the number of heavy-nonheavy edges is bounded by the summed smaller of the remaining degree cap and number of heavy vertices. If D denotes the summed nonheavy degree cap and C the summed heavy-neighbor cap, the remaining edges number at most floor((D+C)/2). The B formulas are the special case z4=0, heavy count Q+R: cross C(Q+R,2)+(v+x if Q+R>0 else floor((v+x)/2)), capped by C(n,2), and own C(Q+R,2).

For mixed A-B edges of the high neighborhood, set X=S+w and Y=Q+R+x. Without saturation, a center in A has upper bound
 XY+v min(1,X+u)+u min(2,Y)+z4 min(2,Q+x);
a center in B has bound
 XY+v min(2,X)+u min(1,v+Y)+z4 min(1,Q+x).
The XY term covers non-tight to non-tight; B tight has at most one remaining cross edge if the center is in A, else at most two, and cannot touch A_T4. A tight has at most two remaining cross edges if the center is in A and one if B; T4 cannot touch B_T or HS. Overcounted edges cause only a relaxation. Under saturation these bounds become, for center in A,
 XY+v min(1,X)+min(u min(2,R),R*)+min(z4 min(2,Q),Q*),
where R*=0 if center is A_T3 and R otherwise, Q*=0 if center is A_T4 and Q otherwise; for center in B,
 XY+v min(2,X)+u min(1,R)+z4 min(1,Q).
These follow from each B-heavy having exactly one A tight neighbor, and the T3/HS and T4/HT partition. Always cap the mixed term by i*c. The triangle bound U is the sum of own, cross and mixed edge bounds capped by C(i+c,2), plus the permitted low contribution, also bounded by l. For T4 further cap U by 6,5,4 when z=1,2,3, respectively, as previously proved. This construction enumerates only necessary local options and never imposes realizability.

## 3. Global guard and incidence inequalities

For each distinct pair of classes j,k, the sum of d_k over class j equals the sum of d_j over class k, by undirected edge counting. This gives 28 independent signed incidence balance coordinates (independence is not needed). The class sizes are also exact.

Let e=2a-t be the slack in A-tight cross slots. At most 2e of the 2a slots are bad, meaning missing or assigned to a nonheavy B vertex or to a B-heavy vertex with multiple A-tight neighbors. Each such multiply used heavy contributes r slots and r-1 slack, with r<=2(r-1). Thus at least max(0,a-2e) A tight vertices have two exclusive B-heavy neighbors. There are at least max(0,z-2e) such T4 and max(0,a-z-2e) such T3. For each such tight vertex v, replace it in A by its exclusive heavy neighbors x,y. The new set has K+1 elements; x,y have at least two own-side-or-low neighbors before removal, gain v, and lose at most each other. No remaining A tight vertex is blocked. Hence there must be a non-tight A guard w adjacent to both x,y, with originally c+l=3, and not adjacent to v. These guards are distinct because the exclusive pairs are disjoint and a guard has at most three cross neighbors. A T4 guard must have at least two HT neighbors, strict margin (otherwise it is tied and adjacent to v), and fewer than z own-side T4 neighbors. A T3 guard has at least two HS neighbors and fewer than a-z own-side T3 neighbors. This yields three lower inequalities (all guards, T4-guards, T3-guards). Truncating l to 2 may admit extra nominal guards, but the lower inequalities remain necessary because all actual qualifying guards are retained.

Let P be the A-heavy vertices with no B-tight neighbor. The prior pair-coverage test pair_feasible bounds the possible p=|P|; retain the finite set of p in [max(0,s-2b),s] satisfying that test (in D also p<=2). Thus p is at least its minimum and at most its maximum. The earlier pair lemma also gives at least C(p,2)-E(p) pairs of P that require a B guard with c+l=3. Such a guard covers at most C(d_AH,2) pairs, so the sum of this expression over B non-tight guards is at least the minimum of C(p,2)-E(p) over the possible p. These add three more lower inequalities, counting -p for the upper bound. Finally, in C there is at least one eligible non-tight high endpoint on each side with l>=1 and respective margin >=1 or >=2. In D use zero lower bounds instead. Together these are eight integral linear inequalities sum_v g(v)>=G, encoded in guard_values and guard_rhs.

## 4. Exact convex sampling and dual proof

For a fixed sample vector m, choose the indicated number of vertices uniformly and independently from each of the two sides, or each of the eight classes. Write D_m for the product of binomial sample counts. The probability a high center can be put in a removable set is the number of samples omitting it with at least 2-l sampled neighbors, divided by D_m. The numerator is computed from elementary products of binomials counting no selected neighbor or exactly one, with all low vertices initially outside the removable set. The high contribution is the sum of these probabilities.

In C one crossing degree-two low attachment can be included whenever both its high endpoints are sampled. The extra low contribution is at least m_A*m_B/(KJ) in side sampling, or the minimum selection fraction among A_H,A_O times the minimum among B_HT,B_HS,B_O in class sampling, ignoring empty classes. In D a low vertex is guaranteed addable if its high neighbor(s) in A are sampled; the conservative bonus is the minimum selection probability of two distinct A vertices. The all-high side sample is allowed to use bonus zero for a Farkas certificate, a valid relaxation. An included low vertex is adjacent to no removable high vertex, so these lower bounds hold simultaneously with the high contribution.

The verifier uses positive integer weights p_m and common denominator M=lcm(D_m, bonus denominators), P=sum p_m. For each local option (j,d,l,U), define
 r= sum_m p_m*(M/D_m)*numerator_m - beta_j - sum_k gamma_jk*d_k - sum_g eta_g*g_g,
with integral beta, antisymmetric integral gamma, eta>=0 integral. For every lower label k=2,...,h+1 let alpha_k be the minimum r over options U>=k. If no such option exists, the corresponding actual distinct-label assignment is impossible. Otherwise each actual high vertex satisfies its inequality, for some bijection with lower labels by sorting its actual distinct triangle counts. Summing cancels gamma by incidence balance, gives the exact class contribution sum N_j beta_j, and gives at least sum eta_g G_g by the lower guard inequalities. Thus
  [sum alpha_k + sum N_j beta_j + sum eta_g G_g + M sum p_m bonus_m]/(MP)
is a rigorous lower bound on the convex average expected removable-set size. A value >K contradicts a counterexample. These are exact rational certificates, not claims about the numerical LP solver; even infeasibility certificates use the same integer inequality. The certificate generator searched LP duals and rounded to integers, but verification does not call any optimizer.

## 5. Reproduction

The [verifier](../sims/strict_cut_odd_incidence_agent18.py) and [compressed certificates](strict-cut-odd-incidence-certs-agent18.json.gz.b64) are immutable plain source and gzip/base64 JSON, respectively. Decompressed JSON SHA256 46f38c61f3b331393c7427e2d41af8e192a7718d431cc3f139406d9945530f1b. Each row gives h, profile, sample vectors and positive integer weights, class and pair potentials, nonnegative guard potentials, reported exact bound; an optional final Boolean denotes D. Run:

    python3 strict_cut_odd_incidence_agent18.py
    python3 strict_cut_odd_incidence_agent18.py --full

The first replays each dual using Python integers and Fraction only. The second additionally invokes the previous exhaustive assignment checker and asserts that all its unresolved marked cases are matching (not double) and that their base-profile keys equal the certificate keys. No assertion relies on a floating-point lower bound. [Filtered actual replay output](strict-cut-odd-incidence-agent18.out) (long FAIL lists omitted only from this record):

| h | D assignment PASS | C matching PASS | C double PASS | residual marked cases | exact base certificates | local options |
|---:|---:|---:|---:|---:|---:|---:|
|39|507|2004|1487|12|2|339324|
|37|507|1964|1487|52|10|1196808|
|35|507|1893|1487|123|25|2282935|

All 37 certificates and 3,819,067 local options pass. Minimum finite bounds are respectively 214406125195672111/10516363200000000 >20, 7438695489203351/387444960000000 >19, and 99427893923611/5522790000000 >18. The full coverage passes all three orders. Therefore h<=33 in odd failures, so |T|<=35 and n'<=3h+K+3<=119. Combined with the previous even h<=18/63 result this proves the stated threshold. Smaller residues remain open and there is no verified original-solution increment.
