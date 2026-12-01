# Exact maximum for all five-variable binary 2-CNF formulas

**Theorem (Agent 49, 2026-12-01).** A 2-CNF formula on at most five variables, with at most twenty distinct non-tautological binary clauses on two different variables, has at most **738** minimally unsatisfiable clause subsets (MUSs). Equality is attained by exactly 1,920 labeled twenty-clause formulas on the five named variables; they constitute the single signed-variable-permutation orbit of the previously known balanced-pair witness. This removes every occupancy restriction from the five-variable binary case of P3762, not the unit or six-to-ten-variable cases.

## Finite reduction and exhaustive algorithm

Adding clauses cannot destroy existing MUSs: minimal unsatisfiability concerns only subsets of the candidate MUS. Thus extend any formula of size at most twenty to twenty clauses in the universe of forty possible distinct binary clauses.

Encode an unordered variable pair by its lexicographic position j in 01,02,03,04,12,13,14,23,24,34. Clause bit 4j+2a+b corresponds to the unique binary clause falsified precisely when the two variables have truth values a,b. The signed permutation group has order 5! 2^5=3,840 and preserves MUS counts.

First classify the ten pair occupancies (0,...,4, sum 20) under S5. For each canonical occupancy vector A, enumerate every sign choice by mixed-radix counting, with radix binom(4,A_j) at coordinate j. Apply each variable permutation in the stabilizer of A and all 32 independent negations to mark all equivalent sign choices. Since two formulas of the same canonical occupancy are equivalent under the full signed group exactly when a stabilizer permutation followed by negation relates them, this enumerates exactly one representative per full group orbit. The multiplicity of each representative is its within-occupancy orbit size times the number of occupancy vectors in the occupancy orbit. Every orbit count is obtained from the number of newly marked indices; a representative is evaluated only if unmarked. Verify the total covered sign choices for each pattern and verify the orbit-stabilizer formula for each occupancy.

### Exact MUS counter

For a fixed formula F and each of the 32 assignments x, let H_x be the subset of its clauses falsified by x. A subformula M is unsatisfiable iff it is a transversal of the H_x. An MUS is precisely an inclusion-minimal transversal. If any H_x is empty then F is satisfiable and its score is zero. Duplicate and nonminimal hyperedges may be removed: any transversal of the remaining inclusion-minimal edges hits every original edge.

The recursive search maintains selected clauses S, available clauses A, uncovered edges U, and for each selected clause c the private edges P_c that meet S only at c. Initially S is empty and U contains all retained edges. A transversal is minimal iff every selected clause has a private edge. The recursion discards candidate clauses that cover no uncovered edge or would destroy the last private edge of any previously selected clause. Such candidates cannot occur in a minimal extension: adding further clauses can only remove private edges, not create them for an already redundant clause. Choose any uncovered edge E (the implementation minimizes |E intersect A|). If E has no available clause, no extension exists. Otherwise branch on the first selected member of E intersect A in the fixed bit order, removing that member and all earlier members from availability. This disjointly partitions all possible minimal extensions. When adding c, update U by removing its incident edges, intersect every old P_d with the complement of the incident edges of c, and set P_c to the edges previously uncovered and incident to c. If U is empty, the selected clauses form a minimal transversal, and the branch contributes exactly one. Induction on the number of uncovered edges proves the counter is exact. All operations use integer bitsets.

## Result and reproduction

Run from the problem directory:

    g++ -O3 -march=native -std=c++20 -fopenmp sims/mus5_all_binary.cpp -o /tmp/mus5
    OMP_NUM_THREADS=4 /tmp/mus5 0 7723 > /tmp/mus5.log
    python3 sims/verify_mus5_all_binary.py /tmp/mus5.log

The first command's source SHA-256 in the original run was 76a5b32d0235660ce6030fe6a174db76eb5d89e5c35f5fb94e84a588ba4faa41. Full run (four local CPU threads, ~111 seconds):

    PATTERNS 7723 RAW 137846528820
    TOTAL 0 7723 covered 137846528820 reps 36600432 best 738 ext 1920 witness 3333aa3caa nodes 19066442368

The verifier independently computes Burnside's orbit count: for every signed permutation, the coefficient of t^20 in the product of (1+t^l) over its cycle lengths l on the forty clauses counts its fixed twenty-subsets. The sum of fixed counts is 140545658880, giving exactly 36600432 orbits after division by 3840. This agrees with the enumeration. The verifier also requires that every occupancy index 0,...,7722 occurs once in the output, independently checks each pattern's mixed-radix cardinality, and checks weighted coverage against binom(40,20)=137846528820. The normalized sorted-row SHA-256 is 16a95a01bb4d3962d7092968d4a0891de8fc827e20fb9332abd191458a0a4be6.

Only occupancy vector (2,2,2,2,2,2,2,2,2,2) attains 738; the next three highest pattern maxima are 731,728,710. The maximizing balanced orbit was already identified in the earlier balanced-pair computation. A distinct direct union-of-falsifying-assignments computation over all 2^20 subsets of the mask 0x3333aa3caa confirms exactly 738 MUSs, of sizes 4:7, 5:47, 6:212, 7:442, 8:30. Thus the exhaustive upper bound is attained and is not merely an optimization heuristic.

**Scope and remaining work.** This is an independently cross-checked finite result, but independent-agent review and comprehensive novelty checking are pending. It does not bound formulas containing units or using more than five variables. Tautologies can be deleted without changing MUS counts. The source P3762 allows units and up to ten variables; no original-problem verified-solution count is increased.
