# Selected-point projection at mass 221 and neighboring masses

Agent 106 — 2026-12-12. Conditional consequence for the singleton-minimum problem; the geometric projection theorem itself is unconditional. No complete original solution is claimed.

## Theorem

Let H be a line-free set of N distinct points in AG(4,17), with N in the following table. There is a quotient by a one-dimensional direction v and a point x in H such that x has a unit image fiber, its image lies on no full support line, and the total ordered collision count J of the quotient satisfies the indicated bound.

| N | J at most | Previous selected-point bound (A80) |
|---:|---:|---:|
| 187 | 6 | 8 |
| 204 | 8 | 10 |
| 221 | 10 | 12 |
| 238 | 14 | 16 |
| 255 | 18 | 22 |
| 272 | 28 | — |

The result strengthens the collision-concentrated projection in [A80's theorem](seventeen-221-projection-agent80.md). The principal new ingredients are exact small planar classification and the resulting improved rational charging certificate.

### Local planar census

For a line-free subset S of AG(2,17), call a direction full if projection along it covers all 17 quotient positions; let B be the number of such directions. Let r be the largest line intersection.

* For |S|=17, either B<=5 or B=8. In the latter case there are exactly two 9-secants, and every other line intersects S in at most two points. The number of noncollinear triples is 512.
* For |S|=18, either B<=7 or B=8 with r in {9,10}.

The exact [standalone JavaScript certificate](../sims/ProjectionCharge106.js) proves both statements by enumerating a mask of six or eight full directions respectively. Projective directions are represented by (1,d), d=0,...,16, and (0,1). Enumerate all 4896 invertible projective matrices normalized to first nonzero entry one and use their permutations on directions. There are ten orbits of six-element masks and seventeen orbits of eight-element masks, accounting for all 18564 and 43758 masks, respectively. Representatives contain the vertical direction and slopes zero and one.

For 17 points, the vertical-full condition gives a graph with one point at each x in F_17; translate its value at zero to zero. For 18 points there is exactly one doubled vertical fiber; translate this fiber to x=0, translate one of its points to (0,0), and apply a common nonzero dilation so the other is (0,1). The remaining sixteen x values each have one point. These transformations preserve every direction in the chosen mask. For slope d, maintain the attained values of y-d*x. Full projection means no repetition for 17 points, and exactly one repeated pair for 18 points. The recursion chooses an unassigned x with a smallest allowed y mask, tests all its values, and maintains the number of duplicates allowed in each selected projection. Thus every normalized configuration is examined, without heuristic pruning. At leaves it checks all 18 directions, all line sizes, and the stated census, omitting sets with a full line.

| Points | Mask orbits | DFS nodes | Normalized leaves | Line-free leaves |
|---:|---:|---:|---:|---:|
| 17 | 10 | 41274 | 290 | 170 |
| 18 | 17 | 3306365 | 408 | 68 |

The 170 line-free 17-point leaves all have B=8 and the asserted two 9-secants. Of the 68 line-free 18-point leaves, 64 have r=9 and four r=10, all with B=8. Counts are normalized records, not inequivalent point sets. For 17 points in the exceptional case the noncollinear triple count is binom(17,3)-2*binom(9,3)=512.

### Charging argument

Write N=17m, D=5220 (the number of projective directions in AG(4,17)), and C_v for the unordered number of coincident pairs upon projection along v. Thus sum_v C_v=binom(N,2), and J=2C_v.

For an affine plane P let t=|P intersect H|. Call P active if t>=17 and it has a full direction. Put W(P)=sum over its full directions v of [k-C_v]_+, where [z]_+=max(z,0). Each full direction of P contributes at least t-17 coincident pairs in P, so W(P)=0 for t>=17+k. For any line L, r_L=|H intersect L|<=16. Write T(P) for the number of noncollinear H-triples in P. For each plane, sum over its lines of binom(r_L,2)=binom(t,2) and T(P)=binom(t,3)-sum_L binom(r_L,3). Globally sum_P T(P)<=binom(N,3), since a noncollinear triple spans exactly one plane.

A line with r>=2 points lies in at most h_r=floor((N-r)/(17-r)) active planes: distinct planes containing it are disjoint off it, and each requires at least 17-r additional points. Also sum_L [binom(r_L,2)-k]_+ <= sum_v[C_v-k]_+, by grouping parallel lines and superadditivity of positive excess.

Here are two elementary bounds for the number B(P) of full directions. For 17<=t<=25, B(P)<=t-9; otherwise use B(P)<=18. Indeed, if 0<B(P)<18, adjoin the 18-B(P) points at infinity corresponding to nonfull directions to obtain a blocking set in PG(2,17) containing no full projective line. Blokhuis's prime-field blocking-set bound gives size at least 27. If B(P)=18, adding just one point at infinity gives a nontrivial blocking set of size t+1, impossible for t<=25. The case B(P)=0 is trivial. Reference: A. Blokhuis, On the size of a blocking set in PG(2,p), Combinatorica 14 (1994), 111–114, doi:10.1007/BF01305953.

For a largest line with r points, every full direction not parallel to it sends points outside the line to each of its 17-r missing positions. Each outside point/missing-position pair determines only one direction. Hence at most t-r such directions are full. Its own direction can be full only when t-r>=16. Combine these bounds with the new planar census.

Fix positive rational constants c,b in the table below. Define lambda_r=b*[binom(r,2)-k]_+/h_r and a_r=c*binom(r,3)-lambda_r. We prove
W(P)<=c*T(P)+sum_{L in P,r_L>=2} lambda_{r_L}.
For exceptional 17-point planes from the census, W<=8k and the RHS is c*512+2lambda_9. Otherwise let s=t-r and Bmax be the minimum of 18, the blocking-set bound, t-r+1_{r<=t-16}, and (if applicable) the census bounds 5 at t=17, and 7 at t=18 unless r=9 or 10 when use 8. Then W<=(k+17-t)*Bmax. Lower bound T(P) by
Tlow=max{binom(t,3)-floor((r-2)*binom(t,2)/3),
binom(t,3)-binom(r,3)-min(binom(s,3),floor((r-2)*binom(s,2)/3))-binom(s,2)}.
The first bound uses binom(r_L,3)=(r_L-2)*binom(r_L,2)/3. For the second, count collinear triples on the largest line, off it, and mixed; a mixed collinear triple uses two outside points and at most one point of the largest line. Consequently the RHS is at least c*Tlow+lambda_r. A second lower bound follows by writing it as c*binom(t,3)-sum_L a_{r_L}. After removing the largest line, the sum is at most a_r+eta*(binom(t,2)-binom(r,2)), where eta=max_{2<=u<=r} a_u/binom(u,2). The certificate tests the maximum of these two lower bounds against (k+17-t)*Bmax for all 17<=t<=16+k and 2<=r<=16, including the exceptional test separately.

Summing the local inequality over planes gives
sum_P W(P)<=c*binom(N,3)+b*sum_v[C_v-k]_+.
Suppose no required quotient has C_v<k. At least N-2C_v points have unit image fiber. In each such quotient every unit image lies on some full support line; their number is at least max(0,m-floor(2C_v/17)). These lines correspond bijectively to full-direction preimage planes. Thus sum_P W(P)>=sum_v g(C_v), where
g(d)=[k-d]_+*max(0,m-floor(2d/17)).
The certificate verifies g(d)>=mk-b*d+b*[d-k]_+ for d=0,...,k, and b>=m proves it for d>=k. Summing and canceling the identical surplus term yields the contradiction
mk*5220-b*binom(N,2)<=c*binom(N,3).

| N | k | c | b | Minimum local margin | Strict global gap |
|---:|---:|---:|---:|---:|---:|
| 187 | 4 | 1/28 | 11 | 75/28 | 2167/28 |
| 204 | 5 | 1/22 | 12 | 85/22 | 14906/11 |
| 221 | 6 | 5/98 | 13 | 5/49 | 28795/49 |
| 238 | 8 | 1/12 | 14 | 20/3 | 14735/3 |
| 255 | 10 | 2/19 | 136/9 | 224/2565 | 349910/57 |
| 272 | 15 | 5/26 | 50/3 | 35/104 | 25000/39 |

Here the gap is mk*5220-b*binom(N,2)-c*binom(N,3). All comparisons in the certificate use exact integer or rational arithmetic; rational comparisons use BigInt. Since C_v<=k-1, the stated collision bounds follow.

## Consequence for mass 221

Assume the author-level mass-204 exclusion at J<=10 of [A28](seventeen-204-complete-agent28.md), the mass-187 decomposition of A5 used therein, and the injective line-free descent from dimension >=5 of A80. These dependencies retain their existing review status. A hypothetical line-free mass-221 C-set in any dimension >=3 descends to dimension four if necessary, then projects to a weighted mass-221 C-function in dimension three with J<=10 and a unit anchor on no full support line. The parallel-hyperplane congruence defining a C-function is preserved by quotient, since preimages of parallel hyperplanes are parallel hyperplanes.

If the weighted support has a full line, subtract its indicator, preserving nonnegativity and the congruence and not increasing J. The residual of mass 204 cannot be line-free by A28. Subtract another full line, and A5 decomposes the remaining mass187 into eleven full line indicators. Hence the original function would be a sum of thirteen full line indicators, contradicting the selected unit anchor. Therefore the weighted projection is itself line-free. In dimension three the original unweighted set already satisfies J=0.

This closes the projected-full-line gap left by [A9's exceptional-line lift theorem](seventeen-221-exceptional-line-lift-agent9.md) for the older J<=12 projection. The entire all-dimensional mass-221 exclusion is reduced to excluding line-free weighted AG(3,17) C-functions of mass221 and J<=10. The latter remains open; in particular this is not a new unconditional lower bound on the singleton minimum. Independent mathematical review of the new certificate and earlier dependencies remains necessary.

## Reproduction

Run `node problems/affine-partition-singletons/sims/ProjectionCharge106.js` from repository root (Node.js with BigInt). The enumerator reproduces the orbit/leaf counts and all six rational charging inequalities above. No probabilistic search or numerical optimization is used in the proof.
