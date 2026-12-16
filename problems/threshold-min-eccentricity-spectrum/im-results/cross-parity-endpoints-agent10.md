# All-run cross-parity obstruction for conventional MIN eccentricity

Agent 10, 2026-12-12 UTC. Author-level new partial theorem for Manna–Mandal–Tura Open Problem 15.7. Builds on A15/A32's [transfer and norm inverse](five-run-norm-agent32.md), exact blob f1316d375a0dee64099d9fba05b56179e0f566db. This does not claim a solution of all-run spectral determination or of equal-run-count cases with six or more complement runs.

## Theorem

Suppose two nonisomorphic connected threshold graphs are cospectral for the usual MIN eccentricity matrix, and the canonical connected complements H on their nonuniversal vertices have different numbers of creation runs. The spectral invariants of A15/A32 require their run counts to be 2m and 2m+1 for m>=1, and their universal clique sizes t to agree. Then necessarily:

* t=4;
* both first canonical complement runs have size 2;
* the even-run sequence ends with a dominate run of size 16;
* the odd-run sequence ends with isolate size 1 followed by dominate size 2.

Furthermore let b and B be the even and odd sequences' second sizes, respectively, u the even sequence's penultimate size, and c the odd sequence's antepenultimate effective size (the first size minus one in the three-run case, otherwise its actual size). Then

    168/b + 168/B = 166 + 48/c + 3/u.

The positive-integer solutions of this necessary equation, unordered in b,B, consist of exactly 187 finite isolated profiles (listed by the exact arithmetic program below) and the family (b,B,c,u)=(1,56u,24,u), u>=1. In particular there is no cross-parity pair if all run sizes are at most 15, if t is not 4, or if both second sizes are at least 3. Finally **six and seven canonical complement runs cannot be cospectral with each other at any graph order**. This last assertion is an exhaustive arithmetic proof, not a vertex-order census: it reduces to one explicit necessary survivor and excludes that survivor by its exact polynomial.

## 1. First endpoint jets and the exceptional parameters

Retain A32's notation x=lambda/2, y=x+1, z=xy, P,V and F=(4x+2-t)P-tV. At a final dominate run V=y W for an integer polynomial W. Appending isolate size u followed by dominate size d acts as

    W_new=u P+z W,
    P_new=z P-d W_new.

The even sequence starts with I_a,D_b giving P=z-b(a+x), W=a+x. The odd sequence starts D_p giving P=x+1-p, W=1. At x=0 and -1, z=0, so each subsequent pair multiplies both evaluations of P by -ud. Consequently

    P_even(0)/P_even(-1)=a/(a-1),
    P_odd(0)/P_odd(-1)=(p-1)/p.

All four values are nonzero since a,p>=2 and all other sizes positive. The final d gives P(0)=-d W(0). Also F(-1)=-(t+2)P(-1). A32 shows only a masked zero in the odd quotient can permit different run counts: F_odd=x F_even, F_even(0)!=0, and the odd final size k satisfies (t-2)k=t, hence (t,k)=(3,3) or (4,2).

For the odd sequence's final pair I_u,D_k, let P0 denote the prefix P evaluated at 0. Then W_new(0)=uP0 and P_new(0)=-kuP0. Differentiating the transfer at 0 (z'=1) gives P_new'(0)=P0-k W_new'(0). Hence differentiating F at 0 and using (t-2)k=t cancels W_new'(0), giving

    F_odd'(0)=4P_new(0)-t W_new(0)+(2-t)P0,
    F_odd'(0)/P_odd(0)=4+t/k+t/(u k^2).

For the even final size d, F_even(0)/P_even(0)=2-t+t/d. Divide F_odd'(0)=F_even(0) by the equality F_odd(-1)=-F_even(-1), and use the endpoint ratios. This yields the exact positive equation

    [a/(a-1)] (t-2-t/d) = [(p-1)/p] (4+t/k+t/(u k^2)).       (1)

For t=k=3, the left side is strictly less than 2 while the right is strictly greater than 5/2, contradiction. For t=4,k=2 the left side is strictly less than 4 while the right exceeds 4 if p>=3; thus p=2. With p=2 the right exceeds 3, while the left is strictly less than 3 if a>=3, so a=2. Then (1) becomes

    4-8/d=3+1/(2u), or (2u-1)(d-8)=8.

