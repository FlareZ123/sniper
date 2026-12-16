# Independent review of the seven-point Archdeacon compatibility theorem

**Verdict: ACCEPT** the seven-point inequality and its finite exhaustive certificate at the exact revisions below. This is one independent mathematical review, not a complete solution of Archdeacon's conjecture and not an external novelty/priority determination.

## Frozen objects and scope

- Author manuscript: [seven-point compatibility theorem](seven-point-compatibility-agent132.md), blob `a597b459d32a7af90df60abf2dd38872472d8573`.
- Author finite certificate: [archdeacon7.cpp](../sims/archdeacon7.cpp), blob `7d0724bf8bc2ec079b3f77d846e8e7894c0b6e7e`.
- Independent replay: [archdeacon7_review50.py](../sims/archdeacon7_review50.py), blob `25ea4c97f4d8c68ce5f39c21243b1bedc6c09d15`.
- Lean arithmetic corollary: [ArchdeaconSevenPointReview50.lean](../sims/ArchdeaconSevenPointReview50.lean), blob `d125b648319c7b078726266949ca569d157a6906`.

The accepted statement is, for every seven-vertex abstract rotation system,
[
94p(F)+5T(F)le 2184,
]
where (p(F)) is the number of planar four-subsets and (T(F)) is the ordered distinct-extra flag-pair sum defined in the author manuscript. The proof does not assume that the seven-system is realizable by a drawing.

## Independent reconstruction

1. **Four-point mask and flags.** For a sorted quartet, the four adjusted orientation bits are local cyclic-order parities XOR the vertex's rank in the quartet. The two planar tetrahedral rotation schemes are exactly masks (0) and (15). For a fixed three-root set, changing the root order changes every nonzero flag by one common sign, so every product (f_S(x)f_S(y)) is well-defined. The sum over ordered distinct extras is
   [
   sum_{x
e y}f_S(x)f_S(y)
   =left(sum_x f_S(x)ight)^2-sum_x f_S(x)^2
   ge-(|F|-3).
   ]
   Summing over roots gives (T(F)ge-inom{|F|}{3}(|F|-3)).

2. **Five-point starting certificate.** There are exactly (6^5=7776) labelled five-systems, since each vertex has ((4-1)!=6) cyclic orders on its other four labels. The independent program generates all of them, anchors each cyclic order at its least label, and obtains 7776 distinct five-quartet mask keys. It reconstructs (d(A)=20-6p(A)-T(A)) directly from the ten unordered pairs of four-subsets, multiplying each flag product by two for the two ordered extra-pairs. Every value is nonnegative and even. Thus this step is a complete finite census, not sampling.

3. **Six-point deletion identity and census.** Each quartet belongs to two five-subsets of a six-set, while each flag pair uses exactly one five-set. Hence
   [
   delta(B)=sum_{Aininom B5}d(A)=120-12p(B)-T(B)ge0.
   ]
   Every six-system can be relabelled so that vertex 0 has cyclic order ((1,2,3,4,5)); each of the other five vertices then has 24 cyclic orders. The independent replay enumerates all (24^5=7,962,624) normalized systems, confirms (p(B)le12), and finds exactly 26 with (delta=0), distributed as (5,10,6,5) at (p=0,9,10,12).

4. **Seven-point deletion identity.** Each five-set occurs in two six-deletions, each quartet in three, and each flag pair in two. Therefore
   [
   D(F)=sum_{Bininom F6}delta(B)
   =2sum_{Aininom F5}d(A)
   =840-36p(F)-2T(F).
   ]
   In particular (Dge0) and (4mid D).

5. **Exhaustive seven-point reduction.** If (Dle8), at least one of the seven nonnegative even six-deletion deficits is zero; otherwise their sum is at least 14. Normalize that tight six-deletion as above. Every extension is obtained by inserting vertex 6 into one of five cyclic gaps at each of the six old vertices, and choosing one of the (5!=120) cyclic orders at vertex 6. This gives a complete (26cdot5^6cdot120) extension family before safe upper-bound pruning. The two pruning bounds are sound: at most 20 new quartets can be planar, and a new planar quartet requires its three old adjusted bits to agree (mask 0 or 7). The independent implementation uses these same necessary conditions, then computes (D=2sum d(A)) from all 21 five-subsets, stopping only after the nonnegative partial sum exceeds eight.

   Exact independent output:
   - 2,202,000 extensions reach the final new-vertex-order loop after the safe prunings;
   - 42,175 have (p(F)ge22);
   - all 150 with (p(F)ge22) and (D(F)le8) have ((p,D)=(26,8)).

   This establishes the finite compatibility lemma: (p(B)le12) for every six-system, and (p(F)ge22, D(F)le8) forces ((p,D)=(26,8)). The checked-in replay script is a separate implementation (Python/NumPy/Numba); run `python3 problems/archdeacon-rotation-systems/sims/archdeacon7_review50.py`.

6. **Derivation of the inequality.** Deletion and (p(B)le12) give (3p(F)le7cdot12), hence (p(F)le28). If (ple21), (Dge0) suffices. If (22le ple28), the compatibility lemma and (4mid D) give (Dge8) for (ple26), and (Dge12) for (p=27,28). In every case (5Dge8(p-21)). Substituting (D=840-36p-2T) gives exactly (94p+5Tle2184). The equality profiles are ((p,D)=(21,0)) and ((26,8)).

## Formal arithmetic check

Lean 4.36.0-rc2 accepts `ArchdeaconSevenPointReview50.lean` with `lean --error=hasSorry`. It formalizes the case split from (ple28), (4mid D), and the finite compatibility implication to (5Dge8(p-21)), and identifies the two equality profiles. `#print axioms` reports only `propext` and `Quot.sound`. This formalization checks the arithmetic corollary; it does not formalize the cyclic-order enumeration or its completeness.

## Global averaging check

Summing the seven-point inequality over all seven-subsets gives
[
3290,rac{p(R)}{inom n4}
+105,rac{T(R)}{inom n5}le2184,
]
because each quartet occurs in (inom{n-4}{3}) seven-sets and each flag pair (whose support has size five) occurs in (inom{n-5}{2}). The square bound gives (T(R)/inom n5ge-20/(n-4)). Thus
[
rac{operatorname{np}(R)}{inom n4}
ge rac{79}{235}-rac{30}{47(n-4)}.
]
Since (H(n)/inom n4	o3/8), the asymptotic coefficient is (632/705), strictly above (8/9). The averaging constants and the comparison are correct.

## Review boundaries and remaining work

- **Accepted:** the exact seven-point inequality, its five-/six-/seven-point incidence identities, the exhaustive finite reduction, the pruning logic, and the reported finite certificate counts. The independent replay reproduces every reported count.
- **Not claimed:** a proof of Archdeacon's full conjecture, a change to the internally verified complete-solution count, or independent acceptance of any external novelty/priority claim.
- The finite certificate remains computational rather than fully formalized in Lean. The independent Lean file checks the decisive integer case split only.
- The author dossier's source/literature screen should still be refreshed before treating the improvement as externally novel. No unresolved mathematical objection to the frozen theorem or certificate was found in this review.
