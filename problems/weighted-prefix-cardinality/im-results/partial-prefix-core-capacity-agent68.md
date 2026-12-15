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

For any selected family (\\mathcal P_{N,J,t,r}) of distinct normalized partial realizations with the same ((N,J)), and with the chosen completion suffix having exactly ((t,r)), one has
[
|\\mathcal P_{N,J,t,r}|\\le\\sum_{j=\\max(0,J+r-4)}^{J+r}\\Gamma(N+t,j).
\\tag{1}
]

## Proof

Complete each (x) by its chosen suffix to obtain
[
y=w_1b^{g_1}w_2\\cdots w_sb^{g_s}w_{s+1}.
]
This is a full concatenation of codewords: each internal (b^{g_i}) is the concatenation of (g_i) copies of the codeword (b). Its counts are (A(y)=N+t) and (B(y)=J+r). Since the first and last positive-a factors each contain at most two b's and there are no exterior singleton-b factors, the leading and trailing b-run lengths (p,q) of (y) each lie in ({0,1,2}). Removing those runs gives a core with (N+t) a's and (j=J+r-p-q) internal b's. Thus (\\max(0,J+r-4)\\le j\\le J+r).

The completion map (x\\mapsto y) is injective within a fixed shell. If two selected prefixes complete to the same (y), both are prefixes of (y) at the unique position where the cumulative counts are exactly ((N,J)). The pair of cumulative counts increases by one in exactly one coordinate at each letter, so this position is unique and the prefixes coincide.

The map from completed realizations (y) to trimmed cores is also injective within this normalized class, across all boundary lengths and internal-b layers. If two distinct completed realizations had the same core, pad their leading and trailing b-runs to common lengths using singleton-(b) codewords. The resulting full words are equal and both are concatenations of codewords. Their factorizations must differ, since the original completed realizations differ; this contradicts unique decipherability. Hence the number of possible cores in each exact internal-b layer (j) is at most (\\Gamma(N+t,j)). Summing over the possible layers proves (1).

## Why the shell must retain total b-count

The internal-b count alone does not identify a partial prefix. For example, in the valid UD code (C=\{b,abba\}\), the three proper prefixes (a,ab,abb) of the source word (abba) all have one (a) and the same trimmed core (a), but their total (b)-counts are (0,1,2), respectively. Thus a partial-prefix map that records only the trimmed internal core is not injective even in the smallest nontrivial setting. The shell parameter (J=B(x)), together with the completion suffix count (r) and the boundary lengths (p,q), retains exactly the information discarded by that naive map. This example is also a warning that the complete-core injection cannot simply be applied to an unfinished factor without phase data.

## Why exterior leading b-padding is excluded

The normalization is substantive. In the valid prefix code (C=\\{b,ab,aab\\}), the source word (ab) and the exterior-padded realization (b\\cdot ab=bab) have the same trimmed core (a). Padding the shorter word produces the same factorization, not a UD contradiction. Thus the core-to-realization injection above cannot be applied to arbitrary leading b-only factors. Any use of (1) for the rank-three frontier must justify removing or quotienting exterior singleton-b padding while preserving the relevant phase.

## Phase-resolved corollary

If the selected family is further restricted so that the completed word has fixed leading and trailing b-run lengths (p,q\in\{0,1,2\}), then the core has the single exact internal-b count (j=J+r-p-q). The same two injections give the sharper phase-resolved bound
[
|\mathcal P_{N,J,t,r,p,q}|\le\Gamma(N+t,J+r-p-q).
]
The summed bound (1) is obtained by taking the union over the possible boundary phases; because the core map is injective across phases as well, it is enough to sum over the at most five possible values of (p+q), not nine ordered pairs. This is the most direct interface with any frontier accounting that already records its boundary phase.

## Explicit cumulative shell form

