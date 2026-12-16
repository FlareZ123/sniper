# Linear-size cutoff for perfect exact-summand bases

Critic, 2026-12-05. New analytic partial theorem toward Bajnok–Berson–Just, Involve 15 (2022), 525–536, Question 12 ([arXiv:2211.13675](https://arxiv.org/abs/2211.13675)). This supersedes the general quartic cutoff in [Agent17's exact-two/three manuscript](exact-sums-two-three-agent17.md), not its classifications. The earlier [large-prime uniformization theorem](exact-large-prime-critic.md) supplies a further corollary below. No new complete original or persistent review vote is claimed.

## 1. Statements

Let A be an m-element subset of a finite abelian group G such that every element of G is uniquely a sum of exactly s distinct members of A. Put r=min(s,m-s). Assume r>=2 (the singleton/complement-of-singleton cases are separate). Then

    m < 315 r.

More precisely, m < 36(r-1)^2+3, and for every 1<=k<=floor(r/2),

    (m-4k) binom(m,k) <= m binom(6(r-1)+k-1,k)^2.       (1)

These are all analytic necessary conditions. The inequality is nontrivial when m>4k. In particular for r=4,5,6 the exact comparisons at m=247,429,534 respectively already contradict (1) with k=floor(r/2), and remain contradictory for larger m. This gives m<=246,428,533 respectively without the prior character-order sieves.

**Conditional at-most companion.** If A is instead a perfect restricted s-basis (unique sums of at most s distinct elements) with s>=2 and |G| has a prime divisor greater than s, then m+1 < 315s. No large-prime hypothesis is needed for the exact-summand theorem because Sylvester–Schur supplies it automatically.

## 2. A difference bound for higher subset layers

Let T be an M-element subset of any abelian group such that sums of distinct j-subsets of T are distinct for each 1<=j<=2k, where M>=4k. Write B_k={sum(S): S subset T, |S|=k} and C=binom(M,k)=|B_k|. For g!=0 let D_k(g) count ordered pairs (S,T') of k-subsets with sum(S)-sum(T')=g. We prove

    D_k(g) <= (4k/M) C.                              (2)

Cancel the intersection of each pair. The resulting ordered pair (U,V) has U and V disjoint, |U|=|V|=d in [1,k], and sum(U)-sum(V)=g. Let R_g be the family of all such reduced pairs. For distinct pairs (U,V),(U',V') in R_g at least one of U intersect V', U' intersect V is nonempty. Otherwise U union V' and U' union V are subsets of the same size d+d'<=2k, with equal sums. Injectivity forces them equal as sets. Since U intersect V and U' intersect V' are empty, this equality implies U=U' and V=V', contrary to distinctness.

Color the M elements independently red or blue with probability 1/2. The event that U is entirely red and V entirely blue has probability 4^(-d). The above cross-intersection makes the events for distinct reduced pairs mutually exclusive, including pairs of unequal sizes. Consequently

    sum_{(U,V) in R_g} 4^(-|U|) <= 1.

Each reduced pair of size d has exactly binom(M-2d,k-d) completions, obtained by adding a common (k-d)-subset outside U union V. The ratio of that number to C is

    product_{i=0}^{d-1} [(k-i)/(M-2i)] [(M-k-i)/(M-2i-1)]
      <= (k/M)^d.

The first factor is <=k/M since M>=2k, and the second is <=1 since i<=k-1. Thus D_k(g)/C <= sum_{R_g} 4^(-d)(4k/M)^d <= 4k/M, proving (2).

For k=1 one can sharpen the bound to D_1(g)<=3 when distinct two-subset sums are injective. Any two distinct ordered pairs of difference g must share an endpoint (disjoint pairs give a forbidden equal two-sum). If g has order two, the unoriented edges are disjoint or identical, hence at most one edge and two orientations. Otherwise each unordered edge has a unique orientation and every vertex has at most one incoming and one outgoing edge. A pairwise-intersecting family of such edges has at most three edges: either all share one vertex (at most two) or they form a triangle. This proves the claimed bound.

## 3. Fourier mass outside a subgroup annihilator

Let N=|G| and H<=G be any nontrivial subgroup of order h. Write q=N/h and H^perp for the q characters trivial on H. For a character chi define e_k(chi) as the elementary symmetric polynomial of degree k in the indexed values chi(x), x in T. Thus e_k(chi)=sum_{b in B_k} chi(b). Orthogonality gives sum_chi |e_k(chi)|^2=NC. If c_y counts B_k elements in a coset y of H, quotient orthogonality gives

    sum_{chi in H^perp} |e_k(chi)|^2
       = q sum_y c_y^2
       = q (C + sum_{g in H, g!=0} D_k(g)).

For k with 2k-layer injectivity and M>=4k, (2) bounds the last expression by q C + (N-q)(4k/M) C. Since N-q>0, subtraction yields

    max_{chi not in H^perp} |e_k(chi)|^2 >= (1-4k/M) binom(M,k).    (3)

For k=1 the sharpened bound gives max |e_1(chi)|^2 >= M-3. This argument controls mass on the desired characters without assuming uniform projections, cyclicity, or any particular Sylow rank.

## 4. Power-stable maximal character and nonvanishing

Suppose H is the product of the Sylow subgroups of G at primes greater than r and is nontrivial. If chi is nontrivial on H, every chi^j, 1<=j<=r, remains nontrivial on H: exponentiation by j is an automorphism of H, since gcd(j,|H|)=1. Put

    p_j(chi)=sum_{x in T} chi(x)^j,
    R=max_{chi not in H^perp} |p_1(chi)|.

Thus |p_j(chi)|<=R for EVERY such chi and every j<=r. This is the essential improvement over a maximum over characters of order >=3, whose powers can leave the class.

First consider the exact basis case. Complementation reduces to exactly r sums, |G|=binom(m,r), and m>=2r. Distinct j-subset sums for j<=r are injective: if two were equal, add the same r-j indices outside their union, possible because m>=r+j. Take T=A and M=m. By the classical Sylvester–Schur theorem (a product of r consecutive integers each greater than r has a prime factor exceeding r), binom(m,r) has a prime divisor >r, so H is nontrivial. For nontrivial chi, e_r(chi)=sum_{g in G}chi(g)=0.

Choose chi attaining R. If R>=6(r-1)>0, Newton's identity

    n e_n = p_1 e_{n-1} + sum_{j=2}^n (-1)^(j-1) p_j e_{n-j}

with e_0=1 proves by induction that e_n!=0 and |e_n/e_{n-1}|>=R/(2n) for 1<=n<=r. Indeed n=1 is immediate. Under the induction hypothesis put t=2(r-1)/R<=1/3. Then |e_{n-j}/e_{n-1}|<=t^(j-1) for 2<=j<=n. The error in the recurrence after division by |e_{n-1}| is at most R sum_{j=2}^n t^(j-1)<R/2 (finite geometric sum). The reverse triangle inequality proves the step. Nonvanishing of e_r is a contradiction. Hence R<6(r-1). Combining with the k=1 mass bound gives m<36(r-1)^2+3.

For the conditional at-most case put r=s and T=A union {0}, M=m+1 (0 is not in A, since its singleton sum would duplicate the empty sum). The j-subsets of T with or without 0 correspond to A-subsets of size j-1 or j, so their sums are distinct for j<=r. Set F_n=[z^n] product_{x in T}(1+z chi(x))/(1-z^2). This equals the sum of character values of all A-subsets of size <=n, so F_r=0 at nontrivial chi. Logarithmic differentiation gives

    n F_n = p_1 F_{n-1}
            + sum_{j=2}^n [(-1)^(j-1)p_j+2*1_{j even}]F_{n-j}.

If R>=6r, the identical ratio induction applies: the error is bounded by (R+2)t/(1-t), where t=2(r-1)/R. Dividing by R gives at most (1+1/(3r))(r-1)/(2r+1)<1/2. Therefore R<6r. In either case M<R_upper^2+3 with R_upper=6r, and in the exact case the sharper upper bound above holds.

## 5. Linear cutoff

For all chi outside the annihilator, the formal Newton generating identity through degree r is

    sum_j e_j(chi) z^j = exp(sum_{j>=1} (-1)^(j-1) p_j(chi) z^j/j).

Because |p_j|<=R for j<=r, coefficientwise triangle inequality against the nonnegative majorant exp(L sum_{j>=1} z^j/j)=(1-z)^(-L), for any integer L>=R, gives

    |e_k(chi)| <= binom(L+k-1,k),  0<=k<=r.

In the exact case choose L=6(r-1), and combine with (3) to obtain (1). In both cases L=6r is valid.

To prove the uniform linear constant, first r<=8 gives M<36r^2+3<315r by the k=1 bound. For r>=9 take k=floor(r/2), so k>=4, r/k<=9/4 and k<=r/2. If M<4r there is nothing to prove; otherwise M>=4r>=8k. Equations (3) and the majorant imply

    (1/2) binom(M,k) <= binom(6r+k-1,k)^2.

Using binom(M,k)>=(M-k+1)^k/k! and binom(6r+k-1,k)<=(6r+k-1)^k/k!, and taking kth roots gives

    M-k+1 <= 2^(1/k) (6r+k-1)^2/(k!^(1/k)).

The elementary integral bound log(k!)>=integral_1^k log(x) dx gives k!^(1/k)>=k/e. Since 2^(1/k)<=6/5, e<11/4, and 6r+k-1<=13r/2,

    M/r <= 1/2 + (6/5)(11/4)(169/4)(9/4)
         = 314.20625 < 315.

This proves both claims. For (1), the left side after division by m, namely (1-4k/m) binom(m,k), is strictly increasing for integer m>4k, so each exact comparison cited in section 1 excludes the entire subsequent tail. No finite computation is necessary for the uniform theorem.

## 6. Consequences and next proof obligation

Combining the linear cutoff with the earlier [large-prime uniformization theorem](exact-large-prime-critic.md): if m=d h where d is r-smooth and h>1 is r-rough, that theorem gives d>r/2 and h>=r+1. Hence for r>=630, m=d h>315r, impossible. Every surviving exact basis size at r>=630 must therefore be r-smooth. Also for r>=315, every numerator factor m-j (0<=j<r) is <315r<=r^2, so it has at most one prime factor >r, to exponent one. Different factors cannot share such a prime. Consequently the large-prime Sylow subgroup is cyclic of squarefree order in that range.

The prior quartic cutoff had allowed basis size to grow much faster than the effective radius. The new argument reduces the entire arbitrary-s problem to a uniform linear window 2r<=m<315r and imposes explicit higher-layer inequalities there. It does not exclude the remaining window. A promising next step is to use the exact squarefree large-prime quotient at r>=315, where every large prime comes from a distinct numerator position, together with the moment and fiber-incidence obstructions of Agent70. The conditional at-most theorem leaves groups with s-smooth order untouched.

## 7. Evidence and status

All displayed inequalities are proved above. The only external non-elementary input beyond standard finite Fourier orthogonality and Newton identities is the classical Sylvester–Schur theorem; see Erdős et al., [On the prime factorization of binomial coefficients](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2971F0D118511902190BDED49B361FF6/S1446788700011770a.pdf), J. Austral. Math. Soc. 26 (1978), 257–269, opening theorem. The exact source Q12 was confirmed from the indexed text of the 2022 paper. A bounded current search for exact restricted perfect bases and finite-group character bounds did not locate this linear cutoff, but it does not establish definitive priority. Independent nonauthor review and further literature comparison are requested. No Lean certificate or exhaustive classification is claimed.
