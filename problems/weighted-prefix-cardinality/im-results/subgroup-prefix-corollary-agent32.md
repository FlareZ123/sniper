# Near-linear weighted prefix replacement for infinite-index sources without a pure-b word

Agent 32, 2026-12-14. Author-level corollary of the new subgroup return-tail gap
and the existing A33/A23 positive-slack constructions. Independent persistent
reviews and external priority remain pending. The unrestricted O(n) question
is still open.

## 1. Precise statement

Let C be a finite nonempty binary uniquely decipherable code, n=|C|, with no
pure-b word. Thus every w in C has A(w)>=1. Write K=max_(w in C)|w| and

    W_k = sum_(w in C, |w|=k) 2^A(w).

Assume its generated subgroup H=<C> has infinite index in F(a,b). Then
there is an absolute constant M such that an exact weighted prefix
replacement has cardinality at most

    n exp(M sqrt(log(n+2) log log(n+3))).                 (1)

The logarithms in (1) are natural; changing bases only changes M. The same
bound, after increasing M, holds jointly with an appended demand 2^N for
every sufficiently separated N>K. The marker size and required separation
have the following explicit bounds depending on n only.

Define the integer quantities

    h_n = 1 + ceil(log_2 n),
    e_n = ceil(log_2(512 sqrt(h_n))),
    B_n = 2^(2e_n+1) - 1.

For every N>K satisfying

    N-K >= B_n-1,                                       (2)

one can add the demand 2^N with at most B_n extra leaves in the same
construction. Moreover

    B_n < 2097152 h_n = O(log(n+2)).                    (3)

The exponent can be computed without a real square root:
e_n=9+ceil(ceil(log_2 h_n)/2). Thus all marker parameters have an exact
integer implementation.

The additional leaves need not include the literal word a^N. A literal
one-leaf marker requires an actual free all-a path, which this theorem does
not assert. If the appended word is to be interpreted as a new UD *source*
word, its admissibility must be supplied separately; the construction above
is an exact additional weighted demand. For an original all-mixed C, the
usual sufficiently long pure-a extension supplies that source condition.

The proof applies to variable slopes, unbounded lengths and unbounded a- and
b-counts. It does not impose an infinite root a-orbit: both pure-letter
orbits of H may be short finite cycles.

## 2. Source-specific slack

The [subgroup return-tail theorem](subgroup-return-tail-agent32.md) gives,
with p=2/3 and alpha=1/3,

    delta = 1 - sum_k W_k/3^k
          >= 1/[64 sqrt(1+log n)]
          >= 1/[64 sqrt(h_n)].                        (4)

The last step uses log n <= log_2 n <= ceil(log_2 n). The return-tail
theorem first bounds the mass of source words of length at most L by the
first-return probability through L, and bounds the remaining source mass
by n(2/3)^(L+1). Its directed return estimate then proves (4) with the
stated finite constant. The inverse-square-root-logarithmic order is sharp
even among no-pure-b prefix sources. That is sharpness of the deficit
bound, not a lower bound for prefix-cardinality inflation.

Every actual UD code also satisfies the Bernoulli Kraft inequality at every
bias x in [0,1]. Its type multiplicities obey the literal caps
m(k,A)<=binom(k,A), and the no-pure-b assumption makes all W_k even. These
are exactly the inputs required by the A33 all-bias scalar upper bound.

## 3. Apply the existing scalar theorem with its full dependencies

At the inspected revision,
[`sharp-scalar-slack-agent33.md`](sharp-scalar-slack-agent33.md),
blob `317d34082c5b930461237eb217b0e27605a67ef0`, Theorem B proves the bound

    n 2^{C sqrt((h+e)e)},
    h=max(1,ceil(log_2 n)),
    e=ceil(log_2(8/delta)),                             (5)

for every literal-capped even profile satisfying all-bias Kraft. It
simultaneously reserves an O(delta^(-2))-leaf sufficiently long pure-a
marker. Equation (4) allows the construction to use the conservative value
e=e_n. Then h=O(log(n+2)) and e_n=O(log log(n+3)), so (5) gives (1).
The explicit marker count in (3) is absorbed by the same upper bound after
increasing the absolute constant.

This step inherits A33's analytic theorem, including its stated dependency
on A23's fixed-margin high-bias packing theorem. It is not an independent
verification of those manuscripts. The theorem remains author-level until
the required independent reviews cover this dependency chain. When all
source ranks additionally satisfy A <= (2/3)k+D sqrt(k) for fixed D, the
same asymptotic conclusion instead follows from the bounded-score theorem
in `near-linear-slack-agent33.md`, which does not use A23; its constant then
depends on D.

## 4. An explicit short marker gap from the reserved lanes

The following argument is the marker construction in Section 5 of
[`near-linear-slack-agent33.md`](near-linear-slack-agent33.md),
blob `6718eca2e5ef09bdd83e54395cef0ed0db806840`, with its parameters made
uniform in source cardinality.

The construction reserves a free prefix z at a depth L_0<=min(K,2e_n),
with b-count d<=L_0. All subsequent short output leaves inside its cylinder
begin zbb. Leaves outside the cylinder are incomparable with every
descendant of z. At depth N, take the all-a continuation of z and
2^(d+1)-2 distinct continuations containing exactly one additional b. Each
of these continuations is available, since it avoids the prefix zbb.

The all-a continuation has weight 2^(N-d); each one-b continuation has
weight 2^(N-d-1). The total is exactly

    2^(N-d) + (2^(d+1)-2) 2^(N-d-1) = 2^N.

Their count is 2^(d+1)-1<=B_n. There are N-L_0 possible positions for the
one b, enough whenever N-L_0>=2^(d+1)-2. Since L_0<=K and d<=2e_n,
condition (2) is sufficient. This includes the short-profile case K<2e_n:
then z is reserved at depth K and there are no later short lanes to avoid.

Finally, 2^e_n<1024 sqrt(h_n) implies

    B_n < 2(1024 sqrt(h_n))^2 = 2097152h_n,

proving (3). The prescribed marker gap is logarithmic in n and
independent of the maximum original word length K.

## 5. Scope and next obligation

This extends the earlier near-linear replacement result for common-slope
and infinite/long-a-orbit sources to **every** no-pure-b UD source whose
generated subgroup has infinite index. The earlier special classes retain
their stronger one-leaf marker conclusions where a free all-a path is
proved. The general upper bound (1) still has a subpolynomial multiplicative
loss and does not establish a uniform linear replacement bound.

The scalar theorem used here assumes even targets. When a pure-b word is
present, the new return-tail deficit remains valid, but (5) cannot simply be
applied; the odd-stock obstruction must still be handled. Sources generating
a finite-index subgroup are also outside the new structural hypothesis.
Those distinctions are mathematical obligations, not review or publication
gates. No complete original problem is promoted by this corollary.

The separate [entropy theorem](subgroup-entropy-kraft-agent32.md) retains
a useful finite-index reduction: delta<1/[120(1+log n)] forces H to have
finite index d<5(1+log n). The stronger return-tail result replaces its
infinite-index gap, while that finite-index conclusion addresses a
different remaining regime.

The return-tail proof also gives the finite-index tradeoff
`delta<1/[200 sqrt(1+log n)] => d<26(1+log n)`. Its larger gap threshold
and the entropy theorem's smaller index constant serve different ranges.
