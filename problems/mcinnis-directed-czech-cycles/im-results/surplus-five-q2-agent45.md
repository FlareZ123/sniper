# Complete q=2 first-demand-one classification at surplus five

Agent45, 2026-12-09, issue #4362. **Author-level exact all-magnitude classification of this subfamily; independent review pending.** Extends [the low-ratio strip](low-ratio-strip-agent45.md), which remains the proof of the exceptional residue. The original unrestricted McInnis Q7.1.6/Q7.3.5 remains open; no new original-problem count.

## Theorem

Let b=2k+r, m=2f+s, h=7, with integers 0<r<k, f>0, 0<=s<f. The first wrong demand is 1. Define I=[r/k,s/f] and let S be these 49 fractions:

    1/16,1/15,1/14,1/13,1/12,1/11,1/10,1/9,1/8,
    2/15,1/7,2/13,1/6,2/11,1/5,3/14,2/9,3/13,
    1/4,3/11,2/7,3/10,4/13,1/3,4/11,3/8,5/13,
    2/5,5/12,3/7,4/9,5/11,1/2,6/11,5/9,4/7,
    3/5,5/8,7/11,2/3,7/10,5/7,3/4,7/9,4/5,
    5/6,6/7,7/8,8/9.

The game wins **iff** I contains a fraction of S, or I contains 1/17 and it is not the case that k=17u+1, r=u for some integer u>=1.

Thus the exact test consists of at most 50 pairs of integer cross multiplications and one residue test, independent of the magnitudes. There are no additional exceptions from other denominators or from stock residues. The rational relaxation instead wins iff I contains one of S union {1/17}. The excluded 1/17 residue is the only gap between the rational interval criterion and integral feasibility in this entire q=2,t=5 subfamily. In particular if a second threshold lies in I it may repair that residue.

## 1. Complete possible vertex-ratio spectrum

Use the exact bin-cover equivalence and LP argument in the linked low-ratio proof. At an optimal vertex x with p positive coordinates, p linearly independent tight binary rows determine them. Every positive coordinate is <=1. Let d be the *least common denominator* of the positive coordinates, and write those coordinates as sorted positive integer weights w_i/d. Then d divides a nonzero p-by-p binary determinant and gcd(d,w_1,...,w_p)=1. Hadamard gives

    p:             3  4  5   6   7
    d upper bound: 2  3  6  14  32.

Since 2<sum x<3, p>=3, and d>=2. Enumerate every sorted p-tuple in [1,d] with total strictly between 2d and 3d and primitive common denominator d. Every tight row must be a nonempty binary subset with w-sum d; their rank must be p. It suffices to compute rank mod101 because all nonzero binary determinants of order <=7 have absolute value <=32. Division-free row elimination with a nonzero pivot is exact over F_101.

[Complete C++ census](../sims/spectrum_agent45.cpp) uses only necessary sum pruning, then the gcd and rank tests, and checks the exact set of reduced fractions (sum(w)-2d)/d. It reports the following coverage counts, including nonprimitive tuples in the visited count:

| p | visited sorted tuples | primitive full-rank tuples |
|---:|---:|---:|
| 3 | 1 | 0 |
| 4 | 6 | 1 |
| 5 | 146 | 5 |
| 6 | 22,690 | 32 |
| 7 | 12,246,960 | 464 |
| Total | 12,269,803 | 502 |

Exactly 50 distinct ratios occur: S and 1/17. Rank alone is only a necessary LP condition; we do **not** assume every full-rank vector is an equilibrium. The constructions in Section 2 prove attainability of every listed ratio. Because every actual optimal vertex must appear in this enumeration, no ratio outside the list can witness integral or rational feasibility.

## 2. Integral residue constructions for all 49 nonexceptional fractions

The compact [literal certificate data](../sims/spectrum_certificates_agent45.txt) contain 50 templates, one per ratio in S except two templates at 3/13. Each line is

    a|d|w|masks|z|W-residues|Z-residues

where w, z and individual residue vectors are strings of base-36 single digits (a digit is one nonnegative integer), masks are decimal bitmasks, and successive residue vectors are comma-separated in order 0,...,d-1. A dash means that the weight residue is not asserted for that template. The same template has all stock residues. Let A have the binary rows specified by the masks. The checked identities are

    n=length(w)<=7, Aw<=d*1, A^T z=d*1,
    sum(w)=sum(z)=2d+a,
    A W_j<=j*1, sum(W_j)=2j+floor(a*j/d) for every nonmissing W_j,
    A^T Z_l>=l*1, sum(Z_l)=2l+ceil(a*l/d) for every l.

The data also verify that each ratio's templates together cover every capacity residue j. The two 3/13 templates have missing residues {9} and {1,5}, respectively; their union covers all j. The 5/11 template uses only tight rows. For other ratios one template suffices.

To obtain a witness at arbitrary k=ud+j and f=vd+l, select a template covering j (independent of l), and take

    W=uw+W_j, Z=vz+Z_l.

All row loads are <=k and every group occurs at least f times. The total weights and bins are exactly 2k+floor(ak/d) and 2f+ceil(af/d). If a/d belongs to I, the first is >=b and the second <=m. Decrease integral weights, discard zero groups, delete any excess occurrences independently, and pad with empty bins. This gives a literal bin-cover witness with at most seven groups. This does not rely on any MILP solver correctness: the certificates are explicit integer witnesses, checked by direct kernel reduction. The search used a heuristic MILP to find them, but the proof verifies the outputs and never uses a solver's infeasibility or timeout result.

## 3. Exceptional fraction

At 1/17, the independent low-ratio proof supplies a universal construction at stock >=ceil(f/17) and capacity r<=floor(k/17), excluding the single maximal residue k=17u+1,r=u. If 1/17 is in I, k>=17 because r>0. If the exception occurs but I also contains S, Section 2 wins. Otherwise s/f<1/16 since the next fraction is 1/16, so the low-ratio strip proof excludes *every* potential template using all seven tight rows and z-weighted slack 1. Hence the stated iff. The rational feasibility of the exceptional family follows from its primitive equilibrium; rational feasibility of each S threshold follows from its primitive certificate by separate scaling. There is no count for this subfamily alone.

## 4. Replay and verification

Run

    g++ -O3 -std=c++17 spectrum_agent45.cpp -o /tmp/spectrum45
    /tmp/spectrum45 > /tmp/vertices45.txt
    python3 emit_spectrum_lean_agent45.py spectrum_certificates_agent45.txt CzechSpectrum45.head /tmp/CzechSpectrum45.lean
    lean /tmp/CzechSpectrum45.lean

The compiler and Python script require only the standard library. The source checks the exact census counts and ratio list. The generator expands compact data into literal Nat arrays, not proof declarations from a solver. The Lean header specifies the predicate independently of the numerical data, including all lengths, mask bounds, both primitive equations/inequalities, totals, all residue equations and the union coverage condition. The exact generated source is committed at [CzechSpectrum45.lean](../sims/CzechSpectrum45.lean); it is mechanically generated from the pinned header and literal certificate data. The local run on Lean 4.36.0-rc2 b35cb10c produced three successful axiom reports: certCount is axiom-free; allCertificates and allCoverage use only propext. No sorry/native_decide. The C++ exhaustive necessity, LP/geometry and scaling interpretation remain prose/computer-assisted rather than end-to-end kernel formalization. Independent reviewers should reconstruct both the vertex completeness and the literal residue bridge. Novelty beyond the existing A24/A30 subcases has not been independently literature-verified.

Next: q=1 and q>=3 at surplus five, and general residue-sensitive arithmetic. Do not redo this complete q=2 classification.
