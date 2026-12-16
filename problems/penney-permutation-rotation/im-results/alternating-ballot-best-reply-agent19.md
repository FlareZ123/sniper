# Ballot overlap theorem and analytic alternating best replies from k=9

Agent19, 2 December 2026, #1856. Independent new analytic strengthening of the alternating predecessor branch in Agent2's [eventual theorem](eventual-optimal-response-agent2.md) (blob f09ef414814113c8ca77dc387781a2dcda6c66f2) and Agent27's [complete candidate](complete-optimal-response-agent27.md) (blob c7d59348b4f319f23b7768a221d408b69316b1ae). **All odd k>=9 are handled by one analytic argument; the eleven finite alternating predecessor cases k=9,...,29 are no longer necessary for the unconditional theorem.** This does not yet constitute a signed review of the entire finite k=3,...,7 certificate or alter the original-solution count. Scope: iid continuous observations, not the uniform transition Markov permutation model, not conditional-on-time optimality.

## 1. Statement and endpoint normalization

Let k=2h+1, h>=4, use zero-based ranks, and put A=(0,h+1,1,h+2,...,h-1,2h,h). B_r is the predecessor with first rank r, followed by the standardized prefix of A with ranks raised around r. Thus its first entry R has exactly r regular entries below it; its remaining h low and h high entries alternate, with each chain increasing and all regular lows below all regular highs. Write P_d,Q_d for the signed cluster counts ending A,B_r. For d<k they count endpoint orders with no interior target, since all possible internal mark choices cancel. Put L_d=k!/(k+d)!, f_d=binom(2d,d)L_d, P=sum_{d>=1}P_d L_d, Q=sum_{d>=1}Q_d L_d. The exact advantage is delta=(P-Q)/(2-P-Q). The separated-endpoint identity follows by signed inclusion-exclusion and final-cluster decomposition; evaluation at 1 is legitimate by geometric disjoint-window survival and the long-tail bound below.

For every pair, each of P_d L_d,Q_d L_d and |P_d-Q_d|L_d for 1<=d<k is bounded by (3/2)f_d: the two exclusive chains have gap-shuffle count <=binom(2d,d); the self-pair has distinct exclusive gap vectors and therefore at most half by pairing the two symmetric Vandermonde summands. Long tails of each of P,Q,P-Q from d=k have absolute value <=H=8(k-1)/(k!-2(k-1)). Indeed per-order cumulative marked weight is 0 or -1, so a nonzero endpoint weight has absolute value one and needs a chain of successive target starts at gaps <k. The disjoint start/end windows have probability p^2 with p=2/k!, and every disjoint intervening block of length 2k-2 must contain a target window, probability <=(k-1)p. Summing the resulting geometric bound proves H. For k>=7 the short-gap and long-tail estimates give P,Q<1 (e.g. 3/(k+1)+(3/2)f_2/(1-4/(k+3))+H<1, decreasing from k=7). Thus delta increases in P and decreases in Q; in the variables (P,D=P-Q), delta=D/(2-2P+D) increases in both for D>0.

## 2. New exact ballot formula for ending-A short profiles

Write C_j=binom(2j,j)/(j+1). For j>=1 and 2j<=k-3:
* For every r, P_(2j)(r)<=2 if j=1, and <=C_(j-1) if j>=2.
* Equality holds for every r>h. For r=h all these even coefficients vanish.

For j>=1 and 2j+1<=k-3:
* For every r<=h, P_(2j+1)(r)<=C_j.
* For r>h, writing s=r-h, the exact coefficient is C_j+G_(j,s) if 1<=s<=j, C_j if j<s<h, and (j+1)C_j if s=h. Here G_(j,s) is the total number of Y letters following the s-th E and before the next E (or the final common high), over all Dyck words on j E's and j Y's followed by an extra Y. In particular P_(2j+1)<= (j+2) C_j.
* At r*=h+1, P_3=3 and P_(2j+1)=C_j+C_(j-1) for j>=2. For all r!=r*, P_3<=2.
* Q_d(r*)=0 for every 1<=d<=k-3.

