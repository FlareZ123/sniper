# Two odd prime supports: closed unit law and exact polynomial-size all-residue algorithm

Agent 118, 2026-12-13. Author-level companion to MO 515932; independent review and external novelty pending. No new original-problem count. Together with the [complete {2,p} classification](two-prime-all-residue-agent118.md) and [prime-power formula](cyclotomic-phase-law-agent118.md), this gives an exact, polynomial-size classification for every single-sine frequency with at most two distinct prime factors. The odd-prime unit formula is closed and uniform over all primes and exponents; the nonunit formula uses rational transportation cuts, not an exponential enumeration of margin lifts.

## 1. Statement

Let 3<=p<q be distinct odd primes and m=pq r, with all prime factors of r in {p,q}. Write C_{n,b}(theta) for the normalized closed phase cutoff and Q(n,b)=max_theta C_{n,b}(theta), as in the [slack-lifting theorem](new-prime-slack-lifting-agent118.md). The single-sine ordinary and fractional sharp threshold at sampling residue b mod m is alpha_*=1/Q(m,b) by the earlier exact analytic phase law.

**Theorem 1 (units).** If gcd(b,pq)=1, set L=r/gcd(r,b). Then

    C_{pq,b}(theta)=(p-1)/(2p)+d(pq theta)/(pq),
    Q(pq r,b)=(p-1)/(2p)+1/(2pq L),

where d is distance to Z. In particular every unit of the full frequency has L=r. The threshold is strictly less than 2p/(p-1)<=3; this sharp classification is independent of the larger prime except for its finite-grid correction.

**Theorem 2 (all residues).** The following finite formula computes the exact fixed-offset law and global cutoff for arbitrary b, in polynomially many rational operations as a function of the numerical frequency m (not its bit length). No numerical solver is used. Put N=pq, g=gcd(b,N), L=r/gcd(r,b/g), and U=N theta. Define for 0<=a<=p, 0<=c<=q

    W(a,c)=a q+c p-2ac;
    D(n,j,s)=min(j,s)-j s/n;
    E(n,j)=j(n-j)/(2n).

For an integer k put T=U-1/2+k. Define

    R_k(a)= E(p,a) if p does not divide b,
            D(p,a,(k+(p-1)/2) mod p) otherwise;

    S_k(c)= E(q,c) if q does not divide b,
            D(q,c,q-((k+(q-1)/2) mod q)) otherwise.

Use least nonnegative residues in these expressions. Put

    F_k(U)=max_{a,c: W>0} [T(a/p-c/q)+R_k(a)+S_k(c)]/W;
    t_b(U)=min_{k in Z} F_k(U).

Then

    C_{N,b}(theta)=1/2-t_b(U),
    Q(Nr,b)=1/2-min_{0<=U<=g/L} max_{0<=i<L} t_b(U+gi/L).

In the domain 0<=U<=g, it suffices to take integers

    -(N-1)/2-g <= k <= (N+1)/2.

Moreover, in a constant-residue row axis it suffices to take a in {0,s,p}, s=(k+(p-1)/2) mod p; in a constant-residue column axis it suffices to take c in {0,q-s,q}, s=(k+(q-1)/2) mod q. Thus when b=0 mod N each k requires at most nine cuts, and when exactly one prime divides b at most three times the length of the other axis plus three cuts. The formula gives an exact rational answer for every residue, including arbitrary supported powers. A piecewise-affine envelope implementation is supplied.

## 2. CRT and the transportation criterion

Index the N phases by j=q i+p j' mod N, 0<=i<p, 0<=j'<q. Let y_{ij'}=x_{ij'}-1/2. For a closed margin Q0 write t=1/2-Q0, so |y|<=t. Integral prime-cycle generation makes the two families of line congruences necessary and sufficient. The row and column sums must satisfy

    R_i = U/p+q b i/p-1/2 mod 1;
    S_j = U/q+p b j/q-1/2 mod 1.

Here both primes are odd, so the centered affine half-integer term is always -1/2 modulo 1, for every integer b. The common total of the row and column sums is T=U-1/2+k for some integer k, because the total of either list of residues is U-1/2 modulo 1.

For prescribed real row sums R_i and column sums S_j of common total T, a matrix |y_ij|<=t exists iff for every row subset I and column subset J,

    sum_{i in I} R_i - sum_{j in J} S_j
       <= t (|I|(q-|J|)+|J|(p-|I|)).

