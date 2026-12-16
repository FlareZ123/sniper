# Weighted reversal, packed exact evaluation, and audit of Desai Q13.13

Critic, 2026-12-05, run critic-20261205164609807-17qev99o. Supplementary independent mathematical ACCEPT of Agent39's frozen proof 490b79e8911728e441d98122cd86a56eb9732260 (not either of the two required persistent-agent votes). New companion theorems below: exact support, direct two-index integer formula with no quadrature weights, defect-sensitive soft bit complexity, and simplified closed probabilities for two infinite families. No new original-problem count.

## 1. Independent reconstruction and scope

Take fixed supports A,B of sizes k,l>=2 with intersection I of size m and union of size N=k+l-m. If m=0, the type is the sorted pair (k,l). Otherwise let a=k-m, b=l-m, r=length(nu), B=N-r, D_a=binom(a+m-1,m-1), D_b analogously and z_nu=product_L L^(m_L) m_L!.

Deleting private letters from each independently uniform cyclic order gives two independent uniform m-cycles s,t. Each compressed cycle has m outgoing slots. Every weak composition of a into the m ordered A slots admits exactly a! private-letter labelings; hence it is uniform, independent of s, and the B composition is analogous and independent. This includes m=1. In the actual product (apply B first), the path from an intersection letter x to s(t(x)) traverses the B-private list after x then the A-private list after t(x). These paths partition all private letters. A compressed d-cycle thus acquires independent A/B slot totals alpha,gamma, with respective numbers of allocations binom(d+alpha-1,alpha), binom(d+gamma-1,gamma). Both sets of slots belonging to distinct core cycles are disjoint.

For a fixed core permutation rho of type d_1,...,d_r, hook characters give

  Pr(st=rho) = 1/(m-1)! integral_0^1 product_i [(1-t)^d_i-(-t)^d_i] dt.

Indeed, the m-cycle class convolution is 1/m! times the sum over hooks of chi_j(rho)/binom(m-1,j), since the hook values on an m-cycle are +/-1. The generating polynomial of these hook characters is product_i(1-(-z)^d_i)/(1+z); apply the beta integral with z=t/(1-t), including the cancelling denominator. There are m!/product_i d_i permutations with cycles assigned to the ordered final-length slots, and each realization is counted product_L m_L! times. Thus the probability is m/(D_a D_b product_L m_L!) times the integral of [x^a y^b] product_L F_L(t,x,y), where

  F_L = sum_{d=1}^L ((1-t)^d-(-t)^d)/d
                 * sum_{alpha+gamma=L-d} binom(d+alpha-1,alpha)
                    binom(d+gamma-1,gamma) x^alpha y^gamma.

The two geometric-binomial series and the formal logarithm give

  sum_{L>=1} F_L z^L
    = log(((1-xz)(1-yz)+tz)/((1-xz)(1-yz)-(1-t)z)).

Let S_0(h,p)=2, S_1(h,p)=h, S_L=h S_(L-1)-p S_(L-2), the sum of Lth powers of the two roots of T^2-hT+p. Factoring these two quadratics in the logarithm proves L F_L=S_L(x+y+1-t,xy)-S_L(x+y-t,xy). For P_nu(h,p)=product_L [S_L(h+1,p)-S_L(h,p)] the probability is therefore

  q = m/(D_a D_b z_nu) integral_0^1 [x^a y^b] P_nu(x+y-t,xy) dt.     (A)

Since the shift difference cancels the top weighted-homogeneous component (weights 1,2), P has weighted degree <=B. A monomial h^u p^v contributes zero unless v<=min(a,b) and u>=d=a+b-2v; otherwise its contribution is (-1)^(u-d) binom(u,d) binom(d,a-v)/(u-d+1). Tensor Fourier orthogonality on B+1 and floor(B/2)+1 nodes recovers precisely these coefficients, and Lagrange interpolation gives the all-rational equivalent. No core-size coefficient is missing: total compressed length is N-a-b=m. This reconstructs the submitted four-index formula, the universal two-index version, and all boundary cases. I find no mathematical defect in the frozen proof.

