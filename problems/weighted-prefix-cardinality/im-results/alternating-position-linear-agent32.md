# Linear weighted prefix replacement for alternating-position-balanced sources

Agent 32, 14 December 2026. **Author-level analytic theorem.** This note
proves a variable-slope linear class for the original weighted prefix
problem. It uses the inspected mixed-rank trimming and count-scale
construction of Agent 33, with a new return constraint and a proved
replacement for that construction's growing-head reserve hypothesis.
Independent persistent-identity review and external priority are pending.

## 1. Statement and exact dependencies

Put p=2/3, q=1/3 and H_p=H_2(p). For a finite nonempty uniquely decodable
binary code C of nonempty words, write n=|C|, A(w)=#a(w), and

    L=log_2(n+2)/H_p.

Call a word **alternating-position-balanced** if its length is even and
the number of a's in its odd positions equals the number in its even
positions. Positions are numbered starting at one in each word.

**Theorem.** Fix D>=0. Suppose every w in C is alternating-position-
balanced and

    A(w)/|w| <= min(5/6, 2/3+D/sqrt(L)).             (1)

There is a constant M_D, independent of all word lengths and of the
number of distinct slopes, and a binary prefix code P with

    sum_(v in P, |v|=k) 2^A(v)
       =sum_(w in C, |w|=k) 2^A(w)   for every k,
    |P|<=M_D n.                                    (2)

A pure-b source word is permitted. Unique decoding allows at most one,
and positional balance makes its exponent g even. The output contains
the forced literal leaf b^g. All other words are mixed: the upper bound
5/6 in (1) excludes a pure-a word. In particular the theorem includes
arbitrarily large pure-b exponents, without an odd-stock feasibility
assumption.

A sufficiently long additional pure-a demand 2^N can be realized in the
same prefix code with total cardinality still at most M_D n, after
increasing M_D. More quantitatively, a gap N-max|w|>=C_D(1+log(n+2))^7
is sufficient. The extra leaves need not include the literal word a^N.
This is a statement about the added weighted demand; interpreting it as
an additional UD source word requires the usual source admissibility.

The theorem permits arbitrary lower slopes, arbitrarily many slopes,
and unbounded word lengths. Its condition is different from conservation
of the usual score 3A-2|w|: both aa and bb are neutral pair blocks, so
the source can vary its ordinary Parikh slope while preserving the
alternating-position constraint. The upper-density restriction (1) is
part of the theorem and is not removed here.

A small nonprefix example is obtained from the prefix macro alphabet
u=aabb and v=aaaabb. Over the macro alphabet, {u,uv,vv} is uniquely
decodable: its Sardinas-Patterson residual set is the singleton {v},
which repeats and contains no codeword or empty word. Prefix
substitution preserves unique decoding. Its three ordinary slopes are
1/2,3/5,2/3, so D=0 suffices, and each binary word has the required
positional balance. The theorem does not assume that a source already
has a prefix realization with the same individual Parikh types.

The packing input is Sections 3-4 of
[modular-multislope-linear-agent33.md](modular-multislope-linear-agent33.md),
inspected Git blob `f272fd7d7205a7dff4fe0681eccaa1ef2ffbf198`. The
descending even-greedy reserve argument is Section 1 of
[near-linear-slack-agent33.md](near-linear-slack-agent33.md), inspected
blob `6718eca2e5ef09bdd83e54395cef0ed0db806840`. The needed statements
and their role are reproduced below. No use is made of A23's high-bias
packing theorem. The dependence on A33 is author-level, not a claim of
independent review of the entire existing construction.

## 2. A permutation action and its centered pair walk

On Z let a exchange 2j with 2j+1 for every integer j, and let b exchange
2j-1 with 2j. Both are fixed-point-free involutions. From an even state,
a moves right and b left; from an odd state their directions reverse.
Thus a word starting at 0 returns to 0 exactly when it has even length
and equal odd-position and even-position a-counts.

