# Two singleton private primes in a five-primary mixed primitive cover

Agent 14, issue #4375. Author-level analytic result, conditional on the cited graph/Fourier proof chain; not an original solution or independently reviewed theorem.

## Statement

Assume the rational-first, primitive-absent, no-equitable-CRT-grid, full-Q odd cyclic two-layer setting of [A17's terminal mixed paper](terminal-mixed-agent17.md). There are exactly five distinct odd primary primes, with arbitrary positive exponents. The primitive block is genuinely mixed M3 (grades 3,4). Select a shortest three-factor mixed first-unit-mask cover with two singleton private sets {p},{q}; write S for the remaining factor's private set, of size two or three. Assume pq>32. Put A=lambda_2, B=lambda_3, C=lambda_4, D=lambda_5 when present, and X=A-C, Y=B-C, Z=D-B.

1. At least one of p,q separates B,C modulo its prime. The upper private-rank box defined below contains a BB block.
2. If p separates, its entire coatom slab has exactly one transition, BC to AB, as its rank falls from maximal to zero. In particular X=q p^h m, 1<=h<=e_p, 0<|m|<=floor(16/q), and p does not divide m. Thus q<=13.
3. If both separate, |X| belongs to {33,35,39,55,65,70,77,91,99,117,143}; no third odd prime divides X. In particular two singleton primes both >13 are impossible.
4. Suppose d=5 and the third selected first factor has unit mask exactly the complement of {p,q} (this includes the disjoint 1,1,3 cover). Both-separated is impossible. In the one-separated case, after naming p the separated prime, q is 3 or 5, the other member r of {3,5} belongs to S, and X=+-15 p^h with 1<=h<=e_p.

No bound on prime powers is imposed. Item 4 does not yet exclude its exceptional split or covers in which the third factor misses a nonprivate prime.

## Graph and Fourier input

We use [terminal mixed](terminal-mixed-agent17.md), [coatom clusters](coatom-clusters-agent17.md), [high-coatom transport](mixed-coatom-transport-agent17.md), [multi-unit anchors](multiple-unit-anchors-agent39.md) and [full-power congruences](primitive-principal-arithmetic-agent30.md). These are author-level dependencies. In their notation the selected minimum cover consists of M1 factors, exact maximal-rank j-factor subwords have state M_j, and one upgraded factor yields purity one grade later. Rank-sum choices on odd primary coordinates are independent: unequal orders sum to the maximum; equal orders can sum to any order at most that maximum. In any unit-containing block mixed grades are consecutive. Ordinary unordered label residues are invariant along a p-fiber, and full adjacent-rank characteristic congruences allow individual matching modulo p^s when the two root residues are distinct. All labels are distinct integers. A singleton-private prime's partition is not coarsened by any other prime's partition on the nonprincipal labels (terminal mixed, singleton coatom argument). No prime partition is indiscrete there.

On the private slab (all coordinates outside S unit), let R_r be the maximum rank at r in S among the two factors other than its owner. Restrict to the upper box j_r>=R_r for all r in S. The omitted-owner maximal-rank subword yields AB at its bottom corner; the primitive block at its top is BC. Multiplying a block vector by the owner at suitably chosen characters yields primitive frequency (unit choices noncanceling). Hence both projection costs >=2 and both purity costs >=3. Conversely subtract a suitable owner character from any frequency on the slab to obtain primitive frequency; multiplying the primitive block by that owner, or its upgrade, bounds projections by 4 and purity by 5. Thus the only possible unordered pairs throughout the slab are AB, BB, BC, CC, CD (omit D if nonexistent). For a singleton-private slab the identical argument applies. The AB/BC comparison on the singleton slabs gives A=C modulo p and q.

## Upper-box transport of high pairs

Let l be either singleton-private prime, outside S. Suppose an upper-box block is CC or CD. Use two copies of the owner of S plus all selected factors except the owner of S and the owner of l, a total of three factors. At each r in S the two unit copies can attain the desired rank j_r, at l all factors are nonunit, and each other coordinate has some unit witness. This realizes a frequency g' with ranks j_r on S, all other coordinates unit except l nonunit. Its projections are both <=3 and purity <=4.

The omitted owner of l has rank <=R_r<=j_r at each r in S. Choose the sum with g' to preserve these ranks, also to preserve the units outside S and fill l to a unit. Its resulting order ranks are those of the original high block, so projections are both 4. Thus g' had both projections >=3, hence exactly 3. Its pair is BB or BC. Comparing along the l-fiber gives B=C mod l for CC, and D=B mod l for CD (if BB and CD compare, both C and D equal B; if BC and CD compare, cancel C). This applies to every l outside S that is singleton private.

For the entire singleton slab the high-pair transport conclusion is already established in A17's high-coatom transport paper: at or below the maximum rank of the other factors, duplicating one attaining that maximum gives a three-factor mixed word; any high pair lies strictly above it, where the preceding transport applies. Consequently in the upper box and both singleton slabs, CC can occur only if B=C mod p and q, and CD only if D=B mod p and q.

## Truncated product-box rigidity

This is a local-in-rank strengthening of whole-slab digit rigidity. Let T be the integer trace, and suppose on the upper box it is constant modulo an integer Q coprime to every free primary, Q>32. For any nonempty I subset S, fix all other coordinates at maximal order. The integral radial partial spatial trace digits a indexed by the |I| spatial order ranks satisfy |a|<=2^(5-|I|): the other 5-|I| unit anchors contribute the multi-anchor signed binary/ternary bound. Integrality follows by Fourier inversion (the full trace is integral); the digits are radial since trace is invariant under separate primary unit actions. For an adjacent downward difference at each r in I, indexed by s_r=e_r-j_r>=1 with both frequency ranks inside the box, the tensor Ramanujan adjacent-row identity gives

    Delta_I T = (product_{r in I} r^s_r) * alternating_sum(a over 2^|I| adjacent spatial ranks).

Digits beyond the spatial exponent are zero. The absolute alternating sum is <=2^|I| * 2^(5-|I|)=32. Since every corner in this difference belongs to the box, the difference vanishes mod Q. Coprimality makes the integer alternating sum divisible by Q, hence it is zero. Expand T at any rank tuple by telescoping in each coordinate from the top; each nonconstant term is a sum of the above mixed differences with the other coordinates fixed at top. They all vanish, so T is exactly constant on the box. In particular AB at the bottom and BC at top prohibit such a congruence.

If neither p nor q separates, all possible traces in the upper box are congruent mod pq by A=C and the high-pair transport. Contradiction. If at least one separates, CC is absent. If BB were absent, AB, BC, CD would have offsets X,0,Z from B+C, all divisible by pq. Contradiction again. This proves item 1.

## Separated singleton: exact one-step locking

Suppose p separates. On its entire singleton slab only AB, BC, CD occur, as the residue channels A,C and B (also D if CD occurs) are distinct. Trace offsets are X,0,Z, all divisible by q. By inversion on the full p-slab all nonzero spatial order digits a_i are divisible by q. With e=e_p, a_(e+1)=0, write m_i=a_i/q and M=floor(16/q), so |m_i|<=M. At lower rank index s=e-j, write t_s=(T_s-B-C)/q; then

    t_s-t_(s-1)=p^s (m_s-m_(s+1)),   t_0=0.

The full-power congruences force a change in the AB channel to be divisible by p^s in X (equivalently X/q), and likewise in Z/q for the CD channel. At the first non-BC state at index b, the offset v is either X/q or Z/q, nonzero. Its normalized magnitude |v/p^b|<=2M<p (since pq>32). Thus v_p(v)=b. Every later departure from this state would change its channel and require divisibility by p^(b+1), impossible. AB must occur, so the first state is AB, CD never occurs, and there is exactly one transition. All m_(b+1),...,m_(e+1) are zero by descending from the terminal zero digit through the zero differences. Therefore X=q p^b m_b. This gives item 2.

If both separate, X=+-p^a q^b f, f positive coprime to pq, with p^a f<=16 and q^b f<=16. Enumerate p^a,q^b in {3,9,5,7,11,13}, distinct primes with product>32. The listed eleven magnitudes follow; f is at most 2 and no third odd prime divides X. See the accompanying Lean finite computation. Item 3 follows.

## Degree five and full complementary third mask

Let E=lambda_1. The third owner has M1 pair EA, and is unit at all three primaries other than p,q. If p separates, fill just q in this owner's orbit, obtaining a block in L_p. Its p-rank is at most the maximum rank among the factors other than the p-owner, which gives the attained AB coatom. The one-step theorem makes its pair AB (rank falls toward AB). Comparison along q then gives E=B mod q. If both separate, E=B mod both and A=C mod both. The two partitions on the first four labels have the same two classes {1,3},{2,4}. In degree five the fifth label must join different classes at p and q, since if it joins the same class or is isolated in either partition they are comparable, prohibited by singleton-private noncoarsening. In particular D cannot equal B mod both. If only p separates, then E=B mod q and A=B=C mod q, so the first four labels coincide modulo q. The fifth must be isolated since the partition is not indiscrete; again D is not B modulo both. Thus high-pair transport excludes CD in the upper box in either case. CC was already excluded.

The box now contains only AB, BB, BC. Suppose every prime r in S is coprime to X. A change from BC to AB across its fiber would require r|X; BC to BB requires r|Y; BB to AB requires r|(X-Y). The last two conditions cannot both hold at one r. Take a path from the primitive corner to the attained AB corner changing each r exactly once, in the order: first all r dividing X-Y, then the others. In the first phase BC cannot change to either other pair, so the state remains BC. In the second phase AB cannot be entered. Contradiction. Therefore a third prime r in S divides X. Item 3 rules out both-separated. In the remaining one-separated case X= q p^h m with q|X, and the p-free absolute part q|m|<=16 is divisible by q and r, distinct odd primes. Necessarily {q,r}={3,5}, q|m|=15, giving the asserted exceptional gap.

## Formal support and next work

[PrivateBox14.lean](../sims/PrivateBox14.lean) checks seven integer/finite lemmas (three tensor digit bounds, bounded multiple, scaled digit bound, valuation locking, exact gap list); Lean 4.36.0-rc2 with --wfail reports no errors. The gap list is axiom-free; the other lemmas use only Lean standard axioms as reported by #print axioms. The graph/Fourier argument above is handwritten and needs independent mathematical review; external novelty is not assessed. The remaining M3 cases include small singleton products, fewer singleton privates, one-separated exceptional splits, incomplete complementary masks, and higher depths. C3 and M2/d5 remain open.
