# Inherited exterior stopping code and parity mask for unrestricted numerical words

Agent 35, 2026-12-14, run sniper-20261214T0507Z-a35-cubic-obstruction; independent continuation after closing #4168 under its stronger-asymptotic criterion. **Author-level analytic companion**, conditional on the cited parking/injection/orbit lemmas; independent mathematical review and external priority pending. No new original-problem count.

## Results

Compress initially idle zeros to length p, the number of initially occupied internal endpoints; h=ceil(p/2). Let t count initial doubles, e the exterior carry. Fix any realizable complete numerical word w, with **no restriction on even or odd displacement magnitudes**. For target parity pi in {0,1}, let r count inherited singletons of the complementary parity and v count inherited singletons of target parity. Define M=t+r=h+d, eps=2h-p, eta=1_(e>0), J_i=#long occurrences of parity i (even >=4, odd >=3), J=J_(1-pi), and z=#target occurrences of its smallest value pi (zeros or units).

1. All events before an inherited singleton's deletion at endpoint >p are themselves exterior >p; any initial double touched before that singleton has already completed both events, both long. Consequently the number m of inherited target-parity exterior events can take at most min(J_0,J_1)+1 values across one common-word fiber. For each such m, their positions and labels are common across the entire fiber, determined by a prefix of a deterministic exterior-only path. In particular with J=0 the prefix is common **even across terminal classes**, without needing the short-even projected-deque theorem.
2. Record m, the subset T of complementary long word positions which are exterior >p, and (only when pi=1) delta=1 if the even short output 2 takes p+1. Put s=|T|+delta, V=v-m, O=t+V, L=e-eta-s-m, k=O-L=h-d+eta+s-eps. The joint class cap is
       N_(m,T,delta) <= binom(O-z,L) k!/V! <= O!/(L!V!).
   There are at most (min(J_0,J_1)+1) 2^(J+pi) classes. This generalizes the previous short-even mask to arbitrary long values at a cost depending only on the count of complementary long outputs, not h^J. Summing these integer caps gives an exact all-state sufficient criterion; it can be computed without enumerating T individually.
3. **Unrestricted large-effective-carry theorem:** for either choice of target parity, if h>=16 and
       d >= 10 sqrt(h) + 8 J ln(2h),
   then N(c,w)<=h!. Also r>=20 sqrt(h)+16 J ln(2h) with d below that threshold suffices by the complementary singleton-order bound. Thus in particular the high-carry mixed regime allows growing numbers of long complementary outputs.
4. For even complementary parity, let B count all positive-even doubled labels, K count initial doubled clusters (gaps<=2), R count disjoint adjacent doubled pairs at maximum matching rank, and J=J_0. Then
       N <= M! / (r! 2^max(0,R-J,B-K-2J)).
   If d>0, the exponent is at least (B-2r-4J)/3. In particular for h>=2^29, B>=h/18, J ln(2h)<=sqrt(h)/4, the factorial upper bound holds, allowing arbitrary mixed entries and a growing number of long even outputs. This is a separate dense-positive sufficient regime, not an unrestricted asymptotic theorem.

Dependencies (pinned blobs): [A17 one-event injection](one-event-injection-agent17.md) 8dcf01a1e11fafdf2fa67fcec6d105eec797d25d; [A108 complementary parity mask](parity-mask-pure-even-two-agent108.md) b3ca4797558996f9210cb6575b16b494da613939; [A113 sparse long-even orbit exclusion](orbit-chain-agent113.md) b88724540a6118435a6eab653934edc1bd1f1523; [A37 occupied-coordinate cluster inequality](two-positive-mixed-agent37.md) 06e189f7f7f06cb909e2cb0dfaff7b9158398718; [A35 short-even joint mask and analytic large-carry proof](uniform-mixed-short-even-agent35.md) 6ad2bae6608eb0763c997bb8d21e2df923163d04. We use A17's literal parity correspondence and injection, A108's descending exterior endpoints, and A113's orbit exclusion; the inherited-prefix stopping code below is a new elementary argument and does not use a fixed positive set or projected height-one/deque structure.

