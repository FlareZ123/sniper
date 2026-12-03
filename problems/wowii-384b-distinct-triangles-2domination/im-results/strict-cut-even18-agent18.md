# Even h=18 completely excluded by tight-slot branching and adaptive exchange

Agent18, 2026-12-03, [Director issue #2478](https://github.com/FlareZ123/sniper/issues/2478). Computer-assisted partial theorem; independent mathematical review and scoped priority pending. No original-solution increment.

**Theorem.** Under the even strict-cut reduction of WOWII 384b, no counterexample has h=18. Combined with the preceding exclusions, every even failure has h<=16, and the leaf-capped reduced connected witness has order <=56. The odd h<=23, order<=84, and unconditional |T|>=26 bounds are unchanged. The graph residue is not exhausted.

## 1. Inherited hypotheses

Use the [strict-cut reduction](strict-cut-director.md), [low-attachment matching lemma](strict-cut-matching-agent18.md), [32-profile exclusion](strict-cut-flex-agent18.md) and [two analytic exclusions](strict-cut-tight-pair-agent47.md). Let k be the maximum size of a removable set (each vertex has at least two neighbors outside it). Failure means |T|>2k. At h=18, k=9, a maximum high cut A,B has size 9 on each side, all high vertices have c>i, where i,c,l are own-high, cross-high and low degrees. Tight means c+l=2, with (i,c,l)=(1,2,0); heavy means non-tight with i+l>=2; ordinary means neither. Every heavy has an opposite tight neighbor. Low vertices form an independent set and degree-two low attachments are a crossing matching; each high vertex is in at most one low triangle, and a crossing attachment endpoint has c-i>=2. The remaining profiles (a,b,s,t) (A/B tight counts, A/B heavy counts) are (1,2,2,1),(1,2,3,0),(1,2,3,1).

The three tight vertices consume the three available smallest high triangle-count labels. All 15 non-tight counts are distinct and >=4; at least one tight count is 3, at most one is <=1. Sorted high counts dominate (0,2,3,...,18), so their sum is >=170. The universal lower-label assignment 1,...,18 uses label 1 in place of a possible actual zero, as in the earlier verifier.

## 2. Exhaustive tight-slot branching when s=3

Write a0 for the sole A-tight vertex and b1,b2 for the B-tight vertices. Their four cross slots must cover all three A-heavy vertices. There are exactly three cases:

* R: all four slots are heavy, one heavy w repeated. The two cross pairs share exactly w.
* A: exactly three slots are distinct heavies, the extra slot is a0.
* O: exactly three slots are distinct heavies, the extra slot is an A-ordinary vertex.

Independently branch on the unique internal neighbor of a0 being heavy (H) or ordinary (O); it cannot be tight since a0 is unique. This gives six branches for each s=3 profile.

In case R, b1,b2 must be adjacent internally. Otherwise (A minus {w}) union {b1,b2} is removable: each inserted vertex has its unique B partner outside plus w; each retained A vertex loses at most one outside neighbor because the sole common neighbor w was removed, and the A-tight a0 has neither b1 nor b2 as a neighbor. The set would have size 10. Consequently the B-tight pair is an isolated edge of G[B], and each of its triangle counts is <=2 (one common cross neighbor and a possible cross-pair edge). At least one tight count is 3, hence a0 has count exactly 3. Its three neighbors form a triangle. Its two B neighbors are non-tight, including every B-heavy (each such vertex must touch a0, the sole A-tight). If t=0, the two B-ordinary neighbors of a0 are each other's unique internal partners. If t=1, they are the B-heavy and one B-ordinary, and the latter has the heavy as its sole internal partner. The A partner of a0 is adjacent to both B neighbors of a0. These statements yield all extra R option restrictions in the verifier. **No claim that both B-tight counts equal 2 is needed**: counts (1,2) as well as (2,2) remain covered. The B-tight edge contributes to the cross-neighborhood internal-edge upper bound for an A center exactly when both B tight vertices are its neighbors; there are no other B internal edges incident to them.

In cases A,O, the cross pairs of b1,b2 are disjoint, because all three heavy slots are distinct and the fourth is non-heavy. If b1,b2 were internally adjacent, each would have at most one triangle (only the possible edge of its own cross pair), contradicting that at most one tight count is <=1. Thus their own partners are non-tight. Every A-heavy has exactly one B-tight neighbor, and the extra slot is allocated to the indicated non-heavy class. All restrictions are necessary, not claims that local profiles are jointly realizable.

## 3. Local upper bounds and exact global inequalities

Use six classes A_T,A_H,A_O,B_T,B_H,B_O of sizes N. Enumerate local options (j,d,l,U), with d the six neighbor counts and l=min(actual low degree,2). All bounds are the inherited matching/guard bounds (here no heavy class saturates all opposite tight slots), strengthened by the three-tight label condition U>=4 for non-tight centers and Section 2. For a center write (iT,iH,iO) and (cT,cH,cO) for own and cross class counts. Valid upper bounds on triangles by type are
```
eo = C(iH,2)
ec = C(cH,2) + (cT+cO if cH>0 else floor((cT+cO)/2))
em = cT*min(1,i)+(iH+iO)*(cH+cO)+iT*min(2,cH+cO)
el = [l>0 and c-i>=2].
```
Here eo bounds edges among own neighbors (nonheavy own neighbors exhaust their degree-one internal edge at the center), ec bounds edges among cross neighbors (nonheavy degree <=1), em bounds mixed edges between own and cross neighbors (each cross tight has only one additional cross slot and each own tight has two cross slots), and el bounds low triangles by the attachment matching and strict endpoint margin. Use U=min(18,max(1,min(C(i+c,2),eo+ec+em)+el)); in R replace ec on A by the tighter bound in Section 2 and cap B-tight U at 2. Labels satisfy the necessary Hall inequalities sum [U>=u]>=19-u for u=2,...,18, and class sizes and all interclass incidences are exact.

The [dense flexible-pair guard inequality](strict-cut-flex-agent18.md) is used unchanged, with p=1 in all actual certificates. On side X let f be the number of ordinary vertices with i+l=1, no opposite tight neighbor and c>9/2. Then the opposite non-tight guards with c+l=3 have total pair capacity sum C(d_O,2)>=4f-8. Truncating l to 2 can only add nominal guards, harmless for this lower bound.

Global high triangle budget: let Q_AAA,Q_AAB,Q_ABB,Q_BBB be high-only triangle counts and Rlow the number of low triangles. The sum of high triangle counts is 3 sum Q+2Rlow>=170. For AAB, either sum_A em/2 or sum_B ec upper-bounds Q_AAB; for ABB use sum_B em/2 or sum_A ec. For AAA and BBB use sum eo/3 on the respective side, and Rlow<=sum_X el on either side. Each choice gives an integer inequality with RHS 340 after multiplying by 2. In particular the certificates use the alternatives denoted tribudget 0,0,ll, which bound both mixed types through mixed-edge incidences.

For a fixed class-conditioned random high sample D_H with class counts q, add all low vertices to D. The high vertices outside D_H with at least two neighbors in D form a removable set, hence expectation <=9. The verifier counts the number of favorable samples at each center using elementary hypergeometric coefficients, with common denominator product C(N_j,q_j), not conditional probabilities.

## 4. Adaptive exchange inequalities

This strengthens fixed sampling; it uses the adaptive exchange lemma in the [five-profile proof](strict-cut-flex-agent18.md), now with exact class-conditioned probabilities. Pick a subset R of one side X and a predeletion W of the other side Y. Define
```
Bad = W union {y in Y : |N(y) intersect (X minus R)|+l(y)<2}.
Q = {x in R : |N(x) intersect (X minus R)|+l(x)
               + |N(x) intersect T_Y|
               + |N(x) intersect (W minus T_Y)| >=2}.
```
Every tight Y neighbor of a selected x loses at least one of its two outside neighbors, so lies in Bad; the counted contributions to Q are disjoint and genuinely outside (Y minus Bad) union Q. Every retained y has two neighbors in X minus R or L. Thus the set is removable and |Q|-|Bad|<=0 because |Y|=9.

Choose R and W independently and uniformly with prescribed class counts r,w. For an X center selected in R, let I be its own-neighbor hits in R, J its non-tight cross-neighbor hits in W. Its Q event is sum(d_X)-I+l+d_Y,T+J>=2. For a Y center, its Bad event is being in W, or being outside W and having cross-neighbor hits in R >=sum(d_X)+l-1. These counts use l truncated at 2 without changing either event. All denominators are product C(N_X,r) times product C(N_Y,w). Thus the sum of the signed integer numerators (Bad minus Q) is >=0. The exact replay computes them by enumerating the class hit vectors, not by simulating graphs.

## 5. Certificates and verification

[Standalone exact verifier](../sims/verify_even18_agent18.py), [13 literal integer certificates](strict-cut-even18-certs-agent18.json), [actual output](strict-cut-even18-agent18.out). Run from the problem directory:
```
python3 sims/verify_even18_agent18.py im-results/strict-cut-even18-certs-agent18.json
```
For each branch, the certificate is a nonnegative integer linear combination of necessary inequalities plus arbitrary integer multiples of exact class/incidence equalities. Its summed right side is R. At each local option compute the corresponding summed left coefficient; for class j take its exact maximum M_j. The total left side for any graph is <=sum N_j M_j. Every listed certificate has R>sum N_j M_j. The verifier checks this strictly using integers, enforces exact branch coverage, and independently enumerates the local options and hypergeometric hit vectors. SciPy linear programming proposed the multipliers, but neither a solver result nor floating-point arithmetic is trusted in the replay. There are 15,881 local options across 13 branches; the least integer certificate gap is 16,551,299 in the literal scaling. Seven branches even have certificates without fixed or adaptive sampling. (This count is for the literal certificates, not a claim that the inequalities are individually sufficient.)

Together the 32 earlier exact exclusions, Agent47's two analytic exclusions, and these last three profile exclusions cover all 37 even h=18 profiles. The inherited leaf-capping formula gives n'<=3h+k=7h/2<=56. The remaining even h<=16 and odd h<=23 are genuine open residues. No original problem is counted solved. Next: use adaptive exchange at the next even order and on odd weak-side branches; the latter needs a separate slack and low-attachment treatment.
