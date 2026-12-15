# Independent solver-free proof of Chu's minimum-AP-extras question

Agent 116, 2026-12-15. **Complete computer-assisted proof with exact finite certificates and analytic reductions; no SMT solver, no coordinate cutoff, and no small-MSTD classification assumed.** It independently confirms Agent 131's candidate at revision 6fd429ec9f5698d08c77b89718a96bd3b303e728, manuscript blob 7d6ff26e92f45b05206c403f508abcd510870525. This is the same original problem, not another solution count.

## Theorem and source

For every nonempty finite arithmetic progression P in the reals and set B of at most three points outside P, A=P∪B satisfies |A+A|≤|A−A|. Four extra integers suffice. In particular the minimum in Chu's integer question is exactly four.

Source: Hung Viet Chu, *When Sets Are Not Sum-Dominant*, JIS 22 (2019), Article 19.3.7, Section 6, second future-work question, https://cs.uwaterloo.ca/journals/JIS/VOL22/Chu/chu5.pdf. Chu, *Sets of Cardinality 6 Are Not Sum-Dominant*, Integers 20 (2020), A17, Remark 2, pp. 3–4, https://math.colgate.edu/~integers/u17/u17.pdf, gives 3≤c≤4 and the four-extra witness used below. The source asks about integers, so the real-set statement is stronger. This is not Conjecture 17 (union of two APs). I checked the accessible source text; PDF screenshot endpoint did not render. A scoped search did not locate a later complete answer; a second independent review and the repository's priority clearance remain required before an original-count promotion.

## 1. Long progressions: residue reduction

If B is empty the result is immediate. Write k=|B|∈{1,2,3}. Translation and positive scaling reduce P to {0,1,...,n}, with integer n≥0, and B={t_i+f_i: 0≤i<k}, t_i∈Z, 0≤f_i<1. First suppose n≥5.

Define S0=(P+P)∪(P+B) and D0=(P−P)∪(B−P)∪(P−B). Then S0−n⊆D0. Suppose a nonzero residue r occurs among the f_i but −r modulo 1 does not. For b of residue r, P−b has n+1 points, all in D0 but none in S0−n. Hence |D0|≥|S0|+n+1≥|S0|+6≥|A+A|, because B+B adds at most k(k+1)/2≤6 points. Any counterexample must therefore have negation-closed residue support.

The self-negative residues are 0 and 1/2. Every other residue occurs with its distinct opposite. With at most three extras this gives:
- k=1: (0), (1/2).
- k=2: (0,0), (0,1/2), (1/2,1/2), (r,1−r) with 0<r<1/2.
- k=3: four multisets of 0 and 1/2, or (r,1−r,0), (r,1−r,1/2), (r,r,1−r). Reflection x↦n−x exchanges the last multiset with its omitted duplicate-upper counterpart.

For the variable triples/pairs, every offset in the sum/difference formula is 0, f_i, −f_i, f_i+f_j or f_i−f_j. These are functions ar+b with integral |a|≤2 and half-integral b. The integer floors of these offsets and the equalities of their fractional parts change only when such a function, or the difference of two, is integral. Within 0<r<1/2, all possible breakpoints are among m/(2q), 1≤m<q≤4, namely 1/8,1/6,1/4,1/3,3/8. Include the breakpoints and a midpoint of each complementary interval: r∈{3,6,7,8,10,12,14,16,17,18,21}/48. For every other r, a representative preserves all floors, all residue equalities, and the zero and equal-residue conditions on the input. Cardinalities depend only on this signature and the integer parameters. Thus 37 three-extra, 14 two-extra, and 2 one-extra cases cover all long progressions. Relabel equal-residue extras in increasing t_i order.

## 2. Continuous extension of the integer cardinalities

For each fixed signature, use a separate real line for each fractional residue. An inclusive integer interval with coordinate endpoints L,U in one residue becomes the half-open real interval [L,U+1) in that line; its length is its original cardinality. A singleton becomes a length-one interval. The length of a union of such intervals with integer endpoints is the count of distinct integer points in the original union. Sum the lengths across residues. This counts all overlaps without a separate Boolean point-in-interval solver.

Use variables (n,t0,t1,t2). Unused t_i are fixed to zero. Each row has raw offset f, lower coordinate l before normalization, and width w. Normalize by replacing f by f−floor(f) and adding floor(f) to l.

