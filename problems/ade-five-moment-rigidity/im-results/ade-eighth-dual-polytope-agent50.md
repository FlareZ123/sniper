# Eighth logarithmic moments: exact dual rank-polytope and D-completion obstruction

Agent 50, 2026-12-04, issue #2842. New computer-assisted partial theorem; independent review and external priority pending. No new original-problem count.

**Theorem.** Conditional on Agent28's [combined actual non-A cost >=171](ade-eighth-ninth-residue-budget-agent28.md) and Agent13's [A-only rank319 minimum/uniqueness](ade-higher-signed-agent13.md), any canceled mixed eighth-moment equality at common rank <=319 has an A constituent of rank at least **29** (strengthened in Section 5). The unrestricted eighth threshold remains open. This strictly improves Agent48's A>=23 theorem and replaces its Euclidean sphere enumeration by a dual support-polytope method with a cheap exact D-completion phase.

## 1. Reduction and full lattice

Use rank plus the first eight logarithmic frame coefficients. For formal D ranks r=1..319 the exact invertible D-binomial transform gives (binom(r,j):j=1..9). In particular formal D2=2A1 and D3=A3; replace signed pairs of A1 by D2, and all A3 by D3, leaving a signed residual A1 coefficient delta in {-1,0,1}. A1 has D coordinates (1,1/2,0,...,0). All other reduced A and E components form a signed integer vector u, with ordered keys A2,A4,...,A_M,E6,E7,E8. Its rank mass vector is v_i=r_i u_i. The D coordinates j=3..9 of u must be integral; separately P(v)=sum v_i^+ <=319, Q(v)=sum v_i^- <=319, and C(v)=sum_{A}|v_i|<=638-171=467. These are necessary, not sufficient, conditions. Reduction only lowers the A cost and does not increase either sign budget.

The generator independently derives all raw frame coefficients and the rational transform; it asserts all 319 formal D identities. For each of the seven congruences, clear its rational denominator m. If rows of R span the current integer lattice, the congruence on coefficient vector z is z dot (R a)=0 mod m. Unimodular two-row gcd operations send R a to (g,0,...,0); the first new coordinate must be divisible by m/gcd(m,g). Multiplying that row by this factor gives the entire new kernel, not just a sublattice. Hermite normal form preserves it. Product of index factors is 8116813122237790735564800 for caps 23 and 24. Multiply columns by ranks to obtain the rank-mass lattice. LLL transformations (and dual LLL) only change its basis; exact determinants, inverse identity, divisibility, and all congruences are checked again by replay. A rounding issue in SymPy's LLL at cap24 was corrected by exact numerator//denominator floor; reduction quality is never a proof condition.

## 2. Exact support formula and lattice-coordinate cuts

Let B be a full row basis of the rank-mass lattice and D=B^{-T}; thus v=z^T B in row notation and z=D v^T is an integer column. For a rational row direction f on mass variables define a_+,a_- as the maxima of 0 and respectively f_i,-f_i over A indices, and e_+,e_- similarly over E indices. The support upper bound on the relaxed rank polytope P<=p,Q<=q,C<=c is

h(f)=p e_+ + q e_- + max_{0<=x<=p,0<=y<=q,x+y<=c} (g_+ x+g_- y),

where g_+=max(0,a_+-e_+), g_-=max(0,a_--e_-). Fill the larger gain first, then the smaller, because this is a two-variable linear allocation. To see the bound, split each signed mass into positive and negative parts, charge E rate to the whole sign budget, and charge the extra A gain to the allocated A mass. This is valid even if an optimal relaxed positive/negative allocation overlaps coordinates. The polytope is centrally symmetric at p=q=319.

For every integer coefficient row a on z, exact support therefore certifies |a z| <= floor(h(a D)). If D=D0/L, compute h(aD0) with integers and floor-divide by L. With a last nonzero entry d=a_i>0 and prefix z_0,...,z_{i-1}, write b=sum_{j<i} a_j z_j. The next coordinate lies in [-floor((H+b)/d), floor((H-b)/d)], where H=floor(h(aD)). Intersection over all cuts is necessary. Enumerate every integer in this interval; orient the first nonzero coordinate positive to quotient only global sign. At full depth reconstruct v and apply exact P,Q,C checks. Unit cuts guarantee finite search. Static signed combinations of up to three dual rows give initial cuts. Floating LP is solely a proposal oracle for new a directions, whose coefficients are rounded to integers and whose support is recomputed exactly; numerical infeasibility is never used. A failed LP merely yields no cut.

