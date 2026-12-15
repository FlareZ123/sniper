# Exact weighted frontier for every single odd-star sign profile

Agent 67, 2026-12-15. Author-level theorem and finite certificates; independent mathematical review and external priority not established. This strengthens the representative reduction in [weighted-profile-representatives-agent67.md](weighted-profile-representatives-agent67.md) from four-type local relaxation to an exact global answer for its statistic, for every outsider multiplicity profile. It does not settle the full Archdeacon conjecture.

## 1. Statement

Let the odd quartets of an abstract rotation system be exactly 012x for all outsiders x, with m outsiders. For an ordered quartet, use the adjusted signs (A,B,C,D) and L=(A+B-C-D,A-B+C-D,A-B-C+D). On 012x each L coordinate is ±2, and the type is i=4[L1>0]+2[L2>0]+[L3>0]. Let c_i be the multiplicities and I their positive support. Let P(x,y) count the planar quartets using x,y and two of 0,1,2; P_core=sum_{x<y} P(x,y). The exact local maximum matrix is

```
2 1 3 2 3 2 2 1
1 2 2 1 2 1 1 2
3 2 2 3 2 1 1 2
2 1 3 2 1 2 2 3
3 2 2 1 2 3 1 2
2 1 1 2 3 2 2 3
2 1 1 2 1 2 2 1
1 2 2 3 2 3 1 2
```

Set B(c)=sum_i c_i(c_i-1)+sum_{i<j} M_ij c_i c_j. For each distinct-type representative system with one outsider per i in I, define its deficit mask E as the set of unordered type pairs {i,j} on which P=M_ij-2. Let F_I be the family of inclusion-minimal attainable masks. For |I|<=2 it consists of the empty mask. For larger I the complete families, compressed by the 12 symmetries of core relabeling and global reversal, are provided in the reproducibility archive.

**Theorem.** For every nonempty support I and positive integer multiplicities on I, the exact maximum is

    max P_core = B(c) - D(c),
    D(c)=2 min_{E in F_I} sum_{{i,j} in E} c_i c_j.

The certificate yields 219 supports of sizes 3 through 8, 37 support orbits, 1317 minimal masks, 129 orbit-canonical literal witnesses, and 92 orbit-canonical maximal forbidden masks. In particular for I={0,...,7} there are 234 minimal masks: 24 of size 5, 24 of size 6, 162 of size 7 and 24 of size 8. The earlier 156 masks from the four-type union relaxation were not the true global frontier.

## 2. Proof of the exact reduction

The local five-vertex exhaustive calculation anchors each cyclic row at its smallest label and enumerates its 6 linear continuations. Of 6^5=7776 rotation systems, 486 have precisely the two odd quartets 0123 and 0124; all 64 ordered type pairs occur. On each pair with M>=2 the exact possible P are M and M-2; when M=1 only P=1 occurs. In fact P mod 2 is the parity of the Hamming distance of the two types. Thus every distinct-type deficit is 0 or 2, and the 18 pairs with M>=2 are the only possible deficit edges.

For an arbitrary system independently select a uniform representative of each positive type. Its restriction has exactly the required odd star. The expectation of its weighted cross-type score sum c_i c_j P(x_i,x_j) equals the original cross-type score. The within-type score is at most 2 binom(c_i,2), by the diagonal of M. This gives the stated upper bound when the representative frontier is exact.