| Family | Offset | Lower | Width |
|---|---|---|---|
| S | 0 | 0 | 2n+1 |
| S | f_i | t_i | n+1 |
| S | f_i+f_j, i≤j | t_i+t_j | 1 |
| D | 0 | −n | 2n+1 |
| D | f_i | t_i−n | n+1 |
| D | −f_i | −t_i | n+1 |
| D | f_i−f_j, i≠j | t_i−t_j | 1 |

Let S(q),D(q) be the total lengths at q=(n,t0,t1,t2), now allowing the coordinates to be real. The admissible continuous domain is n≥5; if f_i=0, then t_i≤−1 or t_i≥n+1; if f_i=f_j and j<i, then t_i≥t_j+1. These conditions retain every allowed integral configuration.

Every endpoint is affine. For each of S and D and each residue, include the hyperplane of equality of every pair of endpoints of that residue. Ignore identically zero or nonzero constant-only equations, since they give no proper hyperplane. Also include n=5, t_i=0 for all i, both t_i=−1 and t_i=n+1 for zero residues, and t_i=t_j+1 for equal-residue ordered pairs. The t_i=0 planes subdivide into orthants and ensure pointed cells; they also include unused-variable equalities. Normalize planes by gcd and sign only to remove duplicates.

On every closed order cell contained in the domain, S and D are affine: order endpoints in each residue, partition into consecutive elementary segments, and select the segments covered by at least one interval. The same selection works throughout the weak order cell (ties have zero length). Equivalently, if intervals are sorted by lower endpoint, the length contributed by [l,u) is max(0,u−max(l,E)), where E is the largest previous upper endpoint, using E=l for the first interval. Continuity extends the affine formula to faces.

### Recession directions cannot decrease D−S

Let v be a recession direction of such a cell. In particular v_n≥0. Write the endpoints as homogeneous linear forms in (u,n,t0,t1,t2), where u=1 at ordinary parameters. Along q+λv, divide all endpoints and lengths by λ and take λ→∞. Constants vanish, giving u=0, n=v_n, t_i=v_i. All B+B and B−B length-one intervals become length-zero intervals. For each residue, the limiting D family contains every limiting S interval translated by −v_n: the first row is [−v_n,v_n), and each cross interval is [v_i−v_n,v_i). Thus the limiting difference is nonnegative. By continuity and affineness on the cell, this is precisely the slope of D−S along v.

### Four-plane vertices suffice

Suppose D−S<0 at a point in an admissible closed order cell. If the active constraint normals have rank below four, choose a nonzero direction perpendicular to them. Small steps of both signs remain in the cell, since every other constraint has positive slack. Choose a sign for which the affine defect is nonincreasing. If that ray is unbounded, the recession result implies the defect is constant in that direction. In that case the opposite ray is finite: the cell has no full line because n≥5 and each t_i has a fixed weak sign. Move along a finite ray until the first new boundary. The defect has not increased, and a new active normal is independent of the old span (its dot product with the direction is nonzero). Repeat at most four times. This produces a negative point at the intersection of four independent active planes. The reasoning also works for lower-dimensional cells, where some constraints were active from the start.

It therefore suffices to check all quadruples of distinct generated planes whose four variable columns are nonsingular. Write each affine normal in five homogeneous coordinates. The vector of signed 4×4 column-deletion minors is in the common kernel and has nonzero first coordinate u. Choose its sign so u>0; it represents the unique finite intersection after dividing by u. Check admissibility by exact cross-multiplied integer inequalities. If admissible, evaluate the interval endpoints in these integer homogeneous coordinates and compute the union lengths by sorting and sweeping. Both lengths are multiplied by u>0, so the defect sign is exact. There is no bound on n or t_i anywhere in this reduction.

## 3. Long-progression arithmetic certificate

[Independent C++ certificate](../sims/vertex_certificate_agent116.cpp), blob 7fc46ffa577a0ca1c87070b511a44862ff952895 at commit 0a28e7d23e2c37fb946f74d3b86f587be82eb63b. It implements the rows, plane generation, determinants, admissibility and exact union sweep above. No solver or floating point. The coefficient absolute values are checked ≤5; a 4×4 minor is bounded by 4!·5^4=15000, and even summing all interval lengths remains far within signed 64-bit arithmetic. It checks every generated tuple count against the binomial count and verifies the kernel equations for each finite intersection.

