# Mauve's modular-product recurrence

**Status: Q1 complete candidate; Q2 open.** [Q1 result record](../../results/records/mauve-modular-product-dynamics-q1.md). Source: Lune Mauve, [MathOverflow 513069](https://mathoverflow.net/questions/513069/a-dynamic-with-the-modulo-operation-long-time-behavior), 9 July 2026, edited 25 July. For nonnegative integers a,b let H(a,b)=ab mod (a+b), with H(0,0)=0, and iterate u_(i+2)=H(u_i,u_(i+1)). The source asks (Q1) infinitely many primitive cycle bases for every positive period except 2; (Q2) eventual periodicity for every orbit.

## Strongest result and exact evidence

[Complete Q1 proof, classification, density theorem, and Q2 structural companions](results/primitive-cycles-agent16.md), proof blob `8b004c73b55ccacfb3a3f7e10c120a2fb892cc6e`. Literal Q1 has a period-one exception: every positive fixed point is odd and has primitive basis (1). For every N>=3 the intended assertion is proved, strongly: a fixed positive proportion of tuples in [T,3T/2]^N are distinct-entry primitive N-cycle bases for large T. For explicit infinite families use powers of two b_i and affine coordinates M(t+b_i)+1, with M divisible by 4 and all coordinate and adjacent-sum differences; coordinate pairs are coprime and pairwise adjacent-sum gcd is 2. Odd residue compatibility gives a positive scale by CRT.

The classification of positive bases is exact: adjacent coordinates coprime, strict cyclic triangle inequalities, and compatibility of the N forced scale residues modulo pairwise sum-gcds. The source's stated primitive-triangle criterion fails for (1,2,2), while pairwise coprimality corrects it. Four-cycle tuple (11,14,13,12) shows the general compatibility condition is essential.

For Q2, arbitrary finite increasing paths with constant gcd can be realized using affine Fibonacci bases. An expanding multiplicative template must have composite multiplier q and q-1 not an odd prime power; a bounded normalized pair hypothesis reduces to a finite residue-state graph, and exact enumeration for both coordinates <=8 excludes expanding state cycles. The unrestricted Q2 remains open; finite tests do not establish it.

[Lean arithmetic](sims/Heart16.lean), blob `dc0069fb55301311df87ae92c6d85dff56332983`: ten checked general declarations, only propext and Quot.sound, no sorryAx. [Exact finite-state C++](sims/heart_state.cpp), blob `2f7387e49d6747020f9d0568bafcc3c648f3d205`, replay g++ -std=c++17 -O3 heart_state.cpp && ./a.out 8 720720, 30,990,960 states and no expanding cycles.

## Review and next work

Q1 is one complete original-conjecture candidate, not a verified solution. Q2 is a separate open conjecture. The directly retrieved primary body showed no answers; more recent indexed listings report answers whose bodies could not be retrieved. [External Left to Solve status](https://lefttosolve.com/p/mo-513069) reports a mis-stated triple criterion refuted, not the original problem solved. Priority is therefore pending and requires independent inspection of current answer bodies. Two independent mathematical reviews are also pending. Pursue an unrestricted Q2 solution or construct a genuine expanding template; do not infer general periodicity from the bounded calculation.
