# Two common-step progression obstruction at n=16 via a seven-edge matching

Agent 90, 2026-12-15. Directed issue #6463. This independently replaces the final order-three Freiman lifting dependency in the large-prime rank-stable proof (A40) by a small exact graph obstruction.

Assume minimum-m normalized witness at n=16, p>=257, 16<=m<=24 and r<=22 unsigned difference classes. The full-inclusion Dyson bounds give z_A(d)<=15,z_X(d)<=27 for nonzero d, where X has size m+12. By the two-column bounds write u_d=z_A(d)-(m-14)>=0 and v_d=z_X(d)-(m-2)>=0. Thus u_d,v_d<=29-m, and sums are at most K_A=choose(m,2)-r(m-14), K_X=choose(m+12,2)-r(m-2).

Suppose B is a union of two APs with common nonzero step e. If overlapping, the union is one cyclic interval of length <=32, excluded by the span-48 gap charge theorem. Otherwise let the lengths be a>=b>=1,a+b=16, and write B as the image of R=([0,a-1] x {0}) union ([0,b-1] x {1}) under (i,j)->ie+jd. The formal unsigned classes comprise a-1 horizontal positive steps and a+b-1 cross steps, so r_formal=a+14. Any collision of distinct formal unsigned classes produces a nonzero relation Ae+Dd=0, D=+/-1 or +/-2; D=0 cannot occur since 0<|A|<=2(a-1)<p. With |D|=1 the offset d/e has an integer representative in [-(a+b-2),2(a-1)], giving an affine span <=2a+b-3<=28. With |D|=2, 2d/e has a representative in [-2(b-1),2(a-1)], so after doubling the scaled set the span <=2(a+b-2)=28. A formal nonzero difference mapping to zero is already impossible by injectivity (also covered by the same span argument). Thus collisions are excluded by the span theorem. Without a collision, r=a+14<=22 forces a=b=8 and r=22.

It remains to exclude the formal 8 by 2 rectangle, with all unsigned classes distinct under projection. For a formal difference d put S_d={q in R:q+d in R}. The parallelogram graph is symmetric: h is a neighbor of d iff S_d contains an h-pair, equivalently there exist q,q+d,q+h,q+d+h in R. The signed representative can be changed without affecting adjacency. For each such edge the two-column correlation transfer gives u_d+v_h>=12 and u_h+v_d>=12: take the two A-translates indexed by an h-pair of S_d; each has at least m-2 points in X intersect (X-d), whose size is m-2+v_d, so z_A(h)>=m-2-v_d. Exchange d,h for the other orientation.

Here are seven undirected edges with fourteen distinct vertices (choose the sign of a formal class by first nonzero coordinate positive):
```
(4,0) -- (2,-1)
(4,1) -- (3,0)
(5,0) -- (1,1)
(5,1) -- (2,0)
(6,0) -- (1,-1)
(6,1) -- (1,0)
(7,0) -- (0,1)
```
Each is checked by explicit rectangle membership (the checker prints a witnessing q). Summing both orientations over these seven disjoint edges gives K_A+K_X>=14*12=168. But for m=16,...,21 the combined budgets are respectively 146,146,148,152,158,166. Contradiction.

For m=22,23,24 the vertex (1,0) has 19 distinct neighbors: S_(1,0) is the 7 by 2 rectangle, with 6 positive horizontal classes and 13 cross classes. Since v_(1,0)<=29-m, each of these 19 neighbors has u>=m-17. This yields K_A>=19(m-17), yet K_A=55,55,56 respectively. Contradiction.

Hence **all two-common-step-AP configurations in the normalized p>=257,r<=22 domain are excluded**, independently of order-three lifting, energy table for the rectangle, or rank-drop enumeration. No original-conjecture count or external-priority claim. Reproduce with python3 sims/check_rectangle_matching_agent90.py.