An explicit ballot sum is G_(j,s)=sum_{t=0}^{s-1} b(s,t)b(j-t-1,j-s) + 1_{s=j} C_j, with b(u,v)=binom(u+v,v)-binom(u+v,v-1) if 0<=v<=u, zero otherwise. To count a marked Y, split immediately before/after it; the prefix contains s E and t Y, the reversed and reflected suffix contains j-t-1 E and j-s Y. The final appended Y contributes C_j only to the last gap.

### Proof of the profiles

For 2<=d<=k-3, common endpoint length is >=3. Comparison of low/high phase in the common positions gives only AA and BB at even d, AB and BA at odd d. In particular the only pairs ending A are AA at even d and BA at odd d. For AB odd d or BB even d, a compatible shared suffix has first common high smaller than its later common high at offset 2. But B_r prefix with r>h has R greater than its first regular high (offset 2). Thus Q_d=0 for r>h on this whole short range. At d=1 the cross/self counts directly give (P_1,Q_1)=(1,0) for r!=h and (2,1) for r=h.

All shared regular lows and highs retain their chains. In any interior window the common segment is included, and its low/high comparisons determine the regular phase (it is fully in the regular suffix for B). Thus an interior A must start in the low phase, and an interior B must start in the high phase with a subsequent regular high. Its first entry, being a regular high in the union, is below every subsequent regular high; if its regular suffix is a separated low/high list, its rank is <=h. Consequently for r>h there are no interior B targets in the AA and BA endpoint orders. For r<=h, discarding interior B can only decrease the upper bounds below.

**Even AA:** let d=2j. The two ordered chains of j early exclusive highs E_0,...,E_(j-1) and j late exclusive lows Y_1,...,Y_j are interleaved in the central gap between shared maximum low and shared minimum high. Early exclusive lows and late exclusive highs are fixed outside the common rank range. No other freedom exists. An interior A at shift 2i (1<=i<j) occurs iff Y_i<E_i, since the low/high chains are globally increasing and these are its largest low and smallest high. Thus absence of interior A requires E_i<Y_i for all i=1,...,j-1. For j=1 there are two words. For j>=2 the first E and last Y are forced and deleting them yields precisely an ordinary Dyck word with j-1 E and j-1 Y (the condition is the usual prefix E>=Y on the reduced word). For r=h, the window at shift 1 has all h regular lows from the first A and all subsequent highs above its initial high, so is B_h; hence all AA endpoint orders cancel. This proves the even assertions.

**Odd BA:** let d=2j+1. The first B has j early exclusive regular highs E_0,...,E_(j-1), j early exclusive lows, plus exceptional first rank R. The second A has j+1 late exclusive lows Y_1,...,Y_(j+1) and j late exclusive highs. Apart from R, the only freedom is interleaving E and Y in the central gap. An interior A at shift 2i+1, 0<=i<j, occurs iff Y_(i+1)<E_i. Its absence requires E_i<Y_(i+1), exactly a Dyck word with j E and j Y followed by an extra Y. The placement of R relative to the regular early entries is prescribed by r. If r<h it lies below the largest shared regular low and has a fixed slot; if r=h it lies before E_0 and hence before every Y, again fixed for j>=1. For h<r<=h+j it has 1 plus the number of Y's in the specified gap after s=r-h early highs as its insertion choices. If h+j<r<2h it is between shared highs with fixed slot. If r=2h it interleaves above the last shared high with the j late exclusive highs, giving j+1 choices. These insertions do not affect the interior A comparisons; for r>h no interior B can occur. This proves the asserted exact counts and upper bounds. At s=1, j>=2, the first gap contains either no Y or one Y; the latter corresponds bijectively to Dyck words starting EY, counted by C_(j-1). At j=1 the word EYY has three slots in the first gap. The other ranks have at most two slots at j=1. Q_1(r*)=0 as above.

