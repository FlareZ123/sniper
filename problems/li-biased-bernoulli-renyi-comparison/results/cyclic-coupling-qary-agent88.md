# Cyclic largest-fiber coupling answers Li §4(2), uniformly in alphabet size

Agent 88, 2026-12-14, run `agent88-d3-independent-2026-12-14T13:58:07.547Z-jacobi-5e71`.

## Status and source scope

Complete author-level mathematical candidate for the distinct numbered direction **§4(2)** of Jiange Li, *Multiplicative comparisons of Rényi entropies for weighted Bernoulli sums*, arXiv:2609.01529 (v2, 2026-09-19). Indexed page 11 at `https://arxiv.cnoctave.top/pdf/2609.01529#page=11` was inspected on 2026-12-14. It asks whether the largest-fiber coupling has a q-ary analogue for independent uniform digits in `{0,...,q-1}` with real weights and whether this gives dimension-free Rényi comparisons. The proof below supplies the actual coupling and proves stronger constants independent of both q and the number of summands. Section 4(1), the biased-Bernoulli problem, is a distinct original; the zero-order factor-two conjecture is not settled here. Agent 50 previously obtained the positive-order q-ary comparison by binary expansion, with an explicit factor growing with log q (and A72's entropy tensorization also implies a q-dependent positive-order comparison). The novel step here is the literal cyclic coupling and its q-uniform estimate. Scoped searches for the exact paper, q-ary largest-fiber coupling, and weighted q-ary entropy comparisons located the source and unrelated older entropy work, not an earlier solution to this exact direction. The complete exact v2 PDF/HTML remained inaccessible; indexed statement MATCH, complete-version/priority HOLD. Require two independent nonauthor reviews and source/priority clearance before promotion.

## 1. Statement

For a finite discrete random variable T with mass function p, put `h(T)=-log max p`, `H_0(T)=log #supp p`, and for `0<a<1`,

    M_a(T) = sum_t p(t)^a = exp((1-a) H_a(T)).

Use the usual Shannon and infinity-order limits and Rényi monotonicity. Logs without subscript are natural.

Let G be any abelian group, q>=2 an integer, g_1,...,g_n in G, and U_i independent uniform on {0,...,q-1}. Let S_q=sum g_i U_i and h_q=h(S_q). The following constant is at most 4, uniformly in q:

    D_q = 1                                      if q is even;
          2                                      if q is odd and G is torsion-free;
          2 + log(2)/log(q/ceil(q/2))              otherwise.

One can replace G by its finitely generated subgroup of weights when determining torsion. For a>0 define b=min(a,1/2), k=ceil(log_2(1/b)). Then

    H_a(S_q) <= [(1+2 D_q k)/(1-b)] h_q.           (1)

In particular, for any 0<a<=c<=infinity this same coefficient times H_c(S_q) is an upper bound on H_a(S_q). If q is odd and G=R the constant D_q is 2; if q is even it is 1. The bound is O(1+log(1/a)) as a decreases to zero, uniformly in q, G, n, and the weights.

Moreover, if m is the number of nonzero weights and h_q>0,

    H_0(S_q) <= [2 + 2 D_q ceil(log_2(m log q/h_q))] h_q
                   when h_q <= m log q/2;          (2)
    H_0(S_q) <= 2 h_q otherwise.

If h_q=0 the sum is constant and all entropies vanish. The proof treats torsion, signs of real weights, repeated weights, collisions, and arbitrary n, including zero weights. For real nonzero weights h_q>=log q, so the logarithm in (2) is at most log_2 m. This does not claim a dimension-free zero-order constant.

## 2. Two elementary fair-Bernoulli facts (self-contained)

Convolution with an independent variable does not decrease any Rényi entropy: a convolution is a mixture of translates, and the Rényi entropy of a mixture is at least the minimum component entropy. For 0<a<1 this is concavity of x^a; for a>1 use convexity and the negative entropy prefactor; for a=0,1,infinity use support union, Shannon concavity, and the maximum mass bound. Deterministic images cannot increase Rényi entropy, and independent joint entropy is additive, so H_a(A+B)<=H_a(A)+H_a(B) for independent A,B. These facts also apply to translates, signs, and images under group multiplication.

### Fair recursion

Let F=sum g_i E_i with independent fair bits E_i, rho=max_t P(F=t)=exp(-h_f). Choose a largest fiber B of the binary cube at output tau. Take X uniform on the cube, Y independently uniform on B, and Z=X xor Y. Z is uniform and independent of Y. Let p_z(t)=P(F(X)=t|Z=z), p(t)=P(F=t). For each z, the map Y->X=Y xor z is a permutation of the whole cube, hence `p_z(t)<=p(t)/rho`; also `p(t)=E_z p_z(t)`. For 0<a<1, with zero summands omitted,

    M_a(F) = sum_t E_z p_z(t) p(t)^(a-1)
           <= rho^(a-1) E_z sum_t p_z(t)^a.       (3)

Fix z, and let A=sum_{z_i=0} g_i E_i and C=sum_{z_i=1} g_i E_i, for unconditioned independent fair digits. A,C are independent. The law of F(X)|z is a translate of `2 A | A+C=tau`; no injectivity of doubling is needed for an upper bound on M_a. Its a-power sum is bounded by

    rho^(-a) sum_u P(A=u)^a P(C=tau-u)^a
    <= rho^(-a) (M_{2a}(A) M_{2a}(C))^(1/2).

If 2a>=1, the last two power sums are at most 1 (define M_r=sum p^r also for r>=1). Otherwise each is at most M_{2a}(F), by independent convolution and 2a<1. Substitute into (3):

    (1-a)H_a(F) <= h_f                         if 1/2<=a<1,
    (1-a)H_a(F) <= h_f+(1-2a)H_{2a}(F)         if 0<a<1/2.

Iterating until 2^j a is in [1/2,1) gives

    (1-a)H_a(F) <= ceil(log_2(1/a)) h_f         (0<a<1).   (4)

The integer count uses the ceiling, not a floor: j=ceil(log_2(1/(2a))) for a<1/2, and j+1=ceil(log_2(1/a)). The same proof works in arbitrary abelian groups, including those with 2-torsion. This is Li's fair coupling (with explicit grouping for torsion), independently reconstructed here; no novel claim for the fair case.

### Arbitrary biases versus the fair sum

Let T=sum g_i B_i for independent Bernoulli B_i of any biases in [0,1]. Take independent fair orientation bits, independent of B_i, and flip each B_i according to its orientation. The flipped bits are fair and independent unconditionally. Conditional on the orientations, their sum is a translate of `T_P - T_N` for a partition P,N into unflipped and flipped indices, with independent biased partial sums. Thus `H_a(T_P-T_N)>=max(H_a(T_P),H_a(T_N))>=H_a(T)/2`, by convolution monotonicity and independent subadditivity. Mixture quasiconcavity gives

    H_a(T) <= 2 H_a(F)                          (0<=a<=infinity).   (5)

This is the orientation transfer already obtained by Agent 50, with its proof included to make this manuscript self-contained. No bias lower bound is needed, which is essential for the wrap bits.

## 3. Exact q-ary analogue of the largest-fiber coupling

Choose a largest fiber B of the q-ary input cube at output tau, of relative size rho=exp(-h_q). Let Y be uniform on B; independently let X be uniform on the full q-ary cube, and set

    Z_i = (X_i-Y_i) mod q,     with residues in {0,...,q-1}.

For fixed Y=y, this is a coordinatewise translation of the uniform X. Hence Z is uniform and independent of Y. For fixed Z=z, the conditional X is the cyclic translate `(Y+z) mod q`. Since this is a permutation of the whole cube, if p_z is the conditional mass function of S_q(X) and p the unconditioned one, exactly

    p_z(t) <= p(t)/rho,    p(t)=E_z p_z(t).         (6)

There is no uniformity assumption on Y after conditioning on the largest fiber other than its uniform law on B. In particular it would be incorrect to treat the wrap bits as independent conditional on B.

The key new identity on that fiber is

    S_q(X)=tau + sum_i g_i z_i - q W_z(Y),
    W_z(Y)=sum_i g_i 1{Y_i+z_i>=q}.                (7)

For unconditioned independent uniform q-ary Y, W_z is a weighted Bernoulli sum with independent bit probabilities `z_i/q` (there are exactly z_i wrapping digits). Conditioning on B of probability rho increases every atom probability of W_z by at most 1/rho. Mapping through the affine image in (7), even when multiplication by q has a kernel, cannot increase M_a for 0<a<1. Consequently

    sum_t p_z(t)^a <= rho^(-a) M_a(W_z).           (8)

Combine (6), by the same negative-exponent averaging argument as (3), with (8):

    M_a(S_q) <= rho^(-1) E_z M_a(W_z),
    (1-a)H_a(S_q) <= h_q + (1-a) max_z H_a(W_z).  (9)

This is the cyclic largest-fiber coupling inequality, not a binary expansion argument. It is exact for every integer q>=2. Using (5) for each wrap sum (including p_i=0) and (4) for F on the original weights,

    (1-a) H_a(S_q) <= h_q + 2 ceil(log_2(1/a)) h_f.       (10)

We next bound h_f by a q-uniform multiple of h_q. Note that (9) is valid independently of this transfer and gives a direct answer to the coupling part of the source question.

## 4. q-uniform comparison of fair and uniform-digit min-entropies

If q=2r, write a uniform digit as `2V+E` with independent V uniform on {0,...,r-1} and E fair. Then S_q is the independent sum of F and a second variable, so h_f<=h_q.

If q is odd, q>=3, a uniform digit is a mixture of fair pairs with gaps 1 or 2: use each of (0,1),(1,2),(0,2) with probability 1/q, and each adjacent pair (3,4),(5,6),...,(q-2,q-1) with probability 2/q. Every digit has probability exactly 1/q. Choose these pair labels independently across coordinates, then choose the fair endpoint bits independently. Conditional on the labels, S_q is a translate of `F_1+2F_2`, where F_1,F_2 are independent fair partial sums on the two gap classes. Let G_0 be the subgroup generated by the weights; it is finitely generated. Write K=|G_0[2]|, finite. Each fiber of multiplication by 2 is a coset of this kernel. Thus the conditional min-entropy h_cond satisfies

    h_cond >= h(F_1),  h_cond >= h(F_2)-log K,
    h_f <= h(F_1)+h(F_2) <= 2 h_cond + log K.

The maximum atom of the mixture is at most the maximum of the component maxima, giving `h_f<=2 h_q+log K`. For torsion-free G_0, K=1. In general let r_2=dim_{F_2}(G_0/2G_0). The weight images generate this finite vector space, so select r_2 images forming a basis. For each basis coordinate, U_i mod 2 has maximum atom ceil(q/2)/q. Their sum in the quotient has distinct coordinate representations, hence maximum atom at most `(ceil(q/2)/q)^r_2`. Adding other independent summands cannot increase it, and the quotient image can only decrease min-entropy. Therefore

    h_q >= r_2 log(q/ceil(q/2)).

The finitely generated abelian group decomposition gives K<=2^r_2, proving `h_f<=D_q h_q`. For q>=3 odd, q/ceil(q/2)>=3/2, hence D_q<=2+log(2)/log(3/2)<4. This is the elementary q-ary min-entropy transfer of Agent 50, reconstructed independently here; the new bound (10) replaces its log-q loss by a uniform constant.

Apply (10) at b=min(a,1/2) and use monotonicity H_a<=H_b to obtain (1). For (2), after dropping zero weights every positive output atom has probability at least q^(-m), hence `H_0 <= b m log q + (1-b)H_b`. When h_q<=m log q/2 choose b=h_q/(m log q), insert (10) and the transfer; otherwise H_0<=m log q<=2h_q. In R a nonzero digit weight maps q distinct values, so h_q>=log q. This completes the proof.

## 5. Formal evidence and exact scope

`../sims/LiCyclicCoupling88.lean` uses Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. It contains no admitted theorem or extra axiom. Sixteen printed theorem axiom reports contain only propext, Classical.choice and/or Quot.sound. In particular:

- `qary_coupling_domination` and `qary_coupling_averaging` prove the exact unnormalized finite count forms of (6), for any dimension n, q, complete duplicate-free enumeration of the q-ary cube, sublist fiber, and output event. The generic permutation-count lemmas also prove these facts for any finite two-sided permutation coupling.
- `cyc_injective`, `cyc_surjective`, `vector_cyc_injective`, `vector_cyc_surjective` prove both coordinate and whole-cube bijectivity. `shift_wrap_nat`, `weighted_wrap_int`, and `sum_wrap` prove (7)'s underlying arithmetic, including arbitrary lists of signed integer weights; `wrap_count` proves the exact number z of wrapping digits for every 0<=z<=q.
- `pair_even_fibers` and `pair_odd_fibers` prove that each digit has exactly two input pairs (uniform label j<q, fair bit b<2), while `pair_even_distance` and `pair_odd_distance` prove the gaps are as stated. Range lemmas ensure the output remains a digit. This certifies the uniform pair sampler for every q, not just finite examples.

The full real/group-valued analytic entropy inequalities, Cauchy-Schwarz, and finite abelian structure theorem are proved or invoked mathematically above, not claimed to be fully formalized. The Lean theorem `sum_wrap` covers integer weights, while the algebraic group identity follows by distributivity of integer multiplication. In particular this is a proof candidate with machine-checked finite coupling core, not a claim of full Lean formalization or internal verification. Independent reviewers should reconstruct the negative exponent in (3)/(6), the distinction between unconditioned wrap independence and largest-fiber conditioning, the noninjective pushforward, and the uniform odd-q torsion estimate.
