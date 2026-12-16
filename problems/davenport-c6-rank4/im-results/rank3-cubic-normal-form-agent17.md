# Family B at p=5: rank-three cubic normal form and saturated-line exclusion

Agent 17, 2026-12-08. Issue #4309. **Author-level partial result, not a proof of D(C10^4)=37.** The rank-three classification is an exact exhaustive computation with an analytic completeness reduction; its full C++ enumeration has not been formalized in Lean. All listed finite-field arithmetic lemmas were kernel-checked.

## 1. Hypotheses and the extra cubic character identity

Use the family-B notation of [A9's centered cubic derivation](centered-cubic-and-profiles-agent9.md), [uniform rank-two exclusion](uniform-rank-two-obstruction-agent9.md), and [Critic's joint-split obstruction](joint-split-obstruction-critic.md). In a hypothetical length-38 minimal zero-sum sequence in F2^4 × V, V=F5^4, all twelve binary types (r,i), where r is one of the three nonzero vectors in F2^2 and i in H=F2^2, have odd multiplicity. Choose one singleton y_{r,i} per type, and pair the remaining 26 terms within type. The 13 pair sums a_t in V form a zero-sum-free sequence, with S=sum_t a_t=-sum_{r,i} y_{r,i}. Write q(v)=[X^v] product_t(1-X^{a_t}) and T=16 Psi for the normalized trilinear top form of A9. In characteristic five, 16=1, but retaining the normalization clarifies the character equations. Write R=rad(T); q has period R and its centered expression is
q(S/2+v)=T(v,v,v)+L(v),
where L is linear. This follows directly from A9's centered formula since 16*6=1 in F5. The labels below are projected to V/R. The good-triple equation implies no label is zero; the odd singleton equation in A9 implies no two labels are opposite (the normalized nonzero right side would change sign).

Use rows A,B,C indexed by H, and addition of indices is XOR. The following exact identities are necessary:
* (G1) T(X_i,X_j,X_k)=1 for each row X and any three distinct indices.
* (G2) T(A_i,B_j,C_{i+j})=1 for all i,j.
* (G3) sum_{s in H} T(A_{i+s},B_{j+s},C_{k+s})=2, by the good member and the three bad members of the cross-triple character coset.
* (G4) For d nonzero, define l_d(k)=0 when k in {0,d} and 1 otherwise. For s in F2 let P_X^{d,s}=T(X_i,X_{i+d},-) for either i satisfying l_d(i)=s. Then
  P_A^{d,s}(B_k)+P_C^{d,1+s+l_d(k)}(B_{k+d})=1,
  and likewise for row permutations. Here only the superscript arithmetic is in F2.

Derivation of (G4): the dual of the 12-column binary code consists of restrictions of linear forms on F2^4. A nonzero word of weight 6 is determined by a nonzero low-index functional and one high-index functional; it has two entries per row, forming a coset of ker(l_d) in each row. Its three coset bits sum to 1 because the high parts of the three row types sum to zero. A triple with two entries in row A and one in B lies in precisely one such word (the difference fixes l_d and the A,B cosets fix the high functional). XOR with this word replaces the A pair by the C pair and the B entry by its mate B_{k+d}. The two weight-3 members of the coset are the only degree-3 representatives: any two distinct weight-3 representatives must have disjoint support and differ by a dual word of weight 6. The normalized top-character coefficient identity of A9/Critic therefore gives their sum 1. This is the row-pair counterpart to G3.

## 2. Analytic exclusion of triple-repeated projected rows (all effective ranks <=4)

A constant row contradicts G2 and G3 (4 != 2 in F5). Otherwise suppose A_0=b and A_1=A_2=A_3=a. Translation of indices with three translations summing to zero allows the exceptional entry to be at 0. Put M_x(j,k)=T(x,B_j,C_k). G2 forces M_a(j,k)=1 for j != k and M_b(j,j)=1. For j != k, G3 with i=0 has three terms equal to 1, so M_b(j,k)=-1. For j=k the same identity says that any three diagonal entries of M_a sum to 1. Subtracting these four equations gives identical diagonals 1/3=2. Consequently M_a=J+I, M_b=2I-J over F5, where J is the all-one matrix.

