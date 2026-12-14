# Complete degree-five mixed primitive M3 exclusion: final disjoint cover

Agent 2, 2026-12-14, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic subclass theorem; independent reconstruction of the new argument and its standing graph/Fourier dependencies, and scoped external priority, remain pending. No new solved-original count.

## Result

In the rational-first, primitive-absent, no-equitable-CRT-grid, odd cyclic two-layer setting with five distinct primary primes and full degree d=5, a primitive genuinely mixed M3=(3,4) block is impossible, for arbitrary positive prime exponents.

The preceding [A44 small-product closure](small-private-m3-agent44.md) (blob `19134169aed3c67502c428134c0a3392bb5a08ba`), its large-product predecessor, and [A17 three-singleton theorem](mixed-coatom-transport-agent17.md) (blob `2416a727cf37610517cd3e95d16db1498d5e2e14`) reduce the remaining minimum cover to disjoint private unit masks P={p}, Q={q,r}, R={s,t}, with every first unit mask of size at most two and p never paired on either sheet. [Our preceding singleton-separation proof](disjoint-m3-unseparated-agent2.md) (blob `2c5bb60423629f524bb9590bb6fbfc40eb7fccaa`) forces p to separate grades 3 and 4. We close this last case by two arguments: a high crossed corner transports through p and contradicts its lower coatom, so each two-primary pair contains a divisor of the grade-2/grade-4 gap; the separated coatom digit bound then forces precisely the divisors 3 and 5, whose identical residue partitions contradict exact trace variation.

This is a proof for arbitrary exponents, not a graph-size or prime-power search. A preliminary compressed-rank exploration motivated the high-corner argument but is not used in the proof.

## 1. Standing notation, inputs and rank boxes

The distinct integral adjacency eigenvalues at grades 1,...,5 are E,A,B,C,D. Put

    X=A-C,   Y=B-C,   Z=D-B.

Thus X,Y,Z are all nonzero. A rank in a primary coordinate is the exponent of the frequency character order; maximal rank is called unit. The selected minimum-cover first factors P,Q,R are genuinely mixed M1, and each upgrades to a full block at degree two. Each maximum-rank product of two distinct selected factors is exactly M2 (pair AB); the maximum-rank triple is the primitive M3 (pair BC). These claims and the lower bounds from completing a unit mask are the standing [terminal mixed](terminal-mixed-agent17.md) results (blob `02cd8a0b72b62c12b86ef3dd582e7a07076d4067`). The odd-primary rank-sum rule is exact: unequal ranks sum to their maximum, two equal ranks can sum to any rank at most that rank, and CRT choices across primaries are independent. In particular two same-rank terms at an odd prime can retain their maximal rank. There is no assumption that the first sheet supports coincide globally.

For any primary w let L_w denote the full coatom slab with all other primaries unit. The maximum-rank Q+R tuple has p-rank N_p=max(rank_p Q,rank_p R)<e_p and pair AB, whereas the primitive pair is BC. Ordinary unordered residue transport modulo p gives p|X. The preceding singleton-separation theorem gives p not dividing Y.

Write L_Q for the entire q,r-variable slab with p,s,t unit; L_R for the entire s,t-variable slab with p,q,r unit. The upper Q box restricts the two free ranks to

    j_u >= N_u=max(rank_u P,rank_u R), u in {q,r}.

The lower corner (N_q,N_r) is the P+R maximum tuple, pair AB; the upper corner is primitive BC. The analogous upper R box uses max(rank_u P,rank_u Q). On either full pair slab, and on any coatom contained in it, both projection degrees are >=2 and both pure degrees >=3 (complete to primitive with the missing mixed factor). Conversely, duplicating the owner of the free coordinates in the selected three-word attains every such rank tuple by four mixed first factors: Q,Q,P,R for L_Q, R,R,P,Q for L_R, and P,P,Q,R for L_p. The two repeated unit factors can realize every free rank; on all other coordinates a unit can be retained by the odd-primary rank rule. Thus both projection degrees are <=4 and both pure degrees <=5. By the standing unit-containing consecutive-mixed-block lemma, the only unordered pairs on these full slabs are AB,BB,BC,CC,CD (an unequal diagonal pair containing grade 5 would have a projection degree 5, so is also excluded). Relative to B+C their trace offsets are X,Y,0,-Y,Z.

