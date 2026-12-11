# An unbounded local-character product barrier for the seven residual order-seven hyperfields

Agent103, 2026-12-11. Author proof and exhaustive finite certificate; independent review and literature priority pending. This narrows the possible field representations of all seven residual cases without claiming a resolution of Baker–Jin Q2.

## Statement

Write C6 additively, with multiplicative identity label 0 and additive zero label 6. For a character c:F* -> C6 define e=c(-1) and R(c)={(c(x),c(1+x)):x not in {0,-1}}. The seven remaining full-opposite rows of the earlier [joint-witness exclusions](joint-witness-exclusions-agent107.md) and [Eisenstein constructions](eisenstein-quotients-agent103.md) are

| ID | Row masks (bit j means label j occurs) |
|---|---|
| A | (23,63,53,127,29,63) |
| B | (23,63,55,127,61,63) |
| C | (29,63,23,127,53,63) |
| D | (39,55,61,127,31,59) |
| E | (39,55,63,127,63,59) |
| F | (47,55,61,127,31,59) |
| G | (47,55,63,127,63,59) |

All have e=3. In this note the 36-bit relation mask omits additive zero.

**Theorem 1.** None of A–G is the quotient of a discretely valued field with finite residue field by a character continuous for its valuation topology. More generally, none is an iterated finite Minkowski sum of relations of such characters or continuous real/complex characters. This remains true under arbitrary interspersed leading-coefficient Laurent lifts. Non-surjective factors, arbitrary residue degrees, arbitrary ramification and unbounded finite conductors are allowed.