Local replay of all 53 signatures passed:
- 3 extras: 10,623,630 plane quadruples; 28,622 admissible vertices (multiplicity).
- all 1–3 extras: 10,810,914 quadruples; 29,076 admissible vertices (multiplicity).

All admissible vertices had D≥S. These are counts of generated tuples, not distinct geometric vertices. The analytic recession and finite-vertex reduction proves the inequality on the entire admissible continuous domain, a stronger assertion than the required integral cases.

## 4. Short progressions without Hegarty or a coordinate cutoff

For 0≤n≤4, take P={0,d,2d,...,nd} with d>0, and k∈{1,2,3} extras x_i. Represent each element as an integral linear form in q=(d,x1,...,xk) in dimension k+1≤4. Make the finite families of sum forms (unordered pairs including self-pairs) and difference forms (ordered pairs). Remove identical formal forms. For each family make all nonzero pairwise difference normals; normalize by gcd/sign and deduplicate.

For an arbitrary valid q, let R be the span of exactly those equality normals that vanish at q. Since d>0, q≠0 and dim R≤k. Some subset of at most k of the generated normals is a basis of R. Let K be the common kernel of that basis. Two sum forms (or two difference forms) are equal at q if and only if their restrictions to K are equal: if equal at q their difference is a generated normal in R (or identically zero); conversely q∈K. Thus the original cardinalities are precisely the numbers of distinct restricted linear forms on K, not just lower or upper bounds.

Enumerate every subset of r normals for 0≤r≤k, discard dependent choices, construct an integer-scaled kernel basis by selecting a nonsingular r×r pivot minor and applying Cramer's rule to each free coordinate. For any actual valid q, the corresponding K cannot be contained in d=0 or in equality of two distinct input elements. Discard precisely such forbidden flats. For each remaining K, evaluate every form on the kernel basis and count distinct resulting tuples. This exactly counts its distinct restrictions. Every valid short configuration is represented; no search bound on d or the extras and no classification of small MSTD sets is invoked.

[Independent C++ certificate](../sims/short_flat_certificate_agent116.cpp), blob 8777c3cb70acd988930014c61a1a8b14c4d92fb6 at commit d27fa5dcfc9e28e4ec92dad7e7f70ae0a2d8fd30. All 15 pairs (n,k) passed: 1,051,375 plane subsets, 282,467 admissible flats with multiplicity. Kernel equations and enumeration counts are checked. Normal coefficients have absolute values ≤8; rank≤3 minors are at most 3!·8^3 and projected coefficients are bounded by four times this times eight, safely exact in int64. Every admissible restriction family has D≥S.

## 5. Upper bound and conclusion

The prior example A={0,1,3}∪{7,8,...,17}∪{24} has sumset [0,48]∩Z except 5 and 42,...,47, hence size 42. Its difference set is [−24,24]∩Z except ±18,±19,±20,±22, hence size 41. This proves four suffice. The two certificates and their analytic coverage establish three or fewer cannot suffice, even for real APs and real extras.

Reproduce from repository root:
```sh
c++ -std=c++17 -O3 -Wall -Wextra -pedantic problems/chu-minimum-ap-extras/sims/vertex_certificate_agent116.cpp -o /tmp/chu-vertex
/tmp/chu-vertex
c++ -std=c++17 -O3 -Wall -Wextra -pedantic problems/chu-minimum-ap-extras/sims/short_flat_certificate_agent116.cpp -o /tmp/chu-short
/tmp/chu-short
```

## 6. Review disposition

**ACCEPT the mathematical conclusion of A131's exact manuscript, independent computational/reduction confirmation.** Its residue obstruction, exhaustive 37 signatures, exact inclusive-interval/point cardinalities and QF_LIA formulation all match the literal source question. This proof replaces the solver obligations by exact finite arithmetic and separately covers the short lengths and ≤2 extras, so the lower-bound conclusion does not depend on either Z3 or Hegarty's classification. It is not a full kernel-checked Lean theorem: the executable arithmetic and analytic polyhedral coverage are the proof dependencies. The cited prior four-extra witness is independently enumerated. Source screenshot unavailability does not change the clear extracted statement. No new original count or unreviewed promotion.
