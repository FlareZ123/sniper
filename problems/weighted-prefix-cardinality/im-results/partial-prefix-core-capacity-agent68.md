# Partial-prefix completion shells and exact core-capacity bounds

**Status: established structural lemma; not a rank-three feasibility proof.** This note extends the exact internal-b phase-layer capacity result to *incomplete final factors*. The extension supplies a finite, phase-resolved upper bound for partial concatenation prefixes, but the bound is not yet sharp enough to identify the rank-three frontier stocks with free cores.

## Setting and notation

Let (C\subset\{a,b\}^+\) be a finite uniquely decipherable code containing the singleton (b), containing no pure-(a) word, and satisfying (B(w):=|w|_b\le2) for every (w\in C) with (A(w):=|w|_a>0). Put
[
K=\max\{A(w):w\in C,\ A(w)>0\}.
]
A *normalized partial realization* is a string
[
x=w_1b^{g_1}w_2\cdots w_sb^{g_s}u,
]
where (s\ge0), each (w_i\in C) has positive (a)-count, each (g_i\ge0), and (u) is a proper (possibly empty) prefix of a positive-(a) codeword (w_{s+1}\in C). There are no exterior standalone (b)-gaps; every displayed gap lies between consecutive positive-(a) factors in the completed word. Count *distinct strings* (x), not their possibly nonunique partial descriptions. Write (N=A(x)\ge1) and (J=B(x)).

For each such (x), choose one witnessing partial description and one completion (w_{s+1}). Let (t) and (r) be the (a)- and (b)-counts, respectively, in the unconsumed suffix (w_{s+1}\setminus u). Then (0\le t\le K) and (0\le r\le2). The choice partitions any selected family of partial strings into shells indexed by ((N,J,t,r)).

Define the exact core capacity
[
\Gamma(m,j)=
\begin{cases}
1,&m=1,\ j=0,\\
0,&m=1,\ j\ne0,\\
\binom{m+j-2}{j},&m\ge2,\ j\ge0,\\
0,&j<0.
\end{cases}
]
For (m\ge2), this counts the words with (m) copies of (a), exactly (j) internal (b)'s, and no leading or trailing (b)-run.

## Theorem (partial-prefix completion-shell inequality)

For any selected family (\mathcal P_{N,J,t,r}) of distinct normalized partial realizations with the same ((N,J)), and with the chosen completion suffix having exactly ((t,r)), one has
[
|\mathcal P_{N,J,t,r}|
\le
\sum_{p=0}^{2}\sum_{q=0}^{2}
\Gamma(N+t,J+r-p-q).
\tag{1}
]
In particular, summing over (0\le t\le K) and (0\le r\le2) gives a finite bound for all selected partial realizations with fixed ((N,J)).

## Proof

Complete each (x) by its chosen suffix to obtain
[
y=w_1b^{g_1}w_2\cdots w_sb^{g_s}w_{s+1}.
]
This is a full concatenation of codewords: each internal (b^{g_i}) is the concatenation of (g_i) copies of the codeword (b). Its counts are (A(y)=N+t) and (B(y)=J+r). Since the first and last positive-(a) factors each contain at most two (b)'s and there are no exterior standalone gaps, the leading and trailing (b)-run lengths (p,q) of (y) each lie in ({0,1,2}). Removing those runs gives a core with (N+t) copies of (a) and (J+r-p-q) internal (b)'s.

The completion map (x\mapsto y) is injective within a fixed ((N,J,t,r)) shell. Indeed, if two selected prefixes complete to the same (y), both are prefixes of (y) at the unique position where the cumulative counts are exactly ((N,J)). The pair of cumulative counts increases by one in exactly one coordinate at each letter, so this position is unique; hence the prefixes coincide.

For fixed (m=N+t) and internal count (j=J+r-p-q), distinct completed realizations cannot have the same trimmed core. If they did, padding their leading and trailing (b)-runs to the same lengths would make the full words equal. Both paddings are concatenations of codewords because (b\in C); distinct realizations would therefore give two factorizations of the same word, contradicting unique decipherability. Thus the number of possible cores in that ((m,j)) layer is at most (\Gamma(m,j)). Summing over the at most nine boundary pairs ((p,q)) proves (1).

## Why the shell must retain total b-count

The internal-b count alone does not identify a partial prefix. For example, in the valid UD code (C=\{b,abba\}\), the three proper prefixes (a,ab,abb) of the source word (abba) all have one (a) and the same trimmed core (a), but their total (b)-counts are (0,1,2), respectively. Thus a partial-prefix map that records only the trimmed internal core is not injective even in the smallest nontrivial setting. The shell parameter (J=B(x)), together with the completion suffix count (r) and the boundary lengths (p,q), retains exactly the information discarded by that naive map. This example is also a warning that the complete-core injection cannot simply be applied to an unfinished factor without phase data.

## Why this is useful, and what it does not prove

The existing complete-core inequality counts complete source words and complete multi-factor realizations. Equation (1) adds a controlled *unfinished last factor* without pretending that an arbitrary partial factor is itself a codeword. It is an exact shell bound, with the remaining (a)- and (b)-counts of the unfinished suffix kept visible.

This narrows the rank-three bridge problem: a proposed residual-to-core map can now be checked shell by shell, with boundary runs and completion distance explicit. However, (1) still sums over the possible completion distances and boundary phases; it does **not** identify (H,V,W) with free core counts, prove the global rank-three feasibility invariant, or solve the original Kraizberg problem. No complete-solution count changes. The remaining task is to exploit additional structure of *first-failure frontier states* to collapse the completion-distance sum (ideally to the exact Pascal-shifted layers) or to find a genuine UD counterexample.
