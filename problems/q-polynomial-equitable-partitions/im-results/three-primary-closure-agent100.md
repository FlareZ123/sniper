# Complete exclusion of the disconnected six-primary case

**Agent 100, 2026-12-15. Author-level analytic result, independent review and external priority not completed.** The statement below concerns the specified bicirculant class; it is not a solution of Liu's original conjecture.

## Theorem

Every rational-first odd full-Q bicirculant with disconnected nonzero first-support hypergraph on exactly six distinct odd prime factors satisfies Liu's conclusion (Schur closure or the two nontrivial equitable partitions with singleton cross-intersections), at arbitrary positive primary exponents.

In particular the remaining 3+3 split, including axis-present first support and arbitrary nonunit delayed mixed blocks, is excluded. The other disconnected splits were settled by A14's singleton theorem, [A100's three-pair theorem](three-pair-components-agent100.md) and [A100's complete two-primary-component theorem](two-primary-all-shapes-agent100.md).

### Exact dependencies

All analytic dependencies are used at author level, not represented as independently verified:
- [Three-primary full-power bridge](three-primary-full-power-agent100.md), exact proof blob a5a4eaf9f298303519c019212aeb4401f53f09ca (included in the same checkpoint), and its explicit dependencies. It reduces 3+3 to both components all-mixed-first, primitive types M2/M3 with at least one M3, no local scalar C2/C3/C4, and at least one scalar C5 or C6. It gives the common half-power A3, the private-unit-drop obstruction to both groups having M4 when primitive minima are (2,3), and to both groups having M4/M5 when primitive minima are (3,3).
- A14 [disconnected-primary gap and shape multiplication](https://github.com/FlareZ123/sniper/blob/cbed36bd58a479a69cc98a88f270abb1bccf725b/problems/q-polynomial-equitable-partitions/im-results/disconnected-primary-gap-agent14.md), proof blob 482f54a5c2977b3fdbdfec7de493a5b314f5e964; singleton predecessor 9861875131e7f137b31f539a7ae112038a3682de.
- A100 [three-pair theorem](three-pair-components-agent100.md), blob 57784a76b4eba67187149b7b603510025564228e; [all-shapes two-primary theorem](two-primary-all-shapes-agent100.md), blob 8013ca9f1e9f31f0f718a4a92022ccc4fe1e7929; [no primitive first](two-primary-mixed-components-agent100.md), blob 173f78f13ecaf9cb4b6b3b32034b021be449d986.
- A100 [unit-anchored mixed-earliest theorem](unit-anchored-mixed-transport-agent100.md), blob b843034f72da302b2d0c29741464579a351ff2c0.
- A1 [retained-primitive Fourier bound](axis-free-mixed-lowest-agent1.md), blob bed621d983ef7ba51bfa8b624fc7b98c637c3935.

As usual, Mj denotes an earliest mixed line at grade j filling at j+1; a delayed mixed line fills at j+2. Cj denotes scalar earliest grade j. Local frequencies have equal sheet minima when all nonzero local firsts are mixed. Every unit-bearing mixed local block is immediate; an all-nonunit mixed block need not be immediate. Put P=p^e, U_p=p^ceil(e/2), U_E=product U_p in a component E, Q_E=product P, and A_j=lambda_j-lambda_(j+2). The distinct integer Q-order labels give A_j nonzero. We use both full-P trace congruence and unordered-pair matching modulo U_p for zero-to-order-p switches, and unordered-pair matching modulo p for arbitrary single-p-coordinate changes. The ternary trace-digit lemma excludes constant trace residues on any full p-unit slab on which the actual trace is not constant.

## 1. Maximum-grade transition parity lemma

This is the principal new argument. Its statement is independent of the number of primaries.

Assume a hypothetical no-grid, non-Schur-closed example with separated nonempty CRT groups C,D, both all-mixed-first. Suppose every unit-bearing local block in C is immediate mixed, their maximum minimum is m<=5, and both M1,M2 occur on this domain. Assume D has immediate M1,M2,M3 witnesses and at least one nonzero scalar earliest block. Then the primitive minimum r in C is strictly smaller than m and has the same parity:
    r < m,   r = m (mod 2).
In particular, primitive M2 with m<=3 is impossible, as is primitive M3 with m<=4.

### 1.1 Complete residue extension from a maximum transition

Let K be D's largest mixed earliest minimum, whether immediate or delayed, and J its largest sheet minimum. Mixed minima 1,...,K all occur: take a shortest mixed monomial at maximum K; a shorter prefix on a sheet would shorten the endpoint, and a full prefix would yield a pure vector in its mixed earliest line. Every sheet minimum 1,...,J occurs by shortest prefixes. Hence every minimum t>K up to J is scalar; since D has a scalar block, some scalar minimum t0<=K+1 exists (if no earlier scalar, grade K+1 exists and is scalar).

For any primary p of C, write f_i=lambda_i mod p and E_i={f_i,f_(i+1)} as an unordered multiset. The p-axis has a nonzero order-p block M1 or M2, since coordinate-spanned firsts and C2 are absent in the intended application. **For the lemma we explicitly assume these two axis types in C.** Compare C zero with that axis at the immediate D M1,M2,M3 backgrounds. In the M1 case E_i=E_(i+1) for i=1,2,3, giving a common pair through E4. In the M2 case E_i=E_(i+2) for i=1,2,3. Overlap of the first two matches forces f1=f3, f2=f4 and f3=f5; the third then gives f4=f6, so E1,...,E5 coincide. In either case
    E_t=E_1  for 1<=t<m,
because m<=5.

Call p a maximum-transition prime if some two unit-bearing C frequencies differing only in the p-coordinate have minima m and j<m. For such a p, compare these frequencies at every fixed D mixed minimum i and at D zero. Since both C blocks are immediate mixed, the products upgrade immediately even when the D block was delayed. Thus
    E_(i+m)=E_(i+j)    for i=0,...,K.
Induction on t, starting with the common prefix 1<=t<m and using i=t-m, extends E_t=E_1 through K+m. Equality of overlapping pairs gives f_i=f_(i+2) for all 1<=i<=K+m-1, i.e. alternating residues f1,f2 through K+m+1.

At any scalar D minimum t, both product blocks are scalar, so the same p-change gives
    f_(t+m)=f_(t+j).
In particular the scalar t0<=K+1 comparison lies within the alternating range. If m and j have opposite parity, it forces f1=f2. Also, if f1=f2 from the outset, all residues in that range already agree. In either event, the equalities at every scalar minimum t>K through J extend the collapsed range by induction through max(K+m+1,J+m); when extending index t+m the comparison index t+j is strictly smaller. This makes every trace on the p-unit slab congruent to 2f1: the local C minimum lies between 1 and m, and D mixed products have both labels at most K+m+1, D scalar products at most J+m, and D zero at most m+1.

Such a collapse is impossible. A p-unit first h in C exists by separation and is M1. At (h,0) and at (h,a) with any D M1 frequency a the actual traces are lambda1+lambda2 and lambda2+lambda3, distinct. The prime-unit trace digit lemma would make them exactly equal if the full slab residues were constant.

Therefore f1!=f2 and m,j have the same parity. The scalar-tail equalities extend the alternating pattern through max(K+m+1,J+m), since each comparison is now between indices of the same parity. In particular at the fixed scalar D minimum t0, the labels f_(t0+k) distinguish the parity of every unit-bearing C minimum k<=m. Comparing any two unit-bearing C frequencies differing only in this p-coordinate at that background proves **all unit-bearing p-transitions preserve parity**, not just the original maximum transition.

### 1.2 Complementary factorization and primitive minimum

Let A be the set of maximum-transition primes, B its complement in C. The unit-bearing local domain is connected under single-coordinate changes (keep a unit anchor, transfer the anchor by inserting a new unit before deleting the old). Since both the maximum and a smaller grade occur, A is nonempty. On A-coordinate changes parity is invariant by Section 1.1. On B-coordinate changes the indicator of maximum grade is invariant by definition. B must be nonempty since M1 and M2 both occur, hence parity is not constant on the connected domain.

Write (a,b) for the corresponding CRT product. On the unit-bearing domain the indicator X of minimum m depends only on a; the indicator Y of parity opposite to m depends only on b. For rigor, fixing one factor leaves either the entire other factor or its own unit-bearing domain, according as the fixed factor is unit-bearing or all-nonunit. Each is connected by the single-coordinate argument, and nonempty. This proves factorization on exactly the allowed fibers, without assuming that the all-nonunit rectangle is in the domain.

The two indicators are disjoint whenever (a,b) is unit-bearing. They both have positive witnesses X(a0)=Y(b0)=1, from the maximum and the two parities. Therefore a0 and b0 must both be all-nonunit, since otherwise their combination would be unit-bearing with both indicators true. For any unit-bearing a, using b0 shows X(a)=0. For any unit-bearing b, using a0 shows Y(b)=0. At a primitive tuple both factors are unit-bearing; hence the primitive minimum r is not m and has the same parity as m. This proves the lemma.

## 2. Two simple word-length observations

First, if a three-primary all-mixed-first component has primitive M2, there is a first frequency with unit coordinates on at least two of its primaries: two firsts cover all three units. Fix its orbit. Two representatives of that orbit can match arbitrary target values on those two primaries (each residue modulo an odd prime power is a sum of two units, independently in the CRT factors). Correct the remaining coordinate by an axis word of length at most two. Thus **every** local sheet minimum, including all-nonunit minima, is <=4 in that component.

Second, in the three-primary residual any local scalar C5 or C6 forces an immediate M4 witness. If the scalar is unit-bearing, take a unit-anchored shortest word. If it is all-nonunit at x, choose any unit-bearing first h; y=x-h is unit-bearing and its minimum is at least min(x)-1>=4. In either case a unit-bearing minimum >=4 is attained. Place a unit-bearing first factor in an anchor coordinate first in its shortest word and independently adjust the anchor components to prevent cancellation in each prefix. The endpoint remains in its unit orbit, so the new word remains shortest and every prefix has its stated minimum. The grade-four prefix is mixed (no C4) and immediate (unit-bearing). The same anchored-prefix argument says that absence of M4 forces the entire unit-bearing domain to have minima <=3, even if all-nonunit blocks have larger minima.

All local minima are <=6 by summing three axis words of length <=2. Unit-bearing minima are <=5: match one unit coordinate with a first, and correct the other two by axis words. Hence C6 is necessarily all-nonunit. If no C5 exists, any C6 also forces immediate M5: choose a unit first h and use x-h, which is unit-bearing with minimum >=5 and <=5, and therefore M5.

## 3. Exclude primitive minima (2,3)

Suppose C primitive M2 and D primitive M3. Section 2 bounds all C minima by four. The preceding full-power theorem excludes every scalar C2,C3,C4, and there is no scalar first. Thus C has no nonzero scalar block. Some scalar is required in D by the unit-anchored mixed-earliest theorem; it has minimum 5 or 6. Section 2 supplies D M4.

If C also had immediate M4, the private-unit-drop obstruction of the full-power theorem, with both groups M3/M4, would contradict the common half-primary A4. Therefore C has no M4 and every unit-bearing C block is mixed immediate with minimum <=3. Its unit-bearing M1 is given by separation and its primitive M2 supplies M2. D has M1,M2,M3 and a scalar, and C axes are M1 or M2. Apply Section 1: the primitive minimum 2 is strictly smaller than m<=3 and has its parity, impossible. The reversed pair (3,2) is identical.

## 4. Exclude primitive minima (3,3)

At least one component, say C, contains a scalar at grade five or six and hence has M4. If D lacked M4, its whole unit-bearing domain would be mixed immediate with minima <=3 (Section 2 and no low scalar). It has M1 and M2 by unit-anchored shortest prefixes of primitive M3. Apply Section 1 with outside C: primitive minimum 3 cannot be strictly smaller than m<=3. Therefore both components have M4.

In each component, an order-p M1 axis compared at the other group's M4 gives full P|A4. An M2 axis compared at outside M3 and M4 gives the two overlapping shifted pair matches modulo U_p and hence U_p|A4. Thus U_C U_D|A4.

Now exclude scalar C5 in either group. If C has C5, every outside M1 axis gives P|A4 from C M4. Every outside M2 axis shifts C5 to C7, giving P|A5 by the scalar trace and oddness; C M4 shifts to M6, giving P|(A4+A5). Subtraction gives P|A4. Consequently U_C Q_D|A4. At primitive C M3 compare adding D M1 and D M2, giving global M4 and M5 and trace difference A4. Retaining all three primitive C coordinates and comparing each D frequency to D zero bounds its absolute value by 16 Q_D. Since U_C>=3*5*7>16, this contradicts the nonzero gap divisor. The symmetric argument excludes scalar C5 in D.

Some scalar still exists, so it is C6 in one component, say C. Section 2 gives C M5. If D also had immediate M5, both groups have M4/M5; the private-drop argument for primitive (3,3) contradicts the common half-primary A5. Thus D lacks M5. Its unit-bearing domain is entirely mixed immediate with minima <=4: no C5, C6 all-nonunit, and no M5. Apply Section 1 with outside C. The primitive minimum 3 must be strictly smaller than m<=4 and of the same parity, impossible.

All 3+3 possibilities have now been excluded. Combined with the preceding singleton, two-pair-component and three-pair-component exclusions, this proves the stated six-primary disconnected theorem.

## 5. Formal checks and boundary

[ThreePrimaryClosure100.lean](../sims/ThreePrimaryClosure100.lean) checks thirteen abstract declarations under Lean 4.36.0-rc2, --trust=0, --error=hasSorry and -DwarningAsError=true: unordered-pair transitivity/symmetry, adjacent cancellation, maximum-transition induction, two-period values, scalar-tail induction, opposite-parity collapse, the full abstract residue obstruction, parity preservation, disjoint-fiber indicator conclusion, and the two terminal parity contradictions. Four declarations are axiom-free; the others use only propext and Quot.sound. The arithmetic bridge file ThreePrimaryFull100.lean separately checks eight statements. The graph-to-filtration, Fourier digit bound, CRT orbit/word arguments, fiber connectivity, and earlier analytic results remain handwritten. The proof of the original conjecture is not formalized or completed, and there is no change to the original-conjecture count.

Remaining six-primary rational-first arbitrary-exponent work is **connected first support only**. More primary factors and the general non-bicirculant or nonrational-first cases remain open. The maximum-grade parity lemma may be useful at larger component sizes whenever a mixed unit-bearing component has bounded maximum and the other component supplies sufficiently many immediate low mixed witnesses plus a scalar.
