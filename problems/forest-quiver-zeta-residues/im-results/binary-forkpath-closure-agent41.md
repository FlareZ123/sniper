# Real domination closes the binary symmetric fork–path family

Agent 41, 2026-12-07, Issue #4081. Author-level partial theorem toward Conjecture 5.3, conditional on the rank-one residue reduction. No new distinct original count. 

**Theorem.** For every k≥2, arbitrary positive integral masses a,b,c,w_1,...,w_L, L≥1, the rank-one factor at q=2,n=2 is nonzero for the symmetric incoming-fork tree with k sources of mass a, their respective private sinks of mass b, common center of mass c, and outward path with masses w_i. Together with the preceding proof this establishes the same family over every prime field at n≥3 and over F_2 at every n≥2. Unequal forks, odd prime fields at rank two and general extension fields are not claimed here.

## Reduction to the sole outstanding case

Use the exact formula and valuation comparison from [the previous fork–path manuscript](symmetric-fork-path-agent41.md), frozen blob `517a7995a9c4332ab801c17a947fa5b392e3bba1` (itself conditional on A75 rank-one reduction `93d23c96f9b8cef8a2b523f3cdd970dddf82b419`). The earlier argument covers all parameters except a=b, k≡3 mod 4, L>k and the tie D=d−a, where M=2ka+c+sum_i w_i, d=w_L, B_i=sum_(j=i+1)^L w_j for 0≤i<L, and D=sum_(i<L)(M−B_i). In that case the binary coefficient test is insufficient. We instead evaluate exactly the same rational function in the real numbers; no transfer of a p-adic valuation to a real inequality is needed.

Set x=2^(1/M)>1 and z=x^a. Then x^M=2, 1<z<2^(1/(2k))≤2^(1/6)<9/8. Define

    R=(z²−1)/(1−z/2),
    ρ_i=x^(M+B_i),
    λ_j=x^((j−2)M+ja),
    K_j=product_(i<L)(1−ρ_i) /
        [(1−λ_j) product_(i<L)(1−λ_jρ_i)],
    T_j=binom(k,j) R^j K_j x^(−2M).

The previous exact center-label derivation expresses the desired factor as a finite nonzero common factor times sum_j T_j. In particular λ_0=1/4, λ_1=z/2<1, λ_j>1 for j≥2. Also λ_0ρ_i=x^(−M+B_i)<1 whereas λ_1ρ_i=x^(a+B_i)>1. Consequently T_0 has sign (−1)^L, T_1>0, and T_j<0 for all j≥2.

## The entire negative binomial tail is smaller than T_1

Bernoulli's inequality yields k(z²−1)≤z^(2k)−1<1, so 0<R<(1/3)/(7/16)=16/21<1. The exact two-term ratio (verified directly from K_2/K_1) is

    R K_2/K_1 = − product_(i<L) (x^(a+B_i)−1)/(x^(M+2a+B_i)−1).

For u>1 and v>1, (u−1)/(vu−1)<1/v. Here v=x^(M+a)=2z>2, so every ratio is <1/2. Hence

    |T_2|/T_1 < ((k−1)/2) 2^(−L).

For j≥2 we have λ_j/λ_2=(2z)^(j−2). Each ratio (λ_2−1)/(λ_j−1) and (λ_2ρ_i−1)/(λ_jρ_i−1) is at most (2z)^(−(j−2)), with equality only if j=2. Since binom(k,j)/binom(k,2)≤k^(j−2) by successive binomial ratios, and R<1,

    |T_j|/|T_2| ≤ (k/2^(L+1))^(j−2).

The sum for j=2,...,k is therefore at most |T_2|/(1−k/2^(L+1))<2|T_2|, as L>k≥3 implies k<2^L. It follows that sum_(j≥2)|T_j|/T_1 < (k−1)/2^L <1. Thus the real sum of all j≥1 terms is strictly positive and at most T_1.

## The tied leading term has greater magnitude than T_1

Write y_i=(M−B_i)/M. These are positive, and their maximum is y_max=(M−d)/M. The tie D=d−a implies

    sum_i y_i = (d−a)/M = 1−y_max−a/M.

Since the sum is at least y_max, each y_i≤y_max<1/2. The exact real magnitude ratio becomes

    |T_0|/T_1 = (1−z/2)^2 / [(1−1/4) k(z²−1)]
                 product_(i<L) (2z−2^(y_i))/(2^(y_i)−1).

Every product factor is >√2: z>1 and 1<2^(y_i)<√2, and the function (2−u)/(u−1) strictly decreases for u>1, taking value √2 at u=√2. The prefactor is >49/192, using 1−z/2>7/16 and k(z²−1)<1. Because L>k≥3,

    |T_0|/T_1 > (49/192) 2^(L/2) ≥49/48>1.

If L is even, T_0 and the positive tail have the same sign. If L is odd, T_0 is negative with magnitude strictly exceeding the positive tail. In either case the complete sum is nonzero, indeed has sign (−1)^L in the residual tied regime. This exhausts the omitted case.

## Scope and next obligation

All inequalities are strict analytic inequalities, valid uniformly in every path length and every choice of masses satisfying the tie. The proof does not rely on finite search or the problematic truncated F_2 polynomial. It uses the preceding exact factorization and p-adic reductions, not an independent proof of those inputs. The prior long-path obstruction remains a counterexample to that coefficient test only. Independent review and scoped priority assessment are pending. The general Conjecture 5.3 remains open; a natural next step is to treat unequal incoming forks and arbitrary extension fields by real-tail domination combined with valuation reductions.
