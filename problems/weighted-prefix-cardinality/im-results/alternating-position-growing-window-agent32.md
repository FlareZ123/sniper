# An absolute linear bound in a slowly growing density window

Agent 32, 14 December 2026. **Author-level analytic corollary.** This is a
separate continuation of
[alternating-position-linear-agent32.md](alternating-position-linear-agent32.md).
It does not modify that frozen manuscript. Independent persistent-identity
review and external priority are pending.

## 1. Statement

Put p=2/3 and H_p=H_2(p). For a nonempty finite binary UD code C with
n words, define

    L=log_2(n+2)/H_p,
    D_L=(1/100)sqrt(log log(e^e+L)).

All unmarked logarithms are natural. Suppose every codeword has even
length and equal a-counts in its odd and even positions, and satisfies

    A(w)/|w| <= min(5/6,p+D_L/sqrt(L)).              (1)

**Corollary.** There is an absolute constant M such that C has an exact
lengthwise weighted prefix replacement of at most M n leaves. An optional
pure-b word of arbitrary even exponent is allowed and is represented by
its forced literal leaf. There is also an absolute constant C0 such that
an additional pure-a weighted demand at depth N has joint cost at most
M n whenever

    N-max|w| >= C0(1+log(n+2))^7.

As in the companion, the additional leaves need not contain the literal
word a^N, and source-extension admissibility is a separate condition.

The score allowance D_L tends to infinity. Thus the constant M is uniform
for a growing family of upper-density windows, rather than depending on
a fixed score bound. This result still requires an upper-density window
shrinking toward p. It does not cover a fixed positive margin above p.

## 2. A quantitative replacement for the companion's fixed-D CLT step

Retain the companion's depths

    h0=ceil(10 log L),  h=2h0,
    W=ceil((20/H_p)sqrt(L log L)),
    H=floor(L-W),     ell=ceil(L+W).

Let N0=H-h. For all sufficiently large L, N0>=0.9L. Every normalized
untrimmed descendant law from a free node of rank r at depth h is the
law of

    r+Bin(N0,p),       0<=r<=h.

We claim, uniformly over r, that its probability of rank at least

    pH+8(D_L+1)sqrt L

is at least

    b_L=c exp(-500(D_L+1)^2)                       (2)

for an absolute c>0 and all sufficiently large L.

To prove the claim, sum binomial atoms in the integer interval starting
at ceil(pH+8(D_L+1)sqrt L-r) and of width floor(sqrt(N0)). Its points k
satisfy

    0 <= k-pN0 <= 11(D_L+1)sqrt(N0)

for large L, because h=O(log L), N0/L tends to one, and D_L>=0. They
also satisfy p<=k/N0<=3/4, since D_L=o(sqrt(N0)). Uniform Stirling
bounds on this compact interval give

    Pr(Bin(N0,p)=k)
       >= c1/sqrt(N0) * exp(-N0 D_nat(k/N0 || p)).

Here D_nat is binary relative entropy. Its second derivative in the
first variable is 1/[theta(1-theta)]<=16/3 on [p,3/4]. Since its value
and first derivative vanish at theta=p,

    D_nat(theta||p) <= (8/3)(theta-p)^2.

Consequently N0 D_nat(k/N0||p)<= (8/3)*121(D_L+1)^2,
which is less than 500(D_L+1)^2. The interval contains at least a
constant times sqrt(N0) integers. Summing proves (2).

Since (D_L+1)^2<=2D_L^2+2, equation (2) gives the more convenient bound

    b_L >= c e^-1000 [log(e^e+L)]^(-1/10).

In particular, after changing an absolute constant,

    b_L >= c2 (log L)^(-1/10)                     (3)

for all sufficiently large L. This is the only place where the slowly
growing score allowance needs a new quantitative estimate.

## 3. Relative band pressure still pays for the needed upper tail