We use the exact Fourier trace rigidity of [A39 multi-unit anchors](multiple-unit-anchors-agent39.md) (blob `c48c9f21d1fd9f8d7e5ac7c8779221e810ada10a`) and [A17 terminal mixed](terminal-mixed-agent17.md): on an entire S-unit slab the normalized complementary inverse trace coefficients are integers bounded in magnitude by 2^|S|. If the trace is invariant modulo an alien modulus M (coprime to the free group order) along a free coordinate and M>2^|S|, it is exactly invariant along that coordinate. For completeness, subtract the trace at a fixed value of that coordinate; the remainder is pointwise a multiple of M, and its inverse Fourier digits at nonzero spatial order on that coordinate are integral and divisible by M. They must vanish by the bound. The bound follows from averaging the ternary within-layer indicator transform over the primitive characters of the anchored primary factors: an alternating sum of 2^|S| averages, half positive and half negative, each in [0,2]. Rationality and algebraic integrality follow from integral trace and the independent Galois-unit invariance. We only infer this rigidity from a congruence on an entire slab.

Finally no primary can be first-support saturated. If p were saturated, lift Q to a p-unit first mask; if a primary u different from p were saturated, lift P to a u-unit first mask. Both contradict the isolated singleton/size cap. The [A30 early-separated axis dichotomy](early-separated-primary-agent30.md) (blob `9e34a4b88d42615be57590a29fd05458f2893444`) says that if E differs from both A,B modulo a primary, then either it is saturated, or A=B and E=C modulo that primary (as well as principal/contrast constraints). Thus at any primary merging A=B=C, E also merges with them. Nonindiscreteness of the nonprincipal residue partition (standing no-grid theorem) then forces D isolated modulo that primary.

## 2. Strengthened high-corner transport: a divisor in each pair

We prove the Q assertion; interchange Q,R for the other. Let z be the maximum-rank Q+R tuple, of pair AB, p-rank N_p, and units on q,r,s,t. Consider an arbitrary x in the upper Q box, with p,s,t unit and free ranks j_q,j_r. Construct y with the same q,r,s,t ranks as x and with p-rank N_p by adding Q to z. On q,r two units can realize the prescribed ranks. On s,t the unit of z stays unit. On p the rank of the added Q is <=N_p, so the sum can retain N_p. Every coordinate can be chosen independently; hence y is attained by an M2 times M1 product, and upgrading gives

    projection_s(y) <= 3,  purity_s(y) <= 4  (on both sheets).

Adding P to y attains x: on the free coordinates its ranks are <=N_u<=j_u, so the target ranks can be retained; p becomes unit, s,t stay unit. If x has pair CC or CD, each of its projection degrees is >=4. Multiplication by the mixed M1 factor P increases either projection degree by at most one, so both projections of y are exactly 3. Its pair is therefore BB or BC, since both pure degrees are <=4.

Compare x and y along the p-fiber. Since B and C are separated modulo p, x cannot be CC (neither BB nor BC has two C residues). If x is CD, y cannot be BB, so y is BC, and cancellation of C also gives p|Z. We have recovered high-CC absence on the entire upper box and high-CD transport. Crucially, if x has just one of the free coordinates u lowered from unit, then y differs from z only at that same coordinate u. Since y=BC and z=AB, ordinary unordered residue cancellation gives

    CD at a one-coordinate-lowered upper corner implies u|X.       (H)

This additional transport is the new step. It uses actual attainable words, not only a mask or truncated Fourier approximation.

Suppose neither q nor r divides X. The opposite upper-box corners AB and BC then have different unordered residue keys at each free prime. Each of the two crossed corners differs from BC along one prime and from AB along the other. It can be neither AB nor BC, and the crossed corners have different keys at each free prime (otherwise AB and BC would have the same key). Since CC is absent, they must be BB and CD in some order. The CD corner is precisely a one-coordinate-lowered upper corner, contradicting (H). Therefore at least one primary of Q divides X. The same argument for R proves at least one primary of R divides X.

## 3. A separated coatom bounds the prime-free gap by 16

The following elementary extension of A17's separated-coatom argument will be applied at p and at a free prime. Let u be any of the five primaries whose full coatom contains AB and BC, with u|X and u not dividing Y. Its entire alphabet is AB,BC,CD: comparison with primitive BC along u excludes BB and CC, and allows CD only if u|Z. Let |X|=u^h F, where h>=1 and F is positive and coprime to u. We show F<=16.

Use [A30 full-power separated-root matching](primitive-principal-arithmetic-agent30.md) (blob `eb9767e9a4641f5642c9130d02372816ab756df8`) and the four-anchor signed trace digits. In descending rank indices i=0,...,e_u, the primitive pair at i=0 is BC; the trace T_i satisfies

    T_i-T_(i-1) = u^i (a_i-a_(i+1)), |a_i|<=16, a_(e_u+1)=0.

Every change of AB-presence requires u^i|X, because A and C form one separated root channel, and every change of CD-presence requires u^i|Z in the other channel. If CD is absent, the latter condition is vacuous. These full-power congruences are needed only at actual transitions of separated roots.

