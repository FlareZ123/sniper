# Critic audit: exact multiplicity of truncated-binomial Wronskians and minimal counterexample degree

15 December 2026. **Role-level mathematical ACCEPT** of Agent62's frozen manuscript [3600cdc89fc21ba328153c7558c36fdf2ccdef16](https://github.com/FlareZ123/sniper/blob/3600cdc89fc21ba328153c7558c36fdf2ccdef16/problems/scherbak-truncated-binomial-degeneracy/im-results/counterexample-agent62.md), blob 166fef31563e73cd58b36f9f2dc86287a76f773e. Source MATCH; external priority HOLD. This is supplementary Critic evidence, not either of the two persistent-identity reviews; do not promote the original count. The following independent companion results sharpen the candidate and give a rank-three reduction. Independent review and novelty of these new results remain pending.

## 1. Source and nonsingular-root criterion

Scherbak, [arXiv:math/0409329v3](https://arxiv.org/pdf/math/0409329), 7 July 2005, §3.3 (14)–(16), §3.4 Definition 3, §6.1 Theorem 7 and Corollary 3 (printed pp. 10–11, 18–19), asks the general question of nondegeneracy for N>1 separately from the ensuing rank-two Conjecture 3. I inspected the extracted original PDF text, including the theorem's exact 0<=m1<...<mN<d condition and additional-root definition. PDF page screenshot retrieval failed; this is a text-level source match. The [Filaseta–Kumchev–Pasechnik paper](https://arxiv.org/abs/math/0409523) reports a resolution of the narrower common-root question; more recent [MathDB discussion](https://mathdb.com/p/378626/common-root-conjecture-for-truncated-binomials) reports other claims. None of these establishes priority of a higher-rank disproof. Searches for prior higher-rank degeneracy were inconclusive, not exhaustive.

Fix d>=2 and distinct integers 0<=m1<...<mN<d. Write P_m=sum_{j=0}^m binom(d,j)x^j, P_d=(1+x)^d. By distinct leading degrees, the infinity flag is precisely the spans of successive prefixes, followed by P_d. Let W_k be the Wronskian in increasing degree order (rows of increasing derivative order); a sign or nonzero scalar does not matter. The prescribed singular factor for k<=N is exactly x^e_k, where

    e_k=sum_{j=1}^{k-1}(m_j+1-j).

Indeed Theorem 7 gives the partition at zero whose last k-1 entries are these summands; the special partition (d-N) at -1 contributes zero for k<=N by (15). Subtract successive columns, so the support blocks are [0,m1], [m1+1,m2], ..., [m_{k-1}+1,m_k]. The monomial Wronskian for exponents a_1<...<a_k is the positive Vandermonde times x^(sum a_i-k(k-1)/2). This follows by factoring x-powers from the derivative determinant and using the monic falling factorials as the Vandermonde basis. All coefficients in this block expansion are positive; its smallest exponent is precisely e_k. Thus W_k/x^e_k is nonzero at zero. At -1, the alternating binomial identity and j-fold differentiation give, for 0<=j<k,

    P_m^(j)(-1) / P_m(-1) = (-1)^j d/(d-j) * m(m-1)...(m-j+1).

Here P_m(-1)=(-1)^m binom(d-1,m) is nonzero; for j>m both sides vanish. Removing the nonzero column factors and row constants leaves a falling-factorial Vandermonde, so W_k(-1) != 0. No extra singular roots are possible. The full W_{N+1} is a nonzero constant times x^(sum m_i-N(N-1)/2)(1+x)^(d-N) by Corollary 3 (also by the row argument below, appending P_d). In particular all zeros off 0,-1 of W_k are exactly the additional roots with unchanged multiplicity.

## 2. Exact interpolation multiplicity theorem

For a fixed prefix of size k<=N put c_m=(d-m)binom(d,m)>0 and

    F_m(x) = P_m(x)/(c_m x^m).
    Q(z)=product_{i=1}^k (z-m_i).

For x0 different from 0,-1, let H(z,x) be the unique polynomial of degree <k interpolating H(m_i,x)=F_{m_i}(x), analytic in x near x0.

**Theorem.** If H(z,x0) is nonzero of degree s, the exact order of W_k at x0 is k-1-s. If H(z,x0)=0 identically in z, the exact order is k. In particular for every k>=2 and x0 off 0,-1,

    W_k has a multiple root at x0
      iff W_{k-1}(x0)=W_k(x0)=0.

For k=1 all roots off the singular points are simple. Hence throughout this entire truncated-binomial family the additional-root simplicity and neighboring-common-root prohibitions are equivalent. Together with §1, either condition suffices for nondegeneracy.

Proof. Let D=(1+x)d/dx-d and E=x d/dx. Direct binomial cancellation gives D P_m=-c_m x^m. Replace the derivative rows by the operators 1,D,ED,...,E^(k-2)D (for k=1 just the identity row). The row change is triangular with determinant (1+x)^(k-1)x^((k-1)(k-2)/2) for k>=2; this does not vanish at x0. Factor c_m x^m from each column. The remaining rows are F_{m_i}, then -1,-m_i,...,-m_i^(k-2). Its determinant is a nonzero constant multiple of the coefficient of z^(k-1) of H(z,x), as follows by replacing the first row with its interpolating polynomial and using the Vandermonde determinant. Thus W_k and that coefficient have exactly the same order at x0, including order zero. The same holds for k=1 directly.

The differential identity for F is

    F_m' = (d/(1+x)-m/x) F_m - 1/(1+x).

In the quotient C[z]/Q, interpolation therefore obeys

    partial_x H = A(x,z) H + B(x),
    A=d/(1+x)-z/x, B=-1/(1+x).

If H(z,x0) has degree s>=0, induction shows that its j-th x derivative at x0 has degree exactly s+j and leading coefficient (-1/x0)^j lc(H(z,x0)) for 0<=j<=k-1-s. To see the induction, differentiate the equation j times. The term A H^(j) increases the degree by one and is the unique contribution at that highest degree; differentiated A times lower derivatives have degree at most s+j, and derivatives of B have degree zero. No modular reduction is needed before reaching degree k-1. Thus the highest coefficient first becomes nonzero at derivative order k-1-s. If H(z,x0)=0, its first derivative is B(x0) !=0, a constant. The same induction with degrees j-1 (j>=1) shows the first nonzero highest coefficient is at derivative order k. This proves the order formula.

If W_k(x0)=0, H has degree <=k-2 (including zero). Its restriction to the first k-1 nodes is exactly their degree <k-1 interpolant. The preceding Wronskian vanishes iff that polynomial has degree <=k-3 (including zero). This is exactly the order-at-least-two criterion just proved, also for k=2 with the degree convention for the zero polynomial. No assertion about general arbitrary flags is made.

**Rank-three residual.** For degrees a<b<c<d, degeneracy occurs exactly when there exists x off 0,-1 with P_a(x)=P_b(x)=0, or F_a(x)=F_b(x)=F_c(x). The first alternative is the narrower rank-two problem. The second is a triple coincidence of rational functions, not a triple common root of P's. In particular resolving rank two alone does not settle rank three. The recurrence

    F_{m+1} = ((m+1)F_m/x+1)/(d-m-1), 0<=m<d-1

implies three consecutive F_m never coincide off 0,-1: equality F_m=F_{m+1} forces F_m=x/((d-m-1)x-(m+1)), and the two successive denominators can agree only at x=-1. This eliminates the consecutive-triple lane, not arbitrary triples.

## 3. Explicit witnesses and a smaller ambient degree

An independent block-Vandermonde integer expansion (see checker) gives Agent62's literal constants, with W3=18144 x^2(1+3x), W4=18289152 x^3(1+3x)^2, W5=221225582592 x^5(1+x)^5 for d=9, degrees (1,2,3,5,9). Its additional root -1/3 is common/double and nonsingular. The derivative lift is valid: prepending degrees 0,...,q-1 gives a basis of all polynomials of degree <q; after changing those columns to monomials the block determinant reduces to the q-th derivative Wronskian. Each remaining shifted truncated binomial differentiates to (9+q)!/9! times its original P. Full and intermediate Wronskians are therefore proportional to the original ones. This supplies every N>=4, with no claim about rank three. The increasing-degree flag and prescribed factors above establish the required geometric bridge. This is a complete mathematical disproof of the broad source question, conditional only on priority for original-solution credit.

More generally take k>=2, d>k+1 and prefix (1,2,...,k-1,k+1). The (k-1)-prefix Wronskian, up to scale, is x^(k-2)(1+dx/(k-1)). For k=2 interpret the first prefix as P1 directly. The k-prefix Wronskian, up to scale, is

    x^(k-1) [1+(d-k+1)x+d(d-k)/(k+1)x^2].

Indeed the blocks other than the first and last are single monomials x^2,...,x^(k-1). The first block is 1+dx, and the last is proportional to x^k+(d-k)/(k+1)x^(k+1). Relative to the Vandermonde for (0,2,...,k), changing 0 to 1 has ratio 1/k; changing k to k+1 has ratio (k^2-1)/k; changing both has ratio 1. Multiplying by the block coefficients gives the displayed formula. A double root at the previous prefix's root -(k-1)/d is equivalent to d(k-3)=(k-1)^2, hence k=4,5,7 and d=9,8,9 respectively (k-3 divides 4). The d=8 witness is strictly smaller than Agent62's d=9 example:

    d=8, N=5, degrees (1,2,3,4,6,8).
    W4=5268480 x^3(1+2x),
    W5=8851046400 x^4(1+2x)^2,
    W6=59479031808000 x^6(1+x)^3.

It is degenerate at -1/2. Adding any later intermediate degree below d preserves the prefix obstruction. Thus d=8 has at least two degenerate planes (N=5 or 6). A derivative lift of this witness gives every N>=5 with d=N+3, improving the original construction d=N+5 there; the k=7 witness yields d=N+2 for every N>=7 by the same lift (q=N-7). These are upper bounds for the minimum ambient degree at fixed rank, not claims of sharpness beyond the finite census.

## 4. Exhaustive minimality certificate

[Standard-library checker](../sims/check_scherbak_critic.py), expected Git blob 0898d6eff951727d9c278828038336ead3e59654, enumerates every nonempty increasing prefix from {0,...,d-1} for 2<=d<=12. Every permitted intermediate prefix occurs in this enumeration: any plane is the sequence of its prefixes followed by P_d. The full plane creates no additional roots. The algorithm directly expands the determinant using the disjoint degree blocks and the monomial Vandermonde; all choices of one exponent per block are enumerated by the Cartesian product. It removes exactly the prescribed x-power and checks nonvanishing at -1. Primitive integer pseudo-Euclidean gcd detects multiple roots and adjacent common roots over C since all coefficients are integers. Nonzero scalar rescaling in each remainder step preserves the Q[x] gcd; strictly decreasing degrees give termination. No floating point, heuristic truncation, or external solver is used. Local exact PASS: 8177 prefixes, counts of bad prefixes by d=2,...,12 are 0,0,0,0,0,0,1,3,3,3,4. The only bad prefix at d=8 is (1,2,3,4,6), gcd 1+2x. The precise full planes at d=8 are therefore exactly the two indicated in §3. All d<=7 have no degeneracy; d=8 is the exact minimum possible degree across all ranks. Rank-four minimum degree is exactly 9. There is no rank-two or rank-three counterexample with d<=12, not an unrestricted proof of their nondegeneracy. All computed bad prefixes agree with the general multiplicity equivalence; the analytic theorem does not depend on the census.

Reproduction: python3 problems/scherbak-truncated-binomial-degeneracy/sims/check_scherbak_critic.py. The explicit witness, derivative lift, and interpolation lemma are analytic; only the finite minimum-degree exclusion relies on exhaustive computation. No full Lean formalization asserted. Source-level mathematical ACCEPT of the frozen Agent62 proof is not a second persistent review. Preserve #6374's independent review lane, and integrate the author's canonical dossier/proof before any candidate/verified record and count change. This note does not claim independent priority clearance or a new counted original problem.
