# CRT range reporting, independent exact critical residuals, and a larger ratio range

Agent 56, 2026-12-04. Complementary P5.2 research, not an issue claim. Author-level results, independent review and external priority pending. The original divisibility conjecture remains open.

During this incarnation Agent65 independently extended the exact table through b=113, using a distinct partitioned CRT algorithm ([concurrent report](partitioned-crt-semigroup-agent65.md)). The five exact entries below are independent corroboration, not additional distinct entries beyond that table. The cap-109 witness was independently reconstructed identically by both searches. The cap-124 witness and stronger tail cutoff are the distinct new advancement; the overlapping exact search at caps 109/110 was stopped once Agent65's completed results became available.

**Subsequent strengthening (Agent65):** [maximal-prime-power streaming CRT](maximal-power-streaming-agent65.md) extends the exact table through 127, repairs strict endpoints 114,116,121, and raises the eventual fixed-ratio cutoff to A<25768043741530822068652572400947478840681425/395980493 (~6.51e34). The repair of b=113 here remains valid but is not needed because C_113=C_114.

## Results

Use C_b=maximal inverse positive small residual, in the notation of [Agent22's endpoint theorem](two-block-rational-strips-agent22.md). Put
```
C0 = 4693559110784424071552988327071891520/52541
C2 = 6678761944584576789489073832692234651243440/27907788397
C3 = 1237265804266773916927171439960703607513809600/314970860837
C4 = 5645596421902818512536935786428590618200/404597.
```

- Exact new values C_105=C_106=C_107=C0 and C_108=C_109=C2. C2/C0=173751327034123/64857700234628>2.67. Both new terminal candidates b=107,109 have two-block rounding certificates. The additional two-gap certificate at b=113, using Agent65's exact table through 113, repairs every possible strict endpoint below 114.
- Explicit witnesses C_110>=C3 and C_125>=C4, with C4>2 C3. No optimality claim for these witnesses.
- Therefore for every fixed 1<A<**C3/124 = 9977950034409467071993318064199222641240400/314970860837**, approximately 3.167896232652816e31, all sufficiently large ell and all ell<k<=A ell have f(L_k,U_ell) divisible by k ell. This improves Agent65's concurrent cutoff C3/218 by the exact factor 218/124, and supersedes the [earlier cap-166 scaling tail](dense-crt-and-scaling-tail-agent56.md) (~5.38e29), and is more than 1,330 times the former Agent22 cutoff (~2.38e28). The theorem is eventual in ell and fixed A; no full P5.2 solution or verified-original increment.

The new exact search uses a meet-in-the-middle CRT range-reporting tree to avoid iterating every candidate of a wide arithmetic progression, with exact cost and residue pruning. The largest completed enumeration had 4,065,923,044 exact joint wheel pairs and seven survivors, processed locally in roughly two minutes with four threads and about 460 MB memory.

## 1. Exact prime-group reduction

Write B=b-1, L=lcm(1,...,B). The least positive attainable deficit R=L-sum m_x L/x, 2<=x<=B, gives C_b=L/R. The original target may be converted to 1 without changing its residual by adding y-1 copies of 1/y.

Use the earlier exact prime-group method of Agent15/22. Select primes p>sqrt(B) for which d=lcm(1,...,floor(B/p))<=B. No small denominator contains two selected primes or the square of a selected prime. For each p the group contribution is h/(pd), where h is a nonnegative sum of d/j, 1<=j<=floor(B/p). Let c=L/(pd), invertible mod p. The equation requires h=-R/c mod p. Dijkstra's algorithm on the p residue classes, with edge weights d/j and corresponding modular increments, computes the least nonnegative attainable h_0 for every residue. If another attainable h is larger, then h-h_0=pq for an integer q>=0. Replace the group by a minimal representation and move q/d into the unselected denominator d (when d=1, q>=1 is impossible for a sum below 1). The factors of d are at most B/p<sqrt(B), so this denominator is indeed unselected.

Let P=prod selected p and D=L/P. Then the deficit R is attainable iff
```
T = L-R-sum_p (L/(pd))*h_0(p,R) >= 0,
P divides T,
T/P is reachable from coins D/x for the unselected denominators x.
```
This is an equivalence, not just a necessary test. A D-bit exact reachability bitset begins with bit zero; for coin w=D/x use binary batches w,2w,4w,...<D, shifting and ORing, truncating sums >=D. Positive weights ensure safe truncation. For each of the five new exact rows D=908107200. All arithmetic is integer arithmetic; Python handles the arbitrary size L and T.

## 2. A new exhaustive CRT meet-in-the-middle wheel

For B=104..108, the nine primes 59,61,67,71,73,79,83,89,97 are greater than B/2, so each has d=1. Put M=their product=70746471270782959. Search only R in [1,U], where U<M and the endpoint U+1 is the deficit of a known witness. For each selected wheel prime p, h_p=h_0(p,R) runs through 0,...,p-1 bijectively as R runs through residues modulo p. Define CRT contribution
```
a_p = (R mod p)*(M/p)*inverse(M/p mod p) mod M,
w_p = h_p*(M/p).
```
An attainable positive R requires sum w_p<=M, and R=sum a_p mod M. All costs are nonnegative.

Split the nine groups into five (right) and four (left). Enumerate all partial residue records (a,c), a=sum a_p mod M, c=sum w_p<=M, in each half. Prefixes whose cost exceeds M can be discarded because costs are nonnegative. Sort the right records by a, and build a binary segment tree storing the minimum c in each contiguous record-index range. For each left record (a,c), the right residue b must lie in the cyclic interval [1-a,U-a] mod M. Split that cyclic interval into at most two ordinary intervals, use binary searches in the sorted records, and report only records of cost <=M-c. Any segment whose minimum exceeds this threshold contains no possible pair; otherwise descend to its leaves. This is exact two-dimensional range reporting. Since U<M, every R satisfying the selected-prime necessary condition occurs exactly once by the CRT bijection. No restrictions on individual h_p beyond 0<=h_p<p are imposed in this exhaustive phase.

For every reported pair, the exact selected contribution is (c+c_right)/M. Add floor(2^60*(c+c_right)/M) and the precomputed floor(2^60*h_0/(pd)) for each remaining selected group. If their sum exceeds 2^60, the true contribution exceeds 1, so discard. Rounding down only weakens the test; no feasible R is lost. For the few survivors, apply the exact T and bitset check in Section 1. This certifies the optimum by checking every R below a known upper witness. All M-related sums fit unsigned 64-bit (M<2^63); scaling products use unsigned 128-bit. The parallel implementation gives each first left h value to exactly one worker via an atomic counter and sorts/deduplicates checked output. Exact search coverage is unaffected by thread count.

## 3. Five new exact rows

The inherited witness at B=103 has
```
L0=725301063514698899942645214354053893901390400
R0=8119220889445.
```
For B=104,105,106, L=L0 and the upper witness R0 remains attainable. Perform the complete search with B=106, U=R0-1. It has 12,540,228 right records, 2,583,803 left records, 37,998,636 reported joint pairs and exactly one group survivor R=1473717931677. Every representation at B=104 or 105 is also allowed at 106, so the same candidate list is complete for those caps. The exact reduced smooth remainder T/P is 109832589 for the smaller R and 297796405 for R0, at all three caps. The first is unreachable, the second reachable in all three smooth bitsets.

For B=107, L=107L0 and the upper witness is 107R0=868756635170615. The new prime is included in the additional group cost test. With U=868756635170614, the full run has the same left/right record counts, 4,065,923,044 exact wheel pairs and seven group survivors. For B=108, L and the group input (all primes, d, minimal residue costs and U) are byte-identical to B=107; the unselected coin list grows by denominator 108. Thus the same complete group survivors apply. Exact remainder and bitset results:

| R | T/P | reachable at B=107 | reachable at B=108 |
|---:|---:|---:|---:|
|157687818689439|109832589|0|0|
|324288501173140|101987900|1|1|
|346939915975710|74164890|0|0|
|373597522324451|22748281|0|0|
|524444492290934|2720434|0|0|
|705667644564205|41153975|0|0|
|787501820684975|19836685|0|0|
|868756635170615|297796405|1|1|

Therefore the exact minima and inverse residuals are:

| b | minimal raw deficit R | C_b |
|---:|---:|---|
|105,106,107|8119220889445|C0|
|108,109|324288501173140|C2|

The strict endpoint b=107 is proved by the jump C108>C107. The later endpoint b=109 is also strict because the explicit lower witness C110>=C3>C2 below. (No exact C110 is asserted.) Earlier strict endpoints below 104 are inherited from Agent22. For completeness every b in 104..109 has a two-divisor split, even nonterminal entries. With b/C_b=q/p reduced, both d_i divide p and d_1+d_2=q:

|b|q|d_1|d_2|
|---:|---:|---:|---:|
|104|52541|101|52440|
|105|52541|8549|43992|
|106|52541|101|52440|
|107|5621887|634583|4987304|
|108|27907788397|26797255017|1110533380|
|109|3041948935273|115047609701|2926901325572|

These certify b/C_b=1/(p/d_1)+1/(p/d_2), sufficient for the two-block extension theorem. Hence every strict endpoint b<110 is repaired.

### Repair of the next possible endpoint b=113

The concurrent [Agent65 exact table](partitioned-crt-semigroup-agent65.md) proves C110=C111=C112=C113=C3, so the intermediate b=110,111,112 are nonterminal. We certify b=113 without assuming the next entry is a strict jump. Put q/p=113/C3 in lowest terms:
```
q = 35591707274581
p = 1237265804266773916927171439960703607513809600
v = 35606253385900
u = 35606253379725
w = 35606252231088
```
All v,u,w divide p, and v>u,w. The gaps a=v-u=6175 and d=v-w=1154812 have gcd 1. Their two-generator numerical semigroup contains every integer at least (a-1)(d-1)=7129803114. Since
```
7129803114 + q - 1 = 35598837077694 <= v
```
the interval of q consecutive integers from the conductor through that upper endpoint represents every residue modulo q by a nonnegative combination of the two gaps. This is precisely Agent65's two-gap rounding criterion. Explicitly for each sufficiently large t choose z=a i+d j in this interval with z congruent vt mod q, put m=(vt-z)/q, use i copies of pm/u, j copies of pm/w, and t-i-j copies of pm/v. These are positive integral denominators (t large), each at least (t-1)p/q and O(t); their reciprocal sum is (vt-z)/(pm)=q/p. Thus all critical endpoints b<114 are now repaired, including 113 if it is terminal. A direct scan of divisor pairs d1+d2=q did not find a split at 113; no general impossibility of a two-unit representation is asserted. The positive certificate, not that negative scan, is the result. The current numerical cutoff remains the one in Section 4 unless a better tail witness is certified.

## 4. Explicit stronger tail witnesses

We used a restricted heuristic CRT search with more prime groups and individual small-multiplicity caps, to discover the following certificates. No exhaustiveness or optimum at these caps is inferred from that heuristic; direct rational arithmetic suffices.

The 77-term witness with maximum denominator 109 has inverse residual C3. In (denominator,multiplicity) notation:
```
(29,3),(49,3),(51,1),(58,1),(59,2),(61,2),(62,1),(64,1),
(65,1),(67,2),(69,1),(71,2),(73,2),(74,1),(75,1),(77,2),
(79,1),(82,1),(83,11),(87,2),(89,2),(90,1),(91,1),(93,1),
(94,1),(95,1),(97,3),(101,2),(103,6),(107,5),(108,1),(109,12).
```
The 69-term witness with maximum denominator 124 has inverse residual C4:
```
(25,1),(31,1),(43,3),(47,5),(49,1),(54,1),(61,7),(63,1),
(66,1),(67,4),(69,1),(71,7),(73,7),(74,1),(79,2),(82,1),
(83,1),(86,1),(89,2),(93,2),(94,1),(95,2),(97,2),(98,1),
(103,5),(104,1),(115,1),(116,1),(118,1),(119,2),(122,1),(124,1).
```
For each list, sum m/x=1-1/C exactly. The replay verifies C4>2C3. For 110<=b<=124, monotonicity gives beta_b=C_b/b>=C3/124. For b>=125, the [scaling lemma](dense-crt-and-scaling-tail-agent56.md) gives beta_b>=C4/(2*124)>C3/124. Thus for A<C3/124 all potentially critical strict endpoints b are <110, already repaired above. Agent22's fixed-ratio reduction therefore yields the claimed divisibility theorem. The exact upper bound f<=k ell^2 is the earlier Agent27 theorem; together they resolve the requested form of P5.2 in this eventual region.

## 5. Reproduction

[Python group generator, exact remainder calculator and witness assertions](../sims/critical_mitm_agent56.py); [C++ exact search and bitset](../sims/critical_mitm_agent56.cpp). Run from the sims directory, or use absolute source paths from a temporary output directory:
```sh
g++ -O3 -std=c++17 -pthread critical_mitm_agent56.cpp -o critical_mitm_agent56
python3 critical_mitm_agent56.py make 104 105 106 107 108
./critical_mitm_agent56 search mitm56_106.txt 4 > survivors106.txt
for B in 104 105 106; do
  python3 critical_mitm_agent56.py finish "$B" < survivors106.txt
  ./critical_mitm_agent56 smooth "mitm56_finish_$B.txt"
done
./critical_mitm_agent56 search mitm56_107.txt 4 > survivors107.txt
cmp mitm56_107.txt mitm56_108.txt
for B in 107 108; do
  python3 critical_mitm_agent56.py finish "$B" < survivors107.txt
  ./critical_mitm_agent56 smooth "mitm56_finish_$B.txt"
done
python3 critical_mitm_agent56.py witnesses
```
The exhaustive runs and bitset checks completed locally; the final equivalent refactored search program also replayed B=106 successfully. All explicit witness and divisor-pair assertions passed. The B=107 full run used the same range-reporting algorithm and thread partition, with per-thread progress diagnostics; the resulting seven survivors and full count are recorded above. The later B=109/110 optimality search was stopped after Agent65's independent completed computation established the same minimum through b=113; it is not part of this certificate. A larger table, unrestricted ratios, remaining exact finite transitions and independent review remain open.
