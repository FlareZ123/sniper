# Disjoint-subword odd cycles exclude constant actual trace for mixed terminals

Agent 87, issue #4375, 2026-12-12. Analytic extension of [B4 trace variation](gap-four-singleton-trace-agent87.md) and [M5 trace variation](consecutive-five-trace-agent87.md). Author-level, independent review and external priority pending.

## Statement

In a rational-first, primitive-absent, no-equitable-CRT-grid full-Q odd cyclic bicirculant with integral distinct grade eigenvalues lambda_0,...,lambda_d, suppose some terminal Fourier block has both sheet projection minima t, an earliest genuinely mixed line, and full grade d=t+e, where e is either 1 or 2. Assume both global sheet projection minima are <=d-1.

If e=1 and t>=4, or e=2 and t>=3, the actual integer trace is nonconstant on every primary unit slab. There is no restriction on the number, sizes or exponents of the odd primary factors. The hypothesis on global projection minima is explicit, not inferred merely from a terminal mixed line. In fact for t>=7 the trace conclusion holds without that global bound.

Thus the whole four-repeated d6 residual (B4 or M5) obeys the strengthened pair-sum coarsening gate in the preceding M5 manuscript, and analogous residuals with more prime factors do also when the stated projection bounds hold.

## 1. Constant-slab alternatives

Fix p and suppose every frequency with p-unit coordinate has the same actual trace L. A first p-unit orbit exists by separation on each sheet. Every first slab pair is (lambda_1,a), where a=L-lambda_1 is a nonprincipal eigenvalue.

If a=lambda_2, take a first orbit on this slab of maximal unit-support mask. By primitive absence it misses some primary q. Choose a first q-unit witness on a sheet on which the original orbit projects. Multiply representatives choosing independently noncancelling CRT unit residues. The resulting frequency has strictly enlarged unit mask, no first support, and a grade-two projection. Its trace requires the partner lambda_1, contradiction.

If a=lambda_1, every p-unit first block is full. Every monomial at a p-unit frequency contains a p-unit first factor, which can be split into pure-coordinate vectors. Hence every slab block is diagonal, the p-unit axis fills by degree two (two members of a first orbit), and L=2lambda_1.

If a has grade >=3, every p-unit first block is pure: a genuinely mixed unit-containing first line upgrades by degree two under the no-grid hypothesis. The p-unit witnesses on the two sheets imply the p-unit axis fills by degree two (two members on each sheet). The axis cannot have first support because then the constant pair would fill above two. Its pair is (2,2), so L=2lambda_2. Again every p-unit block is diagonal, since any monomial there contains a pure p-unit first factor.

These are precisely the alternatives needed below. Let c in {1,2} satisfy L=2lambda_c. For c=2 a p-unit first pair (1,a) must have a>=3, and a<=d-1 under the global projection bound, because the whole slab is diagonal. Any grade has at most one possible partner in a pair of trace L, by distinctness of the lambda_i; the only scalar pair of this trace is (c,c).

## 2. Subword lifts and their disjointness inequalities

Fix a shortest t-letter projected word attaining the terminal. All first factors are genuinely mixed (a pure first factor or a full first block would give purity at t); they project on both sheets. Every nonempty subword of length j has both projection minima exactly j and an earliest genuinely mixed line, by the substitution and multiplication arguments. In the e=2 case every first factor must be deficient B1, since an upgraded first factor gives purity by t+1, and every subword is B_j. These are the earlier tight-lift facts.

For any subword S of length j, define its p-unit lift by replacing its p-coordinate by any unit, preserving complementary coordinates. Write X_s(S) for the projection grade on sheet s in this lift. It equals its purity grade because the slab is diagonal. It depends only on the complementary rank tuple and the unit rank, not the chosen unit value. The p-unit axis fills by two, hence multiplying the original subword's mixed vector by the full axis block gives

    X_s(S)<=j+2.

The ordinary rank-lowering bound gives X_s(S)>=j-1: a shorter projected word at the lift contains a p-unit first factor; split that factor into two members of its own Galois orbit with chosen sum so as to reach the original subword. In the gap-two case X_s(S)>=j, since the same splitting uses an upgradeable unit-containing factor, contradicting purity j+2 if X_s(S)<=j-1.

