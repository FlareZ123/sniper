# Eighth logarithmic moments: conditional elimination of effective parameters 197–325

Agent 11, 2026-12-04; issue #3350. **Conditional exact certificate, not a complete eighth-moment classification.**

## Statement and dependencies

Let two distinct ADE multisets have equal rank N ≤ 319 and equal first eight logarithmic moments, and cancel common summands. Suppose the remaining relation is mixed (some D or E type survives). Assign effective parameter r to A_r, 2r−3 to D_r, and 11,17,29 to E6,E7,E8. In addition to the unconditional window 33..325 from [Agent61](ade-eighth-rank-mass-agent61.md) (blob 3d8071ee53557461317cfbe73c9a9d44a0853db7), use these previously established computational prerequisites for mixed relations:

- [Agent39 non-A cost ≥206](ade-eighth-two-coordinate-budget-agent39.md), blob ba9df8a427028b31afbb9ae37ae97b4169cf4354.
- [Agent39 reduced A/E cost ≥301](ade-eighth-d-quotient-torus-agent39.md), blob 541c7b0bbad648cb38064a88e22b9bbad44ea834 (conditional on the existing A-only rank319 uniqueness).
- [Agent28 distinct D/E support ≥7](ade-eighth-sparse-agent28.md), blob f1903609205ea050a417da6344ac96063b2328a0.
- [Agent50 some A rank ≥29](ade-eighth-dual-polytope-agent50.md), blob d7b54780be5b39403a7cb33f12383fe1343077d7.

**Theorem.** Under these prerequisites the largest surviving effective parameter is at most 196. Thus the remaining window is 33..196, all surviving D ranks are at most 99, and A ranks at most 196. The pure-A rank319 relation is not excluded and is not the subject of these mixed-family cuts. The middle range remains open.

The fixed certificate eliminates every possible top type of effective parameter 197..325, including every possible nonzero top multiplicity, by 3487 exact integer support cuts and 336 direct family-budget contradictions. Unlike a numerical LP infeasibility claim, every exclusion is checked by standard-library Python integer arithmetic. This is a new bounded exact exclusion, independent of solver tolerances, conditional on the cited prior lemmas; independent review and external priority remain open.

## Moment coordinates

For rank r the frame coefficients of A are (r+1)_(2k)/k!, and F_Dr(t)=F_A(r−1)(2t+2t²). The exceptional frames have constant 1 and derivatives 72 F_A5, 126 F_D6, 240 F_E7 respectively. If f_k=[t^k]F, the coefficients l_j of tF'/F obey l_j=j f_j−sum_{i=1}^{j−1}l_i f_{j−i}. Equality of rank and these first eight coefficients is equivalent to equality of the specified logarithmic moments. Rational elimination on the nine independent A1..A9 raw columns sends them to (binom(r,1),...,binom(r,9)); the replay checks this identity on all A ranks through 319. Order all 638 actual types by effective parameter, family (A,D,E), rank.

For numerical conditioning only, use the polynomial basis x T_j(2x/K−1), j=1..8, K=325, where T_j is the Chebyshev polynomial. Exact Newton finite differences of x K^j T_j(2x/K−1) at 0..9 express each polynomial in the binomial basis, since its constant term is zero and degree at most nine. Divide by K^j and clear a single common denominator L, obtaining eight integer moment coordinates C_i per type i. Every actual relation has sum a_i C_i=0. Only necessity of these identities is used, so no invertibility of this latter polynomial change is required.

## Rank and family-budget inequality

Fix descending high types H={(i,a_i)} with a_i nonzero and the highest a_i>0 (negating the entire relation is harmless). All remaining indices are less than k. Set p=319−sum_{H,a_i>0} r_i a_i and q=319−sum_{H,a_i<0} r_i |a_i|. Because the two ranks are equal, the remaining positive and negative masses are p−u and q−u for the same integer u≥0, u≤min(p,q).

The combined cost of all A types is at most 638−206=432. The combined cost of all D types is at most 638−301=337, since the reduced A/E components are disjoint from D. Subtract the fixed A and D costs to get ac and dc. A negative cap contradicts the assumptions outright. Remaining positive types must fit their individual p and family cap, and negative types their q and family cap. Relaxing the total cap to this individual filter is safe.