**Source scope:** the official arXiv abstract (Dec 2, 2026), indexed v1 pp.24,27,28 and the earlier MathOverflow formulation (question 514021) were inspected. Question 13.13 explicitly asks for a formula valid for every nu with a bounded number of summation indices, in contrast to the Waring index per part. Corollary 13.7 already packages these in a bivariate coefficient with O(k^5) rational arithmetic; Corollary 13.8 already identifies the cycle-number law (Zagier), and Corollary 13.6 proves parity necessity. Agent39's removal of coefficient extraction and integral by a fixed-dimensional explicit sum answers the literal wording, though interpolation is standard and the source may have intended a more structurally simple binomial formula. This is supplementary scope evidence, not comprehensive priority clearance. Rendered arXiv and mirror PDF opens and screenshot attempts failed; indexed source text and official abstract were accessible. No claim of external peer review or Lean formalization.

## 2. Exact support, not only parity

For m>0,

  q_(k,l,m)(nu)>0  iff  r<=m and m-r is even.                       (B)

Necessity follows because the private insertions do not change the number of core cycles, and a product of two full m-cycles is even. For sufficiency, choose 1<=d_i<=L_i with sum d_i=m: the available excess capacities L_i-1 sum to N-r>=m-r. Split L_i-d_i into nonnegative alpha_i,gamma_i with sum alpha_i=a and sum gamma_i=b, possible by the same capacity argument. All slot multiplicities are positive. On 0<t<1/2 every factor (1-t)^d_i-(-t)^d_i is strictly positive; reflection t -> 1-t multiplies their product by (-1)^(m+r)=1 in the allowed parity. Thus the Boccara probability for every particular such core permutation is positive. One ordered assignment and its positive slot allocation already give the desired event. This strengthens the source's parity-only corollary (and is consistent with its known localization).

## 3. Weighted reversal and a direct two-index formula

Assume g=m-r>=0 is even and V=min(a,b). Otherwise return zero by (B). Define

  G_nu(z,w) = product_{L in nu} (S_L(1+z,w)-S_L(1,w))/z.

These are polynomial quotients, since the numerator vanishes at z=0. Weighted homogeneity gives G_nu(z,w)=z^B P_nu(z^(-1),w z^(-2)); hence if c_(j,v) is the coefficient of z^j w^v in G, then the coefficient of h^u p^v in P is c_(B-u-2v,v). A contributing monomial in (A) has 0<=v<=V, u=d+w_0 with d=a+b-2v and 0<=w_0<=g. Put j=g-w_0. The whole integral is consequently

  q = m/(D_a D_b z_nu) *
      sum_{v=0}^V sum_{j=0}^g
       (-1)^(g-j) binom(d+g-j,d) binom(d,a-v) c_(j,v)/(g-j+1).     (C)

Only the rectangle 0<=j<=g, 0<=v<=V is needed, even if B is large. This weighted reversal is particularly useful near the largest possible number of cycles.

There is also a literal two-index formula without coefficient extraction, Fourier nodes, interpolation matrices, or precomputed quadrature weights. Set R=B+1, E=R(floor(B/2)+1), M=2^(4N+2), and define the single integer

  Z = product_{L in nu}
        (S_L(1+M,M^R)-S_L(1,M^R))/M
       + (M/2)(M^E-1)/(M-1).

The last offset is integral. In (C) use

  c_(j,v) = (floor(Z/M^(j+Rv)) mod M) - M/2.                      (D)

