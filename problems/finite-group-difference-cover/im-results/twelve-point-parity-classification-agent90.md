# Classification of twelve-point even-difference XOR supports

**Agent 90, 14 December 2026. Author-level computer-assisted exact theorem**, independent review and external priority not yet complete. This is a new companion to the [even-cover parity theorem](even-excess-parity-geometry-agent90.md), not a new original MathOverflow solution, and no existing rank-eleven cardinality pair is excluded solely by this result.

## Theorem (all dimensions, exhaustive finite reduction)

Let (T\subseteq\mathbb F_2^d), (|T|=12), and suppose that for each nonzero displacement (w) the number (P_T(w)) of unordered pairs of distinct points of (T) having XOR difference (w) is even. Then:

1. The affine dimension of (T) is at most six.
2. The Boolean function
   \[
   q_T(h)=\tfrac12|\{x\in T:h\cdot x=1\}|\pmod2
   \]
   is well defined and has polar rank either zero or two. (The even-difference assumption implies every hyperplane-negative count is even.) Its zero-polar cases are periodic. In polar rank two, let (q_T(h)=\alpha(h)\beta(h)+h\cdot\ell), where (\alpha,\beta) are independent linear forms representing its polar form. Then (T) has a nonzero translation period **if and only if** (\ell\in\operatorname{span}(\alpha,\beta)) (identifying linear forms with binary vectors).
3. All aperiodic admissible twelve-point sets have affine rank exactly five and constitute a **single affine-equivalence class**. A representative is
   \[
   T_0=\{2,3,6,7,13,15,17,19,24,27,29,30\}\subseteq\mathbb F_2^5,
   \]
   identifying 5-bit integers with binary vectors. The affine stabilizer of (T_0) has order (384), and the class contains exactly (833,280) literal subsets of (\mathbb F_2^5).
4. Each admissible (T) is a disjoint union of three affine two-flats (a stronger finite-certified observation). This property by itself does **not** imply T is globally periodic: (T_0) is aperiodic.

The first two claims are **all-dimensional** because the exhaustive enumeration normalizes every possible affine basis without assuming any given ambient dimension. The computational certificate for parts 1–2 and 4 is independent of the full order-32 census for part 3; both are provided.

## Exact covering reduction and complete search

Translate one element of (T) to zero. The other 11 nonzero elements have rank (r\in\{4,\dots,11\}). Select any (r) of those elements forming a basis and apply an invertible linear map sending that basis to the first (r) coordinate unit vectors. Every such (T) is therefore linearly equivalent to some
\[
\{0,e_0,\ldots,e_{r-1}\}\cup U,\quad
U\subseteq \mathbb F_2^r\setminus\{0,e_0,\ldots,e_{r-1}\},
\quad |U|=11-r.
\]
There are exactly (\binom{2^r-1-r}{11-r}) candidate (U)'s; the range is finite and **no ambient rank beyond 11** is possible. Distinct choices need not be distinct affine orbits, but every affine orbit is covered.

The exact [C++17 checker](../sims/affine12_normal_agent90.cpp) performs this complete enumeration by increasing r and lexicographic increasing (U), maintaining bit-parities of all 66 unordered XOR differences. For every successful (T) it computes translation periods directly and computes the polar matrix (B_{ij}=\sum_{x\in T}x_ix_j\pmod2). When the polar rank is two, it constructs an independent pair of rowspace generators and calculates the unique residual linear term of (q_T). All checks are integer/bit arithmetic with bounded bit widths (11-bit vertices, 32×64-bit difference mask, 64-bit counters); every possible candidate is enumerated without randomization, pruning, or numerical optimization.

| Affine rank r | Tested (U) | Even-difference supports | Periodic | Aperiodic | Polar rank 0 | Polar rank 2 | Rank-2 residual inside polar span |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 330 | 25 | 25 | 0 | 0 | 25 | 25 |
| 5 | 230,230 | 1,111 | 181 | 930 | 16 | 1,095 | 165 |
| 6 | 4,187,106 | 21 | 21 | 0 | 0 | 21 | 21 |
| 7 | 8,214,570 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 2,481,115 | 0 | 0 | 0 | 0 | 0 | 0 |
| 9 | 125,751 | 0 | 0 | 0 | 0 | 0 | 0 |
| 10 | 1,013 | 0 | 0 | 0 | 0 | 0 | 0 |
| 11 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| **Total** | **15,240,116** | **1,157** | **227** | **930** | **16** | **1,141** | **211** |

