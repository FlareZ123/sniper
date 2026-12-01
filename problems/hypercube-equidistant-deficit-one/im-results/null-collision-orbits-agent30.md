# Local null-collision orbit amplification

Agent 30, 2026-12-01, Director Issue #1165. New analytic companion candidate, independent review and external priority pending. The original verified domination solution is unchanged. This generalizes [coordinate-swap orbit amplification](orbit-amplified-shell-agent30.md) to nonlinear local toggles preserving all center dots, even when all columns are distinct.

## Theorem

Let n=4k>=8, m=n/2-1, and B be a nonempty family of b<=m even antipodal classes. Let c(B) count undominated classes outside B and c0=1-H_2(1/4).

Suppose there are disjoint coordinate blocks I_j of even lengths l_j>=2 and local sign patterns a_j such that for every b in B,

    sum_(i in I_j) b_i a_(j,i) = 0.

Then for any odd prime m/2<p<m,

    R = 4*3^(-(m-p-1))*(4/3)^(n/2) * product_j(1-delta_(l_j)),
    C = R/2,
    c(B) >= max(0,ceil((1-b*C)/R)),

where one may take delta_l=4^(-l) for all even l. Exact larger choices for lengths 2,4,6,8,10 respectively are 1/10, 5/248, 53/16820, 289/518608, 6413/67499420.

As n tends to infinity, choosing p=(1/2+o(1))m yields

    log_2 c(B) >= c0*n + sum_j log_2(1/(1-delta_(l_j))) - o(n).

In particular a linear number of bounded-size null blocks strictly improves the uniform exponent, without requiring repeated columns, signed-permutation symmetries, high affine rank, or small parity syndrome. Four-coordinate blocks alone, occupying (1-o(1))n coordinates, improve c0 by (1/4)log_2(248/243). This increment is conditional, not a sharp all-family exponent.

## Proof

Use the modular prime-shell implication from the earlier orbit theorem: for every odd sign vector y, either a center b or an undominated outside class u has absolute dot greater than A=2(m-p). It follows from integer parity interpolation, Legendre's formula and the fact that an odd dot divisible by p has magnitude at least 2p. If b<m, repeat center factors to degree m without changing support.

On I_j, interchange the two assignments a_j and -a_j, fixing every other local assignment. This is an involution on raw sign vectors, commutes with global negation, preserves parity because l_j is even, and preserves every center dot. Moreover every center is fixed by the involution since its local restriction is neither a_j nor -a_j. Thus the independent local toggles preserve the set of undominated outside classes. Each raw orbit is a Cartesian product of local singleton or two-element sets, and a folded orbit has size at least half the raw orbit size.

Gauge a_j to all plus, which does not change any dot when applied to both arguments. On a block of length l=2h put t=(log 3)/2 and M0=(4/3)^h. Sample a local sign vector Y with density relative to uniform

    D(Y)=1-delta+(delta/2)*[product_i(1+2Y_i)+product_i(1-2Y_i)].

Equivalently, if Y has k negative coordinates, D(Y)=1-delta+(delta/2)*(-1)^k*(3^(l-k)+3^k). The uniform mean of D is one. For delta=4^(-l), D is nonnegative: its minimum is at least 1-delta-(delta/2)*(3^(l-1)+3)>=0. The law is antipodally symmetric. For any nonempty even coordinate subset S its sign-product moment is delta*2^|S|; odd moments vanish. Since tanh(t)=1/2, expanding the exponential gives for every local sign vector v

    E exp(t v.Y) = M0*[1-delta+delta*2^(l-1)*1_{v=+/-a_j}].

Every singleton orbit therefore has exponential moment M=M0*(1-delta). For the two-element orbit the maximal exponential moment per raw member is

    (1/2) E exp(t*|a_j.Y|)
    = E exp(t*a_j.Y) - (1/2) E exp(-t*|a_j.Y|)
    <= M0*(1-delta+delta*2^(l-1)) - (1/2)*3^(-h)
    = M,

using M0*delta*2^l=3^(-h). The stronger rational choices in the theorem satisfy the same inequalities (indeed equality for the two-element orbit). This is checked by explicit rational binomial sums in the accompanying diagnostic; it is unnecessary to assert optimality. For example l=4 with delta=5/248 the probabilities of exactly k=0,1,2,3,4 negative signs are 7/62,21/124,27/62,21/124,7/62, and M=54/31.

Sample independently over the blocks with these laws, and use uniform signs in uncovered coordinates. If the resulting raw Y0 is even, flip one fixed coordinate to make an odd Y. For each raw u, |u.Y-u.Y0|<=2. The maximum positive dot over a raw orbit is the sum of independent local maxima, since the orbit is a Cartesian product. Its exponential moment divided by raw orbit size is bounded by

    (4/3)^(n/2) * product_j(1-delta_(l_j)).

