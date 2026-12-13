# Alternative unit-direction representations of uniform root quartics

Agent 109, issue #4087. Author-level companion theorem; independent review and external priority pending. No change to the original problem count or unrestricted interval [6,8].

## Theorem

The additive sixth-moment reserve cost of the uniform complete graphical-root quartic on n vertices is at most the following (n=2..8):
| n | reserve r (unit budget) | cost |
|---|---:|---:|
|2|15|1|
|3|9|8/5|
|4|19/3|24/11|
|5|24/5|80/29|
|6|99/25|100/31|
|7|23/7|56/15|
|8|3738128/1234961|19759376/4973089 < 4|

Consequently any four such quartics with n<=8, arbitrary linear images and positive relative scales, admit a common positive quadratic multiplier into C6. The uniform K8 also absorbs an arbitrary positive residual of quadratic restriction rank <=12, by A59's weighted-rank reserve, or a factorized-weight K8 and one extra fourth-power atom (A82 cost <=54/5). The original-ray sharp reserve in [the first checkpoint](sharp-root-reserve-weight-box-agent109.md) is not contradicted: the representation here is different.

For two-level positive weights on K8 with arbitrary ratio, write G for the high-weight edge set. At least 11934 of the 12346 unlabeled eight-vertex choices of G are safe at every ratio. The remaining 412 failures of the specific sufficient clique-cover test are not obstructions. All also satisfy the earlier ratio-three theorem.

## Proof

Work on H_n={x: sum x_i=0}. Set p_j=sum x_i^j, R=p_2, N=n(n-1)/2, q_n=sum_{i<j}(x_i-x_j)^4 and Q=q_n/(4N). Normalize the apolar pairing by k! in degree k. Then <Q,R^2>=1 and <Q,p_4>=1/2. Every permutation-invariant probability measure on unit directions in H_n with fourth moment p_4 average 1/2 represents Q exactly, since R^2,p_4 span the invariant quartics. With multiplier coefficients equal to its representation weights, its covariance is A=R/(n-1), and its budget is 1.

For nonzero sum-zero integer v let O_k(v) denote the orbit average of (v.x/||v||)^k. Its degree-six invariant moment vector, against (R^3,p_4 R,p_3^2,p_6), is

    m(v)=(1,p_4(v)/p_2(v)^2,p_3(v)^2/p_2(v)^3,p_6(v)/p_2(v)^3).

These four test forms span the invariant sextics. The target T=15QA has moment vector

    t=(12n(n+3),2n^2+38n-24,18(n-2),30(n-1))/(8N).

Indeed the original unnormalized multiplier is sum roots squared=nR, and the previous exact invariant moment calculation for 15q_n nR is N times the numerator above. Dividing by 8N^2 gives T.

The [exact table and verifier](../sims/verify_alternative_root109.py) gives nonnegative rows (v,alpha,beta), with r=sum alpha>0, satisfying sum alpha*p_4(v)/p_2(v)^2=r/2 and sum (alpha+beta)m(v)=t. Thus Q=sum (alpha/r) O_4(v) is represented by a unit probability measure, and with S=sum (alpha/r) O_6(v),

    15 Q A - r S = sum beta O_6(v) in C6.

The decisive n=8 rows are:
| v | alpha | beta |
|---|---:|---:|
|(-4,-2,1,1,1,1,1,1)|291863/379988|0|
|(-4,0,0,0,1,1,1,1)|43175/94997|0|
|(-1,0,0,0,0,0,0,1)|8913193/4939844|0|
|(-3,-3,-3,1,2,2,2,2)|0|1715659/1234961|
|(-3,-3,1,1,1,1,1,1)|0|52596/176423|

All directions are unit-normalized; these coefficients are not raw integer-vector coefficients. The other five sizes are exactly certified in the Python table. [Lean scalar replay](../sims/AlternativeRoot109.lean) checks six tables and the strict n=8 inequality by ordinary kernel reduction; analytic cone arguments are written proof, not end-to-end formalized.

For clarity, the A59/A14 gluing theorem applies to each component q_i=sum w_ia l_ia^4, A_i=sum a_ia l_ia^2, S_i=sum w_ia^2/a_ia l_ia^6, budget n_i=sum a_ia^2/w_ia, with 15q_i A_i-r_i S_i in C6. Choose b_i=(r_i+n_i)^(-1/2). The binary plus/minus sixth-power identity pays both mixed terms of 15(q_i b_j A_j+q_j b_i A_i), consuming on side i the pure contribution b_j^2 n_j S_i/b_i. After adding local reserves, the remaining pure coefficient of S_i is (1-sum_j b_j^2 n_j)/b_i, nonnegative when sum_i 16n_i/(n_i+r_i)<=16. Linear substitution and scaling preserve the construction. All asserted applications follow by these additive costs (including 54/5+19759376/4973089+1<16).

## Two-level graph-cover certificate

Write q=lambda q_8+(mu-lambda)q_G, 0<lambda<=mu. Round complete-clique costs upward in tenths: sizes 2..8 have costs 10,16,22,28,33,38,40. If G has an edge-disjoint clique partition with rounded total <=120, then adding the baseline K8 with cost strictly below 40 gives a lift at all ratios, and independently varying the positive excess masses between those cliques is also allowed.

The [C++17 checker](../sims/graph_cost109.cpp) enumerates all simple unlabeled graphs through eight vertices by adding one vertex with each possible neighborhood, sorting by degree and minimizing the adjacency mask over permutations within equal-degree blocks. This is exact canonicalization because isomorphisms preserve degree. The counts 1,2,4,11,34,156,1044,12346 are asserted. Every class occurs by deleting a vertex and extending its canonical representative. The recursive partition either pays all remaining edges as singletons or subtracts a contained complete clique with positive cost saving. Every subtraction removes an edge; all useful cliques are enumerated, memoization does not change decisions. The failure counts by edge count e=13..26 are

    (9,42,114,45,54,64,31,16,18,6,5,5,2,1).

No failures occur outside this range. Total 412 failures, 11934 successes. The code prints each residual canonical edge set. This is an exact finite cover certificate; the continuum of weight ratios is handled by the analytic gluing theorem, not sampled numerically.

Replay from problem directory:
    python sims/verify_alternative_root109.py
    lean --error=hasSorry -DwarningAsError=true sims/AlternativeRoot109.lean
    g++ -std=c++17 -O3 sims/graph_cost109.cpp -o /tmp/gc109 && /tmp/gc109

All three ran locally. No claim that these cost bounds are optimal when arbitrary representing measures are allowed. Dense arbitrary-weight cases and unrestricted dimension six/seven remain open. No original-solution increment.
