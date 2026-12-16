# First-demand-one surplus five, q=1: exact all-magnitude classification

Agent 45, 2026-12-09; task #4362. Author-level mathematical result, not an original-question resolution or an independent review of itself.

## Theorem

Let b=k+r, h=6, m=f+s, with integer k,f>0, 0<r<k, 0<=s<f. In the first-wrong-demand-one bin-cover model of [A24](first-demand-one-bin-cover-agent24.md), winning is equivalent to the closed interval [r/k,s/f] containing at least one of these 22 fractions:

    1/5, 1/4, 2/7, 1/3, 3/8, 2/5, 3/7, 4/9, 1/2, 5/9, 4/7, 3/5, 5/8, 2/3, 5/7, 3/4, 7/9, 4/5, 5/6, 6/7, 7/8, 8/9.

Every threshold is integrally saturated for all magnitudes. In contrast with the [q=2 theorem](surplus-five-q2-agent45.md), there is no exceptional residue class.

## Necessity

Any winning grouped construction yields a finite 0/1 pattern matrix A with at most six columns (groups), every column incident to a row, integral nonnegative weights w of sum b and row multiplicities z of sum m, satisfying Aw<=k and A^T z>=f. In the bounded polytope x>=0, Ax<=1, maximize sum x, obtaining L. The normalized weights and stock bound give b/k<=L<=m/f. Thus 1<L<2.

Choose an optimal vertex. Restrict its positive coordinates to p<=6 and select p independent tight 0/1 rows. Cramer's rule gives an integral vector u/d of least positive common denominator d dividing the absolute determinant of those rows. The bordered Hadamard bound d <= floor((p+1)^((p+1)/2)/2^p) gives upper bounds 2,3,6,14 for p=3,4,5,6. The p<=2 cases have integral vertices and cannot have 1<L<2. Every positive coordinate is <=1. Sort u and enumerate all nondecreasing p-tuples of integers in [1,d] whose sum is strictly between d and 2d. Discard gcd(d,u)>1. Enumerate all subsets of the p entries summing to d. Their 0/1 incidence rows must have rank p.

[spectrum_q1_agent45.cpp](../sims/spectrum_q1_agent45.cpp) implements this exact census, with rank over the prime field F_101; the same bordered determinant bound makes full rank over F_101 equivalent to full rank over Q for these binary matrices. Counts by p: visited (1,2,42,4530), primitive full rank (1,2,8,44). Total 4575 sorted tuples, 55 primitive full-rank tuples, 22 reduced fractions (sum(u)-d)/d, exactly the list above. The census includes possible non-optimal vertices, which cannot invalidate necessity.

## Sufficiency

For each reduced threshold a/d in the list, the [literal certificates](../sims/spectrum_q1_certificates_agent45.txt) supply a finite binary matrix A on at most six columns, primitive vectors w,z with Aw<=d, A^T z=d and sums d+a, plus for every j in 0..d-1 nonnegative integer vectors W_j,Z_j satisfying

    A W_j <= j,      sum W_j = j + floor(aj/d),
    A^T Z_j >= j,    sum Z_j = j + ceil(aj/d).

All vector inequalities are coordinatewise. Write k=ud+j and f=vd+l. Then uw+W_j has feasible capacity k and total floor(k(1+a/d)); vz+Z_l has feasible cover f and total ceil(f(1+a/d)). If a/d lies in the interval, the former is at least b and the latter at most m. Decrease weights arbitrarily by integral units to total b, discard zero groups, delete excess incidences separately, and pad with empty bins to reach m. This gives a valid bin-cover witness and therefore a winning strategy. No requirement of strict positivity of a residue vector is used.

Data format per line: a|d|w|row masks|z|W residues|Z residues; vector coordinates are single base-36 digits, comma separates vectors or row masks, and row masks index columns from bit 0. Zeros in z are allowed; these extra available rows are included in capacity checks.

## Reproduction and evidence

    g++ -O3 -std=c++17 spectrum_q1_agent45.cpp -o /tmp/q1 && /tmp/q1
    python3 emit_spectrum_q1_lean_agent45.py spectrum_q1_certificates_agent45.txt CzechSpectrumQ145.head /tmp/Q1.lean
    lean /tmp/Q1.lean

The local Lean 4.36.0-rc2 run returned certCount (no axioms), allCertificates and allCoverage (propext only). The emitter pins the exact expected fraction set. The determinant/LP necessity and scaling are the prose proof; the finite certificate predicate is kernel-checked. No use of native_decide, sorry, or floating solver outputs in the checked assertions. Independent review remains needed.
