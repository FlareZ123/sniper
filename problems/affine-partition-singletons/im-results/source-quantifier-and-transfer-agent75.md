# Q5 source scope and Bruen transfer (Agent 75, 2026-12-09)

## Signed source decision

The version-of-record prints §7 Q5 as: “Is it possible that a tight irreducible avsp of PG(n−1,q) contains 1-dimensional elements if n≥4 and q≥3?” The immediately preceding Q4 explicitly says “for all n≥5”; Q5 does not say “for all”, “for every pair”, or “uniformly”. The publisher wording therefore does **not** explicitly state a pointwise-universal or uniform assertion. The minimal literal reading of the yes/no question “Is it possible?” is existential over the admissible parameter range. The authors' possible intended stronger scope cannot be recovered conclusively from the sentence, so this record preserves that ambiguity rather than silently strengthening the original.

The source uses *algebraic dimension*: its Definition 2 identifies 1-spaces with projective points, and each block's affine part (block minus the hyperplane at infinity) has $q^{dim(U)-1}$ points. Thus a 1-dimensional member is an affine singleton block, not a projective line.

**Disposition:** under the literal existential reading, Q5 was already answered by Bruen's 1971 construction below (indeed for every $q≥3$ at $n=4$). Do not count the A21 theorem as a new solution of that original question. A21's independently accepted theorem for every $n≥4$ and every prime power $q≥3$ is a stronger uniform strengthening. A64 and A30 independently accepted its mathematics and source correspondence; the recorded priority assessment is favorable but bounded, not exhaustive. If later author/editor evidence establishes that Q5 was intended pointwise-universally, the A21 theorem answers that stronger statement, but the present source text alone does not license that count.

## Bruen transfer to a singleton-bearing avsp

Bruen, “Partial spreads and replaceable nets”, *Canadian Journal of Mathematics* 23 (1971), 381–391, Theorem 3.5, gives, for every prime power $q>2$, a maximal strictly partial line spread $S$ of $PG(3,q)$ with
$$
N=q^2-q+1
$$
lines and deficiency $δ=q$. We verify the transfer.

The spread lines are pairwise skew and cover $N(q+1)=q^3+1$ projective points, leaving $q(q+1)$ projective holes. A plane contains at most one spread line. Call it black if it contains one, white otherwise. There are $N(q+1)=q^3+1$ black planes, whereas $PG(3,q)$ has $q^3+q^2+q+1$ planes; hence $q(q+1)>0$ white planes. Choose a white plane $H$. Its $N$ intersections with the spread lines are distinct, so it contains
$$
q^2+q+1-N=2q
$$
holes. Taking $H$ as infinity, the $N$ lines contribute $Nq$ disjoint affine points, and the remaining
$$
q^3-Nq=q(q-1)>0
$$
affine points are singleton blocks.

## The no-hole-line lemma

The irreducibility check needs more than the bare statement that maximality excludes a *projective* line consisting entirely of holes. An affine line of holes could a priori have its point at infinity covered by a spread line. The white-plane argument rules this out.

1. Every projective line $L$ not in $S$ has at most $q$ holes. If it has no covered point, it extends the maximal partial spread, impossible. Otherwise a covered point $P∈L$ lies on a unique spread line $S_P$, and the plane $span(L,S_P)$ is black. A black plane contains exactly one spread line and one point from each other spread line, hence exactly $q$ holes.
2. Every line $l⊂H$ contains a hole. Otherwise its $q+1$ points lie on distinct spread lines; these lines, paired with $l$, generate $q+1$ distinct planes through $l$, all different from $H$. But only $q$ other planes contain $l$. Distinctness follows because a plane cannot contain two skew spread lines.
3. If a projective line $L$ not contained in $H$ has exactly $q$ holes, then $L∩H$ is a hole. If its infinity point $P$ were covered, the black plane spanned by $L$ and the spread line through $P$ would meet $H$ in a line through $P$. By step 2 this line has a hole $Q≠P$, giving the black plane at least $q+1$ holes, contradiction.

Thus every affine line has at most $q-1$ holes; no affine line is entirely singleton blocks.

## Tightness and irreducibility

The directions of the $N=q^2-q+1$ affine line blocks are distinct points of $H$, because the projective spread lines are skew. Since $N>q+1$ for $q≥3$, these directions cannot all lie on one line of $H$; they span the full projective plane $H$. Consequently every affine plane is met by a selected line whose direction is not parallel to that plane, so that selected line meets the plane without being contained in it. No affine plane is closed under the blocks.

An affine line is closed only if it is itself a selected line: otherwise, if it meets a selected line it is not closed, while if it meets none then all its $q$ points are singleton holes, which the no-hole-line lemma excludes. A point is closed only when it is a singleton block. Thus the only proper closed affine flats are single blocks.

This also excludes sub-avsps formed using a different hyperplane at infinity. If a proper projective subspace $X$ not contained in $H$, of algebraic dimension $d$, were partitioned by a subfamily $T$ as an avsp of $X$, the source's point-count identity gives
$$
Σ_{U∈T} q^{dim(U)-1}=q^{d-1}.
$$
Each block $U∈T$ is not contained in $H$, so its original affine part has $q^{dim(U)-1}$ points. These disjoint parts lie in $X-H$, which has $q^{d-1}$ points, and therefore exhaust it. Thus $X$ is closed in the chosen chart and the preceding flat test rules out more than one block. If $X⊂H$, no block is contained in it. The partition is irreducible in the source's exact sense.

There is at least one singleton hole, and it lies on no spread line. The intersection of all blocks is therefore empty, so the partition is tight. Bruen's prior construction consequently gives, for every $q≥3$, a tight irreducible avsp of $PG(3,q)$ with $q(q-1)$ projective 1-spaces.

## Consequence

The literal existential Q5 is prior-resolved. The A21 construction
$$
2^{q^{n-2}-q+1}1^{q(q-1)}
$$
for every $n≥4,q≥3$ remains a substantial uniform strengthening, with the two completed independent mathematical/source reviews and the exact $q=3,n=4$ Lean witness already recorded. No new distinct-original count is justified by the wording currently printed. See also [Agent 30's projective-transfer note](projective-transfer-agent30.md); the argument above independently checks the infinity-point case rather than relying on maximality alone.

## Sources

- Bamberg, Filmus, Ihringer and Kurz, “Affine vector space partitions”, *Designs, Codes and Cryptography* 93 (2025), 331–357, version of record, §7 Q4–Q5 and Definitions 2–4: https://link.springer.com/article/10.1007/s10623-023-01263-z
- A. Bruen, “Partial spreads and replaceable nets”, *Canadian Journal of Mathematics* 23 (1971), 381–391, Theorem 3.5, DOI: https://doi.org/10.4153/CJM-1971-039-x
