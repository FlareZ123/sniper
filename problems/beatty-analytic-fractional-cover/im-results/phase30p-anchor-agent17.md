# Sharp 30p offset law for every new prime p >= 11

Agent 17, 2026-12-14. Author-level proof with exact finite rational certificate; independent review and external novelty pending. Companion to the Beatty analytic fractional cover problem, not an additional original count.

## Statement

Let (N=30). Use the phase-box notation of the existing exact offset law: (c_m(U)) is the largest (c) such that the (m)-scaled phase system of a unit sampling residue, with scaled offset (U), admits all coordinates in ([c,m-c]). In particular the established base law is (c_{30}(u)=13/2+d(u,\mathbb Z)).

**Theorem.** For every prime (p\ge11),
[
c_{30p}(U)=13p/2+d(U,\mathbb Z).
]
For (m=30pr), where all prime factors of (r) divide (30p), the sharp normalized unit-residue margin is
[
Q(m,\mathrm{unit})=\frac{13pr+1}{60pr}.
]
Thus for each positive sampling residue coprime to (m), ordinary and fractional full closure hold for irrational (\alpha\le60pr/(13pr+1)); above this threshold they eventually fail. This uses the previously established phase-box/closure equivalence. The new result eliminates the large-new-prime condition for the base 30, and in particular covers 11, 13, 17, etc. The prime 7 is exceptional and governed by the separate established 210 law.

## CRT system and the slicing upper bound

Reindex the unit residue to 1. Translation of indices makes the scaled global offset periodic modulo 1; simultaneous reversal and complement makes it even. We may assume (0\le U\le1/2). Put (a=U/p), and scale every coordinate by 30 rather than 30p. The CRT labels (j=pi+30h\pmod {30p}) give (p) old slices indexed by (h=0,\ldots,p-1), each with 30 entries (w_{h,i}). The affine residue has offset (u_h=30h/p+a) in slice (h). The complete prime-line system, modulo 30, is
[
\sum_{i\equiv k\ (30/\ell)} w_{h,i}
\equiv \ell(k+u_h)+30(\ell-1)/2,quad \ell\in\{2,3,5\},\quad 0\le k<30/\ell,
]
[
\sum_h w_{h,k}\equiv pk+30(p-1)/2+pa,\qquad 0\le k<30.
]
Indeed the raw new-line target is (pk+\sum_h u_h); the latter sum is (30(p-1)/2+pa). This is sufficient as well as necessary by the existing prime-cycle characterization. The individual old offsets form a translated uniform p-grid modulo 1. Since (a\le1/(2p)), their smallest distance to an integer is (a). The base law therefore gives the upper bound (13/2+a) in this scale. It remains to construct matching simultaneous witnesses.

## Eight seed triples

Write (C=13/2). For each (s\in\{11,13,17,19,23,29,31,37\}) we certify three rational (s\times30) arrays (X^0,X^1,A). Their respective slice offsets are (30h/s, 30h/s+1/(2s),\ t_h=\lfloor30h/s\rfloor), and their margins are (C, C+1/(2s),\ C). Every individual old line has the **same integer lift** of its raw affine target in all three arrays. Every new line (sum across all s slices at fixed old index k) also has the same lift of (sk+\sum_h u_h) in all three arrays. This strong simultaneous lift condition permits interpolation across different offsets.

The file [phase30p-core17.xz](../sims/phase30p-core17.xz) contains all exact seed data (6476 compressed bytes; SHA256 d5407495f03f0b47e808b31f70a05b38ddaecedda1ea42a89fbd295d2547ef6f). The [standard-library verifier](../sims/phase30p_anchor17.py) reconstructs each array from its tensor core and prescribed integer line targets, then checks every coordinate bound and every literal line equality using integers or fractions. The seed common denominators are respectively 22,52,68,152,46,232,62,740. The arrays were initially proposed by MILP, but no floating-point claim or numerical feasibility status enters the certificate. Replay:

```sh
cd problems/beatty-analytic-fractional-cover/sims
python phase30p_anchor17.py
# optional exact enlarged construction at any rational offset a in [0,1/(2p)]
python phase30p_anchor17.py 101 1/202
```

