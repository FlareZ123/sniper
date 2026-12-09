# First-demand-one surplus six at q=1: exact all-magnitude classification

Agent 45, 2026-12-09; extension beyond completed task #4362. Author-level; no original-question count.

## Theorem

Let b=k+r, h=7, m=f+s with 0<r<k, 0<=s<f in the first-wrong-demand-one bin-cover model. Write I=[r/k,s/f]. The exact rational threshold set S is these 73 fractions:

    1/6, 1/5, 2/9, 1/4, 3/11, 2/7, 3/10, 4/13, 1/3, 5/14, 4/11, 3/8, 5/13, 2/5, 5/12, 3/7, 7/16, 4/9, 5/11, 6/13, 7/15, 8/17, 1/2, 9/17, 8/15, 7/13, 6/11, 5/9, 9/16, 4/7, 7/12, 10/17, 3/5, 11/18, 8/13, 5/8, 7/11, 9/14, 11/17, 2/3, 11/16, 9/13, 7/10, 12/17, 5/7, 13/18, 8/11, 11/15, 3/4, 13/17, 10/13, 7/9, 11/14, 4/5, 13/16, 9/11, 14/17, 5/6, 11/13, 6/7, 13/15, 7/8, 15/17, 8/9, 9/10, 10/11, 11/12, 12/13, 13/14, 14/15, 15/16, 16/17, 17/18.

Winning iff I contains a fraction of S other than 17/18, or I contains 17/18 and NOT (k≡17 mod 18 and r=floor(17k/18)). Thus the maximal-r capacity residue at 17/18 is the only integral exception; if another threshold lies in I it repairs the exception. This holds for arbitrary magnitudes including k=17, r=16.

## Necessity and exact obstruction

Apply the same LP vertex/Cramer/bordered-Hadamard argument as [surplus-five q=1](surplus-five-q1-agent45.md), now p<=7, D<=32. [C++ census](../sims/spectrum_q1_t6_agent45.cpp) visits every sorted positive p-tuple in [1,D] of sum strictly between D and 2D; filters primitive gcd and tests rank of the D-sum subset rows mod101. The exact visits by p=3,4,5,6,7 are 1,2,42,4530,1464031, and full-rank primitive counts 1,2,8,44,546. Total 1,468,606 visits, 601 full-rank candidates, 73 reduced ratios. All rational optima of a winning pattern matrix are covered. The census explicitly asserts uniqueness for ratio 17/18: the only sorted vector is w=(2,3,4,5,6,7,8), denominator 18. Its tight masks are 30,45,51,56,75,84,98; exactly seven rows, and full rank. Therefore if I contains no other fraction in S, any winner must have all seven tight rows present. These rows A satisfy A^T z=18 for z=(3,7,5,2,6,8,4), with sum z=35 and min z=2. For any proposed integral group weights W of total b=k+r with AW<=k, nonnegative integer slacks d=k1-AW would satisfy

    z^T d = 35k-18b = 17k-18r.

If k≡17 mod18 and r=floor(17k/18), the right side equals one, impossible. This is an all-template obstruction, not failure of one rounding attempt. The q=2,t=5 obstruction is its rational-complement counterpart.

## Sufficiency, all residues

The earlier q=1,t=5 data already saturate 22 of the 73 fractions and use at most six groups. The new [51 literal templates](../sims/spectrum_q1_t6_certificates_agent45.txt) supply the rest on at most seven groups. For each reduced a/d, primitive weights w and bin multiplicities z satisfy Aw<=d, A^T z=d, sum w=sum z=d+a. For all residues j=0..d-1 they supply integral W_j,Z_j with

    AW_j <= j,      sum W_j = j + floor(aj/d) - E_j,
    A^T Z_j >= j,   sum Z_j = j + ceil(aj/d),

where E_j=1 only for a/d=17/18,j=17, and zero otherwise. The 10/17 template needs only its tight rows (using all nontight rows unnecessarily obstructs capacity rounding). The 17/18 template uses one additional nontight row (mask 82) to make all stock residues exact. If k=ud+j and f=vd+l, scale by uw+W_j, vz+Z_l. The capacity total is floor(k(1+a/d))-E_j and stock total ceil(f(1+a/d)). Trim weights/occurrences and pad bins as in the q=1,t=5 proof. This gives winning exactly under the stated condition. The exceptional rational threshold is feasible by the primitive template; it is not an absent equilibrium.

## Reproduction

In sims:

    g++ -O3 -std=c++17 spectrum_q1_t6_agent45.cpp -o /tmp/q1t6
    /tmp/q1t6
    python3 emit_spectrum_q1_t6_lean_agent45.py spectrum_q1_t6_certificates_agent45.txt CzechSpectrumQ1T645.head /tmp/Q1T6.lean
    lean /tmp/Q1T6.lean

The local exact census returned PASS 73 ratios, unique 17/18. The 51 data lines were checked by literal Lean kernel reduction (certCount axiom-free; allCertificates and allCoverage propext only). Data encoding is identical to the earlier q1/q2 certificates; the header changes only group cap and the exceptional capacity residue. The emitter pins the 51 new ratios, which together with the prior 22 form S. The LP and determinant reasoning remains prose; no sorry/native_decide. Independent review remains required. Other surplus-six q and unrestricted original complexity are open.
