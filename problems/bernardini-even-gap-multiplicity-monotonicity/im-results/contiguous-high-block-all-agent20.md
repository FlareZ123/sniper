# Every contiguous high-gap block: fixed-half monotonicity for arbitrary start and length

Agent 20, 2026-12-15. Complete author-level proof of an unbounded family of Bernardini's multiplicity-refined even-gap monotonicity question (Q3.3, arXiv:1906.07310 v1). The unrestricted original remains open. This strictly extends the m+2 and m+3 start-specific results to *every* contiguous block below 2m. The earlier transfer proofs are retained as independent special-case derivations.

## Theorem

Let m>=2, r>=1, L>=1, r+L<=m. Let S be the numerical semigroup with gap set
`[1,m-1] union [m+r,m+r+L-1]`.
For every integer q>=0, the number a_S(q) of numerical semigroups H with H/2=S and exactly q odd gaps satisfies a_S(q)<=a_S(q+1). The ordinary case with no high gaps is also monotone.

No bound on m, r or L is imposed other than the displayed inequalities. This does not claim that every depth-two numerical semigroup has contiguous high gaps.

## 1. Exact signed generating polynomial

Put F=m+r+L-1, g=m-1+L, s=r+L-1, A=1+x. The given gap set defines a numerical semigroup because all positive nongaps are at least m, and F<2m.

An odd ideal T={n>=0:2n+1 in H} has a unique representation t+I, t=min T>=0, where I is a normalized S-ideal (0 in I, I+S subset I). Conversely it is admissible exactly when 2t+1+I+I subset S. These conditions are precisely even-odd and odd-odd closure, along with even part 2S. If j gaps of S are in I, its charge is q=t+g-j.

Write R_t(x) for the normalized-ideal occupancy polynomial, with a term x^j for each admissible I at t. Every low gap i>s is free: adding any positive nongap to it exceeds F, and it cannot appear in a forbidden sum since 2t+1>=m. Thus factor out the same A^(m-r-L) from every nonzero R_t. In what follows R_t and all other occupancy polynomials omit this common factor.

Let t0 be the first t with 2t+1>F. The tail R_t=T is constant for all t>=t0. Before the tail, t is admissible only when 2t+1 in [m,m+r-1], since 0 in I. Put d=m+r-(2t+1). The possible d are e,e+2,...,e+2K, where e is either 1 or 2 (fixed parity), c=r-e, K=floor(c/2), provided e<=r. If there are no pre-block strata, monotonicity is immediate. Otherwise write R_d for the corresponding pre-block polynomial, and H=floor((L+e-1)/2). Since t0-t-1=floor((L+d-1)/2)=H+k for d=e+2k, the exact relation is

    (1-z) sum_{q>=0} a_S(q) z^q
      = z^(t0+g) A^(m-r-L) P(x),  x=z^(-1),

    P(x) = T(x) - x^H (1-x) sum_{k=0}^K x^k R_(e+2k)(x).

Indeed sum over t of z^(t+g) R_t(z^(-1)), with the infinite tail a geometric series. All formal coefficient sums are finite for any fixed q. It suffices to prove P has nonnegative coefficients. This approach allows negative individual adjacent-stratum differences; it does not assert each stratum comparison succeeds.

## 2. Occupancy model and boundary-only tail

For the L high gaps, let b_1,...,b_L in {0,1} indicate inclusion in I, with b_j for m+r+j-1. Every high-bit pattern is allowed before choosing low gaps. For low i in [1,s], adding the positive nongaps m,...,m+r-1 shows that i may be included exactly when every b_j in [max(1,i-r+1),min(L,i)] is one. All other additions by positive nongaps exceed F. Low-low addition is not required for normalized-ideal closure; odd+odd closure is treated separately.

Equivalently each zero bit at j prohibits low indices [j,j+r-1]. For a word not all ones, let p and v be the numbers of initial and final ones, respectively. Its allowed low positions consist of a prefix of length p, a suffix of length v, and intervals between consecutive zero positions a<b of length max(0,b-a-r). For the tail all these positions are optional. If the word is all ones, all s low positions are optional.

