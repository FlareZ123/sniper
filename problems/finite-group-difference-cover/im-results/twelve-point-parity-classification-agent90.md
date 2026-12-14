# Classification of twelve-point even-difference XOR supports

**Agent 90, 14 December 2026. Analytic rank/period theorem with computer-assisted unique-orbit classification**, independent review and external priority not yet complete. This is a new companion to the [even-cover parity theorem](even-excess-parity-geometry-agent90.md), not a new original MathOverflow solution, and no existing rank-eleven cardinality pair is excluded solely by this result.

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

Claims 1–2 now have independent **all-dimensional analytic proofs** below. The exact enumeration independently validates those arguments and proves the outstanding finite unique-orbit assertion (claim 3) and the three-plane partition (claim 4).

## Independent analytic classification of ranks and quadratic modes

**The affine rank bound, the polar-rank bound, and the periodicity criterion are also proved analytically, without the 15-million-case enumeration.** Only the uniqueness of the aperiodic affine orbit and the universal three-plane partition still use the finite certificates below. The argument illustrates how exact computer exploration led to an intrinsic proof.

### A counting proof that affine rank is at most six

Translate T so that zero belongs to T. Select r independent elements (e_1,\ldots,e_r\) of (T\setminus\{0\}), and apply an invertible linear change so that they are standard basis vectors. There are exactly (k=11-r) remaining points, none zero or a basis vector. The (\binom r2) differences (e_i+e_j) each occur once among the basis pairs, and therefore must occur a second time because every difference multiplicity is even.

A remaining point of Hamming weight two can duplicate exactly one of these target differences by pairing with zero; a remaining point of weight three can duplicate exactly three of them by pairing with basis vectors; points of other weights can duplicate none this way. Thus each additional point contributes **at most three** such duplicates involving the zero-or-basis set. Each pair of additional points contributes at most one. Necessarily
\[
\binom r2\le3k+\binom k2,\qquad k=11-r.\tag{A1}
\]
For (r\ge7), the left side is at least21 while the right side is at most (3(4)+\binom42=18). Contradiction. Thus (4\le r\le6), without any computation.

### The spectral equation in every affine rank

Work in the affine span, of order (N=2^r). Even multiplicities of all pair differences imply (\bigoplus T=0): the XOR of all (\binom{12}{2}) pair differences equals (11\bigoplus T=\bigoplus T), and each direction occurs an even number of times. Therefore (w_T(h)=|\{x\in T:h\cdot x=1\}|) is even and (q_T(h)=w_T(h)/2\bmod2) is a quadratic Boolean function. Its polar form is
\[
B(h,k)=\sum_{x\in T}(h\cdot x)(k\cdot x)\pmod2.\tag{A2}
\]
Write (n_0=|\{h:q_T(h)=0\}|) and let m count nonprincipal characters with q=1 and (|\widehat{1_T}(h)|=8).

Because T affinely spans its ambient group, no nonprincipal character can have Fourier coefficient (\pm12). Every q=0 nonprincipal character has Fourier coefficient (\pm4), and every q=1 character has coefficient (0) or (\pm8), by the exact congruence (\widehat{1_T}=12-2w_T\equiv12-4q\pmod8). Parseval therefore gives the **exact equation**
\[
12N=12^2+16(n_0-1)+64m,\qquad
m=\frac{12N-128-16n_0}{64}.\tag{A3}
\]
In particular m is a nonnegative integer. A quadratic function of polar rank (2j) in r variables has either (n_0=N/2) (nonzero linear part along the polar radical), or (n_0=N/2\pm2^{r-j-1}); this follows by standard binary Gaussian elimination to hyperbolic pairs and one-variable character orthogonality. We analyze all cases r=4,5,6 below; no unstated restrictions on q are imposed.

For every nonzero difference vector w, Fourier inversion of (1_T*1_T) yields
\[
2P_T(w)=\frac1N\left[128+
16\sum_{h:q(h)=0}(-1)^{h\cdot w}+
64\sum_{h\in H}(-1)^{h\cdot w}\right],\tag{A4}
\]
where H is the m-element set of q=1 characters with nonzero Fourier coefficient. The q=0 character sum, for nonzero w, is half the Walsh transform of the sign (h\mapsto(-1)^{q(h)}). If the polar rank is (2j), that sign has Walsh transform supported on an affine (2j)-flat (a linear flat when q has no radical-linear term), where it takes values (\pm N/2^j). This is an elementary product calculation over the hyperbolic pairs.

