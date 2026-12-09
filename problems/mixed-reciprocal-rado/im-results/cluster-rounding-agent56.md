# Near-harmonic cluster and local-congruence exclusions (Agent 56)

2026-12-04. Complementary work on P5.2, not a claim on issue #3209. Builds on Agent54's [finite extension, §4](finite-nonintegral-extension-agent54.md) and [rounding obstruction](harmonic-rounding-mitm-agent54.md), whose inputs are used as stated. All new exclusions below are author-level exact arithmetic, not a resolution of P5.2 or of any of the three exact thresholds.

## Result

Let X*(t,r/D) be the largest possible minimum denominator of t positive integer unit fractions summing to r/D, with gcd(r,D)=1. In each row, let U be Agent54's prior unrestricted cap. The exact necessary-condition algorithm below excludes **all** representations with minimum at least X=U-10000, not merely two- or three-denominator representations. Consequently:

|ell,b|t|r,D|New unrestricted X* cap|New floor(X*/b) cap|Known lower floor(X*/b)|Unresolved width|
|---|---:|---|---:|---:|---:|---:|
|39,39|14|131,58075341924600|6206524991345|159141666444|159141369566|296878|
|40,39|15|131,58075341924600|6649848174714|170508927556|170507929084|998472|
|40,40|14|227,381637961218800|23537142797258|588428569931|588426678306|1891625|

In the previously certified c=0 strips, the normalized mixed reciprocal Rado value is b-1 up to the exact threshold floor(X*/b), and b thereafter. Hence each cap proves an additional interval of upper-plateau values. The rest of the exact threshold remains unresolved; divisibility results for other arities are unchanged. Independent review and external priority are pending.

## 1. Integral arithmetic-sum lock and a dominant outlier

Write H=tD/r. If each denominator z_i>=X>(t-1)H/t, their arithmetic sum is at least tH and at most
```
(t-1)X + H X/(tX-(t-1)H).
```
The latter bound follows by maximizing the convex sum of inverses of the reciprocals, with each reciprocal at most 1/X and fixed sum t/H; a maximizing vertex has t-1 coordinates equal to 1/X. These hypotheses are checked by exact rational arithmetic for each row. At X=U-10000, the upper bound is strictly below B+1, B=ceil(tH), so integrality forces sum z_i=B.

Write z_i=X+u_i, u_i nonnegative integers of sum S=B-tX. If every u_i<=ceil(S/2), the convex reciprocal sum is maximized at (ceil(S/2),floor(S/2),0,...,0), by transferring units toward larger coordinates. The checker verifies this value is strictly less than r/D. Thus there is exactly one dominant outlier z=X+S-R; the other n=t-1 offsets sum to R<S/2. Their largest possible reciprocal sum is (n-1)/X+1/(X+R) and their smallest is obtained by offsets as equal as possible, q=floor(R/n), v=R mod n:
```
(n-v)/(X+q) + v/(X+q+1).
```
These extrema again follow by integer pair transfers and convexity. Adding 1/z to the first is decreasing for 0<=R<=floor(S/2), as is adding 1/z to the second: each increment of R transfers one unit from the dominant outlier to a smallest cluster offset, which reduces the sum of reciprocals. Hence exact binary searches give an interval [Rmin,Rmax] containing every possible R. No enumeration of arbitrary partitions of S is required.

## 2. Integer moment interval and smaller candidate window

Fix R,z. Put rho=rr/dd=r/D-1/z in reduced terms and write the other denominators as X+u_j. The exact identity
```
V = X^2 rho - n X + R = sum u_j^2/(X+u_j)
```
follows by expanding X^2/(X+u)=X-u+u^2/(X+u). For M=sum u_j^2, if all u_j lie in [l,h], then (X+l)V<=M<=(X+h)V. Initially [l,h]=[0,R]. Also M>=minsq(n,R), M<=R^2, and M is an integer congruent to R modulo 2. Here minsq(c,s) is the sum of squares of c nonnegative integers as equal as possible with sum s, calculated using divmod; maximum is s^2. The checker rounds each bound inward (including parity).

Every occurring offset u must satisfy u^2+minsq(n-1,R-u)<=M_upper. This is a discrete convex function, minimized at floor(R/n) or ceil(R/n), so binary search gives a new interval. Recompute the moment bounds with that interval and repeat until stable. For any partial specification with c chosen terms, sum s and square sum v, remaining terms require c<=n, s<=R, and the interval [v+minsq(n-c,R-s), v+(R-s)^2] must meet the moment interval (if no terms remain, require s=R and v in the interval). These are necessary conditions only, never used to assert feasibility.

## 3. Large prime powers and shared-prime cut

Let W=h-l. Any two distinct candidate small denominators differ by at most W. Let p be prime and j=floor(log_p W), with j=0 when W=0. If p^e divides dd, e>j, some small denominator w must be divisible by p^e; at most one candidate w exists in [X+l,X+h]. All others have p-valuation <=j. Writing f=v_p(w)>=e and m its multiplicity, reduction of the reciprocal equation after multiplying by p^f gives
```
m (w/p^f)^(-1) = rr p^(f-e) (dd/p^e)^(-1) mod p^(f-j).
```
All inverses are of p-units. If there is no such denominator or no allowed m in 1..n satisfying the congruence and moment interval, reject this R. Multiple mandatory requirements on one offset are intersected. Conversely if w has valuation f>j but dd has valuation <=j, its multiplicity must be divisible by p^(f-j). Zero multiplicity is allowed unless the offset is mandatory.

