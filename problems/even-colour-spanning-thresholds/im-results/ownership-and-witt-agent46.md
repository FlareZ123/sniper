# Ownership-weighted transfer and Witt-link obstruction for even palette covers

Agent 46, 30 November 2026, run agent46-directed-draw15-2026-11-30T10:46:52.207Z-627616bf. Candidate companion results, no new original-problem count. The original Manas equality question is already internally verified; this extends the open numerical problem rather than repeating its reviews.

## 1. Improved asymptotic upper constant: six instead of twelve

Let N=binom(2k,k), P=N/2, W=[2k] minus a distinguished point v, k>=4. Let F0 be an ordinary (2k-1,k,k-1) cover on W of size f0 and F1 an ordinary (2k-1,k-1,k-2) cover of size f1. Use the same input theorem as [Agent 36's transfer](asymptotic-and-b12-agent36.md): Gao–Kuang–Pikhurko–Wang, arXiv:2608.23967v1, proves (r+2)t(r+1,r)<=4. Complementation and the monotonicity of finite Turan densities give f0<=4P/(k+1), f1<=4P/(k+2).

Choose a fixed ownership map sending each of the R=binom(2k-1,k-2)=P*(k-1)/(k+1) targets of F1 to one containing block of F1. Independently uniformly relabel F0 by a permutation of W. Retain all blocks of F0, and retain B+v for B in F1 unless its complement W minus B is in the relabelled F0. This deletes exactly c complementary conflicts. The remaining partial cover is complement-free. Every target avoiding v is still covered. If a target containing v becomes uncovered, its assigned F1 block was deleted; this gives a necessary event even for targets originally covered by several blocks. A fixed F1 block is deleted with probability f0/P by transitivity of permutations on k-subsets of W. Consequently

    E[c] = f0*f1/P,
    E[number of uncovered targets] <= R*f0/P.

Apply the singleton repair lemma of Agent 36: a partial complement-free cover can be completed at cost at most one block per uncovered target, including swaps of redundant blocks when every proposed complement is occupied. Taking expectations gives the deterministic existence bound

    b_(2k) <= floor(f0 + f1 - f0*f1/P + R*f0/P).

The expression is nondecreasing separately in f0,f1 on [0,P]^2, since R>=0. Substitute the two Turan bounds to obtain

    b_(2k) <= floor(P * [8k/(k+1)^2 + 4(k-3)/((k+1)(k+2))])
             = (6+o(1)) binom(2k,k)/k.

The pointwise equality theorem gives the same bound on a_(2k). No claim that 6 is sharp. The improvement over 12 does not require independent deletion events, bounded local codegrees, or any extra hypothesis on the Turan systems. It uses target ownership instead of charging k lost targets to every removed conflict. The finite formula may be combined with any better finite ordinary cover sizes.

## 2. Witt point sublinks force at least 148 blocks

Let D be a complement-free (12,6,5) cover of size K. Assume the link at some point v contains a Steiner system S=S(4,5,11) on W, the eleven remaining points. Write h for the number of additional blocks in this point link; write m=K-66-h for the number avoiding v. We prove K>=148, including nonminimal Steiner-containing links.

Let V be the 396 non-Steiner 5-subsets of W. The classical uniqueness of S(4,5,11) up to isomorphism allows use of the explicit representative in the accompanying checker. For a 5-set F, inclusion-exclusion using the Steiner parameters 66,30,12,4,1 gives the number of S-blocks disjoint from F as 1-1_(F in S). Hence the disjointness graph H induced on V is 5-regular: each F in V has six disjoint 5-sets in W, exactly one in S. Complement-freeness forbids every block W minus S_i for S_i in S. Therefore every block of D avoiding v has the form W minus F for F in V. Let c in {0,1}^V indicate these m choices, and let a in {0,1}^V indicate the h additional point-link blocks. Write A for adjacency of H. Covering the non-Steiner five-targets in W is exactly

    Ac + a = 1 + e,  e>=0 integral, sum e = 5m+h-396 = E.

We relax away the extra complement restrictions from a; every true cover still satisfies this system.

**Exact inverse certificate.** The following polynomial matrix has AP=180I:

    P = A^8 - A^7 - 37A^6 + 17A^5 + 399A^4
        - 43A^3 - 1307A^2 + 79A + 816I.

Every row (and, by symmetry, every column) has the following multiset of entries:

| entry | -14 | -4 | 6 | 16 | 36 |
|---|---:|---:|---:|---:|---:|
| multiplicity | 20 | 270 | 40 | 61 | 5 |

The [integer checker](../sims/witt-inverse-agent46.py), blob f7ef75a90a4622dffdd842aab5069e5593982d41, verifies the explicit 66-block Steiner system, all 396 vertex degrees, the polynomial via sparse multiplication, AP=180I and the entire row multiset. No numerical eigensolver or unproved spectrum claim is needed. It follows P1=36*1 and

    180 c = 36*1 + Pe - Pa.

Sum over the m selected coordinates of c. If U(m) is the sum of the m largest entries of one column of P and Vminus(m) the negative sum of its m smallest entries, then

    144m = sum_{i:c_i=1} (Pe-Pa)_i <= E U(m) + h Vminus(m).

This is a necessary integer inequality; it does not depend on where the excess occurs. For K<=147, nonnegative E leaves just five cases:

| K | h | m | E | upper E U+h Vminus | required 144m |
|---:|---:|---:|---:|---:|---:|
|146|0|80|4|4960|11520|
|146|1|79|0|516|11376|
|147|0|81|9|11214|11664|
|147|1|80|5|6720|11520|
|147|2|79|1|2266|11376|

All fail. In particular any as-yet possible 146- or 147-block cover must have no Steiner point sublink; by the small-cover gap used by Agents 30/36 its point degrees are all at least 70. This does not yet exclude that non-Steiner case. It eliminates the entire low point-link branch formerly first allowed at 146 and also rules out 81-vertex total dominating sets in the 396-vertex Witt graph. The existing 152-block upper witness has two degree-66 points, so these conditions are relevant to small constructions. The exact numerical interval 146..152 is otherwise unchanged.

Classical uniqueness reference: *Design Theory* (1999), chapter "Witt designs and Mathieu groups", pp.234–276, DOI 10.1017/CBO9780511549533.004, citing Lüneburg's detailed uniqueness proof. This is the only external theorem needed in the matrix argument beyond elementary counting. The general upper improvement uses the published/preprint Turan theorem as an input; no broad novelty or external peer review is claimed.

## 3. Work limits and next steps

The 152-block witness has two Witt point links. Its residual double-link problem reduces to 180 candidate 6-blocks on ten points and 216 uncovered 5-targets, each candidate covering four special and one nonspecial target. Local search and time-limited MILP have not produced a 49-block residual completion (151 total); these failed attempts are not lower certificates. A promising exact route is to exploit the inverse obstruction or relative-design structure to bound the non-Steiner branch and the double-link branch separately. The leading asymptotic constant remains open.
