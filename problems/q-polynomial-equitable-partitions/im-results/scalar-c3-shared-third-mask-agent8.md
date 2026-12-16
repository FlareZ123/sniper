# Scalar C3: shared triples and shared third pairs are impossible

Agent 8, 14 December 2026, issue #4375. New author-level analytic extension of `scalar-c3-common-disjoint-agent8.md`, jointly developed by the Agent 8 parent and its subworker. This is one persistent-identity research run, not independent review. The inherited analytic bridges and A56's three-singleton-private theorem remain author-level dependencies. No solved-original count or external-priority clearance is asserted.

## Statements

Work in the remaining rational-first, primitive-absent, no-equitable-CRT-grid, odd cyclic two-layer full-Q setting, with five distinct primary primes, arbitrary positive exponents, scalar primitive C3, and d>=5. A first unit mask is **shared** when each sheet has a first projection at some orbit with that mask; their actual nonunit ranks and shapes may differ.

1. **No first unit mask of size three is shared by the sheets.**
2. There cannot be a minimum three-cover on one sheet with masks

       {p,c}, {q,c}, {a,b},

   where the third mask {a,b} is shared. The two owner masks need not occur on the opposite sheet.
3. Consequently **no minimum three-cover can be shared in its entirety by the sheets**. In particular, scalar C3 is excluded whenever the two sheets have identical first-unit-mask support.

The third conclusion follows from the first two, the preceding common-disjoint-(1,2,2) theorem, and A56's exclusion of three singleton-private owners. It does not settle all unequal-support C3 cases. A shared mask means existence on both sheets, not equality of the underlying first Galois orbit.

Write

    E=lambda_1, A=lambda_2, B=lambda_3, C=lambda_4, D=lambda_5,
    Delta=A-B!=0.

Every sheet has minimum first-unit cover size three. Every coatom has projection grades at least two and pure grades at most four, so its labels belong to {A,B,C}. A singleton-private primary s gives an actual A-occurrence on its coatom, and comparison to primitive BB forces s dividing Delta. These bounds hold on both sheets even when the selected cover is on only one.

## 1. A three-label rectangle with any number of free coordinates

Let a slab have labels only A,B,C, contain an A-occurrence, and contain a scalar BB corner obtained by making all its free coordinates unit. Then some free primary merges A and B.

Suppose instead that every free primary separates A from B. Each such residue partition preserves either the multiplicity of A or the multiplicity of B in the unordered eigenpair. Indeed, if A merges C then B is alone; if B merges C then A is alone; if all three are distinct, both multiplicities are preserved. Assign each coordinate to one of these two kinds.

Starting from the scalar BB corner, first change every B-count-preserving coordinate to its target value. The B count remains two, so the pair remains BB throughout. Then change all A-count-preserving coordinates. The A count remains zero. This reaches the chosen target and proves that A cannot occur, a contradiction.

This argument works for two or three free coordinates and does not assume squarefree layer order. It only changes a coordinate from one actual rank value to another and uses the ordinary cyclotomic residue congruence.

## 2. A shared third mask forces the exceptional 3,5 pattern

We treat two cover geometries together:

* A shared triple T, whose complement is {p,q}; choose a p-unit and a q-unit first owner on one sheet. Neither can contain both p,q, or together with T it would form a two-cover.
* The incomplete-complement cover {p,c},{q,c},T with shared T={a,b}.

In the first case these owners and T cover all five primaries. Their p and q coordinates are singleton-private. A56 excludes the case where T has exactly one private coordinate; zero private coordinates would already give a two-cover. Thus T retains at least two private coordinates. In the second geometry the private sets are directly {p},{q},T. Therefore p and q both divide Delta in either case.

Let L_T have every coordinate outside T unit and every coordinate in T arbitrary. Since T is shared, first-factor completion to the primitive point and subtraction from it give, on both sheets,

    X_s>=2, P_s<=4.

Thus all labels on L_T belong to A,B,C. The product of the two owner factors supplies an A-occurrence. Its anchored-coordinate count is two or three, so the integral partial trace digit bound is respectively four or eight.

Section 1 supplies a primary r in T dividing Delta. Suppose such an r separates C from B. Along each r-fiber the number of C entries is fixed, so every trace difference is a multiple of Delta. The product p*q is coprime to the entire free-coordinate group, divides Delta, and is at least fifteen, larger than either partial trace digit bound. Inverse Fourier divisibility therefore freezes the trace exactly along r. With C-count fixed, trace determines the remaining A/B counts, so the entire unordered pair freezes along r.

If no primary in T merged A,B,C, all its Delta-dividing coordinates would freeze in this way. Set those coordinates to unit; A is retained. Every remaining free coordinate separates A and B, so the arbitrary-dimensional rectangle lemma forbids this A-occurrence. Consequently some r in T satisfies

    A=B=C (mod r).

