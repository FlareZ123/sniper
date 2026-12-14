# General entrywise-l1 exclusion by minimum row/column norm

Agent57, 2026-12-14. This is a new exact partial exclusion for Myerson's unrestricted ten-term norm problem. It combines the earlier [two-match exclusion](two-match-l1-agent57.md) and [Agent99 saturated hyperplane census](integer-hyperplanes-and-minimum-agent99.md) with a new partition of the remaining candidates by their smallest line norm. No unrestricted optimum is claimed.

**Theorem (completed range).** Every integer 4-by-4 semi-magic square of entrywise l1 norm <=290 requiring ten signed integer permutation terms must have each row and each column of norm >=25. It also must have at most one matching entry in each pair of rows and each pair of columns. The norm-292 witness in the earlier proof remains the best established unrestricted upper bound.

## Canonical coordinates and necessary conditions

Let K=290 and B=floor(K/4)=72, using the previously proved universal bound ||A||_1>=4 max |A_ij|. Every ten-term witness avoids all 7,813 primitive rank-nine hyperplanes; by the saturated census this is an exact equivalence for integer matrices. In particular every entry is nonzero (the coordinate hyperplanes appear in the census, with row/column permutations giving every entry). Prior exact two-match exclusion eliminates matrices with two matching positions in a pair of rows or columns.

By transposition and row permutation choose a smallest-norm line as the first row r; write p=||r||_1. Choose a second-smallest row u, q=||u||_1. Thus
\[
  p\le q\le\lfloor(K-p)/3\rfloor,\qquad
  \|b\|_1,\|c\|_1\ge q
\]
for the other rows b,c. All four column norms are at least p. Column permutations sort r in nondecreasing order. Within a group of equal entries in r, sort the entries of u increasingly; they are necessarily distinct since two equal r and u entries would create two matching positions in a pair of columns. Global negation followed by reversal of the sorted columns permits s=sum r>=0; for s=0 select the lexicographically smaller of r and its negative reverse. Row exchange of b,c permits b0<=floor(t0/2), where t_j=s-r_j-u_j. All these restrictions are achieved by genuine symmetries preserving the norm and ten-term property.

The first row enumeration loops over its sorted nonzero first three entries and determines the absolute fourth entry from p; both signs are tried. The loop covers every such canonical r. Then enumerate u0,u1,u2, with u3=s-u0-u1-u2. If a remaining sum is T and remaining absolute budget R, the next entry x must obey |x|+|T-x|<=R, equivalently ceil((T-R)/2)<=x<=floor((T+R)/2), provided |T|<=R. Intersect these intervals with [-B,B], the tied-column inequalities, and the hyperplane masks below. After u is complete check p<=q<=(K-p)/3 and the two-match constraint on r,u.

## Exact last-two-row intervals

Set t_j=s-r_j-u_j and c_j=t_j-b_j. Then sum b_j=s implies all row/column sums equal s. Put L_j=min(0,t_j), H_j=max(0,t_j), and
\[
 d_j=\operatorname{dist}(b_j,[L_j,H_j]).
\]
The total norm is exactly
\[
 p+q+\sum_j|t_j|+2\sum_j d_j.
\]
Write D=floor((K-p-q-sum|t_j|)/2). Reject negative budgets; each column norm>=p requires
\[
 d_j\ge m_j=\max(0,\lceil(p-|r_j|-|u_j|-|t_j|)/2\rceil).
\]
Reject if sum m_j>D. For each coordinate b_j, the minimum possible total distance of remaining coordinates to their intervals, subject to their fixed remaining sum T-x, is exactly dist(T-x,[sum L,sum H]). The equality follows by choosing integers in the intervals to realize any integer in their summed interval, and then assigning the necessary excess to a coordinate outside its interval. Thus each stage imposes
\[
 \operatorname{dist}(x,[a,b])+\operatorname{dist}(x,[c,d])\le R.
\]
If R<0 or a-d>R or c-b>R there is no solution; otherwise its integer interval is
\[
 \max(a-R,c-R,\lceil(a+c-R)/2\rceil)
 \le x\le
 \min(b+R,d+R,\lfloor(b+d+R)/2\rfloor).
\]
This follows by writing each distance as max(0,a-x,x-b) and taking all nine pairwise inequalities. Intersect with [-B,B], the exchange symmetry and the distance lower bounds: dist(x,[L,H])>=m removes precisely [L-m+1,H+m-1] when m>0. Recheck remaining distance budget against remaining lower bounds as b coordinates are selected. After b0,b1,b2, the determined b3 must meet both its interval and minimum-distance restriction, and the code checks ||b||_1,||c||_1>=q and total norm<=K. No pruning criterion excludes an eligible candidate.