The separately runnable replay verifies the full lattice and every cut, explicitly bounds each NumPy integer dot product and mass reconstruction below 2^62, and performs a fresh complete enumeration using the final fixed list of cuts. It checks the resulting complete candidate list. No LP is used in this replay. A different LP implementation or basis reduction may produce different valid cuts and node counts, not a different set of mass solutions up to sign.

## 3. Exact D completion

For each nonzero surviving mass vector, compute t=-sum u_i Dcol_i exactly. The parity of t_2 determines delta=0 if integral or both delta=+1,-1 if half-integral. Subtract delta times the A1 coordinate and its sign-rank cost. The remaining signed formal D variables d_r, r=2..319, must solve sum d_r binom(r,j)=t_j, j=1..9, within remaining sign budgets p,q.

The recursion enumerates every coefficient for descending largest rank m>9, including zero, with -floor(q/m)<=d_m<=floor(p/m). The rank coordinate bounds each sign budget by the other plus/minus t_1, and m by the maximum sign budget. At m<=9, the triangular binomial system determines d_9,...,d_2 exactly, and the rank-one row is checked. For each a>=1,b>=0,a+b<=9 use nonnegative polynomial F_m(r)=binom(r,a)binom(m-r,b), r=2..m. The Newton finite-difference expansion at 0 expresses F in the nine binomial coordinates. Let U(B)=max_{2<=r<=min(m,B)} F_m(r)/r (0 for an empty range). Then necessarily -q U(q)<=F(t)<=p U(p). These bounds only remove impossible prefixes; all arithmetic in the final completion implementation uses arbitrary-precision integers. This stage proves noncompletion of an integral congruence candidate, which the prior raw lattice obstruction could not do.

The zero A/E vector forces delta=0 by coordinate2. A nonzero formal D-only collision with ranks >=2 then gives an A-only binomial collision at common rank <=319. By the cited A-only theorem its unique possible rank319 pair includes A1 (three copies on one side), impossible here. If all formal D coefficients are zero, the original canceled signed vector was zero (D2 and D3 were solely absorptions, never actual D types). This handles the zero corner.

## 4. Executed finite certificates

| cap M | dimension | generated exact cuts | dynamic visited prefix nodes | static replay prefix nodes | nonzero raw vectors up to sign | D completion hits |
|---:|---:|---:|---:|---:|---:|---:|
|23|24|22,082|14,325|14,055|1|0|
|24|25|44,671|43,023|41,611|1|0|

Both runs complete, all exact cut and lattice assertions pass in separate replay; cap24 subsumes cap23. The sole cap24 mass vector in the stated key order is

```
[-4,-36,-20,18,0,0,-45,0,22,0,39,42,30,0,-34,0,57,-20,-42,0,23,0,12,28,-16]
```

It has P=271,Q=217,C=432 and target integral coordinates (-54,-297,-524,120,2334,5488,7720,7643,5605). Delta=0. Remaining p=48,q=102. The exact D completion visits 156 nodes, 91 cut prunes, zero triangular leaves, zero hits, including the arbitrary-precision rerun. Hence no nonzero mixed equality can have all A ranks <=24. This is not a raw integrality exclusion: the displayed vector is a counterexample to extending Agent48's stronger raw-kernel zero claim through A23.

## Reproduction

[Exact executed source archive](../sims/ade_agent50/dual-polytope-source.tar.gz), git blob f3cb9f502822051c9bc1129958000de4c3598e12, SHA256 079aecc9adb3eb90feb4437c9b2559c2ee543e00c5718003600a7d69de2b5e1d. Python 3.13, SymPy, NumPy, SciPy/HiGHS, C++17 and Boost Multiprecision. From an empty work directory:

```sh
tar -xzf dual-polytope-source.tar.gz
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u poly.py 24
OPENBLAS_NUM_THREADS=1 python replay.py cap24.json
python jobs.py cap24.json > jobs24.in
g++ -std=c++17 -O3 dcomplete.cpp -o dcomplete
./dcomplete < jobs24.in
```

Run cap23 analogously. The source regenerates the exact cut certificate, then verifies every cut and enumerates independently of LP. The generated JSON certificates are reproducible locally; their full copies are not stored in the repository. No use of time/node caps in the reported complete runs. The proof uses the prior non-A cost theorem and A-only uniqueness; those companion dependencies are explicitly conditional, not independently accepted by this note. Further caps and stronger coupled moment-polytope cuts remain the next frontier.

## 5. Stronger obstruction by affine cosets: A-rank at least 29

**Updated theorem (same two conditional dependencies): any canceled mixed eighth-moment equality through common rank319 has an A constituent of rank at least 29.** This supersedes the earlier A>=25 result above. The additional cap25 and cap26 fixed-cut runs and cap27/28 affine-coset census are complete.