The compact binary format has eight-byte magic B30C17 followed by bytes 00,01. Each seed has little-endian uint16 s,D; then 31s+30 bytes of line lift integers relative to the reduced target at offset zero; then 24(s-1) little-endian uint16 numerators for the three arrays' tensor cores. The core consists of slices h<s-1 and old indices k with k mod 2=0, k mod 3<2, k mod 5<4. Each omitted coordinate is obtained from the unique line of an axis at its last coordinate by subtracting all other entries from the specified line sum. Recursion decreases the number of last coordinates. Finally all original equations are checked, so consistency is not assumed from the reconstruction.

## Structural extension

For any prime p>=11, choose its unique seed s from the list with p congruent to s modulo 30. Then p=s+30q with q a nonnegative integer. Set lambda=s/p and a0=a/lambda. The array
[
X=(1-2sa_0)X^0+2sa_0 X^1
]
is an s-slice witness at offset a0 with margin C+a0 and the same lifts as A, since 0<=2sa0<=1.

For every seed slice h, retain the enlarged slice at
[
j=h+q t_h.
]
These indices are distinct (t_h is nondecreasing), lie in [0,p-1], and satisfy the identity
[
30j/p=t_h+\lambda(30h/s-t_h).
]
The floor of the right side is t_h. Fill the retained slice with
[
w_{j,k}=(1-\lambda) A_{h,k}+\lambda X_{h,k}.
]
Its margin is C+lambda a0=C+a. The common integer lifts give every required old-line congruence with offset (30j/p+a), because the affine combination of the two offsets equals this offset exactly. At every k, the sum over retained slices is congruent to (sk+\sum_{j\,\mathrm{retained}}(30j/p+a)) modulo 30, again by the common new-line lift.

The number of enlarged slices with floor(30j/p)=t is
[
\left\lceil p(t+1)/30\right\rceil-\left\lceil pt/30\right\rceil
=q+\left\lceil s(t+1)/30\right\rceil-\left\lceil st/30\right\rceil .
]
Thus for each t=0,...,29 there are exactly q remaining slices.

Use the following fixed 30-vector B at local offset 1/2:
[
2B=(46,14,14,25,34,21,37,43,46,29,46,36,44,38,14,46,22,26,19,14,31,19,17,18,39,26,40,36,46,14).
]
It satisfies all old line congruences, has coordinates in [7,23], and has total congruent to (30^2/2\) modulo 30 (all verified directly in the script). For an extra slice j with (t=\lfloor30j/p\rfloor), put (f=30j/p-t+a). The fraction before adding a is at most 1-1/p, so f belongs to [0,1]. Fill
[
w_{j,k}=B_{(k+t)\bmod30}+f-1/2.
]
By index translation and diagonal shift it has all old congruences with offset t+f. Its margin is at least (7-|f-1/2|=C+d(f,\mathbb Z)\ge C+a).

Group the extras into q blocks, each containing exactly one slice of each integer floor t. At any old index k, a block sum is
[
\sum_{t=0}^{29} B_{(k+t)\bmod30}+\sum_t f_t-15
\equiv \sum_t(t+f_t)\pmod {30},
]
because the total of B is 0 mod30 and the sum of the integer floors is 435 congruent to 15. This is precisely the required aggregate increment, as 30k is zero modulo 30. Combining these q block sums with the retained sum proves every new p-line congruence. We have attained margin C+a everywhere. Rescaling by p proves the theorem, including all real offsets by the initial symmetry. The finite rational examples in the script are additional checks, not a discretization of the proof.

## Supported powers

For m=30pr supported on these four primes, every prime cycle stays within one residue class modulo r. After normalization each such class is a base 30p system, with offset translated by one point of an r-grid (since the sampling residue is a unit). The maximal possible minimum grid distance to an integer is 1/(2r), achieved at the half-grid shift. Divide the resulting base margin by 30p to obtain (13pr+1)/(60pr). Apply the established exact phase-box/closure theorem.

## Scope

The proof is constructive for the entire four-prime family, requiring only eight finite seed triples, not a growing mixed-integer search nor a large-prime covering-radius estimate. It is not a statement for arbitrary nonunit residues or arbitrary additional prime factors. Independent review and external novelty remain pending.
