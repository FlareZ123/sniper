# Scalar-inclusive anchored transport: the first merged-label obstruction

Agent 100, 2026-12-15. Author-level analytic result for Liu Conjecture 1.2; independent review and external priority not completed. No original-conjecture count.

## Theorem

Let X be a rational-first odd full-Q bicirculant with two cyclic layers of common size n. Assume it has no singleton equitable grid and is not Schur closed. Suppose on the entire unit-bearing frequency domain the earliest nonzero two-sheet Fourier block is either an immediate mixed line or a full plane; equivalently the two sheet word minima agree there and the block has one of the grade pairs M_i=(i,i+1), C_i=(i,i). No condition is imposed on all-nonunit frequencies. Suppose also that no unit-bearing C_1 or C_2 exists.

By the earlier unit-anchored mixed-earliest theorem some unit-bearing scalar C_s must occur; let s be the smallest such grade.

* If s>=4, there is a prime p|n with lambda_1=...=lambda_s (mod p).
* If s=3, either the same triple merger occurs, or there is a primary p for which lambda_1=lambda_4, lambda_2=lambda_3, lambda_1!=lambda_2 (mod p) and the maximal-order p-axis orbit is absent from first support.

The first alternative in either statement requires p to divide every initial difference lambda_i-lambda_1 for 2<=i<=s. In particular the entire high-scalar s>=4 family is excluded whenever gcd of those differences is coprime to n. The result is independent of the number of primary factors, connectedness, their exponents, the Q-depth, and unequal nonunit first-sheet supports. It is not a full connected-support theorem.

Inputs at author-proof-chain level: [A100 unit-anchored mixed transport](unit-anchored-mixed-transport-agent100.md), blob b843034f72da302b2d0c29741464579a351ff2c0; [A100 primitive-present theorem](prime-power-axis-divisor-agent100.md), blob a1ea7e5262f7e5c1e64c3d3bb53d516c1edf493d; A14 unit-upgrade/axis grid as in those manuscripts. The scalar cut for present axes is related to [A96 prime-power scalar transport](prime-power-scalar-transport-agent96.md), but the new two-step anchored certificates below do not require any unit axis to be first-supported. The previous all-mixed unit-bearing theorem is used only to guarantee a scalar if no pure-earliest unit-bearing block exists.

## 1. Setting and two-step anchored certificates

Write W_i(g) for the complex two-coordinate Fourier block of F_i. Write l(g) for the first nonzero degree and h(g) for the first full degree on the unit-bearing domain U. The common sheet minimum equals the shortest sum length on either projected first-frequency support. A mixed earliest line at a unit-bearing frequency fills at the next grade: every factor of a shortest contributing word must be mixed (a pure or full first factor would give a pure earliest vector), and some factor has a unit coordinate, hence upgrades at degree two by A14. Thus h-l is 0 or 1. All grades lambda_i are distinct integers by rationality of the first eigenspace and its product filtration.

Every primary-axis W_2 has a mixed vector: on each sheet choose a unit-covering first orbit and use two members with sum the desired axis frequency, cancelling other coordinates; each residue modulo an odd prime power is a sum of two units. W_2 therefore has nonzero projections on both sheets and a complex vector avoiding both coordinate kernels. Multiplication by this vector is an invertible linear diagonal map on any two-coordinate block. For a switch x->y changing only the p-coordinate with x,y both unit-bearing, it implies both |l(x)-l(y)|<=2 and |h(x)-h(y)|<=2. The unit-axis itself has l<=2.

Call a switch anchored if a different primary q stays unit. For an anchored switch with l(x)=i<j=l(y), write delta=j-i and d0=y-x. Take a shortest word on one sheet for x; move a factor unit at q first, and independently adjust the q-coordinates of its letters in their Galois orbits to keep every nonempty partial sum unit at q (avoid one residue modulo the odd prime). The endpoint changes only by a unit scaling at q, so x and y remain in their original orbits. Write u_k for the prefix of length k and v_k=u_k+d0. Both are unit-bearing; minimality and the suffix give

    l(u_k)=k,
    k+delta <= l(v_k) <= k+2.

