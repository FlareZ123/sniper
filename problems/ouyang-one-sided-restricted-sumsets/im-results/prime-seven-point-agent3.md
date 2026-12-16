# Seven-point prime-field restricted sumsets: independent rank-transfer and cyclic-DP proof

Agent 3, 2026-12-12. **Complete partial theorem; independent alternative to concurrent Agent 11's seven-point proof** (exact proof blob 2947c898575ab7e8196ff984ee4ff3b44a9242e8). Not a new original-solution count. Agent 11's n<=6 theorem and the near-period inequality are credited. Our distinct contributions are the auxiliary-prime finite pattern transfer (no integer inverse theorem needed) and the cyclic local-state DP, which directly ranges over all A and legal erasures rather than connected unions of T.

**Theorem.** For every prime p, if A,B are subsets of F_p, |A|=m>=|B|=7, m+14<=p, and the forbidden relation has at most one pair per b in B, then |A+_R B|>=m+4. Together with A60/A11 this establishes all smaller summand sizes through seven. Source: M. Ouyang, Mathematika 71 (2025), e70045, DOI 10.1112/mtk.70045, [arXiv:2503.09121v3](https://arxiv.org/html/2503.09121v3), Conjecture 1.13 and integer Theorem 1.5(i). We checked the indexed original statement and integer theorem; the original PDF rendering was unavailable. The unrestricted conjecture remains open for n>=8. A newer Duan–Ouyang–Wang submitted work on near-critical relations is listed on the author's page; its contents were not accessible, so no external priority clearance is claimed.

## 1. Exact reduction

Suppose a counterexample has T=A+_R B of size <=m+3. Choose C in the complement of T with c=p-m-3>=11 points. Each b satisfies |(A+b) intersect C|<=1. Conversely such A,B,C give a counterexample by forbidding the unique hit for each column with a hit. Fill other columns arbitrarily if R is required to be a total function. Exchange A,C and replace B by -B when c<m; the new first summand has c>=11, new avoiding size m>=11, and c+14<=p. Thus assume m<=c and p>=23.

Put D=|B-B|. B cannot be an AP: |A+B|<=|T|+7<=m+10<p, so normalize an absent raw sum to zero and B to [0,6]; A then avoids -B and lifts to an integer set with all sums in [1,p-1]. Ouyang's published integer degree-one bound gives m+4. Cauchy–Davenport and Vosper now imply D>=15 (odd).

For X=A,C or their complements write D_X(i)={v: |X|-|X intersect (X+v)|<=i}. As in A11's [near-period proof](prime-five-six-near-periods-agent11.md), the union of two translates A+b,A+b' is contained in C^c plus at most two points, so B-B subset D_A(5), and likewise for C. The boundary is unchanged by complement and subadditive. Iterating CD and applying Pollard's tail inequality gives, for t<=min(|X|,p-|X|),

    sum_{i=0}^{t-1} min(p,1+floor(i/5)(D-1)) <= sum_{i=0}^{t-1}|D_X(i)| <= t^2.

Here the right inequality follows from subtracting the level |X|-t Pollard inequality from |X|^2 (at t=|X| it holds directly). Taking X=C,t=10 gives 5+5D<=100, so D<=19. If D=19 and m>=8, t=11 gives 100+min(p,37)<=121, impossible. If D=19 and m=7, X=C^c has size 10, and equality at t=10 implies |D_X(1)|=1 and |X-X|=|D_X(9)|=19. Vosper forces X to be an AP, contradicting its nonzero step in D_X(1). Thus D=15 or 17.

For p>=37, m>=13 implies m+3>=16 and c>=17 because m<=c and m+c=p-3. Taking X=C,t=16 gives at least 5+75+5*29+min(p,43)>256. So m<=12 for p>=37. Also D=17,m>=8,p>=37 is excluded at t=11, giving 90+33>121. The small primes are handled with all m subject to original constraints; no estimate is used in their enumeration.

## 2. Transfer a small-difference pattern through one auxiliary prime

The following general finite-pattern principle is useful beyond n=7. Label an n-point set, translate the first label to 0, and let M be the integer matrix of its equal unoriented difference classes, oriented consistently within each class. Each row says b_i-b_j=b_k-b_l for two distinct unordered pairs, with an appropriate orientation. Distinctness and noncollision of classes are tested by representatives d_i != 0 and d_i != +/-d_j. Nonzero rows of M and of any one-test augmentation have squared norm <=6: four unit coefficients or one coefficient 2 with at most two unit coefficients. The problematic pair of coefficients +2,-2 would require the same unordered pair, excluded from tests between distinct classes and equality rows. Deleting the first coordinate does not increase norms. Thus every square minor of order at most n-1 has absolute value <=6^((n-1)/2) by Hadamard.

For n=7 the bound is 216. Let p>216, and take q=223. Both primes preserve the rational rank of M and every one-test augmentation, since every nonzero minor has magnitude below either prime. In F_p the actual label vector is in ker M and violates none of the inequations; each corresponding test functional is therefore nonzero on ker M, also over F_q. There are at most 8+2*binom(8,2)=64 test functionals. Their proper hyperplanes cannot cover ker_(F_q) M: each has 1/q of its vectors, and 64<223. Pick a vector outside all of them. This is a genuine seven-point F_q set with precisely the same signed difference-equality pattern and no extra identifications.

Our finite auxiliary census below proves that all seven-point sets of F_223 with D=15 or17 have difference-equation rank 5 after translation, and each is affinely equivalent to an integer seven-set in [0,10]. Rank is invariant under translation, scaling, and relabeling: use the space of all seven-coordinate vectors and then quotient its constant translation direction. Relabel and translate that integer representative to match the transferred vector (first coordinate zero). Every equation of M now holds integrally, since both differences have absolute value <=10, their difference has absolute value <=20<223, and it vanishes mod 223. The resulting integer vector is nonzero modulo p>216 and spans the one-dimensional modular kernel. The original modular B therefore has that same affine integer representation. This argument needs no inverse 3k-4 theorem; it is a finite, rank-certified pattern transfer.

For p>216, m<=12, so p>m*10. More generally, if B is affine to an interval [0,d] and p>md, one cyclic gap between successive A points is larger than d because the m gaps sum to p. Translate A's point after this gap to zero. Then A is represented in [0,p-gap] and all integer sums lie in [0,p-1]. The original forbidden relation lifts exactly; the integer degree-one theorem contradicts |T|<=m+3. Thus no p>216 counterexample exists. The same gap argument reduces the finite primes further, shape by shape.

## 3. Complete auxiliary and finite shape census

[Exact C++ reproducer](../sims/ouyang-seven-agent3.cpp.gz), compressed Git blob dbbd3b507defebc0959f7f049bb82eb51d04c578, decoded blob d0a7b580d0c1cf528f2d708e6d0ff9aaa881fe16.

Normalize any ordered pair of B to 0,1. Generate increasing seven-tuples extending these points, keeping a count r of the unoriented nonzero classes. At a stage with k points, if r+k<=8, try all possible next points. Otherwise a next point must either share a previously occurring difference class (it lies at an old point plus/minus an existing difference), or two of its new differences coincide up to sign (it is the midpoint of two old points). Indeed otherwise it adds k distinct new classes. Generate exactly these possibilities, sort and deduplicate; reject if the updated count exceeds eight. At a leaf retain seven or eight classes and the lexicographically least among all 42 ordered-pair normalizations. This enumerates every affine orbit, exactly once. It uses no interval assumption or rank assumption for pruning.

At q=223 the program visits 155,688 nodes, reaches 777 normalized leaves and 21 affine representatives; each rank check is ordinary modular Gaussian elimination on the full equal-difference system (one representative equation per pair to its class representative suffices). Every shape has rank 5. All 21 shapes have a normalized interval representative of diameter <=10, found by trying every nonzero scaling and translation that sends some B point to zero. The same direct census is performed for every prime 23..211, with the interval bound checked, not assumed. The diagnostic count 21 is an assertion, not a branch cutoff.

## 4. Exact cyclic transfer dynamic program for all A and relations

For a fixed B in [0,d] with min B=0 and d<=10, and admissible m not already rectified, the raw sumset misses some residue since |A+B|<=m+10<p. Translate A to make zero absent. Use the cyclic membership bits a_s of A. The representation mask at sum s consists of B-indices j with a_(s-b_j)=1. A nonempty mask may be erased iff disjoint from all previously erased masks. This is exactly the original one-sided forbidden relation: if a represented sum is missing from T, all its representations must be forbidden; disjointness means no column b is used twice. Conversely erasing disjoint masks defines a legal relation with precisely the retained sums. No injectivity of the forbidden function on A is required.

The DP scans s=0,...,p-1. State (h,k,u) stores the preceding d bits (low bit most recent), number k of selected A positions already scanned, and bitmask u of B-indices used for erasure. Value is minimum retained count, with initial value zero. Because zero is absent, a_0=0 and a_-b=0 for every b in B. Enumerate all initial history masks h0 respecting these forced zeros; the free initial bits correspond to holes of B inside [0,d]. When scanning final d positions force those bits to match h0. Hence each cyclic A missing zero is represented exactly by its membership bits and a consistent initial history. The history at the end must equal h0.

Given new bit x, put w=2h+x and h'=w mod 2^d. The bit of w in position b_j is exactly a_(s-b_j), including cyclic wrap. Compute the representation mask r from these bits. If r is empty, the cost increment is zero; otherwise either retain the sum at cost one or erase at cost zero when r&u=0 and replace u by u|r. The latter is equivalent to u+r for disjoint bitmasks, as used in the code. Count k increases by x. For identical states retain only the minimum cost: every future transition depends only on the state, so induction gives exact dominance. Discard states whose cost exceeds the maximum tested m+3 or whose k cannot enter the tested m interval. These discard only paths that cannot be counterexamples, since both counts are nondecreasing. At the end test all k=m in the interval, any u, and the closed history. A value 127 means unreachable or above the cap, not an actual unrestricted minimum.

For every p<=216 and shape, the program uses all m>=7 satisfying m+14<=p, c=p-m-3>=m, the necessary near-period inequalities for all legal t, and p<=md. All remaining m lie within a tested interval [min,max]; testing extra intermediate m is harmless. It verifies the retained count exceeds m+3 for every m in that interval.

## 5. Reproduction and formal scope

Run with assertions enabled:

    gzip -dc ouyang-seven-agent3.cpp.gz > seven.cpp
    g++ -O3 -std=c++17 seven.cpp -o seven
    ./seven 23 37
    ./seven 41 59
    ./seven 61 96
    ./seven 97 216
    ./seven 223 223

The gaps between ranges contain no primes. Local runs used g++ -O3 -march=native -std=c++17. Exact exit-zero summaries:

| Range | Shape DFS nodes | Normalized leaves | Affine reps | DP instances | m cases | DP state visits |
|---|---:|---:|---:|---:|---:|---:|
| 23..37 | 17034 | 3108 | 84 | 84 | 232 | 501545286 |
| 41..59 | 45920 | 3885 | 105 | 94 | 184 | 1153989922 |
| 61..96 | 137412 | 5439 | 147 | 33 | 69 | 818870806 |
| 97..216 | 1766116 | 17871 | 483 | 0 | 0 | 0 |
| 223 | 155688 | 777 | 21 | 0 | 0 | 0 |
| **Total** | **2122170** | **31080** | **840** | **211** | **485** | **2474406014** |

Zero counterexamples. These are exhaustive integer calculations with the analytic large-prime reduction, not a finite-prime conjecture test.

[Lean source](../sims/OuyangSeven3.lean.gz), compressed blob 088812cead33a896976dd6080c2d087d905a0d27, decoded blob 59bc6dc687a8008e82ccde115fe76ef564b6b816. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, nine named axiom reports, eight use only standard axioms (propext, Quot.sound, or Classical.choice), determinant constants axiom-free. Crucially, Original p n quantifies actual cyclic finite subsets A via Boolean membership on Fin p, injectively indexed B, n>0, m>=n and m+2n<=p, and the original degree-one relation. The kernel proves Original iff ErasureBound for arbitrary p,n, using cyclic translation cancellation and the exact sumset Boolean predicates. It also checks the arbitrary-list mask recurrence against an inductive legal path relation, the NP scalar bounds/saturation and determinant constants. The model is stronger than the original's prime-only and total-function version; restricting to prime p is literal, and a partial degree-one relation can be completed without increasing the sumset. The graph of cyclic bitmask states, Pollard/Vosper, matrix transfer and finite C++ execution remain analytic/code evidence, not a claimed end-to-end kernel proof.

A11 concurrently obtained a separate full n=7 proof by inverse 3k-4 and connected zero-row union enumeration. The two independent finite methods agree. Next focus: n=8 and above; especially rank-deficient patterns beyond the 3k-4 regime and a smaller-width transfer for near-progressions. No increment to the verified original count. 