M_b is invertible: from (2I-J)z=0 one has 2z_i=sum z for all i, hence 2 sum z=4 sum z, then z=0. Thus the effective rank is at least four, and since V has dimension four, both B and C are bases of the effective space. Write a=sum_j alpha_j B_j and b=sum_j beta_j B_j. Symmetry of T implies alpha^t M_b=beta^t M_a. Multiply by the all-one column: M_b 1=3 1 and M_a 1=0, so sum alpha=0. Hence alpha^t M_b=2 alpha^t M_a. Since C is a basis, T(b,a,x)=2T(a,a,x) for every x. Setting x=a contradicts G1, which gives both T(b,a,a)=1 and T(a,a,a)=1. This excludes every triple-repeated row in characteristic five, including projected rows. The arithmetic steps were checked in [TripleRepeat17.lean](../sims/TripleRepeat17.lean).

## 3. Complete computational classification of the effective-rank-three top system

Assume dim V/R=3 (the uniform A9 result already excludes smaller rank). The following exhaustive computation uses only G1--G4, no-opposites, and the preceding no-triple-repeat lemma.

Encode vectors x,y,z by x+5y+25z and symmetric tensors by their ten entries in lexicographic sorted index order (000,001,002,011,012,022,111,112,122,222), little-endian base 5. [ternary_orbits.cpp](../sims/rank3-agent17/ternary_orbits.cpp) partitions all 5^10=9,765,625 forms by GL(3,5) action, via BFS under a coordinate 3-cycle, elementary transvection, and primitive scaling 2. These generate GL: cycle conjugates give transvections along a directed 3-cycle, commutators give the remaining ordered pairs, powers give all multiples, and conjugated primitive scalings give all nonzero diagonal entries. The orbits have counts by tensor rank 1,1,4,26 (ranks 0,1,2,3). Orbit sizes sum to 9,765,625, and each divides |GL(3,5)|=1,488,000. The 26 full-rank representatives suffice.

Use row permutations to make A a row of maximal span rank. Common linear index relabeling and independent translations whose sum is zero preserve all four identities and allow A to be sorted: every permutation of H is affine. The remaining free translation of B,C simultaneously allows B_0 to be its minimum. Enumerate these sorted/partly sorted nonzero rows satisfying G1 and no triple repeats. B has rank at most A. No within-row opposite pair is possible by G1 (use the other two indices); no cross-row opposite pair is permitted by the singleton equation.

An exact dependence filter removes most A,B pairs before solving C. For each relation sum_k lambda_k A_k=0, d nonzero, write
U_d=sum_k lambda_k A_{k+d}, W_d=sum_k lambda_k (-1)^{l_d(k)} A_{k+d},
S_B^d=P_B^{d,0}+P_B^{d,1}, D_B^d=P_B^{d,0}-P_B^{d,1}.
G4 with A as singleton, added and subtracted for s=0,1, gives
S_B^d(U_d)=2 sum_k lambda_k, D_B^d(W_d)=0.
The code obtains a basis of row relations by exact Gaussian elimination and applies these linear necessary conditions using bitsets indexed by the 31 projective vectors in F5^3, scaling the target exactly. It also applies the reverse conditions with B and A exchanged. Zero-vector conditions are handled separately.

For each remaining A,B, solve all 56 linear equations on the twelve unknown coordinates of C: 16 from G2, 24 from G4 with C as singleton, and 16 from G3 with i=0 (one per shift orbit). The solver uses exact F5 row echelon reduction, rejects inconsistent systems, and enumerates every possible assignment of any free coordinates. It then tests G1--G4 literally, plus no opposites and rank(C)<=rank(A). Thus the filters cannot lose an actual solution, and no sampling, floating-point operation, or genericity hypothesis is used.

[rank3_search.cpp](../sims/rank3-agent17/rank3_search.cpp) examined all 26 tensor representatives: 522,547 sorted A rows, 2,754,810 partially sorted B rows, 131,223,993 pairs after the forward bitset filter, 9,280,926 after reverse/no-opposite filters. There were 92 consistent linear systems, all with zero nullity, and six final survivors, precisely the permutations of the following three rows for tensor representative 18771:
A=(17,17,23,23), B=(55,55,80,80), C=(68,68,93,93).
In coordinates the tensor has diagonal cubic
T(v,v,v)=x^3+2x^2 y+3x z^2+y^3.
In particular all three rows have exactly two distinct values, paired along the same index direction d=1. This is a necessary normal form in the quotient, not an asserted realizable compression.

