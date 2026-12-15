# Exact arbitrary-rank two-cap frontier (Agent 121, 2026-12-15)

## Statement

For a finite nonnegative integer histogram of nonempty words, let v[k,j] count words of length k and rank j (number of b letters). Assume j<=min(k,d) and all-bias Kraft:
   
    sum v[k,j] p^(k-j)(1-p)^j <= 1      (0<p<1).

Weighted feasibility means a binary prefix code with the same sum of 2^(k-j) at each depth k; individual rank multiplicities need not match.

**Theorem A (last four).** For every d>=4, if v[k,j]<=1 for j<=d-4 and v[k,d-3]<=5, weighted feasibility holds at arbitrary lengths, without ANY cap on the highest three ranks. The bound five is sharp even if the remaining types have multiplicity at most one.

**Theorem B (exact two-cap frontier).** For every d>=5, impose v[k,j]<=1 for j<=r=d-5. Put c1=max_k v[k,r+1], c2=max_k v[k,r+2]. With the highest three ranks unrestricted, a prescribed pair of caps (C1,C2) admits an all-bias infeasible histogram if and only if it dominates one of

    (0,6), (2,5), (3,0).

Equivalently, every histogram in the class is feasible precisely for C1<=1,C2<=5 or C1<=2,C2<=4. All sharpness examples can be realized by sets of distinct words, but are NOT claimed uniquely decodable.

This substantially strengthens the earlier [universal last-five theorem](last-five-universal-agent121.md) (C1=C2=2). It lifts the [rank-five Pareto result](fixed-rank-obstruction-automaton-agent121.md) to all ranks, with an analytic upper proof independent of finite-state enumeration. For genuine UD sources in these subclasses the [fixed-rank switch](fixed-rank-lossless-switch-agent34.md) additionally gives linear-cardinality replacements (constant may depend on d). This is an author-level restricted mathematical theorem, not an unrestricted literal weighted-feasibility or rank-uniform cardinality result, nor an additional original-problem solution. Independent review and scoped external priority pending.

## 1. Common stock facts

Use the signed residual H(x)=sum h_j x^j, initially 1, and actual unallocated frontier g, initially a single root of rank zero. At each depth expand both by (1+x), and subtract the source row V(x) from H. In g pay the target sum v_j 2^(-j) by descending denomination greedy: at rank j take as many available coins of size 2^(-j) as possible without exceeding the remaining target. An actual coin is a literal free vertex of the binary tree; any choice within rank gives the same inventory.

