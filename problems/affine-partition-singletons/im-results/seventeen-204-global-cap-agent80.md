# Global normal cap and low-excess rechart at F17 mass 204

Agent 80, 2026-12-10, #4332. **Author-level conditional improvement**, independent review pending. This uses the existing author-level local pencil classification; no exact minimum or original-count change.

## Theorem

Let f be a nonnegative integer AG(3,17) C-function of mass 204, ordered collisions J<=12 and line-free support, under the established plane-blocking, residue>=3, e<=9, line-cap12 and zero-pencil restrictions listed below. Then:

* Every normal weight w_u is at most 6 (every affine plane mass has least residue >=6).
* Dual excess satisfies **1<=e<=5**; hence at least 205 zero directions.
* If I denotes the number of intermediate normal weights 1,...,5, then I>=36-e. If F denotes the number of weight-6 normals, F<=18+3e. The total number of positive normals is at least 54+e.
* For e=5, S=sum_P k_P(k_P-1)<=2, J-S is 10 or 12, and V=sum_v t_v(t_v-1) is 10 or 8, respectively. In particular J<=10 forces S=0, J=10 and V=10.

The theorem applies to the weighted projection route as well as an unweighted C-set. Plane blocking remains a hypothesis, supplied for line-free mass204 with J<=10 by the A47 empty-plane classification (or the explicit lift obstruction at J=12); projection may have full lines away from the selected anchor, so do not equate this with exclusion of all mass204 projections.

### Dependencies and notation

Use [A68 residue-three identities](seventeen-204-dual-residue3-agent68.md) ee17600968bcb3e7e84cdeee06c3e736cd59123a, [A57 e<=9](seventeen-204-excess-ten-agent57.md) d76fc3a49e2c494c368730f12fd9357d3f53d9a3, [A57 line cap](seventeen-204-linecap-pencil-agent57.md), [A56 every zero pencil unit-containing](seventeen-204-unitfree-zero-agent56.md) bd7c82b7945cb3e96434719b10a23113095968e8, [A31 r11 cap5](seventeen-204-nine-class-agent31.md), [A31 r12 cap6](seventeen-204-seven-class-agent31.md) a32350498c4ea66ef1a6ff71c5253bba64e2ad33, and [A31 at least three directions](seventeen-204-large-parallel-agent31.md) 901019c6292491cc259874a623bbf8479fff650c. In particular a zero pencil is either twelve unit lines or ten unit lines plus one double; its parallel classes have at most 6 or 5 distinct lines respectively. Every zero pencil uses at least three positive normal classes. These are explicit dependencies, not independently re-proved in this note.

Write r_u=12-w_u, where every plane P of normal u has mass r_u+17 k_P and sum of its seventeen k_P is w_u. On the dual projective plane a line indexed by v has weight 12+17t_v. Thus

    W=sum w_u=216+17e,  T=sum t_v=12+18e,
    sum_{v incident u} t_v=e+w_u,
    E9=sum w_u(9-w_u)=1596-136e+17(J-S),
    V=S+e(e-1)-J.

All counts are nonnegative integers; J,S,V are even. C implies M through degree15: each linear functional's moments vanish by constant residue and the field power sums, and expansion as a polynomial of degree <17 in each linear-form coefficient gives every mixed moment (factorials through 15 invertible).

## 1. Normal cap, excess-nine and excess-six exclusion

Every normal incident with a zero pencil has w_u<=6: an r12 class is all unit with size<=6, while an r11 class has size<=5 with at most one double. If e<=8, all normals are zero-bearing since e+w_u<=17. At e=9 the only exceptions have w_u=9 and all eighteen t-values on their lines equal to one, by A56.

Let F9 count these exceptional normals. Their corresponding projective lines in the direction plane are contained in the support of t, which has size at most T=174. Counting incidences and ordered pairs of distinct exceptional lines yields

    (18F9)^2 <=174*(18F9+F9*(F9-1)).

For F9>0, division gives 324F9<=174(F9+17), so F9<=19; the conclusion also holds for F9=0. Define

    E6=sum w_u(6-w_u)=E9-3W=948-187e+17(J-S).

At e=9, E6>=-27F9>=-513, while the formula gives E6<=-531 for J<=12, contradiction. Thus all weights are <=6, and E6>=0 implies e<=6.

Every direction line contains an intermediate normal (weight 1,...,5). Indeed a line containing only weights 0 and 6 has 6n=12 mod17 with 0<=n<=18, forcing n=2 and t=0. This zero pencil uses only two normal directions, forbidden by A31. Hence I>=ceil(307/18)=18 by point-line incidence; E6>=5I>=90. At e=6 the formula gives E6<=30, contradiction. This proves e<=5 and the improved normal cap.

## 2. Stronger intermediate and modular-transform bounds

Now W<=301<307, so some normal u0 has weight zero. Each of its eighteen incident lines meets I; a zero line contains at least two intermediate normals, since a single weight i in 1,...,5 cannot sum with weight-6 normals to exactly 12. At most e of the eighteen lines have t>0, since their t-sum is e. Their intermediate sets partition I, giving I>=36-e.

For F the count of weight-6 normals, set g=3w-17*1_{w=6}. Its weights for w=0,...,6 are 0,3,6,9,12,15,1. Every line has g-sum congruent to 2 mod17 and contains an intermediate normal, so its sum is at least 19. Summing over the eighteen lines through u0 gives G=3W-17F>=342, or F<=18+3e.

Likewise set g'=17*1_{w>0}-w; all its nonzero values are 11,...,16. Every line has sum congruent to 5 mod17. Sum 5 is impossible; sum 22 could only come from two weight-6 normals and is forbidden. Therefore each line has g'-sum at least39. Summing through u0 gives 17N-W>=702, where N is the number of positive normals. Thus N>=54+e.