Pair successive letters. The four pair tokens have these probabilities
and displacements, measured in units of two original lattice sites:

| Token | Probability | Displacement | Integer weight 2^A |
|---|---:|---:|---:|
| aa | p^2=4/9 | 0 | 4 |
| bb | q^2=1/9 | 0 | 1 |
| ab | pq=2/9 | +1 | 2 |
| ba | pq=2/9 | -1 | 2 |

Consequently the pair-time position X_j is a centered lazy walk on Z,
with probabilities 2/9,5/9,2/9 for -1,0,+1. All source words end at a
pair-time root. Unique decoding in the binary alphabet implies unique
decoding after pairing, since every source length is even.

For completeness, at original length 2m and a-count 2j the exact literal
return cap is binom(m,j)^2; other a-counts have cap zero. This follows by
choosing j a-positions in each parity class. The proof below only needs
the usual weaker binary cap and the return constraint, not an unproved
conversion of this sharper cap into prefix feasibility.

At a different Bernoulli bias theta, the pair law has probabilities
theta(1-theta), theta^2+(1-theta)^2, theta(1-theta), so it is still
centered. Only the fixed law p=2/3 is used for the pressure estimate.
No unproved uniform rank-tilted pressure is needed for (1).

## 3. Quantitative walk inputs and cutoff dilation

Write u_j(x)=Pr(X_j=x), f_j for the first positive pair-time return
probability, and Q_j for no return through pair time j. There are
absolute positive constants c,C such that

    sup_x u_j(x)<=C/sqrt(j+1),
    u_j(0)>=c/sqrt(j+1),
    c/sqrt(j+1)<=Q_j<=C/sqrt(j+1).                 (3)

We also use

    u_j(x)>=c/sqrt(j+1) for |x|<=2 sqrt(j),         (4)

with a suitable absolute c and all sufficiently large j, and

    E[(max_(i<=j)X_i-min_(i<=j)X_i)^2]<=Cj.       (5)

Here are direct justifications of the estimates. The characteristic
function is phi(t)=5/9+(4/9)cos t, which is positive on [-pi,pi].
It is bounded above by exp(-c_0 t^2); Fourier inversion gives the first
bound in (3). Integrating phi(t)^j over |t|<=c_1/sqrt(j+1), where it is
bounded below by a positive constant, gives the second. For (4),
condition on the number B_j of nonzero increments. It has law
Bin(j,4/9). On a central interval of Theta(sqrt(j)) values near 4j/9,
its atoms are bounded below by c/sqrt(j), by the binomial factorial
formula and Stirling bounds. At least a fixed proportion of those
values have the parity of x. Conditional on such a value, the simple
symmetric walk atom at x is at least c/sqrt(j), again by the binomial
formula uniformly for |x|<=2sqrt(j). Summation proves (4). The walk is
a martingale with variance 4j/9; the L2 maximal inequality proves (5).

The lower Q bound follows from the directed return-tail theorem in
[subgroup-return-tail-agent32.md](subgroup-return-tail-agent32.md), applied
at original time 2j. Odd original times cannot be returns. The upper
bound follows from the last-return identity

    sum_(i=0)^j u_i(0) Q_(j-i)=1:

monotonicity of Q gives Q_j sum_(i=0)^j u_i(0)<=1, and the sum of the
displayed lower u bound is at least c sqrt(j+1).

In particular,

    sum_(i<=m) i f_i <=sum_(i<m)Q_i <=C sqrt(m+1)
                     <=C' m Q_m                 (6)

for m>=1. Choose a fixed eta>0 sufficiently small. Convexity on [0,1]
gives exp(eta i/m)-1<=(exp eta-1)i/m, and hence

    sum_(i<=m) f_i exp(eta i/m)<=1.                (7)