Both factors are positive integers and the first is odd, so it is 1. Thus u=1 and d=16. This proves the claimed all-run boundary restriction.

## 2. Second endpoint identity

Now use u for the even penultimate size (the odd penultimate size is already 1), b,B for the second sizes, and c for the odd antepenultimate effective size. To compute logarithmic derivatives, express the transfer as a continuant D_r of a chain with diagonal first entry a+x for even r, p-1-x for odd r, remaining constant entries equal to the run sizes, and off-diagonal squared equal to z. Precisely P=(-1)^m D_r for even r=2m and P=(-1)^(m+1) D_r for odd r=2m+1; W has the opposite sign times D_(r-1), the chain omitting its final entry. This follows from D_j=k_j D_(j-1)-z D_(j-2), including the explicit initial states above. Thus with q=D_r/D_(r-1)=-P/W,

    F=P [4x+2-t+t y/q].

For a chain with first effective size s(x), the derivative of log D_r at z=0 is

    D_r'/D_r=s'/s-z' sum_i 1/(k_i k_(i+1)),

where k_1=s(x). This is the exact first-order expansion of the continuant determinant: at z=0 only the empty matching and single-edge matchings contribute. At x=0,-1 the signs of z' are +1,-1. Consequently their sum cancels every interior reciprocal product except the first one. With a=p=2 it is 3/2+1/(2b) for the even chain and -3/2-1/(2B) for the odd chain.

Write B_t(x)=4x+2-t+t y/q (not the size B). At -1 its value is -t-2 and its derivative is 4+t/d (or 4+t/k). At 0, q=d and q'=-1/u for the even chain by the last pair recurrence. Therefore for t=4,d=16 its contribution B_t'/B_t at 0 is -17/7-1/(112u); at -1 it is -17/24. Hence

    F_even'(0)/F_even(0)+F_even'(-1)/F_even(-1)
     = 3/2-17/24-17/7+1/(2b)-1/(112u).                     (2)

For the odd chain q=2-z/(1-z/q_prev) with q_prev(0)=c. Expanding to order x^2, q=2-x-(1+1/c)x^2+O(x^3), and B_4(x)=7x+(5/2+1/c)x^2+O(x^3). Thus B_4(x)/x contributes 5/14+1/(7c) at 0; at -1 its log derivative is -1+1=0. As F_odd/x=F_even,

    (F_odd/x)'(0)/(F_odd/x)(0)+(F_odd/x)'(-1)/(F_odd/x)(-1)
     = -8/7-1/(2B)+1/(7c).                                (3)

Equating (2) and (3), multiplying by 336, gives 168/b+168/B=166+48/c+3/u. The formula is valid even for the two/three-run comparison: there c=p-1=1 and the even penultimate size is its first run size. Independent exact SymPy checks of (2) and (3) on 100 pairs of varying lengths, including two/three, passed; the derivation is analytic and all-order.

## 3. Exhaustion of the reciprocal equation

Order b<=B temporarily. The RHS is strictly greater than 166 and at most 217, so b>=3 is impossible; b=2 requires B=2; and b=1 requires B>=4.

For b=B=2 the equation is 48/c+3/u=2, so c>=25 and u>=2, and c<=96. Check c=25..96, determining u exactly by division. This gives (2,2,32,6), (2,2,48,3), (2,2,96,2).

For b=1 the equation is 168/B=48/c+3/u-2>0.

- If c<=23, then B<=1932 because 48/c-2>=2/23. Enumerate c=1..23,B=4..1932 and determine u exactly.
- If c=24, B=56u, the stated infinite family.
- If 25<=c<=95, u<37.5 because 3/u>2-48/c>=2/25. Enumerate c=25..95,u=1..37 and determine B exactly.
- If c>=96, necessarily u=1 (otherwise 48/c+3/u<=2). Then 168/B=1+48/c, so 112<=B<=167. Enumerate these B and determine c.

All ranges are derived bounds, not heuristic cutoffs. The included program uses fractions and exact integer tests, returning 187 isolated unordered profiles disjoint from the infinite family.

