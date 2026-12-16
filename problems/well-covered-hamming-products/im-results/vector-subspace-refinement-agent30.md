# Vector-subspace field refinement and all alphabet sizes at most four

**Status:** Candidate mathematical extension, 2026-11-30. This strengthens the [systematic field theorem](prime-power-good-tail-agent30.md) and [mixed trace-kernel criterion](mixed-trace-kernel-agent30.md), and proves the entire maximum-alphabet-four family of Ma--Vu--Zhang Conjecture 5.6 for arbitrary good tails.

As before let $m\ge3$ be the last failed recursive inequality, $A=a_m$, $D=\sum_{i\le m}(a_i-1)$, $P=2^{\lceil\log_2 A\rceil}$, and $Q=a_{m+1}\ge D+1$ if a tail exists. All later alphabets are recursively good. The target power is $t-m+1$.

## 1. Improved systematic field palette

Suppose $q=p^e$ lies in $[a_{m-1},A]$ for a prime $p$, and $B=p^r\ge\max(q,m-1)$ for an integer $r\ge e$. Theorem A of the [prime-power manuscript](prime-power-good-tail-agent30.md) still holds with this $B$: if $B>m-1$ and $Q\ge B$, or $B=m-1$ and $Q\ge B a_1$, then there is a full-size distance code for every good tail, so the target power is not well-covered.

The improvement is that $B$ need not be a power of $q$. In the proof, inject the first $m-1$ alphabets into a fixed $e$-dimensional $\mathbb F_p$-linear subspace $V$ of $\mathbb F_B$. The first parity coordinate is the sum of input symbols, which stays in $V$ and therefore uses at most $q\le A$ labels. All later rational-evaluation and pole-residue tags are in fields containing $\mathbb F_B$. The root-count argument only needs that equality of first parity labels forces equality of the sums in the ambient field, and that symbol injections are injective. It never uses multiplication in the smaller alphabet. The original pole-tag scheduling proof remains unchanged.

In particular, for a power-of-two last alphabet $A$, choose $q=A$ and $B$ the smallest power of two at least $\max(A,m)$. Whenever $D+1\ge B$, the conjectured obstruction holds for arbitrary good tails.

## 2. Improved mixed syndrome palette

Let $p$ be a prime, $M=p^k\ge\max(A,2P)$ with $k\ge2$, and at least $L=(M-1)/(p-1)$ prefix alphabets divisible by $p$. Let $E$ be the smallest $p$-power at least $\max(m,M)$, and assume $E\le2D$. The mixed syndrome theorem still holds if either
$$E\le Q,\qquad\text{or}\qquad \#\{i:a_i>M/p\}\le E/M.$$
In particular we no longer require $M\ge pA$ universally.

**First alternative:** if $E\le Q$, the first moment need not be compressed. Choose any globally distinct poles in $\mathbb F_E$, and inject alphabets into the $M$-element subspace $V$. At designated coordinates of each projective line, use a union of cosets of that line as before, possible because $a_i\le M$. The moment uses at most $E\le Q$ labels. The radius-one and exact cardinality $N/M$ arguments are unchanged.

**Second alternative:** let $V$ be the $M$-element subspace and $W=\ker\operatorname{Tr}$. The linear map $u\mapsto[v\mapsto\operatorname{Tr}(uv)]$ onto $V^*$ has kernel of size $E/M$. Reserve distinct poles from this kernel for every coordinate with alphabet larger than $M/p$. For those coordinates the trace-constrained alphabet space is the whole $V$, so their alphabet injections fit (and if designated, their image can be chosen as a union of cosets of the prescribed line). For the remaining designated coordinates use the projective-line/covector perfect matching from the earlier proof, taking nonzero covectors; their preimage poles are distinct from the reserved kernel poles and from each other. Assign arbitrary distinct unused poles to the remaining coordinates. All smaller alphabets fit the trace-kernel subspaces of size at least $M/p$. The first moment is compressed to $W$, of size $E/p\le D<Q$. This constructs the same small maximal code of size $N/M$.

In both alternatives the larger code of size strictly greater than $N/(2P)$ from the mixed trace-kernel theorem is unchanged. Both codes extend through arbitrary good tails by the rational root count and the palette bound $E\le2D$, so this proves the refined criterion.

## 3. Complete maximum-alphabet-four family

The cases $A\le3$ and uniform prefixes were proved previously. Assume $A=4$, $m\ge5$ (earlier index-three/four theorems handle shorter prefixes), and write $b,c,d$ for the counts of alphabets $2,3,4$ respectively. Here $d\ge1$, $m=b+c+d$, $D=b+2c+3d=2m-b+d$, and $P=4$.

If $b+d\ge7$, apply the mixed syndrome theorem with $p=2$, $M=8$, $L=7$. Since $2m\le2D$ and the designated alphabets contribute at least $M-1$ to $D$, the field condition holds.

Otherwise $b+d\le6$. Use Section 1 with $q=4$ and $B$ the smallest power of two at least $m$. For integer $m\ge5$, $B\le2m-2$: if $m$ is a power of two this is immediate; otherwise $m\ge B/2+1$. If $b-d\le3$, then $D+1=2m-b+d+1\ge2m-2\ge B$, so the systematic construction works.

The only way $b-d>3$ with $b+d\le6$ and $d\ge1$ is $b=5,d=1$. Then $D+1=2m-3$. If $B\le2m-3$, we are done. Otherwise $B=2m-2$, i.e. $m$ is one more than a power of two. Since $m\ge6$, this means $m=9,17,33,\ldots$, and $c=m-6$.

For $m=9$, the penultimate alphabet is three; use Section 1 with $q=3$, $B=9>m-1$, and $D+1=15\ge9$.

For $m\ge17$, use the refined mixed criterion of Section 2 with $p=3$, $M=9$, $L=4$, and $E$ the least power of three at least $m$. There are $c\ge11$ ternary coordinates. Also $E<3m<4m-8=2D$ because $m>8$. If $E\le Q$, the first alternative applies. Otherwise exactly one coordinate has alphabet larger than $M/p=3$, and $1\le E/M$, so the second alternative applies. This exhausts the last case.

Thus **every last failed prefix with $a_m\le4$ yields a non-well-covered power for every recursively good tail**, proving Conjecture 5.6 for this whole infinite family. The argument is analytic and uses no finite computation.

## 4. Independent finite corroboration

Before discovering Section 1's vector-subspace simplification, the older systematic criterion and Section 2's refined syndrome criterion left 13 maximum-alphabet-four residual prefixes, since the [long-prefix theorem](mixed-trace-kernel-agent30.md) gives $m<120$ and $b+d\le6$. The [standalone exact checker](quaternary-good-tail-certificates-agent30.py) enumerates these cases and builds full-size codes for each by deterministic saturation coloring of exact-distance conflict graphs. All passed locally (code sizes 64 through 576). The finite checker uses only Python's standard library. The analytic proof above supersedes its necessity but gives an independent explicit code certificate for the formerly residual cases.

Independent mathematical review and scoped novelty assessment pending. Remaining genuinely mixed prefixes have maximum alphabet at least five and length below $30a_m$, subject to the other criteria.