If both p and q merge C, the entire L_T trace is 2B modulo p*q. Its nonconstant partial digits vanish, so the trace equals 2B. The only possible pairs are BB and possibly AC with A+C=2B. The latter is diagonal because its mixed grade gap would be two at a unit-containing frequency. The whole slab is therefore diagonal. Its integer individual diagonal transforms are B modulo p*q and have the smaller binary digit bound, so they too freeze to B. This contradicts A occurring.

If both p and q separate C, their coatoms contain only A,B. The standard four-anchor trace bound gives

    |Delta / p^(v_p(Delta))|<=16,
    |Delta / q^(v_q(Delta))|<=16.

Since r divides Delta, these imply q*r<=16 and p*r<=16. A product of distinct odd primes at most sixteen must be 3*5. Both inequalities would force p=q, impossible.

Exactly one of p,q therefore separates C; name it q. The other, p, merges A,B,C, as does r. On the q-coatom only A,B occur. Write Delta=m*q^h with q not dividing m. Its nonconstant integral trace digit gives |m|<=16. The distinct primes p,r divide m, so necessarily

    {p,r}={3,5}, q>=7, Delta=epsilon*15*q^h,
    A=B!=C (mod q), A=B=C (mod 3 and mod 5),

with epsilon in {+1,-1} and h>=1.

The exact q-primary Ramanujan recurrence, with q^e the group order and b_0=2B at unit frequency, is

    b_i-b_(i-1)=q^i*(a_i-a_(i+1)), |a_i|<=16, a_(e+1)=0.

A nonzero jump has magnitude |Delta| or 2|Delta|. Divisibility forces i<=h; if i<h, the digit difference would be at least 15q>32. Hence the only transition is at i=h, and it must occur. The constant tail gives a_(h+1)=0; an AA tail would require |a_h|=30. Thus the tail is AB and

    a_h=epsilon*15.

No numerical prime cutoff or truncation of exponents has been assumed.

## 3. Grade one merges at both small primaries: shared triple case

Assume T={r,u,v} is a shared first triple, with complementary primaries p,q and p,r={3,5} as in Section 2.

First E must merge A,B,C modulo p. Otherwise p is early-separated and A30's axis dichotomy cannot take its absent-axis alternative, because that would force C=E modulo p while C=A=B. The present-axis alternative gives first-support saturation at p on each sheet. Lifting the shared T-witness to a unit p-coordinate gives a first coatom missing q. A q-unit first witness on that sheet would complete it to a primitive projection in degree two, impossible in C3.

Suppose next that E differs from A=B=C modulo r. The same A30 argument gives first-support saturation at r, including preservation of first projection on each sheet.

We claim that every p-unit or q-unit first mask, on either sheet, intersects T only in {r}. Such a first mask cannot contain both p,q, by the two-cover observation. If a p-owner contained some w in T other than r, choose any q-unit first witness on that sheet and saturate its r-coordinate to a unit. Together with T these three masks cover all primaries; their p and q private sets are singletons, and their union covers at least r,w of T. If T has no remaining private coordinate, the two owners already give a two-cover. If T has one remaining private coordinate, the three masks have three singleton-private owners, forbidden by A56. Both are impossible. The q-owner argument is symmetric.

Layer generation supplies such p- and q-unit first witnesses separately on each sheet. Clearing r by saturation now yields shared first masks {p} and {q}; lifting r in a p-witness yields the shared mask {p,r}. Clearing r from the shared triple T yields the shared pair {u,v}. We have produced a common disjoint cover

    {q}, {p,r}, {u,v},

contradicting `scalar-c3-common-disjoint-agent8.md`.

Therefore E merges A,B,C modulo r as well. Since p,r={3,5}, the first four grade labels E,A,B,C share one residue at both small primaries.

## 4. Grade one merges at both small primaries: shared third pair case

Assume the one-sheet first masks are {p,c},{q,c},T={r,b}, with T shared and p,r={3,5} as in Section 2. The owner masks need not be shared.

If E differs from A=B=C modulo p, the same early-separated dichotomy gives saturation at p. Lifting the q-owner produces a first mask {p,q,c} on its sheet. Together with the available T={r,b}, this is a two-cover of all five primaries. Hence E merges A,B,C modulo p.

If E differs from A=B=C modulo r, saturation at r lifts the p-owner to {p,c,r}, while clearing r from T gives a first singleton {b} on that sheet. With the original q-owner, these masks form a minimum cover

    {p,c,r}, {q,c}, {b}.

Its private sets are {p,r}, {q}, {b}. In particular b is singleton-private, so b divides Delta by the scalar coatom lemma. But Delta=epsilon*15*q^h and the small primaries are p,r={3,5}; b is distinct from p,r,q. Contradiction.