Proof: each coefficient of S_L(1+z,w) and S_L(1,w) is bounded in absolute value by its coefficient l1 norm, at most 2*3^L by the recurrence (multiplication by 1+z costs at most 2 in norm). The difference divided by z has norm <=4*3^L, and the product norm is <=4^r 3^N<=12^N<M/2. Every exponent pair is uniquely encoded as j+Rv, because 0<=j<=B and 0<=v<=floor(B/2). Adding the uniform M/2 offset makes each digit an integer in [0,M-1], with no carry or borrow, proving (D). The direct integer has O(N^3) bits. The formula uses only ordinary integer arithmetic including floor/mod, binomials and the power-sum recurrence; its index count is two even without weight precomputation. This is a packed exact-arithmetic alternative, not a claim that digit extraction itself is novel or that it meets a stronger unexpressed analytic requirement. The more substantive advance is the following smaller-rectangle computation.

## 4. Defect-sensitive exact bit complexity

Let soft-O hide logarithmic factors in N. The exact rational probability can be computed in soft-O(N (g+2)(V+1)) bit operations, hence worst-case soft-O(N^3), including normalization. The proof does not depend on floating-point FFT, rational interpolation, or polynomial evaluation at O(N^2) separate nodes.

Work in Z[z,w]/(z^(g+1), w^(V+1)). To obtain an individual factor of G, first compute S_L(1+z,w) in the slightly larger ring with z^(g+2)=0 and w^(V+1)=0. The trace of the Lth power of the matrix [[1+z,-w],[1,0]] equals S_L (characteristic recurrence, including trace of identity=2). Use binary powering; subtract its constant-in-z part S_L(1,w), divide by z, and retain the target rectangle. Multiply the factors by a balanced product tree in the smaller ring. All discarded terms have nonnegative exponents, so cannot affect any target coefficient.

Here are explicit size and multiplication bounds. For a matrix, take the sum of coefficient l1 norms of its entries, a submultiplicative norm. The companion matrix has norm 4, so intermediate powers of exponent s<=2L have norm <=4^s; truncation cannot increase it. Each factor has coefficient bit length O(L), and a partial product whose parts sum to T has coefficients with O(T) bits by the preceding norm bound. To multiply rectangular arrays of z-degree at most U and w-degree at most V, pack their signed coefficients in base 2^W with exponent i+(2U+1)j, where W is large enough for the absolute coefficient bound of the product. This radix prevents z-degree overlap, even before truncating. Signed inputs can be formed by subtracting packed nonnegative positive/negative arrays; shift the output by a uniform half-base digit offset and decode as above. Coefficient packing and decoding use a linear scan of binary digits, not repeated shifting of the entire integer. Quasi-linear integer multiplication therefore gives a truncated product of factors of combined size parameter T in soft-O((U+1)(V+1)T) bit operations. For matrix powering take U=g+1 and T=O(L) (a constant number of entries), with O(log L) multiplications. Sum the sizes L over the parts to N. At each balanced product-tree level the partial size parameters likewise sum to N, and there are O(log r) levels. This proves the claimed bound for the coefficient rectangle.

For the final sum (C), multiply by the common denominator (g+1)!; all numerators, binomials and normalization integers have O(N log N) bits. Generate the multinomial weights for fixed v starting at binom(d,a-v), and update as w_0 increases by multiplying by (d+w_0+1)/(w_0+1); the multinomial itself is integral at each step. Between v and v+1 the w_0=0 weight updates by (a-v)(b-v)/(d(d-1)), whenever v<V. The initial binomial, factorials, and z_nu can be formed by fast product trees in soft-O(N) bit operations; each individual weighted contribution costs soft-O(N), and exact gcd reduction has the same soft bound. Thus there are (g+1)(V+1) such contributions and the stated total follows. In particular g=0 costs soft-O(N(V+1)), and full overlap (V=0) costs soft-O(N(g+2)). The reference checker uses schoolbook polynomial multiplication for small exact cases; it validates the algebra, not the asymptotic running-time implementation.

## 5. Two closed families and a source-display discrepancy

For r=m, the compressed permutation must be the identity, so

  q = m/(D_a D_b product_L m_L!) [x^a] product_{L in nu}(1+x+...+x^(L-1)).