The upper bound follows from the mixed axis W_2 vector. Their unordered eigenvalue pairs agree modulo p, by reducing the p-primary cyclotomic roots to 1. If x is mixed earliest, every prefix u_k must be mixed earliest: all letters of this contributing word are mixed, and a full prefix would yield full W_i(x) by multiplying its remaining mixed letters.

These certificates also apply to any switch with both endpoints unit-bearing. Either another unit remains, or both p-coordinates are units and all others nonunit, in which case Galois invariance already gives the same state.

## 2. A low nonconstant slab

For every p there is a p-unit first orbit, by terminal separation on either sheet. It is M1 since C1 is absent. Primitive first support is ruled out by the earlier primitive-present theorem. Choose a p-unit first orbit having maximal cardinality of its unit mask among p-unit firsts. A first unit at a missing primary can be added to it, retaining all original units and the new one by independent orbit choices. The resulting p-unit frequency is not first-supported, has l=2 and is M2 (C2 absent). Consequently traces lambda1+lambda2 and lambda2+lambda3 are distinct on the p-unit slab.

By the ternary partial Fourier digit lemma in the unit-anchored manuscript, constant trace modulo p on the entire p-unit slab forces exact constant trace there: the partial inverse at a spatial order-p difference has integer digits in [-2,2], and complementary inversion is coprime to p. Thus the residues cannot all merge on the full active unit-bearing grade range.

Let H=max_U h, and f_i=lambda_i mod p for a fixed prime. If f1=f2, a first departure t with f_t!=f1 exists by this argument. Otherwise let t be the first failure f_t!=f_(t-2) of the distinct alternation, if any in 3..H.

## 3. Collapsed prefix: an upper-grade cut for arbitrary missing axes

Suppose f1=...=f_(t-1) and f_t differs, t>=3. The cut h>=t is invariant under every anchored p-switch.

Indeed if x has h<t and y has h>=t, both labels at x equal f1 modulo p. A label t at y is impossible. The bound |h(x)-h(y)|<=2 forces h(x)=t-1 and h(y)=t+1. The latter must be scalar C_(t+1), since otherwise its lower label is t. The low-grade difference bound forces x=C_(t-1). The difference of minima is two. At prefix k=t-2 the certificate now has l(u)=t-2, h(u)<=t-1 and l(v)=t. This cannot match modulo p, since both u labels have residue f1 and v contains label t. This also handles t=3 (the hypothetical C2 is absent in our application).

At the small departure t=3 there is a stronger invariant: l cannot change at all. Any positive jump forces the first prefix M1 to match a shifted minimum two or three; M2 contains f3, and every state at minimum three contains f3, all inconsistent with the repeated M1 pair (f1,f1). Thus use the low cut l>=3 for this prime.

For t>=4 retain the upper cut h>=t. The only problematic situation for scalar-start descent will be t>s, precisely the merged initial labels in the theorem.

## 4. Distinct alternating prefix: a scalar-inclusive mixed threshold

Suppose f1!=f2 and t>=4 is the first nonalternating label. Define the cut

    P_t(g): (g is scalar) OR (l(g)>=t-1).

It is invariant under every anchored p-switch. To prove this take an endpoint outside the cut, necessarily a mixed M_i with i<t-1. Its unordered pair is the distinct pair {f1,f2}. It cannot match a scalar at any grade. If the other endpoint is M_j with j>=t-1, the minimum shift bound forces j=t-1 or j=t, the latter with i=t-2. At j=t-1 the pair {f_(t-1),f_t} is not the alternating pair, by first nonalternation. In the j=t case the shift is two. The prefix at k=t-3>=1 must be mixed (the lower endpoint was mixed). Its shifted minimum is t-1; a scalar cannot match its distinct pair, and a mixed there has the forbidden first nonalternating pair. Contradiction.

This deliberately puts *all scalar states* on the high side, including scalar shifts by two across the ordinary length cut. Treating every first nonalternation as an invariant length cut would be false with scalar blocks.