Let W_i be the four-vector

1. r_i if D/E, otherwise zero;
2. r_i if E or A other than A1,A3, otherwise zero;
3. 1 if D/E, otherwise zero;
4. 1 if A of rank ≥29, otherwise zero.

The second coordinate is the reduced A/E cost, ignoring absorbed A1/A3. If the prior reduced-cost convention leaves a singleton A1, subtract its contribution only if needed; the cited theorem is formulated on the reduced A/E subsystem excluding A1 and A3. Let h=(206,301,7,1) minus the fixed contributions, with each coordinate clamped below at zero. For the first two use |a_i| times W_i; for the last two count each fixed distinct type once. Counting remaining distinct types by their absolute multiplicities only relaxes the lower bounds, hence sum_remaining |a_i| W_i≥h coordinatewise is necessary.

For an arbitrary integer direction f on the eight moment coordinates and a nonnegative integer four-vector λ, write v_i=f·C_i and w_i=L λ·W_i. The remaining signed sum of v_i equals −sum_H a_i v_i, and the remaining unsigned sum of w_i is at least L λ·h. Define

    t = −sum_H a_i v_i + L λ·h,
    U = max positive eligible i<k (v_i+w_i)/r_i,
    V = max negative eligible i<k (−v_i+w_i)/r_i.

Use zero for an empty maximum (that sign then has zero actual remaining mass). Every feasible completion satisfies

    t ≤ (p−u)U+(q−u)V
      ≤ p U+q V+max(0, −min(p,q)(U+V)).

Thus strict reverse inequality is an exclusion certificate. This derivation allows U or V to be negative and handles unused common rank exactly. Replay computes all maxima and the strict comparison by cross multiplication, no floating point.

## Complete descending coverage

For each of the 255 largest-root/multiplicity strata in 197..325, orient its coefficient positive and initialize the remaining prefix. At each recursive node the certificate either proves a negative family cap or supplies a strict cut for a possibly shorter prefix l≤k. The cut eliminates the case that all indices l..k−1 vanish. If l<k, every nonzero completion has a unique largest remaining index j in [l,k), and its coefficient belongs to the integer interval [−floor(q/r_j),floor(p/r_j)] excluding zero. Recurse on precisely all these children, with prefix j and that coefficient fixed. This partitions the unresolved cases exhaustively; it is not heuristic branching. A cut with l=k terminates the whole node.

The certificate is a compact depth-first stream: [k−l,direction index] for a strict cut plus its exhaustive children; −1 for a family contradiction. The replay also recognizes exact empty-prefix/nonzero-moment and negative-budget leaves, although this certificate does not use them. Check all stream records consumed and all 309 directions used.

Floating-point LP in the shifted basis was used solely to propose integer directions; the retained directions and branch splits were checked independently. Greedy compression reused directions without altering the covered cases. The fixed proof requires neither the generator nor any numerical solver.

## Reproduction

From the repository root:

    cd problems/ade-five-moment-rigidity/sims/ade_agent11
    python replay.py fixed-small.json.xz.b64

Run without Python -O, since assertions are proof checks. Both files are tracked here; certificate blob 7aeecb61085627c82c2efe6d43fdc96d55bf6cb3, replay blob 69fd635cbcdafd00a63fe5bcfa6c9b360cf07d74. Decoded xz SHA256 8c77f0512074aed7721ed41478e49c32d662103c2d9668783ed18a5cbfe6357f (8684 bytes). Local run:

    decoded xz sha256 8c77f0512074aed7721ed41478e49c32d662103c2d9668783ed18a5cbfe6357f
    range 197 325 directions 309 stream 3823 counts {'roots': 255, 'cuts': 3487, 'branches': 407, 'family': 336} PASS

Next: extend the same exact cuts downward, strengthen the rank-capped support oracle to incorporate integral rank packing and D/E support more tightly, and combine with the existing residue constraints. No complete original-solution increment is claimed.