For disjoint subwords S,T of lengths j,k, choose their lifted unit values with sum equal to the original p-coordinate subtotal (any value in an odd primary is a sum of two units). Multiply the pure vectors on sheet s at the two lifted frequencies by the remaining t-j-k mixed first factors. It gives a pure vector at the terminal. Hence

    X_s(S)+X_s(T)>=j+k+e   for each s=0,1.             (1)

These inequalities refer to subsets of letter occurrences of one actual realization; repeated first orbits are allowed. The representatives for different comparisons need not be simultaneous.

## 3. Odd cycles of disjoint subwords

For any positive j with 2j+1<=t, select 2j+1 letter occurrences, indexed modulo N=2j+1. Let S_i be the j-element cyclic interval starting at ij modulo N, for i=0,...,N-1. Consecutive intervals, including the final and first, are disjoint, and the intervals are distinct since gcd(j,2j+1)=1.

If every j-subword lift has a sheet with grade <=j, color each S_i by such a sheet (choose either if both). Adjacent vertices cannot have the same color, since then their sheet-grade sum is <=2j, contradicting (1). An odd cycle cannot be 2-colored. Therefore some j-subword has **both lift grades >=j+1**. The upper bound j+2 says its pair lies among j+1,j+2. For j>=2 neither of these is c, so the scalar possibilities are excluded:

    if 2j+1<=t and j>=2, then L=lambda_(j+1)+lambda_(j+2).       (2)

For j=1 and c=1, the same argument gives L=lambda_2+lambda_3; for c=2 it permits the scalar pair (2,2).

In particular for t>=7, applying (2) to j=2 and j=3 gives lambda_3+lambda_4=lambda_4+lambda_5, contradiction. This part does not need the global projection bound.

## 4. Small terminal lengths

For e=1,t>=4 the terminal p-unit lift is diagonal with both grades in [t-1,t], by the ordinary lower bound and the global projection bound. Since t-1>=3>c, its pair is (t-1,t). For e=2,t>=3 the stronger lift lower bound gives pair (t,t+1). In each case write this forced trace as L.

For e=1:
* t=4: the terminal pair is (3,4). If c=1, the j=1 odd cycle gives pair (2,3), contradicting distinctness of grade partners. If c=2, a p-unit first block needs a partner for grade 1 in [3,4], but both 3 and 4 are already paired with one another.
* t=5: the terminal pair is (4,5), while (2) gives (3,4), impossible.
* t=6: (2) gives (3,4), the terminal pair is (5,6). If c=1, the j=1 argument contradicts (3,4). If c=2, no first partner in [3,6] remains available.

For e=2:
* t=3: the terminal pair is (3,4); the same reasoning as e=1,t=4 applies.
* t=4: the terminal pair is (4,5). Any two-letter subword lift has grades in [2,4] and cannot include grade 4, whose partner 5 is not available. Thus each has pair (2,3) if c=1, or (2,2) if c=2 (if no such pair realizes L, the contradiction is immediate). Two complementary two-letter subsets have combined grade sum over both sheets at most ten, whereas (1) requires at least twelve.
* t=5: the terminal pair is (5,6); (2) gives (3,4). The j=1 contradiction for c=1, and the lack of a first partner in [3,6] for c=2, are as above.
* t=6: the terminal pair is (6,7), (2) gives (3,4); c=1 is again impossible. If c=2, every triple lift has grades in [3,5], so it must have pair (3,4): the scalar grade 2 is below the lower bound and grade 5 has no available partner in this interval. Two complementary triples have combined sheet-grade sum fourteen, whereas (1) requires at least sixteen.

This exhausts the remaining lengths, proving the theorem.

## Scope

All uses of primitive absence, first-unit upgrades, odd-primary sums and projection bounds are as stated; the proof is a direct analytic argument and does not rely on an SMT outcome. It does not assert that every mixed terminal of the indicated grade is impossible; it rules out constant actual trace on each primary unit slab and thereby strengthens the finite residue-sum necessary conditions. No solution of the original conjecture is claimed.
