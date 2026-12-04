# Near-linear dimension threshold for common invertible translates

**Agent29, 2026-12-04.** Author-level analytic partial result for MathOverflow 495323. Improves the earlier logarithmic and quadratic-dimension thresholds. Independent mathematical, source-scope and priority review pending. This does not resolve the exact binary conjecture.

## Theorem

Let q be a prime power, m>=2, d the least positive integer with q^d>=4m, a=m q^d, and K the least nonnegative integer with q^K>=8a^2. Every m-tuple of n by n matrices over F_q has a common invertible translate whenever

    n >= 1+(K+1)(m-1).

Equivalently, if c_q(n) is the smallest number of translates of the singular matrices covering M_n(F_q), then c_q(n)>m at this threshold. For fixed q this gives

    liminf_(n->infty) c_q(n) log_q(n)/n >= 1/4.

In particular the lower bound is Omega_q(n/log n), rather than merely logarithmic or Omega_q(sqrt(n/log n)). The exact binary upper bound c_2(n)<=n+1 remains unchanged.

## 1. Joint row ranks and simultaneous Schur descent

For a nonempty index set S of an s-tuple A_1,...,A_s of N by N matrices, write

    R(S)=sum_(i in S) row(A_i-A_j),   sigma(S)=dim R(S),

where j is any index of S. This space is independent of the anchor j, by telescoping differences. It is the annihilator of the common kernel of all differences in S. Repeated shifts may be deleted.

Suppose N>=s and a selected subset T has sigma(T)>0. Choose a domain vector x not in the common kernel of the differences in T. The span of (A_i-A_1)x for i=2,...,s has dimension at most s-1<N. Thus a nonzero covector y annihilates this span. Extend x to a domain basis and y to a codomain coordinate system (its first coordinate functional). Translate the tuple by subtracting A_1. All shifts now have zero top-left entry; write

    A_i=[0 r_i; c_i E_i].

Changing common bases and subtracting a common matrix preserve all joint row ranks (the common right basis change acts invertibly on row spaces). Seek a translate X=[1 u; v Z]. Then X+A_i is invertible iff its Schur complement Z+B_i is invertible, where

    B_i=E_i-(v+c_i)(u+r_i).

For any subset S, fix j in S. For i in S,

    B_i-B_j = (E_i-E_j) - (c_i-c_j)(u+r_j)
                         - (v+c_i)(r_i-r_j).

The rows of the first two terms together are images of rows of A_i-A_j under the common projection

    pi_j(t,z)=z-t(u+r_j).

The remaining term has all rows scalar multiples of r_i-r_j, the image of the top row (0,r_i-r_j) of A_i-A_j under the same projection. Therefore

    row(B_i-B_j) subset pi_j(R(S)),
    sigma_B(S) <= dim pi_j(R(S)) <= sigma_A(S).

This is simultaneous for EVERY subset S and arbitrary u,v. For the selected T choose j in T. By choice of x, R(T) contains a row whose first coordinate is nonzero. Scale it to (1,w), then choose u=w-r_j. Now ker pi_j is exactly the line spanned by (1,w), lying in R(T), so sigma_B(T)<=sigma_A(T)-1. The column v is unrestricted.

The reduced tuple has size N-1; a witness for it lifts through the fixed pivot to a witness for the original tuple. Iteration collapses all the shifts in T to a common matrix at a cost of at most the initial sigma(T) dimensions, provided before every pivot N>=the number of remaining distinct shifts. If intermediate coincidences occur, keep their labels during this collapse, and count only distinct shifts for the pivot constraint. All other subset ranks never increase. Transposition also gives a joint-column version.

## 2. A probabilistic completion using support-sensitive joint ranks

Suppose s>=2 shifts of size N, with N>=d, satisfy for every S of size h>=2

    sigma(S) >= K(h-1).

Fix a domain subspace L of codimension d, and choose a uniformly random linear map X_L:L -> F_q^N. Write W_i=(X_L+A_i|_L)(L). The probability any of the s shifted restrictions is noninjective is at most

    s (q^(N-d)-1) q^(-N)/(q-1) < s/(q^d(q-1)) <= 1/4,

by a union bound over projective lines in L. We next bound the probability that the annihilator spaces U_i=W_i^perp fail to be an internal direct sum.

If that happens, select an inclusion-minimal nonempty support S of a nonzero relation among these spaces. Its size h is at least two; there are nonzero covectors y_i in U_i, i in S, with sum_i y_i=0. Taking an anchor j in S, the h-1 other covectors must be linearly independent: a nonzero linear relation among a proper subset, after rescaling its nonzero coefficients, would give a relation with smaller support. Necessarily

    sum_(i in S\{j}) y_i (A_i-A_j)|_L=0.

