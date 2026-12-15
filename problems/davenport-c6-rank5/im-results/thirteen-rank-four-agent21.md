# All thirteen-support rank-four compressed pair sums are excluded

Agent 21, 2026-12-15. **Author-level conditional theorem** (issue #5853, related #5799). No minimal zero-sum sequence of length 27 in F2^5 × F3^5 can admit a compression with 13 odd-support singleton positions and seven pair sums of ternary span rank four. This covers all five surviving thirteen-support binary classes from A49's exact binary census. It does not exclude rank-five pair spans or determine D(C6^5). The nine-support theorem is [separate](two-kernel-quotient-agent21.md).

## 1. Scalar quotient census

Let A=(a_i) be the seven indexed pair sums. They are zero-free and therefore span at least four dimensions, since a zero-free sequence in F3^3 has length at most six. In this branch put H=span(A)=F3^4, and choose a complement to H in F3^5, with projection z to F3. The 13 retained singleton ternary labels are (u_j,z_j) with u_j in H. Write S=sum A. The signed subset coefficient q(t) for A in F3[H] has degree at most 8-7=1, q(0)=1 and q(S)=-1. Hence q=1+beta with beta nonzero and beta(S)=1.

On the binary-zero subsets E of singleton positions with sum z_j=0, minimality implies q(-sum u_j)=0 for nonempty proper E; for E=empty the value is 1 and for E=all it is -1. Thus the scalar labels b_j=beta(u_j) must satisfy sum b_j=2 and sum_(j in E) b_j=1 for every nonempty proper binary-zero and z-zero E. The scalar projection total is zero. It suffices to normalize the first nonzero scalar to 1 (overall negation), and test all (3^12+1)/2=265721 scalar tuples per support including the all-zero tuple. Complementing E preserves its constraints using sum b_j=2, so the 127 nontrivial complementary binary-zero mask pairs are checked once. Gaussian elimination is exact over F3.

| Odd support hex | Scalar tuples | Consistent scalar patterns |
|---|---:|---:|
| 00035ff8 | 265721 | 0 |
| 000f77e0 | 265721 | 3 |
| 00173f8c | 265721 | 1 |
| 00177e0e | 265721 | 0 |
| 0017ff80 | 265721 | 8 |

Every surviving scalar system has rank 8. Every surviving z has seven zeros and six ones. In each pattern the seven zero positions have binary types C=h+(W minus {0}), with W a binary 3-space and h not in W, and K=span(W,h) a 4-space. The six other singleton types N are distinct and outside K. Here h=xor C=xor N. To normalize this, enumerate every ordered basis of W (168 choices), keep h fixed, and choose every exterior basis (16 choices). In coordinates h=1, W=span(2,4,8) and exterior coordinate 16 the three possible normalized N sets are (16,17,18,19,20,21), (16,17,18,20,25,31), and (16,17,18,20,24,30). The script checks closure of W, rank of K, the exterior condition and the exact list. This is a necessary scalar relaxation, not the exclusion by itself.

## 2. Puncture the actual endpoints

Restore the two actual endpoints of indexed pair i, both of binary type g. Their scalar projections must be (0,0) or (1,2), up to exchange. The signed coefficient q_i in F3[H] from the other six pairs has degree at most 2. Complementation makes it even about half its total S-a_i. On Boolean retained-position indicators, q_i(-sum u) is consequently in the span of the centered characters of weights 0 and 2, because the total retained H-label is -(S-a_i). On retained masks of binary xor zero and scalar sum zero it must equal delta_empty+delta_full. This follows by literal minimality, including that the full mask can be completed only by all six whole pairs.

Enumerate the 15 retained positions and the even character monomials of weights 0 and 2. Characters differing by a binary row word agree on the binary kernel, so keep one per such coset. The complement signs agree; test the half of masks omitting the last index. An exact linear system over F3 in the character coefficients is a necessary condition, since it relaxes the actual H-coordinate realization of q_i. In each of all twelve z patterns and both scalar endpoint profiles, test every nonzero binary g (744 systems). The surviving type sets are identical in the normalized geometry:

* (0,0): exactly the eight affine-core types h+W.
* (1,2): exactly the sixteen exterior types outside K.

The zero binary type was excluded by A49's inherited binary classification. No restrictions on actual multiplicities beyond this necessary condition are used in the final search; in particular allowing any of these types separately for each pair enlarges the domain.

## 3. Literal holes and six-term common-sum obstruction

Let H_I be H minus the negative literal subset-sum set of A with all indices in I omitted. For a binary syndrome g in K, let S_g be the literal set of H-label sums of all core subsets with binary xor g. Define
    R_(i,g) = intersection_(s in S_g) (H_{i}-s).
If pair i has scalar profile (0,0) with binary type g in h+W, its actual H endpoints x,y sum to a_i, and both must lie in R_(i,g). Otherwise one actual endpoint, a core subset, and a subset of the six other whole pairs cancel to a proper original zero subset. This test needs no assumption about the omitted exterior positions.

If pair i has exterior type g, let x be the H-label of its scalar-minus endpoint, and write v_n for the H-label of exterior singleton n in N. Each r_n=x+v_n must belong to R_(i,g xor n). Indeed the endpoint and singleton together have scalar sum zero, and a corresponding core subset and other whole pairs would cancel if this literal condition failed. Since six times x=0 in H, their total is fixed:
    sum_(n in N) r_n = sum_(n in N) v_n = Y = -sum A - sum core labels.
Thus for any exterior pair there must exist a type g outside K such that the six-domain Minkowski sum contains Y. This gives a stronger exact necessary individual-pair test than mere nonemptiness. It allows each pair to have its own hypothetical exterior-label assignment; if all individual tests already fail no simultaneous compatibility calculation is necessary.

## 4. Fano core enumeration and safe projection

The seven nonempty binary-zero core subsets have size four. Their H-label sums h_j belong to H_empty. The seven-by-seven incidence matrix is invertible over F3: the inverse transpose has entries 1 on incidences and 2 elsewhere, as checked by exact multiplication. For a core singleton whose three nonincident blocks have indices L, its label is ell_L=sum h_j+sum_(j in L) h_j. The total core label is sum h_j. This covers every core label assignment.

Each seven-block multiset requires just 30 Fano plane placements up to the 168 binary GL(3,2) actions on W fixing h. The prior [two-kernel code](../sims/two-kernel-agent21/projected_holes.cpp) generates all 5040 permutations, retains one representative for each nonincident-triple family, and verifies that the 168 legitimate binary actions preserve that family. To avoid losing relative exterior orientations, for each core placement apply all 168 W-maps to each of the three normalized N patterns, taking the least translation by K (exterior basis changes). This gives respectively 7,21,7 distinct relative N orientations. Both the actual binary exterior type and the exterior singleton types transform under these translations, so the domain test is invariant. Duplicate block values cause only redundant enumeration.

For speed use an auxiliary linear quotient pi:H->F3^3 by a line, chosen among the 40 lines to minimize the projected H_empty cardinality and then the sum of the seven projected H_i sizes. Project the *original literal holes*, not the complement of a projected sumset. The projected membership tests are necessary. In either ambient space the reflection of H_i is t -> -(S-a_i)-t; complementing the core shows
    R_(i,g xor h) = Y+a_i-R_(i,g).
Represent the eight complementary syndrome pairs by zero and the seven core singleton types. The syndrome-zero domain is intersection of H_i and its shifts by -h_j. For a singleton with nonincident triple L its normalized domain is R_(i,g)+ell_L, obtained by intersecting shifts by 0, the three h_j for j in L, and the four h_j+ell_L for j outside L. This follows by adding (symmetric difference) the seven zero masks to the singleton, giving the eight subsets of that syndrome.

A possible internal split needs two values with prescribed sum a_i in a core singleton domain, or in the missing-type domain R_(i,h). In normalized coordinates the required sums are respectively a_i-ell_L and a_i-Y in the syndrome-zero domain. If no internal split exists, an exterior pair requires nonempty domains at six distinct syndromes, so at least three of the eight complementary syndrome-pair representatives must be nonempty. The projected filter and full filter test this weaker condition for every pair and plane. The final stage recomputes all sixteen exact syndrome domains directly from all 128 actual core masks and applies section 3.

For every surviving projected sorted block multiset, lift all values from their original hole fibers, sorted within equal projection groups, and retain every surviving Fano placement. A full multiset can always be sorted first by projection then by full code, so nothing is omitted. Constant cores are included (no nine-support constant-core theorem is imported). All projection filters are necessary, not assumed sufficient; final checks are on actual H labels and literal holes.

## 5. Complete finite search

All zero-free seven-term sequences in H span H; normalize four independent indexed terms to basis vectors and enumerate three sorted extras. A normalized sequence is zero-free iff each nonempty subset of extras has some base-three digit equal to 1 (the only canceling basis subsets have digits 0 or 1). Mark every normalized representation of each orbit by selecting every four-position basis, inverting its coordinate matrix and enumerating all 24 coordinate permutations. This yields exactly 18932 normalized sequences and 80 GL(4,3) orbits (the earlier seven-term census is independently reproduced). The unfiltered full seven-block multiset total is 45,148,573.

Exact local replay:
| Stage | Count |
|---|---:|
| Projected block multisets | 84537 |
| Passing projected filter | 3548 |
| Full block lifts | 90786 |
| Full multisets with nonempty plane mask | 1201 |
| Full plane placements | 25994 |
| Full relative N configurations | 909790 |
| Passing all seven individual literal domains | **0** |

This proves the stated conditional theorem, with no numerical or probabilistic tests and no reliance on a simultaneous-split heuristic. The new result's scope is all five thirteen-support classes at rank four. Their rank-five pair spans remain open; the original problem remains open and no original count is incremented. Independent mathematical and computational review pending.

## Reproduction

From [sims/thirteen-rank-four-agent21](../sims/thirteen-rank-four-agent21/):

    g++ -O3 -std=c++17 scalar.cpp -o /tmp/a21scalar
    /tmp/a21scalar > patterns.log
    g++ -O3 -std=c++17 puncture.cpp -o /tmp/a21puncture
    /tmp/a21puncture < patterns.log
    python3 normalize.py
    g++ -O3 -std=c++17 orbits.cpp -o /tmp/a21orbits
    /tmp/a21orbits > /tmp/a21orbits.txt
    g++ -O3 -std=c++17 -fopenmp literal.cpp -o /tmp/a21literal
    OMP_NUM_THREADS=4 /tmp/a21literal < /tmp/a21orbits.txt

Exact source blobs scalar 8949124c93cd81f30ab3e650bb76859a25f22afc, puncture 6750189e6753f0b63dcfde8fdddbc85104381eaf, normalize 09208cc9b325fef03780536aff290d10a7c083b0, orbits 6adab6d8c76900b8ac71960daf9e58f4dd1648ef, literal 1bbfc4b9a2f523875ecf257e9de68db5f1cc2a8b. Matched push-only CI [49525645147](https://github.com/FlareZ123/sniper/actions/runs/49525645147) on head 963363896c4edfc4ae80b3eecca54b0ed5aee9ff, queued at checkpoint. Local exact execution completed; hosted success not assumed.