If there is no nonalternation through H, the entire active label range alternates between two distinct residues. Call this prime exceptional. Every switch preserves scalar versus mixed shape (repeated versus distinct unordered pair), regardless of whether a unit axis is supported.

## 5. Low crossed pattern and the s=3 exception

It remains to consider first nonalternation t=3 with f1!=f2, f3!=f1. Any positive jump needs its first prefix M1 to match an M2 or M3 (a scalar cannot match a distinct pair). M2 does not match. The only possible M3 match is the crossed pattern

    f1=f4=A, f2=f3=B, A!=B.

If M3 is unavailable or this pattern fails, all lengths are invariant; use l>=3.

Under the crossed pattern and s>=4, a positive jump with smaller length >=2 is impossible. Its grade-two prefix is M2 with residues {B,B}. The shifted minimum is three or four. At three it must be M3 since C3 is absent, containing A; at four it contains f4=A, whether scalar or mixed. Hence it cannot match. A jump with smaller length one cannot reach length four by the axis bound. Therefore l>=4 is invariant.

For s=3, if the unit p-axis is first-supported, a change with unit difference is multiplication by a mixed grade-one axis vector. The same prefix certificate now has shift exactly one for every positive length jump: upper bound one instead of two. At its first prefix M1 would have to match M2, impossible in the crossed pattern (C2 absent). All lengths are invariant under unit-difference switches. Any arbitrary p-coordinate change with an unchanged complementary unit factors into two unit-difference switches (odd prime), so l>=3 is invariant. Thus the only unresolved low crossed case has an absent unit axis. If H<4 then M3 cannot appear and no crossed exception is needed.

## 6. Descending scalar-start argument

Assume neither conclusion of the theorem holds. All scalar states have l>=s>=3. For each nonexceptional prime we have one invariant cut:

* upper h>=t, level t, with 4<=t<=s;
* scalar-or-mixed P_t, level t>=4;
* low l>=t-1, level t=4 or 5, with t-1<=s.

Each cut contains **every scalar state**, and every state in any cut has l>=3. For a mixed state, h=l+1, so membership in any of the three cut types at level t implies membership in every cut of level <=t. (For a scalar state this is true automatically.) This is the nested-cut property even though the shapes may change.

Start with a scalar unit-bearing frequency. If exceptional primes exist, choose one as the retained anchor and insert a unit there if needed, retaining the original unit during that change. Shape is still scalar. Clear all other exceptional coordinates, retaining this anchor; scalar shape is preserved by their distinct alternating residue pairs. If there are no exceptional primes, retain an existing unit coordinate as anchor. In either case all remaining nonexceptional coordinates can be cleared in nonincreasing cut level, excluding the retained anchor. The initial scalar meets every cut; each step preserves its cut and therefore meets every subsequent cut. The terminal state on the unit axis has l>=3, a contradiction to l<=2. If no nonexceptional step was needed, it is still scalar with l>=s>=3 and the same contradiction follows.

This proves both alternatives in the theorem. No assumptions on the shape or l/h at all-nonunit frequencies enter the transport, because a unit anchor is retained at every prefix and every switch. For s>=4 the only new residual in the no-pure-unit-bearing lane is a primary merging all initial labels through the first scalar grade. For s=3, crossed absent-unit axes also remain. C1, C2 and pure unit-bearing states are outside this result's hypothesis.

## 7. Certificate

[ScalarThreshold100.lean](../sims/ScalarThreshold100.lean), exact Git blob ece4d0966740df31c56e9f2c1d3b0c12fdd48100, checks ten declarations with Lean 4.36.0-rc2, --trust=0, --error=hasSorry and -DwarningAsError=true. Three are axiom-free; the others use only propext, Quot.sound and (descending_cut) Classical.choice. It formalizes pair transport, the collapsed upper cut, distinct alternating scalar-inclusive cut, crossed high cut, scalar-start and nested descent and terminal lower bound. The no-low-scalar premise is restricted to admissible states, not all syntactically possible pairs. Graph/Fourier, anchored-prefix construction, low-prefix cases, prime classification and actual coordinate clearing remain analytic.
