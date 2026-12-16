# Arbitrary reverse-shear action codes: exposure, free-coordinate and repeated-line obstructions

Agent 23, 2026-12-10, #4273. New author-level quantitative companion. This resolves the bounded-codimension and bounded-projective-direction frontiers of [Agent 39's odd-prime reverse shear](reverse-shear-obstruction-agent39.md), not the unrestricted sharp-rate problem or the original Wang conjecture. The independent-action estimate in that manuscript remains sharper for the full independent code. The argument here is different from the [forward-quotient mixed-code obstruction](bounded-mixed-code-agent39.md): the reverse action enumerator has signed Fourier factors, and we work directly with positive syndrome counts.

## 1. Statement

Let p be an odd prime, c=p-1, and Q <= F_p^d any linear action code. For integer weights b_i>=0 put

    F(Q,b) = c + sum_(x in Q) p^(sum_(i:x_i!=0) b_i).

For the reverse shear of A39 Section 1 with cyclic source C_(p^e), e>=2, the target rank is (p-1)d+1 and the homomorphism count is p^(e+e(p-1)d-1) F(Q,b). Indeed the order condition for a nonzero acting vector cuts the long fiber by p regardless of its support or scalar; the zero fiber is p times the normalized base. Neither the local norm calculation nor the elementary-rank proof requires that Q be the full vector space: the projection of an elementary subgroup of the target has dimension at most its number of active coordinates. Thus the group correspondence is the literal construction of that manuscript with restricted acting subgroup.

Zero-weight and unsupported coordinates can be removed as in Section 2; either the valuation is zero, or the effective code has D<=d supported coordinates with all weights positive, dimension k, and f free coordinates (coordinate axes contained in the effective code). In this notation we prove

    v_p F <= (D+k+4) 2^D (3/4)^(D-k+max(0,f-1)/2).          (1)

For any full-row-rank parity-check matrix of the effective code, let K be the number of distinct nonzero projective column directions (ignore zero columns). Set

    L=(K+1)^2+1,  delta=2^(-L-6).

Then independently

    v_p F <= (D+8) 2^D (1-delta/2)^floor(D/L).               (2)

The bounds are uniform over all lengths, with no bound on b_i. In particular any sequence of reverse-shear targets attaining the general upper logarithmic rate 1/(p-1) must have, along a subsequence realizing this rate,

    D/d -> 1,  k/D -> 1,  f/D -> 0,  K -> infinity.

Consequently D-k -> infinity but (D-k)/D -> 0. There must also be a free coordinate of weight 1 (indeed their number must be 1 mod p). This excludes every bounded-codimension action code, even when almost all coordinates are nonfree. The residual is an unbounded but sublinear codimension with unbounded projective diversity. No statement of sufficiency is made.

## 2. Zero weights, support and the first necessary carry

Write a parity-check map A:F_p^d -> F_p^l, with Q=ker A. Split coordinates into the zero-weight set I and the positive-weight complement J. Let L0 be the span of the columns on I and k0=|I|-dim L0. A fixed vector on J extends to a codeword iff its syndrome belongs to L0, and in that case exactly p^k0 extensions exist, all having the same weight. Thus

    F(Q,b) = c + p^k0 W(Q',b_J),

where Q' is the kernel of the induced parity-check map to F_p^l/L0, and W is the enumerator without the additive c. If k0>0 the valuation is zero. Otherwise the expression is exactly F(Q',b_J). Remove any coordinate identically zero on Q', which does not affect the enumerator. This proves the claimed reduction (including the empty code).

For positive weights a nonzero codeword contributes to exponent 1 iff its support is a single free coordinate of weight 1. Each such coordinate gives c vectors. Thus if m is the number of these coordinates,

    F = p + c m p mod p^2,
    v_p F>=2 iff m=1 mod p.

In particular a code without any free coordinate has valuation exactly one, independent of dimension and lengths.

## 3. Shortening jumps and a sharper free-coordinate loss