## 4. Six/seven-run exclusion

Any remaining six/seven-run comparison has the form

    even (2,b,j,d,u,16), odd (2,B,C,D,c,1,2).

Use recovered total isolate/dominating sizes U,W and missing cross count L. For different run counts, A32 established U_odd=U_even-1, W_odd=W_even+1, L_odd=L_even+U_even-1. Thus

    D=j+u-B, C=b+d+13-c,
    (j-B+1)d+(14-c)(j+u-B+1)+B+b(1-B)+c=0.

Equality at -1 in F_odd=x F_even gives product equality (the even first effective factor is 1 and the odd one is 2), hence

    4 b j d u = B C D c.

For any fixed profile (b,B,c,u), put A=j-B+1 and K=(14-c)(j+u-B+1)+B+b(1-B)+c. If A!=0, d=-K/A and product equality yields the quadratic

    -K[4bju-Bc(j+u-B)] - A Bc(b+13-c)(j+u-B)=0.              (4)

Compute all positive integer roots by the exact quadratic discriminant; separately handle A=0 by requiring K=0 and solving the remaining linear product equation in d. Reject any nonpositive or nonintegral reconstructed sizes. The code raises an explicit error on an identically zero quadratic or an unconstrained d rather than silently skipping it. Neither degeneracy occurred in the exact finite replay. Try both orientations of b,B. The 187 profiles leave exactly one survivor:

    even (2,72,1,7,1,16), odd (2,1,56,1,36,1,2).

The infinite family c=24 also reduces to finite exact tests. For b=56u,B=1, polynomial (4) divided by 8 is

    (280u^2-168u+3)j^2
    +(280u^3-868u^2+141u+72)j -30u^2+105u-75.

For u>=4 the quadratic and linear coefficients are positive and the sum of the quadratic and constant coefficients is 250u^2-63u-72>0, so no j>=1 root. Check u=1,2,3 exactly. For b=1,B=56u, substitute D=j-55u>=1 in (4) and cancel the nonzero factor 20u; the resulting necessary equation is

    (562D+165)u=D(2D+1677).

The positive denominator 562D+165 divides the fixed integer 165(1677*562-330): multiply the RHS by 562^2 and reduce modulo the denominator. Enumerate its exact positive divisors, recover D,u, and apply (4) and the A=0 special case as above. Both family orientations give zero survivors. This is finite exhaustion of the unbounded run sizes, not a search cap.

The sole survivor from the finite profiles fails F_odd=x F_even by direct integer polynomial multiplication using the original run transfer. Therefore no six/seven-run pair has equal MIN spectra. The exact [Python program](../sims/threshold_cross_parity10.py.gz.b64) returns the single survivor and PASS. Equal six/six and seven/seven run-count cases still require a rigidity proof or counterexample. In particular this is not yet a full eight-original-run reconstruction theorem.

## 5. Formal and reproducible evidence

[Lean source](../sims/ThresholdParity10.lean.gz.b64), encoded Git blob 08419a4ffe2a6fe08e404135c7cc04d5f9eb0532, decoded 48d8a7cba9d6fd9d86a1e20bbddd7ce5bf36b361. Decode with base64 -d file | gzip -dc. Lean 4.36.0-rc2 --error=hasSorry passes seven named standard-axiom-only reports: run_balance, run_pm_nonzero, zero_case, odd_derivative, cross_equation, no_t3, forced_t4. They prove the arbitrary-list endpoint recurrence, first-derivative scalar equation, t=3 impossibility and t=4 forced integer boundary. The spectral bridge, continuant second jet and finite six/seven classification are analytic plus exact Python, not fully Lean formalized.

Python standard library source encoded blob c869ee164ece7d85370877f0b23db088fe0cfc8c, decoded ec912fdfe6a30115cd482b6e33a9112d77b77f64. Decode identically and run python. Output:
    finite profiles 187 finite candidates 1 family candidates 0
    all necessary survivors [((2, 72, 1, 7, 1, 16), (2, 1, 56, 1, 36, 1, 2))]
    PASS: no six/seven cross-parity pair

New author-level progress; independent review and scoped novelty remain pending. A32's all-run norm inverse is preserved. No new complete-original count.