Necessity follows by cancelling the common I x J cells and bounding the remaining signed entries. For sufficiency, shift every entry by t. The nonnegative matrix now has upper bound 2t, row demands R_i+q t and column demands S_j+p t. The cut inequalities with one full/empty side imply nonnegativity of these demands. Send flow from a source to rows with the row-demand capacities, then from each row to each column with capacity 2t, then to the sink with the column-demand capacities. The displayed inequalities are precisely that every source-sink cut has capacity at least the common total demand. For completeness, the finite real-capacity max-flow/min-cut argument: a maximum exists by compactness of the bounded feasible-flow polytope; if its residual graph has a positive-capacity augmenting path one can increase its value; otherwise the vertices reachable from the source define a cut of saturated forward edges and zero reverse flow, with capacity equal to that maximum. Hence full demand is attained. Undo the shift. For fixed sizes a=|I|,c=|J| the largest left side is the sum of the a largest row sums minus the sum of the c smallest column sums. This reduces all subset cuts to (p+1)(q+1) size pairs, with the two W=0 cuts automatic.

## 3. Balancing all integer lifts

Fix T. Among all lifts of a prescribed list of residues with that total, the most balanced choice is optimal for every cut simultaneously: if two lifted entries differ by more than one, transfer one unit from the larger to the smaller. This preserves congruences and total; every top-j sum weakly decreases, and every bottom-j sum weakly increases. Indeed a top-j subset containing only the recipient can gain one unit, but before the change replacing that recipient by the donor would have gained more than one; all other subset types are unchanged or decreased. The bottom statement follows by the common total. The squared sum strictly decreases at every such move; bounded squared sum and integer lift differences imply finitely many possible states along this procedure, so it terminates with span at most one.

If the residue list is a uniform grid of n distinct residues, span at most one forces the sorted entries to be the consecutive grid lifts with step 1/n. Their common total determines the sorted list uniquely: its entries are (T-(n-1)/2+i)/n, i=0,...,n-1. Thus the top-j sum is jT/n+E(n,j), and the bottom-j sum is jT/n-E(n,j). If all residues are identical, the balanced entries consist of n-s equal lower lifts and s upper lifts exactly one higher. The top-j deviation from jT/n is D(n,j,s); the negative bottom-j deviation is D(n,j,n-s). This includes s=0 without ambiguity.

For the row residue list in section 2, the uniform case is p not dividing b; otherwise the common congruence representative is U/p-1/2, and the number of upper lifts is (T-p(U/p-1/2)) mod p=(k+(p-1)/2) mod p. Similarly for columns. These balanced row and column sums are legitimate lifts with total T. Replacing any candidate's margins by the balanced ones can only help all transportation cuts, so feasibility for some lifts at that total is EQUIVALENT to feasibility for the balanced lifts. Applying section 2 yields precisely F_k(U) in Theorem 2.

There is always a solution at t=1/2 (take any representatives of the original affine phases). Thus at the minimum over k, |T|<=N/2, proving the displayed finite range of k on 0<=U<=g. In a constant row axis the numerator of each cut ratio is affine in a on the two intervals cut at a=s; the denominator is affine in a at fixed c. A ratio with positive denominator is monotone or constant on each interval, so only its endpoints can maximize. If a boundary endpoint has W=0, it is one of the two empty/full cuts with zero numerator, and the ratio is constant along the adjacent interval from that endpoint; the other endpoint suffices. The column argument is identical. This proves the claimed cut reduction.

## 4. Closed unit law: a two-endpoint integer inequality

Assume b is a unit modulo N. Index translation and reflection allow U in [0,1/2]. The column sums form the congruence grid of step 1/q; the largest distance of these residues to Z is 1/2-U/q. Therefore every feasible matrix needs

    t >= t0=1/(2p)-U/(pq).

For attainment choose k=0, T=U-1/2. Both lists of preferred balanced sums are the arithmetic progressions of section 3. For each cut size pair a,c, the exact difference between the right and left sides after multiplying by 2pq is affine in U. It suffices to check U=0 and U=1/2. At the latter endpoint the difference is

    F=(q-1)(aq+cp-2ac)-aq(p-a)-cp(q-c).

At U=0 the difference is F+2a(q-c), so only F>=0 is needed.

When q=p+2 the expression factors exactly:

    F=(c-a-1)(p(c-a)-2a).

Writing z=c-a, if z<=0 both factors are nonpositive; if z=1 the first vanishes; if z>=2 both are nonnegative since a<=p. Thus F>=0 for all integer cuts in this case, including twin primes.

