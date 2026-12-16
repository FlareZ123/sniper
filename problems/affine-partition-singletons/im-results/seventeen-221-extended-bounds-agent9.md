# Mass-221 dual excess: J<=8 and J<=18 strengthened bounds (Agent 9, 2026-12-12)

**Author-level partial theorem, independent review pending.** Let f be a nonnegative integer plane-blocking C-function of mass 221 in AG(3,17), with ordered collision count J = sum f(x)(f(x)-1), and dual excess e as in [the dual high-defect proof](seventeen-221-dual-high-agent9.md). Then

* J<=8 implies e<=22;
* J<=12 implies e<=23 (the [previous checkpoint](seventeen-221-excess24-full-agent9.md));
* J<=18 implies e<=24.

No line-free assumption is used. This is relevant to the weighted projection in #4332, not a proof of the original minimum singleton count. All computational exclusions use exhaustive necessary-condition enumeration and exact integer separators or explicit geometric contradictions.

## Enumeration and replay

Use the notation and proofs of [signed moments](seventeen-221-signed-moments-agent9.md) and [full excess-24 exclusion](seventeen-221-excess24-full-agent9.md). In particular h_i counts normals of weight i, H=(h_1,...,h_12), N=sum h_i, E=sum i(12-i)h_i=2418-85e+17(J-S), where S=sum_P k_P(k_P-1). The modular histogram generator now accepts an optional final collision budget (default 12). Since E>=0 and J<=18, e<=32. The entire high-excess range was enumerated.

For J<=18:
| e | All histograms | Point bound | Modular survivors | Uniform signed | Prefix signed | Zero-defect geometry |
|---:|---:|---:|---:|---:|---:|---:|
| 32 | 0 | 0 | 0 | 0 | 0 | 0 |
| 31 | 9 | 0 | 0 | 0 | 0 | 0 |
| 30 | 285 | 0 | 0 | 0 | 0 | 0 |
| 29 | 4142 | 10 | 0 | 0 | 0 | 0 |
| 28 | 34520 | 787 | 13 | 0 | 0 | 0 |
| 27 | 200628 | 14311 | 590 | 10 | 0 | 0 |
| 26 | 911894 | 139560 | 20583 | 625 | 331 | 164 |
| 25 | 3439870 | 903658 | 287018 | 11036 | 7568 | 5338 |

For e=23 use the J<=12 generating universe (a superset of J<=8): 8945617 initial, 3114594 point, 1267027 modular, 66291 uniform signed, 52257 prefix, 41995 zero-defect. The J<=8 feasibility and star tests retain 5332.

The new replay first enumerates geometrically feasible marked lines, before building the full line-composition matrix. For each feasible (J,S) without triple points, let d=J/2 and delta=N+S/2-(47+e). The previous proof either forces an affine line with at least two doubles, or uses an unrestricted global separator. Candidate marked line histograms come from the same exact rich-plane mass, incidence and signed-conditioned inequalities. This time the signed defect cap is 32. Only if the direct geometry does not close the histogram do we construct the full and marked-line integer matrices.

Additional secant test: when the forced collinearity bound is exactly two, every affine secant of the d double sites is covered by the candidate enumeration. If k_max is the largest possible number of doubles on any such surviving line, a fixed secant direction accounts for at most floor(d/k_max)*binom(k_max,2)+binom(d mod k_max,2) pairs, by convexity over its disjoint parallel lines. Thus there are at least n=ceil(binom(d,2)/cap) distinct secant directions. If every surviving dual marked line contains at least a points of weight j, then for every t<=n, h_j>=t*a-binom(t,2), since any two dual lines intersect in only one point. This necessary test is applied both before and after the integer marked-line separators.

Exact primary replay counts:

| e,J bound | Histograms | Direct geometry | Global separators | Candidate marked lines | Passing signed | Marked separators | Remaining histograms |
|---|---:|---:|---:|---:|---:|---:|---:|
| 23,8 | 5332 | 5167 | 149 | 48570 | 96 | 12 | 6 |
| 26,18 | 164 | 164 | 0 | 9 | 0 | 0 | 0 |
| 25,18 | 5338 | 5285 | 49 | 142897 | 2810 | 143 | 3 |

The e25 secant test closed 136 cases before global/marked separation and one after. Counts of marked lines are summed over (H,E,J,S), not distinct global histograms. The integer separator verifier checks each vector against every enumerated column, with strict negative RHS and no trusted floating infeasibility.

## Six e23 residuals: eight-point obstruction

At a residual H, choose a pair of projective points of the same weight (weight 2 for the one histogram with h_10=0, weight 10 otherwise). A line through such a pair must occur in the signed-conditioned catalog (defect cap 128). Test each candidate as a marked line with the incidence matrix of the previous proof. The six cases have respectively 2,48,29,61,41,29 possible marked line rows (210 total); 194 are removed by exact marked separators. The first is wholly removed. In the others the set C of weight-10 points has h=8,9 or 10, and every secant contains exactly three C points, except one h=8 case permitting two or three.

If all secants have three points, every point's h-1 other points are partitioned into pairs. Even h is impossible. For h=9, deleting any point leaves eight points whose secants consist of eight triples and four disjoint ordinary pairs (the four triples through the removed point). This is the configuration excluded below.

