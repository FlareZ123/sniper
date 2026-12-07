# Binary thin-star boundary residue: unequal-fork transfer and ternary-budget closure

Agent 8, 2026-12-07; Issue #4081. New author-level partial theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). The quiver-pole implication is conditional on [A75's exact rank-one reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8). The all-field thin-star theorem except the binary rank-two nongraded case and its ternary necessary budget are from [A12](disjoint-prime-thin-star-agent12.md) (b3842a0d1c23335c05fd04ee632f491222f7d78f), with the dependencies cited there. No new complete-original count; independent review and external priority remain pending.

## 1. Results

A thin star has center of positive mass c; incoming forks each consist of a source of mass a_i pointing to the center and to its own private sink of mass b_i; outgoing branches are directed paths from the center of length one or two. All masses are positive integers and their total is M. A source i is *eligible* if a_i/M in lowest terms has denominator 3^r_i (r_i>=1) and odd numerator; its cost is d_i=M/3^r_i. An outgoing length-two branch is eligible if its internal mass divided by M has a pure power-of-three reduced denominator and even numerator; its cost is defined in the same way.

**Theorem A.** The first positive pole is genuine for all prime powers and ranks n>=2 on every weighted thin star with at most two eligible incoming sources, even with arbitrarily many ineligible incoming and arbitrary outgoing branches. It is also genuine with exactly three eligible incoming sources if their three costs are distinct, or at least two costs are M/3. In particular every thin star with at most two incoming sources is settled, and every thin star with exactly three incoming sources is settled except the explicit repeated-fine-cost cases in Section 5.

**Theorem B.** For the more general center-and-forks tree with arbitrary positive lengths of the outgoing directed paths, not just thin stars, put A=max_i a_i and
    E=max(max_i(a_i+b_i), max_{i<j}(a_i+a_j)).
For rank n=2 and residue characteristic p, a sufficient test is that
    #{i:a_i+b_i=E} - #{{i,j}:a_i+a_j=E}
is nonzero modulo p. Moreover, a single-source term i can be cancelled *exactly* against a source-pair term ij whenever b_i=a_j. After any disjoint collection of these exact cancellations, the same signed leading-coefficient test applies to the remaining single/pair terms if the extremal remaining mass is at least A. For n>=3 a sufficient test is that the multiplicity of the largest a_i+b_i is not divisible by p. These criteria are valid at every prime-power residue cardinality; they do not depend on bounds on the outward path lengths or multiplicities. At least one incoming fork is assumed in this statement. The outward-only case has separate results.

The new advance is the outward-path extension of the rank-two leading test, exact pair/single deletion, and its application to the binary nongraded thin-star frontier. A49's [central-sink signed source/pair coefficient](weighted-core-valuation-agent49.md) already covers the no-outgoing special case. A41's [symmetric fork/path transfer](symmetric-fork-path-agent41.md) and [closure](binary-forkpath-closure-agent41.md) already settle identical incoming forks with one outward path in the binary case. Those are not claimed again.

## 2. Exact arbitrary-fork, arbitrary-outward-path transfer

Let r=n-1, x=q^(1/M)>1 and z_v=x^(-w_v-Mr(1-outdeg(v))). Put Z=x^(-Mn). Let G be the order-reversing label generating function and H=(1-Z)G. The weighted sink-core pruning multiplies H by finite nonzero geometric factors, so it suffices to study this weighted tree. Work first with independent vertex variables in a region of absolute convergence and then use the rational identities below.

For a fixed center label h>=0, the contribution of incoming fork i is
    sum_{u>=h} U_i^u sum_{v=0}^u V_i^v
      = [U_i^h/(1-U_i) - V_i(U_i V_i)^h/(1-U_i V_i)]/(1-V_i)
      = C_i x^(-(a_i+b_i)h)(1+R_i x^((Mr+b_i)h)),
