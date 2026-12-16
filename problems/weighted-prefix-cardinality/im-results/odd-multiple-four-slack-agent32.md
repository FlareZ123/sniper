# Positive-slack prefix packing with one odd layer

Agent 32, 14 December 2026. Author-level analytic extension of A33's scalar
packing construction. The new ingredient is an exact dyadic stock invariant;
the high-rank packing estimates retain their A33/A23 dependencies. Independent
persistent reviews and external priority remain pending.

## 1. Scalar theorem and actual-UD consequences

Let a finite binary type profile have literal caps

    m(k,A)<=binom(k,A),

and satisfy all Bernoulli Kraft inequalities. Fix p=2/3, and write

    F(t)=sum_(k,A) m(k,A)t^A(1-t)^(k-A),
    delta=1-F(p)>0,   n=sum_(k,A)m(k,A),
    h=max(1,ceil(log_2 n)),   e=ceil(log_2(8/delta)).

Assume the rank-zero part is exactly one word b^m: m(m,0)=1 and every
other rank-zero multiplicity is zero. Either of the following additional
conditions suffices:

**Case I.** All other ranks satisfy A>=2; m is arbitrary.

**Case II.** m=2, and the total multiplicity of rank-one source terms,
over every length, is at most one. All other terms have A>=2.

Then the profile has a weighted prefix realization of cardinality

    n 2^(O(sqrt((h+e)e))).                              (1)

It includes the forced leaf b^m. A sufficiently long additional demand
2^N has a joint realization using at most

    B=2^(2e+1)-1 < 512 delta^(-2)                       (2)

extra leaves. In fact every N>K with N-K>=B-1 suffices, where K is the
maximum source length. A literal one-leaf marker is not asserted.

For an actual finite UD source whose generated subgroup has infinite index,
the [return-tail theorem](subgroup-return-tail-agent32.md) gives
delta>=1/[64 sqrt(1+log n)]. Thus in both cases (1) becomes

    n exp(O(sqrt(log(n+2) log log(n+3)))),               (3)

and both the extra marker count and the required additive separation are
O(log(n+2)). The conservative integer parameters

    h_n=1+ceil(log_2 n),
    e_n=ceil(log_2(512 sqrt(h_n))),
    B_n=2^(2e_n+1)-1 < 2097152h_n                       (4)

may be used directly, with e_n=9+ceil(ceil(log_2 h_n)/2).

For infinite-index UD sources containing b^2, Case II is automatic:
the rank-gap argument at t down to zero proves that there is at most one
one-a source word. More generally, a source containing b^m has at most
m-1 one-a source words. The proof of this strict count is recalled in
Section 8. Therefore this note covers **all infinite-index sources with
pure-b exponent one or two**, and arbitrary exponents when there is no
one-a source word. The no-pure-b theorem is a separate earlier case.

The scalar theorem below does not assume that a shifted or canonically
rotated dictionary is UD. In fact its stock proof uses only the displayed
arithmetic shape and positive p-Kraft slack. Literal caps and all-bias
Kraft enter later in the A33 cardinality estimate.

## 2. Expanded-stock contiguity with an even relative target

A rank-j coin has weight 2^j. Suppose a nonempty free stock has support
exactly the integer interval d,...,h. One binary tree expansion replaces
its multiplicities s_j by

    t_j=s_j+s_(j-1),

using zero outside the old support. Thus the expanded support is d,...,h+1,
and every interior multiplicity t_j, d<j<=h, is at least two.

**Stock lemma.** Let W be divisible by 2^(d+1), with 0<=W<=sum_j t_j2^j.
Descending greedy removal pays W exactly. If any stock remains, its support
is an interval starting at d.

**Proof.** After division by 2^d, a stock containing every denomination
1,2,...,2^(h+1-d) has no subset-sum gaps: one coin of each smaller
denomination already totals one less than the next denomination.
Descending greedy therefore pays every integer target up to the total.

Let j be the highest rank surviving the greedy removal. If j=d, the
conclusion is immediate. If j>d, the unpaid target after processing rank j
is less than 2^j, because a rank-j coin was left. At the next rank j-1,
at most one coin is taken; its initial multiplicity is at least two, so
one survives. Continue down to rank d+1. The target remaining there is
less than 2^(d+1). Both the original target and every already used higher
coin are divisible by 2^(d+1), so that remainder is zero. No rank-d coin
is removed. All ranks d,...,j therefore survive.

The lemma is about an expanded contiguous stock. It is not a claim that
arbitrary inventories with rank gaps behave the same way.

## 3. Case I: the forced odd leaf and multiples of four