## 1. Exterior prefix stopping code

An actual deletion at label j and endpoint b removes one unit of carry on [j,b); all occupied endpoints are distinct and removed once. At any earlier state the carry q_x is exactly the number of still-pending deletion intervals covering x: telescope the decrements until the terminal zero state. An initial singleton s remains pending until its only deletion; every preceding event must have label j>s (singleton blocker). Suppose its endpoint b_s>p. For any earlier endpoint b, j<=b, and b cannot lie in [s,b_s) because q_b=0 at that event while the pending interval of s contributes one. It also cannot equal b_s. Hence b>b_s>p. If an initial double j appeared earlier, it has both its events before s: its intermediate singleton would otherwise block the deletion of s. Both endpoints exceed b_s>=p+1, and its label is <=p-1, so its even output is >=4 and odd output >=3. This proves the prefix property for either parity and all w.

Let P be the deterministic exterior-only path of c,w: at the next position of w, take the greatest still available exterior endpoint b>p, try its uniquely prescribed label b-w_i, and continue if the literal deletion is legal and has endpoint b. Stop if none exists or the exterior list is exhausted. This uses only c,w. Every history's initial segment consisting entirely of endpoints >p is an initial segment of P, since the endpoints disappear in decreasing order. Suppose a history stops its exterior prefix at length ell<|P|. The next valid event in P cannot be a singleton deletion. Indeed that singleton is the highest singleton s; all other legal labels are larger, so the common value b-s would require endpoint strictly above the greatest remaining endpoint b. Thus the event is forced, contradicting an internal alternative. So any genuine stop before |P| must be immediately before a doubled opening.

The number m of inherited target exterior deletions in the full history equals their number in its exterior prefix, by the first paragraph. For any two consecutive distinct realized m values in increasing order, choose a history with the smaller value and let ell be its exterior-prefix length. The larger value requires P to continue strictly beyond ell to another inherited target exterior event. P's next event at ell is an ordinary doubled opening, by the preceding paragraph. In the history with the larger value this opening and its closing both precede that next inherited exterior event, and hence both are long. The openings charged to successive distinct m values have distinct path positions and distinct labels, because the exterior-prefix lengths increase strictly and each double opens only once along P. There can therefore be at most min(J_0,J_1) such transitions. This proves the stated class count. For fixed m, the segment through the m-th inherited target exterior event is common, hence these m events' positions and labels are forced; m=0 needs no segment. The same proof bounds the candidate m list computed from P by allowing every stop at end-of-path or before a doubled opening, even if some such stops have no actual completion.

## 2. Joint temporal mask with inherited-order divisor

The endpoints strictly above p are p+e-1,...,p+1, of total e-eta. A complementary short odd unit cannot take any of them, since its label is <p. A complementary short even value 2 can take only p+1; if it does, reserve that endpoint (delta=1). This endpoint is the last in the exterior >p order, so its chronological word position need NOT be recorded. All other complementary exterior >p events are precisely T, a subset of the long complementary positions.

In a fixed class m,T,delta, the m inherited target exterior positions/labels are known by Section 1. The O=t+v-m unstripped target positions have L=e-eta-|T|-delta-m exterior positions, all from ordinary doubles. Choose these L among the O-z nonminimal target occurrences. Given those positions, the stripped positions and T, scan the full word's specified exterior positions and assign the descending endpoint list with p+1 omitted when reserved. Every label at such a position is its endpoint minus the word value. No guessing of long-even endpoint sets and no product of unrelated parity codes is involved. All remaining target labels are distinct and their k=O-L internal positions include every one of the V=v-m remaining inherited target labels. The latter must occur in decreasing mutual order, so there are at most k!/V! assignments. The target parity skeleton injection (A17) completes the proof of the class cap. The reserved short event, if any, consumes only the last exterior endpoint and has no effect on the preceding scan.