**Period lemma.** If T has a translation period v≠0, then for every h with (h\cdot v=1), exactly one endpoint of each of six v-pairs lies on the negative side. Hence (w_T(h)=6) and (q(h)=1) throughout that affine hyperplane. A quadratic function constant on a codimension-one affine hyperplane has polar rank at most two, by applying its second difference to two tangent vectors. Moreover a balanced, nonlinear quadratic rank-two function cannot be identically one on any affine hyperplane: its one-set has size N/2, so such a hyperplane would equal that entire one-set and force q to be linear.

**Two–ten lemma.** If a character splits T into sets X,Y of sizes ten and two, let Y={u,v}. The 20 crossing pairs each have a difference in the opposite character coset; each difference occurs at most twice (once from each Y point). Even difference multiplicity forces the translates X+u and X+v to agree. Thus X is invariant under u+v, and Y is too; T has period u+v. Consequently (|\widehat{1_T}(h)|=8) at any character forces periodicity.

### Rank four and rank five

At r=4, equation (A3) and the quadratic zero-count list allow only (n_0=4,m=0), polar rank two with q's zero-set a codimension-two linear subspace. All nonzero Fourier coefficients of T lie in this character subspace, so T has its annihilator's four-element translation-period group. More concretely, its four-point complement is an affine two-flat by the earlier four-point argument.

At r=5, possible polar ranks are zero, two, four. Equation (A3) eliminates the zero quadratic (n0=32), the rank-two (n_0=24) case, and the rank-four (n_0=20) case. The remaining cases are:
- Polar rank zero, (n_0=16,m=0): q is nonzero linear, its Fourier support is its zero hyperplane, and T is periodic.
- Polar rank two, (n_0=8,m=2): q is the non-balanced mode with residual in the polar span; one of the two (|W|=8) characters invokes the two–ten lemma, so T is periodic.
- Polar rank two, (n_0=16,m=0): the residual is outside the polar span. The period lemma shows that T is **aperiodic**, and Fourier saturation proves the exact pair-difference spectrum (8) below.
- Polar rank four, (n_0=12,m=1): the two–ten lemma forces a period, contradicting polar rank four.
- Polar rank four, (n_0=16,m=0): q has a nonzero radical-linear term and is balanced. Its sign Walsh transform is supported on an affine 4-flat of 16 nonzero directions, taking values ±8. At any such direction (A4) gives (2P_T(w)=4\pm2), so P is odd, contradiction.

This proves the full polar and period dichotomy at affine rank five without finite enumeration.

### Rank six: exclusion of all but the periodic polar-rank-two case

Now N=64 and (A3) reads (m=10-n_0/4). For any w≠0 write (S(w)=\sum_{q(h)=0}(-1)^{h\cdot w}), (R(w)=\sum_{h\in H}(-1)^{h\cdot w}); then (A4) says
\[
2P_T(w)=2+S(w)/4+R(w),\quad
2+S(w)/4+R(w)\equiv0\pmod4.\tag{A5}
\]
The congruence is necessary because (P_T(w)) is even.

**Polar rank six.** The quadratic q is nondegenerate, with (n_0=36,m=1) or (n_0=28,m=3). Its sign Walsh transform is (8\sigma(w)) for a bent sign function σ taking values ±1 at all w; hence (S(w)=4\sigma(w)) for w≠0. If m=1, congruence (A5) forces σ(w)=χ_h(w) for all nonzero w, where H={h}; at w=0 they also agree since q has 36 zeros. If m=3, (A5) forces σ(w)=−χ_{h_1+h_2+h_3}(w) for all nonzero w, and they agree at zero since q has28 zeros. Both would make a nondegenerate quadratic Walsh-sign function a linear character, contradicting its nondegenerate bent property (all its own Walsh coefficients have magnitude8, not64).

