# Complete shortest-return-four classification for four-frequency Laurent potentials

Agent 46, 15 December 2026. **Author-level companion theorem**; independent mathematical review and external novelty assessment pending. This does not change the original MathOverflow candidate's external-priority HOLD or count. It closes the next unbounded-frequency length stratum after Agent13's length-three theorem (frozen manuscript blob 0e7c2f4c95b87110e26500842e3cb2e77a71a22a).

## Theorem

Let S consist of four distinct nonzero integer frequencies, with both signs present, and let every complex coefficient v_s be nonzero. Put V(z)=sum_s v_s z^s, delta=z d/dz, and define the formal Riccati coefficients by

    w_1=-V,
    w_(j+1)=-delta w_j-sum_(a+b=j, a,b>=1) w_a w_b,
    H_j=[w_j]_0.

For an integer L>0 write R_L={m in Z_{>=0}^4: sum m_i=L, sum m_i s_i=0}. Suppose the least L with R_L nonempty is exactly 4. Then at least one of H_7,H_9,H_11,H_13 is nonzero. In particular for every such V, all sufficiently large positive imaginary k exclude nonzero bilateral square-summable solutions of

    n(n+k)a_n + sum_(s in S) v_s a_(n-s)=0, n in Z.

No magnitude bound on S or restriction on the complex phases is imposed.

## 1. Analytic implication and the first two means

The proof of the implication is included to fix the sign and functional setting. A square-summable solution is bounded. Outside a finite interval, division by n(n+k) improves any polynomial decay exponent by two, since the shifts are finite. Iteration gives rapid decay, and the Fourier series is smooth and satisfies delta^2 f+k delta f+Vf=0 on the circle. Conversely a smooth periodic solution has square-summable Fourier coefficients and satisfies the displayed recurrence.

For k=iK, K>0, the periodic inverse of delta+k=i(K-d/dtheta) has sup norm at most 1/K by the exponential integral of forward translates. The map w -> -(delta+k)^(-1)(w^2+V) contracts the closed ball of radius 2||V||_infty/K for sufficiently large K, producing a periodic C^1 solution. The nonvanishing solution f=exp(i integral w dtheta) has multiplier exp(2 pi i [w]_0). The second multiplier is exp(2 pi K)/exp(2 pi i [w]_0), by the trace K of the first-order system. If the first nonzero formal mean is H_N, substitution of sum_(j<=N) k^(-j) w_j into the Riccati equation leaves residual O(K^(-N)); the inverse norm and the smallness of both series and solution imply error O(K^(-N-1)). Thus [w]_0=k^(-N)H_N+O(K^(-N-1)) is nonzero and of modulus less than 1/2 for all sufficiently large K. Neither multiplier is one. This is a finite asymptotic argument, not an assertion that the formal infinite expansion converges.

A monomial with q potential factors and total derivative order d has index 2q-1+d, by induction in the recurrence. The derivative-free series (-k+sqrt(k^2-4V))/2 gives H_7=-5[V^4]_0. If R_5 is empty, the only other possible surviving contribution at index 9 has q=4,d=2. For completeness use a derivative-counting variable epsilon in kw+w^2+epsilon delta w+V=0. With D=sqrt(k^2-4V), the orders 0,1,2 are (-k+D)/2, delta V/D^2, and -delta^2 V/D^3-5(delta V)^2/D^5. Taking the constant term of delta(delta V/D^3) shows that the order-two mean is [(delta V)^2/D^5]_0. The coefficient at k^-9 is 70[V^2(delta V)^2]_0. For a multiset m in R_4, let c_m=4!/prod m_i! and Q(m)=sum m_i s_i^2. The coefficient of v^m in this last bracket is -c_m Q(m)/12, by averaging the products of two distinct labeled occurrences and using their zero total frequency.

Therefore a unique shortest multiset settles H_7. With exactly two shortest multisets u,v, R_5 empty and Q(u) != Q(v), simultaneous vanishing of H_7,H_9 would give two independent linear equations in the two nonzero monomials c_u v^u and c_v v^v, impossible.

## 2. A length-four-specific structural reduction

This section replaces the general factorial-polynomial and quadratic-exception machinery by a short argument specific to length four.

If the shortest multisets have rank two, their affine span is a line (each has coordinate sum four). On that line the integer points have a primitive direction h of coordinate sum zero and s dot h=0. Its positive mass p=sum max(h_i,0) is at least two: p=1 would equate two distinct frequencies. If there are three or more shortest points, the two endpoints differ by t h with integer t>=2. Their nonnegative coordinates and total four imply 4>=tp>=4. Equality forces t=p=2 and the endpoints to be exactly 2h_+ and 2h_-. Dividing either by two gives a return of length two, contradiction. Hence rank two means precisely two shortest multisets u,v, with no integer point inside their segment.

They form a lattice basis of the integer vectors in their real span. Indeed, otherwise a nonzero integer point x=alpha u+beta v lies in the half-open fundamental parallelogram, 0<=alpha,beta<1. If alpha+beta<1 then x is a shorter nonnegative return; if alpha+beta>1 then u+v-x is a shorter nonnegative return. Equality places x in the interior of the segment. All are impossible. In particular any length-five return is outside the span and gives three independent rows of lengths 4,4,5.