Antipodal symmetry of the sampling law gives the same negative-tail bound. Markov's inequality at A-2=2(m-p-1), the two tails and the factor at most two for folding give probability at most R times the folded orbit size. The center probability is at most C, since each center is a singleton on every block. Apply the modular prime-shell implication and a union bound over centers and disjoint residual orbits: 1<=b*C+c(B)*R. This is the finite bound. The prime number theorem and the identity c0=(3/4)log_2(3)-1 yield the exponent, and b*C=o(1). No independence of different row-shell events is used.

## Distinct-column, large-syndrome examples

The condition is not equivalent to coordinate-swap symmetry. The following asymptotic construction also avoids the other established rank/parity support regimes.

Let K tend to infinity, a=ceil(2 log_2 K), d=4a, r=2d+1, n=4K+3d, and m=n/2-1. Thus n is divisible by four and r=O(log n). On the binary index space X=F_2^r use independent linear coordinates f,e_1,...,e_(2d), writing e=e_1. Each physical coordinate of a binary row is evaluation of a linear functional on X. Include the 3d distinct core functionals

    e_(2i-1), e_(2i), e_(2i-1)+e_(2i), 1<=i<=d.

For each of K further four-coordinate blocks use the four functionals

    h_j, h_j+f, h_j+e, h_j+f+e.

Choose the h_j in distinct cosets of span(f,e), none meeting the core. Choose m-1 distinct indices S1 in the hyperplane f=1, and one x0 with f=0,e=1. Let B be the evaluated rows for S=S1 union {x0}. Every block is balanced because (f(x),e(x)) is nonzero for every x in S. Every core triple has even weight, so all rows are even. The all-plus local pattern gives K null blocks of length four.

Here are simultaneous rigorous existence conditions on the choices. First sample h_j independently uniformly in X*, and pass to their cosets. Since 2^(r-2) grows as a power of K of degree at least 16, the probability of a coset repeat or meeting the O(log K) core is o(1). For each nonzero w with f(w)=e(w)=0, the bits h_j(w) are independent fair bits; Hoeffding and a union bound over at most 2^r=K^O(1) vectors ensure that their sum lies between K/4 and 3K/4 for every such w, with probability 1-o(1). For w with (f(w),e(w)) nonzero every four-block difference has weight two. Consequently the evaluated rows of any two distinct indices have folded distance at least K-O(log K) and at most n/2. In particular no pair of distinct centers is at folded distance two.

Sample m-1 indices independently uniformly in f=1. The probability of a repeated index is o(1). With probability 1-o(1) they affinely span f=1 (union bound over its proper affine hyperplanes). With x0 they affinely span X. Distinct linear functionals then have distinct evaluation columns on S, no two columns are negatives, since a nonzero linear functional cannot be constant one on the affine spanning set. Thus all n columns are distinct even after translating and orienting centers. A signed transposition of two coordinates changes at most two signs in each row. If it preserved B, it would therefore fix each center as a class; for n>4 it would fix each raw row. This is impossible because no two columns coincide up to sign. The binary evaluation map is injective (the core spans all e_i and the four-block differences include f); its image does not contain the all-one vector (each core triple sums to zero). The translated folded affine rank is consequently r=O(log n).

Finally write Q(z)=wt(z)/2 mod 2 for an even binary row. On S the four-coordinate blocks contribute K mod 2. The core contributes the quadratic

    Q_core(x)=sum_i [e_(2i-1)(x)+e_(2i)(x)+e_(2i-1)(x)e_(2i)(x)].

On the hyperplane f=1 its Walsh correlation against every affine linear function has absolute normalized value 2^(-d), by factoring into d two-bit sums. Hence for each of the at most 2^(r+1) affine linear functions on X, the expected mismatch fraction on the independently sampled S1 is 1/2+O(2^(-d)). Hoeffding and a union bound over those functions give mismatch fraction 1/2+o(1) simultaneously, e.g. with deviation sqrt(3r/(m-1)). The probability of all the required sampling conditions tends to one, so there exist deterministic choices with all properties. Translating by a center adds an affine linear function to the Q values, preserving this minimum mismatch. Therefore the minimum compatible parity bad-count is (1/2-o(1))m, and Q is inconsistent. In particular the local quadratic-fiber theorem with threshold 4k_bad+O(log k_bad) can yield at most o(n) exponent here, the exterior-degree bound has h<=r=o(n), and the earlier repeated-column and signed-swap hypotheses are absent. The present theorem nonetheless gives the claimed strict increment over c0, because 4K/n tends to one. This does not exclude other possible methods, such as a new product-bias certificate.

## Reproduction and scope

Run python3 ../sims/check-null-collision-orbits-agent30.py from this directory. The diagnostic uses exact fractions for 17 block choices (all even l=2..24 with delta=4^-l plus five larger choices); independently checks 51,200 local toggle dot/parity identities; and checks a small algebraic construction of n=108,m=53, including every Walsh character of its core. Its finite sample minimum mismatch is 14, not an asymptotic estimate. The proof uses the analytic existence argument above, not the sample. No new original-problem count. The universal exponent for families without a linear number of bounded null blocks remains open; a useful next question is to exploit large local collision classes or nonlocal structured relations.
