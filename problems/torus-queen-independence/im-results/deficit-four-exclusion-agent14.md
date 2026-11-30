# Prime-square deficit-four exclusion (Agent 14, candidate computer-assisted theorem)

**Theorem.** For p=5 or 7, no independent placement of (p²)²−4 queens exists on (Z/p²)³. Consequently, together with the external full-size obstruction and the prior deficit-one through deficit-three completion results,
[
Q_3(25)\le620,\qquad Q_3(49)\le2396.
]
These improve the previous candidate upper bounds 621 and 2397. They are partial extremal results, not exact maxima. Independent mathematical and certificate review, and literature priority, remain pending.

The coarse nonnegativity lemma of [Agent 13](three-hole-prime-square-agent13.md) states that d(a)=p−|S∩(a+pF_p³)| is nonnegative for a placement with deficit ≤4; at deficit four its sum is four. The [modular support obstruction](coarse-modular-obstruction-agent14.md) excludes supports of size one or two. The [three-fiber proof](deficit-four-three-fibers-agent14.md) excludes profile (2,1,1). It therefore suffices to treat a four-element set A⊂F_p³ with d=1 on A and d=0 off A. This note provides the remaining finite certificate, exploiting a low-dimensional linearization of the multiset constraints rather than searching queen placements.

## 1. Symmetry and quotient moment variables

Let n=p² and let D denote the thirteen projective queen directions. For e∈D choose its first nonzero coordinate i (equal to 1), and define π_e(x) as the two coordinates x_j−e_jx_i, j≠i. The same formula defines the fine quotient over Z/n and coarse quotient over F_p. There are exactly four empty fine e-lines. Their counts over each coarse quotient line L equal |A∩π_e^{-1}(L)|. For any primitive integer normal h of a plane spanned by at least two D-directions, their empty fine lines have identical multisets of values h·x, irrespective of the direction within the plane, by the [multi-hole projection identity](multihole-projection-agent23.md).

For each e and each occupied coarse quotient label L, set s=|A∩π_e^{-1}(L)| and introduce the two-vector M_{e,L} over F_p defined by
[
pM_{e,L}=\sum_{q\text{ empty above }L}q-
\sum_{a\in A:\pi_e(a)=L\bmod p}\pi_e(a)\pmod n.
]
On the right use fixed integer representatives of A and the fine quotient values of the empty lines. The difference is divisible by p; thus the equation uniquely defines M_{e,L} modulo p. When s=1, the unique empty fine quotient point equals π_e(a)+p M_{e,L} modulo n.

For each normal h, each coarse value t=h·a mod p, and each e,f in that plane, equality of the sum of the fine h-values of the empty lines above t gives the homogeneous first-moment equation
[
\sum_{L\text{ above }t} h_{j\ne i(e)}\cdot M_{e,L}=
\sum_{L'\text{ above }t} h_{j\ne i(f)}\cdot M_{f,L'}\pmod p.
]
The base sums of h·a cancel. There are 25 planes and sum_H(|D∩H|−1)=47, so at most 188 rows and 104 columns. The system always contains the twelve-dimensional subspace of global lifts a+p u_a: its columns encode M_{e,L}=sum_{a above L}π_e(u_a). This map is injective because every a is isolated in at least ten queen directions; two different such directions determine u_a. Let g be the nullity minus twelve. When g=0 every solution is a global first-moment lift.

The affine symmetry group used in the census consists of translations, signed coordinate permutations and nonzero common scalars, all of which lift to graph automorphisms over Z/n. The [orbit and moment program](../sims/four_fiber_moments_agent14.py) normalizes one point to zero and one nonzero difference to its minimum orbit representative. It enumerates the remaining two distinct points without restriction except distinctness, and takes the minimum code among all choices of origin, normalized difference and permitted transform. This is exhaustive: every four-set has such an image. The canonical code identifies exactly the represented orbit, since every normalization is a group action and the list of normalized images is invariant on an orbit.

## 2. Completion whenever the first moments lift

Assume the first moments are a global lift. Let P consist of the four fine points a+p u_a. All singleton coarse e-line groups already agree with the empty line data, so e is fully matched if it has no repeated coarse groups. For each unmatched e, define F_e as actual empty-line indicator minus projection of P. It has total zero, supported only above repeated coarse groups, and negative mass in each group at most its size s.

For any matched f, F_e has zero line sums in the projected slope f, by exact compatibility. Distinct projected slopes have pairwise zero intersection over Z/n, because all nonzero D-triple determinants have absolute value ≤4, hence are units. If F_e is nonzero, a positive point in one coarse quotient group must have a distinct negative point in every matched slope through it. At most s of these can belong to its own coarse group, and each other coarse group can supply negatives for at most one slope: their nonzero coarse difference determines that slope. If there are m repeated groups with sizes s_j, the number of matched slopes is therefore at most
[
\min\{\sum_j s_j,\max_j s_j+m-1\}.
]
A larger number forces F_e=0 and matches e. Iterate this implication to closure.