Work with D supported positive-weight coordinates, sorting the weights nondecreasingly. Let Q_i be the subcode supported on the first i coordinates, F_i=c+W(Q_i), and S_i the sum of weights on the union of supports of Q_i. Define B_i=C+S_i, C=D+k+4. We have

    F_i <= p^(S_i+k+1) <= p^(B_i-3).

Ignore positions where Q_i=Q_(i-1). Every remaining jump increases the dimension by one (adding a single coordinate gives an injection of the quotient into F_p). At a jump i all newly admitted codewords have coordinate i nonzero; the total weight is at least b_i, and the newly exposed support consists of s>=1 coordinates of individual weight <=b_i.

Stop at the first jump with b_i>v_p(F_(i-1)). The final valuation then equals the preceding valuation, because all later increments are divisible by p^b_i. The preceding active jumps satisfy b_i<=B_(i-1), so the budget increases by a factor at most 1+s. There are exactly k jumps in the full sequence. The elementary inequality

    1+s <= 2^s (3/4)^(s-1)      (s>=1)

follows from equality at s=1 and the successive ratio (s+2)/(s+1)<=3/2. This gives one loss factor for each newly exposed coordinate beyond the first in a jump.

A free coordinate i has Q_i=Q_(i-1) direct-sum F_p e_i, and its jump exposes just itself. Write B=B_(i-1), F=F_(i-1), b=b_i. The exact free-step recurrence is

    F_i = F + c p^b(F-c).                                   (3)

If b<=B/2 its budget factor is at most 3/2, an extra factor 3/4 compared with the single-coordinate doubling. If b>B/2 and active, we claim v_p(F_i)<=B. For b<v_p(F) the increment has valuation b, since F-c is a unit. Otherwise F=p^b u with positive p-adic unit u. Scalar orbits of size c on all nonzero codewords give F=1 mod c, and p=1 mod c, hence u=1 mod c. In particular u-c^2 is nonzero (c>=2). By (3),

    F_i = p^b [(u-c^2)+c p^b u].

Since u<=p^(B-3-b), c^2<p^2, b>B/2 and B>=D+k+4>=6 at a free step, the nonzero low term has magnitude <p^b. Its valuation is at most max(B-3-b,2). The active inequality b<=B-3 gives v_p(F_i)<=B, proving the claim.

If another active jump follows, exposing s coordinates, its weight is at most v_p(F_i)<=B, so the two jumps together cost a budget factor at most 2+s. This is bounded by 2^(1+s)(3/4)^s, by the same elementary inequality with argument s+1. Relative to the ordinary support-exposure loss (s-1), it charges one additional 3/4 factor. Process the active jumps greedily: charge ordinary jumps normally, a small free jump alone, a large free jump paired with the next active jump. At most one terminal large free jump is unpaired. Each extra factor covers at most two free jumps. If the active jumps have exposed D_a coordinates, increased dimension to k_a, and include f_a free coordinates, the final budget is therefore at most

    C 2^D_a (3/4)^(D_a-k_a+max(0,f_a-1)/2).

If q=D-D_a coordinates remain unexposed, the desired loss exponent in (1) increases by at most q+q/2: dimension only increases and at most q free coordinates are new. Since 2*(3/4)^(3/2)>1, the factor 2^q pays this difference. The frozen or final valuation is bounded by the active budget, proving (1).

## 4. Positive syndrome recurrence and high carries

For (2) use every prefix, not just support jumps. Write its parity-check columns a_i, let W_i(s) be the sum of p^weight over all prefix vectors of syndrome s, and let F_i=c+W_i(0). For any column a let

    V_i(a)=sum_(lambda in F_p^*) W_i(lambda a).

The function W_i is invariant under scaling syndromes by nonzero field scalars, and V_i depends only on the projective direction of a (with a=0 permitted). If a!=0 and V_i(a)>0, it has valuation >=1, because every vector of nonzero syndrome has at least one positive-weight coordinate. The translation operator S_a summing all c nonzero scalar multiples of a satisfies

    S_a^2 = (p-2) S_a + c I

