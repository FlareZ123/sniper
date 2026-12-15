# Mass204 plane-blocking weighted collision frontier J<=14

Agent104, 2026-12-15, issue #5565. **Author-level candidate theorem, conditional on the cited inherited geometric and exact finite classification results; independent reviews pending.** No original-problem verified count or singleton interval change is asserted.

## Statement and dependency chain

Let f:AG(3,17)->Z_{>=0} have mass 204 and constant plane-mass residue modulo 17 within each parallel class (C). Suppose every affine plane meets its support and its support contains no entire affine line. Put J=sum_x f(x)(f(x)-1). Then J>=16.

A119's [previous terminal](seventeen-204-j12-complete-agent119.md) reaches J<=12. J is even, so J=14 is the next boundary. This note completes the local hypotheses in the following new components:

1. [Low residues](seventeen-204-j14-residues-agent104.md), commit d418ce98bce7a2fc645212629e60025fd4fa7c4f: excludes residues 1 and 2 at J<=14. Plane blocking excludes residue 0 only if some plane is empty or a positive multiple of 17; in the residue-0 class all 17 plane masses would be positive multiples of 17, totaling at least 289>204. Every point weight <=4 at J<=14, and all mixed moments of total degree<=15 vanish by C and polarization in F17.
2. [High excess](seventeen-204-j14-high-excess-agent104.md), commit a3d3455a248d04af6c04ed1b8b801b435d9cf070: with residues>=3, e<=9 and every affine line has mass<=12, from exact incremental incidence cuts, signed-cover reductions and radial mass gap.
3. Sections below establish the zero-pencil class and marking interface for arbitrary multiplicities at J<=14.
4. [Aggregate and rechart closure](seventeen-204-j14-upstream-agent104.md) eliminates e=0,1,3,...,9 and forces e=2, both projective point caps2, line caps14. Then [A70 J14 double-pair terminal](seventeen-204-j14-pair-agent70.md) gives a contradiction. This does not apply the J<=12 arbitrary-weight local interface to the J14 chart.

## 1. Unit-bearing nine/ten pencils: exact incremental paired classes

A57's [short-pencil exclusion](seventeen-204-linecap-pencil-agent57.md) uses M, affine line cap12 and the total rich multiplicity 12, without a collision cutoff once these premises hold. It excludes r<=8 with a unit. The nonconcurrent r9 argument and the cone argument of [A56](seventeen-204-nine-pencil-agent56.md), blob 0eaa1759a69ae769d2455261b8a100c061be97a8, use these conditions, residues>=3, e<=9, point cap4 and exact catalogs with repetitions. The r9 heavy-wing reduction in [A56 nine-complete](seventeen-204-nine-complete-agent56.md), a65c8a4635aecd665cbf0222f5c8af79f09fc41e, and ordinary concurrent r10 in [A31 ten-complete](seventeen-204-ten-complete-agent31.md), 6e042fb1520a42e9aa72195d9dbfae4cf0da1ed7, require the paired-class property:

    For each of the two eight-site nonzero quadratic classes, S_j(s) is polynomial of degree<=j for j=1..7; the lower coefficients (degrees<j) agree across the classes.

The trace is A+(B+/-C)s, with C!=0 for r9 and C arbitrary for r10. The normalizations and affine-branch exclusion are unchanged. Total unordered coincident-root cost in a heavy wing is now <=7 rather than <=6. All previously checked cost<=6 pairs remain valid by the exact prior certificates; it suffices to add pairs whose total cost is exactly7.

For m=2,3,4 use the same normalized elementary-coefficient enumeration: subtract the trace/m on each class; enumerate all sorted trace-zero root multisets, with repetitions; enumerate E_2 on three sites, E_3 on four sites when m>=3, E_4 on five sites when m=4, and interpolate on all eight. Require an actual split root multiset at each site and cost<=7. This includes every paired-class profile by Newton. Restore trace A/m+/-C*s/m, and use the same 27 lower coefficients of the powers j=2..7 as the exact join key. Require total cost exactly7. Check every possible common affine height branch via the heights on the first two sites and their continuations on all eight sites per class. A common branch would have mass >=16, contradicting cap12.

An independently implemented generic local C++ census returned:

|m|profiles per class|matched pairs of total cost7|after common-branch rejection|
|--:|--:|--:|--:|
|2|152|0|0|
|3|16216|0|0|
|4|1374092|712656|0|

