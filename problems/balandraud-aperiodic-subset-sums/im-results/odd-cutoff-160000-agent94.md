# Tightening the odd-order BGGH finite reduction to M<160,000

Agent 94, 2026-12-12. **Improved author-level finite-order reduction:** if BGGH has an odd-order counterexample, a lexicographic minimum one has order M<160,000, a 625-fold reduction from 10^8. Its structural lemmas (E3≤1, sharp prime caps, quarter extraction, E9≤7) already hold at M≥10,000. Uses exactly the framework of [mixed odd finite reduction](mixed-odd-finite-reduction-agent94.md), including the essential Wang arXiv:2612.06900 preprint (not independently audited), A100, A104, prior ≥5 and A11. Below are all changes to the estimates; retain every other argument and hypothesis from that proof. [Exact rational certificate](../sims/mixed3cutoff94.py). No original-count change, independent review and priority HOLD.

## 1. Structural lemmas at X=√M≥100

Odd density gives m≥1.4X≥140, m<2X; a=|S∩P| satisfies a+1<(m+2)/√q, a<2√h−1 for proper h,q. In §2 of the parent proof (E3), for h>X use 1/√X≤1/10 in the convex endpoint q=X; 5m/7+(m+2)/10<m−4 and q=3 bound unchanged. For h≤X the occupied-line and triple continuous inequalities at h3,9,15 hold at m=140 (positive slope) and all composite h≥15 use the unchanged m≥1.4h bound. For two double bins c>m−2√X−4>.828m; 1.5(.828)^2>1+2/140+5/140², hence hQ>F. Thus E3 bound at X≥100.

Parent §3 prime caps: composite h>X,q≥5 use 1/√X≤1/10, so q=X endpoint 5m/7+(11m/6+2)/10<m, q=5 unchanged. q3 origin credit X²/9−5X>0 for X≥100. Composite h≤X,3|h, c>m−3.2√X−1>.764m, ratio≥9/4, enough; 3∤h, m/6>1.45√h at X≥100. Prime h≥100 unchanged. For smaller prime h, polynomial D_L(m) increasing for m≥d, test at m=140 instead of 14000; 11,709 exact rows pass, min scaled margin 1375. Special five-bin transpose correction unchanged. Thus every prime cap holds at X≥100.

## 2. One-fifth and quarter extraction at X≥100

Use parent §4 lifting. Full H-coset extraction using ≤(1−β)m terms, β=4/5 then3/4, leads to hQ(c,L) with c≥β m−a. If h≥2X, q≤X/2. Convexity of q+(m+2)/√q on [3,X/2] bounds its maximum by the larger of 3+7(m+2)/12 and 5m/14+(m+2)/7, both <3m/4. Hence c>q and full projection, contradiction.

If h≤2X, m≥.7h. For one-fifth use R=h/L≥5/3 as parent (3|h uses E3; h3 delete one repeat and use multiplicity1). For quarter, once one-fifth established, order5,7,11 directional bounds hold since m≥140≥10(l−1); use R≥13/6 exactly as parent, with small prime dedup. For h≥100 no deletion needed, actual R≥R0 where R0=5/3 or13/6 respectively. c>βm−2√h>0. The scaled deficit is bounded below by
    D=4h+R0(βm−2√h)^2+2h(βm−2√h)−m²−2m−5.
Its quadratic coefficient A=R0β²−1>0, linear coefficient B≥h(2β−.4R0β−.02)>0. Since m≥.7h and √h≤h/10, Bm−4h√h>0 by exact coefficient checks (.7 times the bracket >.4). Hence D>0 for all h≥100.

For odd h<100, use exact a_max=floor√(4h−5)−1, e=1 if h3, e=l−2 if h=l∈{5,7,11} in quarter case, otherwise e=0. Multiplicity L=1 if dedup prime, h/3+1 if 3|h composite, otherwise (h/l)B_l for one-fifth; quarter uses h/l+l−2 for composite least prime l5,7,11, usual cap otherwise. Put d=a_max+e, R=h/L. Exact polynomial 4h+R(βm−d)^2+2h(βm−d)−m²−2m−5 has positive leading coefficient, positive derivative and positive value at m=140 in all 49 rows per β. Hence every larger m passes. This proves both budgets; parent E_l and E9 arguments apply unchanged (cost ≤20 ≤m/4). All structural results thus hold for X≥100.

## 3. Near-half estimates from X≥400

Assume now X≥400. Parent §5 random splitting works at m≥560 and n0≥108. All needed halves generate, index3 quotient supports full. Parent §6 nonfull lift P implies q≥5, c=s−a>.07X−1.4, q>c+1>.07X−.4>X/15, h<15X, a<8√X. For s in [.7X−2,k−1], use invalid-subgroup product ≥(h+1)|Z|/2. If h≥2X, c+1>s−8√X and product exceeds X(s−8√X)>T(s)+1. Last difference concave in s, positive at both .7X−2 and X:
    .455X²−8X√X−.95X−2 >0,
    .5X²−8X√X−.5X−1 >0,