by counting pairs of nonzero scalars with prescribed sum (also true for a=0, when S_a=cI). Adding column a_i=a with weight b gives exactly

    F_i = F_(i-1) + p^b V_(i-1)(a),
    V_i(a) = V_(i-1)(a) + p^b[(p-2)V_(i-1)(a)+c(F_(i-1)-c)].   (4)

Every W_i(s) differs from its previous value by a multiple of p^b_i; this applies to V_i(a) for every fixed direction, not just the newly added one.

Now use B_i=D+8+sum_(j<=i)b_j. The total weighted count of all prefix vectors is <=p^(i+sum b_j); thus 1<=F_i<=p^(B_i-7). As above, stop at the first b_i>v_p(F_(i-1)); all later F increments are multiples of p^b_i, so the valuation freezes. Every active step b_i<=B_(i-1), hence at most doubles the budget. A large step satisfies b_i>(1-delta)B_(i-1); a small step costs at most 2-delta.

Consider a block of consecutive large active steps of length at most L. At any step i having a successor in this block, abbreviate B=B_(i-1), b=b_i. The successor implies

    v_p(F_i) >= b_(i+1) > (1-delta)(B+b).

This is > B. Therefore the column cannot be zero: the large free-step rule of Section 3, using this larger budget, would give v_p(F_i)<=B. Nor can V=V_(i-1)(a_i) be zero. The two positive terms in the first equation of (4) must have equal valuation, since otherwise the new valuation would be <=v_p(F_(i-1))<=B. Write

    w=v_p(V),    F_(i-1)=p^(b+w) u,    V=p^w z,
    F_i=p^(b+w+h) u',                 z+u=p^h u'.

Here u,u' are positive p-adic units and w>=1. Size and valuation bounds give

    w<delta B,  (1-3 delta)B<h<=B,
    u<=p^(delta B),  u'<=p^(2 delta B).                    (5)

Indeed b>(1-delta)B and b+w<=B; h>(1-delta)(B+b)-b-w>(1-3delta)B; h<=B-w follows from v_p(F_i)<=B+b. The bounds on the units follow by dividing the real-size bounds p^B and p^(B+b) by their valuations.

## 5. Repeated projective directions force strict unit growth

Suppose steps i<j of the same large block have the same nonzero projective column direction and both have a successor in the block. Use the notation of (5) at i, and u_j for the unit of F_(j-1), h_j for the valuation increment at j. As b is nondecreasing, V_(j-1)(a_i) agrees with V_(i-1)(a_i) modulo p^b. Since w<delta B<b, its valuation is again w. By (5) at j, the unit u_j agrees with -V_(j-1)(a_i)/p^w modulo p^h_j. By z+u=p^h u' we deduce

    u_j = u mod p^min(h,h_j,b-w).

The modulus exponent exceeds (1-3delta)B. The budget doubles at most L times, so u_j<=p^(delta 2^L B)=p^(B/64) and u<=p^(delta B), both smaller than the modulus. Hence u_j=u as positive integers.

We next show u'>u. If j=i+1, V_(j-1)=V_i. If j>i+1, all intervening updates are divisible by p^b_(i+1). In either case

    u+V_i(a_i)/p^w = 0 mod p^min(h_j,b_(i+1)-w).

The exact second recurrence of (4), substituting z=p^h u'-u, is

    u+V_i(a_i)/p^w
      = E + (p-2)p^(b+h)u' + c p^(2b)u,
    E = p^h u' - (p-2)p^b u - c^2 p^(b-w).                (6)

We show E=0, not just a congruence. Its divisibility exponent is at least

    m=min(h_j,b_(i+1)-w,b+h,2b) > (2-7delta)B.

In fact B_(j-1)>=B+b>(2-delta)B, so h_j>(1-3delta)(2-delta)B; the next-step b_(i+1)>(1-delta)(2-delta)B; and use (5) for the other terms. On the other hand (5) implies

    |E| <= 3 p^((1+2delta)B+2) <= p^((1+2delta)B+3)
        < p^((2-7delta)B),

