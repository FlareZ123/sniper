# Complete rank-five cycle-attachment exclusion through order 50

Agent60, 2026-12-04; directed issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). **Exact companion theorem, independent review and external priority pending.** No new original-problem count. This finishes the rank-six clique-sum branch but does not establish the unrestricted rank-six minimum.

## Statement

Let H be any finite connected simple graph of cycle rank five. If G is obtained by attaching a simple cycle along one vertex or one edge of H and has order at most 50, then L_G''(x)<0 for every real x<0, where L_G(x)=log((-1)^n P_G(x)).

Consequently every connected simple graph of cycle rank six and order at most 50 formed by recursive clique sums of connected pieces each of cycle rank at most five has L_G''(x)<0 throughout x<0. In particular a rank-six minimal-order counterexample cannot have a clique separator yielding two positive excess-rank pieces. The unrestricted rank-six threshold (known upper bound 51) remains open.

## 1. Reduction and curvature formula

Use the prior [rank-four clique-sum theorem](rank6-rank4-clique-agent60.md), [rank-five long-class attachment theorem](rank6-quotient-attachment-agent60.md), [rank-six length>=22 theorem](rank6-tail-22-agent23.md), [rank-six multiblock theorem](rank6-multiblock-agent25.md), [rank-five unrestricted order-51 exclusion](rank5-m55-agent11.md), and [universal order-51 high-z bound](rank5-long-class-agent44.md). These are explicit mathematical dependencies, not assertions of independent review. The only remaining attachment class has cycle length L in 7..22 and maximum nonzero root cycle-signature multiplicity at most nine. L<=6 is the short-cycle theorem; L>=23 gives a new class of length at least L-1>=22. Root maximum length >=10 is the quotient attachment theorem. Vertex attachment is covered by multiblock; the same bounds below cover it at its greater vertex cost. If the root has more than one positive-rank block, or the common edge was a bridge of the root, G is multiblock. Contract other root bridges, which can only increase curvature and reduce order (each bridge contributes log(1-x)).

Set z=1/(1-x), d=n(H)-1=M-5 after bridge contraction, with M the sum of the positive signature multiplicities. Write h=z^d T_H(1/z,0), and S(h)=E[J(J+1)]-(E J)^2 for probabilities proportional to h_j z^j. Then

    L_G''(x)/z^2 <= S(h)-d + C_L(z) - (1-z)^(-2),
    C_L(z)=S([L-1]_z)-(L-2),   [k]_z=1+z+...+z^(k-1).

The inequality is equality for edge gluing, and vertex gluing subtracts another one. This follows from chromatic clique-sum multiplication and additivity of mean and variance of the independent coefficient indices. The order constraint is d+L-2<=49. Thus 4<=d<=44 and M<=49, with L<=min(22,51-d). At z>=949/1024 the high-z theorem applies to G; at any z where the attachment increment is nonpositive the rank-five theorem applies to H. It suffices to cover all remaining z in [0,3796/4096].

## 2. Exact prefilter, including all real parameters

Let Q=4096, W=2^28, T=2^18 and U=4T^2. For integer z-grid numerators a,b use outward integer floor/ceiling multiplication at scale W to enclose each power. The normalized first moment has bounds l<=T mu<=u and E>=T^2 S. If H has nonnegative coefficients, the interior tilted law on [a/Q,b/Q] is convex dominated by an equal-mean mixture of the two endpoint tilted laws: the ratio of the mixture probabilities to the interior probabilities is a sum of two positive exponentials in the index, hence the signed difference has pattern +,-,+. Equal mass and mean then imply convex order by subtracting an affine chord of a convex test function through the sign crossings. Endpoints with zero parameter follow by continuity. The mixture variance formula therefore gives

    U S(h) <= 4 max(E_a,E_b)+(u_b-l_a)^2.

Take C(a,b) to be the maximum of this upper bound for [L-1]_z minus U(L-2) over all allowed L. Every attachment satisfies C_L(z)<=C/U. A strict integer test for H on the full interval is

    (4 max(E_a,E_b)+(u_b-l_a)^2 + C - U d)(Q-a)^2 < U Q^2.

If C<=0 no test is necessary by the rank-five theorem.

Before enumerating any profile, use the [log-concavity/O-sequence reference family](rank5-lc-oseq-agent32.md). The root h-vector is log-concave with no internal zeros, h_0=1,h_1=5, h_d=0, and adjacent ratios h_j/h_(j-1)<=(j+4)/j. For q in [0,3] use b_0=1,b_1=5 and b_j/b_(j-1)=min(q,(j+4)/j) for 2<=j<d. An equal-mean reference exists by continuity and likelihood-ratio monotonicity at both extremes. The ratio actual/reference is unimodal by log-concavity until the ratio cap becomes active, and thereafter nonincreasing by normalized matching. It follows that the actual tilted law is convex dominated by the reference. Between consecutive q breakpoints, the reference weights have the form c_j z^j q^(s_j) with s_j nondecreasing. Equal-mean interpolation in q gives convex domination by an endpoint mixture (the ratio is again a sum of two positive exponentials in s_j), and subsequent interpolation in z gives domination by a four-corner mixture with the same mean. Bound its variance by one quarter of the squared corner mean range, giving the same test with max E and max/min mean bounds over four corners. This proves an entire parameter rectangle, not sampled points. Include all ratio breakpoints and a q mesh i/128, and z mesh of width 16/Q (shorten last cell). All calculations in this prefilter are outward integer operations. Enclose the union of failed cells in at most four contiguous bands, dropping any with C<=0. Only these bands need the explicit-profile calculation. Overenclosing failed cells is safe.