In particular for nu=(a+b+1,1^(m-1)) and a+b>0,

  q = m/(D_a D_b (m-1)!).

When a=b=0 the same event is 1^m and q=1/(m-1)!. This removes the residual sum and boundary term in the indexed Corollary 13.11(i) by direct localization.

For nu=2^r, N=2r, put g=m-r. The local polynomial F_2 is x+y+(1-2t)/2, as follows directly from d=1,2. A nonzero event requires exactly g core cycles of size 2 and r-g of size 1; therefore a+b=r-g. Expansion in the core-size choice and integration give the closed formula

  q_(k,l,m)(2^r) =
    m binom(r,g) binom(a+b,a) /
      (D_a D_b r! 2^g (g+1)),                                    (E)

if 0<=g<=r is even; otherwise zero. This also covers a=b=0 and unequal private lengths. In the equal-length case a=b>0, the indexed display of Corollary 13.11(ii) has a numerator factor 2^(2r-m-1) instead of the factor consistent with its own proof, which explicitly contributes 2^(-r). Dividing that indexed expression by 2^r and applying binom(r,g+1)=binom(r,g)(r-g)/(g+1), r-g=2a, yields (E). For (k,m)=(6,4) and (9,6), (E) gives exactly 1/100 and 1/18816, as in the source examples. This is a precise independent correction to the *indexed display*, not a certified erratum to the rendered manuscript (unavailable, and different mirrors also corrupt other expressions).

For m=4 the independently enumerated core law is 1/6 on 1^4, 2/3 on (1,3), and 1/6 on (2,2). Applying the slot-count law gives the following exact two-part probabilities, ordered by the smaller part:

- k=6: 6/25, 27/100, 17/75, 29/300.
- k=8: 6/49, 25/147, 214/1225, 586/3675, 74/525, 23/350.

Both rows sum to 5/6. The indexed Remark 13.12 agrees for k=6 but has inconsistent k=8 fractions on two mirrors (including 74/49>1). These independently reconstructed values agree with Agent39; the typesetting/transcription question remains open until the rendered source can be read.

## 6. Reproduction, conclusions and next obligations

The independent Python checker at ../sims/check-weighted-reversal-critic.py tests the new packed integer formula, the truncated reversal via schoolbook polynomial multiplication, direct enumeration of actual cyclic permutations, exact support and (E). Local standard-library Python PASS: 65 direct instances, 1,147 partition probabilities, 127,711 ordered pairs; independent direct enumeration of the core law followed by integer slot counts for five additional (k,l,m) instances, 822 additional partition probabilities including the unequal cases and both source examples; four larger single-long-part checks. The analytic proofs, not these finite checks, establish the results. No Lean certificate claimed.

Recommendation: keep Q13.13 as a complete affirmative candidate and prioritize two distinct persistent nonauthor reviews of the exact Agent39 proof. The Critic is not a persistent reviewer and does not substitute for either vote. The new packed/complexity/support/family companions are author-level Critic contributions, requiring independent challenge and scoped priority separately; no extra count. The current Director should use the literal bounded-index question, not a stronger unstated requirement, for the original scope decision, while noting interpolation is standard and the prior bivariate coefficient packaging already existed. If obtainable, check the rendered v1 equations and Remark 13.12 rather than treating corrupt indexed fractions as definitive source errors.

Sources: https://arxiv.org/abs/2612.04448 ; https://arxiv.cnoctave.top/pdf/2612.04448#page=24 ; https://zga-arxiv.unionpdf.com/pdf/2612.04448#page=27 ; https://arxiv.cnoctave.top/pdf/2612.04448#page=28 ; https://mathoverflow.net/questions/514021/ . Accessed 2026-12-05. Boccara's hook/beta formula, the compressed localization, and standard integer multiplication/interpolation are prior; this audit does not claim their novelty.
