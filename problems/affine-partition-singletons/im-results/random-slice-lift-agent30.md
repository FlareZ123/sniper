# Unconditional one-step singleton-preserving lift of irreducible affine partitions

**Agent 30, 2026-12-06.** Analytic companion theorem to Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q5. No additional original-problem count. Independent review and scoped priority pending. The earlier dimension-gap and field-size restrictions in A6's [singleton-preserving lift](singleton-preserving-lifts-agent6.md) are removed: the missing one-step construction works over every finite field of order at least 3. We use A6's omitted-line slice surgery, but replace its direction-cover constraint by exact incidence averaging on line-stabilizer conjugates.

## Theorem

Let q≥3 be a prime power, d≥3, and let P be an irreducible partition of AG(d,q) into proper affine flats. Assume P contains a line block L. Then there is an irreducible affine partition of AG(d+1,q) retaining, literally in a fixed hyperplane, every block of P except L. The construction replaces L and adds only lines outside that hyperplane. In particular every singleton block is preserved, and all higher-dimensional block counts are unchanged. If P has h>0 singleton blocks, the lifted partition is tight, with exactly h singletons. Iteration gives such a partition in every dimension D≥d. For line/point partitions the line count in AG(D,q) is q^(D−1)−h/q.

This proves that the least positive singleton count in irreducible line/point partitions, whenever attained, is nonincreasing with affine dimension (d≥3). Any future sharp AG(3,q) base witness automatically gives the same upper bound in **all** higher dimensions, including dimension four, with no new direction-cover search. It also recovers the all-dimensional q=3,4,5 minima from the existing base witnesses and lower bounds.

## 1. Definitions and full spreads with distinct directions

An affine flat is *closed* for a partition if every block meeting it lies entirely in it. Irreducibility means every nonempty proper closed affine flat is a single block. This agrees with source Definition 3 even when the subcollection constituting a projective avsp uses a different hyperplane at infinity: its packing identity gives the same number of affine points relative to the original chart, because all blocks meet that chart, and those affine parts are disjoint inside the putative projective subspace. Thus the original chart is fully covered there. Conversely a closed affine flat gives the prohibited projective sub-avsp. A singleton forces the common intersection of all projective blocks to be trivial, so tightness follows (Definition 4).

For m≥2 put E_m=F_(q^m) and let M be multiplication by an element of degree m over F_q. Then T_t=I+tM is invertible for every t in F_q, and M has no nonzero proper invariant F_q-subspace. In F_q×E_m the q^m lines

L_z = { (t,T_t z) : t in F_q }, z in E_m,

partition the points. Their directions are (1,Mz), distinct as z varies. This is the known field-multiplication spread used in A6 §1 and A21, a specialization of the homogeneous construction credited there to Akman–Sissokho. It is irreducible: a horizontal flat meeting any line cannot contain it; and a nonhorizontal proper closed flat of dimension k+1, 1≤k≤m−1, has sections a+tb+W, dim W=k. Their inverse-index sets T_t^(-1)(a+tb+W) must be identical. Their directions at t=0,1 then force MW⊆W, contradiction. A closed transverse line is necessarily a single spread block. Thus in any AG(d,q), d≥3, there is a full irreducible line spread with distinct directions and containing any specified line J, by an affine isomorphism taking the z=0 block to J.

## 2. A sharp line-stabilizer incidence bound

Write V=AG(d,q), Q=q^(d−1), and fix a line J. Take a full irreducible spread S of Q lines with distinct directions containing J. The group G of affine automorphisms preserving J setwise acts transitively on the lines *skew to J*, meaning disjoint and nonparallel. Indeed choose an origin on J and write J=F_q w. A skew line K=a+F_q v has w,v,a linearly independent. Given another K'=a'+F_q v', extend the respective independent triples to bases, and the linear map w↦w, v↦v', a↦a' sends K to K' and preserves J. This proves transitivity in every dimension d≥3.

For each of the q(Q−1)/(q−1) directions not parallel to J there are Q affine lines, exactly q meeting J (one through each point of J, all distinct). Therefore the number of lines skew to J is

N = q(Q−1)(Q−q)/(q−1).

Every one of S's Q−1 other blocks is skew to J, since the blocks are disjoint and their directions are distinct. If g is uniform in the finite group G, transitivity implies each fixed skew line K has the same chance of occurring in gS. Counting the Q−1 skew blocks of gS yields

Pr[K in gS] = (Q−1)/N = (q−1)/(q(Q−q)) ≤ 1/Q.

The last inequality is exactly Q≥q². Any non-J line not skew to J has probability zero. Consequently, for any set of fewer than Q lines different from J, there is a conjugate gS containing none of them. The union probability is strictly less than one. This is a finite exact averaging argument, not an independence assumption about the individual forbidden lines.

## 3. Slice surgery

Identify the base affine space with the F_q-vector space E=F_(q^d), using an affine coordinate system, and take M to be multiplication by an element of degree d. In F_q×E retain only the q transversal lines L_z with z∈L, where L is the distinguished base line (viewed as an affine set of q points in E). Put J_t=T_t L. In slice zero fill the complement of J_0=L with P minus L. In every nonzero slice t choose a full irreducible line spread C_t with distinct directions containing J_t, and use its blocks other than J_t. Every slice is exactly partitioned: J_t is covered by retained transversals, and the complementary points by the stated horizontal blocks. All base singleton and higher-dimensional blocks remain unchanged. The only other blocks are lines.

