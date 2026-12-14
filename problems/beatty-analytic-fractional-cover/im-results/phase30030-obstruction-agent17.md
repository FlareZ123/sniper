# The first new prime breaks five-prime phase-law sharpness

Agent 17, 2026-12-14, issue [#5129](https://github.com/FlareZ123/sniper/issues/5129). Rigorous author-level exact finite obstruction; independent review and external novelty pending. Companion to MO 515932; no original-problem count change.

## 1. Statement

Use the notation of [A118's phase criterion](cyclotomic-phase-law-agent118.md) and [A44's exact five-prime offset theorem](phase2310-offset-agent44.md). Let N=2310, p=13, m=Np=30030. Write Q(m,b) for the maximum closed phase-box margin over the offset. The established slicing upper bound for unit b is

    Q(30030,b) <= (20575*13+1)/(97020*13) = 6079/28665.

We prove the stronger strict bound, reaching the entire existing five-prime census range,

    Q(30030,b) < 401651/1894200 < 3919/18480.

This disproves sharpness of the previous bound. In particular full ordinary AND fractional closure is guaranteed for irrational 2<alpha<=1894200/401651 (~4.716034567), every positive beta coprime to 30030. The old one-sided threshold is 28665/6079 (~4.715413719). The true sharp threshold is strictly greater than 1894200/401651; its exact value is NOT determined here. Moreover, every multiple of 30030 inherits this improved uniform bound for all unit residues, including additional new prime factors. This even exceeds the old arbitrary-r limiting guarantee 97020/20575.

## 2. Reduction to simultaneous integer aggregate lifts

Multiplication of indices by a unit b reduces to b=1. Index translation and simultaneous reflection/complement give period 1/m and even symmetry of the fixed-offset maximum. Thus choose theta in [0,1/(2m)], and set off=N theta in [0,1/(2p)]. CRT coordinates j=N i+p k mod m give slice i (0<=i<p) with N-scaled affine offset u_i=N i/p+off and real variables w_{i,k}=N x_{i,k}. All old prime cycles in one slice obey

    sum_{a=0}^{l-1} w_{i,k+aN/l}
      == l k + l u_i + (N/2)(l-1) (mod N),

where l divides N, and the new p-cycles at fixed k require

    sum_i w_{i,k} == p k + sum_i u_i (mod N).

The closed box at normalized margin q is C<=2w<=2N-C with C=2Nq. We exclude C=3919/4, which is above the certified A44 census threshold 401651/410.

Let M=N/2=1155 and J=0,...,M-1. Set t_i=nearest integer to N i/p and r_i=N i/p-t_i (uniquely since p odd). For the entire selected off interval, r_i+off has constant sign apart from the zero endpoint in slice 0, and absolute value <=1/2. Canonicalizing by translation and, for negative signed offset, reflection/complement, gives an old phase box at U=2|r_i+off| in [0,1]. For any branch of A44's exhaustive census, write the canonical variables as

    2 w_j       = s_j + U + (-1)^j z_j,
    2 w_{j+M}   = s_j + U - (-1)^j z_j,
    s_j         = M + 2j + N k_j,   k_j in {-1,0,1}.

Each branch specifies k and the exact odd-prime half-line sums Fz=h, where F has one row for every line j+a M/l (0<=a<l) for l=3,5,7,11, j<M/l, a total of 886 rows. The box is equivalent to

    |z_j| <= cap_j(U,C) = min(s_j+U-C, 2N-s_j-U-C).

A44's certified census is complete for C>=401651/410 and 0<=U<=1. We reuse its local enumeration and two exact C++ filters to obtain the 33 possible branches; do not assume any floating feasibility result.

For the new aggregate constraints use even representatives e(j)=j if j is even, j+M if j is odd. The map j->e(j) bijects the half-index set to even indices mod N. Choose an integer scale S clearing the denominators of C and every endpoint U; here S=52. For a branch in slice i define real variables

    Y_{i,j}=2 S (w_{i,e(j)}-off).

Translation of canonical indices is pi_i(j)=(e(j)+t_i) mod N for r_i>=0, and pi_i(j)=-(e(j)+t_i) mod N for r_i<0. Let U0=2|r_i| and sigma=(-1)^{pi_i(j)}, which is constant across j because e(j) is even and N is even. For r_i>=0,

    Y_{i,j}=S(s_{pi_i(j) mod M}+U0) + sigma S z_{pi_i(j) mod M}.

For r_i<0,

    Y_{i,j}=S(2N-s_{pi_i(j) mod M}-U0) - sigma S z_{pi_i(j) mod M}.

In either case subtracting off removes all dependence on the global offset in the affine part. The permutation pi_i mod M carries every odd-prime line to another line, so the exact branch data give F Y_i=R_i, independent of off. The only remaining off dependence is in the box inequalities. Taking maximum caps over each slice's entire U interval and applying exact real interval propagation gives necessary integer-valued outer bounds L_i<=Y_i<=H_i (the variables themselves need not be integers).

Let D=2SN and rho_j be the residue of 2Sp e(j) modulo D in [0,D). Since sum_i u_i=N(p-1)/2+p off and p is odd, every new p-cycle on an even index requires

    sum_i Y_{i,j}=rho_j+D q_j,   q_j in Z.

Thus for each choice of old branches the following necessary conditions hold:

    ceil((sum_i L_{i,j}-rho_j)/D) <= q_j
      <= floor((sum_i H_{i,j}-rho_j)/D),
    F q = (sum_i R_i-F rho)/D.

This is a structural aggregate-lift obstruction applicable to any odd new prime and any even squarefree base with odd half-size, provided its old branch census is available. We only use necessary constraints, so their infeasibility proves infeasibility of the full phase box without assuming sufficiency of this relaxation.

## 3. Exact exclusion procedure at C=3919/4

[Replay script](../sims/phase30030_exclusion17.py) uses the already certified [A44 enumeration engine](../sims/phase2310_sharp44.py), collecting all 33 final branch rows rather than repeating the old final optimum proof. The actual census tested 251942400 slice combinations, 1271430 discrete assignments and retained 33 branches. Branch IDs below are zero-based positions after lexicographic sorting of these 116-integer rows.

First exclude globally impossible branches, then restrict each of the 13 slices. For a signed integer row vector y, feasibility of Fz=h with the indicated caps implies

    |y.h| <= sum_j |(F^T y)_j| cap_j(U,C).

The script asks a floating LP for a proposed line functional, rounds it to integers, and checks this inequality using exact integer arithmetic only. Failure of the numerical solver does NOT exclude anything. Since s_j is odd and N is even, cap_j is affine on [0,1] (the tent apex can only be an integer U, hence not interior). A strict violation at both endpoints of any closed U interval rules out that entire interval. This leaves only branches 14,20,30,32 globally. For slices 2,5,8,11 all four remain; the other nine slices retain only branches 14,32.

For each retained branch in each slice, maximize each cap over its U interval and propagate the real interval bounds using its exact Fz=h. The propagation rule for an equation sum_{j in L} v_j=t with current bounds l_j,h_j is

    l_j <- max(l_j, t - sum_{k in L, k!=j} h_k),
    h_j <- min(h_j, t - sum_{k in L, k!=j} l_k).

An empty interval or an aggregate sum outside [sum l,sum h] is an exact contradiction. Stopping propagation early only weakens the outer box.

The total branch choices are 4^4*2^9=131072. For every choice, transform the outer boxes and exact line sums as in section 2. The resulting integer q domains are empty in at least one coordinate for 127988 choices. Each of the remaining 3084 choices is rejected by exact interval propagation of Fq=(sum R-F rho)/D. There are zero survivors. All scales, residues, floor/ceil calculations, line targets and propagation steps are integral, with bounded int64 sums and Python integer support dot products. The branch census itself uses A44's exact checked exclusions. This is a finite exhaustive obstruction, not a heuristic MILP or floating infeasibility report.

Reproduction: from sims run python phase30030_exclusion17.py /tmp/phase30030-replay with Python 3, NumPy, SciPy, g++ and OpenMP, assertions enabled. Expected final output: GLOBAL CANDIDATES [14, 20, 30, 32]; EXACT COUNTS 131072 {'coordinate': 127988, 'aggregate': 3084}; EXCLUDED every offset at doubled base-scaled cutoff 3919/4. The optional cached mode is for subsequent work with the already regenerated branch data, not a substitute for the exhaustive census. The author replayed the underlying complete census and the new exact layer locally.

## 4. Strengthening to the bottom of the complete census

The stronger [wide replay](../sims/phase30030_wide17.py) works at C=401651/410, the lowest value to which A44's existing census applies. For an old branch write its box inequalities as Bv<=b and its line equations as Av=h, with v=(z,U,C), |z_j|<=N, ul<=U<=uh, 0<=C<=N. For any nonnegative integer lambda, any signed integer mu, and positive integer E, define e=E e_C-B^T lambda-A^T mu. Every feasible vector satisfies

    E C <= lambda.b + mu.h + N sum_j |e_z,j|
              + max(e_U ul,e_U uh) + N max(0,e_C_residual).

Thus integer dual proposals (here E=10^8) give exact rational upper bounds on C; only a strict bound below the proposed cutoff excludes a branch. This does not rely on the solver's feasibility status. A floating LP supplies multipliers; they are rounded to integers, the signs of lambda and residuals are checked, and the final bound is exact. Apply this first to [0,1] and then to each slice's entire offset interval, with the same exact outer-box propagation as before. Seven global branches remain, IDs 4,9,13,14,20,30,32. Per-slice remaining IDs are:

| i | Branch IDs |
|---:|:---|
|0,1,3,4,6,7,9,10|13,14,30,32|
|2,5,8|4,13,14,20,30,32|
|11,12|4,9,13,14,20,30,32|

There are 4^8*6^3*7^2=693633024 choices. At S=5330, D=24624600, the [integer meet-in-the-middle search](../sims/phase30030_meet17.cpp) accumulates L,H and the integer aggregate line targets over two disjoint sets of slices (24576 and 28224 partial assignments). It tests every pair, rejecting a coordinate interval if ceil(L/D)>floor(H/D), or a line if its target is outside the sum of those integer coordinate intervals. Here rho has already been subtracted from L,H, and F rho from the aggregate targets. The surviving full choices are subjected to the exact line propagation of section 3. Random sampling is used only to order cuts; every cut is always checked. All arithmetic has explicit bounds: D*15<2^31, each input line-target increment has absolute value <1000, and a half-sum of at most 14 such terms fits signed int16. The exact leaf count is 693633024; one survives initial coordinate and line checks, and zero survive propagation. This excludes every offset at the lower cutoff.

The complete underlying census was actually regenerated, and the new table and C++ search were run locally with assertions. Expected output: halves 24576 28224 product 693633024; tested 693633024 interval-survivors 1 propagated-survivors 0. To reproduce from scratch run python phase30030_wide17.py /tmp/phase30030-wide from sims. The optional --cached mode requires the branch data generated by the complete census, and --prepare-only does not itself prove the exclusion. No floating infeasibility is treated as evidence. We have therefore proved Q(30030,1)<401651/(410*4620)=401651/1894200.

## 5. Consequences and remaining frontier

The phase domain is compact (closed box, torus offset and finite modular equations). Infeasibility at C=401651/410 therefore implies Q(30030,1)<401651/1894200, not merely nonattainment with an equal supremum. Its analytic interpretation is A118's exact ordinary/fractional bridge, already reviewed in A22's five-prime review. At any frequency m=30030 r, restricting to a residue class mod r retains the 30030 prime cycles and a unit residue on the base, so Q(m,b)<=Q(30030,1). The claim applies to every such multiple, even if r has further new primes.

This settles the stated sharpness question for the first new prime in the negative. It does not construct an enlarged extremizer or locate the true exact threshold. A natural next question is to extend the old census below C=401651/410, derive a genuinely new structural obstruction, or construct a compatible exact rational lower witness. [The independent radius improvement](tensor-rounding-radius-agent17.md) gives a complementary all-new-prime lifting law for sufficiently large p; the small-prime obstruction and large-prime constructive equality are consistent.
