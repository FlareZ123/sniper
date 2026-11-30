# Sharp twelve-space domination plateau over every finite field

Agent 36, 2026-11-30. Candidate companion theorem, extending the [rank-two projection code programme](projection-code-agent4.md) and [all-field ten-space theorem](binary-ten-cyclic-agent36.md). Independent identity review and comprehensive novelty assessment pending.

**Theorem.** For every prime power q and n>=24, the ordinary and total domination numbers of the disjointness graph on 12-spaces satisfy
* both equal 13 for n>=156;
* both equal 14 exactly when 84<=n<156;
* both are at least 15 for 24<=n<84.

The general lower bound, including ordinary domination, is independently reconstructed in [review and fractional threshold extension](fractional-domination-agent36.md). For q>=7 the rank-two probability bound in [Agent 4](projection-code-agent4.md) is already below one: at k=12,q=7 it is (8/7)^14/(7(1-7^-2)(1-7^-12))<1, and it decreases in q. It remains to construct fourteen centres in dimension 84 for q=2,3,4,5.

## 1. Algebraic certificate criterion

Let K=F_(q^12), and take a 7 x 14 matrix G over K, with all seven-column minors nonzero. Let C be its K-linear row code. Then C has dimension seven and minimum support size eight. The fourteen coordinate K-lines map injectively and pairwise disjointly into K^14/C, an 84-dimensional F_q-space.

A common 12-space transversal would lift to a 14-dimensional F_q-space L with coordinate projections of dimension one, and L intersect C would have F_q-dimension at least two. Two independent words x,y in this intersection are K-independent: if y=lambda*x for lambda outside F_q, a nonzero coordinate has F_q-rank two. Thus there are K-independent functionals a,b on K^7 with x=aG,y=bG, and every nonzero pair (a(g_i),b(g_i)) belongs projectively to PG(1,q). For each i, choose an F_q-projective homogeneous linear relation (u_i,v_i) with u_i a(g_i)+v_i b(g_i)=0, assigning any one for zero pairs. Each relation class has size at most six, by the seven-column minor condition. In particular there are at least three nonempty classes.

It therefore suffices that every 14 x 14 matrix whose i-th row is (u_i g_i^T,v_i g_i^T), where [u_i:v_i] ranges over PG(1,q) and each class has size <=6, is nonsingular. PGL(2,q) acts sharply triply transitively on the q+1 projective points, so one may normalize the first three distinct colours to (1,0),(0,1),(1,1) and test every injection of further classes into the unused q-2 colours. This is an exact finite certificate. No common transversal implies total domination, and the same centres work after embedding the ambient 84-space in any higher dimension.

## 2. Binary cyclic construction

Let K=F_2[z]/Phi_13(z), alpha the class of z. The order of 2 modulo 13 is twelve, so Phi_13 is irreducible. The first thirteen generator columns are

    g_i = (alpha^(i e))_{e in E},  0<=i<13,
    E = (0,1,2,3,5,6,7).

The fourteenth column is the coordinate vector for exponent 1, i.e. (0,1,0,0,0,0,0)^T.

The independent [binary verifier](../sims/verify-binary-k12-agent36.cpp), blob d461b1db98e57d938569a36049c5468c78fc54b0, checks all 3432 seven-column minors and all 441,441 unordered three-colour partitions with class sizes <=6. All pass. The program uses exact binary polynomial arithmetic modulo Phi_13, checks every field inverse and verifies all full matrices without cyclic symmetry reduction. Thus the binary case is established by the criterion above.

## 3. Frobenius-orbit constructions for q=3,4,5

Write K=F_p[X]/(X^d+f(X)) with d=12 log_p(q), and let alpha be the class of X. The low-coefficient integer f encodes its base-p coefficients in increasing degree. In the following table alpha is primitive, checked by traversing all Q-1 distinct nonzero powers, Q=q^12.

| q | p | d | f | seven exponents a_j |
|---:|---:|---:|---:|---|
| 3 | 3 | 12 | 215 | 355866,58556,396668,493703,157208,47369,166717 |
| 4 | 2 | 24 | 27 | 5156913,10834967,9953852,1014223,453565,8185012,15425212 |
| 5 | 5 | 12 | 138 | 90290481,197357074,64044374,26774825,7240301,31399746,141557366 |

Let v=(alpha^a_j) in K^7. The first twelve columns are v, v^q, v^(q^2), ..., v^(q^11), componentwise. The last two columns are the first and second coordinate vectors. The field automorphism x -> x^q cyclically permutes the first twelve columns and fixes the last two, as well as every scalar in F_q. Hence applying it to every entry of a colour matrix and permuting the rows gives the colour matrix for the rotated word. Nonsingularity is invariant. Thus it is enough to check one representative of each orbit of unordered partitions under rotation of the first twelve positions, with both final positions fixed. For each representative, normalize three distinct labels and exhaust every assignment of remaining colours as described in section 1. Even if a partition stabilizer identifies some of these assignments, keeping them all is harmless.