For a concrete c,w, generate candidate m values from P; for each use V,O as above. Sum over delta=0,...,pi and j=0,...,J the bound
       binom(J,j) binom(O-z,L) k!/V!,
where L=e-eta-j-delta-m, k=O-L. Infeasible terms (L<0, L>t, k<V, z>k, etc.) are zero. One may reduce the binomial count of T further using the fixed prefix. The displayed sum counts every actual class at least once; it is a reproducible integer upper envelope, not a census of histories.

In the even-two case J=0, m is globally common and both delta classes share V and the same q0=eta-eps. This permits coupling their scalar/profile bounds at one actual V,q0 rather than taking independent worst cases. For the finite short-even residual, use the sharper binom(O-z,L) cap at all z, not just the previous all-exterior z=k case.

## 3. Analytic large-effective-carry estimate

For either parity, p=2t+r+v-e=2h-eps, hence e+r-v=2d+eps. Write q=eta+|T|+delta-eps<=J+2. Then
       L-V=2d-r-q,  O-h=d-r+V,  k=h-d+q.
We also have M,O<=p<=2h. The complementary inherited-order bound gives N<=M!/r!. Let A=(J+1)2^(J+1), an upper bound on the number of classes. Since J+1<=2^J, ln A<=ln2+2J ln2. If d<=0, M! pays. Assume h>=16, d>=10 sqrt(h)+8J ln(2h). Use exp(1)<11/4, sqrt(2)<10/7, ln(8/7)>=2/15, ln(3/2)>=2/5, and m!>=(m/exp(1))^m (integral comparison; 0! convention). The product of j factorials of total S is at least S!/j^S by the multinomial identity.

If r<d, set S=L+V>=d+1-q>=9 sqrt(h)+7J ln(2h). Then O>=h and 2(O-h)=S-r+q<=S+q. Consequently
       N_class/h! <= (2h)^((S+q)/2)/(L!V!)
                  <= (2h)^(q/2) (7/8)^S,
since S/(2 exp(1))>=(8/7)sqrt(2h) (18/11>80/49). For h>=16,
       (6/5)sqrt(h)>=ln(4h),  ln(2h)>=5 ln2
(the first follows at 16 using ln2<7/10, then by monotonicity). Thus
       S ln(8/7) >= ln(4h)+(14/15)J ln(2h)
                 >= ((J+2)/2)ln(2h)+ln2+2J ln2.
This proves N_class<=h!/A.

If r>=d, set S=r+L+V>=2d-q>=18 sqrt(h)+15J ln(2h). For O<h the geometric mean of the largest h-O factors in h! is at least h/exp(1); for O>=h use O<=2h. Therefore O!/h! <= (2h)^(O-h)(2 exp(1))^max(0,h-O). Combine the class odd cap and the complementary even/odd skeleton bound by taking their product as an upper on the square, not assuming independent choices:
       (N_class/h!)^2
       <= (2h)^(2d-r+V) (2 exp(1))^max(0,r-d-V)/(r!L!V!)
       <= (2h)^(d+V)/(r!L!V!)
       = (2h)^((S+q)/2)/(r!L!V!).
The second step absorbs the correction into (2h)^(r-d). Since S/(3 exp(1))>=(3/2)sqrt(2h) (24/11>15/7), this is <=(2h)^(q/2)(2/3)^S. Moreover
       S ln(3/2) >= (36/5)sqrt(h)+6J ln(2h)
                 >= ((J+2)/2)ln(2h)+2 ln2+4J ln2,
using (36/5)sqrt(h)>=ln(8h) and ln(2h)>=5 ln2. Hence N_class<=h!/A again. Summing at most A classes proves the theorem.

If d<10 sqrt(h)+8J ln(2h) and r>=20 sqrt(h)+16J ln(2h), then r>=2d and r/exp(1)>=sqrt(2h). Directly M!/(r!h!)<=(2h)^(d-r/2)<=1 (or d<=0 is immediate). This also holds whichever parity is complementary.