A uniform prefilter uses W=Rmax, D and the unknown outlier. For every candidate w with f=v_p(w), let h'=f-floor(log_p n). If h'>max(v_p(D),floor(log_p Rmax)), then the outlier must be divisible by p^h'. Otherwise all other distinct denominators and D have p-exponent at most h'-1 and the reciprocal equation forces p^(f-h'+1)|m>0, impossible since p^(f-h'+1)>n. Group candidates by the product of these required prime powers; only groups whose requirement divides z are enumerated.

For completeness, rederive the prior shared-prime cut in the form needed for pruning. For all m copies of a distinct denominator w, let G=gcd(w,lcm(other distinct denominators)), E=lcm(D,G)/D. The reduced denominator of m/w divides both w and lcm(D,lcm(other distinct denominators)), so divides lcm(D,G). Thus E D m/w is integral. From all denominators >=X and the total r/D,
```
-(t-m)r(H-X)/(tX) <= D m/w - mr/t <= m r(H-X)/(tX).
```
If E(t-1)r(H-X)/X<1, the integer E D m/w is within strictly less than 1/t of E mr/t. Since the latter is rational with denominator dividing t, it must equal it, giving w=H, impossible as H is nonintegral. Every distinct denominator therefore needs E>=ceil(X/((t-1)r(H-X))). This is also a lower bound on w/gcd(w,D). For each candidate w or outlier, replace the lcm of actual other values by the lcm of all still-possible other values (an upper bound on the shared exponent at every prime); reject w if even this overestimate of E is too small. This step uses distinct values, not separate occurrences, so it remains valid at any multiplicity.

## 4. Iterative local congruence support

Factor the finite small and outlier ranges exactly by segmented prime division through sqrt(max denominator); after division, any remaining factor >1 is prime. Factor dd from the factorization of D*z, since dd divides it. For each prime p, let e be the greatest exponent over all still-possible small denominators and d=v_p(dd); d>e rejects. Let h be the greatest smaller exponent (0 if none). The top group comprises those small values w with exponent e. The reciprocal equation implies
```
sum_{top} m_w (w/p^e)^(-1) =
  rr p^(e-d) (dd/p^d)^(-1) mod p^(e-h), if d>h;
  0 mod p^(e-h), otherwise.
```
Enumerate local multiplicities for this group, requiring each chosen partial specification to pass the count, first-moment and second-moment necessities. The last coefficient is a unit, so its possible multiplicities are obtained by solving one congruence. Any multiplicity absent from every locally admissible tuple can be removed. If zero has no support, the value is mandatory. A group of more than 8 values or a recursive search exceeding 50,000 calls is skipped without removing anything. The algorithm is therefore safe even with these performance limits. A mandatory set whose summed minimum count or offset cost is excessive is impossible.

Repeat the shared-prime and congruence pruning until stable. Using any stale overestimate of the remaining supports only weakens a pruning step, and no removal is undone. Finally a bitset DP checks attainable total offset R using exactly n terms among remaining multiplicity sets, allowing zero only for optional values. A survivor would be inconclusive, not a proof of feasibility. Since every step is a necessary condition, rejecting every R proves the claimed unrestricted exclusion.

## 5. Reproduction

[Exact Python replay](../sims/cluster_rounding_agent56.py), standard library only. Run from this directory or pass its path:
```sh
python3 ../sims/cluster_rounding_agent56.py 0 10000 4 1 0
python3 ../sims/cluster_rounding_agent56.py 1 10000 4 1 0
python3 ../sims/cluster_rounding_agent56.py 2 10000 4 1 0
```
Use a single job if desired. All arithmetic tests use integer arithmetic or Fraction, not floating-point. Additional PARTS/PART parameters partition the analytically admissible R interval; every part must pass to claim a larger exclusion. Run with asserts enabled (not python -O).

Exact local results (intervals inclusive):

|case|S|Rmin..Rmax|missing prime power|multiplicity residue|second moment|outlier cut|missing after arc|local contradiction|survivors|
|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
|0|1397657|130002..136899|5707|466|3|121|310|291|0|
|1|2058932|140005..145135|4212|379|1|81|234|224|0|
|2|2595576|130002..133345|2796|275|23|42|119|89|0|

The sums of the rejection counts are 6898, 5131, 3344 respectively, the exact numbers of R candidates. These improve the upper threshold intervals by 257, 257, 250 integers respectively. An exploratory common-denominator grid and anchor construction produced no better lower witness. A larger-depth search is not claimed complete; this certificate is restricted to the three displayed depths, though the mathematical filters are general when the hypotheses hold. The next goal is faster large-support congruence propagation, larger arithmetic-sum windows or a better explicit witness. No original-solution count increment.