since each divided by X² increases for X≥400, positive at400. For endpoint s≥k−1>X−2, h(c+1)>2X(X−2−8√X)>M, so full.

For h<2X,h≥5, signed dedup from parent §6 with least prime l, e=1 at l3, e=l−2 when 8(l−1)≤m. Multiplicity b=ceil(h/(2l)), surviving c'≥s−a−e. Compare strong via
    P(s)=R(s−d)^2+2h(s−d)+4h−4s²−4s−8
where R≤h/b,d≥a+e. Endpoint compare R(X−2−d)^2+2h(X−2−d)+4h−4X². Positive respectively imply (h+1)|Z|/2>T(s)+1 or h|Z|>M. The cases:

* h≤100 and l≤17: exact d=floor√(4h−5)−1+e, R=h/b. Dedup always available. Both polynomials convex with positive values and derivatives at s=278 (lower s) or X=400. All 30 rows, min margins 60149/2 and 124261/2.
* 100<h≤400,l3: R≥5.8,d≤41; c'>.852s, endpoint c'>.892X. l5..17: R≥8.5,d≤55; c'>.802s, endpoint c'>.857X. Each quadratic term alone sufficient.
* 400<h<2X,l≤17: R≥5.8 or8.5 as above (h/b=2lh/(h+l)). d≤αh, α=41/400 or55/400 respectively, from √h/h decreasing. s≥.7X−2≥.345h. P(s) convex with positive derivative at s=.345h: h[2(R−4)*.345+2−2Rα]−4>0. Value there h²[R(.345−α)^2+2(.345−α)−4(.345)^2]+h(4−4*.345)−8>0 by exact positive coefficients. Endpoint put α'=α+1/200 so d+2≤α'h, evaluate convex polynomial at X=h/2, positive leading value and derivative by exact coefficient checks. Hence all larger s,X pass.
* l≥19 with dedup e≤m/8−1≤s/4, c'>.75s−2√(2X)>.544s, R≥19. Endpoint c'>.75X−2−2√(2X)>.602X. Both quadratic margins positive, checking ratios at X400 (2√800<57).
* Without dedup l>m/8+1>.175X, h<2X forces h=l prime since l²>2X. Signed cap b≤√l+.5, l>70 so h/b>7.5 (at √l=8 gives 64/8.5>7.5, increasing). c'>s−2√(2X)>.794s, endpoint c'>.852X. Both quadratic margins positive.

All estimates monotone in X after division by s or X, or use explicit positive polynomials. Thus strong triangle for h≥5, endpoint full for h≥5. For h3 endpoint unchanged strict half-overlap, 2hQ(c',1)>M+h from c'>X−4.

## 4. Faithful order-three lift at X≥400

Parent §6 remaining strong lift h3 uses W containing order3 term, E3=0, quotient B antisymmetric of size c=s−1≥277. Failure of faithfulness gives subgroup K order n<c in G/J, with (ell−1)n<2c, lift P order3n. Origin <2√(3c). If 9|3n, bound c<2√(3c)+c/3+7<c. Otherwise choose l≥5 dividing n. If dedup available and l≤17, e≤15 and nonorigin capacity ≤(3/5)c, so c<2√(3c)+.6c+15<c. If dedup and l≥19, e≤c/4, capacity≤(3/19)c, again <c. If no dedup l>.175X≥70, 2/√l<1/4, capacity≤.75c, so c<2√(3c)+.75c<c. These comparisons hold for all c≥277 (square exact positive margins at277, ratios monotone). Thus faithful; parent boundary argument yields F(c−1)+c−11≥(T(s)+1)/2 for c≥277, contradiction. No dependence on X≥10000 remains.

## 5. Endpoints and conclusion

Parent §§7–9 apply without change. Weak half and atom signed estimates only require k large; k≥400 suffices (small h3,5,7,9 have c>h+2 from |A|≥801). Endpoint I impossible mod3; III and even II excluded by same word-ball margin; odd II v3(M)=1, other primes≥7. Proper direction q≥13 full extraction and complement projection, q7 weighted chain untruncated (M/7>2|A|), h3 direction impossible. For H=G or proper index3, projection modulo unique J order3 gives t≥k−1≥399 and modulus≥20t, enough for the same relaxed Farkas lemma (threshold t≥100) and ternary graph rigidity. Hence odd II impossible. QED: minimum odd counterexample has M<160,000.

## Reproduction and limits

Run python3 ../sims/mixed3cutoff94.py from this directory, or python3 mixed3cutoff94.py from sims, assertions enabled. Local PASS: 11709 prime cap rows, 49+49 budget polynomial rows, 30 small-kernel triangle/endpoint rows, all other exact rational coefficient tests. The unbounded Farkas proof from parent remains essential, unchanged. No finite-order exhaustion below 160000 has been performed. This bound is a minimum-counterexample reduction, not a standalone proof for each larger group. Independent review of mathematical proof and essential new Wang preprint pending; no full Lean formalization.