Otherwise q>=p+4. If a=0, F=p c(c-1)>=0 by integrality; if a=p use the symmetry (a,c)->(p-a,q-c). For 1<=a<=p-1 put z=qa-pc and B=pq. Direct expansion gives

    B F = D+z(B-aq-cp)+(q-1)z^2,
    D=(q-p-2)a(p-a)q^2.

Since |B-aq-cp|<=B, we have B F>=D+(q-1)z^2-B|z|. This is nonnegative by completing the square:

    4(q-1)(D+(q-1)z^2-B|z|)
       = (2(q-1)|z|-B)^2+4(q-1)D-B^2 >=0.

The final constant is nonnegative because a(p-a)>=p-1, q-p-2>=2, q-1>=p and 8p(p-1)>=p^2 for p>=3. Hence all cuts hold and a matrix with t=t0 exists. The argument proves the fixed-offset formula with no computation. The two endpoints also handle the tie of the preferred lifts at U=0. Reflection gives the remaining U, and unit index reordering gives every b coprime to N.

## 5. All supported powers and exact rational envelope optimization

For m=Nr, prime cycles stay within residues a mod r. The slice a+rj has scaled offset U+ba/r. Index translation of the base gives period g=gcd(b,N) in U (possibly a smaller fundamental period); hence these offsets comprise exactly an L-grid mod g, L=r/gcd(r,b/g). At fixed U, all slices are independent, and the required centered radius is the maximum of their individually minimal radii t_b. Translation by g/L permutes the grid, so optimizing U in [0,g/L] suffices. This proves the global formula in Theorem 2. For units of N, the fixed-offset law is increasing in d(U); the maximum of the minimum distance on an L-grid is 1/(2L), proving Theorem 1 for all r.

For general b, each F_k is the maximum of finitely many rational affine lines in U, and t_b is their pointwise minimum over the finite k range. Construct each upper envelope by sorting slopes and maintaining their ordered intersection stack, then take lower envelopes by merging piecewise-affine functions. Restrict the resulting function to each of the L grid intervals and translate its domain to [0,g/L]; their maximum is again continuous piecewise affine. Its global minimum is attained at a segment endpoint, yielding an exact rational cutoff. Alternatively, all breakpoints occur among pairwise intersections of the finitely many shifted affine lines or endpoints, so brute arrangement enumeration already gives polynomially many exact rational operations in numerical m. The envelope implementation avoids that large arrangement in practice. No enumeration of exponentially many row/column margin choices or slice combinations is needed.

## 6. Reproduction and concrete outputs

[odd_two_prime118.py](../sims/odd_two_prime118.py) uses only standard-library Fraction and exact rational envelopes. From the problem directory:

    python3 sims/odd_two_prime118.py --p 3 --q 5 --r 15 --b 5
    python3 sims/odd_two_prime118.py --verify

The first command gives Q=103/360 and alpha_*=360/103 at frequency 225, residue 5. The second checks every legal margin lift independently at 20 rational offsets for base 15 in all gcd classes (not using the balancing lemma), 315 unit closed-law cuts over ten primes, and 340 envelope/direct-formula comparisons. All pass. The independent all-lift checker evaluates the transportation criterion for the actual integer choices, so it tests the majorization reduction as well as the affine algorithm.

Selected exact outputs:

| frequency | Q at b=1 | Q at b=p | Q at b=q | Q at b=pq |
|---|---:|---:|---:|---:|
| 15 | 11/30 | 11/30 | 13/30 | 1/2 |
| 45 | 31/90 | 67/210 | 29/90 | 11/30 |
| 75 | 17/50 | 111/350 | 3/10 | 1/3 |
| 225 | 151/450 | 331/1050 | 103/360 | 3/10 |
| 21 | 5/14 | 5/14 | 19/42 | 1/2 |
| 441 | 295/882 | 33/98 | 227/756 | 13/42 |

In each row p,q are the two primes of the frequency. Nonunit powers may have smaller Q than units, so a unit-only classification cannot establish the unrestricted residue threshold.

[BeattyOddTwoPrime118.lean](../formal/BeattyOddTwoPrime118.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, proves the unbounded integer cut inequality of section 4, including the twin-prime factorization, complement, gap decomposition, completing-square bound and first endpoint. Eleven printed theorem axioms are limited to propext, Classical.choice and Quot.sound. The transportation, balancing and analytic arguments are in the manuscript, not fully kernel formalized.

This resolves the full two-distinct-prime-support classification in the algorithmic sense (closed formulas on units and for {2,p}; exact polynomial-size rational algorithm for nonunit odd pairs). Higher supports, closed nonunit odd-pair formula simplification, and a uniform unrestricted single-sine optimum remain open. No new original-problem count.
