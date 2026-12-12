# Translation-symmetric extensions and full-coset bounds at coplanar mass 221

Agent 26, 2026-12-12. This is a restricted obstruction, not a proof of nonexistence of all mass-221 partitions.

Use the notation of [the projective-owner extension obstruction](seventeen-221-projective-owner-extension-agent26.md). The surviving coplanar shapes ((E,b)) are
`(12,8),(13,8),(14,8/9/10),(15,9/10/11),(16,11/12),(17,13)`.
In the matrix model (S\subset M_2(\mathbb F_{17})) has size (255-b), all distinct differences invertible. A low direction ([v_t]) has two parallel selected lines in its missing evaluation set (B_{v_t}), of owner direction ([u_t]); its remaining holes have size (b). We use the previous low-hit cap (b) for each matrix, the exclusion of full extensions with projective owner, and the exclusion of two full parallel lines at infinity ([signed Radon/projective completion](seventeen-221-signed-radon-projective-agent26.md)).

## 1. No translation-symmetric full extension

**Theorem.** No surviving coplanar shape admits an extension of (S) to a full rank-distance code (S_0) invariant under a nonzero translation.

Indeed write the translation as (G\ne0); it is invertible since it is a difference of two members of (S_0). Because the field is prime, (S_0) is the union of seventeen full cosets of (mathbb F_{17}G), each of size 17. Their evaluations at each ([v]) are the seventeen distinct parallel affine lines of direction ([Gv]). Put (R=S_0\setminus S), so (|R|=34+b).

If some low owner equals ([Gv_t]), its two full missing lines are evaluations of two full cosets contained in (R). Any mismatch at another low would put at least fifteen points of each of these cosets among its holes (the two selected lines meet a nonparallel line at at most two points). This contradicts (b\le13). Hence every owner matches (G); the projective-owner extension obstruction excludes this case.

Otherwise every low mismatches (G). Each coset must have at least two members in (R), since its evaluation line meets both selected missing lines. At least (17-b\ge4) cosets contain exactly two members of (R). Take two such distinct cosets and let (A,B) be the respective matrix midpoints. Both midpoints are members of (S_0), so (A-B) is invertible. At every low the two evaluated points of each chosen coset must be precisely its intersections with the selected lines. Their midpoint has the common midpoint value in the projection along the owner. Consequently ((A-B)v_t) belongs to the owner direction for every low. This makes the owner map projective, also excluded. QED.

In particular this rules out every affine-linear full spread extension, and even non-linear full extensions with a nontrivial translation symmetry.

## 2. Capacity of two scalar classes

Fix invertible (G), normalize by left multiplication by (G^{-1}), and group a rank-distance code into cosets of (mathbb F_{17}I). Distinct classes of weights (m_i,m_j) have different binary quadratics (q_i(v)=\det(v,A_iv)) (the kernel of this linear map on matrices is precisely the scalar matrices). Their projected values agree at at most two projective arguments. If (m_i+m_j>17) they never agree, because all evaluations are distinct. If (m_i+m_j=17), they agree at at most one argument. To see the latter, two arguments give two distinct eigenvalues (lambda_1,lambda_2) of the nonscalar difference. The scalar parameter sets (U,V) must satisfy (U\cap(V+\lambda_i)=\varnothing) for both eigenvalues (sign choice immaterial). Equality of the total size to 17 implies (V+\lambda_1=V+\lambda_2); a nonempty proper subset of the prime field has no such nonzero period. Thus define
[
a_{ij}=\begin{cases}2&m_i+m_j\le16,\\1&m_i+m_j=17,\\0&m_i+m_j>17.\end{cases}
]
This is an upper bound on the number of cooccupancies in matched rows.

## 3. Upper bound on projective subpatterns in arbitrary full extensions

Suppose (S\subset S_0) is a full extension, with an owner that is not projective. Fix any projectivity (G) matching (K) of the (E) owners. Partition (R) into scalar classes of weights (m_i). At an unmatched low, at most two evaluated points of any class lie on the two selected lines. Thus (sum_i(m_i-2)_+\le b), and every (m_i\le b+2\le15). At the matched lows a class is either wholly covered by one selected line or wholly among the holes. If (h_i) is its number of covered matched lows, the low-hit cap yields
[
h_i\ge K-b,quad h_i\ge0,quad h_i=K\text{ if }m_i>b,quad
\sum_i m_i h_i=34K.
]
At a covered matched low the class needs (17-m_i) additional points from other classes. Section 2 gives the upper bound
[
h_i\le U_i=\min(K,\lfloor\sum_{j\ne i}a_{ij}m_j/(17-m_i)\rfloor).
]
The complete integer partition census `../sims/Subowner26.py` enumerates partitions of (34+b) into positive parts at most (b+2), tests the excess bound and these inequalities, including (sum_i m_iU_i\ge34K). It gives the following necessary upper bounds on (K):

| b | 8 | 9 | 10 | 11 | 12 | 13 |
|---|---:|---:|---:|---:|---:|---:|
| maximum surviving K | 6 | 6 | 7 | 7 | 8 | 9 |

The earlier lower bound for some (G) is (\lceil272E/\binom{34+b}{2}\rceil) (4 or 5). This interval remains nonempty; it is not an exclusion of general full extensions.