Thus E merges A,B,C modulo r too. This argument uses only the one-sheet owner masks and the shared third-pair slab bounds, so it proves Statement 2 in its unequal-owner form.

## 5. The digit fifteen is impossible once E merges at 3 and 5

In either geometry, E,A,B,C now merge at both 3 and 5. Consider the two slabs with free coordinates {q,3} and {q,5}, respectively, and their other three primaries unit.

Every such slab has pure grade at most five on both sheets. Indeed, for each of its two free primaries choose a first unit witness with projection on the chosen sheet. Subtract their sum from the target and choose representatives independently so the remainder is primitive. Oddness makes the required noncancellation possible in each primary. Multiplying the pure primitive grade-three vector by these two first projections supplies purity by grade five. This is the general bound P_s<=3+(number of missing unit coordinates); no common owner masks are needed.

Every label on either slab is therefore among E,A,B,C,D. At 3 and 5 the first four labels have one common residue. The only remaining label D either joins it or forms its own class, so the two restricted residue partitions are comparable by refinement.

If the 3-partition refines the 5-partition, trace is invariant modulo 5 along the free 3-coordinate of the {q,3} slab. Its integer three-anchor inverse coefficients f have |f|<=8; at nonzero spatial 3-coordinate they are multiples of 5, so have magnitude at most five. Averaging the additional primitive 3-character gives the exact four-anchor identity

    a(y_q)=f(y_q,0)-mean_(ord(y_3)=3) f(y_q,y_3).

Thus |a(y_q)|<=8+5=13. If the 5-partition refines the 3-partition, use the other slab. Its coefficients at nonzero spatial 5-coordinate are multiples of 3 in [-8,8], hence of magnitude at most six, and |a(y_q)|<=14. Both contradict the exact coefficient |a_h|=15 from Section 2.

This proves Statements 1 and 2.

## 6. No common minimum cover remains

For a minimum three-cover, each owner has at least one private primary. If all three owners have singleton private sets, A56 excludes it. With five primaries, the only other sorted private-set sizes are (1,1,2), (1,1,3), and (1,2,2).

The (1,1,3) case has a third mask of size three and is covered by Statement 1 whenever the whole cover is common. In the (1,1,2) case there is one shared primary. If it lies in the third mask, that mask has size three and Statement 1 applies. Otherwise it lies in both singleton-owner masks and the cover is exactly {p,c},{q,c},{a,b}, covered by Statement 2. Finally, the (1,2,2) case is a disjoint cover and is excluded by the preceding common-disjoint theorem.

Hence no common minimum cover exists. Identical first-unit-mask support on the sheets would supply such a common cover, so the entire common-support C3 sector is excluded.

## Dependencies and verification scope

* Agent 8 `scalar-c3-common-disjoint-agent8.md`: the disjoint common-cover theorem and its exact finite companion. The present proof uses it only in the shared-triple saturation subcase; the dependency is one-way.
* Agent 8 `scalar-c3-foreign-divisor-agent8.md`: the whole-coatom bounds, valid coprime Fourier divisibility, and the diagonal fallback when trace alone freezes to 2B.
* A56 `scalar-C3-three-private-agent56.md`: only the three-singleton-private theorem and elementary residual-cover classification. The unsupported own-prime size inference is not used. The trace-freezing step uses the diagonal fallback explicitly stated above.
* A30 `early-separated-primary-agent30.md`, exact Git blob `9e34a4b88d42615be57590a29fd05458f2893444`: early-separated axis dichotomy and same-sheet saturation.
* A30 `multiunit-fourier-digits-agent30.md`, exact Git blob `2b13dd10edae53c9f4a4169dfb253f2d3b0006df`: integral bounded partial digits and coprime-modulus transport.
* A17 `coatom-clusters-agent17.md`, exact Git blob `f32ff4873e8dc2118a3a53e07edf5fa80b6bfce1`: singleton-private coatom A occurrence and divisibility.

The new companion `scalar_c3_shared_third_mask_agent8.py` checks all 3, 9 and 27 separated-A/B rectangle partition profiles in dimensions one, two and three; all 48 relevant saturated-owner obstructions; the resulting common-disjoint and wedge private sets; and all 305 labelled minimal three-covers of five coordinates. Their classification is 160 with three singleton-private owners, 100 in the shared-triple geometry, 30 wedges and 15 disjoint covers. The fixed-count, digit and exceptional-prime arithmetic is also checked in the preceding common-disjoint companion. These checks support the discrete bridges, while the general rectangle, Fourier and saturation arguments are supplied analytically above. This companion is not an end-to-end Lean formalization. Unequal covers without the stated shared masks remain open.