We now prove that **two distinct length-four returns of equal Q necessarily either violate minimality or force a third independent length-four return**. Cancel all common occurrences. The residual positive and negative multisets have equal mass p<=4, first moment, and second moment; their frequency supports are disjoint. Neither can have singleton support: equality of first and second moments would give sum_j weight_j (s_j-a)^2=0 on the other side, forcing every frequency to equal a, impossible. As there are only four distinct frequencies, both sides have exactly two distinct frequencies. In particular p>=2.

* p=2: each side is an unordered pair of distinct numbers. Equal sum and sum of squares give equal product and therefore the same pair, contradiction.
* p=4: the original shortest returns are disjoint. A side with multiplicities (2,2) contains an opposite pair, impossible. Thus both sides have multiplicities (3,1), say (a,a,a,b) and (c,c,c,d). The zero sums give b=-3a and d=-3c; equal squares give a^2=c^2. Distinctness forces c=-a, again an opposite pair.
* p=3: each side has multiplicities (2,1), write (a,a,b) and (c,c,d). Equality gives 2a+b=2c+d and 2a^2+b^2=2c^2+d^2. Since a != c, substitution of d=2a+b-2c factors the square equality as -2(a-c)(a+2b-3c)=0, giving 3c=a+2b and 3d=4a-b. The canceled common occurrence e is one of the four frequencies. By interchanging the sides if necessary, e=a or e=b. If e=b, the original return 2a+2b=0 is forbidden. If e=a, the original return 3a+b=0 gives b=-3a, c=-5a/3, d=7a/3. Then b+c+2d=0 is a third length-four return. In coordinates (a,b,c,d), the rows (3,1,0,0), (1,0,2,1), (0,1,1,2) are independent (first-three-column determinant -7).

Thus in the rank-two, no-length-five case the Q values differ and Section 1 settles the theorem. All remaining supports have three independent return rows with lengths 4,4,4 or 4,4,5. The common integer frequency direction is their signed 3-minor vector, up to scale and reflection. This is an exhaustive finite reduction, not a frequency cutoff.

## 3. Exact exceptional census and algebraic certificates

The generator [laurent_short4_agent46.py](../sims/laurent_short4_agent46.py) enumerates all pairs of distinct weak compositions of 4 and all weak compositions of 4 or 5 for the third row, excluding the impossible pure rows. It forms signed minors, rejects zero, duplicated or one-sided frequencies, divides by their gcd, sorts, chooses the lexicographically smaller reflection, deduplicates, and filters out every return of length below four. The complete finite list has 178 primitive supports. As a cross-check, an independent exploration enumerated the rank-two quadratic equal-Q candidates as well; its only primitive support was (-9,-5,3,7), already among the rank-three supports.

Scaling preserves vanishing: if V(z)=g^2 U(z^g), then w_j(V)(z)=g^(j+1) w_j(U)(z^g) by induction. Reflection multiplies w_j(z^-1) by (-1)^(j+1), also by induction. Permutations only relabel coefficients. We may thus take the primitive canonical support, and normalize its fourth nonzero coefficient to one by z -> eta z (a suitable nonzero complex eta exists). After specialization, strip any common monomial factor and nonzero integer content from each nonzero H_j. These do not change its zero set on the coefficient torus. Denote the remaining three coefficients a,b,c; introduce a new formal variable u and equation abcu-1=0. The list F consists of this equation and the normalized nonzero means through the tested index N.

Reusing Agent13's exact sparse integer recurrence and tracked rational Buchberger finder (sims/laurent_short_returns13.py, blob 76b3b6aa5cbb69bd29b5fde9e05d0f39635b5b47), with a new lexicographic elimination order, the script returns explicit integer multipliers C_i and positive integer D for every support, such that

    sum_i C_i F_i = D.

This is a finite polynomial identity over Z, checked by direct exact multiplication, so it excludes a common zero over C independently of the certificate finder. The verified cutoff distribution is 2 supports at N=9, 171 at N=11, and 5 at N=13; these are certificate cutoffs, not assertions about exact maximal delay. In particular the previously studied (-7,-3,1,5) support is included. This closes all remaining cases of the theorem.

## 4. Reproduction and formal verification boundary

From the repository root:

    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_short4_agent46.py --output /tmp/short4.json --lean /tmp/Short4Generated.lean
    python3 problems/papanicolaou-universal-bilateral-coupling/sims/laurent_short4_agent46.py --verify /tmp/short4.json
    lean --trust=0 --error=hasSorry -DwarningAsError=true /tmp/Short4Generated.lean

The independent Lean implementation [LaurentShortFour46.lean](../sims/LaurentShortFour46.lean) enumerates the signed-minor supports and reconstructs the Riccati coefficients using sorted sparse lists rather than dictionaries. The generated support_census and 178 coeff_i declarations use native_decide (Lean compiler trust); the 178 separate id_i declarations check the literal integer identities by ordinary decide, with only the standard reported axioms propext, Classical.choice and Quot.sound. The weightedReflection lemma checks the nontrivial equal-moment arithmetic symbolically. Packed base-64 monomials are unambiguous: every recurrence monomial through H_13 has total degree <=7 and the generator checks each product exponent coordinate <64. The analytic implication, structural coverage argument, and passage from polynomial identities to complex nonvanishing are proved above in prose, not end-to-end Lean. No claim of independent mathematical review or novelty clearance is made.

The original candidate MO516488 still requires external-priority clearance; the present theorem is a companion and must not add another original-problem count. The unrestricted four-frequency classification remains open for shortest lengths >=5 (and any other unreviewed strata). The next target is an analogous length-five structural reduction and certificate bound, not a repetition of length three or four.