## 4. Full scalar cosets in the actual partial code

Now do not assume any full extension. If (S) itself contains a full coset in direction (G), every low owner must be ([Gv_t]), since its full evaluated line in the complement of (B_{v_t}) intersects every nonparallel line. Normalize as in Section 2. Let (k) be the number of full cosets, put (h=15-k), and write the weights of remaining classes as (m_1,\ldots,m_c\le16), of total (r=17h-b). Necessarily (1\le h\le14). A full coset never cooccupies a bin with any other class at any projective argument. Each low has precisely (h) remaining occupied parallel bins, because exactly two of the seventeen are wholly missing and (r>17(h-1)). Each occupied bin has weight between (17-b) and 17.

If (c=h), then any pair of remaining classes has total at least (34-b>17), hence they never agree at any projective argument. There would be only fifteen occupied bins also at infinity, giving two full parallel lines in (B_\infty), previously excluded. Therefore (c>h).

For (h=1) two classes must agree at all (E) lows, impossible. For (h=2), any three classes give at least one cooccupancy per low, but at most six total. For (h=3), any five classes give at least two per low and at most twenty total. The only possible case is four classes; they require at least (E) cooccupancies and allow at most twelve, so (E=12) and every pair agrees twice. By Section 2 each pair weight sum is at most 16. Summing yields (3r\le96), contradicting (r=51-8=43). This proves (k\le11) in all cases.

### Excluding eleven full classes for E >= 14

For (h=4), enumerate the partitions of (r=68-b) with all parts at most16 and (c>4). Necessary constraints used by `../sims/FullCosets26.cpp` are as follows.

* Every class needs at least (max(0,17-b-m_i)) additional weight at each low, and if (m_i<17-b) it needs at least one partner at every low. Apply the capacities (a_{ij}).
* The number of cooccupying pairs in each row is at least (c-h). If its bin weights are (W_1,\ldots,W_h), then (sum W_j^2-\sum m_i^2) is twice the weighted number of cooccupying pairs. The minimum square sum of (h) integer weights of total (r) is the balanced one. Sum over the (E) rows and compare with the capacities.
* Take a prefix of (l\le h) largest classes which are pairwise incompatible (pair weight sum >17). Their bins are distinct. Let (W,S_2) be the total and sum of squares of the remaining class weights. Total remaining weight placed in those (l) bins over all lows is at most
[
C=\min\left(E\sum_{i\le l}(17-m_i),\sum_{i\le l<j}a_{ij}m_j\right).
]
In the other (h-l) bins the total weight is at least (R=\max(0,EW-C)). Cauchy and the small-class collision capacities imply
[
R^2\le E(h-l)\left(ES_2+2\sum_{l<i<j}a_{ij}m_im_j\right).
]
For (l=h) the bound simply requires (R=0).
* Finally check existence of one packing of the class weights into four bins in ([17-b,17]).

The exact C++ output is:

| E | b | all partitions | necessary survivors | one-row survivors |
|---|---|---:|---:|---:|
|12|8|613370|4423|4380|
|13|8|613370|216|216|
|14|8|613370|10|10|
|14|9|536827|14|14|
|14|10|469300|26|26|
|15|9|536827|0|0|
|15|10|469300|0|0|
|15|11|409603|0|0|
|16|11|409603|0|0|
|16|12|357075|0|0|
|17|13|310748|0|0|

Every E14 survivor has at least eight partial classes, which are impossible independently of the weights. Indeed, any seven distinct quadratics have at least three cooccupying pairs at each of fourteen lows (seven values in at most four bins). Their total capacity is (2\binom72=42), so equality forces each pair to agree at exactly two lows and all seven to have exactly three two-element bins and one singleton at each low. In particular no triple can coincide among any chosen eight classes. These eight therefore have exactly four two-element bins at every low, and every pair agrees twice.

Let (T(v)) be the homogeneous binary product of the fourteen distinct low arguments' vanishing linear forms. For each of these eight quadratics (q_i), the nonzero product (D_i=\prod_{j\ne i}(q_i-q_j)) has degree fourteen and vanishes at all fourteen lows. Hence (D_i=c_iT) for a nonzero scalar (c_i). At a low where (q_i=q_j), this equality is a simple root of (q_i-q_j), and all other differences are nonzero there. Divide the two identities for (D_i,D_j) by (q_i-q_j) and evaluate at that low. The remaining products of six differences are equal, and the signs are opposite, so (c_i=-c_j). Every pair meets, hence any triangle gives (c_i=-c_i), impossible in odd characteristic.

Consequently **there are at most ten full scalar cosets in any fixed invertible direction of the actual partial code for E14--17**, and at most eleven for E12--13. If the owner is nonprojective then there are none. These statements require no full extension. They use the previous two-full-lines-at-infinity exclusion, conditional on the earlier mass-204 theorem.

## Scope

All enumeration is exact integer arithmetic, with the supplied standalone replay. The full-extension obstruction and the E14 sign argument are analytic. The remaining arbitrary asymmetric partial-code and nonsplit virtual branches remain open; the unrestricted bound 221--255 is unchanged. No claim of independent verification or of Lean formalization of this proof is made.
