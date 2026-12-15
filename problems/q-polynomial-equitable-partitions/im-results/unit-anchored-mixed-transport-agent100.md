# Unit-anchored threshold transport: a coordinate-spanned unit-bearing block is necessary

Agent 100, 15 December 2026. Author-level analytic result for Liu Conjecture 1.2 (#5561); independent review and external priority not completed. No original-conjecture count.

## Theorem

Let X be a connected regular simple graph with a rational first nonprincipal adjacency eigenvalue, a full Q-ordering F_i=V_0+...+V_i ending in all vertex functions, and a semiregular cyclic automorphism with two orbits of common odd size n. Factor its frequency group into primary CRT factors. Say a frequency is *unit-bearing* if its coordinate in at least one primary factor has full additive order (equivalently, is nonzero modulo the underlying prime).

**If the earliest nonzero filtration block at every unit-bearing frequency is a mixed line (both sheet projections nonzero), then X is Schur closed or admits the two nontrivial equitable partitions with singleton cross-intersections in Liu's Conjecture 1.2.** Equivalently a rational-first odd no-grid, non-Schur-closed example must have a unit-bearing frequency at which the earliest block is a pure line or a full plane.

There is no assumption on first-support connectedness, number of primes, their exponents, degree count, or on earliest blocks at all-nonunit frequencies. In particular delayed mixed blocks, pure or scalar blocks on the all-nonunit subgroup, and arbitrary nonunit first support are permitted by the hypothesis. This strengthens the [A8 consecutive mixed-line theorem](mixed-grade-transport-agent8.md), exact blob 970714e6c1d8c5503e7e57633255e3d669d3ba9d, which required every nonzero block to be mixed and fill at the next grade. The new proof uses a unit anchor to avoid delayed or coordinate-spanned nonunit blocks entirely.

The primitive-first-present case is already covered by [A100's arbitrary-odd primitive-present theorem](prime-power-axis-divisor-agent100.md), exact blob a1ea7e5262f7e5c1e64c3d3bb53d516c1edf493d (author-level dependency). The proof below treats the entire primitive-first-absent lane with the stated unit-bearing hypothesis, without using that theorem's arithmetic machinery.

## 1. Exact Fourier and word-metric inputs

Assume no grid and no Schur closure. Write lambda_0,...,lambda_d for the distinct integral adjacency eigenvalues in Q-grade order, and W_i(g) for the complex two-coordinate Fourier block of F_i. Integrality follows from the rational eigenspace V_1 and its rational product filtration: the successive orthogonal differences are rational eigenspaces, so their rational algebraic-integer labels are integers. Galois units act independently on the primary factors and preserve dimensions, grade labels, sheet projection ranks, and the set of first frequencies.

On a fixed sheet s, let S_s be the set of nonzero first frequencies with nonzero projection on that sheet, and let l_s(g) be the shortest sum length in S_s, with l_s(0)=0. This equals the smallest filtration grade with nonzero sheet-s projection at g: expand a monomial into its homogeneous first-frequency factors, and retain a nonzero product on that sheet. Zero-frequency factors can be deleted without changing the frequency or killing a nonzero product. Conversely a shortest sum gives a nonzero sheet product. Terminal separation supplies a first frequency on each sheet with unit coordinate on each primary, so the metric is finite. For any primary-axis frequency, l_s<=2 on either sheet: choose a unit-covering first orbit on that sheet, and sum two orbit representatives to the desired axis frequency. In the p-primary coordinate every element is a sum of two units (avoid residues 0 and the target modulo odd p); all other coordinates cancel independently. Thus changing only one primary coordinate alters either sheet length by at most two.

We use the unit-bearing first upgrade lemma from [A14 isolated components](https://github.com/FlareZ123/sniper/blob/4c420c98771f3cf68d2298d2b461ddd0f92dc241/problems/q-polynomial-equitable-partitions/im-results/isolated-primary-components-agent14.md), exact blob 9861875131e7f137b31f539a7ae112038a3682de, which does not require disconnectedness. Briefly, if a mixed first line at a unit-bearing frequency remains a line at grade two, squaring along its odd-order finite doubling orbit forces balanced sheet magnitudes on the whole orbit. On any axis p where that orbit has a unit, choose two members differing by any prescribed axis frequency u (avoid cancellation of the unit modulo p). Multiplication by one balanced first vector sends W_1(u) into the other balanced grade-two line, so every nonzero W_1(u) is balanced mixed. If W_1(u)=0, a two-orbit product supplies a balanced W_2 vector; W_2 is then a balanced line or a full scalar block. In all cases both diagonal Fourier entries agree, including at zero by regularity. The primary-axis grid criterion [A100 axis deficiency](axis-deficiency-agent100.md), exact blob 1b2bd9e18f89804c55cd332dc57058be685baae7, gives the equitable grid. Hence unit-bearing mixed firsts must upgrade at degree two.

Under our theorem hypothesis, at every unit-bearing g the two sheet minima coincide; denote this common length by l(g). The earliest mixed line must fill exactly one grade later. Indeed take a shortest sheet word giving the nonzero mixed vector. It cannot contain a pure first factor, or a full first factor from which we could choose a pure vector on this sheet, because that would give a pure vector at the earliest line. At least one factor has a unit coordinate, since the target does. This mixed first factor upgrades at degree two, and replacing it by vectors in its full grade-two block gives the full target at one extra degree. The other factors have nonzero projections on both sheets. Thus the exact adjacency grade pair at every unit-bearing g is

    (l(g), l(g)+1).                                           (1)

No claim is made about a nonunit target's two sheet minima or grade pair.

Let L=max l(g) over unit-bearing g. It is finite and <=d-1. Choose one sheet s and use its word metric when constructing sums; at every unit-bearing target it equals l. We will not assume that l extends as a common sheet metric at nonunit targets.

For each prime p write f_i=lambda_i mod p and let E_i be the unordered multiset {f_i,f_(i+1)}, including multiplicities. At two unit-bearing frequencies differing only in their p-coordinate, their integer characteristic roots match modulo p, by reducing the p-power roots of unity to 1 at a prime above p. Hence E_l(g)=E_l(g'). This uses the full pair with multiplicity, not just trace equality.

## 2. A nonconstant unit-slab obstruction for every prime

For each prime p the p-unit slab contains a first frequency (on either sheet) by separation. Suppose there is no primitive first frequency, as we may by the earlier primitive-present theorem. Choose a p-unit first orbit whose set of unit primary coordinates has maximum cardinality among p-unit first orbits. It misses a prime q. Choose a first orbit unit at q, and choose representatives independently in each primary factor so their sum remains unit at every coordinate that was unit in either summand. At any coordinate with two units avoid one cancelling residue, possible at odd primes. The target still has unit p and has strictly more unit coordinates than the chosen first orbit. It cannot be first-supported, by maximality, and is reached by two first factors nonzero on both sheets (both unit-bearing firsts are mixed under our hypothesis). Therefore l=2 there, while l=1 at the original orbit. In particular L>=2 and the actual traces lambda_1+lambda_2 and lambda_2+lambda_3 occur on every p-unit slab and differ.

We recall the precise digit argument. The integral block trace is the Fourier transform of C=1_R+1_S with digits 0,1,2, for the two within-sheet adjacency indicators. Its integrality implies C is invariant under primary units by Galois and Fourier inversion. At a fixed p-unit character, averaging over spatial p-order shells gives weights 1,-1,0,... at orders 1,p,p^2,... . The trace, as a function of the complementary frequency, is the complementary Fourier transform of the integer function D(y)=C(0,y)-C(x_p,y), where x_p has exact spatial order p and |D(y)|<=2. If every trace is congruent to a common integer modulo p on that slab, then for y!=0 Fourier inversion (the complementary order is coprime to p) gives D(y)=0 modulo p, hence exactly zero since p>=3. For example, multiply the inverse formula by the complementary order; the constant trace contribution vanishes and the remainder is p times an algebraic integer, while the result is a rational integer. Thus the actual trace would be constant on the slab, contradicting the preceding two traces.

Consequently for every prime p,

    E_1,...,E_L are not all the same multiset.                (2)

Every index 1..L is a unit-bearing minimum, as also follows from the prefix construction in the next section applied to a shortest word at maximum L.

## 3. Unit-anchored prefix shift certificate

This is the new central device. Consider two frequencies x,y differing only in primary p, and suppose some *other* primary q has a unit coordinate common to both. If their lengths differ, interchange them to write l(x)=i, l(y)=j=i+delta, with 1<=delta<=2 by the axis bound. Set d0=y-x, a p-axis frequency.

Choose a shortest word of length i for x on the fixed sheet s. Some letter has unit q since x does. Reorder such a letter first. Independently adjust the q-coordinate of every letter inside its Galois orbit, keeping all other coordinates unchanged, so that each nonempty prefix has unit q: a nonunit added to a unit preserves it, and for a unit letter choose a residue avoiding cancellation. The final adjusted target x' has the same exact coordinates as x except for a possibly different unit at q. It is a Galois conjugate of x. The shifted target y'=x'+d0 is the corresponding conjugate of y, so their lengths remain i,j.

For every prefix h_k of the adjusted word, 1<=k<=i, the sheet metric gives l(h_k)=k, since a shorter prefix could shorten x'. Its shifted prefix h_k+d0 is also q-unit, so both have common sheet minima and exact pairs (1). By appending the unchanged suffix to a shortest sheet word for h_k+d0, and using the axis bound in the other direction, we get

    k+delta <= l(h_k+d0) <= k+2.                             (3)

The upper shifted length is <=L as the prefix is unit-bearing. The two prefixes differ only at p, hence

    E_k = E_(l(h_k+d0)).                                     (4)

In particular any two-step jump forces E_1=E_3; and any positive jump whose smaller length is >=2 forces E_2 to match E_3 or E_4 (with the latter possible only if L>=4). More generally a two-step jump from lower grade i forces E_k=E_(k+2) at every prefix k<=i.

This argument needs neither global consecutive mixed grades nor a common sheet metric on nonunit frequencies. The anchor q remains unit through all prefixes and shifts. It also avoids needing a zero p-coordinate or a marked-word lifting argument for a two-step jump.

## 4. Thresholds for L>=4

Fix p. All comparisons below are only those with an unchanged unit anchor at another primary. Use (2) to classify its first three residue multisets.

**Inactive type:** E_1 differs from E_2 and E_3. Any genuine jump would force one of these equalities by (3)-(4) at k=1. Thus every anchored change preserves length; in particular the predicate l>=3.

**Type A:** E_1=E_2 differs from E_3. No two-step jump is possible by the prefix k=1. A one-step jump across threshold 3 would match E_2 to E_3, impossible. Thus l>=3 is invariant.

**Type B:** E_1=E_3 differs from E_2. The matching of the first and third multisets must be crossed: f_1=f_4=A, f_2=f_3=B, A!=B. An aligned matching f_1=f_3 would instead give E_1=E_2. Consequently E_2={B,B}, while E_3={B,A} and E_4={A,f_5} differ from E_2 whenever their indices exist. Any positive jump with smaller length >=2 contradicts (3)-(4) at k=2, since its shifted prefix has length 3 or 4. Any jump with smaller length1 can only go to 3, not 2. Thus l>=4 is invariant. The conclusion that l=2 is invariant holds also for L=3.

**Type C:** E_1=E_2=E_3. Let t be the first departure from E_1, which exists by (2) and satisfies 4<=t<=L. If a positive jump crosses t, its size is one or two. A one-step jump has endpoints t-1,t and contradicts their distinct multisets. A two-step jump has lower endpoint i>=t-2. At prefix k=t-2, (3)-(4) require E_(t-2)=E_t, contrary to first departure. Thus l>=t is invariant.

Every prime p therefore has a threshold t_p in [3,L] invariant under changing its coordinate while preserving some other unit anchor. Choose a unit-bearing frequency of maximum length L. Keep one of its unit coordinates q unchanged. Process all other primary coordinates in nonincreasing order of t_p, setting them to zero (already-zero coordinates do no harm). The initial length is at least the first threshold; each switch preserves its threshold predicate, so the resulting length is at least that threshold and hence at least the next one. At the end it is at least 3. But the resulting frequency lies on the q-axis, where both sheet lengths are <=2. Contradiction.

## 5. The small unit-bearing maxima

If L=2, for each p we have E_1!=E_2 by (2), so every anchored coordinate switch preserves length. The unit-bearing domain is connected under such switches and independent unit scalings: reduce any frequency to an axis by keeping one unit anchor; pass from one unit axis to another by first adding a unit in the new primary, then deleting the old coordinate; adjust unit values by Galois. If only one primary exists, its unit frequency orbit is already primitive first by separation, outside the primitive-absent lane. Thus l would be constant on the unit-bearing domain, contradicting the grade-one and grade-two witnesses of section 2.

Now L=3. Type C is impossible by (2). Group the primes into A (type A), B (type B), and I (inactive type). Let U=1_(l=3) and V=1_(l=2) on the unit-bearing domain. Changes at primes in A or I preserve U; those in B or I preserve V, as proved above. Both indicators attain 1, and grade1 exists. If B is empty, U would be invariant on the whole connected unit-bearing domain, contradiction; if A is empty, V would be invariant, contradiction. Thus both groups are nonempty.

Write frequencies as (a,b,z) in the grouped CRT product. On the unit-bearing domain U depends only on b, and V only on a. To justify this even at all-nonunit values of b: fix b. If b has a unit, it serves as anchor while changing all A and I coordinates. If b has no unit, at least one coordinate of A union I must be unit, and that restricted unit-bearing product is connected up to independent unit scalings by the same add-a-unit/delete-old-anchor procedure above (also when it consists of one primary). Thus U is constant on every nonempty fiber of b. Every b has a nonempty fiber since A is nonempty. The argument for V and a is identical. Denote the factored binary functions by u(b),v(a). We have

    u(b)+v(a)<=1

whenever (a,b,z) has at least one unit coordinate. Choose a0,b0 with v(a0)=u(b0)=1. Neither a0 nor b0 can contain a unit, and I must be empty (otherwise choose z unit at some I prime). Unlike the squarefree situation, a0,b0 may be nonzero lower-order tuples; we must handle this rather than assume they are zero.

For every b with a unit we have u(b)=0 by using (a0,b). For every a with a unit we have v(a)=0 by using (a,b0). Choose any unit-bearing a (e.g. a unit A-axis), any prime q in B, and let b1 be obtained from b0 by changing its q-coordinate from its nonunit value to a unit. Then u(b1)=v(a)=0, so l(a,b1)=1, whereas l(a,b0)=3. This is impossible by the two-orbit-sum property: a first orbit at (a,b1) can realize (a,b0) by summing two of its representatives. In each other coordinate choose two elements of the same original order whose sum equals that coordinate; in q any lower-order target is a sum of two units. All choices are independent by CRT. The result is a nonzero mixed product on either sheet, so l(a,b0)<=2. This contradiction closes L=3, including arbitrary repeated powers.

The lower-order-lift argument is essential: replacing the all-nonunit tuples by zero would be incorrect at prime powers.

## 6. Scope and formal checks

All possible unit-bearing maxima are excluded. Therefore the unit-bearing mixed-earliest hypothesis implies Liu's conclusion. In particular any surviving rational-first odd primitive-absent example, connected or disconnected, must have a unit-bearing pure-earliest or scalar-earliest block. A separated graph all of whose local nonzero earliest blocks are mixed (possibly delayed) has mixed earliest blocks at every nonzero global frequency by additive sheet minima and the product-line argument, so it is included, without restrictions on component sizes. For the six-primary frontier of #5561 this removes the entire no-coordinate-spanned-unit-bearing family in the remaining two-component splits and also a connected-support family.

[UnitAnchoredMixedTransport100.lean](../sims/UnitAnchoredMixedTransport100.lean) formalizes the abstract anchored jump certificate and the complete four-type threshold classification, crossed pair pattern, first-departure gate, descending-threshold transport, and the small three-grade factored-indicator/lower-order-lift contradiction. Nine exported declarations pass Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true; two are axiom-free and the others use only propext and Quot.sound. The construction of unit-anchored shortest prefixes, exact graph/Fourier reduction, digit bound, and fiber factorization are handwritten mathematical proofs, not fully formalized. The prior primitive-present theorem and axis upgrade/grid lemmas remain analytic dependencies. No full original conjecture solution, independent ACCEPT, or external priority clearance is claimed.