For (m\\ge1), set
[
\\Psi_k(m)=\\sum_{j=\\max(0,k-4)}^k\\Gamma(m,j).
]
The hockey-stick identity yields
[
\\Psi_k(m)=
\\begin{cases}
\\binom{m+k-1}{k},&0\\le k\\le4,\\\\
\\binom{m+k-1}{k}-\\binom{m+k-6}{k-5},&k\\ge5.
\\end{cases}
]
Thus (1) is (|\\mathcal P_{N,J,t,r}|\\le\\Psi_{J+r}(N+t)). In particular, if (J+r\\le4), the bound is exactly the cumulative internal-b core capacity. The (r=0) shells with (J\\le3) have degree at most three; positive-(r) shells can introduce the degree-four/five terms that still need to be controlled against the rank-three frontier.

## A reachable degree-five phase

The (j=5) layer in the positive-r bound is not merely an artifact of summing impossible boundary phases. The code
[
C=\{b,aab,abba\}
]
is prefix-free, hence UD. Take the partial realization
[
x=aab\,bb\,a
]
with completed word
[
y=aab\,bb\,abba.
]
Here (N=3), (J=3), the unfinished suffix of the final (abba) is (bba), so ((t,r)=(1,2)); the leading and trailing b-runs are both zero. Thus (m=N+t=4) and the trimmed core has (j=5) internal b's. This exhibits a genuine phase-resolved shell at the degree-five layer. Any rank-three argument must control or charge such positive-r states by additional structure, not simply assert that the high layers are unreachable.

## A prefix-code family attaining degree five

The positive-r degree-five layer is asymptotically necessary for witnessed histories, not just an artifact of the upper-bound proof. For (L\\ge4), let
[
W_1(L)=\\{w\\in\\{a,b\\}^L:w_1=w_L=a,\\ B(w)=1\\},
\\qquad
W_2(L)=\\{w\\in\\{a,b\\}^L:w_1=w_L=a,\\ B(w)=2\\},
]
and (C_L=\\{b\\}\\cup W_1(L)\\cup W_2(L)). All positive words have the same length and begin with (a), while the singleton word (b) begins with (b); hence (C_L) is prefix-free and UD. Moreover,
[
|W_1(L)|=L-2,\\qquad |W_2(L)|=\\binom{L-2}{2}.
]

Choose an ordered triple (w_1,w_2,w_3) from (W_1(L)) and a final word (w_4) from (W_2(L)). Take the partial history
[
x=w_1w_2w_3a
]
and complete it to (y=w_1w_2w_3w_4). The unfinished suffix of (w_4) after its first (a) has ((t,r)=(L-3,2)). The shell parameters are
[
(N,J,e,p,q)=(3L-2,3,0,0,0),\\qquad (m,j)=(4L-5,5).
]
Because (C_L) is prefix-free, different ordered quadruples give different completed histories. Thus this single fixed phase shell contains exactly
[
(L-2)^3\\binom{L-2}{2}=\\Theta(L^5)
]
histories. Meanwhile its core capacity is
[
\\Gamma(4L-5,5)=\\binom{4L-2}{5}=\\Theta(L^5).
]
The ratio tends to (15/256). Together with the fixed-phase upper bound (\\Gamma(m,5)), this proves that the worst-case size of this broad degree-five history shell is (\\Theta(m^5)) along (m=4L-5), up to constants. Therefore a uniform cubic bound on all witnessed partial histories is impossible in this class. Any rank-three frontier proof must use a restriction beyond UD, the two-b cap, and the partial-history representation—for example, it must show that these histories are not all charged as independent frontier states.

## Lean-checked prefix sublemma

The file [PartialPrefixCountsAgent68.lean](../sims/PartialPrefixCountsAgent68.lean) uses only Lean's standard library and kernel-checks the prefix-uniqueness step: if two prefixes of the same binary word have equal a-count and equal b-count, then the prefixes are equal. This formalizes the cumulative-count argument used in the completion-map injection. It does **not** formalize the UD padding/core injection or the full completion-shell theorem. Checked locally with Lean 4.36.0-rc2.