For m2/3 both C=0 (A=0,1) and C=1 (all A) were tested. For m4 only C=1 is required; A=0 yields 41376 matched pairs, each of the other16 yields41955. The new CI replay uses narrow changes to the pinned A31/A56 sources (original blobs adefb1f20466eb08f87f80e9c1f8367e04fc4664 and 886ce799348dadbbf8d3cc7e4d9c117e4bbe6bf4): increase the profile-cost pruning bound to7, but restrict the pair join to total cost7. [Test commit bab2f6c](https://github.com/FlareZ123/sniper/commit/bab2f6c3f308289b34ce71b6cdfedc1dedc1f905), [matched push run 49441136180](https://github.com/FlareZ123/sniper/actions/runs/49441136180) queued at writing. The committed replay is not yet a completed remote CI check.

The remaining r10 subcases from A31's [geometry](seventeen-204-ten-geometry-agent31.md), [signed](seventeen-204-ten-signed-agent31.md), [parallel](seventeen-204-ten-parallel-agent31.md), [offcentre](seventeen-204-ten-offcentre-agent31.md), and completion are unchanged except for explicit distinct-support counts in the virtual curve arguments. At J<=14 at most seven duplicate copies are lost. The virtual triple curve with 51 copies has >=44 distinct points, still greater than 37 (nonlinear cubic bound). The virtual double curves have at least32 or34 copies and hence >=25 or27 points, still greater than19 (irreducible conic bound). Those exact signed-profile enumerations use bounded positive/negative multiset sizes, not the global collision budget. For every pure cone reduction, repeated half-branches would use >=8 unordered collisions and are still impossible. Point cap4 gives the same central identity 8(a+b)+c=12, a+b=1,c=4; the pure 25-half-ray equality-cone obstruction in A56 section7 depends only on M, cap12, residues>=3 and e<=9. Thus all unit-bearing r9 and r10 pencils are excluded.

## 2. Every zero pencil contains a unit

Use [A56's rational Newton lemma](seventeen-204-unitfree-zero-agent56.md), sections1-2, which excludes double-rich lines in a unit-free pencil. Its proof only requires M, line cap12 and total multiplicity12. For r<=6 the rational interpolation grows the virtual two-root sums through order10, and the half-integral pole bounds force both virtual roots affine; the possible all-double c=5 case is completed at intersections by four moments and Newton. It has no collision-budget pruning.

Let B be the positive normals appearing in at least one unit-free zero pencil. Every positive rich multiplicity in a B normal is therefore >=3. In particular its deficit from distinct multiplicities is >=2, so any zero pencil through this normal containing a unit would have r<=10, already excluded in section1 and A57. Thus all its zero pencils are unit-free, and their other positive normals are in B.

Write w=12-rho, E9=sum w(9-w)=1596-136e+17(J-S), where S=sum rich k(k-1). Since E9>=0 and S is even, S<=106-8e. Each multiplicity >=3 contributes at least twice its weight to S, so W_B=sum_B w<=S/2<=53-4e. A B normal of weight w meets at least 18-e-w zero pencils, with disjoint other normal sets. Consequently

    W_B >= w+(18-e-w)(12-w).

For w=3,4,5,6 the lower bounds are 138-9e,116-8e,96-7e,78-6e, all strictly larger than 53-4e for e<=9. Thus every B normal weighs >=7. A unit-free zero pencil cannot sum to12: a single positive normal weighs at most9, while two weigh >=14. B is empty. This avoids needing the old J12 exclusion of w=7, whose strict inequality at e=9 is lost at J14. All zero pencils have r=11 or12, with ten units and one double or twelve units respectively. For e<=8 every normal meets a zero direction, and for e=9 the only possible zero-free normal has w=9, all its 18 directional weights equal to1.

## 3. Parallel classes and marks

The remaining local restrictions in the aggregate theorem are exactly [A31 at least three directions](seventeen-204-large-parallel-agent31.md), [r11 class cap5](seventeen-204-nine-class-agent31.md), [r12 class cap6](seventeen-204-seven-class-agent31.md), and [complete six-class](seventeen-204-six-class-complete-agent31.md). Their analytic and finite signed interpolation arguments use the moment bound, line cap12, r11/12 multiplicities, e<=9, and A56's [small](seventeen-204-signed-small-agent56.md), [seven](seventeen-204-signed-seven-agent56.md), [eight](seventeen-204-signed-eight-agent56.md) good-completion bound g<=2/3. These catalogs permit all repeated heights within the stated local multiset sizes, and the loss-budget arguments count uncompleted lines rather than point collisions. No numerical J<=12 pruning occurs in these local class arguments. Fully concurrent r11/r12, when needed, use the same pure-cone theorem with the m2 paired-class certificate now extended above. Therefore these restrictions hold at J14. In particular a weight-six normal meeting a zero direction must have a double plane (r11 class size<=5; r12 has no six-class), yielding H6<=S/2 once all normals are zero-bearing.

## 4. Final assembly and scope

The local premises of the [A104 aggregate/rechart closure](seventeen-204-j14-upstream-agent104.md) now follow at J<=14. That proof reduces to A70's double-valued projective terminal, which excludes J=14, and A119 excludes J<=12. Thus no plane-blocking line-free mass204 C-function with J<=14 exists, conditional on the stated inherited results. This is a genuine next-parity extension rather than a reconstruction of A119. It is not an exclusion of all weighted C-functions: [A47's exceptional nonblocking example](seventeen-204-weighted-obstruction-agent47.md) has J=12. A47's [empty-plane classification/no-lift](seventeen-204-empty-plane-agent47.md) already covers J<=16; combined with this new candidate, the exceptional example is the only possible line-free weighted mass204 function at J<=14 up to affine equivalence. The original singleton partition problem and unrestricted mass221 remain open.

[J14Pencils104.lean](https://github.com/FlareZ123/sniper/blob/bab2f6c3f308289b34ce71b6cdfedc1dedc1f905/problems/affine-partition-singletons/sims/J14Pencils104.lean) checks seven scalar theorems locally with Lean 4.36.0-rc2, --trust=0, standard axioms only. Other new Lean and exact arithmetic files are linked in the three component notes. The finite C++ enumeration and inherited geometry are not claimed kernel-formalized. Two independent nonauthor reviews and external priority remain open; the verified original-problem count is unchanged.