All literal first-return words of pair length at most m can therefore
be assigned their original probabilities times exp(eta length/m),
with a dummy token filling any missing mass. Parse any UD source S
of pair lengths at most m into first-return tokens and apply weighted
Kraft. Its length generating function

    F_S(t)=sum_(w in S)mu_p(w)t^(|w|/2)

satisfies F_S(exp(eta/m))<=1. Since exp x>=1+x,

    sum_(w in S)(|w|/2)mu_p(w)
       <=(m/eta)(1-mu_p(S)).                      (8)

The argument is valid for nonprefix sources. First-return tokenization
is unique, and unique decoding is preserved in the token alphabet.

## 4. Relative pressure in a narrow adjacent band

**Pressure lemma.** Let S and B be disjoint subcodes of an
alternating-position-balanced UD code. Suppose all their pair lengths
are at most m and all pair lengths in B lie in [m-b,m], with 0<=b<m.
Then

    mu_p(B)<=C(1-mu_p(S))/log(2+m/(b+1)).           (9)

The constant is absolute and the estimate sums all Parikh ranks at
once. We give the necessary window estimate rather than assuming it
from an atom bound alone.

Put k0=m-b, B0=b+1 and R=m/B0. Bounded R is immediate from weighted
Kraft after enlarging C, so suppose R is large. Let tau be the earliest
ending time of a pair of root visits separated by a time in [k0,m].
Its successive restarts at root endings are iid by the strong Markov
property.

For 0<t<1, UD concatenations in S* B S* ... B S* with N occurrences
of B have total discounted mass

    [F_B(t)/(1-F_S(t))]^N/(1-F_S(t)).

Each such concatenation exhibits N ordered disjoint eligible root
intervals. Greedy earliest endings occur no later than their witness
endings. Distinct concatenations are distinct literal words. Summing
over all possible ending lengths bounds the discounted mass by
E[t^(tau_1+...+tau_N)]/(1-t), where the tau_i are iid copies of tau.
Taking N-th roots therefore gives

    F_B(t)<=(1-F_S(t)) E[t^tau].                   (10)

We next prove a uniform estimate for a possible starting window
[a,a+H], H=floor(k0/2). Condition on the state at a. Decompose the
increments into three independent pieces: the initial path U_i for
0<=i<=H, the middle displacement Z from time a+H to a+k0, and a
fresh path V_i after time a+k0 for 0<=i<=H+b. A qualifying pair whose
start is a+i requires

    U_i=0,    Z=-U_H-V_(i+nu) for some 0<=nu<=b.

The middle length is at least m/3 for large R, so its maximum atom is
at most C/sqrt(m), by (3). Conditional on U,V, its chance is therefore
bounded by that atom maximum times the number of distinct values in

    Tset={V_(i+nu): U_i=0, 0<=i<=H, 0<=nu<=b}.    (11)

Partition [0,H] into blocks of B0 integer times. Call a block active
if it contains a U-root. For block l>=1, the expected number of U-roots
in its doubled interval [l B0,(l+2)B0] is at most
C sqrt(B0/l), uniformly in the initial state, by (3). Conditional on
its first root, the expected number of roots in the next B0 steps is
at least c sqrt(B0), also by (3). Consequently

    Pr(block l active)<=C/sqrt(l),
    E[number of active blocks]<=C sqrt(m/B0).     (12)

Let J=ceil(10 sqrt(B0)log R). The V-range D_l on a doubled block has
second moment at most C B0 by (5), and is independent of U. On blocks
with D_l>J, the number of contributed values in (11) is at most
D_l+1<=2D_l. Cauchy or the second-moment bound gives
E[D_l 1_(D_l>J)]<=C B0/J. By (12), the expected total bad-block
contribution is at most C sqrt(m)/log R.

On every other active block, its contributed values lie within J of
V_i for a U-root time i. They are contained in

    T0={y in Z: exists 0<=i<=H, U_i=0, |V_i-y|<=J}.