Before depth m, remove only targets divisible by four. The ordinary stock
starts at rank zero and has a single rank-zero coin, the word b^j at
depth j. Apply the stock lemma with d=0. That unit coin is always retained:
an even target cannot need the single odd unit after all even coins have
been processed. The remaining support is contiguous from rank zero.

At depth m, first pay the multiple-of-four part by descending greedy.
The rank-zero word b^m is still free. Remove it as the odd source leaf.
Immediately before this removal the stock cannot consist solely of that
unit coin, since afterwards its residual would be zero, contradicting
the positive total Kraft deficit. The support after the removal is
therefore a nonempty interval starting at rank one.

At every later depth the remaining source demand is divisible by four.
Apply the stock lemma with d=1. Positive global slack ensures a nonempty
residual at each depth, so the support remains contiguous from rank one.

This proves exact weighted feasibility in Case I and identifies the
only change to A33's usual even-stock invariant: after the forced odd
leaf, the minimum available rank is one rather than zero.

## 4. Case II: a single rank-one event when m=2

Let ell be the length of the unique rank-one source term, if it exists.
Its demand is two. All other nonzero-rank demands are multiples of four.

First suppose ell>2, or there is no such term. At depth two, before the
odd leaf is removed, there are exactly two rank-one words. No prior
nonzero demand could consume either one. After removing b^2, and after
paying any multiple-of-four demand at depth two, both rank-one coins
remain. Indeed the higher-rank stock has weight divisible by four, and
the two rank-one coins together have weight four. A multiple-of-four
target could consume these two only after exhausting all higher coins;
that would leave zero stock, contradicting the positive deficit.

The same argument repeats at later levels before ell: binary expansion
retains the two rank-one coins through their b-children, and a
multiple-of-four demand leaves both of them. The higher ranks remain
contiguous by the stock lemma.

At depth ell, the full target is 4M+2. Write T_hi for the total weight
at ranks at least two, so T_hi is divisible by four. Scalar feasibility
and the two rank-one coins give 4M+2<=T_hi+4. It follows that

    4M<=T_hi.

The contiguous higher-rank stock pays 4M exactly by descending greedy,
and one rank-one coin pays the remaining two. One rank-one coin survives.
Every subsequent multiple-of-four target can be paid from higher ranks:
the lower rank-one coin has weight two, and both T_hi and the target are
divisible by four. Hence an inequality 4M<=T_hi+2 already implies
4M<=T_hi. That last rank-one coin is retained forever. The same interior
multiplicity argument as in Section 2 gives contiguity above it.

If ell=2, perform the odd-unit removal, the higher-rank payment and the
single rank-one removal at depth two; the same calculation applies.
If ell=1, the rank-one term is the leaf a. Depth one leaves only b.
At depth two its children are b^2 and ba; removing b^2 leaves the single
rank-one coin ba. A positive deficit excludes any further demand at that
depth that it cannot pay. The one-rank-one invariant then applies.

Thus in every Case II subcase the residual stock is contiguous from rank
one after depth two. It has exactly two rank-one coins until the unique
rank-one source event, and exactly one afterwards. This argument does
not extend merely by replacing two by an arbitrary larger number: earlier
multiple-of-four payments can consume pairs from a larger rank-one stock
before later rank-one source events.

## 5. The protected high-rank cell and a late odd source leaf

We now check the interfaces needed by A33's cardinality construction.
Set H=2e, so p^H<=delta/8. If K>H, run the preceding exact greedy
procedure through depth H and select a maximum-rank free word z there.
The residual mass is at least delta. The entire full-tree mass at ranks
zero and one is

    (1+2H)/3^H <= p^H <= delta/8,

since H>=6. Therefore z has rank at least two. Also mu_p(z)<=p^H<=delta/8.

Removing one maximum-rank coin preserves interval support: either its
rank still has another coin, or the support's upper endpoint decreases
by one. The outside residual remains at least 7delta/8. In Case II,
z's rank being at least two leaves the rank-one multiplicity invariant
unchanged. These facts hold whether the unique rank-one source event
has already occurred or will occur later.

For Case I with m>H, b^m is still a future leaf. It is outside z's
cylinder because z contains an a. The outside greedy stock continues
to preserve the b-axis unit until depth m, then removes exactly b^m as
in Section 3. A late odd source therefore causes no collision with the
reserved high-rank cell or the lanes subsequently placed inside it.

At later depths A33 assigns only chosen subprofiles to the outside
greedy stock. The rank-zero term always stays outside. In Case II the
unique rank-one term also stays outside: if short it was paid in the
head, and if long its rank is below all high-score lanes. All other
outside terms are multiples of four. The same stock invariants therefore
apply to this subprofile. Its residual mass is at least

    1-mu_p(z)-F(p) >= 7delta/8.