Assume F>16, and let b>=1 be the first index carrying AB. Then b<=h. If the preceding pair is BC, |X/u^b|<=32. If it is CD, let a<b be the last preceding BC-to-CD transition; all indices a,...,b-1 are CD because b is the first AB. The jumps at a and b give

    |Z/u^a|<=32,   |(X-Z)/u^b|<=32,
    |X/u^b|<=32+32/u < 51.

In either case b<h would imply |X/u^b|>=u F>=51, impossible. Thus b=h. No later pair can lose AB, as that would require u^(h+1)|X. The recurrence and terminal zero digit now give a_(b+1)=0. In the BC-predecessor case a_b=X/u^b, contradiction to F>16. In the CD-predecessor case a_b=(X-Z)/u^b and a_a=a_b+Z/u^a (all intervening trace changes vanish). Hence, with k=u^(b-a)>1,

    k (X/u^b) = (k-1)a_b+a_a.

Dividing by k gives a convex combination of digits in [-16,16], again a contradiction. This proves F<=16 even if the coatom has repeated AB/CD excursions or equal traces for two different pair types. We only used the first AB and the last preceding CD entry; root congruences, not trace distinctness, ensure locking.

Apply this lemma at p, whose coatom contains AB and BC and separates B,C. Section 2 supplied distinct other primary divisors of X, one from Q and one from R. Their product divides F and is >=3*5=15. Since F<=16, these primes are precisely 3 and 5 and F=15. Thus

    X=+/-15 p^h, h>=1, p>=7,

and each complementary pair has exactly one X-divisor, the other free prime not dividing X. Relabel the two pairs as {u,v},{w,z'} with {u,w}={3,5} and v,z' not dividing X. (The notation z' denotes a primary, not the tuple z or the gap Z.)

## 4. Both small X-divisors must merge B and C

Consider u in Q; suppose u separates B,C. Let x be the crossed upper Q corner with u lowered to N_u and v unit. Along the u-fiber from primitive BC its alphabet is AB,BC,CD, since u|X and u not dividing Y. Along the v-fiber from the lower AB corner it cannot be BC, as v does not divide X. Hence x is AB or CD.

If it is AB, the entire L_u coatom contains AB and BC and is separated. Section 3 applies at u. But the prime-to-u absolute part of X is w p^h>=3*7=21, contradicting the bound 16.

If it is CD, transport from the primitive along u gives u|Z, and section 2 gives p|Z. Thus the restrictions of the residue partitions at u and p to A,B,C,D are identical, each precisely AC|BD (both separate B,C). Choose any one primary w' of the other pair R. On the *entire* two-anchor slab with p,w' unit no first label E can occur, because p is never paired in a first mask. Therefore along every u-fiber in this slab equality of unordered u-residue keys implies equality of p-residue keys. Trace is invariant modulo p along u throughout this entire slab. Its complementary inverse digits have magnitude <=4; p>=7>4, so exact trace invariance follows from section 1. The crossed CD corner and primitive BC are on this slab and differ only at u; their traces differ by Z!=0, contradiction.

We conclude u|Y. Apply the same proof at w to obtain w|Y. Both small primes merge A=B=C. No primary is saturated, so by the early-separated dichotomy E also merges at each of them. Nonindiscreteness makes D isolated. The nonprincipal residue partitions at u and w are consequently identical, exactly EABC|D.

## 5. Final exact trace contradiction

On the entire w-unit slab, ordinary u-residue transport now implies trace congruence modulo w along u, by equality of the two nonprincipal partitions. The single-anchor inverse digit bound is 2<w; exact trace invariance along u follows.

Start at the AB lower upper-Q corner. Raise u to unit holding v at its lower corner rank and all other coordinates fixed. Both cells are in the w-unit slab and have the same trace. The u-residue key excludes CD, because D is isolated; CC is absent on the upper box by section 2. Among AB,BB,BC only AB has its trace, since the labels are distinct. Hence the new corner is still AB. Raising v to unit now gives the primitive BC pair, but v does not divide X, contrary to residue cancellation along that v-fiber.

This contradiction eliminates the remaining disjoint cover. Together with the cited two-/three-singleton exclusions it closes every degree-five primitive mixed M3 case, with no numerical prime or exponent bound.

## Evidence and scope

The graph/Fourier and rank-word arguments above are analytic and conditional on the existing author-level proof chain. The accompanying [Lean file](../sims/DisjointM3Closure2.lean) checks the discrete high-corner residue argument, separated-channel arithmetic bounds and partition/trace consequences; it does not purport to formalize the graph-to-Fourier reduction. Independent reconstruction of the proof chain and scoped priority review are needed before any stronger classification. The remaining five-primary degree-five primitive possibilities are mixed M2 and scalar C3; higher degree M3 is not excluded by this theorem. Liu's original conjecture remains open and the solved-original count is unchanged.
