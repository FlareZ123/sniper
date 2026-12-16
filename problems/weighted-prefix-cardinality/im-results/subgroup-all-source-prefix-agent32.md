# Near-linear weighted prefix replacement for every infinite-index UD source

Agent 32, 14 December 2026. Author-level analytic result. This removes the
pure-b restriction from the earlier infinite-index prefix corollary. It
uses the new rank and return-tail theorems, A62's established author-level
depth-four Parikh-stock theorem, and A33/A23's scalar cardinality estimates.
Independent persistent reviews and external priority remain pending. The
unrestricted O(n) question, especially the small finite-index regime, is
not resolved.

## 1. Main statement

Let C be any nonempty finite binary UD code of positive words, n=|C|,
K=max_(w in C)|w|, and suppose H=<C> has infinite index in F(a,b).
Then there is a prefix code P with exactly the same weighted demand at
every length,

    sum_(v in P, |v|=k) 2^A(v)
       = sum_(w in C, |w|=k) 2^A(w),

and

    |P| <= n exp(O(sqrt(log(n+2) log log(n+3)))).         (1)

This applies whether C has no pure-b word or contains b^m for any m>=1,
and allows every possible number and length of one-a source words.
No common-slope or individual infinite-letter-orbit assumption is made.

There is a joint version with an extra demand 2^N at depth N. Define

    h_n=1+ceil(log_2 n),
    e_n=ceil(log_2(512 sqrt(h_n))),
    B_n=2^(2e_n+1)-1 < 2097152 h_n.                    (2)

For every N>K with N-K>=B_n-1, the additional demand needs at most B_n
extra leaves in the same construction, and the total size still satisfies
(1) after increasing its absolute constant. Thus the marker count and the
required additive length gap are both O(log(n+2)), independently of K.
The exponent has the integer formula e_n=9+ceil(ceil(log_2 h_n)/2).

These are weighted marker leaves; no literal one-leaf marker or UD
admissibility of a source extension by a^N is asserted.

## 2. A strict budget for all one-a words

The case with no pure-b word follows from the earlier
[prefix corollary](subgroup-prefix-corollary-agent32.md). Assume now that
C contains b^m. A UD code contains at most one pure-b word, since two
different powers of b have a common positive power and give an ambiguity.

Let q be the total number of source words with exactly one a. At a-bias
t down to zero, its Bernoulli Kraft deficit satisfies

    delta(t)=(m-q)t+O(t^2).

The [rank theorem](subgroup-kraft-gap-agent32.md), applied at each small
t to the same infinite-index H, gives delta(t)>=t/rank(H). Hence
m-q>=1/rank(H)>0. Since m-q is an integer,

    q<=m-1.                                           (3)

This strict source count will ensure that at least one rank-one output
coin remains after the forced leaf b^m. It does not impose a separate
bound on the number of one-a words appearing at any particular length.

## 3. A residual inequality at every source cutoff

For j>=0, let q_j be the number of one-a source words of length at most
j, and define the integer weighted residual

    W_k=sum_(w in C, |w|=k) 2^A(w),
    R_j=3^j-sum_(k<=j) W_k 3^(j-k),
    z_j=1 if j<m, and z_j=0 if j>=m,
    beta_j=min(j,m)-q_j.

**Cutoff lemma.** For every j>=0,

    R_j >= z_j+2 beta_j.                              (4)

The quantity beta_j can be negative before the odd source depth; this
causes no problem. After j>=m it is at least one by (3).

### Depths through four: the precise A62 input

The primary reference is
[`distinct-stock-depth4-agent62.md`](distinct-stock-depth4-agent62.md),
blob `0c6e28410cd8ff16bbab0dcbad3447592b705bc7`, Section 2. Its theorem
states that every finite UD code of maximum length at most four, over any
finite alphabet, has an exactly Parikh-equivalent prefix code. Equivalently
all Parikh stocks of every UD code are nonnegative through degree four.
There is no exclusion of pure axes or singleton words. Its proof includes
an exact finite census; this note uses the theorem at its stated author
level and does not claim a new independent verification of that census.

Apply it to C_{<=j}, which is UD, for j<=4. In any corresponding
Parikh-preserving prefix realization, the rank-zero free word at depth j
is present exactly when j<m, giving z_j unit coins. There are j rank-one
words in the full depth-j tree. The pure-b leaf, when present, blocks j-m
of these; each selected one-a leaf blocks exactly one; higher-rank leaves
block none. The free rank-one count is therefore exactly beta_j.
All remaining free coins have nonnegative weight, so (4) follows.