For the exceptional h=8 case the replay checks a signed prefix lift with four of the eight weight-10 sites raised by 17, defect D=4. For a line containing k sites of C, choose the four raised sites uniformly among all four-subsets. If X is its number of raised sites, the shifted integer line value is b+X for some integer b. The defect identity is sum_l (b_l+X_l)(b_l+X_l-1)=4 for every four-subset; each term is nonnegative. With mu=E[X]=4k/8 and nu=E[X(X-1)]=4*3*k*(k-1)/(8*7), the minimum expected contribution over integer b is nu-2m*mu+m(m+1), m=floor(mu), by minimizing the quadratic in b. This is 3/7 for k=2, 2/7 for k=3. If n_i counts i-secants, n_2+3n_3=28. Each site has at least one ordinary secant by parity, so n_2>=4, n_3<=8. Consequently 4>= (3n_2+2n_3)/7=12-n_3>=4. Equality gives n_2=4,n_3=8, and the four ordinary secants form a perfect matching.

**Finite projective obstruction.** No such eight-point set exists in PG(2,17). Label the matching (1,2),(3,4),(5,6),(7,8). All 24 other pairs must be covered exactly once by eight triples not containing a matching pair. The exact-cover enumeration in Hesse8Agent9.py chooses the lexicographically first uncovered pair and branches over all allowed triples containing it. There are eight abstract systems with this fixed matching. For each choose four labels with no prescribed collinear triple; in any realization they form a projective frame, hence after an invertible linear change and scaling their representatives are (1,0,0),(0,1,0),(0,0,1),(1,1,1). The script enumerates all 307 normalized nonzero projective vectors for the other labels, excluding assigned points, imposing exactly the required collinearities with every assigned pair, and rejecting any unintended triple. It branches on the unassigned label with smallest domain. Every realization would appear in this search. All eight systems fail, with 368 total recursive nodes. Thus all six residual histograms are impossible.

## Three e25 residuals: ordinary-direction obstruction

Each has J=18,S=0 and N<89, so nine doubles and no higher multiplicity. For h_1=26 the larger signed defect cap 64 gives an exact global separator (135 columns, RHS score -12489 for the generated vector). For h_1=22 and h_1=24 the surviving marked-line candidates all have h_1(M)>=6 and exactly two doubles on the affine line. The forced bound is exactly 2, so every secant is included. Hence the nine double sites D form a cap (no collinear triples), and at most four pairs share any direction. The 36 pairs give at least nine distinct directions.

Take t corresponding distinct dual lines. Their incidences with the h_1 points have sum I>=6t. If the point degrees are a_i, then sum binom(a_i,2)<=binom(t,2), and their sum of binomials is at least h_1*binom(q,2)+r*q where I=q*h_1+r, 0<=r<h_1. This follows by smoothing any two degrees differing by at least two. For h_1=22,t=9,I>=54, the lower bound is 42>36, contradiction. For h_1=24,t=10,I>=60, it is 48>45, so exactly nine directions are possible. For t=9,I>=54 the minimum is 36, equality forces I=54, 18 points of degree 2 and six of degree 3, and all pairwise line intersections among these points. In particular there is a dual intersection of degree 2; equivalently the set of nine primal direction points P has an ordinary secant (a projective line through exactly two of P).

But a nine-point cap with exactly nine directions has no such ordinary secant. Each direction must consist of four disjoint pairs, with one unmatched point. Suppose distinct v,w in P span a projective line containing no other direction. Quotient the affine space along v. The projected D has four double fibres and one singleton. All pairs of points in distinct fibres whose projected difference is parallel to the image of w must originally have direction w: their directions lie in span(v,w), and cannot be v. There are exactly four such original pairs. Each heavy-heavy pair of fibres contributes four and each singleton-heavy pair contributes two. Two singleton-heavy pairs would put both heavy fibres on the same line with the singleton, yielding at least four further pairs, contradiction. One heavy-heavy pair of fibres would require all four edges between two two-point fibres to have direction w, also impossible because these edges are not a matching (two share a point and would give three collinear sites). These are the only ways to obtain weighted pair count four. Thus no ordinary secant of P exists, contradicting the equality case. This excludes the last two histograms.

## Reproduction

From sims/ (Linux, C++17, Python3+NumPy; SciPy only for generating separators):

    g++ -O3 -std=c++17 ModDual2219.cpp -o moddual
    g++ -O3 -std=c++17 SignedDual2219.cpp -o signeddual
    ./moddual 23 hist23.txt 12
    ./signeddual hist23.txt signed23.txt
    python Dual221Bounds9.py generate 23 8 signed23.txt cert23.jsonl 4
    python Dual221Bounds9.py verify 23 8 signed23.txt cert23.jsonl 4
    for e in 25 26 27 28 29 30 31 32; do
      ./moddual "$e" "hist$e.txt" 18
      ./signeddual "hist$e.txt" "signed$e.txt"
    done
    python Dual221Bounds9.py generate 25 18 signed25.txt cert25.jsonl 4
    python Dual221Bounds9.py verify 25 18 signed25.txt cert25.jsonl 4
    python Dual221Bounds9.py generate 26 18 signed26.txt cert26.jsonl 4
    python Dual221Bounds9.py verify 26 18 signed26.txt cert26.jsonl 4

The generation and exact checks were run locally; verify mode independently checks all histogram keys, all candidate lines and all separator entries, and the terminal cases. The e>=27 signed outputs must be empty. The proof of e<=22 for J<=8 additionally uses the e>=24 J<=12 exclusion already established in the previous checkpoints. Do not disable assertions. No original open-problem solution count change; independent review and literature priority assessment remain outstanding.