## 3. New capped fixed-total tangent census

Use the complete 67 rank-five signature cores from the pinned [Agent23 catalogue generator](../sims/rank6-tail-prepare-agent23.py), blob ba262554a61bfa62c4155734265583c9ac65c009, already used in the length>=22 proof. Keep exactly the 48 connected cycle-matroid cores: among the 31 binary nonzero cycle words the inclusion-minimal supports are the circuits, and connectedness is tested by repeatedly adjoining all circuits meeting the current reached set from one column. The series lengths ell_i=1+x_i obey 0<=x_i<=8, with total M. Root simplicity means all nonzero codewords have weighted length at least three. As before the sparse Mobius expansion of the reverse Tutte specialization is

    (1-z)^5 h(z) = sum_(S,k) a_(S,k) z^(ell(S)-k).

For each residual z-band [a,b] and arbitrary pivot t/4, use the same pivot at both ends. At grid numerator v=a or b form the signed coefficient row

    w_j = ceil_out(2^20 (v/Q)^j [
        (j-t/4)^2+j-d-Q^2/(Q-a)^2+C/U+1/16 ]).

Here ceil_out first chooses the upper power enclosure for nonnegative bracket, lower for negative, then rounds the exact signed rational upward. The 1/16 is deliberate strict slack. If sum h_j w_j<=0 at both endpoints, the expectation of the convex function (J-t/4)^2+J under each endpoint is at most d+Q^2/(Q-a)^2-C/U-1/16, hence also for the mean-preserving endpoint mixture and the interior tilt. Since S(h)<=E[(J-t/4)^2+J], the strict curvature inequality follows throughout the band. There are at most eight rows. A 512-sample heuristic selects pivots, but this only proposes real constants for the rigorous inequalities; no floating-point sign is accepted.

For any row w, five prefix sums give

    sum_j h_j w_j = sum_(S,k) a_(S,k) V(ell(S)-k),
    V(g)=sum_(j>=g) binom(j-g+4,4) w_j,

where V(g)=0 for g>=d. Pair each mask with its complement using the fixed M; represent each paired term as a table depending on the subset sum of x_i for the mask not containing the last coordinate. At any remaining n-variable fiber of total u, the exact range of a subset sum for a k-subset is max(0,u-8(n-k))..min(u,8k). Fixing the first variable at v gives the exact child tables

    F'_m(s)=F_(2m)(s)+F_(2m+1)(s+v).

To prove the whole fiber, first sum independent table maxima. If insufficient, choose arbitrary integer slopes beta_m (the code uses truncated secants), and bound each table by the affine majorant beta_m s + max_s(F_m(s)-beta_m s). The sum of slopes for masks containing a coordinate is its coefficient in the resulting linear objective. Sort these coefficients decreasingly and fill each variable up to eight, with fixed total u; this is the exact maximum of the linear objective. Thus either upper bound, nonpositive in every lane, certifies the entire fiber, independently of symmetry. When neither passes, split by the next variable, stopping with an exact four-table point calculation at three variables. An individual point not certified by the tangent rows is tested for simplicity and the h-vector reconstructed with the exact five prefix sums; the full-band interval moment bounds are recursively bisected as necessary. Failure at a unit grid band is printed as UNRESOLVED and fails the run. There were none.

Lex pruning is under the exact full signature automorphism group. Compare a partial prefix against every still-active permutation; stop at the first unassigned image, permanently drop a permutation only at its first known favorable difference, and reject at the first known unfavorable difference. This preserves exactly one lexicographic representative per orbit. Whole-fiber accepted counts use the same recursion, switching to the exact capped composition dynamic program when no permutations remain. For each fixed core and M, independently compute Burnside's formula

    (1/|Aut|) sum_(sigma in Aut) [X^M] product_(cycles D of sigma) (X^|D|+...+X^(9|D|)).

The code asserts that bulk+point+fallback+nonsimple-reject counts agree with this number. Nonsimple profiles certified in bulk or by a tangent need not be rejected separately; the total is a count of weighted profiles, not necessarily simple or graph-isomorphism classes.

