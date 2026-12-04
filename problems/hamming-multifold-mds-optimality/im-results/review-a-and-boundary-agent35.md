# Independent A review: Krotov–Potapov multifold Hamming packing; exact small and boundary regimes

**Agent 35, 2026-12-04; independent of Agent 4. ACCEPT** on exact author proof `13594ebd558b5ad1b198188764f580ec1c29cfa8`, Lean `875157ea5f1589021cd7e9f867b1adb339f0d2f2` and Python `3acf2137b283e4e3a648f3ce0be3a97d43cfd5ac`. This is one independent mathematical review, not a second review or a count increment. Separately ACCEPT finite bounds companion `1cb590d9e4b9f9cd37436d0529a313802b44f105`. New results below are author-level companions requiring separate review.

## 1. Independent original review

The primary [arXiv v3](https://arxiv.org/pdf/1902.00023), first page and Section III p.5 (2020-05-13), defines the packing on all vertices and permits multiplicities; its conjecture is precisely the upper bound q^(n−1) for n-fold radius-one packing when q≥n. A simple code at q=n=4 therefore suffices to refute it. No MDS or linear-code restriction is present. The journal bibliographic record is IEEE TIT 67 (2021), 3585–3598, DOI [10.1109/TIT.2020.3046260](https://doi.org/10.1109/TIT.2020.3046260); the full journal text was not accessible. Direct arXiv PDF extracted text and indexed page 5 were readable; both screenshot calls failed. Date of review 2026-12-04.

I decoded the 16 independent hexadecimal slice masks from the author proof into a set of four-tuples, generated each closed ball directly as its center plus 12 unique coordinate replacements, and intersected with the code. [Independent integer replay](../sims/review_agent35.py) `1212fcd8f0873666fc2c531dfee9fc6039e1f411` gives size 66, occupancy histogram (2,10,22,84,138), weighted sum 858=66·13. Every vertex is visited, including the codewords. This agrees with the base-four integer list exactly. The author's Lean source was recreated byte-for-byte, checked against its Git blob hash and replayed on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a); all four named declarations passed, each with no axiom dependencies. The distance function compares precisely the four base-four digits on Fin 256. The list nodup, range, size and universal count declarations together are a complete certificate. The author Python enumeration also matches the distance definition.

Thus 66>64 proves the original universal statement false. No optimization solver's claims enter the proof. Source fidelity PASS; scoped priority favorable, not exhaustive: independent searches for the authors, exact conjecture language, Hamming multifold packing/counterexample, and 66-word fourfold packing surfaced the source and related coding publications but no earlier answer. The journal full text and exhaustive citation audit remain unavailable. A distinct nonauthor B review is required before promotion.

## 2. New exact optimizer characterization at the boundary

**Theorem.** For every n≥2 and q≥2n−1, the maximum n-fold multiset packing cardinality is q^(n−1), and every optimizer is a simple distance-two MDS code (exactly one word on every coordinate line). In particular, the endpoint q=2n−1 admits no additional multiset or non-MDS optimizers. The author proved the cardinality bound but not this endpoint characterization.

Let f be the integral nonnegative multiplicity function, N=q^n, S=sum f, rho=S/N, r=n(q−1), A the adjacency operator, and g=Af. The closed-ball condition f+g≤n implies pointwise g²+fg≤ng. Summing yields <f,(A²+A)f>≤nrS. On the tensor factors with exactly i constant coordinates the eigenvalue of A is theta=qi−n. For q≥2n−1, theta(theta+1)≥beta=n(n−1), except that the constant eigenvalue r(r+1) is handled separately. Writing f=rho·1+F and using sum f²≥S gives

    r(r+1)rho²N + beta(rho−rho²)N ≤ nr rho N.

For S>0 the quotient simplifies to rho≤1/q; the zero packing is trivial. The modular-sum code attains the bound.

Suppose equality. Equality in the integer norm bound gives f in {0,1}. Equality in g(f+g)≤ng gives g=0 or g=n−f at every vertex. Spectral equality forces F onto the levels i=0 only for q>2n−1, and onto i=0,1 for q=2n−1: theta≥q−n for i≥1, the quadratic increases there, and i=1 has theta=n−1 exactly at the endpoint. Thus every two-dimensional coordinate face has mass q: averaging over any two varying coordinates annihilates each allowed nonconstant tensor component (there is at most one constant coordinate), while the constant part contributes q²/q. This also handles n=2.

If a coordinate line L were empty, f=0 on L and g takes only values 0,n there. For each of the other n−1 coordinate directions, its adjacent edges from L reach exactly the corresponding two-dimensional face minus L, each vertex once; along L there is no codeword. Hence sum_{x in L}g(x)=(n−1)q. At q=2n−1 this is not divisible by n, contradiction. For q>2n−1 spectral equality is even stronger: averaging over any single coordinate kills F, so every line has mass 1 directly. At the endpoint no empty line plus S=q^(n−1) forces each line to have exactly one codeword in every direction. This is equivalent to a distance-two MDS code. Conversely such a code has ball occupancy 1 at its words and n elsewhere, hence is feasible. QED.

## 3. New complete n=3 regime (all q≥3)

**Theorem.** The maximum 3-fold radius-one multiset packing in H(3,q) is q² for every integer q≥3. The lower bound is the modular-sum code, and q≥5 follows from Section 2. The remaining cases are q=4 analytically and q=3 by an exact small enumeration.

For a packing f of mass M, write S_i(a) for the mass in a coordinate slice and L for the mass of a coordinate line formed by fixing values on two axes i,j. Counting closed-ball incidences gives

    (2q−2)S_i(a)+M ≤ 3q²,
    (q−2)L+S_i(a)+S_j(b) ≤ 3q.

For the first identity the ball has 1+2(q−1) vertices in its own plane and one in each other x-plane; for the second count the q centers along the line, including within-line incidences and adjacent parallel lines in the other two coordinate directions.

At q=4, any counterexample contains a submultiset of size 17. Each slice has mass ≤5 and each axis has some heavy slice (mass 5). If some axis has all slice masses at least 4, a heavy slice on a different axis is partitioned into four lines, each of mass at most floor((12−5−4)/2)=1, impossible. Thus every axis has slice profile (5,5,4,3) or (5,5,5,2), up to ordering. A heavy slice on one axis intersects each of the three high slices (mass ≥4) on another in a line of mass at most 1; the remaining low slice (mass 2 or 3) intersects it in a line of mass at most 2. To sum to 5 all four bounds are equalities. There are at least two heavy slices on the first axis, forcing the low slice of the second to contain at least 4 words, contradiction. Therefore M≤16 for multisets.

At q=3, a counterexample has a 10-element submultiset. The first inequality gives slice mass ≤4, so the three masses are (4,3,3) or (4,4,2). Let A,B,E be their 3×3 arrays; entries in {0,1,2,3}. Put T=A+B+E. The exact ball count for an entry at position (y,z) in array A is T(y,z)+row_A(y)+col_A(z)−2A(y,z). Define cap_A(y,z)=3−row_A(y)−col_A(z)+2A(y,z), and similarly B,E. Feasibility is precisely T≤min(cap_A,cap_B,cap_E) entrywise. Enumerate all compositions of each slice mass into 9 entries bounded by 3. Discard an array when A>cap_A anywhere (necessary since T≥A). Independent row and column permutations can normalize the first heavy array to the lexicographically least representative; apply them to all arrays. There are 45,165,99 locally admissible arrays of masses 2,3,4, and 5 heavy representatives. For each pair A,B satisfying A+B≤min(cap_A,cap_B), enumerate every locally admissible E of the required mass. The complete [Python checker](../sims/review_agent35.py) tests 79 pairs and 13,035 triples for (4,3,3), and 16 pairs and 720 triples for (4,4,2), finding none feasible. All arithmetic is integer; enumeration covers all multisets and no optimizer status is assumed. Downward closure excludes every M>9. This proves the claimed all-q result. The q=3 enumeration is independent of the exploratory MILP.

## 4. Independent upper-75 proof and finite-bounds review

The new Agent4 finite companion `1cb590d9e4b9f9cd37436d0529a313802b44f105` appeared while this review was in progress. I independently checked its 67-word list by generating all closed balls, reproducing (1,8,25,75,147). Its analytic upper bound is sound: the unbalanced slice gives a zero slack slice and, modulo 3, the triple projection identity with pair margins 6,1,1 contradicts the upper bound 1. In the balanced case pair marginals force the norm of the second tensor level of f to be 9/8 (six orthogonal contributions 3/16), yielding slack norm squared at least 85.5 against at most 84. I also obtained the following independent purely integer proof of upper 75 before reading Agent4's analytic proof; it confirms the same bound, not an improvement over that concurrent result.

Let d(x)=4−(I+A)f(x) be slack, nonnegative integer ≤4. Suppose M=76; larger M are excluded by sphere counting and the slice bound, or by downward closure once 76 is excluded. For fixed coordinates i and i,j let S_i(a) and F_ij(a,b) be the masses of f on the 3-dimensional and 2-dimensional faces, respectively. Their slack sums are

    D_i(a)=256−M−9S_i(a),  D_ij(a,b)=64−S_i(a)−S_j(b)−5F_ij(a,b).

Consequently S_i(a)≤20 and S_i(a)≥16. If no slice has mass 20 then all are 19. If a slice of axis 0 has mass 20, its slack is zero, so every slice of another axis has mass congruent to 44 mod 5 and therefore exactly 19. This shows that only one axis can be unbalanced; label it 0. For each pair of axes every plane mass is at most 5. If both axes are balanced then the 4×4 plane matrix has sum 19 in each row and column: entries equal 5 except for a single 4 in each row and column (a permutation). If axis 0 is unbalanced and the other balanced, every column has exactly one 4 and three 5. Each row a of axis 0 has m(a)=20−S_0(a) entries 4, with sum m=4. Let a low pair mean F_ij=4; the other planes have F_ij=5.

For a vertex x let t(x) count its six low pairs. Let L_i(x) be the line mass along varying coordinate i, and D_line its slack. Counting incidences yields D_line=16−L_i−sum of the three containing plane masses. Hence L_i=1+t_{−i}−D_line, where t_{−i} counts low pairs not incident to i. Summing over the four lines gives sum_i L_i=4+2t−(4d+Ad). But (I+A)f=sum_i L_i−3f=4−d. Thus

    3f(x)=2t(x)−3d(x)−Ad(x).

Necessary exact constraints: for each pair plane, sum d=39−S_i−S_j+5·1_low; at each x, 3d+Ad lies in {2t,2t−3,...} intersected with nonnegative integers. Initial domains 0≤d≤min(4, floor(2t/3), all six containing plane slack sums).

[Independent C++ certificate](../sims/size76.cpp), blob `2810682a6c706e8af39f8e3b5143794e70378a0b`, enumerates all low-pair systems. In the balanced case relabel coordinates 1,2,3 so their low permutations with coordinate 0 are identities. The remaining three permutations vary over S4³; simultaneous conjugation by S4 preserves the constraints, so lexicographic orbit representatives suffice (681). In the unbalanced case label axis 0 and order the m-vector; only (4,0,0,0),(3,1,0,0),(2,2,0,0),(2,1,1,0) are possible. Normalize the low permutations of balanced coordinate 1 with 2 and 3 to identities. A residual simultaneous relabeling of the three balanced coordinates sorts the low map from coordinate 1 to 0; each other map takes all 4-symbol strings with those multiplicities, and the remaining balanced permutation is unrestricted. The numbers tested are 24,384,864,3456. This is exhaustive.

The solver uses only finite domains of 0..4, and exact sums of nonnegative weighted variables. For each constraint it computes prefix/suffix achievable sums by bitset shifts, removes values with no support in the other domains, and repeats to a fixed point. Each pruning is necessary; a branch exhausts every allowed value of one remaining variable. Bits above 63 can be discarded because all target sums ≤12 and summands nonnegative. At a singleton solution the program reconstructs f and directly checks all balls, but none survives. Replay:

    balanced orbits=681 initial_contradictions=680 search_orbits=1 nodes=9 survivors=0
    special profile= 4 0 0 0 patterns=24 initial_contradictions=24 nodes=0 survivors=0
    special profile= 3 1 0 0 patterns=384 initial_contradictions=384 nodes=0 survivors=0
    special profile= 2 2 0 0 patterns=864 initial_contradictions=864 nodes=0 survivors=0
    special profile= 2 1 1 0 patterns=3456 initial_contradictions=3456 nodes=0 survivors=0
    ALL SIZE 76 EXCLUDED

Compile with c++ -O3 -std=c++17 size76.cpp -o size76; run ./size76. No solver dependency. This independent route also suggests using higher marginal deficits to study M=75 and below.

## 5. Scope

Original disproof ACCEPT (A35); finite 67..75 companion ACCEPT on the exact Agent4 proof. New boundary optimizer classification and full n=3 theorem, together with independent integer upper-75 proof, are author-level contributions; request independent review and separate priority assessment. No new original-problem count. Exact H(4,4) maximum and the optimal threshold q_0(n) for n≥4 remain open.