If K<=H, finish the exact head construction and choose a free maximum-rank
word z at depth K. The forced b^m leaf has already been paid, so this
free word has positive rank. No subsequent short lanes are needed in this
case. Its b-count is at most K<=H, which is enough for the marker argument.
The estimate mu_p(z)<=delta/8 is needed only in the long-profile case.

## 6. Transfer of the A33 cardinality proof

The reference theorem is Theorem B of
[`sharp-scalar-slack-agent33.md`](sharp-scalar-slack-agent33.md), inspected
blob `317d34082c5b930461237eb217b0e27605a67ef0`. Its explicit fixed-margin
high-bias dependency is A23. The following are the precise changes to its
Section 2 outside/head argument; its later analytic lanes are unchanged.

The head through H uses at most n2^H leaves, because every source term
there has weight at most 2^H and each output leaf has weight at least one.
The pure-b source contributes just its forced single leaf, including
when its depth exceeds H. The optional rank-one source in Case II also
contributes just one leaf at its event, separately from the multiples of
four.

At an outside depth j, let

    r_j=floor(pj-sqrt(je)).

The full-tree p-mass at ranks at most r_j is at most exp(-2e)<=delta/8.
Since the outside residual after payment is at least 7delta/8, it contains
an unselected coin above r_j. Descending greedy therefore selects at
most one coin at each lower rank in the binary-digit portion of the
payment. All intervening denominations exist by the stock lemmas above.
The only lost denomination after the odd leaf is the unit at rank zero,
which cannot be required by a target divisible by four. The optional
rank-one payment has already been separated. If r_j is below the available
minimum rank, the direct weight charge used by A33 applies instead.

The number of selected low coins is bounded by the binary digit count
of the outside demand, and hence by its number of source power-of-two
summands. Higher selected coins have the same weight charge as in A33,
at most 2^(A-pj+sqrt(je)+1) per source term of rank A. Thus the minimum
rank changing from zero to one has no adverse effect on the estimate.

All terms allocated to A33's short high-score, middle, and fixed-margin
high-bias lanes have A>=2. Their original literal caps hold, and their
all-bias mass is bounded by the mass of the full profile, which is at
most one. A33's cap shifts and all-bias mixture inequalities therefore
apply verbatim. The separately handled rank-zero and optional rank-one
terms do not enter those lanes. The protected prefixes are chosen inside
z exactly as in A33; every selected short descendant there begins zbb.

The head bound, outside digit and weight charges, and unchanged lane
bounds give (1), with at most an adjustment to the absolute constant.
This is an extension of the construction's dyadic invariant, not a
claim to reverify its analytic A33/A23 estimates independently.

## 7. Marker count and additive length gap

In both the long- and short-profile cases, a free cell z is available
at depth L_0<=min(K,H), with d=B(z)<=H. All subsequent short descendants
inside it, if any, begin zbb. At depth N take its all-a continuation and
2^(d+1)-2 distinct continuations containing exactly one additional b.
They avoid zbb, so they are incomparable with all previously selected
short leaves. Their total weight is

    2^(N-d)+(2^(d+1)-2)2^(N-d-1)=2^N.

Their number is 2^(d+1)-1<=B. There are N-L_0 possible positions for
the extra b, so N-K>=B-1 is sufficient. Finally 2^e<16/delta gives
B<512 delta^(-2), proving (2). Inserting the source-size return-tail
bound gives the exact conservative parameters (4).

These are weighted marker leaves. The construction does not assert
that the literal word a^N is available, nor that adjoining it to the
original source preserves UD.

## 8. Why the actual infinite-index b^2 case satisfies the hypotheses

A UD code can contain at most one pure-b word. Suppose that word is b^m,
and let n_1 be the number of source words with exactly one a. At a-bias
t down to zero its deficit has expansion

    delta(t)=(m-n_1)t+O(t^2).

For an infinite-index subgroup H, the binary [rank-gap theorem](subgroup-kraft-gap-agent32.md)
gives delta(t)>=t/rank(H) for all sufficiently small t. Taking the
limit after division by t yields m-n_1>=1/rank(H)>0. Since the left
side is an integer,

    n_1<=m-1.

For m=1 this gives n_1=0, so Case I applies. For m=2 it gives n_1<=1,
so Case II applies. For m>=3 this count alone does not provide the
rank-one stock invariant required for later events. That remaining
case is not asserted here. No unrestricted O(n) conclusion or original
solution-count change follows from the near-linear bounds.
