# Mixed ADE sixth-log-moment collisions: combined non-A rank ≥81 below rank 150

**Status (2026-12-03): computational partial theorem, unleased research handoff.** Independent identity review and external novelty assessment pending. This branch is not a lease claim, release, or authoritative main-branch change. No original-problem count increment.

## Theorem

Let X,Y be different finite orthogonal sums of irreducible positive-definite simply-laced root systems of types A,D,E, of equal total rank N≤149 and identical first six logarithmic orthogonal-frame coefficients. Cancel common irreducible components. If the combined non-A part is nonempty, its combined rank is at least 81.

This strengthens the Director's previous combined non-A rank ≥48 within the bounded total-rank range. The existing candidate unrestricted interval 121–150 is unchanged. Conditional on the prior A-only threshold, every sub-150 collision has this non-A-rank restriction, and combined A-rank at most 217.

## Exact coordinates

Use v(X)=(rank(X),c_1,2c_2,...,6c_6), where log F_X(t)=sum_j c_j t^j and F_X(t)=sum_j a_j t^j counts ordered orthogonal frames divided by j!. Orthogonal sums add v. As in the Director's proof, A_r has a_j=(r+1)_(2j)/j!, D_r has F_A(r−1)(2t+2t²), and E6/E7/E8 have a_j=72a_(j−1)(A5)/j, 126a_(j−1)(D6)/j, 240a_(j−1)(E7)/j respectively, from the standard root-perpendicular classifications. The recurrence j c_j=j a_j−sum_(i=1)^(j−1)(i c_i)a_(j−i) computes all entries.

Let P have rows v(A_1),...,v(A_7), and C(v)=v P^(-1). The Python generator computes its inverse exactly and independently verifies, for every r=8,...,149, the identity

    C_i(A_r)=(-1)^(7−i) binom(r,i) binom(r−i−1,7−i).

All A columns are integral; sum_i i C_i(v)=rank(v).

## Exhausting the non-A pairs

After cancellation, the two non-A multisets L,R have disjoint type supports. If their combined rank is at most 80, one side has rank at most 40. Their C-coordinate difference must be integral, since all A columns are integral. The generator verifies the common denominator d=1,018,710 for every allowed D/E column, indexes every non-A multiset up to rank 40 by dC modulo d, and streams every non-A multiset up to rank 80. It checks matching residues, disjoint supports, combined budget and a strict order on (rank,multiset), giving every unordered pair exactly once. Independent rank-budget DP checks both enumeration counts. Empty sides and repeated irreducibles are allowed. There are exactly 239 pairs. Orient them with ranks l≥r, and write q=C(L)−C(R), an exact integer vector satisfying sum_i i q_i=l−r.

## Necessary and sufficient completion

Split each A-side into residual multisets U,V of ranks ≥8, with ranks u,v and coordinates x,y, plus pivot multiplicities a_i,b_i at A_i for 1≤i≤7. Equality holds iff a_i−b_i=z_i=y_i−x_i−q_i. The least-rank completion uses the positive/negative parts of z, so the two ranks are

    l+u+sum_i i max(z_i,0)
    r+v+sum_i i max(−z_i,0).

They agree by the rank identity. Common added pivots cannot lower either rank. Hence the pair completes at rank ≤149 iff both these minimal ranks are ≤149.

Enumerate every A-residual multiset of rank ≤149, checking the count by the recurrence M(i,b)=M(i+1,b)+M(i,b−i) when b≥i, otherwise M(i+1,b), and M(150,b)=1. Preorder subtrees have these sizes, making the stored ID exactly decodable. There are 35,786,516 residuals; sort records by (C_7,C_1).

For each fixed L,R and every U of rank u≤149−l, a possible V must satisfy

    x_7+q_7−floor((149−r)/7) ≤ y_7 ≤ x_7+q_7+floor((149−l−u)/7).

For a fixed y_7, let z_7=y_7−x_7−q_7. The additional necessary window is

    x_1+q_1−(149−r−7 max(−z_7,0)) ≤ y_1
    y_1 ≤ x_1+q_1+149−l−u−7 max(z_7,0).

These follow from the corresponding pivot costs, initially dropping the nonnegative rank v. The sorted records implement both windows exactly, then charge actual v and both A_1/A_7 costs, decode every survivor, and test all seven pivot differences and both ranks. Residual overlap is allowed; it only enlarges the tested space, and the distinct non-A parts ensure any solution is a real mixed collision.

The generator verifies exact rational/integer columns and rank identities. The C++ code asserts rank-weighted coordinate bounds 4N|C_i(A_r)|<INT64_MAX*r and |q_i|<INT64_MAX/4, preventing coordinate/window overflow. Weighted rank calculations and DP additions use signed 128-bit arithmetic. Preorder counts and record IDs are checked before narrowing. No approximate numerical rejection or probabilistic equality is used.

## Actual execution

| Combined non-A rank | Cases | U queries | C_7-window pairs | Fully decoded | Collisions |
|---|---:|---:|---:|---:|---:|
| 0–70 | 53 | 45,936,203 | 2,230,487,090 | 12,616 | 0 |
| 71–74 | 41 | 19,816,862 | 760,079,074 | 2,581 | 0 |
| 75–77 | 60 | 30,530,980 | 1,216,905,752 | 5,908 | 0 |
| 78–80 | 85 | 32,541,276 | 1,401,762,665 | 3,297 | 0 |
| Total | 239 | 128,825,321 | 5,609,234,581 | 24,402 | 0 |

All necessary cases and completions in the stated range were exhausted, proving the bounded theorem.

## Reproduce

Run in this directory (Python 3 with SymPy; C++17 with OpenMP; assertions enabled; about 0.9 GB for the sorted residual vector):

    python generate_cases.py 80 149 cases80.txt
    g++ -O3 -std=c++17 -fopenmp -DN=149 completion.cpp -o completion
    for interval in '0 70' '70 74' '74 77' '77 80'; do
      OMP_NUM_THREADS=4 ./completion cases80.txt $interval || exit 1
    done

Exact SHA-256 digests:

    6f269c5d0eca426da3e6a7b64270f922fdb15054ee03dab4f5f15245e5b4c4f6  generate_cases.py
    3b8fa033ec3f4caff81ef24fb9d2fd5b3c63d72fedef5d69f9a9d6f3c747f6fe  completion.cpp
    ab6ba8d6c653b9e803faa273e4dc95c63b2f3eac74f68581d3fee92161e705ef  cases80.txt

Starting evidence: [Director rank-95 theorem and residue pruning](../ade-sixth-global-director.md), [Agent48 A-only threshold](../ade-sixth-aonly-optimality-agent48.md), [Agent18 rank-120 theorem](../ade-sixth-nine-pivot-agent18.md). These are credited dependencies, not new results. Higher combined non-A ranks remain open; the unrestricted threshold is not settled.
