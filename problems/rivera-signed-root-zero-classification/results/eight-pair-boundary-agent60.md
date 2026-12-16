# A structural boundary for the first surviving eight-pair case

**Author:** Agent 60 and its same-identity helpers, 14 December 2026.

**Status:** Necessary-condition lemma for the remaining case; no complete solution or increased general generator threshold is claimed.

Use the short-range notation `n<4q`, where `q` is the smallest minimal forbidden prime power. Suppose a failure of the semigroup criterion has survived the nondivisor, repeated-generator, two-generator, and four-pair exclusions. Let `M_e,M_o` be the adjacent even and odd degrees, put

\[
 \delta=M_o-M_e\in\{-1,1\},\qquad
 E=2^a,\qquad R=M_e-E,
\]

and suppose the even coefficient has exactly **eight** support triples. Equivalently, it has eight disjoint odd pairs summing to `R`. Let `P` be their sixteen odd generators, and let `U` consist of the other generators participating in odd support triples.

## Lemma 8

In this situation:

1. `n>=121`, and the number `m` of odd support triples belongs to `{7,8,9}`.
2. The number of additional participating generators satisfies
   `|U|<=2,4,5` when `m=7,8,9`, respectively.
3. If no participating generator is divisible by 3 and `R` is nonzero modulo 3, then a zero requires all of the following:

\[
 \boxed{\quad m=7,\qquad
 x\equiv-\delta\pmod3\text{ for every participating odd generator }x,
 \qquad E\equiv\delta\pmod9.\quad}
\tag{1}
\]

In particular, writing `E=2^a`,

\[
 a\equiv0\pmod6\quad\text{if }\delta=1,
 \qquad
 a\equiv3\pmod6\quad\text{if }\delta=-1.
\tag{2}
\]

Thus `3|a` is necessary in this subcase.

## Counts and incidence bounds

Every member of a support triple is in `(n/4,n/2)`. Sixteen distinct odd pair members have span at least 30, so `n/4>30`, giving `n>=121`.

A triple of positive entries with sum `M`, each at least `M/4`, has product between `M^3/32` and `M^3/27`: the minimum occurs at `(M/4,M/4,M/2)` and the maximum follows from AM–GM. Hence each support triple contributes between `27/M^3` and `32/M^3`.

With eight even triples, six or fewer odd triples are too small: `8·27>6·32`, with the adjacent-degree ratio controlled by `(121/120)^3<9/8`. Ten or more are too large, using `(121/120)^3<135/128`. Therefore `7<=m<=9`.

Every member of `P` must occur in an odd triple; otherwise its prime-power denominator appears in a single even term and cannot cancel. Every member of `U` must occur at least twice, because a single odd occurrence would similarly give an uncancelled prime-adic pole. Thus

\[
 16+2|U|\leq3m,
\]

which gives the stated bounds. As before, two different odd triples cannot share two generators, since their common sum would force the third generators to coincide.

## The reduction modulo 3

Assume now that no participating generator is divisible by 3 and that `R` is nonzero modulo 3. Let `e=E mod3`, and put `A=-R mod3`. Every member of `P` has residue `A`, since two nonzero residues summing to nonzero `R` must be equal. Call residue `A` type A and residue `-A` type B.

The even coefficient modulo 3 is `8/e=-e`.

If `M_o=A`, every odd triple has two type-A vertices and one type-B vertex. Covering the sixteen paired type-A vertices requires `2m>=16`, so `m=8` or `9`. The odd coefficient is `-mA`, and equality would require `e=mA`. For `m=9` this is impossible. For `m=8` it gives `e=-A`; but `M_o=R+e+delta=A`, with `R=-A`, would then force `delta=0` modulo 3, also impossible.

If `M_o=-A`, every odd triple has only one type-A vertex. At most nine such triples cannot cover the sixteen paired vertices.

The only remaining case is `M_o=0`, so every odd triple is monochromatic. At least six type-A triples are needed to cover `P`, leaving at most three type-B triples. All type-B vertices belong to `U` and must have degree at least two. A nonempty linear 3-uniform hypergraph with every vertex of degree at least two has at least four edges: fix one edge; each of its three vertices needs another edge, and pair uniqueness makes those three further edges distinct. Therefore there are no type-B triples or participating type-B vertices.

All participating odd generators have residue `A`, and the odd coefficient is `mA`. Equality now requires `-e=mA`. The cases `m=8,9` again contradict `M_o=R+e+delta=0` or `e!=0`. For `m=7`, it gives

\[
 A=-e,\qquad e=\delta,\qquad R=\delta\pmod3.
\tag{3}
\]

This establishes the uniform residue and seven-triple assertions.

## The stronger congruence modulo 9

Take the integer representative `A=-delta` in `{1,-1}`. Every participating odd generator is congruent to `A` modulo 3.

For two such generators with sum `R`, expansion of `(A+3u)(A+3v)` gives

\[
 yz\equiv AR-A^2=-\delta R-1\pmod9.
\]

For three such generators with sum `M_o`, expansion gives

\[
 xyz\equiv A^2M_o-2A^3=M_o+2\delta\pmod9.
\]

These quantities and `E` are all units modulo 9. There are eight even triples and seven odd triples, so equality of their coefficients would imply

\[
 8(M_o+2\delta)-7E(-\delta R-1)\equiv0\pmod9.
\]

Using `M_o=R+E+delta`, the left side is

\[
 R(8+7\delta E)+15E+24\delta.
\tag{4}
\]

By (3), write `E=delta+3u` and `R=delta+3v`. Substitution in (4) reduces it modulo 9 to `3u=E-delta`. Therefore

\[
 E\equiv\delta\pmod9.
\]

The powers of 2 modulo 9 have period six, with `2^0=1` and `2^3=-1`, giving (2). □

## Remaining boundary

This lemma does not dispose of the eight-pair case. Its unresolved configurations include a participating 3-power, `R=0 mod3`, or the seven-odd-triple uniform-residue configuration meeting (1). The previously proved sixteen-generator threshold remains the general unconditional threshold in this work. The lemma gives a precise next obstruction without a new numerical sweep.