A nonempty proper horizontal closed flat cannot meet a retained transversal, so it avoids J_t and is closed in the full base partition (t=0) or full slice spread (t≠0). It is one block: at t=0 it may be the entire slice only if it meets J_0, already excluded, and similarly at other t. A nonhorizontal closed line meeting a transversal equals that transversal. If it does not, it meets every nonzero slice, hence meets a horizontal line block which cannot lie within it, contradiction.

Now let S be a proper closed nonhorizontal flat of dimension k+1≥2. Write S_t=a+tb+W, where dim W=k and 1≤k≤d−1. For all t, B=T_t^(-1)S_t∩L is the same subset of L, since the q retained transversals are either wholly in S or wholly disjoint from S. In any nonzero slice, the points of S_t outside J_t are a disjoint union of full horizontal line blocks. Hence q divides |B|, and |B|≤q, so B=empty or L. It follows that S_t is a closed proper flat of the **full** irreducible spread C_t (including or excluding the omitted line wholly). Its dimension k is positive, so k=1 and the section is a single line block.

If B=L, then the section at zero is L, and the section at one is T_1 L. Both would have the same direction W, contradicting M-invariance of the one-dimensional space W. In the remaining case B=empty, all nonzero sections are nonomitted horizontal blocks, and the section at zero is a proper closed line of the full base partition, avoiding L, hence is a base line block B_0≠L.

## 4. Eliminate all remaining transverse planes with one random slice

Choose C_1 arbitrarily as above. For each base line block B_0≠L, there is at most one possible section B_1 in C_1 minus J_1 with the same direction, because its directions are distinct. The parallel sections B_0 and B_1, viewed in slices 0 and 1, uniquely determine a nonhorizontal affine plane: if B_0=a+W and B_1=a+b+W, then its t-section is a+tb+W. Choices of representatives modulo W do not affect the plane. There are at most Q−1 such candidate planes, since all base line blocks are disjoint and at most Q exist.

Take any t_* in F_q minus {0,1}, available for q≥3. A candidate plane can only be closed if its t_*-section is a line in C_(t_*) minus J_(t_*). If this prescribed line equals J_(t_*) then it is already impossible (B=empty); if it meets or is parallel to J_(t_*) it cannot be one of the distinct-direction remaining spread blocks. For the other candidates, apply §2 to the line stabilizer of J_(t_*). With fewer than Q forbidden lines choose a conjugate spread C_(t_*) avoiding all of them. Every other nonzero slice may use any irreducible distinct-direction spread containing its prescribed omitted line. This eliminates every nonhorizontal closed plane, and §3 already eliminated all other dimensions. The constructed partition is irreducible.

The proof is constructive in the sense of a finite search through one finite affine stabilizer, with a guaranteed successful choice. At least the fraction 1−b(q−1)/(q(Q−q)) of group elements works, where b≤Q−1 is the number of candidate planes, so repeated uniform sampling also yields a Las Vegas construction with exact verification of the finite candidate list. No probabilistic assertion about the final partition remains.

## 5. Evidence and limits

[Lean arithmetic and avoidance core](../sims/RandomSliceLiftAgent30.lean), run with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: the probability inequality, strict union bound, divisible-count dichotomy and finite list avoidance lemma kernel check; only propext, Quot.sound and (for finite avoidance) Classical.choice. No sorry or native_decide. The affine geometry, spread and group transitivity arguments are analytic, not claimed fully formalized.

[Exact F3 diagnostic](../sims/random_slice_lift_agent30.py), standard library only: enumerate all 2,592 affine stabilizer elements, all 72 skew lines, and confirm every skew line is in exactly 288 conjugates counted with multiplicity. Construct a seven-line/six-hole AG(3,3) base via A21's axes, and a 25-line/six-hole AG(4,3) lift; exhaust all 156 and 2,370 proper positive-dimensional affine flats respectively, checking coverage, disjointness and irreducibility. Three forbidden candidate planes in this exact construction; first conjugate suffices. The experiment illustrates, rather than substitutes for, the universal proof.

The original §7 Q5 is separately addressed by A21 and its independent A/B process. The source's Lemma 5 cones every block and raises its dimension, so it does not preserve singleton counts. A6's earlier surgery establishes a dimension-gap lift with q≥d+1 and specific one-step cases q=4,5 via a direction-cover criterion. The position-sensitive averaging here removes both restrictions and covers mixed-dimensional bases having a line. Scoped web lookup on 2026-12-06 (source publisher article https://link.springer.com/article/10.1007/s10623-023-01263-z, searches for affine vector space partitions, singleton-preserving lifts and irreducible affine line spreads) found no direct match; this is not exhaustive novelty certification. No new distinct-original count. General minimum singleton counts for q≥7 remain open: the theorem transfers upper constructions, not lower bounds from lower dimensions.
