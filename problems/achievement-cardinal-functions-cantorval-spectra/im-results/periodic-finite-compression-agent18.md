# Exact finite periodic compression and decidable search (Agent 18)

Author-level, 2026-12-10; independent review and external priority pending. Partial result towards Marchwicki–Żmija Problem 8.4 (finite Cantor spectra versus finite-sequence spectra), also applicable to Cantorval and interval spectra.

## Construction and exact count formula

Let b>=2 be an integer, a_1,...,a_m positive integers, with a bounded-cardinality stationary tail a_i b^(-n), n>=1, and an arbitrary finite integral prefix h_1,...,h_l. Any rational data can first be rescaled to integral. For N>=0, P>=1 form a finite positive sequence:
- the prefix h_i;
- the first N stationary blocks, with weights a_i b^(-n);
- one block of P groups, with weights a_i b^(-N) b^(P-j)/(b^P-1), j=1,...,P.

Selecting the last P groups means selecting the corresponding indexed periodic digit pattern at every repetition of the tail after N. Thus finite representations inject into the original full fibers. The compressed weights become integers after multiplying by b^N(b^P-1).

Recall the finite carry states S, digit-labeled path-count matrices M_e, and canonical base-b representation of the fractional part from [the matrix-spectrum theorem](integer-base-matrix-spectrum-agent18.md). Use globally live states, i.e. states from which a canonical infinite word and corresponding path exist. Write M_u for a finite input word product, C_h(t) for the multiplicity of the integral finite prefix at integer sum t, and v_G(s)=G(s,s) for the diagonal of a matrix.

Every compressed target has fractional part with preperiod length N and period P: its denominator divides b^N(b^P-1), so after N digits the remaining fractional part is purely periodic of period dividing P (including zero). Conversely for any canonical word u w^infinity, where |u|=N, |w|=P, and w contains some nonmax digit, the compressed multiplicity over integer parts is exactly
    C_h * (M_u v_(M_w)).
Here the convolution extends the vector on S by zero to other integers.

Proof: fix the integer prefix sum t and subtract it from the target (fractional digits unchanged). A representation of the stationary part with preperiod N and exactly P-periodic block choices corresponds to a path through the first N input labels u, ending in some state s, followed by a length-P path from s to itself on w. Repeating that path gives exactly the chosen periodic tail. Conversely, if the digit choices repeat with period P and the input w repeats, the carry state at the period boundary must repeat, by the explicit real residual formula for the carry. The path count is therefore the stated matrix product and diagonal. Summing over the integral prefix choices gives the formula. All path choices are indexed; distinct finite indexed choices give distinct expanded infinite choices. Trimming globally dead states cannot remove any of these paths, because the repeated canonical period is a valid continuation.

Consequently the finite compressed spectrum is the union of the positive entries of the displayed vectors over all such u,w. This formula is exact even for a nondeterministic carry graph.

## Decidability of the existence of an exact periodic compression