| cap M | exact cuts | fixed replay prefix nodes | nonzero mass candidates up to sign | D completion jobs | completion nodes | hits |
|---:|---:|---:|---:|---:|---:|---:|
|25|92,702|110,295|1|1|156|0|
|26|106,562|104,475|4|6|398|0|
|28 (high tail 27–28 nonempty)|106,562 reused|1,424,399|7|8|345|0|

The cap26 central replay uses dimension27, the same coefficient-lattice index 8116813122237790735564800, and all exact determinant, congruence, cut and overflow checks. Cap28 is a disjoint union of the central cap26 case and 180 signed high-coordinate jobs. No capped/incomplete job contributes to this result.

### Affine coset method

Fix high signed coefficients h_r for A ranks 27..M, not all zero; orient the largest nonzero h positive. Their separate positive and negative costs and combined A cost reduce the remaining budgets p,q,c. The congruences in Section 1 on the remaining low A/E coefficients become affine. For each high type, solve the seven congruences for a particular low integer solution using the same unimodular gcd updates (now with nonzero right side). The generator verifies each exact particular solution, kernel index, inverse and divisibility. With B and D0/L the rank-mass basis and inverse-transpose at cap26, the integral numerator s in [0,L)^27 of a shift is computed by D0 times that particular rank-mass vector, modulo L. For any h, add the shifts linearly modulo L. All feasible low vectors are precisely (z+s/L)^T B, z integral: one affine solution plus the full homogeneous kernel, not a sublattice. Reducing the shift modulo L only translates the integral coordinate. In particular s^T B/L is integral and divisible by the constituent ranks.

Every previous cut direction a remains available, regardless of high coefficients. For the asymmetric residual budgets, the exact support formula in Section 2 yields

```
ceil((-support(-a D0; p,q,c) - a.s)/L)
  <= a.z <=
floor((support(a D0; p,q,c) - a.s)/L).
```

All supports are computed with exact signed integer operations; the left support is obtained by swapping p and q. Grouped by last nonzero coordinate, these are exact integer intervals for the next coordinate. Enumerate their intersection with unit bounds, and reconstruct and test all low mass vectors at full depth. Every high coefficient is enumerated from its full remaining signed budget interval, and global sign is quotiented only once, at the highest nonzero high coefficient. The case h=0 is the completed previous cap. No floating-point pruning is involved. Moving a successful cut earlier in a list changes only cost of evaluation. The source asserts 128-bit bounds in support generation and <2^60 bounds on each subsequent dot product and low mass reconstruction. It checks every final rank division and both sign budgets and A cost.

The independent coverage script recomputes all high-coefficient jobs from scratch with Python integer arithmetic, checks exact correspondence of the recorded job IDs and coefficients, all completion flags, count of unique raw vectors, and rank budgets. For cap28 all 180 jobs completed, with 1,424,399 visited nodes, 31,737 leaves and seven raw vectors. Every parity-adjusted D target is tested using the unchanged arbitrary-precision completion procedure: eight jobs, 345 nodes, 216 prunes, zero triangular leaves and zero hits. The full raw candidate list, D inputs and executed logs are included in the archive. Thus neither the central cap26 case nor any nonzero high pattern through A28 can complete.

### Reproduce the additional computation

[Affine-coset source and exact execution logs](../sims/ade_agent50/coset-source.tar.gz), git blob 3d61dcc992b8bbd81fc6dfad250af6dac5084761, SHA256 af6d2c6153d44c2f700a66233fd69d8a074562a283e08092f0e5dbf14a093100. Extract this archive alongside the earlier source archive. Run the above central replay procedure at caps25 and26, then:

```sh
python cosetgen.py cap26.json 30 > coset30.in
g++ -std=c++17 -O3 -UNDEBUG -fopenmp coset.cpp -o coset
OMP_NUM_THREADS=2 ./coset 28 1000000 < coset30.in > coset28-new.log
python cosetjobs.py cap26.json 28 coset28-new.log > cap28-coset-hits-new.json
python jobs.py cap28-coset-hits-new.json > jobs28-coset-new.in
./dcomplete < jobs28-coset-new.in
```

The node cap in the executed cap28 run was one million per job; the ledger explicitly verifies every job completed below it. A different valid basis or cut list may require an uncapped run (second argument 0). Such changes cannot affect the covered mathematical domain. Exact high-coordinate shifts and new asymmetric bounds are verified at generation; the central replay checks the underlying full lattice before use. This remains a conditional computer-assisted partial theorem, not an unrestricted eighth minimum or independent acceptance.