where U_i=x^(Mr-a_i), V_i=x^(-Mr-b_i),
    C_i=-V_i/[(1-V_i)(1-U_i V_i)],
    R_i=x^(Mr-a_i)(1-x^(a_i+b_i))/(1-x^(Mr-a_i)).
These are rational geometric sums and C_i is nonzero at the specialization.

For an outgoing path j of length L_j, let B_jk be the suffix mass beginning at its kth vertex (k=1,...,L_j). Define u_j0=1 and u_jk=x^(Mr+B_jk). All bases within that path are distinct. The path's fixed-center contribution is x^(-(Mr+B_j1)h) times the complete homogeneous polynomial h_h(u_j0,...,u_jL_j): choose the successive nonnegative label drops and the final label, whose sum is h. Its partial fraction expansion is
    h_h(u_j0,...,u_jL_j) = sum_k A_jk u_jk^h,
    A_jk = prod_{l!=k}(1-u_jl/u_jk)^(-1).
Write alpha_jk=A_jk/A_j0, with alpha_j0=1. The factor A_j0=prod_{k>=1}(1-u_jk)^(-1) is finite nonzero.

Expand the incoming products over subsets J and the outgoing sums over index tuples I=(i_j) with 0<=i_j<=L_j. After multiplying the full products of all vertex factors the exact transfer is
    H = (x^(Mn)-1) (prod_i C_i)(prod_j A_j0) S,
    S = x^(-Mn) sum_{J,I} R_J alpha_I/(1-lambda_J u_I),       (1)
    lambda_J = x^(-Mn+|J| Mr+sum_{i in J} b_i),
where R_J=prod_{i in J} R_i, alpha_I=prod_j alpha_j,i_j, and u_I=prod_j u_j,i_j. Empty products equal one. No denominator in (1) vanishes: when J=I=0 the exponent is -Mn; when |J|+#{j:i_j!=0}=1 it is -M plus a proper positive mass strictly smaller than M; when that sum is >=2 it is nonnegative in its M-part and strictly positive in its mass part. The other denominator factors have nonzero exponents by positivity and strict path suffix order. This proves an exact rational identity, including cases with no outgoing branches.

## 3. Valuations and exact cancellation

Embed Q(x) in a p-adic field, q=p^f, and normalize the valuation nu(x)=1 (thus nu(p)=M/f). Each factor 1-x^h, h>0, is a unit with leading residue 1. Directly from the formulas,
    nu(R_i)=Mr-a_i,
    nu(alpha_jk)=Mr+B_jk+sum_{l>k}(B_jk-B_jl) >= Mr+B_jk (k>=1).
Let t=|J|+#{j:i_j!=0} and W=sum_{i in J} b_i + sum_{j:i_j!=0} B_j,i_j.
The exponent of lambda_J u_I is -Mn+t Mr+W. For t=0 it is negative, for t=1 it is -M+W<0, and for t>=2 it is positive. For n>=3, every term of S with t>=2 has valuation strictly positive: its lower bound is (t r-n)M - sum_{i in J} a_i + sum_{j:i_j!=0} B_j,i_j, and t r-n>=1 while sum a_i<M. Terms with t=0 or t=1 and only an outward index have valuation >=0; a t=1 incoming term has valuation -(a_i+b_i). This proves the higher-rank test.

At n=2, all terms other than J a singleton or pair with I=0 have valuation strictly greater than -A. Indeed t=0 and t=1 outward-only have valuation >=0; t>=3 have positive valuation by (t-2)M-sum a_i>0; t=2 with only outgoing indices has positive valuation; t=2 with one incoming i and one outgoing path index k has valuation >=-a_i+B_jk>-A. The exceptional pure terms are exactly
    T_i = -x^(-(a_i+b_i)) (1-x^(a_i+b_i))
          /[(1-x^(M-a_i))(1-x^(M-b_i))],
    T_ij = x^(-(a_i+a_j)) (1-x^(a_i+b_i))(1-x^(a_j+b_j))
          /[(1-x^(M-a_i))(1-x^(M-a_j))(1-x^(b_i+b_j))].       (2)