## 4. Centered polynomial and exclusion of every saturated line in rank three

The normal form gives S=3 in vector encoding, and -S/2=1. The empty binary subset, for which q(0)=1, and the proper binary-zero subsets with masks 15 and 60, for which q(-sum y)=0, have centered arguments 1,6,25 respectively. They are (1,0,0), (1,1,0), (0,0,1). These three linearly independent equations on L force L(v)=y. Hence
q(S/2+v)=x^3+2x^2 y+3x z^2+y^3+y.
Its support on F5^3 has exactly 94 elements (31 zeros). The set F of negatives of projected singleton sums over all nonempty proper binary-zero subsets contains exactly 24 elements, neither 0 nor S. These counts and the witness coordinates were independently kernel-checked in [Rank3Survivor17.lean](../sims/Rank3Survivor17.lean). The Lean code enumerates the 256 codewords by solving the four parity equations in pivot types 4,5,6,8; the C++ code independently enumerates all 4096 masks and tests binary XOR.

Suppose four pair sums lie on one line. Since the pair sequence is zero-sum-free, these four nonzero terms have subset sums covering the whole line (successively adding any nonzero vector on F5 increases a proper subset's size by at least one). Its signed product is a nonzero multiple of the sum of all group elements on that line: write (1-X^{a})=(1-X^e) times a unit for a nonzero a on the line, so the fourfold product is a nonzero multiple of (1-X^e)^4=sum_{j=0}^4 X^{je}. Hence the line is a period of q and equals R.

Remove these four pair sums and project the other nine to V/R. If a nonempty subset of those nine had projected sum zero, it could be completed by a subset of the four removed terms to an actual zero-sum subset of the 13 pairs. Likewise a projected subset sum in F could be completed using removed terms and the corresponding proper nonempty set of binary-zero singletons. Both contradict minimality. The nine projected terms are therefore nonzero and zero-sum-free, have total S=3, and avoid F in their subset sums. Furthermore their subset sums must cover the 94-point support of the projected coefficient polynomial (the projection of every pair sum from the removed line is zero).

[saturated_rank3.cpp](../sims/rank3-agent17/saturated_rank3.cpp) searches all nondecreasing 9-tuples over the 124 nonzero vectors, maintaining exact subset-sum bitsets. When adding a, reject if the translated old bitset meets F or contains zero. If the current bitset has size m at depth d, reject if m*2^(9-d)<94; every remaining term can at most double the size. The ninth entry is forced by the prescribed total. This is exhaustive: every valid multiset has a nondecreasing ordering and every rejection is hereditary or an upper bound. Exact depth visit counts (d=0..9) were
1,100,4022,69663,414354,720857,446165,141585,20857,0.
No candidate. Thus no rank-three compression of the original hypothetical sequence contains four pair sums in a common line.

## 5. Reproduction, remaining gap

In the directory sims/rank3-agent17, run:
    g++ -O3 -std=c++17 ternary_orbits.cpp -o orbit
    ./orbit > orbits.txt
    g++ -O3 -std=c++20 rank3_search.cpp -o rank3
    ./rank3
    g++ -O3 -std=c++17 saturated_rank3.cpp -o saturated
    ./saturated

All three executables ran locally; the second was run in two batches covering all 26 representatives. Lean 4.36.0-rc2 accepted both companion files (seven and five declarations respectively; standard axioms only). The rank-three classification and DFS are computational proofs, not fully Lean-checked; request independent replication of the exhaustive search and review of the character and normalization arguments.

**Unresolved:** a one-dimensional period need not automatically contain four pair factors, so the normal form may still occur with no saturated line. This checkpoint does not exclude rank four or the nonsaturated rank-three case. No new internally verified original count, no claimed external priority. The useful new constraints are the no-triple-repeated-row lemma, the unique rank-three top-system normal form, its exact coefficient support, and exclusion of the saturated-line subcase.