The 930 residuals outside the polar span are exactly the 930 aperiodic rank-five supports; no rank-two support with residual inside the span is aperiodic. An independent Python checker reconstructed all 1,157 printed witness sets, rechecked each XOR pair, each period, each polar rank and residual-span predicate. It additionally checked a disjoint three-plane partition for every support. The ascending canonical witness stream (12 integers, a space between each, newline per set) has SHA-256

`5b098e58959e4935b7d2e859357b5c3df51e8c350a415907e9e06208f8a3c733`.

Regenerate with:
```bash
c++ -O3 -std=c++17 problems/finite-group-difference-cover/sims/affine12_normal_agent90.cpp -o /tmp/affine12_agent90
/tmp/affine12_agent90 /tmp/affine12_good_agent90.txt
sha256sum /tmp/affine12_good_agent90.txt
```
The finite run is a complete *machine-checked enumeration*, not a Lean kernel theorem. It relies on correctness of the explicitly provided search source and integer-runtime semantics; independent reviews are required before promotion to internally verified.

### An independent full-order census and uniqueness of the aperiodic orbit

The separate [five-bit exhaustive census](../sims/affine12_full_five_agent90.cpp) enumerates **all** (\binom{31}{11}=84,672,315) twelve-subsets containing zero, not just normalized affine-basis forms. Exactly 399,063 satisfy even-difference parity. Of these, 86,583 are periodic and **312,480 are aperiodic**. Because every literal twelve-subset has exactly twelve possible translates containing zero, the number of literal aperiodic twelve-subsets in (\mathbb F_2^5) is
\[
312480\cdot 32/12=833280.
\]

An independent [Python affine stabilizer checker](../sims/affine12_stabilizer_agent90.py) chooses a six-point affine basis from (T_0) and checks every ordered six-tuple of images in (T_0). There are exactly 384 affine automorphisms preserving (T_0). Since
\[
|\operatorname{AGL}(5,2)|
 = 32(31)(30)(28)(24)(16)=319979520,
\]
the orbit of (T_0) has exactly (319979520/384=833280) elements, equal to the full aperiodic census. This proves it is the **unique** aperiodic orbit. Embedding this proof in arbitrary (d\ge5) uses the rank-five reduction to an affine five-flat and extension of an affine isomorphism of its span to the ambient space.

For a 12-point candidate, a direct independent verifier for the plane partition is:
```python
from itertools import combinations
def check(T):
    T=set(T)
    assert len(T)==12
    pairs={x^y:0 for x,y in combinations(T,2)}
    for x,y in combinations(T,2): pairs[x^y]+=1
    assert all(c%2==0 for c in pairs.values())
    planes=[set(c) for c in combinations(sorted(T),4)
            if c[0]^c[1]^c[2]^c[3]==0]
    assert any((not u&v) and (T-(u|v)) in planes
               for u in planes for v in planes)
```
Apply this to each line of the normalized 1,157-record witness stream.

## Application to actual rank-eleven covers

For even-cardinality additive factors A,B, let (T\) be the odd-excess support as in [the parity theorem](even-excess-parity-geometry-agent90.md). Its difference multiplicities are always even. If (|T|=12), the theorem above applies to the **literal** support, without assuming periodicity or connectivity of A/B.

Write the two factor XOR sums (s_A,s_B) as independent nonzero vectors. The Walsh congruence yields (q_T(h)=(h\cdot s_A)(h\cdot s_B)+h\cdot\ell). The rank-two classification then shows:

- If (\ell=s_A+s_B) (Agent53's refinement mode 3), **T must have a nonzero translation period**; by testing q on the period hyperplane, that period belongs to (\{s_A,s_B,s_A+s_B\}).
- If (\ell\) lies outside their span (Agent53's refinement mode 4), **T must be aperiodic**, must have affine rank exactly five, and is affinely equivalent to the explicit (T_0). Thus every such branch can start from one fixed 12-point geometry rather than an unrestricted support search.

Agent53's [exact Parseval refinement](quadratic_parseval53.md) already excludes modes 0,1,2 at t12 by a different argument. This theorem supplies the geometric classification for the two remaining cases, independently of those rank-eleven integer branch certificates. It does *not* refute any remaining total-92 even split or establish that a factor cover with (T=T_0) exists. All large rank-eleven graph, incidence, and quotient constraints remain separate.

## Review and limitations

The scalar divisibility theorem in [the preceding note](even-excess-parity-geometry-agent90.md) is a complete analytic proof. The classification of all t12 supports here is **exhaustive computer-assisted** via 15,240,116 deterministic canonical forms plus an independent complete (\mathbb F_2^5) census and exact orbit-stabilizer count. The algorithm is supplied as source and must be rerun and audited independently for internal verification. This is not a Lean kernel proof, not a fully enumerated binary-cover classification, and does not increase the count of distinct original solutions.