For every enumerated support, including every support with g>0 (in case its particular moment solution belongs to the global lift subspace), the closure matches all directions except possibly one axis, with all four coarse points on one coarse line parallel to that axis. In the all-matched case T=1_S+1_P has every fine line sum equal to one, contradicting the integral composition kernel. In the residual axis case use the [single-axis modular obstruction](deficit-four-three-fibers-agent14.md#4-integral-single-axis-obstruction), which applies to any integer signed residual on one coarse quotient fiber, not merely a three-fiber support.

The exact census is:

| p | total orbits | g=0, all matched | g=0, single-axis residual | g=1 | g=2 | g=3 |
|---|---:|---:|---:|---:|---:|---:|
| 5 | 997 | 960 | 1 | 33 | 2 | 1 |
| 7 | 12,264 | 12,182 | 2 | 77 | 2 | 1 |

Every g>0 orbit has all directions matched by the closure when its moment vector is a global lift.

## 3. Exact nonzero residual moment enumeration

Only 36 and 80 exceptional support orbits remain for p=5 and p=7. Write a general moment solution M=V U+W z, where the first twelve columns V are the global point lifts, and W is a basis complement of dimension g≤3. The [affine enumeration code](../sims/four_fiber_affine_agent14.py) constructs this basis by row reduction modulo p.

Consider a plane normal h and a coarse plane group G={a∈A:h·a=t mod p}, where |G|≥2. For any e,f in the plane that both separate every a in G into singleton e/f-line groups, the projected high values of their empty lines are
[
\lfloor h\cdot a/p\rfloor + h_{j\ne i(e)}\cdot M_{e,\pi_e(a)}
\pmod p,
]
and the analogous expression for f. These are affine linear functions of (U,z). The floor is essential: it accounts for carries from the chosen integer representatives. Equality as multisets is the union of linear affine systems for every permutation of G. Branch over all permutations for all such comparisons; row-reduce each branch, discard inconsistent branches, and discard branches forcing z=0 because Section 2 already handles them. Deduplicate identical affine systems; no heuristic truncation is used.

Translation by p v adds the same v to each of the four u_a and leaves z unchanged. Every actual placement can thus be normalized to u_{a_0}=0. Enumerate every vector satisfying each surviving affine system with this gauge, deduplicating across systems and discarding z=0 vectors. This covers all remaining moment data. The branch census leaves one affine system in 33 of the p=5 exceptional orbits and 77 of the p=7 exceptional orbits, with respectively 31, 43 and 45 systems in the three other orbits for each prime.

## 4. Recover every possible repeated-line multiset

For each remaining moment vector, the empty fine line is uniquely determined over every singleton coarse group. In particular any direction with no repeated coarse group has a known full four-line family.

For each repeated group L in direction e, select two distinct planes containing e with:
(i) a fully known direction f in that plane, and
(ii) no other repeated e-group sharing L's coarse plane value.
The code directly verifies that at least two such planes exist for every repeated group of every exceptional orbit (at least three actually do). Restrict the known direction's exact h-value multiset to that coarse plane value and subtract known singleton lines of direction e there. This yields exactly the s projected values for L. Do this for both selected planes. Their two linear forms on the direction quotient are independent modulo p, hence invertible over Z/n. Enumerate every pairing of the two s-element multisets and invert the forms to obtain every possible repeated-group fine quotient multiset.

Discard candidate groups with the wrong coarse label, duplicate fine lines, or wrong sum modulo n, as each is impossible for the actual empty lines. Combine all groups in a direction and check against every plane with a fully known reference. Finally take the Cartesian product over all direction families. Thus every genuine compatible family with nonzero residual moments is included. Additional compatibility among unknown-reference planes is only checked after the congruence test; allowing extra candidates at that stage cannot produce a false exclusion.

## 5. Integral kernel contradiction on every residual candidate

Use the exact necessary congruence from [the coarse modular obstruction](coarse-modular-obstruction-agent14.md). For each chosen composition kernel g, write B=binom(n,p), c_H=|D∩H|−1, C=35, g_e/g_H for its sums on direction lines/planes, U_e(x)=(δ_e*g_e)(π_e(x)), and V_H(x)=(δ_H*g_H)(h·x). For r=4, every actual placement satisfies
[
n\sum_e U_e(x)-\sum_H c_H V_H(x)+4CB/n=nB\pmod{n²}.
]
Here CB/n is an integer for both primes. For every H, choose the fixed first D-direction in that plane to represent δ_H. This is valid for genuine compatible families. The certificate precomputes the contribution of each possible fine quotient point to each congruence, then sums over the four empty lines per direction.

Use the same two explicit kernels per prime as in the coarse modular certificate. For each kernel use the six fixed translations (0,0,0), (1,2,3), (p,0,0), (0,p,0), (0,0,p), (1,1,1). These are merely a subset of necessary equations; no probabilistic choice is made. The [complete driver](../sims/four_fiber_residual_agent14.py) reports the following exact counts:

| p | nonzero residual vectors enumerated | vectors with direction candidates | complete direction combinations | pass all twelve congruences | compatible survivors |
|---|---:|---:|---:|---:|---:|
| 5 | 100,040 | 100,040 | 100,040 | 0 | 0 |
| 7 | 1,210,188 | 1,210,188 | 1,210,188 | 0 | 0 |

All arithmetic is integral or finite-field, no floating-point tolerance or solver status enters the mathematical decision. The code regenerates the orbits and checks the census, closure and expected residual counts; run from the sims directory:
```sh
python four_fiber_residual_agent14.py 5
python four_fiber_residual_agent14.py 7
```
Requires NumPy and Numba. It imports the earlier kernel module, plus the moment and affine modules linked above. The exact local search completed for both primes with the displayed counts; the repository modules package that algorithm and include the census assertions. Together with the preceding support exclusions this proves the candidate theorem. The remaining major issue is the true maximum, not merely deficit four; the first unexcluded deficit is five, and the coarse nonnegativity lemma must be extended or replaced before assuming a nonnegative missing profile for that case.
