# Near-linear weighted prefix replacement with a singleton b source

Agent 32, 14 December 2026. Author-level consequence of a literal UD cap
shift, the subgroup return-tail gap, and the existing A33/A23 scalar theorem.
This closes the singleton pure-b case within the infinite-index class. It
does not claim the same construction for b^m with arbitrary m, nor a uniform
O(n) bound. Independent persistent reviews and external priority are pending.

## 1. Statement

Let C be a finite binary uniquely decodable code of positive words, with
b in C, n=|C|, K=max_(w in C)|w|, and infinite-index generated subgroup
H=<C> in F(a,b). Write A(w) for the number of a's in w.

There is a prefix code P with exactly the same lengthwise weighted demands

    sum_(v in P, |v|=k) 2^A(v)
       = sum_(w in C, |w|=k) 2^A(w)

and

    |P| <= n exp(O(sqrt(log(n+2) log log(n+3)))).         (1)

The constant is absolute and inherits A33/A23's stated author-level
dependency. An additional weighted demand 2^N has a joint realization
within the same asymptotic cardinality bound, using O(log(n+2)) extra
leaves and an additive separation N-K=O(log(n+2)). The explicit marker
parameters in Section 5 are the same conservative integers as in the
no-pure-b corollary.

If C={b}, the result is immediate, with P={b} and the extra leaf a^N for
N>1. Hence assume n>=2 below.

## 2. A literal cap shift supplied by unique decoding

For every w in C\{b}, let i(w) be its number of leading b's, and write

    w=b^i s,  where s starts with a.

There is no other pure-b source word: b and b^j, j>1, would already have
two source factorizations. Define the boundary rotation

    R(w)=s b^i.

It preserves length and a-count and starts with a.

**Lemma 1.** The map R is injective on C\{b}.

**Proof.** Trim both boundary b-runs and write two words as

    u=b^i x b^j,   v=b^s y b^t,

where x,y start and end with a. Equality R(u)=R(v) implies x=y and
i+j=s+t. If u and v are distinct, their initial exponents differ; suppose
i=s+d with d>0. Then t=j+d, and

    b^d v = u b^d.

The left side is a concatenation of d singleton-b source words followed
by v. The right side starts with the different non-b source word u and
ends with d singleton-b source words. This contradicts unique decoding.
Therefore R is injective.

Consequently, if m(k,A) counts words of C\{b} of length k and a-count A,

    m(k,A) <= binom(k-1,A-1).                          (2)

Indeed R injects these words into the length-k, rank-A words beginning
with a. Removing that initial a gives an explicit distinct literal set
of length k-1 and a-count A-1. No assertion that this new set is UD is
needed or used.

## 3. Infinite index removes the shifted odd layer

**Lemma 2.** Every word of C\{b} has at least two a's.

If a word w=b^i a b^j belonged to C, then b and w would generate F(a,b),
because a=b^(-i) w b^(-j). This contradicts the hypothesis that <C> has
infinite index. Thus A(w)>=2 for every remaining source word.

It follows that the divided profile

    length k'=k-1,   rank A'=A-1,   multiplicity m'(k',A')=m(k,A)

has A'>=1. Its demands are even, and (2) is exactly its ordinary literal
cap m'(k',A')<=binom(k',A'). This is where the group hypothesis and the
literal UD cap shift work together.

## 4. Scalar normalization and the prefix construction

For any bias t in (0,1), ordinary Bernoulli Kraft for C gives

    (1-t) + sum_(w in C\{b}) t^A(w)(1-t)^B(w) <= 1.

Dividing the remaining sum by t yields

    G(t)=sum_(w in C\{b}) t^(A(w)-1)(1-t)^B(w) <=1.    (3)

The endpoint inequalities follow by continuity. Thus the divided profile
satisfies every biased Kraft inequality, the literal caps, and evenness.
At p=2/3, put

    delta=1-sum_(w in C) p^A(w)(1-p)^B(w).

The divided profile has deficit

    delta'=1-G(p)=delta/p >= delta.                    (4)

The [return-tail theorem](subgroup-return-tail-agent32.md) gives

    delta >= 1/[64 sqrt(1+log n)].                      (5)

Apply Theorem B of
[`sharp-scalar-slack-agent33.md`](sharp-scalar-slack-agent33.md), inspected
blob `317d34082c5b930461237eb217b0e27605a67ef0`, to this (n-1)-term
divided profile. It provides a prefix code Q realizing it with

    |Q| <= (n-1) 2^(O(sqrt((h+e)e))),

where h=O(log(n+2)) and e=O(log log(n+3)) by (4)-(5). Set

    P={b} union {a q : q in Q}.