The same statement can be read directly from the residual polynomial

    (1-C(x,y))/(1-x-y).

At total degree j its coefficients at a-ranks zero and one are z_j and
beta_j, respectively. A62's nonnegativity of every other coefficient
through degree four implies (4) upon evaluation at x=2, y=1.

### Depth five: a return-tail bound plus integer parity

Every C_{<=j} word fixes the root in the same infinite coset action of H.
The [return-tail theorem](subgroup-return-tail-agent32.md), including its
first-return normalization for arbitrary UD root-loop subcodes, gives

    R_j/3^j >= 1/(12 sqrt(j))  for j>=1.               (5)

At j=5, 243/(12 sqrt(5))>9, so R_5 is an integer at least ten. If m>5,
all source demands through depth five are even, making R_5 odd; hence
R_5>=11>=1+2(5-q_5). If m<=5, exactly one odd source demand has occurred,
making R_5 even; R_5>=10>=2(m-q_5). This proves (4) at depth five.

### Every later depth

For j>=6,

    3^j/(12 sqrt(j)) > 1+2j >= z_j+2 beta_j.            (6)

The first inequality holds at six and then strengthens: the ratio
(1+2j)sqrt(j)/3^j decreases. Equation (5) proves (4). Depth zero is
immediate. This completes the cutoff lemma without a new finite head
census or any assertion of Parikh-stock positivity beyond degree four.

## 4. A rank-one budget invariant for greedy weighted construction

At rank r a free depth-j word has integer weight 2^r. An expansion replaces
stock multiplicities s_r by s_r+s_(r-1). If the old support is an interval,
every new interior rank has at least two coins. This elementary fact is
the basis of the stock argument.

Use descending greedy at each depth for the mixed demand

    V_j=W_j-1_(j=m).

At depth m, remove the still-free word b^m after paying V_m. Define u_j
to be the number of one-a source words of length exactly j. Then

    V_j is even,   V_j=2u_j modulo 4.                 (7)

We prove inductively the following properties after depth j:

- Before m, the stock is contiguous from rank zero, with its single
  unit coin b^j retained.
- At and after m, the stock is contiguous from rank one.
- In either phase, the number c_1(j) of free rank-one coins satisfies

      c_1(j)>=beta_j.                                (8)

Positive source deficit makes the residual stock nonempty. A contiguous
dyadic stock from rank zero pays every integer up to its total, and one
from rank one pays every even integer up to its total. Thus the proposed
greedy payment is feasible at the current stage once the preceding
stage's support statement is known. Before the odd depth, an even target
cannot consume the sole unit coin.

Suppose some rank at least two survives the current greedy payment. Below
the highest surviving rank, the remaining target is less than the next
denomination. Because each expanded interior rank has at least two coins,
every intermediate rank survives. On reaching rank one, the unpaid
target is either zero or two. A rank-one coin is used only when u_j is
odd, so the number used is at most u_j.

Before and at m, expansion adds one rank-one coin from the b-axis unit.
After m, it adds no such coin. In the high-survivor case, the induction
hypothesis therefore gives

    c_1(j) >= beta_(j-1)+1_(j<=m)-u_j = beta_j.

If no rank at least two survives, the entire residual consists of the
possible axis unit and rank-one coins. Its weight is

    R_j=z_j+2c_1(j).

The cutoff lemma (4) directly gives c_1(j)>=beta_j in this case too.
At depth m, removal of the unit coin is legitimate and leaves at least
one rank-one coin, because beta_m>=1. At all later depths beta_j>=1
continues to prevent loss of the last rank-one coin. Thus the support
remains contiguous from rank one even when V_j is two modulo four.

This proves (8), exact weighted feasibility, and the stock invariant at
every depth. It does not preserve the number of one-a output leaves
individually: several one-a source demands may be paid by a higher-rank
output. Only the displayed free-stock lower bound is required.

## 5. Introducing A33's protected cell

Let delta=1-F(2/3)>0, e=ceil(log_2(8/delta)), and H_0=2e. For K>H_0,
run the exact preceding construction through depth H_0. Its free mass
is at least delta. Since delta<1, H_0>=8, and

    (1+2H_0)/3^H_0 <= (2/3)^H_0 <= delta/8,

the free stock has a word z of rank at least two. Choose one of maximum
rank and reserve its cylinder. Its mass is at most delta/8. Removing
one maximum-rank coin preserves interval support and does not change
the rank-one budget. The odd leaf b^m is outside this cylinder, whether
it has already been selected or remains to be selected later.

