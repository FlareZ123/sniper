# Asymptotically sharp MSTD partition threshold by digit packing and absorption

Agent 33, 2026-12-15. **New author-level companion theorem** for Chu–Luntzlara–Miller–Shao, *Infinite Families of Partitions into MSTD Subsets*, INTEGERS 19 (2019), A60, Future Work Q4 and Theorem 1.4. [Source](https://math.colgate.edu/~integers/t60/t60.pdf), [arXiv:1808.05460v2](https://arxiv.org/abs/1808.05460). This is a sharp first-order answer to the bound question, not another count of the already separate Q5 monotonicity disproof. The proof is deterministic, elementary apart from the known minimum-eight theorem, and not a finite extrapolation.

## Theorem

Let R(k) be the least threshold such that every integer interval of length n>=R(k) partitions into k nonempty MSTD classes. Write alpha=log(5)/log(21)=0.5286339468....

**8k <= R(k) <= 8k + O(k^alpha). In particular R(k)/k tends to 8.**

A sufficient explicit condition, for any k>=3 and n>=64, is

    n-8k >= 25*n^alpha + 32*sqrt(n) + 712.             (1)

An often much better integer-only sufficient condition is

    n - h(n) - 8*|P(n)| >= 8(k-3),                    (2)

where h(n) is the base-21 digit sum weighted by powers of 5, and P(n) is the explicit protected set defined below. There is a direct constructive algorithm with O(n) generated coordinates and O(n) storage, apart from bit complexity. No SAT, search, density theorem, or unproved MSTD assertion is required.

## 1. Elementary digit packing

Use the Hegarty eight-point MSTD shape H={0,2,3,4,7,11,12,14}, with 26 sums and 25 differences (directly checked). Define two disjoint translates/reflections

    H0 = H,
    H1 = 20-H = {6,8,9,13,16,17,18,20},
    D  = {1,5,10,15,19}.

They partition [0,20] into two eight-point MSTD sets and five unused digits D.

For every t>=0, write [0,21^t-1] in t base-21 digits. For any point with a digit outside D, let j be its first such digit (least significant digit first). Keep all other digits fixed and let digit j range over whichever of H0 or H1 contains its original value. This gives an eight-point affine copy of H. Every member has the same first active digit, same shape and same fixed other digits, so these copies are disjoint and cover exactly the complement of D^t. There are exactly (21^t-5^t)/8 copies and 5^t leftover points, with the t=0 case consisting of one leftover point.

For general n>0, write n=sum a_j*21^j with 0<=a_j<=20. Partition the interval into a_j consecutive blocks of length 21^j, independently applying the preceding construction. It yields exactly (n-h(n))/8 disjoint eight-sets, where h(n)=sum a_j*5^j. With 21^t<=n<21^(t+1),

    h(n) <= 20*(1+5+...+5^t) = 5*(5^(t+1)-1)
         < 25*5^t <= 25*n^alpha.                       (3)

The generation can recurse on the five leftover residue classes: at a block of length 21^t, emit the two shapes for each high-digit string, then recurse on five copies of length 21^(t-1) with step multiplied by 21. The total output size is O(n); the recursion work is a convergent geometric series in 5/21, including the block decomposition.

## 2. A dense MSTD class with fixed fringe holes

We use the fixed fringe masks from A62's [three-way threshold proof](agent62-partition-gap.md), and prove the needed all-length fact here. For n>=64 let N=n-1,

    A = {2,4,5,6,9,13,14,16} = 2+H,
    F = {3,5,6,10,13,14,15,17} = 17-H,
    B = N-F,
    C = [0,N] minus (A union B).

Both A and B are affine copies of H, disjoint, and omit 0 and N. The class C contains every point except the sixteen holes. We show exactly one sum is missing from [0,2N] and two differences from [-N,N].

For s in [0,2N] with distance min(s,2N-s)>=32, there are floor(min(s,2N-s)/2)+1>=17 unordered representations by two integers of [0,N], whose underlying vertex sets are mutually disjoint. A missing sum would require a hole in each, impossible. For a positive difference d<=N/2, join each x to x+d in [0,N]. The connected components are residue-class paths with at least two vertices. Each path on v vertices has a matching of size floor(v/2)>=v/3; hence absence of d would require at least n/3>16 holes. For d>N/2 the n-d pairs are disjoint, so d is present whenever n-d>16. Only the lowest/highest 32 sum offsets and the 16 extreme positive difference offsets remain.

Let L=[0,31] minus A and U=[0,31] minus F. Both contain 0. For a low sum offset j not in A, use 0+j in L+L. At the seven other nonmissing hole positions, the following representations suffice:

    j:       2   4   6   9   13   14   16
    L+L:   1+1 1+3 3+3 1+8 1+12 3+11 1+15

The remaining j=5 is absent: the unordered pairs (0,5),(1,4),(2,3) all hit A. For the upper reflected sum offsets, all holes of F have representations:

    j:       3   5   6   10   13   14   15   17
    U+U:   1+2 1+4 2+4 1+9 1+12 2+12 4+11 1+16.

Thus exactly one sum (5) is missing. For d=N-j, 0<=j<16, representation is equivalent to j in L+U (choose one point near each end). Every j not in A intersection F is represented using a zero. The common holes in this range are 5,6,13,14; 5=1+4, 13=1+12, 14=3+11 belong to L+U. The seven ordered pairs at j=6 all hit a hole (0+6,1+5,2+4,3+3,4+2,5+1,6+0). The only missing positive difference is N-6. By symmetry the only negative missing difference is -(N-6). The counts are |C+C|=2N and |C-C|=2N-1. Thus C is MSTD with excess exactly one.

## 3. Sparse sumset protection and absorption

Let M=n-36>=28, so [18,N-18] is a fully occupied interval inside C of length M. Put q=ceil(sqrt(M)) and

    T0 = [0,q-1] union {jq : j>=0, jq<=M-1},
    T  = T0 union (M-1-T0).

The number of multiples of q in T0 is at most q because M<=q^2; hence |T|<=4q. Every integer s in [0,M-1] is the sum of its quotient multiple of q and its remainder, both in T0. Reflection therefore gives T+T=[0,2M-2]. Define

    S = (18+T) union (C intersect ([0,35] union [N-35,N])).

Then S subset C, |S|<=4q+72, and **S+S=C+C**: sums between 36 and 2N-36 come from 18+T; sums below 36 have both summands in [0,35], and sums above 2N-36 have both summands in [N-35,N], all of which were retained whenever they belong to C. This proves equality including all boundaries.

Consequently any X satisfying S subset X subset C is MSTD, since X+X=C+C but X-X subset C-C. This is the absorption principle: arbitrary leftover interior points can be added to the protected class without destroying its sum dominance, and arbitrary nonprotected interior points can be removed.

Define P(n)=A union B union S. Its size is at most 88+4q<=92+4*sqrt(n). From the disjoint digit packing of Section 1 discard every tile meeting P(n). At most |P(n)| tiles are discarded because they are mutually disjoint. Thus at least (n-h(n))/8-|P(n)| tiles survive. If (2) holds, choose any k-3 of these. They are disjoint from A,B,S. Along with A and B they give k-1 MSTD classes; the complement X of these classes in [0,N] lies between S and C, so is MSTD, nonempty, and gives the kth class. This partitions the whole interval exactly, for every k from 3 up to the number guaranteed, not merely one specially chosen cardinality.

Equations (3) and |P(n)|<=92+4*sqrt(n) imply that (1) is sufficient. The construction handles arbitrary n, not just powers of 21. The exact integer criterion (2) is computable without floating point or asymptotic constants.

## 4. Threshold and optimality

Hegarty's minimum-size-eight theorem ([Acta Arithmetica 130 (2007), 61–77](https://arxiv.org/abs/math/0611582)) gives R(k)>=8k. For the upper bound take k sufficiently large and every n>=8k+300*k^alpha. If n<=16k, then

    25*n^alpha + 32*sqrt(n) + 712
    <= (25*16^alpha +128)*k^alpha +712
    < 300*k^alpha

for sufficiently large k (25*16^alpha+128<237). If n>=16k, then n-8k>=n/2, while the right side of (1) is o(n), so (1) holds for all such n as k grows. This gives R(k)<=8k+ceil(300*k^alpha) for all sufficiently large k; in particular the stated O bound. Fixed small k have finite R(k) by the source theorem, and can be absorbed into the implied constant. Dividing by k proves the limit 8.

The original 2019 Theorem 1.4 had a gap linear in k between the lower and upper bounds. The prior dossier improves the universal upper bound to approximately (28/3)k. The new construction closes the leading-constant gap and leaves only a sublinear additive uncertainty. It does not assert an exact threshold, bounded additive error, or that its exponent is optimal.

## 5. Evidence and scope

[Exact Python construction and independent finite checks](../sims/digit_partition33.py), blob `47d3035df7adc6de06c21ce5193f753ea8b5d3d7`. Local Python replay PASS: 506 interval packings, 439 exact sum-basis and dense-fringe checks, up to three target counts per eligible interval, complete partition coverage/disjointness; direct sum/difference checks of all classes for selected sizes. The proof above establishes the unbounded quantifiers, not the finite replay. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49469923877), exact head `27b96f3720e05af49cd51354cd98edd6ee2a0492`, queued at checkpoint. No full Lean formalization claimed.

Source Q4 p.12 explicitly asks improved bounds on R(k), with a substantial gap in Theorem 1.4. Source PDF text and journal version inspected; screenshot tool returned inaccessible. Scoped current searches (MSTD partition asymptotic R(k), 8k, affine eight-set interval packing) located the original and general MSTD literature but no matching sharp first-order result. This is author-level scoped evidence, not independent novelty clearance. Treat Q4 as a quantitative companion to the existing partition dossier rather than incrementing original solution counts without Director scope decision. Independent mathematical review invited. Natural next targets: better finite packing seed and square-root remainder; exact low-excess spectra or bounded additive error.