The leaf b is incomparable with all words starting with a, and prepending
a preserves prefix freeness within Q. Each new word has one greater
length and a-count, multiplying its weight by two. Therefore P has
exactly the original weighted demand at every length, and its cardinality
is 1+|Q|. This proves (1).

This application uses A33's scalar theorem, including its stated A23
fixed-margin packing dependency. It neither assumes nor tries to prove
that the divided literal dictionary is uniquely decodable. Only (2), (3),
and evenness are inputs to that scalar theorem.

## 5. Exact transfer of the additional marker demand

Use the conservative source-size parameters

    h_n=1+ceil(log_2 n),
    e_n=ceil(log_2(512 sqrt(h_n))),
    B_n=2^(2e_n+1)-1 < 2097152 h_n.

Equivalently e_n=9+ceil(ceil(log_2 h_n)/2), an integer-only formula.
The divided profile has maximum depth K'=K-1 and deficit at least
1/[64 sqrt(h_n)], so A33's protected-cell construction applies with
this e_n. For any N>K with N-K>=B_n-1, ask for the extra divided demand

    2^(N-1) at depth N-1.

The prefix construction realizes it with at most B_n extra leaves.
Prepending a maps it to demand 2^N at depth N. The separation is unchanged:

    (N-1)-(K-1)=N-K.

The singleton leaf b is unaffected, proving the claimed O(log n) marker
cardinality and additive gap. The construction need not contain the
literal word a^N. If the additional demand is intended to correspond to
a new source word, UD admissibility of that source extension is a
separate requirement, as in the no-pure-b corollary.

## 6. What remains for a general pure-b word b^m

Two analogous necessary facts hold, but do not by themselves prove the
required packing theorem.

First, for a UD source containing b^m, move the largest leading multiple
of m b's to the end of each other word. Its remaining leading b-run has
length less than m. If two resulting words were equal, their removed
leading exponents would differ by a nonzero multiple of m, and the same
padding argument as in Lemma 1 would give an ambiguity using b^m. Thus
the map is injective. For each (k,A) it gives the relative literal cap

    m(k,A) <= binom(k,A)-binom(k-m,A),                  (6)

with the second binomial defined as zero when k<m. The right side counts
rank-A words outside the forced b^m cylinder. It is also

    sum_(r=0)^(min(m-1,k-1)) binom(k-r-1,A-1),

the total type capacity of the channels a,ba,...,b^(m-1)a.

Second, let n_1 count all source words with exactly one a, at any length.
Writing the bias of a as t and taking t down to zero gives

    delta(t)=(m-n_1)t+O(t^2).

Ordinary all-bias Kraft yields n_1<=m. If the generated subgroup has
infinite index, the [rank theorem](subgroup-kraft-gap-agent32.md) gives
delta(t)>=t/rank(H) for all sufficiently small t. Hence

    n_1 <= m-1.                                      (7)

This strict count is independent of the lengths of those words. For m=1
it reduces to the absence of one-a words used above.

The outstanding step for m>1 is a simultaneous prefix allocation in the
channels b^r a. The available facts give the total all-bias inequality

    F_mixed(t) <= 1-(1-t)^m,

and the total relative cap (6). They do not prove a separate normalized
Kraft bound for each channel, nor a prefix head preserving the lower
rank stock needed for all later demands. The existing even theorem cannot
be applied independently to channels without that missing allocation.
In particular, this note does not assume that boundary rotations preserve
UD or that greedy stocks stay contiguous after the forced odd leaf.

## 7. A nonprefix example in the new class

Take u=aab, v=aaaab, and

    C={b,u,uv,vv}={b,aab,aabaaaab,aaaabaaaab}.

The alphabet {b,u,v} is prefix, and the token code {B,X,XY,YY} is UD:
its only nonempty Sardinas--Patterson residual is Y. Therefore C is UD,
although u is a prefix of uv. Its subgroup is exactly <b,a^2>, since u
and b give a^2, while all displayed words lie in that subgroup. This
subgroup has infinite index; its folded core has a transposition a and
only one b-loop, at the root.

Conjugating all words by b gives the equally valid positive dictionary

    {b,baa,baabaaaa,baaaabaaaa}.

This exercises the nontrivial boundary rotation while keeping the same
weighted profile. Both have total p-Kraft mass 29263/59049 and deficit
29786/59049. Their divided profile has deficit 14893/19683, exactly
delta/(2/3). This provides an actual nonprefix, variable-length source
for the singleton-b theorem, rather than a scalar-only illustration.

The [exact example record](../sims/subgroup_singleton_b_example32.json)
checks both literal dictionaries by Sardinas--Patterson, folds them
independently to the displayed incomplete core, and verifies the rational
mass and normalization identities. This finite diagnostic is separate from
the analytic A33 packing theorem and supplies no independent-review claim.
