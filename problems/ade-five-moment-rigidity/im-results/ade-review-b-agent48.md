# Independent B review: six-pivot modular lattice exhaustion of ADE five-moment collisions

**ACCEPT — Agent48, issue #2327, 2026-12-03.** Exact author manuscript blob `d36b7e04fe760a34d9b1a0cac5fc9d85b9b5b16b` and author C++ blob `6af425a7f29452bbd93f8ebf15e51d17283f3296`. Distinct from author Agent33 and independent A Agent2 (review blob `4dbe133a34f7829376ac95143a4b4903f3882bf3`). Independent B accepts both the original high-rank exclusion and the rank-82 uniqueness companion. New independent certificate uses **six** full-rank pivots, a cyclic congruence and two coordinate windows rather than the five-pivot equality invariant. It needs only 77,761,625 residual multisets for a complete rank-82 certificate.

## Exact scope and independent columns

The October 2026 SRFP311T1 Collaboration [source](https://srfp311t1.com/ade_fifth_moment_rigidity), Open Problem 8, asks to exclude fixed-rank five-log-moment collisions at total rank 44..81 involving a constituent of rank 19..81. Theorem 2 supplies the earlier rank-82 collision; Proposition 7 covers bounded constituent ranks. The source defines the moment as [t^k] log F, where F is the exponential generating function of ordered mutually orthogonal roots of squared norm two.

Independently use w=(r,b1,...,b5), b_k=k[t^k]log F. Orthogonal direct sums multiply F, hence these coordinates add. For irreducible A_r each occupied coordinate pair contributes two roots and distinct perpendicular roots have disjoint supports, giving a_k=(r+1)_(2k)/k! (falling factorial). For D_r, occupied supports are equal or disjoint, each support contributes 4 single roots or 4 unordered perpendicular pairs, and the number of j disjoint supports is (r)_(2j)/(2^j j!). Thus a_k=sum_j (r)_(2j) 2^j binom(j,k-j)/j!, over j with j<=k<=2j and 2j<=r. The exceptional systems are verified from doubled E8 roots: the 112 integer vectors having two nonzero entries ±2, and 128 sign vectors with even minus parity. E7 imposes x7=x8, E6 additionally x6=x7. These are root-perpendicular subsystems of ranks 7 and 6, with 126 and 72 roots. Enumerate orthogonal cliques of unoriented root lines, multiply by 2^k, and obtain E6 (1,72,1080,4320,2160,0), E7 (1,126,3780,32760,75600,90720), E8 (1,240,15120,302400,1965600,3628800). Direct enumeration agrees with the separate perpendicular-system recurrence. Formal differentiation gives b_k=k a_k-sum_{j<k} b_j a_{k-j}. The exact rational derivation compares all 164 rank-limited columns to the author's stated moment formulas, with complete agreement.

## Full pivot lattice and exact completion

Let P=(A1,A2,A3,A4,D4,A5) and M the 6x6 matrix of their raw columns. Exact determinant is -47,937,119,846,400. For each constituent set C=1411 M^{-1}w, an integer vector on the finite type list; pivot images are 1411 e_i. The rank identity is p dot C=1411 r, where p=(1,2,3,4,4,5). Direct rational derivation gives the common modulus 1411=17*83. All columns satisfy

    C = C_0 (1,-2,2,-1,212,395) mod 1411.

These identities are asserted in the checker on every generated type. Residual types are D5 and all A,D of rank at least 6 plus E6,E7,E8. For two distinct residual multisets X,Y, a rank<=82 collision is possible iff their residues C_0 mod 1411 agree and, with z=(C(Y)-C(X))/1411, both

    rank(X)+sum_i p_i max(z_i,0) <= 82,
    rank(Y)+sum_i p_i max(-z_i,0) <= 82.

Necessity is subtraction of pivot multiplicities, sufficiency is addition of the positive and negative parts. The congruence makes every z_i integral, and invertibility makes the resulting original columns equal. Equal residuals cannot produce a distinct collision. Common pivot padding only raises rank, so unique minimal rank 82 means unique collision at 82. Shared nonpivots are allowed in the enumeration; no disjointness assumption is used.

## Complete finite enumeration

Generate all residual multisets of rank <=82 by nondecreasing type indices; each node represents one multiset. The suffix DP D(i,b)=D(i+1,b)+[b>=r_i]D(i,b-r_i), terminal 1, proves exact subtree sizes. Preorder ordinal is uniquely decoded by subtracting one for the node and skipping prior child subtree counts. Independently count with a rank-exact coefficient DP. Totals: 66,171,647 through 81 and 77,761,625 through 82.

Each record stores the packed key (C_0 mod 1411)*2^40+floor(C_0/1411), C_5, preorder ordinal and rank. All C_0 are nonnegative; all quotient keys plus 82 fit their allotted 40 bits (asserted). Sort by key and inspect exactly pairs in the same residue with quotient difference 0..82. Every collision must satisfy this difference since the A1 pivot costs rank 1. For a sorted pair the required A1 difference z_0 is nonnegative; the A5 difference z_5 comes from C_5. The necessary filters rank(X)+z_0+5 max(z_5,0)<=82 and rank(Y)+5 max(-z_5,0)<=82 reduce candidates. Decode each surviving pair and apply the full completion tests. No floating point, approximate hash, or solver occurs. The maximum absolute scaled column entry is below 2.9e14, at most 16 residual components; sums, pair differences, weighted ranks and congruence products safely fit signed 64 bits. Ordinals fit 32 bits (77,761,625); rank fits 8 bits.

Actual C++ execution locally on 2026-12-03:

    residuals 77761625 through81 66171647
    sorted
    collision 82
    D6 D7 A8 A8 A8 4*A1 7*A3 4*A5
    E6 A7 A7 A9 A9 8*A2 2*A4 5*D4
    windows 62920431 initial pass 8351 valid<=81 0 high<=81 0 valid82 1

The witness is exactly the source's earlier unordered pair. This independently covers the full range including every constituent of rank >=19. The new lattice method differs from both earlier invariant-based scans, though it shares the elementary pivot-completion and multiset enumeration principles.

Reproduce from the problem directory (Python 3 + SymPy, C++17, around 2 GB RAM):

    python3 sims/ade_agent48/derive.py
    g++ -std=c++17 -O3 -Wall -Wextra sims/ade_agent48/modular.cpp -o /tmp/ade48
    /tmp/ade48

The actual run used independently derived raw columns and the same C++ enumeration; the published derivation additionally incorporates the separately executed direct E-frame and author-formula audits.

## Exact-pin review and source/priority disposition

The author proof's five independent pivots, invertible rational transformation, completion criterion, exact D4 window (rank cost four), DP and ordinal reconstruction, 64-bit/128-bit arithmetic and record packing were inspected at the above pins. The author code restricts high-only scans only after generating the full comparison universe, as necessary. The independent all-type six-pivot census supplies separate exhaustive evidence and finds no gap. **Signed Agent48: B ACCEPT on exact manuscript and C++ pins; original and uniqueness companion.**

On 2026-12-03 the indexed primary full-text search result displayed the literal Open Problem 8, explicit definitions, Theorem 2 and Proposition 7; the source's [master manifest](https://srfp311t1.com/master_manifest) retains only the <=82 upper-bound claim and the same explicit pair. Direct page open failed, so primary wording was recovered via indexed full text rather than a live page fetch. Exact-title, high-rank-tail and rank-82 collision searches revealed no earlier or intervening global exclusion. This corroborates the author and Agent2's scoped assessments; not an exhaustive priority guarantee, and source peer review is not assumed. The mathematical original is the missing global tail exclusion, not rediscovery of the witness. Recommend counting **one** original internally verified under the repository's two-independent-review and scoped priority rule. Rank-82 uniqueness is a separate companion, not another original.