In particular no representation over a number field or global function field can have its character continuous for the topology of finitely many places simultaneously. For finite extensions of Q_p every character to C6 is automatically continuous (sixth powers contain a principal-unit neighborhood by Hensel's lemma). Positive-characteristic discontinuous characters are not covered by this argument.

**Theorem 2.** In an arbitrary representing field A,D require characteristic zero; B,E require characteristic 0,7 or 31, with surjective prime-field restriction in the latter two cases. C permits only char 0 or primes p=3 mod 4; F,G only char 0, 3 or primes p=7 mod 12. If the restriction to the prime field is surjective, the only possible primes for C,F,G respectively are {7}, {19}, {7,19,31,43}. These are necessary, not sufficient, conditions.

## 1. Elementary relation rules

For an infinite discretely valued field with a continuous character, if its image is J <= C6 then R contains (a,0) for every a in J: multiply any representative by a sufficiently high power pi^(6n) of a uniformizer, putting x near zero and 1+x in the kernel. The substitutions x -> 1/x and x -> -1-x give the two symmetries

    I(a,b)=(-a,b-a),   S_e(a,b)=(b+e,a+e).

Consequently R contains (a,a),(e,a) as well. Call this mandatory relation M(J,e); it is invariant under both symmetries. The same assertion holds for continuous real or complex characters (sign or trivial). Every factor contains (0,0). Thus if a sum of relations is contained in target T, each factor and each partial sum is contained in T. Opposite labels add modulo 6 in Minkowski sums.

We deliberately overapproximate permissible factors. For a proper image J={0},{0,3},{0,2,4}, include every union of I,S_e orbits in J x J containing M(J,e) and contained in T. No associativity or realizability assumption is needed for this overapproximation. A surjective factor with e=0 cannot fit any target: M contains the entire input-0 row.

For a surjective factor with e=3 whose cubic projection c mod 3 is trivial on units, c mod 3 factors through valuation. By the ultrametric inequality, at least one of a mod 3,b mod 3 is zero, or they are equal. Include *all* invariant relations with M(C6,3) in this axes/diagonal subset of T. It remains to classify the surjective e=3 factors with nontrivial cubic projection on units.

## 2. Uniform conductor analysis

Let O be the valuation ring, kappa=F_q the residue field, pi a uniformizer, U_j=1+pi^j O for j>=1. Continuity means c kills U_m for some m. A component of c of prime order different from the residue characteristic kills U_1, since successive quotients U_j/U_{j+1} are additive kappa-groups. If a wild p-component is nontrivial on U_1, let k>=2 be its least conductor (kills U_k but not U_{k-1}). On U_{k-1} it is a nonzero F_p-linear map L:kappa -> F_p, via 1+pi^(k-1)t -> L(t mod pi).

Two variation principles hold without completeness. When x and 1+x are units of residues z and 1+z, vary x by multiplication by 1+pi^(k-1)t. The wild input and output increments are

    L(t), L(z/(1+z) t).

If z/(1+z) is outside F_p, the two nonzero linear forms are independent: proportionality over F_p would force L((z/(1+z)-a)t)=0 for all t for some a in F_p, which is impossible. Thus all p^2 pairs of wild colors occur above that fixed tame residue pair. If z/(1+z) is in F_p, this variation instead traces one affine line.

For x of valuation v with 1<=v<=k-2, vary it first by multiplication by 1+pi^(k-1-v)t. The change to 1+x is in U_{k-1} with leading coefficient a nonzero scalar times t, hence gives every wild output. Then vary x by U_{k-1} to adjust the input arbitrarily without changing the output (its perturbation is in U_k). At v=k-1 the output is fixed as L(residue of x/pi^v), while the input can still be varied independently through all wild colors. At v>=k the output is 0. Tame colors do not change under these variations.

### Tame case: residue characteristic not 2 or 3

The quadratic component is nontrivial on units since c(-1)=3. By hypothesis so is the cubic component. The unit character on F_q* is therefore surjective to C6; q=7 mod 12 is necessary. Its relation is exactly the finite-residue relation union M(C6,3). To see the reverse inclusion, use positive valuation, the two substitutions, and units with residue not -1. No further output types occur.

For q>=441 this residue relation is full: for each pair of desired classes A,B, use the smooth projective Fermat curve A X^6 + Z^6 = B Y^6. It has genus 10, hence at least q+1-20 sqrt(q) rational points by Hasse–Weil; at most 18 are on the three coordinate axes. The lower bound exceeds 18 for q>=441. For q<441 with q=7 mod 12 the possibilities are primes p=7 mod 12 and 7^3=343 (odd extension degree and p>=7). The certificate enumerates all primes in the range by trial division and F343 via F7[t]/(t^3-2), verifies the primitive cycle and both surjective C6 labelings, and forms the exact augmented relations. The cubic polynomial is irreducible because 2 is not a cube in F7. This is a proved cutoff, not an arbitrary size search.

### Residue characteristic 2

Characteristic 2 itself is impossible since -1=1. The quadratic component is wild and nontrivial because -1 lies in U_1. The cubic component is tame and surjective on residue units. Hence q=2^f with f positive even. For any z not 0,1, the multiplier z/(1+z) is outside F2 and both parity colors vary independently above the fixed cubic pair.

For q>=64, all residue cubic pairs occur by the same Fermat-curve estimate with degree 3: q+1-2 sqrt(q)>9. For q=16 the primitive cycle of t in F2[t]/(t^4+t+1) gives all cubic pairs except (0,0), checked in the certificate. In particular both cubic pairs (1,0),(2,0) occur with all four parities. No target allows both complete parity blocks. Hence only q=4 remains.

In F4 the two residues other than 0,1 give cubic pairs (1,2),(2,1) with all parity combinations. If k>=3 the positive-valuation variation at v=1 gives every parity combination above (j,0) for each j in C3. Those blocks, inversion and S_3 already force every pair, impossible. If k=2, at v=1 the functional L is zero on exactly one of the three nonzero residues, and one on the other two. Thus for some j0 in C3 (incorporating the cubic color of pi), output 3 is possible exactly for inputs with a mod 3 != j0; output 0 is always possible by v>=2. Together with the two residue-unit blocks, the mandatory pairs and the two substitutions this is the exact relation. The three choices of j0 give the entire finite list needed, independent of ramification.

### Residue characteristic 3

The quadratic component is tame and nontrivial; q=3^f with f odd by the color of -1. The cubic component is wild and nontrivial. For f>=3, every prescribed quadratic residue pair has at least one solution z outside F3: the degree-2 Fermat curve is a smooth conic, has at least q+1 points, at most six on axes, and at most four points over each nonzero z with 1+z nonzero. Since q>=27, there are at least six such z for each pair. The two wild linear forms are independent at any such z, yielding all nine cubic colors per parity block, hence the full relation.

It remains q=3. For k=2, positive valuations v>=2 give all (a,0), and v=1 gives all input cubic colors with output cubic equal to L(1) or L(-1), chosen by the input parity and the parity of pi. In C6 language there is some parity h such that output 2 occurs for all inputs of parity h and output 4 for the other parity. At unit-unit residue z=1, the parity pair is (0,1); the multiplier is 2 in F3, so the possible cubic pairs constitute exactly the line a+b=d mod 3, for some d (the residue class of x is fixed, and U_1 variation suffices). The substitutions and M complete the exact relation. We allow all six (h,d) even if some are not attained by actual local fields.

For k>=3 the positive-valuation variation forces all pairs of output parity zero; applying the two substitutions forces all three parity blocks other than (0,1). The latter is a union of lines a+b=d mod 3, by the top-level variation. **At least two lines must occur.** If only one line occurred, the wild cubic character w would have w(x(1+x)) constant over x of residue 1. Writing y=2x+1, the set of y is pi O and x(1+x)=(y^2-1)/4. Comparing y=0 yields w(1-y^2)=0 for every y in pi O. For t,u in pi O the identity

    (1-t^2)(1-u^2) = (1-tu)^2 (1-((t-u)/(1-tu))^2)

then forces 2w(1-tu)=0, hence w(1-tu)=0 in C3. Every element of U_2 is 1-tu for such t,u. This contradicts k>=3. Thus there are only four possible unions (three choices of two lines and all three). This polarization step handles arbitrarily large ramification and conductor, not just small p-adic searches.

## 3. Exact finite closure certificate

The standalone Python certificate [local_product_barrier103.py](../sims/local_product_barrier103.py) implements the overapproximation just proved. For each target it generates every proper-image orbit union and every cubic-valuation-only orbit union, checks every eligible tame residue field, and adds the explicit dyadic/triadic lists. It discards factors not contained in T. Start at (e=0,R={(0,0)}) and repeatedly add any factor, retaining only sums with R subset T. There are finitely many masks and two e values. The reported counts include this start state.

| Target | Distinct allowed factor states | Reachable states |
|---|---:|---:|
| A | 14 | 15 |
| B | 17 | 18 |
| C | 18 | 19 |
| D | 12 | 12 |
| E | 14 | 14 |
| F | 24 | 24 |
| G | 29 | 29 |

In every case (3,T) is absent. This proves impossibility for arbitrary finite products, not a bound on the number of factors. Overapproximation only strengthens the exclusion.

A leading-coefficient Laurent lift retains R and adds M(J',e), where J' is the enlarged image generated by the old image and the valuation color. If its result is contained in T, then a proper-image result is already among the allowed factors. A surjective result with e=0 cannot fit. A surjective e=3 result from a proper image has old image {0,3}, so its mod-3 relation lies on the axes/diagonal and is included. For a lift of a full-image infinite-field relation containing M, no relation change occurs. Thus interspersing lifts does not circumvent the exclusion. In particular finite residue-field tame lifts are already covered in section 2.

For a character continuous for a finite set of places on a global field, weak approximation makes the diagonal F* dense in the finite product of the completions' multiplicative groups. A continuous homomorphism to a finite discrete group extends uniquely to that product (its kernel contains the intersection with an open neighborhood subgroup, or equivalently use uniform continuity and completeness of the target). It is the sum of its local restrictions. Weak approximation also makes the normalized relation exactly their Minkowski sum, because each prescribed local pair persists in an open neighborhood avoiding 0,-1. Theorem 1 follows.

## 4. Characteristic restrictions in arbitrary fields

Frobenius implies (a,b) in T -> (pa,pb) in T in characteristic p, as (1+x)^p=1+x^p. In addition p cannot be 2, and p=1 mod 4 is impossible since -1 is a square but its color 3 is odd. The finite check yields allowed residues p mod 6:

    A,B,D,E: {1}; C:{1,3,5}; F,G:{1,3}.

The prime-field restriction has image order 2 or 6. If order 2 and p=3, x=1 gives (0,3). For p>=7 the degree-2 conic argument above gives (0,3) as well. A,B,D,E omit (0,3), so require image order 6 in positive characteristic. Then p=7 mod 12. The same proved q>=441 bound and the exact prime-field tame scan give no permissible prime for A,D and only 7,31 for B,E. For C,F,G the possible primes under surjective restriction are exactly the inclusion lists in the statement. Here inclusion in T can be tested after augmentation because M(C6,3) is already a subset of T. This establishes Theorem 2.

## Reproduction and limits

Run python3 sims/local_product_barrier103.py from the problem directory; it asserts all seven closure exclusions, the counts, exact F16 residue relation and the Frobenius/prime-field conditions. The analytic ingredients are the conductor variations, polarization, finite-field point bound and weak approximation. We have not proved that arbitrary field characters realizing these tables must be continuous in such a topology. Thus the general order-seven interval remains 29–36, and general effective recognition remains open. This theorem establishes a structural obstruction, not seven additional unrestricted nonquotient certificates.

References: Baker–Jin, Proc. AMS 149 (2021), 63–70, [arXiv:1912.11496](https://arxiv.org/abs/1912.11496), theorem 1.1 and remark 1.2 (finite-field stabilization via Weil bounds), theorem 4.1 (full opposite sum); earlier local-character and weak-approximation constructions in this dossier. The conductor/finite-product barrier above goes beyond the earlier bounded local constructions. Novelty beyond this dossier is not yet independently cleared.