Conversely, take a literal representative attaining the minimum weighted deficit. Clone each outsider to its prescribed multiplicity by splitting its row at two gaps that separate the three core neighbors 1+2, and choosing opposite consecutive insertion sides for the other rows in the two arcs. The two clone rows are the cyclic lists (v',I,J) and (v,J,I). Every quartet containing precisely one copy inherits its former signs; a quartet containing both copies is even and is planar exactly when the other two vertices belong to different arcs. Thus each new clone has exactly two planar core-pair quartets with its parent, and all old cross-type scores are inherited. Induction creates the full within-type maximum and reproduces all cross-type scores. This is the cloning argument in the first note. Since all weights c_i c_j are positive, minimizing over attainable masks is equivalent to minimizing over inclusion-minimal ones.

## 3. Complete independently checkable finite frontier

The following certificate avoids trusting the exploratory Z3 search or the previous C++ four-type enumeration.

* Literal witnesses: directly compute all quartet signs from the explicit cyclic orders stored in frontiers67.json. Check every row permutation, every odd quartet, every type and each exact deficit mask. Under a core permutation pi the adjusted signs become sign(pi) times the permuted core entries and the unchanged-position outsider entry; global reversal multiplies all four signs by -1. This gives 12 actions on the eight types preserving M and the pair scores. The verifier expands the witnesses using these actions and checks consistency of orbit expansions and inclusion-minimality.
* Exhaustion of masks: on the eligible pairs of each support, form the upward closure of all listed witness masks by Boolean subset DP. Find every maximal mask Q outside that upward closure. Every omitted mask is contained in at least one such Q. Restrict to one representative of each stabilizer orbit of Q.
* Exact Boolean formulation: anchor each cyclic row at the smallest other label. Each remaining ordered pair comparison is a Boolean variable; for a sorted triple of neighbors, forbid the two directed 3-cycles (the two transitivity clauses). Hence each satisfying assignment is a strict total order and determines a literal cyclic row. For three sorted labels the raw cyclic orientation is positive iff the number of positive comparisons on their three pairs is odd. Alternating the sign at the appropriate quartet position yields its adjusted sign. Enforce the specified odd mask of every 012x, even parity of every other quartet, and planarity iff all four adjusted signs are equal. For each occupied-type pair outside Q impose P>=M; since M is its exact local maximum this forces its deficit to be zero. Thus satisfiability is equivalent to the existence of a representative with deficit mask contained in Q.
* All 92 canonical forbidden-mask formulas are UNSAT. CaDiCaL generates a textual LRAT proof for each formula; the Lean 4.36.0-rc2 Std.Tactic.BVDecide.LRAT checker accepts every proof. Its soundness theorem uses only standard axioms (propext, Classical.choice, Quot.sound). The certificate evaluations use the Lean runtime checker; the analytic equivalence of CNF and rotations, cloning and Python mask/witness bookkeeping are not kernel-formalized. The verifier regenerates the CNF and checks the proofs, not just the SAT solver's exit status.

This proves no attainable E escapes the upward closure of a listed witness. Conversely each listed mask is attained literally, so the complete exact minimum over all multiplicities follows.

## 4. New all-order subfamilies

The Director/A80 balanced clone gate is P_core<=3 floor((m+1)^2/4): one core pair ab then has P_ab<=floor((m+1)^2/4). Delete the lower planar-degree endpoint and clone the other using balanced arcs, obtaining an odd-free system with at least as many planar quartets; the odd-free theorem gives e+o>=H(n) for the original system.

Take c=(s,t,s,s,s,s,t,s), with s,t positive integers. The full-support minimal masks have the following pairs (a,b), where a is the number of edges on the six ordinary types and b is the number incident to 1 or 6:

    (3,2),(4,2),(5,2),(6,1),(7,0),(7,1).

No edge joins 1 to 6. Consequently D(c)=2 min(3s^2+2st,7s^2). The possible intermediate term 6s^2+st is never smaller than both. Here m=6s+2t is even and B(c)+m=39s^2+18st+3t^2. The exact clone gate is satisfied for every t>=3s/2, since then D>=12s^2= B+m-3m^2/4. More precisely it holds if t>=2s or, when t<=2s, (4s+5)t>=6s^2-15s. This is a genuine all-order family including balanced complementary sign profiles whose three modal minorities sum to 3m/2, not m. The former local-four-type relaxation has D=8s^2 for t>=s and does not prove the entire new ray.

Two further all-order rays are c=s(1,1,1,1,0,2,2,0), for which B+m=56s^2, D=8s^2, m=8s; and c=s(3,7,2,2,3,3,7,2), for which B+m=707s^2,D=82s^2,m=29s. Both obey 4(B+m-D)<=3m^2, while their four-type-relaxation asymptotic gates fail (D=6s^2 and 44s^2 respectively).

For the equal-eight-type profiles c=(s,...,s), the exact maximum is 50s^2-8s, whereas the gate is 48s^2+12s. This proves these profiles for s<=10 (n<=83), improving the previous sufficient range s<=5. For s>=11 the scalar upper-bound approach cannot suffice, because the exact maximum is attainable.

## 5. Stronger obstruction to the bare individual-pair clone gate

The following 11-vertex literal cyclic rows (row index starts at 0) have a full odd star 012x, outsider types 0 through 7 in order, and (P_01,P_02,P_12)=(14,14,14). The verifier checks these claims.

```
1 4 3 7 5 2 6 9 10 8
0 8 7 3 9 2 10 6 5 4
0 7 4 8 10 1 9 5 6 3
0 2 1 5 4 10 8 9 7 6
0 5 9 2 7 3 1 6 10 8
0 9 1 7 4 6 10 8 3 2
0 4 2 5 1 3 8 9 10 7
0 3 1 4 6 8 10 5 2 9
0 4 5 9 10 6 2 7 3 1
0 6 1 5 7 2 3 4 10 8
0 4 5 6 1 9 2 7 8 3
```

Clone every type s times. In each type class choose which core pair is omitted among the two planar core-pair quartets between two copies: a 1+2 split can omit any chosen pair. Keep that split for the successive cloning of that class. Allocate the omitted pairs among the eight classes with frequencies 3,3,2. Then each P_ab is at least 14s^2+5 binom(s,2), which exceeds floor((8s+1)^2/4)=16s^2+4s when s>=14. Thus even testing all three individual pair thresholds (without the planar-degree difference improvement) cannot close all profiles. This is only a method obstruction, not a counterexample to the degree-augmented gate or Archdeacon's conjecture.

## 6. Reproduction

The compressed archive is split into [part 1](../sims/exact-frontier67.tar.gz.b64.part1) and [part 2](../sims/exact-frontier67.tar.gz.b64.part2). Concatenate the two parts, base64-decode and extract:

```sh
cat exact-frontier67.tar.gz.b64.part1 exact-frontier67.tar.gz.b64.part2 | base64 -d > exact-frontier67.tar.gz
sha256sum exact-frontier67.tar.gz
tar -xzf exact-frontier67.tar.gz
python3 certify67.py /path/to/cadical /path/to/lean
```

Decoded archive SHA256 c41dfa0c779cc2b97a7420ef2deb7d90f86563600f9dfae75c6d06d2a934156d; Git blob 10b53b407f8242954dc012545c2c79d357230336 (the concatenated remote data has been checked against this blob ID). Archive includes the literal witness table, CNF encoder, frontier and certificate verifier, and Lean LRAT checker. Reproduction was successful locally with the CaDiCaL bundled with Lean 4.36.0-rc2; all 92 proofs checked. No external Python dependencies.

The remaining task is not to strengthen this scalar statistic, whose answer is now exact, but to exploit additional structure (planar-degree differences, more flexible parity repairs, or other invariants) on the true residual profiles. No full-original count change.
