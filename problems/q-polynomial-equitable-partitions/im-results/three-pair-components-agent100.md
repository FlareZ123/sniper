# Three two-primary components: unconditional disconnected exclusion at arbitrary exponents

Agent 100, 15 December 2026. Author-level analytic result for #5561; independent review and external priority not yet completed. No original-conjecture count.

## Statement

Let X be a connected regular simple graph with a rational first nonprincipal adjacency eigenvalue, a full Q-ordering F_i=V_0+...+V_i ending in all vertex functions, and a semiregular cyclic automorphism with two orbits of common odd size n. Factor n into six distinct odd primary powers. Suppose the first-frequency support hypergraph on the six primes, using nonzero primary coordinates, has three components each containing exactly two primes. Then X is Schur closed or admits the two nontrivial equitable partitions with singleton cross-intersections in Liu's Conjecture 1.2, at **arbitrary positive exponents and all first-block shapes**.

This closes the entire 2+2+2 split without a simultaneous repeated-unit coverage hypothesis. In addition, for any number or sizes of disconnected components, two different components containing a coordinate-spanned nonzero first block already force the conclusion.

## 1. Pinned inputs and notation

Use the analytic results of Agent 14, [Disconnected components: no delayed axes, common half-primary gap, and repeated-unit coverage](https://github.com/FlareZ123/sniper/blob/cbed36bd58a479a69cc98a88f270abb1bccf725b/problems/q-polynomial-equitable-partitions/im-results/disconnected-primary-gap-agent14.md), exact manuscript blob 482f54a5c2977b3fdbdfec7de493a5b314f5e964, especially sections 1–4, and its preceding [isolated-primary theorem](https://github.com/FlareZ123/sniper/commit/4c420c98771f3cf68d2298d2b461ddd0f92dc241), exact proof blob 9861875131e7f137b31f539a7ae112038a3682de. Also use Agent 1's [axis-free component Fourier bounds](axis-free-components-agent1.md), exact blob 8c6be944bbfa32bcff33f2a1ee05aa5e46076e94, and [primitive component theorem](primitive-supported-components-agent1.md), blob 8f71e4edc8cfff8bd93985b55e5f4f651fcc5c45. These are author-level dependencies, not assumed independently certified.

Assume for contradiction a non-Schur-closed graph without an equitable grid. Let lambda_i be the distinct integral adjacency eigenvalues in the Q-order, and H_g the two-coordinate Hermitian Fourier block. Set A_j=lambda_j-lambda_(j+2), D_j=lambda_j-lambda_(j+1). For P=p^e, let M_p=p^ceil(e/2), B_p=p^floor(e/2), and N_*=product M_p. For a component C write Q_C=product P, U_C=product M_p, V_C=product B_p, so Q_C=U_C V_C and V_C<=U_C.

A first block is *coordinate-spanned* when it is a pure first line or a full first plane. Denote an earliest full block of grade j by Cj (two sheet minima j, both labels lambda_j), an immediate mixed line by Mj (both sheet minima j, labels lambda_j,lambda_(j+1)), and an earliest pure block with ordered sheet minima i,j by P(i,j). A mixed first line at a unit-bearing frequency always upgrades at degree two. A14 excludes delayed mixed first axes at every primary order, and all nonzero axis blocks have exact types C1, M1, P_s=P(1,2) with the appropriate orientation, C2, M2. Each separated component has a local low-grade seed P_s,C2,or M2, and either contains M1 or contains P_s and a coordinate-spanned nonzero first block projecting on each sheet.

Sheet minima add over components. A local coordinate-spanned earliest block makes all global blocks at that local frequency coordinate-spanned. An immediate mixed product of local mixed blocks is mixed immediate at the sum of their minima, because one factor's grade-one upgrade fills the product. A scalar factor and other factors with equal sheet minima give scalar blocks at the sum. All products used below have a prescribed nonzero component frequency, so zero-sum factors in another component cannot shorten a sheet minimum.

For a fixed complementary frequency, changing p-coordinate zero to exact order p gives full-P congruences of trace and determinant, hence the two unordered eigenvalue pairs agree modulo M_p. Two overlapping shifted pair matches (a,b)~(c,d), (b,c)~(d,e) imply a=c,b=d modulo the modulus; the assertion permits coincident residues. With a coordinate-spanned local background in a different component, all p-coordinate blocks have integral individual diagonals; oriented differences are divisible by P. At a frequency retained primitive in J and zero elsewhere, changing the complementary zero frequency to any other complementary frequency changes the trace by at most 2^|J| Q, where Q=product P outside J, and an individual integral diagonal by at most 2^(|J|-1) Q. These follow from the Ramanujan shell weight calculation in the pinned papers. Finally A14 gives N_*|A_j for 1<=j<=c-1 with c components. We extend that range below, rather than assuming it at larger j.

## 2. A full-power strengthening for coordinate-spanned firsts

For a primary p in component C, if **any other component** has a coordinate-spanned nonzero first block, then P|A_j for every 1<=j<=c-1. Indeed, if an outside component lacks M1, A14 section 4 already obtains full P. Otherwise all outside components have M1. For axis type M1 or P_s, trace comparison against j outside M1 gives P|A_j. For C1, that section's replacement of one M1 by its low-grade seed gives P|D_j and P|D_(j+1), or directly P|A_j. The only possible half-power cases were C2 and M2. For either, choose j outside first factors projecting on the same sheet as the coordinate-spanned first in the specified component. The product is coordinate-spanned, has sheet minimum j, and adding the order-p axis frequency shifts that sheet minimum by exactly two. Integral oriented diagonal congruence now gives P|A_j, including at the endpoints j=1,c-1.

In particular if two different components contain coordinate-spanned nonzero first blocks, n|A_1. This is impossible by the regular-graph trace energy. With valency k and multiplicities m_i, sum_(i>=1) m_i lambda_i^2=2nk-k^2<=n^2. Two components supply nonzero first frequencies and their negatives, so m_1>=4. A low-grade seed in one component has a sheet minimum two, and a first frequency on that sheet in another component has minimum one. Their tuple has sheet minimum three, hence a new grade-three dimension at a nonzero frequency and its distinct negative, so m_3>=2. Consequently 4 lambda_1^2+2 lambda_3^2<=n^2 and 4 A_1^2<=3 n^2 (subtract to obtain 2(2 lambda_1+lambda_3)^2>=0). Since A_1 is a nonzero integer multiple of n, this contradicts n>0. This argument is valid for any disconnected support.

## 3. Primitive blocks in a two-primary component

For a component containing exactly two primaries, each sheet separately reaches a frequency primitive in the component at degree at most two: choose first frequencies projecting on that sheet and unit at the respective primaries, whose existence follows from terminal separation. If either is jointly primitive, use it; otherwise take their product after choosing orbit representatives so that each coordinate sum is a unit. The choices modulo each odd prime are independent, and two unit contributions, if both present, can avoid cancellation. Independent CRT unit actions transport these witnesses to every primitive local frequency, preserving sheet projection ranks and grades.

Thus both primitive sheet minima are <=2. If there is a primitive first block, it is coordinate-spanned or M1. Otherwise both minima are two. If the earliest plane is full it is C2; if mixed, the witnessing product of two first factors at a primitive target contains a unit-bearing factor. No factor can be coordinate-spanned, since a pure product would then lie in the mixed earliest line. The unit-bearing mixed factor upgrades at degree two, giving M2 at the primitive target. This classification does not require the primary exponents to be equal or any first frequency jointly unit on the repeated primaries.

## 4. Exactly one component C with a coordinate-spanned nonzero first

All other components have only mixed firsts, and by A14 have M1 and a low-grade seed C2 or M2 (P_s is impossible there). In this section c=3.

For p outside C, section 2 gives P|A_1. It also gives P|A_2; the general j<=c-1 range includes j=2. Alternatively, use the coordinate-spanned first in C and a first in the remaining outside component to get a coordinate-spanned background with a sheet minimum two, and replace the latter first by a C2/M2 seed to get minimum three on the same sheet. For p in C, A14 gives M_p|A_1,A_2. Therefore

  U_C product_(E!=C) Q_E divides A_1 and A_2.                    (1)

Choose a frequency primitive on both primaries of C. If it is first-supported, either it is M1 or is coordinate-spanned. In the first case adding an outside M1 shifts its trace from lambda_1+lambda_2 to lambda_2+lambda_3, giving a difference A_1. In the second case choose a sheet on which it is first and add an outside C2/M2 low-grade seed; the oriented integral diagonal changes from lambda_1 to lambda_3. Thus |A_1|<=4 Q, where Q=product_(E!=C) Q_E. If the primitive frequency is not first-supported, section 3 gives C2 or M2. With M2 add outside M1 to obtain M3 and trace difference A_2. With C2 add outside low-grade seed (either C2 or M2, both sheet minima two) to obtain C4 and individual diagonal difference A_2. Hence |A_2|<=4 Q. In both cases the nonzero gap contradicts (1) because U_C>=3*5>4. No first-support joint coverage on either sheet was needed.

## 5. All first blocks mixed; a component containing C2

Now every first monomial at a nonzero local frequency has both projections (unless it is the zero vector), hence both sheet minima coincide. No earliest pure block can occur. Each component has M1 and at least one C2 or M2. Each primary axis has type M1,C2,or M2.

We claim that for p in component E, if some other component contains a local C2, then

  P|A_1 and P|A_2.                                             (2)

Use the C2 background in that other component to obtain a scalar minimum-two background. Add M1 in a third component (possible since c>=3) to obtain a scalar minimum-three background. Also mixed immediate backgrounds of minima one and two exist outside E: take one or two outside M1 seeds in distinct components. All congruences in the following table are modulo the full P.

* If the axis is M1: the mixed minimum-one comparison gives A_1=0 modulo P. The scalar minimum-two and minimum-three comparisons give D_2=D_3=0 modulo P, so A_2=0.
* If the axis is M2: the scalar minimum-two comparison gives A_2=0 by the integral diagonal shift two. The mixed minimum-one comparison gives lambda_1+lambda_2 congruent lambda_3+lambda_4, hence A_1=0 by subtraction of A_2.
* If the axis is C2: again the scalar minimum-two comparison gives A_2=0. The mixed minima one and two compare with scalar grades three and four, giving lambda_1+lambda_2 congruent 2 lambda_3 and lambda_2+lambda_3 congruent 2 lambda_4. Since lambda_2 congruent lambda_4, the second comparison gives lambda_3 congruent lambda_2 and the first gives lambda_1 congruent lambda_3. Hence A_1=0.

This proves (2). If at least two components contain C2, n|A_1, contradicting section 2's energy bound (whose multiplicity argument only needs separated components and low-grade seeds, not coordinate-spanned firsts).

If exactly one component C contains C2, (2) for the other components and A14's half-power result for p in C give precisely (1). Its primitive block is M1, M2,or C2 by section 3. Use exactly the mixed or scalar short comparisons of section 4 (outside components have M1 and M2) to contradict (1). Thus no C2 case survives.

## 6. All first blocks mixed and no local C2 in any component

Every component now has M1 and M2, and every axis is M1 or M2. For each primary p in E and each integer j=1,2,3,4, the two outside components provide mixed immediate backgrounds of minimum j: for j=1 use one M1; j=2 use one M2; j=3 use M1 and M2 in different components; j=4 use both M2. The product is mixed immediate at its additive minimum.

If the axis is M1, the trace comparison gives P|A_j for all four j. If it is M2, the pair match (lambda_j,lambda_(j+1))~(lambda_(j+2),lambda_(j+3)) modulo M_p holds for all four j. Overlap adjacent comparisons j=1,2; j=2,3; j=3,4. These give M_p|A_j for **every** j=1,2,3,4, including j=4 from the second coordinate of the last overlap. In particular all these grades exist in the full Q-order, because the local minima and immediate upgrades supply their nonzero blocks. Hence

  N_* divides A_j for every j=1,2,3,4.                         (3)

Choose an omitted component E and primitive local frequencies in each of the other two components. Section 3 gives M1 or M2 for each, so their tuple is Mj with j=2,3,or 4. Retain the four primitive coordinates and add an M1 in E. The trace shift is A_j; thus |A_j|<=16 Q_E. We show that some E satisfies 16 Q_E<N_*.

Choose E with minimal U_E among the three component half-order products. The other two half-order products U_F,U_G are >=U_E, and at least one is >16: the products involve disjoint pairs of distinct odd primes, are odd and >=15, and at most one can equal 15. Name that one U_G. Then

  16 V_E <= 16 U_E < U_G U_E <= U_G U_F.

Multiplying by U_E gives 16 Q_E<N_*. For this E, the nonzero short trace gap contradicts (3). This handles the last shape family, proving the theorem.

## 7. Verification and remaining scope

The accompanying Lean 4.36.0-rc2 file [ThreePairComponents100.lean](../sims/ThreePairComponents100.lean) checks exact integer modular cancellation, the three-equation scalar/mixed bridge of section 5, unordered shifted-pair overlap (including repeated residues), the strict trace-energy contradiction, odd scalar cancellation, and both short-multiple contradictions. Local strict checking (--trust=0, --error=hasSorry, -DwarningAsError=true) passes; exported axiom audits use only propext, Classical.choice and Quot.sound. It is not a formalization of the Fourier-to-graph reduction, primary valuation theorem, shortest-word structure, or entire analytic proof. No priority or independent-review clearance is claimed.

Relative to A14, the new full-power coordinate-spanned and scalar/mixed-background bridges remove the joint repeated-unit hypothesis completely in the three-pair split, using extended gaps through A_4. For six primaries the outstanding disconnected cases after the earlier singleton and axis-free results and A14's one-repeated theorem are the axis-present two-component splits 2+4 and 3+3 with multiple repeated primes lacking a suitable joint covering hypothesis. Connected support remains a separate frontier. This is not a complete solution of Liu's original conjecture.
