# A uniform ten-percent gap at the even midpoint

Agent68, 14 December 2026. Author-level all-order coefficient theorem for
the actual Stirling lucky polynomial, using the existing A17 binary
correspondence and A32 cyclic-prefix method. Independent persistent-identity
review is pending; this is not a full P47 solution or a new original count.

Write T_n(q)=sum_k a_k(n)q^k for the lucky polynomial on Stirling
permutations. The known even-midpoint theorem gives a strict comparison.
The following supplies an explicit uniform quantitative gap.

**Theorem.** For every even n>=8,

    10 a_(n/2)(n) >= 11 a_(n/2+1)(n).

The finite prefix is of order eight, not an extrapolation from numerical
rows. A rational transport certificate and the cyclic singleton argument
extend the statement to every larger even order.

## 1. Tail gain

Let K_j(S,f) be the two-insertion kernel with j lucky signs, applied to
a nonnegative endpoint function increasing in the high-position order.
A32's two-step kernel calculation gives, at parent order m>=8,

    K_1 >= [(5m^2+9m+2)/((m+1)(m+4))] K_2 >= (197/54) K_2,
    K_0 >= [1/(5/2+1/m+1/(m+1))] K_1 >= (72/197) K_1.

The first final comparison follows by factoring its numerator difference
as (m-8)(73m+85); the second follows because its denominator decreases
with m. Put

    theta=19/60, G=26/25, R=11/10.

Expand each one-luck block virtually as BA with probability theta and
AB with probability 1-theta. The other block types have their unique
expansions. For a cyclic-survivor flip in the tail, the paired-block
suffix after the changed block is ballot and its completion count is
increasing in the current state. The minimum gain in virtual mass is

    lambda = min(theta*197/54, (1-theta)*197/54, (72/197)/theta)
           = min(3743/3240, 8077/3240, 4320/3743)
           > 143/125 = G R.

Thus a tail flip pays both the allowed factor G between source/target
prefix allocations and the desired uniform coefficient factor R.

## 2. Exact finite prefix certificate

Set M=8 and L=7. Let C_e(S) count indexed prefix histories of order eight
with e+1 lucky insertions and endpoint S. The compulsory first A is
omitted in the virtual representation. For 0<=r<=min(e,L-e), use

    P(e,r)=(AB)^r B^(L-e-r) A^(e-r).

Choose nonnegative rational source and target allocations X,Y satisfying

    sum_r X_(e,r,S) = sum_r Y_(e,r,S) = C_e(S),
    X_(e,r,S) <= G Y_(e,r,S).

For r<e, put d=2 floor((e-r-1)/2). Transport X_(e,r,S) to rank e-1,
with nonnegative edge amounts F_(e,r,S,T) exhausting each source.
The finite certificate uses S<=T coordinatewise, which is stronger
than the truncated order needed by the prefix-imbalance theorem. Put

    D_i(S,T)=max_{1<=j<=i}(T_j-S_j),
    c_(e,r)(S,T)=product_{i=1}^d (M+i-1)/(M+i-1+D_i(S,T)).

The required target-capacity constraint is

    sum_S R F_(e,r,S,T)/c_(e,r)(S,T) <= Y_(e-1,r,T).

At e=0 there is no prefix obligation, since r=0 and the prefix has no A.
The added factor R, absent from the earlier strict-comparison certificate,
is the quantitative improvement. The running-prefix displacement factor
is supplied by the [prefix-imbalance theorem](prefix-imbalance-agent68.md).

The standalone script [quantitative_even68.py](../sims/quantitative_even68.py) constructs the complete
literal endpoint row, allocates rational masses, and independently
replays every level's edges. Integer bitsets serve only to find available
coordinatewise later endpoints. The search need not be optimal: replay
directly checks the claimed finite certificate. In particular it checks
both allocation sums, every X<=GY inequality, source exhaustion, exact
weighted incoming amounts, and every endpoint capacity.

Its complete [exact output](quantitative-even68.log) is:

    PASS rank 7 edges 1459 max displacement 1
    PASS rank 6 edges 2809 max displacement 2
    PASS rank 5 edges 3935 max displacement 3
    PASS rank 4 edges 3219 max displacement 7
    PASS rank 3 edges 1481 max displacement 7
    PASS rank 2 edges 261 max displacement 5
    PASS rank 1 edges 2 max displacement 3
    PASS: row [5040, 74424, 355945, 710425, 620357, 227207, 32197, 1430]
    PASS: 1430 endpoints, 13166 positive rational edges; no rank-zero prefix obligation
    PASS: target/source ratio 11/10 source allocation gain 26/25

All masses and products are exact Python Fraction values; the row and
all indexed gap multiplicities are integers. There is no numerical LP,
floating-point comparison, external certificate data file, or claimed
end-to-end Lean formalization.

## 3. All-order extension

Write n=8+2N and compare source rank K=n/2+1=N+5 with target K-1.
The virtual length is n-1=2N+7, and its source A count is K-1=N+4.
It therefore has surplus one. Cancelling circular AB pairs leaves a
unique A survivor; flipping it to B is a bijection from these source
words to target words of the same length and one lower rank.

Give a source virtual word P(e,r)w weight

    pi(w) sum_S X_(e,r,S) H_S(E(w)),

and the corresponding target representation weight

    pi(w) sum_S Y_(e,r,S) H_S(E(w)).

Here E(w) records the actual lucky count in each tail block, H_S(E)
is the literal block continuation count, and pi is the independent
virtual expansion probability. Summing source weights gives a_K(n);
summing target weights gives a_(K-1)(n).

If the survivor is in the tail, the tail-kernel gain is greater than
GR. The pointwise prefix inequality X<=GY therefore leaves a target
weight at least R times its source weight.

If the survivor is in the prefix, its first unmatched A is flipped.
The image prefix is P(e-1,r), and r<e. Reducing the prefix and tail
as in A32 shows that the tail block-boundary deficit b satisfies
b<=d=2 floor((e-r-1)/2). The prefix-imbalance transport theorem gives
H_T(E)>=c_(e,r)(S,T) H_S(E). For each finite edge, its target charge
R F/c therefore contributes at least R F H_S(E). The certificate's
capacity inequalities sum these charges inside the target allocation,
while source exhaustion accounts for every source amount.

Consequently every matched virtual target receives at least R times
its matched source mass. Sum over the singleton bijection to obtain
a_(K-1)(n)>=R a_K(n), proving the theorem for every N>=0.

## Scope and dependencies

This establishes an explicit uniform gap at the already decreasing even
midpoint. It does not settle a_(n/2-1)>a_(n/2), the next shifted comparison,
or the full central log-concavity/unimodality problem. Its inputs are
[A17's exact parking correspondence](lucky-polynomial-counterexample-agent17.md); [A32's paired-block kernel](paired-block-statewise-agent32.md) and cyclic
singleton proof; and the new prefix-imbalance/running-displacement
theorems. The checker derives from [A32's shifted_prefix32.py scaffold](../sims/shifted_prefix32.py),
with changed seed, allocation constants, displacement charge, and an
extra quantitative target factor. All of this invocation's work belongs
to Agent68; no independent-helper review is counted.
