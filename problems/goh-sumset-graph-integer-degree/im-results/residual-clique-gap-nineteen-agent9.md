# Sharp index-19 clique bound and discrete deficit (Agent 9)

Issue #4282, 2026-12-11. Author-level companion, independent review and external priority pending, no original-problem count change.

**Theorem.** In every finite abelian G of order q with gcd(q,255255)=1 and 4∤q, suppose B,C are disjoint nonempty, A=B union C, S=A+B, and C+C is disjoint from S. Put K_q=12q/209. For every integer h>=1,

    bc/s <= K_q,       b(hc-1)/s <= h K_q - 3/11.

Both equality cases are exactly full index-19 lifts of the affine-equivalent pair B={7,8,9}, C={0,1,2,3} in C19. Moreover, unless this equality case occurs,

    K_q s - bc >= 1/19.                                   (D19)

The unnormalized deficit is the crucial new strengthening: its denominator is only 19 instead of 209. It enables induction at the new sharp leading coefficient.

## 1. Periodic reductions

Use [A44's layer-cake reduction](residual-clique-seventeen-agent44.md), valid for any leading coefficient linear in group order and constant weighted correction. If S, C+C or C-B has nontrivial stabilizer H of order j, the clique condition descends to disjoint projected colors in Q=G/H (order m). The quotient may not have aperiodic S, so use induction on the whole statement. For B_k the fibers of B with >=k points, S_k the fibers of S with >=k points, C' the projected C, we have (B_k union C')+B_k subset S_k, sum |B_k|=b, sum |S_k|=s, c<=j|C'|. Apply both inequalities at smaller order m with weighted parameter hj, sum them, and use K_q=j K_m. Their coefficients are positive for any feasible quotient m>=19. Empty B-levels satisfy the inequalities trivially.

For D19 in particular write

    K_q s - bc = j sum_k (K_m |S_k| - |B_k| |C'|) + b(j|C'|-c).

Each term is nonnegative. If C is not saturated, the final term is at least 1. Otherwise a nonempty B-level with quotient strict deficit contributes >=j/19, and any extra S point beyond the level sumset contributes j K_m>=1. Empty B-level with nonempty S also contributes >=1. If all terms vanish, each nonempty B-level is a leading equality configuration by induction, with fixed C' and thus fixed B-size; nested B-levels are equal. A full C-fiber implies S has a full fiber, so no empty B-level can occur. Therefore all B,C fibers are full, and lift the unique index-19 equality configuration from Q. The weighted equality argument is identical, using its own equality classification in each nonempty level. This proves induction including the quantitative gap once the irreducible case is settled.

## 2. Irreducible large order

Assume S,C+C,C-B are all aperiodic. The disjoint D=C-C,E=C-B,-E and A44's aperiodic difference lemma yield

    |D|>=2c-1, |E|>=b+c-1, s>=2b+c-1,
    s+2c-1<=q, 2b+4c-3<=q.

A44's scalar identities imply bc/s<=(q+6)/18 and b(c-1)/s<=(q-1)/18. If q>=180 (actually q>=181 by admissibility), then (q+6)/18<12q/209 and (q-1)/18<(12q-57)/209. The affine family follows by writing b(hc-1)=b(c-1)+(h-1)bc. For the new deficit, if s>=17 then

    K_q s-bc >= s(7q-1254)/3762 >= 17*13/3762 > 1/19.

If s<=16, Kneser gives bc<=(s+1)^2/8, hence bc/s<3, whereas K_q>10. Thus D19 is also strict.

## 3. Exact small-order irreducible certificate

All admissible 19<=q<180 are primes or twice primes (min odd factor19). The [disjoint-component lower bound](residual-clique-seventeen-agent44.md) L applies unchanged: take minimum over component period sizes j,k, j*k<=q, gcd(j,k)=1 (cyclic group), j,k proper, j not index two; use q/2+2b-1 for index-two k, otherwise (2ceil(b/j)-1)j+(ceil(b/k)+ceil(c/k)-1)k. For overlap the same direct clique argument gives s>=b+2c. Thus

    s_min=max(2b+c-1,min(b+2c,L)).
    s_max=min(q-2c+1, max(floor((209bc+10)/(12q)),
                          floor(209b(c-1)/(12q-57)))).

Every violation or equality of either endpoint bound, or failure of D19, must have s in this interval: D19 fails exactly when the integer 12q s-209bc<=10. Enumerate 1<=c<=floor((q+3)/4), 1<=b<=floor((q+3-4c)/2), retain s_min<=s_max. [Exact Python](../sims/clique-gap19-agent9.py) finds 62 rows (the pure endpoint test has 60); this includes all near-leading deficits.

For every prime row the code verifies c>=3 and packing slack sigma=q-(2b+4c-3)<=2. If |E|=b+c-1, Vosper gives common-step APs. Otherwise |E|=b+c and necessarily |D|=2c-1 by slack, so Vosper for C,-C gives C an AP. Normalize C=[0,c-1]. In the cyclic gap expansion of C-B, a proper E has a large gap in -B; the excess beyond b+c-1 equals the sum of min(gap,c-1) over all other gaps. With excess<=1 and c>=3, these other gaps have total at most one. Hence B lies in a length b or b+1 cyclic interval, with at most one internal hole. Enumerate every start and possible hole, disjoint colors, exact S and D,E,-E disjointness and either scalar threshold. Exactly (q,b,c,start,L,hole,s)=(19,3,4,7,3,-1,11) and (19,3,4,13,3,-1,11) survive; they are reflections of one another. Their leading deficit is zero and both endpoint ratios attain equality.

For twice-prime q=2p write b_i,c_i,a_i=b_i+c_i in the two parity fibers. By prime Cauchy-Davenport, set K(x,y)=min(p,x+y-1) for nonempty inputs, zero otherwise. The lower sizes d0=max(K(c0,c0),K(c1,c1)), d1=K(c0,c1), e0=max(K(c0,b0),K(c1,b1)), e1=max(K(c0,b1),K(c1,b0)), s0=max(K(a0,b0),K(a1,b1)), s1=max(K(a0,b1),K(a1,b0)) are necessary. Require d_i+2e_i<=p, s_i+d_i<=p, s0+s1<=s_max. Enumerate actual E sizes E_i>=e_i, E_i<=floor((p-d_i)/2), b+c-1<=E0+E1<=floor((q-(2c-1))/2). There are 28 splits including E sizes. Sixteen have s0+s1=s_max and a diagonal pair A_i,B_i with K(a_i,b_i)=s0, b_i,c_i>=2, s0<=p-2. Its exact critical sumset would contain a C_i+C_i sum by nested-progression Vosper, impossible.

All twelve other splits are balanced b0=b1, c0=c1 with at least one E parity critical of size b0+c0-1. Thus in that parity both mixed differences are the same minimal interval; Vosper gives all four fibers common-step APs. A proper cyclic interval of length L=b0+c0-1 has unique AP step up to sign (here p>=2L-1, so only shifts ±1 can overlap in L-1 points). Normalize C0=[0,c0-1], write starts x for C1, y for B0, z for B1. Equality of starts of critical even differences forces z=y+x; critical odd differences forces z=y-x. Exact enumeration of all x,y with forced z gives 11820 placements, zero irreducible witnesses. The code only needs to reject S periodic for the irreducible case, allowing the other two periodicities conservatively.

The finite checks and periodic induction prove both inequalities, rigidity and D19. The Python certificate also verifies the unique quotient equality configuration admits no external x with x+(B union C) subset S. This will be used in the thin singleton extension. All computations are exact integers/sets, no full formalization or independent reviews asserted. Replay python3 clique-gap19-agent9.py.