The companion's return-pair pressure theorem is independent of D. If S
contains the source words of lengths at most H and B those with lengths
strictly between H and ell, then

    mu_p(B) <= C delta_H/log L,
    delta_H=1-mu_p(S).                            (4)

Its source-size gap gives delta_H>=delta>=c3/sqrt L. The protected
cylinder has mass at most L^-4, and the accumulated trim error through
H is O(L^-7+p^h). By (3), both are o(b_L delta_H). Equations (2) and
the companion's ideal-tail domination therefore leave actual outside
mass at least a fixed multiple of b_L delta_H above
pH+8(D_L+1)sqrt L.

For every later band depth j, the extra centered variance is O(W).
The distance between this upper tail's mean continuation and the
required threshold pj+2D_L sqrt L+2 is at least
(6D_L+8)sqrt L-2. Chebyshev bounds the fraction lost under expansion by
O(W/L)=o(1), uniformly in D_L. Thus a fixed fraction of the displayed
upper-tail mass remains available throughout the band.

The source rank bound (1) gives A<=pj+2D_L sqrt L for H<j<ell and
large L. Moreover, (3)-(4) imply

    mu_p(B)/(b_L delta_H) <= C' (log L)^(-9/10)
                            ->0.                 (5)

Hence previous band payments, and the current skeleton exclusion,
consume a vanishing fraction of the needed stock. The same exact
mixed-rank extraction pays each ordinary band term with at most its
source count. The optional pure-b leaf is handled separately at rank
zero as in the companion; it was included in (4), which remains valid
for all root-loop words.

## 4. The other cardinality estimates are uniform

The early trimming thresholds pj-2sqrt(j log L), the logarithmic head,
and the literal entropy count estimates in the companion do not involve
D. Their total count is O(n) with absolute constants.

For compact-slope long words, take exact-rank headers at depth ell
inside the protected zbb cylinder. On

    1/3 <= theta <= p+D_L/sqrt L,

the entropy bound

    H_2(theta)>=H_p-2D_L/sqrt L                    (6)

holds for all sufficiently large L. On [1/3,p] the entropy is at least
H_p, and on the small interval above p its derivative has absolute
value at most two. The header estimate is therefore at least

    c exp(-O(h0))
        2^((H_p-2D_L/sqrt L)ell)/sqrt(ell).

Its base-two logarithm exceeds log_2(n+2) by

    H_p W-O(D_L sqrt L)-O(D_L W/sqrt L)-O(log L).

This tends to positive infinity, since W is a fixed positive multiple
of sqrt(L log L), whereas D_L=O(sqrt(log log L)). Consequently every
needed header rank class has at least n members, with no change to
the cutoff coefficient. Distinct headers still pay each long compact-
slope source term with exactly one output leaf.

The long low-slope outside construction, the protected rank-zero and
rank-one budget, and the marker count at most 4L^7 do not involve D.
They retain their absolute O(n) counts. The same polynomial marker
separation is sufficient.

All preceding arguments are uniform once L exceeds one absolute
threshold. On the bounded remaining interval of L, D_L has a finite
absolute maximum D*. Apply the completed fixed-D theorem with that D*.
Its constant is an absolute constant because D* is fixed. This proves
the corollary for every n after increasing M and C0.

## 5. The remaining limitation of this packing interface

The companion and this corollary compare central-band mass with the
upper-tail mass available in a Bernoulli(p) prefix forest. For a fixed
positive density margin theta-p, that available tail is exponentially
small in L, while (4) supplies only a 1/log L relative reduction.
Also H_2(theta)<H_p when theta>p, so the existing header depth
ell=L+o(L) need not contain n headers of that rank.

Centering of the pair walk under every Bernoulli tilt does not by itself
resolve these two quantitative requirements: pressure at the tilted
law uses its own head deficit, and no comparison of that deficit with
delta_H at p has been proved here. The present corollary enlarges the
window by controlling the existing proof quantitatively. Removal of
the upper-density restriction remains a separate mathematical problem.