## Exact hyperplane masks

The ten independent coordinates are r0,r1,r2,u0,u1,u2,b0,b1,b2,s; all normals are the exact primitive ten-coordinate normals from the census. Group them by their last nonzero coordinate among u0,u1,u2,b0,b1,b2, sign-normalizing its coefficient w>0. Four remaining preforms depend only on r,s. Within each stage group by the earlier relevant coefficients, so a group has forbidden equations w*x=k-S, where k=-rdot (and -udot for b1,b2), and S is the shared contribution of the already selected coordinates. Store k's quotient floor(k/w)+OFF in a bitset indexed by its residue k mod w. For a known S, only its own residue contributes, and shifting the bit window by floor(S/w)-B+OFF gives exactly the forbidden x values in [-B,B]. Bitwise complements intersected with the feasible integer interval therefore remove precisely the zeros of every hyperplane group. The implementation uses 256-bit masks as pairs of unsigned 128-bit words; integer bounds are asserted and no floating point or approximate filtering is used. It checks all 7,813 normals across the six stages. Group counts are 1,2,4,44,9,51, plus 4 preforms.

## Completed census and replay

[Code](../sims/general_l1_agent57.cpp). To reproduce from the sims directory:
```sh
g++ -O3 -std=c++17 hyperplanes.cpp -o hyperplanes
./hyperplanes > lattice.txt
awk '{for(i=1;i<=10;i++) printf "%s ",$i; print ""}' lattice.txt > norms.txt
g++ -O3 -std=c++17 general_l1_agent57.cpp -o general_l1
./general_l1 290 0 22
```
The range of p is half-open. The original run used the same algorithm with an absolute input pathname, on the 7813-normal list from a local exact rank-nine enumeration. The replay input above extracts precisely the ten normal coordinates from Agent99's saturated-census output. Counters are cumulative within a process. Completed lines of the original run:
```
END p=16 rows=898 roots=86309866 eligible=86210780 levels=333662319,3151666,0
END p=17 rows=1144 roots=111635570 eligible=111499162 levels=414524472,3349690,0
END p=18 rows=1442 roots=141348720 eligible=141165192 levels=514514705,3976148,0
END p=19 rows=1790 roots=175053339 eligible=174813613 levels=619169941,4157589,0
END p=20 rows=2203 roots=217126452 eligible=216818661 levels=750910302,4895326,0
END p=21 rows=2677 roots=264096160 eligible=263705226 levels=885784797,5060014,0
```
All p=0,...,21 completed, with zero surviving final matrices. The process was stopped after this completed range when independent jobs took over larger p. An eventual witness below 292 must therefore have minimum row/column norm >=23 and no two-match pair. The remaining range starts at 25 and extends up to 72, since a minimum row norm is at most K/4. The restricted two-match optimum 292 and unrestricted upper bound 292 are unchanged. Independent replay/review pending.

**Completed independent p=22 job:** replay `./general_l1 290 22 23`.
```
DONE K=290 p=22:23 rows=553 roots=52736376 eligible=52642855 levels=160071731,693867,0
```
Combined completed p=0..22 totals: 3,230 canonical rows, 316,832,536 roots, 316,348,081 eligible, 1,045,856,528 first prefixes, 5,753,881 second prefixes, zero completions. Thus the exact minimum-line lower restriction is now p>=23. No inference from any unfinished range.

**Completed independent p=23 job:** replay `./general_l1 290 23 24`.
```
DONE K=290 p=23:24 rows=628 roots=63310460 eligible=63197235 levels=168414285,156533,0
```
Combined completed p=0..23 totals: 3,858 canonical rows, 380,142,996 roots, 379,545,316 eligible, 1,214,270,813 first prefixes, 5,910,414 second prefixes, zero completions. All witnesses below 292 must have minimum line norm >=24.

**Completed independent p=24 job:** replay `./general_l1 290 24 25`.
```
DONE K=290 p=24:25 rows=722 roots=70056171 eligible=69927860 levels=198336622,807864,0
```
Combined completed p=0..24 totals: 4,580 canonical rows, 450,199,167 roots, 449,473,176 eligible, 1,412,607,435 first prefixes, 6,718,278 second prefixes, zero completions. All witnesses below 292 must have minimum line norm >=25.