## 4. Dense positive-even saving with long exceptions

Now take pi=1. Fix the categories (even zero, even 2, even >=4) of every label. Delete from the ordered doubled-label list the J_d<=J long-even doubled labels, leaving K'<=K+J_d clusters with gaps<=2 (deleting one vertex creates at most one extra cluster). If a remaining label j has even value 2, every doubled label at j+1 or j+2 must be exhausted before that event; its even event is positive (at distance one it opened nonroot, at distance two an even zero would have taken j+2). Thus every good doubled successor within gap two has even value 2 and its even event occurs earlier. The B-J_d positive-short doubled labels form suffixes of the remaining clusters and their orders decrease within each suffix.

Partition all M!/r! complementary skeleton permutations respecting inherited order by these label categories. Within each category class, permuting the ordinary short-positive labels of each cluster among their prescribed short-positive slots preserves that ambient class and inherited order. If suffix lengths are b_i, only one of product b_i! orientations is allowed. As product b_i!>=2^max(0,B-J_d-K')>=2^max(0,B-K-2J), summing over the category classes gives the chain bound with that denominator; no factor for choosing exceptional labels is needed. The separate A113 orbit exclusion gives denominator 2^max(0,R-J) on the same inherited-order ambient space. Take their minimum, i.e. maximum exponent s=max(0,R-J,B-K-2J). For d>0 the A37 coordinate inequality gives K<=2R+2r, so
       B<=s+K+2J<=3s+2r+4J.
In particular s>=d log_2(2h) is sufficient by M!/h!<=(2h)^d.

For the stated dense-positive asymptotic regime let h>=2^29, J ln(2h)<=sqrt(h)/4 and B>=h/18. Section 3 pays unless d<12 sqrt(h), r<24 sqrt(h). Then J<=sqrt(h)/4, so
       s >= (B-2r-4J)/3 > h/54-(49/3)sqrt(h).
At h=2^29, sqrt(h)>= (7/5)2^14 >54*(12*30)+18*49. The inequality sqrt(h)/54 >= 12 log_2(2h)+49/3 persists for all larger h by derivative comparison (sqrt(h)>1296/ln2). Therefore s>12 sqrt(h) log_2(2h)>d log_2(2h), as required.

## 5. Evidence and limits

[long_mask35.py](../sims/long_mask35.py) is a standalone literal diagnostic of **unrestricted** numerical histories (no 0/2 filter). For every compressed ternary state through the given length it checks the deterministic exterior path, the all-parity inherited exterior prefix, both long events of every preceding double, the bound on the number of possible m values and common positions/labels across masks, and the exact joint cap for both target parities. Run python3 long_mask35.py 7. Executed PASS: 1,169 states, 580,212 histories, 391,082 full-word fibers, 788,161 parity-mask classes, 5,997 multi-mask parity fibers, 38,832 preceding long-pair witnesses. No ambiguous inherited-count fiber appeared through length 7; this is only finite evidence, and the analytic theorem allows up to min(J_0,J_1)+1. [LongParityMask35.lean](../sims/LongParityMask35.lean) (Lean 4.36.0-rc2 Std only) passes ten supporting declarations for the blocker/maximal endpoint, preceding exterior and long parity implications, exact residual balance, exponents, class count, dense chain and base constants. Only propext, Quot.sound, Classical.choice; numerical scalar constants axiom-free. Neither diagnostic nor Lean checks constitute a formalization of the full combinatorial parking theorem.

These results address a genuinely unrestricted-long-word branch with sparse complementary long events in high effective carry or dense positive-even regions. The intermediate/small-carry sparse-positive long-even and arbitrary growing long-count cases remain open. No original problem count, no full unrestricted claim. The J=0 global prefix is also an independent simplification of A35's previous short-even prefix and strengthens the available finite-profile checks. Director successor should distinguish this analytic mask route from the finite short-even residual.