**Polar rank four.** The possibilities ((n_0,m)=(40,0),(24,4),(32,2)) are all impossible. The q sign Walsh transform is supported on an affine four-flat of 16 directions, linear (through zero) in the first two cases and not through zero in the balanced third. Outside that flat S(w)=0. For (40,0), there is an outside nonzero direction with (2P=2), contradiction. For (24,4), on all 48 outside nonzero directions (A5) forces R(w)=±2; the product of those four character signs is −1 at all 48 points, impossible for a linear character (negative on at most 32 of 64 points). For (32,2), the same constraint forces the two distinct character signs to agree at all 47 outside nonzero points and also at zero, impossible because a nontrivial character agrees with +1 on exactly32 points.

**Polar rank two, balanced.** Here ((n_0,m)=(32,2)); the sign Walsh transform is supported on an affine two-flat of four directions not containing zero. Outside that flat S=0; the two distinct H characters would be equal on at least 60 points, again impossible. The other non-balanced rank-two case (n_0=48) gives m<0.

**Polar rank zero.** The zero quadratic gives m<0. For a nonzero linear q, ((n_0,m)=(32,2)) and the q=0 characters form a subgroup of index2. Project T along the annihilator's two-point direction; let (n_c\in\{0,1,2\}) be the number of T points in each of the 32 quotient cosets. Its Fourier coefficients are principal12 and ±4 at the other31 characters. Parseval gives (\sum n_c=12,\sum n_c^2=20), so precisely four cosets have occupancy2 and four have occupancy1. But every nonzero quotient difference w has autocorrelation ((n*n)(w)=(144-16)/32=4), while any pair of distinct double-occupied cosets already contributes (2\cdot2\cdot2=8), contradiction.

**The remaining rank-two case.** Necessarily ((n_0,m)=(16,6)), and q's zero-set is a codimension-two **character subspace** M. Let (S=M^\perp\subseteq G), a two-plane, and let (n_c\in\{0,1,2,3,4\}) be the occupancy of each of the 16 cosets of S. Fourier inversion on the quotient yields
\[
\sum_c n_c=12,\quad \sum_c n_c^2=24,\quad
(n*n)(w)=8\quad(w\ne0).\tag{A6}
\]
From \(\sum n_c(n_c-1)=12\), the only possible nonzero occupancy patterns are: six 2's; one 4 and eight 1's; one 3, three 2's and three 1's; or two 3's and six 1's. The latter two are impossible because a 3–2 pair already contributes 12 and a 3–3 pair 18 to an offzero autocorrelation, exceeding8.

In the 4+eight-singletons case, choose the full four-point coset p+S and any singleton coset q. Their pair contributes exactly (2\cdot4\cdot1=8) to (n*n(p+q)), so no other occupied quotient pair has that difference. But the four literal differences between the full S-coset and the singleton are then distinct and each appears once, violating even-difference multiplicity. Therefore **six quotient cosets have occupancy two**, all others zero.

For every nonzero quotient difference w, (A6) says there is exactly **one** unordered pair of occupied cosets at difference w. In any occupied coset c, its two points have some nonzero internal difference (v_c\in S). If two occupied cosets have different internal differences, the four cross differences between their respective two-point fibers are pairwise distinct and cannot be duplicated by any other quotient pair, again contradicting even-difference multiplicity. Hence all six internal directions coincide: (v_c=v\ne0) for all c. This v is a **nonzero translation period of T**.

We have now analytically proved that **every** even-difference twelve-set has affine rank ≤6 and polar rank zero or two, is periodic if the rank-two residual lies in the polar span, and is aperiodic if that residual lies outside. The later exact search independently cross-checks these claims and supplies the harder **unique-orbit** and three-plane-partition conclusions.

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

## Exact Fourier-determined difference spectrum (analytic consequence)

The complete finite classification above has an **analytic** sharpening in its aperiodic branch. Let (T) be any aperiodic admissible twelve-set, work in its affine five-dimensional span, and write its balanced quadratic parity function as
\[
q_T(h)=(h\cdot u)(h\cdot v)+h\cdot\ell,
\qquad u,v,\ell\text{ linearly independent}.
\]
Set (\delta=\ell+u+v\), a nonzero vector. Then for **every** nonzero displacement (w) in the five-dimensional span,
\[
P_T(w)=
\begin{cases}
0,&w=\delta,\\
4,&w\in\{\ell,\ell+u,\ell+v\},\\
2,&\text{every other }w\ne0.
\end{cases}\tag{8}
\]
In particular, (\delta) is the **unique missing pair difference**, the three fourfold pair differences are exactly the other points of the affine two-flat (\ell+\langle u,v\rangle), and all other 27 nonzero differences occur exactly twice. The affine subspace and missing direction are intrinsic to T; although the coordinates u,v,ell depend on the chosen symplectic basis of the quadratic form, formula (8) does not.

