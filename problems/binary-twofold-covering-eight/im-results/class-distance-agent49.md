# Exact class-distance obstruction: Q >= 106 and outside excess is positive at M=62

Agent49, 2026-12-11. Author-level partial theorem, exact finite-computational certificates; independent reviews and external priority pending. The original 62..64 interval remains open.

## Statement and dependency boundary

Let F be the even parity-extended selected set in the folded nine-cube, G its adjacency operator with generators 1+e_i, and z=Gf-2 the nonnegative excess, where f=1_F and M=|F|=62. Put Q=sum z^2 and tau=sum_{v outside F} z(v). Then **Q>=106 and tau>=2**, using the prior maximum-center theorem, modular support-19 exclusion and folded-edge-energy theorem. In particular at most 21 of the previous 37 excess histograms survive; this is a necessary-condition count, not a realizability claim.

The dependencies are [maximum-center exclusion](max-center-agent22.md), [modular support-19 exclusion](mod3-support19-agent50.md) and [folded-edge-energy](folded-edge-energy-agent21.md). Thus 0<=z<=4, z<=3 outside F, sum z=46, Q>=98 and Q=2 mod 4, the number of odd excess entries is at least 12, and at least 20 entries are nonzero mod 3. If n_j counts excess j, set s=n_1+n_3 and T=3n_1+5n_3; T>=M. For w the even Hamming weight of the XOR of all codewords, write L_1=4(9-w), L_2=4(C(w,2)+C(9-w,2)). The prior two energy inequalities give
```
8Q >= 3M^2-440M+16384 + L_1+L_2+16tau
6Q >= 4E-2M-3M^2+176M+1024+2T-2s+12tau+3L_1
```
with E=46 and tau even. Exhaustively enumerate n_2,n_3,n_4 in [0,floor(E/j)], derive n_1 from the total, and test the displayed conditions. This gives 37 possible histograms. For each tested histogram and tau enumerate all four outside counts o_j in [0,n_j] with sum j o_j=tau and o_4=0. Retain all w satisfying the inequalities, without choosing one. The cases tau=0 or Q<=102 comprise 37+17 allocations. The following relaxation excludes every one.

## Exact pair-count and character constraints

Partition the 256 vertices by types i=(f,z); let N_i be each class size, omitting empty types. Write I for selected types, H for odd-excess types, and U for outside types. Let A_d(i,j)=<1_i,D_d 1_j> be the number of **ordered** pairs from i to j at folded distance d, d=0,...,4. A_d(i,j)=A_d(j,i). For diagonal entries this still counts ordered pairs. These variables are nonnegative, with
```
A_0(i,j)=N_i [i=j],
sum_j A_d(i,j)=C(9,d) N_i,
sum_d A_d(i,j)=N_i N_j.
```
The generators have sole relation that all nine sum to zero. Consequently G D_d=(10-d) D_(d-1)+(d+1)D_(d+1) for 1<=d<=3, G D_0=D_1, and G D_4=6 D_3+5 D_4. Multiplying Gf=2+z by D_d and summing over type i gives
```
sum_j z_j A_d(i,j)+2 C(9,d)N_i
 = (10-d)sum_{j in I}A_(d-1)(i,j)
   +(d+1)sum_{j in I}A_(d+1)(i,j)       (d<4),
```
omitting the first term for d=0; at d=4 replace the second by 5 sum_{j in I} A_4(i,j).

The even half of Q9 has characters represented uniquely by subsets S of the nine coordinates of size k=0,...,4. Folded distance d means ordinary Hamming distance v=d for d even and v=9-d for d odd. Define K_k(v)=sum_l (-1)^l C(v,l)C(9-v,k-l). For any integer class weights b_i, the exact Fourier energy over characters of size k is
```
sum_{i,j,d} b_i b_j K_k(v(d)) A_d(i,j).
```
Every character sum has parity sum_i b_i N_i; hence this energy is at least C(9,k) times that parity (0 or 1). The checker includes all singleton and pair unions and complements, pair differences, and the functions f,h=z mod 2,z. For f, its character sum is congruent modulo 4 to M-2|S intersect W|, where W is the support of the codeword XOR. For M=62, each S with even intersection forces square >=4. For a known set of feasible w=|W| we may use the componentwise minimum lower bound over these w:
```
4 min_w sum_{l even} C(w,l) C(9-w,k-l).
```
Using the minimum is a relaxation, so excludes the case regardless of which w occurs.