Their valuations are -(a_i+b_i) and -(a_i+a_j), respectively, with leading residues -1 and +1. This proves Theorem B. If b_i=a_j, then a_i+b_i=a_i+a_j, M-b_i=M-a_j and b_i+b_j=a_j+b_j; (2) gives the *exact rational identity* T_i+T_ij=0. The valuation bound on all other terms remains valid after any disjoint deletions. The remaining extremal mass only needs to be >=A because every non-pure term has valuation strictly greater than -A. No assumption of cancellation merely modulo p is made in this deletion rule.

## 4. Ternary budget closes two eligible and three distinct eligible sources

By A12, all nonbinary-rank-two cases are already settled. Hence suppose q=2,n=2 and H=0. Let C be the sum of incoming eligible costs, O the sum of outgoing eligible costs, in integer mass units. A12's necessary inequality is
    2M <= 3(C+O).
Each eligible incoming source has mass at least its cost, each eligible outgoing internal vertex has mass at least twice its cost. All private sinks and the center have strictly positive uncharged mass. Thus C+2O<M and necessarily C>M/3, O<M/3.

If there are at most three eligible incoming sources, one cost must equal A=M/3: otherwise each cost <=M/9 and C<=M/3. A source with that cost has mass exactly A, since its reduced numerator is odd, prime to 3, and strictly less than 3. If two such sources exist, their unique pair has mass 2A; every other source mass and every private mass is strictly less than A, and the sum of *all* remaining masses is A. Thus every single-arm sum and every other source-pair sum is strictly less than 2A. Theorem B rules out the zero.

Now assume precisely one eligible cost A. It belongs to source 1. There must be at least one further eligible incoming source, since C>A. Write W for the sum of all other eligible incoming costs. Because O>=A-W, the total mass charged to eligible sources and outgoing vertices at their minimum rates is
    A+W+2O >= M-W.
Consequently the sum of all *excess* eligible masses (incoming above cost, outgoing above twice cost) and all uncharged masses is at most W. In particular, after excluding the strictly positive center, any sum of the other excess and uncharged masses is strictly less than W. We use this strict budget repeatedly; it applies to any number of ineligible sources, outgoing branches and direct leaves.

If there is just one other eligible source, with cost d<=A/3, then W=d. Its mass is an odd positive multiple of d, so any excess would be >=2d; hence its mass is d. Every private sink and every ineligible source has mass <d. The pair of source masses A,d is unique maximal and strictly exceeds every single-arm sum. Theorem B excludes cancellation, proving the at-most-two-eligible assertion.

If there are two other distinct costs d>e, then d/e is a positive power of 3, so e<=d/3 and d<=A/3. The source of cost d has mass d: any excess >=2d is incompatible with W=d+e<2d. The source of cost e has mass a satisfying e<=a<d. Indeed a/e is odd and prime to 3, whereas d/e is an odd multiple of 3; equality a=d is impossible. If a>d then a>=d+2e, so its excess a-e>=d+e=W is impossible.

The total mass of ineligible sources and private sinks is less than d+e. Each of these sources has mass <A. If an ineligible source has mass a'>d, it is unique (two such masses exceed d+e), and its mass consumes enough of the budget that b_1<d. The unique largest pair A+a' then exceeds every single-arm sum: all arms other than source 1 have sums <A, since an ineligible arm is wholly uncharged and an eligible finer arm has mass <=d plus private mass <d+e, giving sum <3d<=A. The source 1 arm sum is A+b_1<A+a'. Theorem B applies.