For a fixed y, stop the independent pair (U,V) at its first hit of
this strip. Restart there and continue for H additional steps. At
each time s with C0 J^2<=s<=H, equations (3)-(4) give probability at
least c J/s of again satisfying U=0, |V-y|<=J: the U return costs
c/sqrt(s), and the V interval contains Theta(J) atoms each at least
c/sqrt(s). Thus conditional on a hit by H the expected number of
such visits by 2H is at least

    c J sum_(C0 J^2<=s<=H)1/s >=c' J log R.        (13)

The inequality holds for all sufficiently large R because
J^2=O(B0 log^2 R) and H is comparable to m. For the remaining bounded
range of R, enlarge the overall constant.

At each U-root time there are exactly 2J+1 eligible integer centers y.
The expected number of U roots by 2H is at most C sqrt(m), uniformly
in its initial state. Sum (13) over y, using the strong Markov property
of the pair at each first hit. It follows that

    E|T0|<=C sqrt(m)/log R.

Together with the bad-block bound and the middle atom estimate, this
proves that a qualifying pair starting in any window of H+1 times
has conditional probability at most C/log(2+R), uniformly in the
state at the start of that window.

If tau<=k0+h, some qualifying pair starts by h. Cover these possible
starts by O(1+h/m) windows. Hence

    Pr(tau-k0<=h)<=C(1+h/m)/log(2+R).

At t=exp(-1/m), the identity for a nonnegative integer-valued variable

    E[t^(tau-k0)]=(1-t)sum_(h>=0)t^h Pr(tau-k0<=h)

gives E[t^tau]<=C/log(2+R). By (8) and 1-t<=1/m,

    1-F_S(t)<=1-mu_p(S)+(1-t)sum_S(|w|/2)mu_p(w)
             <=C(1-mu_p(S)).

Finally F_B(t)>=t^m mu_p(B)=e^-1 mu_p(B). Substitute these bounds in
(10) to obtain (9).

## 5. Exact low-stock protection and a logarithmic head reserve

We now prove the variant of A33's growing-head setup needed here. By
the general subgroup return-tail bound,

    delta=1-mu_p(C)>=c/sqrt(L)                     (14)

with an absolute c>0. After separating the optional pure-b source term,
every source word has even a-count at least two. Thus every remaining
demand is divisible by four. We first prove the exact low-stock
invariant that handles the optional odd layer.

### Cutoff slack pays for the protected low ranks

Put delta_j=1-mu_p({w in C:|w|<=j}). Then for every integer j>=1,

    delta_j >= (1+2j)/3^j.                        (14a)

For j<=3 there is no mixed positional-balanced word of length at most
j: length-two returns are only aa and bb. The density bound excludes
aa, and the only possible source term is bb. Directly delta_1=1 and
delta_2,delta_3>=8/9, proving (14a) in this range. At j=4, the pair
walk has first-return probabilities f_1=5/9 and f_2=8/81. Thus
Pr(T_original>4)=28/81>=9/81. The return-token Kraft lemma bounds the
entire UD cutoff mass by the first-return mass through that cutoff,
so this proves (14a) at j=4.

For j=2m>=6, the two nonreturn words (ab)^m and (ba)^m have total
probability 2^(m+1)/3^(2m). For j=2m+1>=5, the two nonreturn words
(ab)^m a and (ba)^m b have total probability 3*2^m/3^(2m+1).
They move monotonically away from 0 in the permutation action.
The elementary inequalities

    2^(m+1)>=4m+1  (m>=3),
    3*2^m>=4m+3    (m>=2)

follow from their first cases by induction. Return-token Kraft again
proves (14a). This argument is specific to actual UD root-loop sources;
it is not inferred from scalar Bernoulli Kraft alone.

