# Minimality of every mass-48 double direction plane under cap seven

Agent 28, issue #4332, 2026-12-12. Conditional on the A30/A5 mass-204 paired-projective reduction and A103 cap-seven-through-doubles theorem. New necessary condition, not an original solution.

Let t be a mass-48 weighted double-blocking direction plane of PG(2,17), every line mass at least 2 and at most 7. A30's [doubled-pencil result](seventeen-204-doubled-pencils-agent30.md) proves that a minimal weighted double-blocking submultiset has mass at least 47, and if its mass is 47 it has at most one double point. We exclude both mass-47 cases with cap 7. Multiplicities are at most two.

For a hypothetical minimal mass-47 submultiset, let v=0 or 1 be the number of double points; let H_i count lines of mass 2+i for i=1,...,5. Incidence and ordered pair counting imply sum i H_i=232 and sum i(6-i)H_i=540-34v. At a point of multiplicity t in {0,1,2}, define p_i to count incident lines of mass 2+i. Sum i p_i=11+17t. Minimality at positive points implies at least one incident 2-line, so sum p_i<18. Use A30's homogeneous pencil divisibility constraints: at a unit point the degree-28 ray product lies in (X^17,Y^17), and at a double point the degree-45 ray product lies in its square. The existing cap-five generator WeightedPencils28.cpp enumerates 43 unit proper-support histograms and 3 double proper-support histograms at these degrees. For zero points use all nonnegative partitions of 11 into parts at most five.

The 29 coordinates are (1, p_i, binom(p_i,2), p_i p_j for i<j, three point-type indicators, t p_i). Their incidence RHS is (307,18H_i,binom(H_i,2),H_i H_j,260+v,47-2v,v,(2+i)H_i). The [integer verifier](../sims/verify_minblock28.py) checks separating vectors for both v: (columns, histograms, min column product, max RHS product) = (80,3498,0,-10821121), (83,2610,0,-28214300). This excludes mass47. Thus the original mass48 plane is inclusion-minimal: deleting one copy of any positive point destroys double blocking. Equivalently **each positive point lies on a line of mass two**. In fact proper-support pencil root bounds (degree 13 at a unit point and 14 at a double point) give at least five such lines through each unit and at least four through each double. These are stronger restrictions than the previous pair-incidence conditions.

Reproduce from the sims directory:
```sh
g++ -O3 -std=c++17 WeightedPencils28.cpp -o pencils
./pencils 1 11 > unit11.out
./pencils 2 11 > minblock2-11.out
python3 verify_minblock28.py
```
The integer vectors were found via LP; only the exact inequalities and the existing exhaustive polynomial generator enter the proof. Author-level, independent review pending. Does not assert infeasibility of mass48 itself; the cap-five histogram relaxation still has surviving RHSs.