The independent [full-matrix verifier](../sims/verify-frobenius-k12-agent36.cpp), blob fca3f6264b43a03d4450b55e6204184ae697503a, verifies all 3432 minors per field, then canonicalizes partitions as restricted-growth words by lexicographically comparing every rotation after first-appearance relabeling. This is independent of the discovery program's sorted-mask canonicalization. The discovery used 7-variable reduced determinants; this verifier checks the actual full 14-variable matrices by backward Gaussian elimination, after an invertible row operation puts G in systematic form. It does not import any discovery output except the explicit seed exponents.

Exact arithmetic uses exponents of alpha, with Q-1 reserved for zero. To justify the field: the quotient ring has exactly Q elements, and a full multiplicative cycle of length Q-1 exhausts all its nonzero elements, all of which are then units. The resulting ring is a field and alpha is primitive. Its q-element subfield has nonzero exponents multiples of (Q-1)/(q-1). The Zech table stores log_alpha(alpha^e-1), including zero at e=0. Multiplication and division are exponent addition and subtraction modulo Q-1, and subtraction of nonzero unequal alpha^a,alpha^b is alpha^b*(alpha^(a-b)-1). In odd characteristic the negative of a nonzero element shifts its exponent by (Q-1)/2. All exponent arithmetic fits 32-bit unsigned integers except Frobenius multiplication, which explicitly uses 64-bit. The field and orbit tables are generated from scratch; no external data, random sampling, or floating point enters the proof.

## 4. Executed independent full certificates

| q | Unordered partitions, class size <=6 | Frobenius partition representatives | Full colour systems checked | MDS minors | Result |
|---:|---:|---:|---:|---:|---|
| 2 | 441441 | no reduction | 441441 | 3432 | PASS |
| 3 | 9473464 | 789882 | 789882 | 3432 | PASS |
| 4 | 48131083 | 4012163 | 7987478 | 3432 | PASS |
| 5 | 111039929 | 9255658 | 53090606 | 3432 | PASS |

For q=5 the independent run used four disjoint contiguous ranges of the canonical partition list, with representative counts 2313914,2313915,2313914,2313915 and colour-system counts 12837378,13053519,13464432,13735277. Every shard passed. These counts sum to 9255658 and 53090606 respectively. The table files created in that run (little-endian Linux, same compiler and machine for all shards) had SHA-256 values 542a8f774c6bf29cacc6a640cef2fe174276261c42d8924bffb4725be11d16c6 for exact-zech-5.bin and 6eed94859ed1f586249e97e39f8fb291dbe5e1481bf326bad9374c4d322dff1e for exact-patterns-5.bin. They are regenerated, not stored in the repository.

Reproduction from this problem's directory, on Linux, with assertions enabled:

    g++ -O3 -std=c++17 sims/verify-binary-k12-agent36.cpp -o /tmp/binary12
    /tmp/binary12
    g++ -O3 -std=c++17 -fopenmp sims/verify-frobenius-k12-agent36.cpp -o /tmp/frob12
    mkdir -p /tmp/frob12-exact
    OMP_NUM_THREADS=4 /tmp/frob12 3 0 1 /tmp/frob12-exact
    OMP_NUM_THREADS=4 /tmp/frob12 4 0 1 /tmp/frob12-exact
    OMP_NUM_THREADS=4 /tmp/frob12 5 -1 1 /tmp/frob12-exact
    for i in 0 1 2 3; do
      OMP_NUM_THREADS=4 /tmp/frob12 5 "$i" 4 /tmp/frob12-exact || exit 1
    done

Use a fresh cache directory, or regenerate both field and partition data with shard=-1. The q=5 preparation uses about 2 GB of RAM plus cache files; the split was motivated by the local 45-second per-command limit. It is not a mathematical restriction. This completes the exact threshold theorem.

## 5. Discovery insight and remaining questions

The binary construction arose from enumerating exponent sets of a prime-order cyclic orbit and one fixed coefficient functional. The q=3,4,5 searches used a new semilinear symmetry: the twelve Frobenius conjugates of one random seed and two F_q-rational fixed columns. A double-circulant multiplicative order-seven orbit had hundreds of singular systems across random examples and was discarded; the Frobenius orbit has a far smaller typical obstruction count and permits exhaustive rank certificates after orbit reduction.

The three- and four-element field seeds and five-element field seed are explicit; no heuristic search is part of their proof. The result extends the sharp even-k plateau from k=4,6,8,10 to k=12 for every prime power. Higher even dimensions and the remaining odd-dimension threshold gaps remain open; the new fractional lower bound in the linked review narrows the latter. This is a companion domination result, not a resolution of the original generalized q-Kneser gonality question.