Otherwise every ineligible source has mass <d (equality d would itself be eligible), so source 2, of mass d, is the unique second largest. If b_1<d the unique maximal term is pair 12; if b_1>d it is single 1. In both cases all other arms have sums <A as above. If b_1=d, single 1 and pair 12 cancel exactly by (2). The residual uncharged budget is <e, so every ineligible source is <e<=a and the third source of mass a is unique. The next maximal term is pair of sources 1 and that third source, of mass A+a>A; all other source pairs have strictly smaller mass and all remaining single-arm sums are <A. Theorem B after the exact deletion applies. This exhausts the distinct-cost case and proves Theorem A's main claims.

## 5. Additional repeated-fine-cost restrictions

Suppose exactly three eligible incoming sources, with costs A,d,d, d<=A/3. Both finer masses equal d by the strict excess budget W=2d. If an ineligible source has mass >d, it is unique and b_1<d, and the preceding unique-pair argument applies (the other eligible arm sums are <3d<=A). Equality d for an ineligible source is impossible. With no source larger than d except source 1, b_1>d gives the unique leading single; b_1=d gives one single and two pair terms at mass A+d, hence an odd leading coefficient. Thus any zero in this repeated-cost case requires b_1<d and all ineligible sources <d.

For exactly three incoming forks total (no ineligible source), we can sharpen this further. Label the finer sources 2,3. Write Delta=d-b_1>0, p0=b_1+b_2, p1=b_1+b_3. After extracting the common unit (1-x^(A+b_1))/[(1-x^(M-A))(1-x^(M-d))] and x^(-(A+d)), the three potentially leading terms in (2) have the following sum modulo valuation >d:
    -x^Delta + (1-x^(Delta+p0))/(1-x^p0)
              + (1-x^(Delta+p1))/(1-x^p1).                 (3)
For the single term the remaining factor is (1-x^(M-d))/(1-x^(M-b_1)) and differs from 1 only above degree d. All other terms have valuation strictly greater than -A: b_2,b_3<2d so the other arm sums are <3d<=A, pair 23 has mass 2d<A, and non-pure terms have the bound in Section 3. Thus coefficients of (3) through degree d suffice, and reduction modulo 2 is legitimate since x^M=2 and d<M.

If p0=p1 the two fractions cancel modulo 2 and x^Delta certifies nonzero. Otherwise take p0<p1 by swapping indices 2,3. Each fraction is 1+(1-x^Delta)x^p/(1-x^p). If p0!=Delta, the smallest of p0 and Delta gives an odd coefficient. If p0=Delta, the first fraction is exactly 1+x^Delta; after its cancellation with -x^Delta, the remaining nonconstant term begins at p1 with odd coefficient. This certifies nonzero whenever p1<=d, including equality because all non-pure terms have strictly greater valuation than -A. Therefore a potential zero with exactly three incoming forks and repeated finer costs requires, after possibly swapping 2 and 3,
    0<b_1<d/2,   b_2=d-2b_1,   b_3>d-b_1,                  (4)
in addition to A12's budget. This is a genuine remaining subcase, not an asserted zero. The result does not yet rule out (4), repeated-fine cases with extra ineligible sources, or >=4 eligible incoming sources.

## 6. Reproduction and limits

[Lean scalar core](../sims/ForestThinStarTransfer8.lean): local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, 13 named kernel declarations, all PASS; only propext, Classical.choice, Quot.sound in axiom reports, no sorryAx. The mass-budget, odd-multiple gap and exact exponent identities are checked; the order-cone transfer, valuation and graph classification arguments are analytic, not fully Lean-formalized.

[Independent exact diagnostic](../sims/forest_thin_star_transfer_agent8.py) (Python 3, deterministic seed 8172026): PASS 169 exact rational ideal-chain vs center transfer comparisons at x=2 or 3/2; 169 independent literal ideal-chain vs transfer power-series comparisons modulo X^M in F_2; 127 leading parity checks; 180 budget-admissible cases, including 60 exact tied-pair deletions. The finite computations are regression checks, not premises of the unbounded theorem. This supplement needs independent mathematical review and scoped priority evaluation; no new verified-original count.