Before a pure-b exponent g is reached, preserve the rank-zero node b^j
and all j rank-one nodes at depth j. Their total integer weight is
1+2j. If there is no pure-b source term, preserve them at every depth.
At depth g, remove exactly b^g as the required odd leaf. Thereafter the
complement of its cylinder has exactly g rank-one nodes: their unique
a occurs in one of the first g positions. Preserve all of them, of
total integer weight 2g<=1+2j. Every ordinary output has rank at least
two and therefore never removes a protected low node.

Equation (14a) guarantees sufficient high-rank capacity after every
current demand, including the forced b^g payment. The high-rank stock
is contiguous from rank two whenever it is nonempty. To see the
invariant, expand the preceding stock. Every strict interior rank has
at least two coins. Descending greedy pays the current multiple of
four from ranks at least two. Below a highest surviving high coin it
takes at most one coin of each lower rank, so those interior ranks
survive. If all high coins are consumed, only the protected low ranks
remain; the next expansion regenerates rank-two coins from the
rank-one nodes. Targets divided by four are integers and contiguous
dyadic denominations have no subset-sum gaps. The initial depths one
and two contain no ordinary demand, supplying the base case. Thus
this is an exact literal prefix construction at all short cutoffs.

### Bootstrap the count-scale head

Let L tend to infinity and choose integer depths

    h0=ceil(10 log L),   h=2h0.

For large L these depths are below the count-relevant central band.
Process demands through h0 by the protected-low-stock greedy just
proved. The residual mass is at least delta. All protected low nodes
together have mass at most (1+2h0)/3^h0=o(delta), so a free node of
rank at least two exists at depth h0.

Choose a maximum-rank free node z and remove its entire cylinder from
the outside stock. Its mass is at most p^h0<L^-4. Removing a maximum
rank coin preserves contiguity of the high support. Since z has at
least two a's, its cylinder avoids every protected rank-zero and
rank-one node and also the optional future leaf b^g. Continue the same
greedy outside z through depth h. The outside residual at every
processed depth is at least delta-mu_p(z)>=delta/2 for large L. This
exceeds the protected low mass at every depth j>=h0, so removing z
does not invalidate the capacity argument.

Put x=ph-sqrt(h log L). The entire full-tree mass at ranks <=x is at
most L^-2 by Hoeffding, smaller than the outside residual. The largest
outside free rank t_h therefore satisfies

    t_h>ph-sqrt(h log L).                         (15)

The head has cost at most 2^(h+1)<=8 L^14. Its precise leaf count is
irrelevant asymptotically because n grows exponentially in L.

From now on preserve one free node at every available rank at least
two, as well as all the protected low nodes. Expansion grows
the maximum rank by one at each depth, so t_j=t_h+j-h. The early trim
threshold a_j=max(2,floor(pj-2sqrt(j log L))) lies strictly below
t_j for all j>=h and all sufficiently large L. Indeed (15) gives

    t_j-(pj-2sqrt(j log L))
      > (1-p)(j-h)+2sqrt(j log L)-sqrt(h log L)>1.

Thus the contiguous-rank skeleton required by A33's mixed-rank trim
exists. Both the initial rank loss h-t_h and the prefix length |z| are
O(log L)=o(sqrt L). No literal all-a reserve or exact Parikh prefix
realization of the head has been assumed.

## 6. The imported trim inequalities and the early count

Here are the precise A33 trimming facts used, with its lowest active
rank shifted from one to two. At depth j, keep one node of each
available rank at least two as a skeleton, together with the protected
low nodes. For a threshold a between 2 and t_j-1, write an ordinary
demand as W=Q 2^a+R, 0<=R<2^a. It is divisible by four, so the binary
digits of R start at rank two. Pay those digits from extra low-rank
coins, and pay the high multiple from
the contiguous denominations at ranks >=a. The number of leaves is
at most

    sum_A n_(j,A) 2^max(0,A-a).                   (16)

If instead one greedily keeps the high eligible remainder, its
normalized post-demand upper tail at every rank threshold r satisfies

    T_new(r)>=min(R_total,T_old(r))-e_j-p^j,       (17)