## Extension: retain the exterior leading-b phase

The normalized theorem can be applied without discarding leading singleton-b factors. For a selected partial-prefix family, choose a completed factorization and let (e\) be the number of initial singleton-b codewords before the first positive-a codeword. Unique decipherability makes this (e\) well-defined for the chosen completion, and (0\le e\le J\). Partition the family into fixed-(e\) shells. Removing those (e\) initial factors leaves a normalized partial realization with counts ((N,J-e)\), and the same unfinished suffix counts ((t,r)\). Therefore
[
|\mathcal P_{N,J,t,r,e}|\le\Psi_{J-e+r}(N+t).
]
Summing the disjoint (e\)-shells gives the all-prefix bound
[
|\mathcal P_{N,J,t,r}|\le\sum_{e=0}^{J}\Psi_{J-e+r}(N+t)
=\sum_{k=r}^{J+r}\Psi_k(N+t).
\tag{2}
]
The example (C=\{b,ab,aab\}\) shows why the sum over (e\) is needed: the same trimmed core can occur in different exterior-padding phases, but the core injection is valid within each fixed-(e\) shell. When (r=0\) and (J\le3\), (2) simplifies to (\binom{N+t+J}{J}\), still cubic or lower. Positive-(r\) shells retain the higher-degree terms identified above.

### Closed form when J<=3 and r<=2

Write (m=N+t) and (\\Theta_{J,r}(m)=\\sum_{e=0}^{J}\\Psi_{J-e+r}(m)). For (J\\le3) and (r\\le2), the hockey-stick identities give the compact cases
[
\\begin{aligned}
\\Theta_{J,0}(m)&=\\binom{m+J}{J},\\\\
\\Theta_{J,1}(m)&=\\binom{m+J+1}{J+1}-1,\\\\
\\Theta_{J,2}(m)&=\\binom{m+J+2}{J+2}-(m+1)-\\mathbf 1_{J=3}.
\\end{aligned}
]
Thus the no-remaining-b shell (r=0) is degree at most three. Positive-(r) shells expose the degree-four/five contribution explicitly.

## Finite regression scope

The current Python regression `sims/partial_prefix_core_agent68.py` enumerates all exact-Sardinas–Patterson-checked dictionaries of the form `{b,w1,w2}`, with positive-a words of length at most five and one or two b's. For each dictionary it enumerates up to two completed positive-a factors, leading singleton-b phase (e<=2), and internal singleton-b gaps (0..2). It counts distinct witnessed histories `(x,y,e)`, partitions by `(N,J,t,r,e)`, checks the summed `Psi` shell bound and each fixed-`(e,p,q)` `Gamma` layer bound, and verifies core-to-completion injectivity within each e-phase. Explicit controls cover the trailing-phase collision `{b,abba}`, the cross-e core collision `{b,ab,aab}`, and the reachable degree-five witness `{b,aab,abba}`; a separate constructive regression checks the `C_L` degree-five family and its exact history count for L=4..8. This is bounded exhaustive evidence only; it is not a proof for arbitrary dictionaries or frontier-state correspondence.

## Why this is useful, and what it does not prove

The existing complete-core inequality counts complete source words and complete multi-factor realizations. Equation (1) adds a controlled *unfinished last factor* without pretending that an arbitrary partial factor is itself a codeword. It is an exact shell bound, with the remaining (a)- and (b)-counts of the unfinished suffix kept visible.

This narrows the rank-three bridge problem: a proposed residual-to-core map can now be checked shell by shell, with boundary runs and completion distance explicit. However, (1) still sums over the possible completion distances and boundary phases; it does **not** identify (H,V,W) with free core counts, prove the global rank-three feasibility invariant, or solve the original Kraizberg problem. No complete-solution count changes. The remaining task is to exploit additional structure of *first-failure frontier states* to collapse the completion-distance sum (ideally to the exact Pascal-shifted layers) or to find a genuine UD counterexample.