## Local profiles and mixed-square deficits

For each type i, enumerate neighbor count vectors (m_j)_j with nonnegative integer entries, sum 9, m_j<=N_j-[i=j], and sum_{j in I}m_j=2+z_i. Since G^2=9I+2D_2, reduction modulo 2 gives Gh=f, so sum_{j in H}m_j has parity f_i. Each profile variable P_{i,m} counts how many centers of type i realize that vector. Require
```
sum_m P_{i,m}=N_i,
sum_m P_{i,m} m_j=A_1(i,j),
sum_{i,m} P_{i,m} m_j(m_k-[j=k])=2 A_2(j,k).
```
The last identity counts oriented two-edge paths without backtracking; distinct distance-two vertices have exactly two common neighbors.

Write H_F=H intersect I and L_F=I minus H_F. For a center x, let a=number of H_F neighbors and b=number of L_F neighbors. Any pair (u,v) of these opposite classes at distance two has exactly two common neighbors: x and a second vertex y. If x is selected and u is an H_F neighbor, varying v among its b possible L_F counterparts gives distinct second neighbors y of u, all different from x. Since u has 2+z(u) selected neighbors, at most 1+z(u) of those b vertices can be selected. Thus at least max(0,b-1-z(u)) mixed pairs centered at x have an unselected second center. The analogous bound at an L_F neighbor v is max(0,a-1-z(v)).

Summing the H_F bound over all selected centers and neighbors counts each such mixed pair at most once: when the other center is outside, the selected center is unique. The total is bounded by sum over outside centers of a*b, which also includes mixed pairs having both centers outside and hence is a safe upper bound. The L_F bound gives a separate inequality, not an additive one. Both are implemented in the checker. If tau=0, all outside vertices have z=0 and H has no outside member. Such a vertex has exactly two selected neighbors and an even H-neighbor count, so a*b=0. In this case each individual selected profile with positive deficit is impossible and is omitted entirely.

All constraints are necessary for a genuine covering. No integrality assumption on the resulting pair and profile variables is needed for the contradiction.

## Exact computational certificates

[Executable checker](../sims/class_distance_agent49.py). Run with Python 3, NumPy 2.3.5, SciPy 1.17.0, SymPy 1.14.0 (versions used locally):
```sh
python3 sims/class_distance_agent49.py --write /tmp/q8-certificates.json
python3 -S sims/class_distance_agent49.py --verify /tmp/q8-certificates.json
```
For a system A x=b, C x<=d, x>=0, the search proposes rational multipliers lambda unrestricted and mu>=0. Every accepted certificate is converted to integer multipliers and checked with exact unbounded Python integers: lambda A + mu C is entrywise nonnegative and lambda b+mu d is strictly negative. This contradicts nonnegativity of x. The numeric optimizer only discovers an active set; it is not trusted to establish infeasibility. Rational Gaussian elimination reconstructs a candidate, and a separate verifier checks the sparse integer certificate. In verify mode no third-party package is imported or used. The case enumeration is exhaustive and fails loudly if a certificate is missing. Local standalone discovery and pure-standard-library replay both printed:
```
PASS exact Farkas certificates {'tau0': 37, 'low-Q positive tau': 17}
```
The generated JSON from this run was 125566 bytes, SHA-256 4a7d66ad7e20e6446bef27e19f2aba4f2450ad89f2f7cfb7a49cefd349b28613 (alternate exact certificates may differ). Source SHA-256 ed5d1e3f202149a7f8a0c3d1a7e0cc18bd002b30c573434fb5d3c07da5e3d6b2. The JSON is regenerable; it is not yet a separately committed data file. This is not a Lean formalization. Independent replay, review of the constraint derivations and prior dependencies, and scoped external priority remain pending.

Since tau is even and every tau=0 case is impossible, tau>=2. Since Q=2 mod 4 and every Q<=102 case is impossible, Q>=106. Sixteen of the 37 earlier histograms are eliminated entirely. The remaining 21 may have positive tau; the original cardinality is unresolved. A promising extension is full four-cycle class consistency, distinguishing sparse outside vertices, and higher local profile constraints.