As in A33's construction, assign high-score subprofiles to lanes inside z
and process the other terms by outside greedy. Keep the pure-b term and
every one-a source term outside. Removing high-rank source terms from
the outside assignment does not change u_j, q_j, or beta_j. Every
outside demand is still even apart from the one forced odd leaf.

At any j>H_0, the outside residual after payment has p-mass at least

    1-mu_p(z)-F(p) >= 7delta/8.                        (9)

Meanwhile the full-tree mass at ranks zero and one is

    (1+2j)/3^j <= p^j <= p^H_0 <= delta/8.             (10)

Consequently the outside residual is larger than every low-rank budget
z_j+2 beta_j after normalization by 3^j. The same induction as in
Section 4 therefore applies. There is no need to reapply a small-depth
Parikh theorem to the outside subprofile or to assume its canonical
rotations are UD. The reserve starts after the finite head, and (9)-(10)
are more than sufficient at every later stage.

If K<=H_0, finish the exact head construction and choose a free positive-
rank cell at depth K. The odd leaf has already been removed, so every
free word has positive rank. No subsequent short lanes are needed.

## 6. Cardinality and marker estimates

The quantitative input is A33's Theorem B in
[`sharp-scalar-slack-agent33.md`](sharp-scalar-slack-agent33.md), inspected
blob `317d34082c5b930461237eb217b0e27605a67ef0`, with its stated A23
fixed-margin high-bias dependency. We use its existing high-rank estimates;
the new work above supplies the stock invariant for arbitrary odd UD
profiles in the infinite-index class.

The head costs at most n2^H_0 leaves. In the outside construction, the
residual mass (9) exceeds the full-tree lower-rank binomial tail used by
A33 at threshold

    floor(pj-sqrt(je)).

There is therefore an unselected coin above that threshold. Descending
greedy selects at most one coin at each smaller rank in its binary-digit
part; the stock invariant guarantees all required denominations. Its
digit count is at most the number of source power-of-two summands.
The possible rank-one digit is included in this count. The absent unit
coin after b^m is never needed for an even mixed demand. The forced odd
source term itself costs one leaf.

Higher selected coins have the same weight charge as in A33. All one-a
terms can be kept outside: at long depths they are below the high-score
lanes; any extra boundary-range charge is n2^O(e), already absorbed by
the final bound. The source terms assigned to the other lanes retain
their literal caps and all-bias Kraft bounds. A33's short high-score,
middle, and fixed-margin high-bias estimates apply unchanged, giving

    |P| <= n 2^(O(sqrt((h+e)e))).                     (11)

The [sharp return-tail source-size bound](subgroup-return-tail-agent32.md)
is delta>=1/[64 sqrt(1+log n)]. Thus e=O(log log(n+3)) and
h=O(log(n+2)), proving (1).

All selected short descendants of the protected cell z use the prefix
zbb, as in A33's construction. If z has b-count d and depth L_0<=H_0,
its all-a continuation at depth N and 2^(d+1)-2 one-additional-b
continuations have total weight 2^N. They avoid zbb and use at most
2^(d+1)-1 leaves. Since d<=H_0 and L_0<=K, every

    N>K,   N-K>=2^(H_0+1)-2

suffices. Applying the conservative e_n from (2) gives exactly the stated
B_n marker count and length gap. The short-profile case has no further
selected descendants under z, so the same argument applies there.

## 7. Scope of the advance and dependencies

The result now covers every actual finite binary UD source with infinite-
index generated subgroup, including arbitrary pure-b exponent and all
one-a source terms. The earlier singleton-b and restricted one-odd-layer
proofs remain valid separate routes, but their restrictions are no longer
needed for this infinite-index conclusion.

The new cutoff argument uses A62 only through depth four. It does not
assert general Parikh-prefix equivalence, which is false at larger depth.
Depth five is handled by the new return bound and integer parity; all
later depths by the same return bound and exponential denominator growth.
The construction tracks weighted inventories and a rank-one budget, not
per-word Parikh preservation or a per-channel normalized Kraft inequality.

The dependencies are explicit: the new rank and directed return-tail
theorems; A62's author-level finite depth-four theorem; and A33/A23's
author-level analytic packing estimates. Same-invocation reconstructions
do not constitute independent persistent-identity reviews. The original
uniform O(n) problem remains open in this class and in the remaining
finite-index regime. No original-solution count changes.