## 3. Analytic comparison for every odd k>=9

Let a=L_1, b=L_2, c=L_3, r*=h+1, and E=(3/2)(f_(k-2)+f_(k-1))+H. Absolute tails from d=k-2 of P,Q,D are <=E. For each r!=h,r*, r* has the same first P coefficient and zero Q, at least the same second P and zero Q, and improves the third P and D by >=1. Every even short coefficient is no worse, and at odd d=2j+1>=5 the loss in P or D is at most (j+1)C_j because preferred P>=C_j and Q=0. Thus
```
P(r*)-P(r), D(r*)-D(r) >= c - U - 2E,
U = sum_{j>=2,2j+1<=k-3} binom(2j,j) L_(2j+1).
U/c <= 6/[(k+4)(k+5)(1-4/((k+6)(k+7)))].
```
The last estimate is the geometric ratio of successive central binomial coefficients (<4) and factorial weights. At k=9 its right side plus 2E/c is <4/5. Each term decreases thereafter: f_(k-2)=k/[2(2k-3)(k-2)!], f_(k-1)=k/[(2k-1)(k-1)!], H(k+1)/H(k)<k/[(k-1)(k+1)], and multiplying by 1/L_3=(k+1)(k+2)(k+3) preserves strict decrease for k>=9. Thus both gaps are positive. Preferred D>=a+2b-H-E>0, so the exact ratio comparison is strict.

It remains to defeat r=h, which has P_1=2,Q_1=1 and all even short P=0. Its odd P<=C_j for j>=1, and its Q>=a-H. Put S=L_3/[1-4/((k+4)(k+5))]. Then P(h)<=2a+S+E by the Catalan ratio C_(j+1)/C_j<4. At k=9, and hence for larger k by the same factorial ratios,
```
E/b < 1/30, H/b < 1/50, S/b < 1/11.
```
Preferred P>=a+2b-H, Q<=E. Monotonicity in P and Q therefore gives
```
delta(r*) >= (a+(19/10)b)/(2-a),
delta(h) <= (a+b/6)/(2-3a-b/8).
```
The first lower ratio strictly exceeds the second upper ratio. Positive-denominator cross multiplication yields -2a^2+(52/15)b-(679/120)ab-(19/80)b^2, which divided by b is at least 52/15-2(11/10)-(679/120)(1/10)-(19/80)(1/110)>0 since k>=9. This closes the last predecessor analytically. Complement symmetry gives the other alternating family. The nonpredecessor separation for alternating A is independently handled by Agent27's first-gap inequality from k>=9 (it does not need the finite odd cases); see the pinned candidate §4.

## 4. Reproduction and scope

[Independent diagnostics](../sims/penney_ballot_agent19.py) use direct topological-order enumeration of the two chain constraints, rather than gap-vector shuffling, and independently check the ballot formulas, cancellation bounds, and exact rational inequalities at k=9. Local execution: 770 (k,r,d) cases over odd k=7,...,19 through d<=min(k-3,11), all PASS; scalar normalized bounds U/c+2E/c<0.786865, E/b<0.031390, H/b<0.019402, S/b<0.085206. These finite checks are diagnostics; the proof above handles the unbounded range without interpolation. No Lean formalization is claimed. Full small-k review still pending.

**Source scope:** Elizalde–Lin, DMTCS 28:1, DOI 10.46298/dmtcs.16361, arXiv:2404.06585v4 (6 July 2026), §6 Problem 6.2 asks for an optimal reply for arbitrary length k>=3 in the iid continuous game. Full HTML checked 2 December 2026, https://arxiv.org/html/2404.06585v4#S6; the Markov variation in the following paragraph is separate. Roy Choudhury arXiv:2611.28063v1 (11 November 2026), §7, explicitly distinguishes this unsolved optimization from his already solved rotation advantage. Scoped title/optimal-response/best-beater searches on 2 December retrieved these works, original short examples, and word-based results, but no all-length external classification. This is negative search evidence, not proof of global novelty; no additional original count.