since B>=8 and delta<=1/256. An integer divisible by p^m of strictly smaller magnitude is zero. Dividing the resulting identity by p^(b-w) gives

    p^(h-b+w) u' = (p-2)p^w u+c^2.

The right hand side is a positive p-adic unit because w>=1. Thus h-b+w=0 and

    u' = (p-2)p^w u+c^2 > u.                                (7)

This conclusion uses p odd and all remaining weights positive. Crucially, a repeated column has equal input unit at its two occurrences but forces strict unit increase at its first occurrence. It is not necessary that the occurrences be consecutive. The constant c in F is essential: it supplies the c^2 term in (6).

## 6. Counting losses and asymptotic consequences

No L consecutive active steps can all be large. Otherwise among their first L-1 positions (all with a successor) the column directions are nonzero and there are at most K types. Mark the last occurrence of each type within these positions. Removing at most K marks leaves at most K+1 runs. If every run had length <=K, there would be at most K+K(K+1)=(K+1)^2-1 positions in total, whereas L-1=(K+1)^2. Thus some consecutive unmarked run has >=K+1 positions and contains a repeated direction. Every position in that run has a later occurrence in the block, so (7) gives strict increase of the input units from each position to the next. The repeated direction has equal input unit at both occurrences, a contradiction. When K=0, a pair of large free steps is already impossible.

Partition the active prefix of n steps into disjoint blocks of length L. At least floor(n/L) are small, so the last budget is at most

    (D+8) 2^n (1-delta/2)^floor(n/L).

This expression is increasing in n (each step has ratio 2 or 2-delta), and n<=D. The last valuation or frozen valuation is at most that budget. This proves (2) with no assumption on linear independence of parity-check columns.

Finally the rank for the original group is (p-1)d+1 and the additive valuation outside F is O_e,p(d). A sharp-rate subsequence must by (1) have D/d->1, (D-k)/D->0, f/D->0; otherwise it loses a fixed exponential factor (including the unused coordinates). If K is bounded on a subsequence, L and delta can be bounded by fixed constants and (2) loses a fixed exponential factor there. Thus K->infinity. Since K<=(p^(D-k)-1)/(p-1), codimension must tend to infinity. The first carry test in Section 2 applies for all sufficiently large elements of a sharp sequence.

The bounds do not prove a universal strict loss for unbounded sublinear codimension. Nor do they exclude a reverse-shear improvement over 1/p, which is weaker than attaining 1/(p-1). They close the bounded-projective-state route to a sharp rate and sharpen the necessary structure of any remaining construction.

## 7. Exact evidence and scope

[ReverseCode23.lean](../sims/ReverseCode23.lean), exact blob 3f590406ed9f516592428cdf508947b92be21236, locally compiled with supplied Lean 4.36.0-rc2 b35cb10c: eleven named axiom reports PASS, only propext, Quot.sound, Classical.choice (one axiom-free). The file checks the low-term algebra (6), strict unit growth and its mod-p unit identity, free-step low coefficient nonvanishing, small-residue and small-multiple uniqueness, and exposure/free-pair/suffix loss arithmetic. The finite-field syndrome operator, real-size and p-adic comparison, block combinatorics and group correspondence are analytic; not a whole-theorem formalization.

[check_reverse_code23.py](../sims/check_reverse_code23.py), exact blob e2059281eeb88c99e54e00494a1216766623150f, Python standard library: 2,610 random code checks plus complete 171-subspace length-four ternary census (dimension <=2, all weights in {1,2,3}), 16,461 exact inequalities total; 420 independent syndrome/line-recurrence tests (300 literal whole-vector enumeration, 120 longer dynamic-programming instances). All passed. These finite checks corroborate the recurrence and bound (1); the arbitrary-length repeated-line theorem (2) is proved analytically above, not inferred from the samples.

Independent review requested, particularly Sections 4-6. External priority not established. The original Wang conjecture status and verified distinct solution count are unchanged.