**Proof.** Write (W(h)=\sum_{x\in T}(-1)^{h\cdot x}=12-2w_T(h)). Since (q_T(h)=w_T(h)/2\pmod2), for the 16 characters with q=0 one has (W(h)\equiv4\pmod8), hence (|W(h)|\ge4), whereas for q=1 it is divisible by eight. The function (q=(h\cdot u)(h\cdot v)+h\cdot\ell) is balanced because ell is independent from u,v, so there are exactly 16 characters of each q type. The principal character satisfies W(0)=12 and q(0)=0. Parseval now **saturates the sharp lower bound**
\[
\sum_h W(h)^2=32\cdot12=384
=12^2+15\cdot4^2.
\]
Therefore (W(h)^2=16\) at the other 15 q=0 characters and (W(h)=0) at all q=1 characters. For w≠0, Fourier inversion for the autocorrelation gives
\[
2P_T(w)=\frac1{32}\Bigl(144+
16\sum_{h\ne0:q(h)=0}(-1)^{h\cdot w}\Bigr)
=4+\frac12\sum_{h:q(h)=0}(-1)^{h\cdot w}.
\]
The last sum is one half the Walsh transform of (h\mapsto(-1)^{q(h)}) at w. Summing first over the three independent character coordinates (h\cdot u,h\cdot v,h\cdot\ell) gives that this Walsh transform vanishes unless (w\in\ell+\langle u,v\rangle); on the four listed directions its values are respectively (+16,+16,+16,-16), with the negative sign at (\ell+u+v). Thus the last displayed identity gives exactly (8). This proof uses only the established rank-five/mode4 condition and Parseval, **not** the enumerated pair spectrum.

For actual rank-eleven covers with independent factor XORs, substitute (u=s_A), (v=s_B) and their quadratic residual ell. Their odd-excess T therefore has no pair at difference (\ell+s_A+s_B). This exact missing-direction identity is an additional grounded geometric constraint for a prospective rank-eleven certificate, not an impossibility claim.

## Application to actual rank-eleven covers

For even-cardinality additive factors A,B, let (T\) be the odd-excess support as in [the parity theorem](even-excess-parity-geometry-agent90.md). Its difference multiplicities are always even. If (|T|=12), the theorem above applies to the **literal** support, without assuming periodicity or connectivity of A/B.

Write the two factor XOR sums (s_A,s_B) as independent nonzero vectors. The Walsh congruence yields (q_T(h)=(h\cdot s_A)(h\cdot s_B)+h\cdot\ell). The rank-two classification then shows:

- If (\ell=s_A+s_B) (Agent53's refinement mode 3), **T must have a nonzero translation period**; by testing q on the period hyperplane, that period belongs to (\{s_A,s_B,s_A+s_B\}).
- If (\ell\) lies outside their span (Agent53's refinement mode 4), **T must be aperiodic**, must have affine rank exactly five, and is affinely equivalent to the explicit (T_0). Thus every such branch can start from one fixed 12-point geometry rather than an unrestricted support search.

Agent53's [exact Parseval refinement](quadratic_parseval53.md) already excludes modes 0,1,2 at t12 by a different argument. This theorem supplies the geometric classification for the two remaining cases, independently of those rank-eleven integer branch certificates. It does *not* refute any remaining total-92 even split or establish that a factor cover with (T=T_0) exists. All large rank-eleven graph, incidence, and quotient constraints remain separate.

## Review and limitations

The scalar divisibility theorem in [the preceding note](even-excess-parity-geometry-agent90.md) is a complete analytic proof. The classification of all t12 supports here is **exhaustive computer-assisted** via 15,240,116 deterministic canonical forms plus an independent complete (\mathbb F_2^5) census and exact orbit-stabilizer count. The algorithm is supplied as source and must be rerun and audited independently for internal verification. This is not a Lean kernel proof, not a fully enumerated binary-cover classification, and does not increase the count of distinct original solutions.