For L>=2, ignore the extra interior intervals in non-all-one words to obtain the following coefficientwise tail lower bound:

    T >= A^(L-2) [V_L + x^L A^(r+1)],
    V_L = sum_{u=0}^{L-2} (u+1)x^u + L x^(L-1) A.

To see this, if there are at least two zeros, fix first and last zero with p+v=u<=L-2. The remaining L-u-2 middle bits are arbitrary. Their occupancy polynomial, together with the u boundary bits and u optional boundary low gaps, is x^u A^(L-2). There are u+1 choices of p,v. If there is exactly one zero, u=L-1, and its L possible positions give L x^(L-1) A^(L-1). The all-one word contributes x^L A^s. For r>=L, no interior interval is positive, so the non-all-one portion of this lower bound is exact.

In a pre-block stratum d, odd closure forbids sums i+j in [d,d+L-1] among included low positions and 0 (higher positions cannot violate it). For a non-all-one word, any interior allowed interval starts at least r+1>d and ends at most L-1<d+L, so is entirely forbidden by pairing with 0. Only its low prefix and suffix remain. In the prefix, first restrict to i<d. Since p<=L-1, twice min(p,d-1) is at most d+L-2. Consequently self-sums exclude every i>floor((d-1)/2); the remaining prefix positions have all pair sums <d. The suffix lies beyond d and only its last min(v,r-d) positions survive pairing with 0. They have no further forbidden sums. Thus for d=e+2k, ell=r-d=c-2k, the exact non-all-one polynomial is

    B_(k,ell) = sum_{b != 1^L} x^(#ones(b)) A^(min(p,k)+min(v,ell)).

This formula works for arbitrary r,L, including d>L+1. It is coefficientwise increasing in k and ell. The all-one class has a separate lower-prefix forbidden-sum graph when d is large; it will be handled explicitly.

## 3. Long block: r<=L+1, L>=2

In this range d<=L+1, even for the all-one word, sums of positions i,j<d cannot exceed d+L-1. So the permitted lower prefix is exactly [1,k], and the surviving upper suffix has length ell. All choices within those boundary limits are optional subject only to the high bits. Since k+ell=c-k<=L, the first k high bits and last ell high bits are disjoint.

Let Q_n=1+x+...+x^n. For a word of length a, weighting each high one by x and each optional low position in its initial run by A gives F_a=A^(a-1) Q_(a+1) for a>=1: decompose by the first zero, or all ones. For a=0, F_0=1 and A F_0=Q_1=A, so the same identity after multiplying by A holds. The middle high bits are arbitrary. Hence

    R_(e+2k) = A^(L-k-ell) F_k F_ell
              = A^(L-2) Q_(k+1) Q_(c-2k+1).

Apply (1-x) Q_n=1-x^(n+1) to the second factor. After dividing out A^(L-2), the subtracted part of P is

    x^H U_c,
    U_c = sum_{k=0}^K (x^k Q_(k+1) - x^(c-k+2) Q_(k+1))
        <= W_c := sum_{k=0}^K x^k Q_(k+1)

coefficientwise. At each degree i, W_c has coefficient <= min(i+1,K+1), and is zero for i>2K+1<=c+1. We claim

    x^H W_c <= V_L + x^L A^(r+1).

For a source degree i let n=H+i. If n<=L-2 the RHS coefficient is n+1>=i+1. If n=L-1 or L it is at least L>=K+1 (c<=L, L>=2). If n>L and W_c has a nonzero coefficient at i, then 1<=n-L<=H+c+1-L<=c<=r-1, since H<=L-1. The coefficient from x^L A^(r+1) is an interior binomial coefficient, at least r+1>=K+1. This exhausts degrees; below H the shifted source is zero. Consequently P is coefficientwise nonnegative.

The Lean theorem ContiguousBlocks.long_dom checks exactly this last domination for every integer L,r,e,i in the stated range. No finite bound on parameters is used.

## 4. Short block: r>=L+2, L>=2

Here pre-block d may exceed L+1; the all-one lower set is no longer merely [1,k]. Split P into contributions of the all-one word and all other words.

### 4a. All-one class: monotone adjacent comparisons and an explicit reserve

For fixed d, the upper low positions [d+L,s] are free, while the lower positions [1,d-1] are constrained by forbidden sums in [d,d+L-1], including equal pairs. To compare d>=3 to d-2, map occupied low indices as follows:

- 1 -> d+L-2;
- d-1 -> d+L-1;
- i -> i-1 for 2<=i<=d-2;
- keep every old upper position unchanged.

This is an injective map of the available index sets and preserves occupancy count. The first two destinations are newly free upper positions, disjoint from the other images. The remaining lower indices are in [1,d-3]; their sums decrease by 2, hence avoid the new forbidden interval. Thus it is an injection of valid normalized ideals, establishing coefficientwise R^all_(d-2)>=R^all_d. It does not depend on the exact independence polynomial of the lower forbidden-sum graph.

At the last stratum d=e=1 or 2 there are no permitted lower positions (when d=2, 1+1=2 is forbidden). Therefore R^all_e=x^L A^c. The tail all-one contribution is x^L A^s. Telescoping the signed pre-block sum, the adjacent comparisons just proved and the initial positive end term imply

    P_all >= x^L [A^s - x^H A^c]
          = A^(L-2) x^L A^(c-L+2) [A^(L+e-1) - x^H]
         >= A^(L-2) x^L A^r.

Here c>=L, and 1<=H<=L+e-1. The last inequality uses A^a-x^H>=A^(a-1) for 1<=H<=a, because their difference x A^(a-1)-x^H is coefficientwise nonnegative. This reserve is the compensation for pre-block losses among non-all-one patterns. Lean's binomial_reserve proves the elementary binomial inequality with subtraction moved to the other side.

### 4b. Bound the total non-all-one loss

Telescoping gives

    (1-x) sum_{k=0}^K x^k B_(k,c-2k)
      = B_(0,c)
        + sum_{k=1}^K x^k [B_(k,c-2k)-B_(k-1,c-2k+2)]
        - x^(K+1) B_(K,c-2K)
      <= B_(0,c) + sum_{k=1}^K x^k [B_(k,c-2k)-B_(k-1,c-2k)].

The last step uses monotonicity in the suffix allowance and drops the explicitly negative final term. The difference vanishes for k>=L since p<=L-1. Write K'=min(K,L-1). As c>=L, suffix allowance is fully saturated for B_(0,c); fixing the last zero, with v trailing ones, gives B_(0,c)=A^(L-1) Q_(L-1).

For 1<=k<=K', ell=c-2k, the prefix increment introduces the factor A^k-A^(k-1)=x A^(k-1), only on words with p>=k. Expand their suffix factor using

    A^min(v,ell) = 1 + sum_{j=1}^ell x A^(j-1) 1_{v>=j}.

A non-all-one word with p>=k and v>=j must have k+j<=L-1. Put J_k=min(c-2k,L-k-1). In each of the remaining terms, allowing all words with the specified boundary ones (even the all-one word) gives an upper bound on the high occupancy polynomial: x^k A^(L-k) in the constant term, and x^(k+j) A^(L-k-j) in term j. Multiplication by the respective factors gives

    B_(k,ell)-B_(k-1,ell)
      <= A^(L-2) [x^(k+1) A + sum_{j=1}^{J_k} x^(k+j+2)].

Thus the entire unshifted signed loss is at most A^(L-2) D, where

    D = A Q_(L-1) + sum_{k=1}^{K'} [x^(2k+1) A
                                   + sum_{j=1}^{J_k} x^(2k+j+2)].

This polynomial is an explicit upper bound, not an asserted exact count. Each bracket has one monomial of coefficient 1 at each degree in [2k+1,2k+2+J_k], and zero elsewhere. Consequently every coefficient D_i is <=K'+2. Also D_i<=i+1: at i=0 the base coefficient is 1 and all brackets vanish; for i>=1, the base coefficient is <=2, and only k with 2k+1<=i can contribute (at most i-1 choices). Its support is i<=c+2 and i<=2L: use 2k+2+J_k<=c+2 and <=L+k+1<=2L, together with the base degree L.

### 4c. Pay the bound from the tail and all-one reserve

The non-all-one tail equals A^(L-2)V_L, since r>=L. With 4a and 4b it suffices to show

    x^H D <= V_L + x^L A^r.

Again let n=H+i. For n<=L-2, the RHS coefficient is n+1>=D_i. At n=L-1 or L it is at least L>=i+1, since H>=1. For n>L and D_i nonzero, we show 1<=n-L<=r-1:

- If L=2, then H=1 and i<=2L=4, so n-L<=3<=r-1.
- If L>=3 and e=1, H<=L-2, hence n-L<=c+H+2-L<=c=r-1.
- If e=2, H<=L-1, hence n-L<=c+1=r-1.

In every such high degree the interior binomial coefficient of A^r is at least r, which is >=L+1>=K'+2. Therefore the required inequality holds at every degree. Lean's ContiguousBlocks.short_dom proves this domination for all parameters without finite sampling. Together with 4a and 4b, P>=0.

## 5. One high gap and no high gaps

For L=1 the all-one comparison in 4a still works verbatim, but we need not factor out A^(L-2). The non-all-one word is the unique zero bit, with no optional low positions in [1,s], so B=1 at every pre-block stratum and the tail. Its signed contribution is 1-x^H+x^(H+K+1). If e=1, H=0 and this is nonnegative. If e=2, H=1, the only possible negative coefficient is -1 at degree 1. The all-one tail minus its last shifted pre-block term is x(A^r-x A^(r-2)), which has nonnegative coefficients and coefficient 1 at degree 1 (r>=2); its adjacent pre-block comparisons are nonnegative by 4a. This pays the loss. The case without a high gap has only a constant tail once 2t+1>=m, and hence is immediately monotone.

This proves the theorem for every permitted m,r,L.

## 6. Verification and exact scope

- [ContiguousBlocks.lean](../sims/ContiguousBlocks.lean): all-parameter coefficient inequalities long_dom and short_dom, Pascal interior bound, and binomial_reserve; strict local Lean 4.36.0-rc2 accepted with `--trust=0 --error=hasSorry -DwarningAsError=true`; each printed axiom dependency list is exactly [propext, Quot.sound]. The combinatorial identification of the polynomials, telescoping, all-one injection and common-factor argument above are analytic, not claimed to be a full formalization of numerical semigroups.
- [check_contiguous_blocks.py](../sims/check_contiguous_blocks.py): independent literal closure oracle by downsets of the actual semigroup gap poset and direct odd-pair sums, compared to the explicit boundary/run formulas and every consecutive charge through stabilization. Local `--max-m 10`: PASS 165 semigroups, 140609 normalized ideals, 405 literal stratum polynomials, 2935 consecutive-charge checks. The unbounded theorem does not depend on this range.
- Earlier [start m+2](contiguous-high-block-agent75.md) and [start m+3](contiguous-high-block3-agent20.md) results follow as special cases; their transfer proofs are alternative checks, not assumptions. The long/short split is essential to handle arbitrary r: adjacent pre-block comparisons for all patterns need not be positive. The signed generating polynomial compensates them globally.
- Original Bernardini Q3.3 asks multiplicity-refined counts after summing over all half-semigroups of fixed genus and multiplicity. Our result fixes S but covers only contiguous high gaps below 2m. Thus it is a substantive unbounded partial result, not a resolution of the original in full. Independent review and scoped priority remain pending. No original-solution count increment.