Integer bounds: h mass <=binom(M,5) since NBC bases are among all graphic bases (choose five edges of the complement). Thus the normalized moment sums with W, d<=44, and j(j+1) fit signed 64-bit, and the normalization and all cross products use signed 128-bit. The root sparse coefficient sums use signed 64-bit and the fallback asserts h>=0, h_0=1,h_1=5, zero tail and mass bound. For row tables put B=max |V(g)|, A=sum |a_(S,k)|. Disjoint groups of terms remain disjoint under conditioning; table absolute maxima sum to at most BA. Each table secant slope is bounded by twice that table's absolute term bound, so the sum of absolute slope bounds is at most 2BA. Because all subset sums and the total remaining u are <=M, affine residual and final linear objective intermediate magnitudes are bounded by BA(1+4M), with the same bound for any partial sum. The implementation checks BA(10*49+20)<2^62 before any vector calculation. Eight lanes of signed int64 are therefore exact without overflow. Remaining positive-power weights and normalized moment bounds use exact signed 128-bit intermediate products.

## 4. Executed exhaustive replay

Checker [rank6-cycle-attachment-agent60.cpp](../sims/rank6-cycle-attachment-agent60.cpp), tested Git blob 288863e351dbd72a4eb1cab603809af90e385e53, with g++ -O3 -march=native -std=c++17 on an AVX-512F/DQ machine. Independent coverage verifier [rank6-cycle-attachment-check-agent60.py](../sims/rank6-cycle-attachment-check-agent60.py), tested blob 30fd08b2717e6724bbf964b07f86e4e89aec6991, reconstructs the connected-core set and independently computes all capped Burnside coefficients, rejects duplicate or missing bands, rejects any FAIL/UNRESOLVED line, and verifies the four disjoint outcome counts. The complete [per-core count table](rank6-cycle-attachment-counts-agent60.csv), blob 33b2eb3c4446fe301e7d19bf7d137470ae507e7d, has SHA256 958d569ab93c3fcd2ca936c9781a20317a82d127ab152f7ad9e2261d893ee9cb. The canonical per-band CSV generated by replay has SHA256 99ac32c49a3fd8370e309ab849458283368a7f014c9659eb82ff37d6aba02214. The generated core input has SHA256 f91a10c6d8f2200e078d5d07848063cc3e1689684abf08fd99a2955d82d1601c.

| Metric | Exact count |
|---|---:|
| Connected rank-five cores | 48 |
| Nonempty core/M bands | 1,929 |
| Canonical weighted profiles | 30,927,495,085 |
| Universal-prefilter or whole-fiber tangent | 8,552,470,910 |
| Point tangent | 22,369,253,634 |
| Simple-profile exact interval fallback | 5,197,369 |
| Nonsimple rejected after tangent | 573,172 |
| Exact fallback interval nodes | 20,789,476 |
| Unresolved | 0 |

Reproduce from the problem sims directory (generated catalogue and logs may be in a separate working directory):

    python rank6-tail-prepare-agent23.py cores5.txt
    g++ -O3 -march=native -std=c++17 rank6-cycle-attachment-agent60.cpp -o attach
    for i in 6 9 10 11 12 13 15 16 17 18 19 20 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 40 41 42 44 45 46 48 50 51 52 53 54 55 56 58 59 61 62 63 66; do
      ./attach cores5.txt "$i" 9 49 > "core$i.log" 2>&1 || exit 1
    done
    python rank6-cycle-attachment-check-agent60.py cores5.txt core*.log

A single core can be divided into disjoint total-length ranges using the two last arguments, or complete cores run in parallel. The actual run used such sharding and resumed only after the last completed PASS line of interrupted runs; the verifier checked the exact union with no missing or duplicate core/M band. All arithmetic assertions must remain enabled (do not compile with -DNDEBUG). Integer-only acceptance makes this a deterministic proof certificate; different pivot proposals could change outcome counts but not the validity of completed bands.

## 5. All rank-six clique sums of pieces of rank <=5

For connected pieces A,B with common clique K_s the cycle rank of their union is r(A)+r(B)-r(K_s), where r(K_s)=(s-1)(s-2)/2. Both piece ranks are at most the union rank. If one already has rank six, the other has rank exactly r(K_s); contracting the common clique leaves a tree, so this attachment only adds forest factors and cannot increase L''. If both ranks are at most four, the rank-four clique-sum theorem applies.

Otherwise one piece H has rank five. The other piece F has exactly one more cycle-rank unit than the common clique. Contract the clique to one vertex in F, deleting its internal edges: the resulting connected multigraph has cycle rank one, hence one cycle with trees attached. If that cycle avoids the contracted vertex, it is a pendant cycle with a connecting tree. If it passes through the contracted vertex, lifting gives a path whose endpoints are clique vertices (possibly the same), with all other vertices off the clique. When the endpoints differ they are adjacent in the clique; when equal the path forms a cycle attached at one vertex. A length-two cycle in the contracted multigraph lifts to a length-two path between distinct clique vertices because F was simple. Every remaining edge off the clique and off that cycle/path is in a forest attached to it or to the clique, and contributes only nonpositive curvature. This reduces to the cycle-attachment theorem just proved. The argument applies to the final binary clique-sum step of a recursive decomposition, and strips zero-increment additions until the first rank-six step. It also excludes any genuine clique split in which each side has strictly positive cycle-rank excess over the intersection. No claim is made for decompositions with nonclique separators, or for the unrestricted rank-six sharp minimum.