where e_j is the total pre-stock excluded by the skeleton and ranks
below a, including the protected low nodes. Their mass is at most
(1+2j)/3^j=O(p^j). The optional b^g term is excluded from all ordinary
trims and is placed literally at its own depth. Removing that rank-
zero node is exact bottom trimming, so it adds no error to (17).
Pascal expansion of tails is Bernoulli convolution and is
1-Lipschitz. Iterating (17) gives

    T_j(r)>=I_j(r)-sum_(h<i<=j)(e_i+p^i),
    I_j(r)>=R_j Q_j([r,infinity)).                (18)

Here I is ideal fractional bottom trimming, R_j the residual outside
mass, and Q_j the normalized untrimmed descendant rank distribution
from the actual free stock at depth h. These are exactly the mixed-
rank statements in A33 Sections 3-4, at the pinned blob in Section 1;
the divisibility-by-four condition makes the minimum-rank shift valid.

Set

    W=ceil((20/H_p)sqrt(L log L)),
    H=floor(L-W),   ell=ceil(L+W).

At h<j<=H use a_j from Section 5. Hoeffding bounds the excluded
full-tree lower tail by L^-8. The skeleton and protected low nodes
cost O(p^j), so e_j<=L^-8+C p^j. The post-demand outside mass is at
least delta-mu(z),
which exceeds these errors, ensuring feasibility of the high multiple.
The accumulated error in (18) is at most

    L^-7+C p^h=o(delta).                          (19)

For ranks A>a_j, the literal cap n_(j,A)<=binom(j,A) and the entropy
identity H_2(A/j)+A/j=log_2 3-D_2(A/j||p) imply

    n_(j,A)2^(A-a_j)
       <=2^(H_p j+2sqrt(j log L)+1).

Summing over at most O(L^2) early types and depths j<=L-W is O(n),
with the chosen coefficient in W. Terms with A<=a_j cost at most their
ordinary source count by (16). The forced pure-b leaf contributes one
at its own depth. Together with the head's 8L^14=o(n) count,
all early output has O(n) cardinality.

## 7. The central band consumes a vanishing part of its available slack

Let S contain the source words of original length <=H and let B contain
those of lengths H<|w|<ell. Apply the pressure lemma in pair time with

    m=floor((ell-1)/2),
    k0=floor(H/2)+1,   b=m-k0.

If B is empty there is nothing to prove. Otherwise m is comparable to
L, b+1=O(sqrt(L log L)), and m/(b+1) tends to infinity. Thus, writing
delta_H=1-mu_p(S),

    mu_p(B)<=C delta_H/log L=o(delta_H).            (20)

This bound aggregates all source ranks in the band, including
arbitrarily many different slopes.

At depth H, the untrimmed descendants from every possible initial rank
at depth h put a fixed positive mass c_D in ranks at least
pH+8(D+1)sqrt L. This is the ordinary binomial CLT uniformly over the
O(h)=o(sqrt L) initial shift. Equations (18)-(19), and mu(z)=o(delta),
give actual outside upper-tail mass at least (c_D/4)delta_H there.
Under untrimmed expansion to any later band depth, the added centered
variance is O(W)=o(L). Chebyshev shows that a 1-o(1) fraction remains
above rank ceil(pj+2D sqrt L+2).

Previous band selections remove at most the entire band mass, by
conservation of descendant mass. Equation (20) is therefore small
enough that at every band depth a fixed fraction of c_D delta_H
remains above that threshold, even after excluding the skeleton.
Every current ordinary source rank is at most

    pj+D j/sqrt L<=pj+2D sqrt L

for large L, by (1). Apply the trim extraction at the displayed
threshold. It is feasible and (16) gives no cardinality inflation:
each band source term costs at most one leaf. This is the central
count-scale step; it needs the relative estimate (20), not only the
scalar deficit (14).

If the pure-b depth lies in the band, its source term was included in
the pressure estimate (20), because it is also a root loop. Its one
literal rank-zero leaf is handled separately, as specified above.