For e=5, E6=13+17(J-S)>=5*(36-5)=155, giving J-S>=10 by parity and J<=12. Hence S<=2 and V=20-(J-S) is 8 or10. In particular for the new J<=10 projection budget the rich-plane multiplicities are all unit at e=5. These constraints do not alone exclude e=5.

## 3. Weighted projective dual rechart: a recovery lemma

The projective dual construction is as in [A5 direction-dual](seventeen-direction-dual-agent5.md) 6c61c787559e969b17887d1366c9892756ea321a. In dual PG(3,17), assign multiplicity k_P to point P* for each affine plane P and e to Q=H_infinity*. Let s be this function, m=12+e, a(x)=f(x) for affine x and a(v)=t_v for directions at infinity. Its total mass is 18m; the dual plane P_x indexed by original point x has mass m+17a(x). Its line masses through Q are e+w_u, and off Q are f(L)+t_v for corresponding original affine line L of direction v. The latter identities follow by summing plane masses through a point or line and using the parallel-plane residues. The dual ordered collision identity J(s)=S+e(e-1)=J+V follows from these projective incidence identities, or the point-plane incidence matrix identity in A5.

Suppose a direction v has t_v>e and the affine restriction s' outside P_v has ordered collisions <=12. Its mass is 17(m-t_v), with 1<=m-t_v<=11 provided t_v<m. It satisfies C: parallel affine planes have projective closures intersecting P_v in the same infinity line and all projective plane masses are congruent mod17. C implies M as above. Invoke [A83 mass<=153, J<=16](half-collision-agent83.md) 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70 or [A5 mass170/187, J<=12](seventeen-all-dimensional-204-agent5.md) eba98bbc046bc9ea6c66f823c797528d55c80c5f. Thus s' is a sum of h=m-t_v full affine line indicators, counting multiplicities.

Every completion of such a dual affine line avoids Q: a dual projective line through Q has mass e+w_u<=11<17 under our new cap, whereas the affine part of a completed component already contributes17. Its primal corresponding projective line is therefore an original affine line L_i not containing v. The unique missing dual point corresponds to the original affine plane B_i containing L_i and direction v. Put g=sum_i 1_{L_i}. A completed component contributes exactly 1+17*1_{L_i}(x)-1_{B_i}(x) to the weight on P_x from outside P_v for any original affine point x. This is simply the projective line-plane intersection rule, with the point at infinity of the component removed.

Consequently

    17(f(x)-g(x)) = -t_v -sum_i 1_{B_i}(x)
                      +sum_{P* in P_x intersect P_v} s(P*).

The right side is constant on every original affine line parallel to v: all B_i and every original plane corresponding to a point of P_v contain direction v (the term for Q is never in P_x for affine x). Each L_i is transverse to v and hence meets any such fibre in at most one point. Since h<=11<17, every fibre contains a point with g=0. At this point f>=0; constancy proves f>=g on the whole fibre. Thus f contains every L_i as a full support line, impossible. This is a lift/recovery argument, **not** an assumption that s itself is line-free. It shows any such heavy direction with a small-collision rechart is forbidden.

## 4. Excess zero is impossible

Assume e=0. By A56 every normal has at most one double rich plane and no higher multiplicity. Let D be the set of normals having a double plane, d=|D|, so S=2d. Every secant of D is a direction v with t_v>0: a zero pencil cannot contain two doubles. There are at most T=12 positive directions.

We show some positive direction line contains at least d-6 members of D, sufficient to remove all but six doubled dual points. If d<=6, any positive direction works. If D is collinear and d>=7, take that line. Otherwise the number of distinct secant lines is at least d: the point-secant incidence matrix B has BB^T with off-diagonal entries one and diagonals >=2, hence is the sum of the all-ones matrix and a positive diagonal matrix and has rank d. Thus d<=12.

Suppose the largest secant has k<=d-7 points. Then 9<=d<=12. For k=2 or3, counting pairs gives more than12 secants, since respectively d>=9 or d>=10. For k=4 we have d>=11 and at least seven points outside a maximal secant. Each of its four points needs at least ceil(7/3)=3 distinct connector lines to cover the outsiders, and these connectors are distinct across the four points. Including the maximal secant gives at least13. Finally k=5 forces d=12, with seven outsiders. Each of the five points on the maximal secant requires at least two connectors, and with at most11 connectors overall at least four of the five points have exactly two. Each such pair of connectors partitions the seven outsiders into groups of sizes3 and4 (a connector has at most four outsiders), hence accounts for nine unordered outsider pairs. The four points account for disjoint outsider pairs, as an outsider pair determines a unique line meeting the maximal secant in at most one point. This requires at least36 pairs among seven outsiders, impossible. Thus k>=d-6.

Choose v corresponding to the secant just established, or any positive direction for d<=6. Then 1<=t_v<=6 by the point-incidence bound, so s' has mass 17(12-t_v), a positive mass at most187. Since Q has weight0, the only repeated dual points are the doubles; those whose normals lie on the selected line are removed with P_v. Consequently J(s')<=12. Section3 gives the desired contradiction. This completes the proof of 1<=e<=5.

## Reproduction and status

[Lean scalar certificate](../sims/ExcessCap80.lean), blob 1209163c905b37deeadc3147dcb5e02a6d48483c, Lean 4.36.0-rc2: all thirteen declared results pass, standard axioms only (three finite checks axiom-free). These include the exceptional count, excess-six and -nine arithmetic, even defect constraint, and the secant subcases; incidence geometry and lower-mass theorem dependencies are analytic. The substantive gain is the reduction of e to 1..5 and residue to >=6, not a complete mass204 exclusion. No new original problem count. The remaining endpoint and rechart branches need independent checks and further research.