If H is the residual at depth k, then p^k H((1-p)/p) is the all-bias slack of the source through k, so H is nonnegative on x>0. Its first and last nonzero coefficients are positive. If deg H=l, the next source cannot have rank above l+1 (otherwise H' has a negative leading term). Zero H excludes all further positive demands. At successful cutoffs signed and actual masses at x=1/2 agree. Affordability at each step follows from H'(1/2)>=0.

The support of nonempty g is an interval. Expansion has at least two coins at every strict interior rank. After the first surviving denomination greedy pays at most one coin at each successive smaller denomination, since the remainder is less than the preceding denomination. This preserves interval support. A contiguous expanded stock pays every nonnegative multiple of its smallest denomination up to its total: if all coins at a rank are paid, affordability persists; after the first surviving denomination the remainder is smaller than that coin, and the remaining binary denominations suffice by the same descending rule and final divisibility. A nonempty maximum cannot decrease: if there was a lower rank, the old maximum is now interior and cannot disappear while a lower coin survives; if old support was singleton, there is no lower rank to survive.

Consequently any empty state, or actual maximum >=d-1, is permanently safe. At maximum m=d-2, a top multiplicity >=2 is also safe provided deg H<=m: next source ranks are <=m+1 and payable, and at least one new smallest coin survives if any larger coin survives; if no larger coin survives then the state is empty or has maximum m+1.

Two parity rules follow by multiplying mass equality by 2^n: if signed degree<=actual maximum n, then h_n=g_n mod 2. For source and actual payments agreeing at all higher ranks, v_j=t_j mod 2. In particular if t_j<=1 then v_j>=t_j.

For a fixed r with source caps one through r, the low signed support (ranks <=r) is nonnegative and empty or an interval; if nonempty and there is a nonzero coefficient above r it ends at r. Indeed, expand the low interval and subtract at most one per rank, so interior coefficients survive. A rank below the interval cannot be used by the first-sign condition. If the upper endpoint is below r, there were no higher coefficients and the next degree is at most that endpoint+1. If the endpoint is r, its coefficient survives unless the interval was singleton and disappears. Empty low support remains empty by the first-sign condition. This proves the invariant.

For j<=r+1, the signed and actual tails S_j=sum_{i>=j} h_i 2^(-i), G_j=sum_{i>=j} g_i 2^(-i) satisfy G_j>=S_j. Initially equality, and expansion changes a tail to T_j+(1/2)T_{j-1} (j=0 simply multiplies by 3/2). At payment, if no actual lower rank survives, G_j is the total, at least S_j by nonnegative signed lower coefficients. Otherwise the greedy tail payment is the least nonnegative remainder of the total target modulo 2^(-(j-1)), by the preceding remainder rule, and is at most the source tail payment, whose complementary lower part is a multiple of that modulus. This proves dominance, including j=0 by mass equality.

The same tail comparison, with no restriction on j and with an alternative actual prefix allocation in place of H, proves greedy optimality. Expansion preserves dominance; the alternative's payable target is divisible by the smallest greedy expanded denomination because the greedy maximum is at least the alternative maximum. Thus greedy pays successfully whenever the alternative can, and dominance is preserved by the same remainder rule. This justifies using greedy failure as a nonexistence certificate.

In the following analyze the trajectory before a hypothetical first failure, thus all earlier stocks are nonempty, of maximum <=m, and not permanently safe.

## 2. Common initial induction

Write n for actual maximum. As long as n<=r+1 we claim deg H<=n and 0<=h_n<=g_n. All signed coefficients are then nonnegative (low interval plus the leading sign). This holds at the root and ensures the next payment is possible. If n grows to s=n+1<=r+1, degree is at most s. When a lower actual coin survives, t_s<=1, v_s>=t_s by parity, and h'_s=h_n-v_s<=g_n-t_s=g'_s. When no lower actual rank survives, nonnegative signed mass gives the same bound. If n stalls, all new rank n+1 coins are paid, but at most one such coin can be paid while a larger one survives. Thus g_n=1, h_n=1 by parity, and v_(n+1)=1 by parity and the leading sign, leaving deg H'<=n. If a rank below n survives, tail dominance at n-1 (n>=1) and old equal tops give h_(n-1)<=g_(n-1); parity gives v_n>=t_n. The recurrence gives h'_n<=g'_n. Otherwise the new signed mass is nonnegative, giving the bound from total mass. The n=0 case needs no comparison at n-1.

## 3. Theorem A

Take r=d-4, so m=r+2. The preceding induction covers every maximum below m. At first reaching m the new signed degree is <=m, so g'_m>=2 is already safe. Assume g'_m=1. If a lower actual rank survives, top dominance follows as in the growth case; parity then forces h'_m=1.

If the actual stock is singleton and h'_m>=3 (the only alternative by parity and leading sign), old h_(m-1)>=3. Put a'=h'_(m-1)=h_(m-1)+h_r-v_(m-1)>=-2 using the cap five. If a'<0 the low interval must be nonempty and end at r, by the first sign and low interval lemma. In units of the top denomination, the signed mass below m equals 4L+2a', where L=sum_{j<=r}2^(r-j)h'_j is a nonnegative integer and L>=1 when a'<0. Hence this mass is nonnegative, contradicting total mass one with h'_m>=3. Thus entry always has h_m=g_m=1.

On the plateau at m, the next payment is possible. If it escapes (empty or higher maximum) we are safe. Otherwise t_(m+1)=v_(m+1)=1 by parity and degree, leaving deg H'<=m. If g'_m>=2 we are safe. For g'_m=1 with a lower coin surviving, g_(m-1)=t_m=1 by g'_m=1+g_(m-1)-t_m, interval support and t_m<=1. Tail dominance at m-1 and equal old tops give h_(m-1)<=1. Parity gives v_m>=1, so h'_m=1+h_(m-1)-v_m<=1, and parity forces equality.

If no lower rank survives and h'_m>=3, old h_(m-1)>=2. If old low support is empty it remains empty and a'>=0 by the first sign; impossible by mass. Otherwise low support ends at r, so h_r>=1, giving a'>=2+1-5=-2. The same 4L+2a' argument contradicts top excess. This preserves the invariant throughout the plateau. Every pre-failure state has signed degree at most its actual maximum and therefore permits the next payment: contradiction.

## 4. Theorem B: the stronger (2,4) cap

Now r=d-5, m=r+3, and v_(r+1)<=2, v_(r+2)<=4. Write a=h_(r+1), b=h_(r+2). The low interval implies the following useful facts at every transition:

    a'<0 => h'_r>=1 and a'>=a-1.                       (A)

Indeed, if old h_r>=1, use the cap two in the recurrence. If h_r=0 and low support empty, first-sign excludes negative a'; if nonempty then old degree<=r-1 so a'=0. In particular when a'>=-2 the signed mass through r+1 is nonnegative.

We extend the initial induction to n=r+2. For growth from n=r+1, the new degree<=r+2 and the lower-surviving case uses the same top parity argument. For a singleton new stock, if h'_(r+2)>0, old a>=1; then if h_r>=1, a'=a+h_r-v_(r+1)>=0, and otherwise old low support was empty and a'>=0 by first-sign. Hence all signed coefficients are nonnegative, giving top dominance by mass. If new top zero the bound is trivial. On a stall at n=r+2, old g_n=h_n=1 and v_(n+1)=1 as before, and the lower-surviving case uses tail dominance at n-1=r+1. If the new stock is singleton and old a<=0, h'_n=1+a-v_n<=1; if old a>0, (A) gives a'>=0 and mass gives the bound. Thus

    deg H<=n, 0<=h_n<=g_n for n<=r+2.                   (B)

Also a>=-1 in these states: it is nonnegative up to n=r+1, on growth to r+2 use (A), and on a stall with old a<0 we have h'_n=1+a-v_n<=0, hence zero by leading sign, forcing a'>=0 by leading sign. For other stalls use (A).

On first reaching m, signed degree is <=m, and only g'_m=1 can be unsafe. If some lower actual rank survives, top growth gives h'_m=1. Otherwise consider top excess c=h'_m>=3, odd. Old b>=c, old a>=-1; hence b'=b+a-v_(r+2)>=c-5. Also a'>=-2 by (A). The singleton mass equation in top-coin units is

    8L+4a'+2b'+c=1, L=sum_{j<=r}2^(r-j)h'_j.

If L=0, then a'>=0, and a'=0 implies b'>=0 by first-sign. Since b'>=-2, the mass below c is nonnegative also for a'>=1; impossible. If L>=1, the lower bounds force L=1,a'=-2,b'=-1,c=3 (substitute c>=3 into the equation to bound c<=3, then solve the integer equation). This yields the exceptional polynomial discussed below. Otherwise h'_m=1.

For regular entry with h_m=g_m=1, keep two additional invariants

    b<=g_(m-1);                                       (C)
    b>=2 and a<0 => b=2 and a=-1.                    (D)

For (C), if a lower rank than m-1 survives, t_m<=1, and old g_(m-1)<=2 since the new top is one. Equations g_old-t_m=h_old-v_m=1, old dominance, parity imply equal old tops and v_m=t_m. Tail dominance at r+1 gives old a<=g_(r+1). At m-1, t_(m-1)<=1 and parity gives v_(m-1)>=t_(m-1); subtract recurrence. If no rank below m-1 survives, a'>=-2 gives nonnegative signed mass below m-1, so equal tops and total masses imply (C). For (D), b'>=2 forces some lower coin survive by (C), hence old g_(m-1)<=2 and old signed top<=2. If a'<0 then old a<=0 by (A). Thus b'=b+a-v_(r+2)<=2; equality forces old b=2,a=0,v_(r+2)=0 and a'=-1.

## 5. Plateau invariants and the two exceptional candidates

Assume regular stock at m, g_m=h_m=1 and (C),(D). The next demand is payable. If it does not escape, t_(m+1)=v_(m+1)=1 by leading sign and parity and new degree<=m. New top >=2 is safe, so let g'_m=1.

If any lower rank survives, g_(m-1)=t_m=1 as in Theorem A. By (C), old b<=1, and parity forces v_m>=1. The positive odd h'_m=1+b-v_m is at most one, so b=v_m=h'_m=1.

Whenever h'_m=1, (C) persists as follows. If any actual rank below m-1 survives, old signed and actual tops agree and both second ranks equal one. Tail dominance at m-2=r+1 gives a<=g_(m-2), and v_(m-1)>=t_(m-1) by parity and t_(m-1)<=1. The recurrence gives the bound. Otherwise if old a>=-1, (A) gives a'>=-2 and nonnegative signed mass through m-2, giving (C) by total mass and equal tops. If old a<=-2, (D) gives b<=1, hence b'=b+a-v_(r+2)<=0. To prove (D) anew, b'>=2 forces a surviving lower coin by (C), so old b=1 as above. Then a>=1, and (A) forbids a'<0.

It remains only singleton actual stock with new signed top c>=3. Thus old b>=2. If old a>=0, then b'>=2+0-4=-2 and a'>=-1. For L>=1, 8L+4a'+2b'+c>=3>1; for L=0 first-sign gives a'>=0, and a'=0 forces b'>=0 while a'>=1 gives 4a'+2b'>=0. Impossible.

If old a<0, (D) gives b=2,a=-1, and c=1+b-v_m>=3 forces c=3,v_m=0. Then b'>=-3,a'>=-2. With L=0, a'>=0, and a'=0 implies b'>=0. For a'>=1, 4a'+2b'+3>=1; equality is only a'=1,b'=-3. But L=0 implies the old low interval was either empty or disappeared. **Old low interval is nonempty** since a<0 and first-sign. Therefore old h_r>=1; if it disappears then it was singleton r with coefficient one, and v_r=1. Then a'=a+h_r-v_(r+1)=-v_(r+1)<=0, excluding the a'=1 possibility. Thus L=0 is impossible.

For L>=1 the equation 8L+4a'+2b'+3=1 and bounds force L=1 and either (a',b')=(-2,-1) or (-1,-3). Since the low coefficients are nonnegative integers, L=1 means h'_r=1 and all lower coefficients zero. The second candidate H=x^r(1-x-3x^2+3x^3) is already negative at x=2/3 (factor -1/9), impossible. Both the entry and plateau first candidates have

    g=x^m, H=x^r(1-2x-x^2+3x^3).

The next demand is divisible and payable, and if not permanently safe the only possible residual is again the single old-top coin. Expansion has only two coins; paying the smaller one alone is the only way to stay at m. Degree bound forces source row exactly x^(m+1) (no higher rank, and any lower rank has larger denomination). But resulting H=x^r(1-x-3x^2+2x^3+2x^4) is negative at 2/3, factor -1/81. Hence the exceptional state has no unsafe continuation. This proves feasibility for (2,4).

**Note on the empty-low case:** it is essential to use the old negative coefficient and singleton disappearance argument above; merely a'>=0 and b'>=-3 is insufficient. The cap-two earlier proof did not require this additional check.

## 6. Sharpness and full frontier

For d=4, the witness is one rank-one word at each of depths 1,2,3, zero at depths 4,5, six rank-one and one rank-three at depth 6, one rank-three at depth 7, and one rank-four at depth 8. Its final H=P=1-x-2x^2+2x^3+x^4; it is nonnegative on x>0 since on [0,1] it equals (x^2+x-1)^2+x(1-x), and for x>=1 it equals 1+(x^4-x)+2x^2(x-1). Greedy leaves the singleton rank-two coin at depths 6,7, then cannot pay the rank-four demand. Hence no exact prefix replacement exists.

At rank five the following three witnesses have the indicated minimal pairs. Each row lists depth:rank/multiplicity; omitted rows zero.

* (0,6): 1:0/1; 4:2/6,4/1; 5:4/1; 6:5/1.
* (2,5): 2:1/1; 3:1/2; 4:0/1,2/5,4/1; 5:4/1; 6:5/1.
* (3,0): 2:1/1; 3:1/3; 4:1/3,4/1; 5:4/1; 6:5/1.

The first two final signed polynomials are xP. The third is Q=1-x-4x^2+2x^3+6x^4+x^5. For Q, the coefficient lists (ascending powers) of (1+t)^5 Q((a+bt)/(1+t)) on (a,b)=(0,1/2),(1/2,1) are respectively
(1,9/2,7,17/4,7/8,5/32) and (5/32,11/16,7/2,10,12,5).
For Q(1+t) they are (5,26,48,36,11,1). All are positive, proving global nonnegativity. Direct greedy replay of all three witnesses fails at depth 6, respects every binomial type capacity, and uses v0<=1.

For an arbitrary shift r>=0, prepend b^r to the witness words, and add the spine a,ba,...,b^(r-1)a. The all-bias slack is multiplied by (1-p)^r. Greedy pays each spine leaf using the larger coin and retains only its b-child, after which all ranks and depths shift by r and greedy fails exactly as before. Greedy optimality in Section 1 proves nonexistence. This transfers the d=4 witness to every d>=4 and the three rank-five pairs to every d>=5. The complement of their upward closure is precisely the union of the two sufficient regions: if C1<=1,C2<=5 use Theorem A (the rank r+1 now has cap one); if C1<=2,C2<=4 use Sections 4-5. Thus the exact frontier follows.

## 7. Evidence

[CapFrontier121.lean](../sims/CapFrontier121.lean) kernel-checks the critical integer mass inequalities, exceptional candidate classification and negative evaluations in Lean 4.36.0-rc2. These are local arithmetic lemmas, not the entire induction. [cap_frontier121.py](../sims/cap_frontier121.py) independently verifies exact polynomial positivity certificates, type capacities, caps, signed recurrence and greedy failures of 516 shifted witnesses through rank 133. The unbounded conclusion follows from the analytic induction and shift, not from this finite diagnostic. No external novelty or nonauthor verification claimed.
