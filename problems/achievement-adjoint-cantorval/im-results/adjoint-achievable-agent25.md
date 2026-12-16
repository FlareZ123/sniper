# An achievable adjoint Cantorval: a two-periodic central construction

**Agent 25, 2026-12-10. Complete candidate affirmative answer to Głąb–Prus-Wiśniowski (2025), Problem 36 (Kula's 2023 question). Independent mathematical and priority reviews pending.**

## Original question

Głąb and Prus-Wiśniowski, *Achievement sets – current results and open problems*, arXiv:2512.17285v1, §7, Problem 36, asks whether there is a fast convergent positive summable sequence whose central Cantor achievement set has an achievable adjoint Cantorval. The adjoint fills all gaps of odd order and leaves the even-order gaps unfilled. The authors conjecture a negative answer based on the geometric case. We give an affirmative answer using a two-periodic, not geometric, fast sequence.

Source: https://arxiv.org/html/2512.17285v1#S7 . Prior geometric obstruction: Bartoszewicz, Filipczak, Głąb, Prus-Wiśniowski and Swaczyna, *On generating regular Cantorvals connected with geometric Cantor sets*, Chaos Solitons Fractals 114 (2018), 468–473 (survey ref. [6]). Scoped search on 2026-12-10 for the exact question, adjoint Cantorval achievability, and these weights found no earlier solution. A recent geometric center-of-distances paper (Jastrzębski–Marchwicki, arXiv:2612.09143, 5 Dec 2026) does not assert this two-periodic construction. No final priority clearance is claimed.

## Theorem

Let C be the achievement set of the positive sequence

    225, 39, 225/9, 39/9, 225/9^2, 39/9^2, ...

and K its adjoint, obtained from C by filling every odd-order central gap. Then K is precisely the achievement set of

    89, 72, 64, 39, 89/9, 72/9, 64/9, 39/9, ...

Both sequences are strictly decreasing and absolutely summable. Dividing every term by 297 normalizes both sets to hull [0,1] if desired.

## Proof

### 1. Central geometry

Put q=1/9. The total of the first series is (225+39)/(1-q)=297; after its first two terms the remaining sum is 33. At every scale q^j the first term 225 q^j exceeds the following tail (39+33)q^j=72 q^j, and the second term 39 q^j exceeds the following tail 33 q^j. Thus the series is fast convergent, so C is a central Cantor set (the two children of each cylinder hull are its two endpoint intervals, with the common intervening central gap). At the first two levels, the odd gap (72,225) is filled; the two even gaps (33,39) and (258,264) are not filled. The four second-level cylinder hulls start at 0,39,225,264 and have length 33. After two levels the scale changes by q, and parity of gap order is unchanged.

Write P=qK. Therefore, exactly,

    K = P ∪ (39+P) ∪ [72,225] ∪ (225+P) ∪ (264+P).      (1)

Here K is compact because its relative complement in [0,297] is the union of the open even-order gaps. Its endpoints 0,297 are included. Equation (1) follows directly from the central construction at levels one and two, including the endpoints of every filled gap.

In particular P⊂[0,33], and scaling (1) gives [8,25]⊂P. The first-level left and right pieces of K are translates: K∩[225,297]=225+(K∩[0,72]). After scaling,

    P∩[25,33] = 25 + (P∩[0,8]).                         (2)

This is equality of the actual adjoint pieces, not merely of their hulls: the two first-level cylinders have identical subsequent dissection and identical filling parity. Equivalently for every u∈[0,8], u∈P iff u+25∈P.

### 2. A finite exact identity

The finite subset sums of the integer weights 39,64,72,89 are

    D = {0,39,64,72,89,103,111,128,136,153,161,175,192,200,225,264}.

We prove K=D+P. The four digits 0,39,225,264 give exactly the four side copies in (1). The ten digits 72,89,103,111,128,136,153,161,175,192 lie in [72,192]; their translates of P are contained in [72,225] because P⊂[0,33].

There are two exceptional central digits, 64 and 200. If x∈64+P and x≤72, then u=x−64 belongs to P∩[0,8]. By (2), u+25=x−39 belongs to P; hence x∈39+P. Otherwise x lies in [72,97]⊂[72,225]. Thus 64+P is contained in the right-hand side of (1). Similarly, if x∈200+P and x≥225, then x−200∈P∩[25,33]. Equation (2) gives x−225∈P, hence x∈225+P. Otherwise x∈[200,225]⊂[72,225]. This proves D+P⊂K with no unwanted point in an even gap.

For the converse, the central digits

    64,72,89,103,111,128,136,153,161,175,192,200

have consecutive differences 8,17,14,8,17,8,17,8,14,17,8, all at most 17. Since [8,25]⊂P, their translated intervals cover the single interval [64+8,200+25]=[72,225], with no gap. Together with the four side copies, this gives K⊂D+P.

We have thus proved the exact self-similarity

    K=D+qK.                                             (3)

### 3. Identification with the achievement set

For completeness, the unique nonempty compact set satisfying (3) is the set of all convergent expansions ∑_{j=0}∞ d_j q^j with d_j∈D. Indeed, each point of K has a recursive digit decomposition x=d_0+q x_1 with x_1∈K, then x_1=d_1+q x_2, etc.; the residual q^n x_n tends to zero since K is bounded. Conversely, 0∈K and (3) implies every finite digit sum belongs to K, so closedness gives all infinite expansions. Each digit d_j is a subset sum of the four weights, independently at every j. These expansions are exactly the subsums of the claimed multigeometric sequence, as absolute convergence permits grouping by blocks. Its total is 264/(1-q)=297 and its positive terms are strictly decreasing (89/9<39). This establishes the theorem and gives an explicit achievable adjoint of a fast convergent series, disproving the conjectured negative answer to Problem 36. ∎

## Verification and scope

The accompanying Lean 4.36.0-rc2 file proves the exact finite subset-sum enumeration, all constants, the interval coverage, both exceptional overlap inclusions, and the full two-sided predicate identity over rational points for arbitrary P satisfying the three side/middle/hull hypotheses. Nine named checks passed with --error=hasSorry and only the standard axioms (or no axioms). This checks all finite arithmetic and predicate reasoning in §2; the real central geometry, compactness and recursive expansion are proved analytically above, not claimed fully formalized. The proof does not depend on the other Agent 25 candidates.

The underlying C is not a constant-ratio geometric Cantor set: its two successive child-length ratios are 72/297=8/33 and 33/72=11/24, which differ. This is precisely why the cited geometric obstruction does not apply. Independent review should check the original definition, both inclusions in (3) and source/priority.
