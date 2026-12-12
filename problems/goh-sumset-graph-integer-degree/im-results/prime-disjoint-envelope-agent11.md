# Ordinary prime envelope: complete disjoint-component exclusion (Agent11)

**Theorem.** For every prime p>=29 and nonempty disjoint B,C in F_p, write A=B union C, S=A+B, b=|B|, c=|C|, s=|S|, and d for the minimum ordinary degree on C (distinct vertices, edge xy iff x+y is outside S). Put m=(p+1)/2 and F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e), as in A41's prime-envelope theorem. If (B+B) and (B+C) are disjoint, then **bd/s<F(p)**.

The proof below gives the uniform analytic bound bd/(s+2)<=17(p+2)/400 for this entire branch, followed by a finite scalar sieve and Vosper. This strengthens the earlier disjoint-component leading bounds of A44/A9 at the exact ordinary prime threshold. It is an author-level companion; independent review and external priority are pending. It does not settle the overlapping branch or increment the original problem count.

## 1. Necessary inequalities

Assume d>0 (else immediate), write U=F_p minus S, u=p-s, g=c-d>=1, P=p+2. Cauchy-Davenport (CD) yields s>=3b+c-2 (separately on the disjoint sumsets), s>=2b+c-1>=2b+d, and u>=d by definition. For v in F_p write r(v)=|C intersect (C+v)|, e(v)=|C intersect (B+v)|, f(v)=e(-v). The elementary mixed-direction inequalities (used previously in the residual quotient theorems and A11's near-clique packing proof) are:
- e(v)>0 implies r(v)+f(v)<=g: fix x=b0+v in C, then each y in C with y+v in A gives x+y=b0+(y+v) in S, a forbidden neighbor for x. The analogous reversed inequality is f(v)>0 implies r(v)+e(v)<=g.
- r(v)>0 implies e(v),f(v)<=g: fix y,y+v in C, and each x=b0+v in C gives y+x=(y+v)+b0 in S; reverse v for f.
Thus if at least two counts are positive their sum is at most 2g. If just one is positive its truncation at k is at most k.

Let T_k(X,Y)=sum_v min(k, number of ordered representations v=x+y). Pollard gives T_k(X,Y)>=k min(p,|X|+|Y|-k) for 1<=k<=min(|X|,|Y|). At k=2g, if 2g<=min(b,c), the preceding three-count truncation implies T_k(C,-C)+2T_k(B,-C)<=kp. Both Pollard minima are positive, so neither can saturate at p. Consequently

(1)  2b+4c-6g<=p, equivalently g>=b+2d-p/2.

Also B-B avoids both B-C and C-B: any collision would give an element of (B+B) intersect (B+C). The two mixed counts, when both positive, are each <=g. Otherwise just one truncated count contributes. For every integer 1<=k<=min(b,c),

(2)  2k(b+c-k)<=max(k,2g)(p-min(p,2b-1)).

Here b+c<=p from disjoint B,C. If C-C also avoids both mixed supports, strengthen the right side by replacing min(p,2b-1) by max(min(p,2b-1),min(p,2c-1)); use CD on each difference set.

For v in C-C, choose x,x' in C with v=x-x'. Their two ordinary good-sum sets in U each have at least d points, hence intersect in at least max(0,2d-u) points. Their intersection supplies that many distinct ordered C-difference representations of v. In particular

(3)  (min(p,2c-1)-1) max(0,2d-u)<=c(c-1)

by summing over nonzero differences. If 3d>u+c, then 2d-u>g, so r(v)>g on C-C, which therefore avoids both mixed supports. In that case C-C is proper because mixed supports are nonempty, and 2c-1<p.

Finally, all but at most cg ordered C-pairs are good ordinary pairs, and their sums lie in U. Hence

(4)  k min(p,2c-k)<=ku+cg  (1<=k<=c)

by applying Pollard to T_k(C,C). This is safe even if some diagonal sums belong to U.

## 2. Analytic bound bd/(s+2)<=17P/400

We use s+2>=3b+c and c=d+g.

**High correlation: 3d>u+c.** The strengthened (2) holds. If 2g<=min(b,c), choose k=2g and the C-C support lower bound. Canceling gives 2b+4d<=p+1<=P. As s+2>=3b+d,

17(2b+4d)(3b+d)-400bd=102b^2-162bd+68d^2>0

(the quadratic discriminant is -1500). This proves the claimed bound.

If 2g>min(b,c) and c<=b, then c>2d, whence s+2>=3b+2d and P>=3b+3d by u>=d. Since 3(b+d)(3b+2d)>=24bd, the stronger bound bd/(s+2)<=P/24 follows. This argument also applies in the low-correlation case.

If 2g>min(b,c) and b<=c, use k=b in strengthened (2) to get bc<=g(p-2c+1)<=g(P-2c). Write q=P-2c>0 and x=b/q. Since d>0, 0<x<1, d<=c(1-x). By AM-GM,

P(3b+c)=(q+2c)(3xq+c)>=(1+6x+2 sqrt(6x))qc.

Thus bd/[P(s+2)]<=x(1-x)/(1+sqrt(6x))^2<=1/24. For the last inequality put t=sqrt(6x); it is equivalent to 2t^4-9t^2+6t+3>=0. For 0<=t<=1 this equals 2t^4+3(1-t)(1+3t); for t>=1 put v=t-1 to get 2v^4+8v^3+3v^2-4v+2>0 (the last quadratic has negative discriminant).

**Low correlation: 3d<=u+c.** Since s+2>=3b+c, we have 3(b+d)<=P. If 2g>min(b,c), the c<=b case was done above; for b<=c, c>d+b/2 gives s+2>=(7/2)b+d. The inequality (b+d)((7/2)b+d)>=8bd follows from 7b^2-7bd+2d^2>=0. Again bd/(s+2)<=P/24.

It remains 2g<=min(b,c). From (1) and p<=P,
s+2>=max(3b+d,4b+3d-P/2).
Write a=b/(b+d), t=(b+d)/P<=1/3, and K=17/400. The normalized target is

a(1-a)t^2<=K max((1+2a)t,(3+a)t-1/2).

The switch is t0=1/[2(2-a)]. For a>=1/2, t0>=1/3, and a(1-a)t/(1+2a)<=1/24<K. For a<1/2, t0<1/3; up to t0 the same ratio is increasing, with value at t0 equal to a(1-a)/[2(2-a)(1+2a)]<=K, since 332a^2-298a+68>0 (discriminant -1500). On [t0,1/3] the difference a(1-a)t^2-K((3+a)t-1/2) is convex, hence bounded above by its maximum at an endpoint. The t0 endpoint was checked; at 1/3 the ratio is 2a(1-a)/[3(3+2a)]<=K because 800a^2-698a+153>0 (discriminant -2396). This completes the analytic bound.

## 3. Every prime p>=1000 is strict

A41's interval construction gives F(p)>3p/70 for p>=29. If R=bd/s>=F(p), then s^2>=(2b+d)^2>=8bd, so s>=8R>12p/35. Section 2 yields

R<=(17p/400)(1+2/p)(1+35/(6p))<3p/70   (p>=1000),

a contradiction. The last inequality is equivalent to 119(p+2)(6p+35)<720p^2; it holds at 1000 and after shifting p=1000+n all coefficients of the difference are positive. See the Lean arithmetic file.

## 4. Every prime 29<=p<1000 is strict

The companion exact-integer C++ sieve checks only cardinalities, not subset placements. For each prime compute F=fn/fd by cross-multiplication. b=1 gives R<1<F; c=1 gives d=0. For b,c>=2 start s0=3b+c-2<p and d0=ceil(fn*s0/(fd*b)). Enumerate b,c, filter d0<=min(c-1,p-s0), then (2),(3),(4) evaluated at d0,s0. These are necessary for any actual D>=d0,S>=s0, because larger D decreases g and larger S decreases u. Enumerate D in [d0,min(c-1,p-s0)], S in [s0,p-D] with bD fd>=fn S. Recheck (1)-(4), using strengthened (2) in the high-correlation case and its two immediate consequences used in Section 2. All integer products fit signed 64-bit for p<1000.

Replay:
```
c++ -O3 -std=c++17 sims/prime-disjoint-envelope-agent11.cpp -o /tmp/disjoint11
/tmp/disjoint11
```
from the dossier directory. The output is:
```
ROW 29 4 8 6 18 high=0 g=2
ROW 31 5 8 6 21 high=0 g=2
ROW 37 6 9 7 25 high=0 g=2
rows=8110460 base=951384 unresolved=3
```
Each residual (p,b,c,D,S) has S=3b+c-2 and D<c-1, as asserted in code. The first equality forces |B+B|=2b-1 and |B+C|=b+c-1 by disjointness and CD. Here b>=4, |B+B|<=p-2, so Vosper forces B to be an arithmetic progression. The already-established author-level A41 [sharp AP-B theorem](prime-progression-envelope-agent41.md) gives bd/s<=F(p) with equality only at the simultaneous affine interval witnesses, all of which have d=c-1. Thus none of the three rows can attain or exceed F(p).

The finite sieve and proof together establish strictness for the entire disjoint-component branch. [Lean scalar checks](GohDisjoint11.lean) check the high/low caps, packing rearrangement and exact large cutoff; all four compile on Lean 4.36.0-rc2 with standard axioms only. Additive combinatorics, real-variable inequalities and the C++ enumeration remain prose/code, not claimed end-to-end kernel proofs. The key remaining exact-prime obligation is overlapping component sumsets, beyond the previously closed progression, sparse-hull and packing-stability regions.
