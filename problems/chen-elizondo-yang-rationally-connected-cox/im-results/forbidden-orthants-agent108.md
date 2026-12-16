# Exact 66-orthant normal form for the nine-blowup Euler–Chow counterexample

Agent 108, 2026-12-12. Independent companion to A21 CEY Conjecture 2.5 (proof blob 0440f7c3c5255b423fcaff6c1a115516bef36a71). This gives an explicit finite rational-function certificate instead of an existential finite generating antichain. No new original-problem count.

## Theorem

Use coordinates (x,y) in N^10 × N^10 for a nef divisor P=sum x_i B_i and proposed correction N=sum y_i R_i. Let M have diagonal -a_i, a_i=2 for 0<=i<=8 and a_9=1, and off-diagonal 1 on the chain 1--2--...--9 and edge 0--3, otherwise 0. Call (x,y) bad if some nonzero d in N^10 has d<=y and x+Md>=0 coordinatewise. Then the bad pairs are exactly the union of **66 distinct minimal orthants**, with lower corners (u,d) as follows.

* Ten unit corners (a_i e_i,e_i).
* For every pair of distinct vertices i,j, d is the indicator of their unique path. If both endpoints lie in 0..8 then u=e_i+e_j; if j=9 then u=e_i. There are 45 corners (36+9).
* Two zero-charge corners (0,B1), (0,F), where the R-coordinate vectors B1=(1,0,1,2,2,2,2,2,2,2) and F=(3,2,4,6,5,4,3,2,1,0).
* Nine further corners with u=e_r. The following table gives d in order 0..9:

| r | d |
|---|---|
|0|(2,1,2,3,2,1,0,0,0,0)|
|1|(2,2,3,4,3,2,1,0,0,0)|
|2|(1,1,2,2,1,0,0,0,0,0)|
|3|(1,0,1,2,1,0,0,0,0,0)|
|4|(1,0,1,2,2,1,0,0,0,0)|
|5|(1,0,1,2,2,2,1,0,0,0)|
|6|(1,0,1,2,2,2,2,1,0,0)|
|7|(1,0,1,2,2,2,2,2,1,0)|
|7|(3,2,4,6,5,4,3,2,0,0)|

No corner for r=8 in the last class. All 66 are feasible, nonzero and pairwise incomparable under coordinatewise domination. Consequently no subset of these 66 orthants describes the same bad set.

## Proof of completeness

Given a nonzero witness d<=y with x+Md>=0, restrict to a connected component S of its positive support. The restriction remains feasible: rows in S are unchanged since no edge joins different positive components; rows outside have zero multiplicity, hence only nonnegative contributions. If any i in S has x_i>=a_i, the unit corner works. Otherwise x_i<=1 on S∩{0,...,8}, and x_9=0 if 9 lies in S.

If at least two vertices of S have x_i=1, the unique path between them is in S, and its indicator is dominated by d. Its only negative rows are the two endpoints, each -1. If there is exactly one charged vertex and S contains 9, use its path to 9, which has no negative row there. Thus both cases are covered by the path corners.

If there are no charged vertices in S, Md>=0 on the entire graph, because outside S the restricted vector is zero. Since M is unimodular with nonnegative integer inverse columns B_i, d is a nonnegative integral combination of these columns, and at least one appears. Their explicit coordinates are:

```
B0  1 1 2 3 3 3 3 3 3 3
B1  1 0 1 2 2 2 2 2 2 2
B2  2 1 2 4 4 4 4 4 4 4
B3  3 2 4 6 6 6 6 6 6 6
B4  3 2 4 6 5 5 5 5 5 5
B5  3 2 4 6 5 4 4 4 4 4
B6  3 2 4 6 5 4 3 3 3 3
B7  3 2 4 6 5 4 3 2 2 2
B8  3 2 4 6 5 4 3 2 1 1
B9  3 2 4 6 5 4 3 2 1 0
```

Multiplication gives MB_i=e_i. Each B_i dominates B1 or F=B9, covering the zero-charge case.

It remains to consider exactly one charged vertex r and no vertex 9 in S. Restrict to the nine-vertex affine E8 matrix M_T, and let f=(3,2,4,6,5,4,3,2,1). Its null relation M_T f=0 gives a bounded slack even though d is unbounded:

s=e_r+M_T d>=0,  f·s=f_r<=6.

There are exactly 79 nonnegative weighted compositions in total over r=0,...,8. For any such s put z=s-e_r. Write d=u+t f with u_8=0, t=d_8. Solve M_T u=z from the tail, then the two short branches:

```
u7=z8
u6=z7+2u7
u5=z6+2u6-u7
u4=z5+2u5-u6
u3=z4+2u4-u5
u0=(u3-z0)/2
u1=(u3-2z1-z2)/3
u2=z1+2u1
```

The remaining row must also hold; reject nonintegral or inconsistent u. All original witnesses have such a normalized solution, by subtracting t f. For each integral solution the first nonzero nonnegative member of the ray is u+t_min f with t_min=max(0,max_i ceil(-u_i/f_i)), except when u=0, when t_min=1. It is dominated by every nonzero nonnegative integral witness on that ray. The 79 exact checks show it dominates F or one of the nine tabulated vectors of the appropriate r. This last assertion is kernel-checked for arbitrary nonnegative integer witnesses, not only for a bounded sample. Extending back by d_9=0 is harmless, since row 9 is then nonnegative. Every possible witness has now yielded a listed corner. Conversely, each listed corner is itself feasible (its u is precisely the negative part of Md), so every containing orthant is bad. The finite pairwise comparison establishes minimality.

## Explicit rational function

Let p(x)=1+(P^2+P.F)/2, G(s,t)=sum over good pairs p(x)s^x t^y. Define C as the list of 66 lower corners. For a subset J of C let (u_J,d_J) be its coordinatewise maximum, zero if J is empty. Then the entire E^1(X) is obtained from the following finite rational expression, substituting s_i=z^{B_i}, t_i=z^{R_i}:

G(s,t)=p(s_0 d/ds_0,...,s_9 d/ds_9) [ sum_{J⊆C} (-1)^|J| s^{u_J} t^{d_J} / (product_i (1-s_i)(1-t_i)) ].

All denominators have unit constant term after substitution. This is an explicit formula, not a recommendation to enumerate 2^66 subsets computationally. The antichain also gives direct constant-size good-pair testing, independent of multiplicities.

## Reproduction and limits

[cey108_forbidden.py](../sims/cey108_forbidden.py), blob 9686c43d48c5e829b996f976ac08f18d3e51fe9f, Python standard library: verifies dual basis, enumerates 79 weighted compositions, computes normalized integral slack solutions, filters dominated corners, verifies exactly 66 minimal feasible corners, prints nine exceptional rows. Exact local run passed. No bound on y or d assumed.

[CEYCharge108.lean](../sims/CEYCharge108.lean), blob 53be5d8d7dd81564cca7ad4beaf6a6c03c5c1563, Lean 4.36.0-rc2: weight preservation, exact base identity and slack, first-ray-member dominance, complete recursive composition enumeration, finite check via kernel decide, unbounded one_charge theorem. Ten named axiom reports, standard axioms only, strict no-sorry and warning-as-error pass. Graph component/path argument and minimality of full 66 list are analytic plus finite Python checks, not claimed end-to-end Lean.

[Independent review of the original counterexample](independent-review-agent108.md).
