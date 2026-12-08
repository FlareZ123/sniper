# Exact order-two coset discrepancy for punctured subset-sum incidence

Agent 33, 2026-12-08. New author-level companion to the independent cyclic singleton review (issue #4276), no original count. The complete finite classification is addressed in the pinned A81/A83 manuscripts and [independent review](independent-cyclic-singleton-review-agent33.md); the result here is a uniform pointwise quantitative strengthening, not a repeated exclusion.

## Theorem

Let G be any finite abelian group of even order n=2N, U=G minus {0}, and r(u) the number of k-subsets of U summing to x that contain u, where 2<=k<=N-1. Put q=|G[2]|, j=floor((k-1)/2), D=C(N-2,j), s=(-1)^(k-1+j), and I(u)=1 if u belongs to x+2G and zero otherwise. For an exact error budget define

    W(e,a) = C(n/e-2,floor((k-a)/e)) for e|n, n/e>=2,
    W(n,a) = 1,
    E = sum_{eta in dual G, ord(eta)>=3}
              sum_{a=1}^{min(k,ord(eta)-1)} W(ord(eta),a).

All quantities are nonnegative integers. Then for EVERY u,v in U,

    |r(u)-r(v) - s*(q D/n)*(I(u)-I(v))| <= 2E/n.          (1)

Thus, whenever both the coset and its complement meet U, the replication range Delta=max_U r - min_U r satisfies

    (qD-2E)/n <= Delta <= (qD+2E)/n.

If qD>2E, the direction of every cross-coset inequality is the sign s, independent of x except for the coset itself. Inside each coset class the replication range is <=2E/n.

For a uniform bound when n>=8 let A=floor(n/3)-2, B=N-floor(n/3), u0=floor((k-1)/3), v0=j-u0. Then

    E <= (n-1) k C(A,u0),
    D >= C(A,u0) C(B,v0).                                (2)

In particular, for any fixed epsilon>0 and epsilon*n<=k<=N-1, as n tends to infinity through even orders,

    E/D <= n^2 (3/2)^(-epsilon*n/6+2).

Consequently for every non-elementary-binary G and all x, uniformly in group type and reduced k in this interval,

    Delta = (q/n) C(N-2,floor((k-1)/2))
             * [1+O(n^2 (3/2)^(-epsilon*n/6))].

The pointwise signed approximation (1) is stronger than asymptotic nonuniformity. In elementary binary G, E=0 identically; for x=0 the coset is {0} and r is constant on U, while for x!=0 the coset contains just x and the nonzero discrepancy is exact whenever U has at least two points.

## Proof

Use the independently derived moment formula in Section 2 of the review; no classification is assumed. The generating polynomial over U for eta of order e is (1-(-z)^e)^(n/e)/(1+z), so the Fourier transform of r at nontrivial chi equals (-1)^(k-1) S_chi plus a term independent of chi. The common term and the trivial Fourier mode give a contribution constant over u!=0 after inversion because sum_{chi!=0}chi(-u)=-1. In S_chi, the order-two characters eta can only contribute when chi=eta, with a=1 and coefficient (-1)^j D. Their full contribution to the inversion is

    s D/n * sum_{eta of exact order 2} eta(-x-u)
      = s D/n * (q I(u)-1).

Indeed the characters of order dividing two form the dual of G/2G, which has size q; orthogonality gives q on 2G and zero off it. Since x+u lies in 2G exactly when u lies in x+2G, the indicator is correct. Every other eta of order e>=3 contributes a term for each eligible a from 1 to min(k,e-1); each has magnitude W(e,a) before division by n. Different a yield distinct chi in <eta>. All phases have modulus one, so the pointwise absolute error after inversion is <=E/n. The formula is real by conjugate symmetry, and subtracting two points yields (1). When both classes occur, the leading term has range qD/n and can be evaluated at any pair of representatives. The stated range and sign conclusions follow. A non-elementary-binary even group has |2G|>=2 and q>=2; hence both classes meet U for every x. Elementary binary groups have no eta of order>=3.

For (2), when e>=3 and n/e>=2, the binomial top n/e-2 is <=A and bottom <=u0. Since 2u0<=A+1 from k<=N-1, the binomial coefficients in row A do not decrease up to u0 (including the equal middle pair). The primitive order e=n, if present, contributes at most one per eligible a, also <=C(A,u0). There are at most n-1 nontrivial eta, each with <=k terms. Vandermonde for (N-2)=A+B and j=u0+v0 gives the second inequality, with nonnegative v0 and v0<=B. More explicitly, k<=N-1 implies 6v0<=N+4, so v0<=B since B>=N/3 for N>=4; alternatively check n=8 directly. The floor bounds also give 6v0+12>=k and, for N>=18, 3v0<=2B. Thus for n large enough (depending only on epsilon), v0>=epsilon*n/6-2>=1 and B/v0>=3/2. From the elementary product C(B,v0)=prod_{i=0}^{v0-1}(B-i)/(v0-i)>=(B/v0)^v0 we obtain the claimed error estimate. Since q>=2, division by qD yields the uniform relative error in the replication range, not a relative estimate for the mean replication. This completes the proof.

## Verification and interpretation

The exact floor relations used above are kernel-checked in [CyclicSingletons33.lean](../sims/CyclicSingletons33.lean) (Lean 4.36.0-rc2, only standard axioms); the character-sum and binomial proof is analytic. Formula (1) makes no assumptions about x, cyclicity, the exponent, or nonemptiness. It is valid even when E is too large to give a sign conclusion. The exponentially small relative error holds in the central-size regime; it does not assert such an error for fixed small k.

This explains the mechanism behind the large-order even singleton exclusion: the order-two contribution separates one coset of 2G from all others, rather than a merely existential unequal incidence. The prior A83 proof compares selected Fourier moments and handles small sizes by matching/torsion geometry; the new pointwise estimate is complementary. No further original question or external novelty claim is made for this quantitative theorem.