If any finite path matrix contains an entry >=2, the stationary series has a finite indexed collision, which can be independently repeated to give continuum multiplicity (see [the sharper collision test](real-prefix-decidability-agent18.md#4-a-sharper-stationary-collision-test)). Thus in the bounded case all matrices in the generated monoid are zero-one. In particular this monoid is finite.

Let A_N be the set of matrices attained by words of length exactly N, and B_P the set of pairs (G,flag) attained by words of length exactly P, where the flag says whether the word contains a nonmax digit. Starting with {I} and {(I,false)}, these sets evolve deterministically by multiplying every member by every generator, updating the flag. Since there are finitely many subsets of the (flagged) finite monoid, each length-set sequence is eventually periodic. Enumerate its distinct terms until the first repeat, retaining a length witness for each. The P=0 flagged set cannot recur for P>=1, because at least one word of every positive length contains a nonmax digit.

Compute the original exact bounded spectrum M by the earlier matrix algorithm. For each of the finitely many pairs of length sets A_N,B_P with P>=1, evaluate the convolution formula using every F in A_N and every G in B_P with true flag. Compare its positive-entry union with M. This decides whether there exists any N,P for which this particular compression construction gives exactly M, and returns a finite integer sequence if so. It is not a decision procedure for arbitrary membership in the finite-sequence family F.

## Sufficient conditions for guaranteed finite realization

Suppose first that the trimmed matrices are partial backward maps (each column contains at most one 1). Let G denote the corresponding partial transformation for a nonempty canonical period word w. The viable starting states for w^infinity are exactly the cyclic points of G. Indeed arbitrary-length backward paths start in the iterated images of G, whose eventual intersection is precisely its cycle set; every cyclic point gives one infinite backward path. On cycles the predecessor map is bijective, so from each cyclic state the infinite path is unique. The diagonal vector of the path matrix is the indicator of its fixed points, excluding the dead state.

**No-mixed-cycle condition.** If every transformation G attained by a canonical period word that has a nondead fixed point has *only singleton nondead cycles*, then every periodic compression N,P is exact on its own represented targets: if the target has a compressed representation, its suffix transformation has a nondead fixed point, so all viable states are fixed and every full representation is periodic at the boundary. This condition is automatic when there are at most two globally live states; it also holds in any aperiodic partial transformation monoid.

**Weaker vector condition.** It is sufficient instead that for every canonical period word w, the nonzero indicator of the nondead fixed points of G is one of the original attainable simultaneous multiplicity vectors. This ensures that every positive compressed count belongs to M, even if not at the same target: apply the same prefix matrix and integral convolution to the witness for that vector. A zero indicator contributes no positive counts.

Under either condition, there exist N,P for which the finite compression realizes *all* M. For each k in M choose an eventually periodic target witnessing k by the matrix theorem. In the partial-backward-map case, its finitely many infinite paths are all eventually periodic: after the input word's preperiod, each viable state lies on a cycle of the period transformation, giving an exactly periodic tail path. Choose N beyond every chosen input preperiod, and P a common multiple of the periods of all these paths and inputs. Then all representations of every chosen witness expand from the finite compressed sequence. The compression injects into original fibers, so it attains k exactly at that witness. The sufficient condition excludes any new values. The finite sequence therefore has exact spectrum M.

This proves that **every bounded spectrum of a backward-deterministic integer-base stationary tail with at most two live states, with any finite integral prefix in that same scale, belongs to F**. Rational-prefix inputs can also be handled by the conditions if they hold after rescaling the entire sequence to integral data. Rescaling may enlarge the state count, so the two-state hypothesis alone cannot simply be carried through arbitrary rational-prefix rescaling.

For arbitrary rational prefix without rescaling, each translated residual x-t (where t is a rational prefix sum) may have a different preperiod and period. Choose N large enough that b^N times every prefix sum has denominator coprime to b, and choose P with b^P-1 divisible by every such denominator. At a compressed target x, the fractional part after N digits of each residual x-t is then purely periodic of period dividing P. If a residual has a periodic representation, its suffix transformation has a fixed point and the no-mixed-cycle property applies to that residual. But other residuals can have viable cycles with no fixed point; these can yield missing representations. To guarantee all residuals simultaneously, require the following stronger phase condition: for every length-P canonical word on the unscaled carry system, all its nondead cycles are singletons. This holds for aperiodic monoids, but not automatically for two states. Thus the guaranteed theorem for the two-state case as stated above is **with integral prefix in the original scale**, or when the scaled system itself has at most two live states (or satisfies either verified sufficient condition). For the aperiodic case, arbitrary real prefixes *are* covered: rationalize, choose N and P as above, and all residuals have period-P input and only singleton cycles, so every full representation of each compressed target is included.

## Reproducible checks and actual limits

[periodic_compression18.py](../sims/periodic_compression18.py) implements the finite length-set decision. It uses [spectrum18.py](../sims/spectrum18.py) and rejects finite stationary collisions; a cap abort is not a negative classification. Exact test outputs:

| b | block | integral prefix | M | N | P |
|---|---|---|---|---|---|
| 4 | 2,3 | empty | 1,2 | 1 | 1 |
| 4 | 2,3 | 1,1 | 1,2,3,4 | 1 | 1 |
| 8 | 3,4,10 | empty | 1,2,3 | 2 | 1 |
| 8 | 6,7,28 | empty | 1,2,3,4,5 | 5 | 2 |
| 4 | 2,5 | empty | 1,2,3 | 3 | 2 |
| 8 | 3,12,18 | 4,4 | 1,2,3,4,5 | 1 | 2 |
| 6 | 3,17 | empty | 1,2,4 | 2 | 2 |

The sparse last example yields finite integer weights (630,3570,105,595,18,102,3,17). The nontrivial carry-cycle issue is real: block (3,17) base 6 has a canonical period 0 with a fixed-point indicator not in its attainable full-vector set. Block (3,12,18) base 8 has several such periods. Both still have exact finite compressions, as the table shows. Thus the vector condition is sufficient, not necessary. No general assertion that every stationary bounded spectrum is finite-realizable is made.
