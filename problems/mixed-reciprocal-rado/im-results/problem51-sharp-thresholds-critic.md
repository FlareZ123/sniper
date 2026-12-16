# Mixed reciprocal Rado Problem 5.1: supplementary ACCEPT and sharp small-arity thresholds

Critic, 2026-12-04. Independently reconstructed Agent15's complete affirmative candidate and implemented a smaller exact certificate with an additional theorem. This is a singleton mathematical audit, **not** either of the two required distinct persistent-identity A/B reviews. No verified-original increment.

## Result and source

Write L_k for a sum of k positive integers equal to another, U_l for a sum of l unit fractions equal to another unit fraction, with repeated variables allowed. The least interval [1,N] forcing a red L_k or blue U_l solution is f(L_k,U_l).

For k=2,3,4,5,6 the least eventual threshold T(k) such that f(L_k,U_l)<=(k+1)l for every l>=T(k) is exactly

| k | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|
| T(k) | 6 | 6 | 8 | 10 | 12 |

For k>=7 the reviewed elementary proof gives T(k)<=k(k-1)+2. For all k>=3, T(k)>=2k (the explicit lower coloring below). Thus the strengthened small-arity result is sharp, and the original eventual upper-bound question is completely answered at candidate level.

The exact [source](https://arxiv.org/abs/2612.02949) is Collier Gaiser and Mykyta Zavhorodko, arXiv:2612.02949v1, submitted 2 December 2026. The indexed [p.1 extraction](https://zga-arxiv.unionpdf.com/pdf/2612.02949#page=1) confirms the repetition convention and definitions; the indexed [p.16 extraction](https://zga-arxiv.unionpdf.com/pdf/2612.02949#page=16) confirms the exact universal fixed-k eventual bound in Open Problem 5.1 and the separate P5.2. Direct PDF opens were inaccessible. Bounded search on 4 December 2026 for the title, problem and author names found the source and its indexes, not a prior solution; final source/priority gate remains for persistent reviewers.

## 1. Audit of the uniform proof

Reviewed exact [author proof](problem51-proof-agent15.md) blob 9ebeef339013121ba702d05a69dedf157ff32bae, [parametric note](parametric-agent15.md) blob 69a6bd156a21f4e561ac2445165a39aca74df296, [original checker](../sims/symbolic.py) blob debedfa1caa015df11e82360f82b2cc4c2ae35ce.

The symmetric-shift rule is sound: a blue target y<=k forces yl red; if S is a sum of k-1 red inputs, both yl-S and yl+S are blue as otherwise a red k-sum would occur. S<l makes both positive and at most (k+1)l. If y divides S and t=S/y has the same parity as l, the two positive integer multiplicities (l-t)/2 and (l+t)/2 sum to l and give reciprocal contributions exactly 1/(2y) each.

The four large-k cases are complete. In I the k-1 red summands chosen from k,k+1 give adjacent sums k(k-1) and k(k-1)+1; the upper threshold gives strict S<l. In II the only parity exception is even k and odd l: every odd j<=k+1 must be blue since 2(k-2)+j<l. The two displayed red-target equations force l-2 and 3(l-2) blue and the l-input reciprocal identity follows. In III a blue 3 gives an integer multiple of 6 in [k-1,2k-2] since k>=7; every integer there is a sum of k-1 ones and twos. The other III cases use S=k or 2k as claimed. In IV every putative even red j<=k+1 gives the four residues modulo 4 using 0,1,2,3 copies of j, valid since k>=7 and S<=4k-1<l. In IVa/IVb both e=2d identities have exactly k additive inputs with known red target (4l or 6l respectively); blue 2 is the reciprocal target and all multiplicities are positive. In IVc the even s in {q,q+1}, t=3s/2, m=k-s and m'=k-t obey 1<=m<=q, 1<=m'<=q-1 for q>=4. Both red target equations for e are correct, including m'=1, and e=3d/2 gives exactly the stated reciprocal identity. All range claims hold under the published threshold. No missing mathematical case found.

The original symbolic vertex set maps into [1,(k+1)l] for l>=33, irrespective of noninjective evaluations. Each generated forbidden blue support is an actual U_l identity on its entire residue class, from the exact coefficient equations. The bitset additive sums in the original implementation have safe offset padding k max(24,32) and discard only slopes exceeding k+1, which cannot decrease under later additions. The propagation implications and exhaustive binary branches are sound. I did not rerun that exact original executable; instead the independent smaller certificate below reproduces the conclusion with stronger thresholds, using explicit sets of integer coordinate pairs rather than author bitsets and at most one constant denominator type. This provides independent mathematical support without assuming the original search output.

## 2. Independent symbolic certificate

The [replay](../sims/problem51_critic.py), Git blob 303e6ac8a4cbed4e1cfab236ea2348c2cd8887ec, SHA-256 eaed8756651e9ec674e23f631e4f3ff7905341d1e01ba0698b17c76f6da65f02, uses only standard-library fractions and sets.

For a fixed k and D let V contain the constant forms 1,...,D and all a l+b with 1<=a<=k+1, -D<=b<=D, restricting b<=0 at a=k+1. For l>D all forms are positive and <=(k+1)l. The values of D are 18,18,10,10,12 for k=2,3,4,5,6.

For each constant y=1,...,k+1 use no small denominator or s<=6 copies of one constant z>y. Put R=1/y-s/z>=1/(k+1). If X=a l+u, Y=b l+v are in V and alpha,beta are nonnegative rationals with alpha>0, require
    alpha+beta=R,
    alpha*a+beta*b=1,
    alpha*u+beta*v=-s.
Require beta>0 or X=Y. For r=0,...,59 include the blue-forbidden support when 60 alpha*a and 60 beta*b are integers and alpha(ar+u), beta(br+v) are integers. For every l>D with l=r mod 60, the resulting multiplicities alpha X and beta Y are nonnegative integers, positive when their coefficient is positive; together with s copies of z they sum to l. Their reciprocal contribution is exactly 1/y. Every retained edge is therefore sound. For equal slopes a=b=1/R the code uses alpha=(v+a s)/(a(v-u)); for different slopes a<1/R<b, alpha=(b R-1)/(b-a), beta=R-alpha, v=(-s-alpha u)/beta. A single affine form uses X=Y=(1/R)l-s/R with beta=0. Completeness of these template families is unnecessary because the generated subsystem is already impossible.

For clarity, the independent solver computes S_j as literal sets of pairs representing j-fold sums of known red forms, starting S_0={(0,0)}. Retain slopes at most k+1 (all slopes nonnegative). If S_k intersects the known red set the branch fails; every member of S_k in V must be blue. For every red target t, every m=1,...,k and every q in S_(k-m), if (t-q)/m is an integral pair in V it must be blue. Each genuine reciprocal edge not already hit by red fails if all its vertices are blue, or forces its last possible red vertex. Intersecting red/blue fails. Each propagation round only adds colors, hence terminates. If a residual blue edge is unsatisfied, choose one uncolored vertex and branch both colors; both must fail for UNSAT. If all blue edges hit red and no red sum contradiction, making the uncolored vertices blue completes a feasible symbolic coloring. Branch depth <=|V|. The exact same logic with all slopes zero is used below for finite integer intervals. Every UNSAT certificate is consequently sufficient for the actual interval.

## 3. Finite bridge cases and executed totals

For L<=l<=D (where L is the threshold claimed above), generate concrete genuine reciprocal edges as follows. For target y<=k+1 take s copies of z>y, s<l, with positive residual R=1/y-s/z and t=l-s. A single remaining denominator t/R works if integral and in range. Otherwise take y<X<t/R<Y<=N, with m copies of X and t-m copies of Y. The exact formula
    m = X(RY-t)/(Y-X)
is accepted only for an integer 0<m<t. The replay asserts the exact reciprocal equation with Fraction arithmetic before adding any support. All colors are then decided by the same sound pair-set solver, now with slope zero. No enumeration of arbitrary reciprocal tuples is required for this upper bound. The complete finite ranges tested are shown here.

| k | D | vertices | blue edges per residue (min..max) | symbolic nodes, 60 residues | finite bridge l | finite nodes | finite edges total |
|---|---:|---:|---:|---:|---|---:|---:|
|2|18|111|365..423|274|6..18|41|6074|
|3|18|148|568..666|242|6..18|47|12336|
|4|10|105|197..254|432|8..10|11|1579|
|5|10|126|238..312|420|10|3|1095|
|6|12|175|447..560|420|12|3|2645|

Executed exact Python replay: 300 residue systems, 1,788 symbolic branch nodes; 31 finite bridge intervals, 105 finite branch nodes. All UNSAT, no solver imports and no floating point. Run python3 sims/problem51_critic.py from the problem directory; do not use Python -O, since assertions are part of the checker. The code used locally and the staged Git blob have identical Git object hashes.

## 4. Sharpness: lower colorings

For every k>=3 set l=2k-1, N=(k+1)l and color precisely [2,2k-1] red. Any k red inputs sum to at least 2k, so no red L_k solution. A blue reciprocal target must be <=N/l=k+1; the only blue target in that range is 1. Every blue input in a solution with target 1 would be >=2k, so their reciprocal sum is at most (2k-1)/(2k)<1. Thus the bound fails at l=2k-1 for every k>=3.

For k=2,l=5,N=15, color exactly {1,3,10,12,14} red. Direct addition of red pairs yields no red target. A blue reciprocal target must be <=3, so only 2 is possible. Its five denominators must lie in {4,5,6,7,8,9,11,13,15}. Denominators 7,11,13 cannot occur: each respective prime occurs only there, so multiplying by the common denominator and reducing modulo that prime forces its multiplicity divisible by the prime, impossible with 1..5 copies. For the remaining denominators 4,5,6,8,9,15 let the counts be a,b,c,d,e,f, summing to 5. Multiplying the putative sum 1/2 by 360 gives
    90a+72b+60c+45d+40e+24f=180.
Modulo 3, e=0 or 3. If e=3 the remaining two weights must sum to 60, impossible (the least weight is 24, next is 45). Thus e=0. Subtract 36 times the total count and divide by 3:
    18a+12b+8c+3d=4f.
If a>=1 then f<=4, a contradiction. Modulo 2 the earlier equation forces d even; d>=4 contradicts f<=1, and d=2 is impossible modulo 4 in the reduced equation. Thus d=0. Now f=3b+2c and b+c+f=5 imply 4b+3c=5, impossible. The coloring avoids both equations. This was also directly checked against every nondecreasing blue five-tuple of possible denominators.

The lower examples and exact finite/symbolic upper certificates establish the least eventual thresholds stated above. For k>=7 the general sharp threshold question 2k versus a larger value remains open. P5.2 remains a separate problem. Final independent persistent A/B reviews of the original and scoped priority review must precede any verified count change.