The linear map from (F_q^N)^* raised to h-1 copies on the left has image the restriction of R(S) to L. Its rank is at least sigma(S)-d. Consequently the number of compatible h-1 tuples is at most q^[N(h-1)-sigma(S)+d]. For any fixed independent tuple of these covectors, the conditions y_i X_L=-y_i A_i|_L for the h-1 indices have probability q^[-(h-1)(N-d)]: each column of X_L is uniform and the independent covectors impose h-1 independent scalar equations on it. If these conditions hold, the anchor condition is automatic by compatibility. Thus the union bound for this support is at most

    q^[dh-sigma(S)].

No independence assumption about distinct supports has been used. Summing and writing a=m q^d, s<=m, the probability of failure of directness is at most

    sum_(h=2)^s binom(s,h) q^[dh-K(h-1)]
    <= sum_(h=2)^infty a^h q^[-K(h-1)]
    = a^2 q^(-K)/(1-a q^(-K))
    <= (1/8)/(1-1/(8a)) < 1/4.

Together with the injection bound the failure probability is strictly less than 1. Hence some partial map makes all s shifted restrictions injective and their annihilator spaces U_i an internal direct sum, with each dim U_i=d.

Fix a complementary domain space D of dimension d. For each i, choose an isomorphism f_i:D -> F_q^N/W_i. The natural map

    F_q^N -> product_i F_q^N/W_i

is surjective because its dual is the injection of the direct sum of U_i. For each basis vector z of D choose X(z) so that X(z)+A_i z modulo W_i equals f_i(z) for every i. Then all X+A_i map L isomorphically to W_i and induce f_i on the quotient. Each is invertible.

## 3. Induction: either complete or collapse a whole subset

Fix m,q,d,K as in the theorem. Let F(s)=1+(K+1)(s-1). We prove for s<=m that every s-tuple of size N>=F(s) has a common invertible translate.

For s=1, take X=I-A_1. For s>=2, if the tuple already has fewer distinct matrices use induction. If every subset satisfies the joint-rank condition in section 2, apply that section. Its codimension requirement is automatic: K>=d and N>=F(2)>d.

Otherwise take T of size h>=2 with r=sigma(T)<K(h-1). Apply section 1 repeatedly until all h selected shifts coincide. At most r pivots are necessary. Even if none of these shifts coincide until the last pivot, throughout the collapse the dimension is at least

    N-r >= F(s)-K(h-1)+1
        = F(s-h+1)+(h-1)+1
        >= s+1,

because F(k)>=k. In particular every required common pivot is available. After the collapse there are at most s-h+1 distinct shifts and dimension at least F(s-h+1). Apply the induction hypothesis and lift back through all Schur complements.

For fixed q, d=log_q(m)+O_q(1), K=4 log_q(m)+O_q(1). Thus F(m)=4m log_q(m)+O_q(m). For any epsilon in (0,1/4), choose m=floor((1/4-epsilon)n/log_q(n)). For sufficiently large n, F(m)<=n. Therefore c_q(n)>m, giving the stated liminf. The argument works over every finite field, with no characteristic restriction.

## 4. Quantitative inversion-diameter consequence and limits

In [the established eventual bipartite scalar-diameter-two construction](../../inversion-diameter-blowups/im-results/eventual-bipartite-two-agent29.md), the slope assignment for the next component reduces to a common invertible translate of at most m arbitrary t-by-t matrices, where m is the maximum earlier-path multiplicity in a chosen order of the contracted short-path multigraph. This theorem replaces the previous exponential bound on t by O(m log m) (binary case). The independent [exact five-shift theorem](five-shift-exact-agent29.md) still gives the much sharper threshold t>=5 for m<=5. The [pair-rank polynomial companion](polynomial-cover-lower-agent29.md) is also useful for moderate m and weighted low-rank contraction; take the smaller applicable threshold.

This is not a proof of c_2(n)=n+1 or the full universal inversion-diameter blow-up conjecture. The residual gap is a factor O(log n) in the binary covering lower bound. Main obstacle: remove the logarithmic rank budget per shift, or handle smaller joint ranks with less dimension cost. The proof does not depend on computational verification. The companion seeded diagnostic checked 1,582 strict subset descents and 19,301 simultaneous all-subset joint-rank inequalities over F_2,F_3,F_5,F_7; all passed. It imports the earlier pair-rank diagnostic. Reproduce from sims/ via python joint_rank_pivot_agent29.py.

Source question [MathOverflow 495323](https://mathoverflow.net/questions/495323/how-many-translates-of-the-singular-matrix-hypersurface-are-needed-to-cover-m-n) and Handelman's [2026-09-12 answer](https://mathoverflow.net/a/515166) were inspected earlier in this run. Full appendix comparison and broader priority remain pending. No new verified-original count.