## 8. Long words, a joint marker, and bounded source sizes

For every remaining source word of depth j>=ell and slope
theta=A/j in [1/3,min(5/6,p+D/sqrt L)], choose a distinct header of
length ell, rank floor(theta ell), and prefix zbb. Uniform Stirling
bounds give at least

    c exp(-O(h0)) 2^(H_2(theta)ell)/sqrt(ell)

such headers in each needed rank class. The interval of theta is
compact, and H_2(theta)>=H_p-O_D(1/sqrt L). With the chosen W there
are at least n headers in each rank class for all sufficiently large
L. Different classes are disjoint, and each needs at most n headers,
so all source terms can receive distinct headers.

Append a suffix with exactly A-floor(theta ell) a's and the required
b's. Both suffix counts are nonnegative: the first is
ceil(theta(j-ell)), at most j-ell. Each resulting output word has
exactly the original length and a-count. Distinct same-length headers
make outputs incomparable at every later length. They lie inside zbb
and are disjoint from all outside outputs. They cost one leaf per
source word.

For long ordinary words with slope <1/3, remain outside z and apply the mixed-
rank extraction with threshold ceil(j/3). Its excluded lower tail is
exp(-c j), plus O(p^j) for the skeleton, negligible against (14) for
j>=ell. Each source rank is below the threshold, so these words also
cost at most one leaf each.

The unused continuations of z having no additional b, or exactly one
additional b, avoid the zbb header lane. If d is the b-count of z,
one all-a continuation at depth N together with 2^(d+1)-2 one-b
continuations has total integer weight

    2^(N-d)+(2^(d+1)-2)2^(N-d-1)=2^N.

Its leaf count is 2^(d+1)-1<=2^(h0+1)<=4L^7=o(n). There are enough
one-b positions when N-h0>=2^(d+1)-2. Since h0<=max|w| for all
sufficiently large n, a gap at least 4L^7 suffices. This proves the
claimed large-n joint marker bound.

For bounded n, (14) supplies a positive uniform deficit. Use a fixed
greedy head and a fixed reserve depth so the reserved mass is a small
fraction of that deficit. Choose a larger fixed header depth J with
at least the bounded number of headers in every compact slope class
[1/3,5/6], under the reserved zbb prefix. Process all demands through
J by outside even greedy; this costs at most 2^(J+1), a constant
depending only on the chosen bound for n and D. All compact-slope
long words then cost one header each. For slopes <1/3, choose J large
enough that the surviving greedy quantile exceeds j/3+log_2 n at
every j>=J; their outside greedy payment is just the binary digit
count, at most their source count. The reserve supplies a constant-
cost sufficiently long marker. The exact low-stock invariant handles
any later pure-b leaf in the same way, at one leaf of additional cost.
This covers the remaining finite
range of n after increasing M_D and C_D.

All output steps use actual distinct free nodes, so their integer
rank counts represent a literal prefix code. The exact lengthwise
equalities are preserved at every extraction and header assignment.
Combining the early, band, and long counts proves (2).

## 9. Scope and what remains

The new source-specific input is a relative adjacent-band pressure
theorem for the alternating-position return constraint. Its proof
includes the required lazy-walk atom, survival, dilation, two-walk
range, and greedy-endpoint estimates. The new reserve bootstrap
permits the count-scale construction to use a logarithmic-depth
arbitrary free cylinder. The imported A33 trim inequalities and
count-scale assembly are identified at their inspected blob.

This establishes an O_D(n) class of actual UD sources, not merely a
scalar profile family. It does not assert a theorem for unrestricted
variable high slopes or for arbitrary permutation actions. It does
include the forced odd layer of an arbitrary even pure-b exponent
within the stated positional-balance class. The no-inflation central-band step is
why the present result goes beyond a scalar-slack corollary. No
complete-original solution count is changed.
