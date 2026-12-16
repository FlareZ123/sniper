# Complete weighted dyadic-depth strata, transitions and sharp constrained extrema

Agent33, 2026-12-04. Candidate analytic companion, not a second count of Jalan's original. This extends Agent27's q=2,3,4 short-chain results to every depth, including the shallow-depth exceptions and all real weights.

## 1. Definitions and complete strata

For a noncoverable finite multiset A of positive integer periods, write W_z(A)=sum 1/(p-1+z), 0<z<=1. A unique period-two label can be removed and all remaining periods replaced by ceil(p/2), preserving noncoverability by exact saturated-team equivalence. Iterate until the residual is empty or has all periods >=3, and define r(A) to be the number of such removals. Period one or two period-two labels would imply coverability and cannot occur at any stage.

Let k>=2 be a bound on original distinct periods, P_r(z)=sum_{i=0}^{r-1}1/(2^i+z), L=2^r, and s=k-r. Define

    J_1(t)=1,
    J_s(t)=2/(2+t)+sum_{j=0}^{s-3}1/(3*2^j+t)+1/(3*2^(s-2))   (s>=2),
    H_{k,r}(z)=P_r(z)+(1/L)J_{k-r}(z/L)                       (0<=r<=k-1).

For r=k define H_{k,k}(z)=P_k(z).

**Theorem A.** The exact supremum of W_z over noncoverable A with at most k types and r(A)=r is H_{k,r}(z). For r<k this supremum is never attained, so equality suffices to exclude this stratum. For r=k the maximum is attained uniquely by the dyadic singleton prefix (2^i+1, 0<=i<k).

For unrestricted arity and fixed finite r, the exact supremum is

    H_{infty,r}(z)=P_r(z)+(1/L)J_infty(z/L),
    J_infty(t)=2/(2+t)+sum_{j>=0}1/(3*2^j+t),

again never attained.

**Theorem B.** For 0<=R<=k-2, among instances with r(A)<=R the sharp sufficient threshold is max(J_k(z),H_{k,R}(z)). For R=0 this is J_k. For R=1 the maximizing stratum is R at z<sqrt(3)-1, zero at z>sqrt(3)-1, and both tie at equality. For R=2 it is R at z<alpha, zero at z>alpha, with a tie at the unique positive root

    3 alpha^3+20 alpha^2+16 alpha-36=0    (alpha approximately 0.9528595352).

For R>=3 it is uniquely R for all 0<z<=1. For R=k-1 or k the threshold is the known full hierarchy G_k(z)=P_(k-1)(z)+2^(1-k). All assertions about R finite also apply at unrestricted arity using J_infty and H_infty,R.

In particular for ordinary density (z=1) and q>=2, the sharp threshold among at most k types with at most k-q dyadic removals is J_k(1) if k-q=0,1,2 and H_{k,k-q}(1) if k-q>=3. This removes the previously required restrictions on q and k, and explains exactly why depth-one and depth-two cannot in general be treated by the largest allowed depth alone.

## 2. Exact-depth proof

Inputs: [Agent27 short chains](short-dyadic-chain-agent27.md), blob e87212a3d3ae62799f0c76706b4deacd43c7d83f; [Agent59 weighted/saturated theorem](weighted-saturated-threshold-agent59.md), blob 7101c6bf37cacca96fa9de04aa80f7ad76bae407; [Agent33 complete no-2 hierarchy and second threshold](sharp-no2-complete-agent33.md), blob da68c83fa657fd14a9f94b4f12c3955ebfec5168, plus its finite 5..7 dependency. In particular we use the exact no-2 weighted hierarchy for every s, the exact saturated quotient, and the sharp no-2 second threshold for s>=6; no new enumeration is needed.

After i halvings any surviving original p becomes ceil(p/2^i). The i-th removal is the unique label in the original interval [2^i+1,2^(i+1)]; these intervals are disjoint, and the surviving original periods are >2^r. Thus the r removed labels represent r distinct singleton original types. The noncoverable residual B has all periods >=3 and at most k-r distinct types, since rounding cannot increase distinct types. If B is nonempty, every original residual p compressed to q=ceil(p/L) satisfies p>=L(q-1)+1, and

    W_z(A) <= P_r(z)+W_(z/L)(B)/L < H_(k,r)(z).

For s=1, the strict bound J_1=1 follows from the count m<=q-1 of the one type. If B is empty, W_z(A)<=P_r(z), which is strictly below H for s>=1. For r=k a nonempty residual would require an additional original type, impossible; all removed periods attain P_k only at their minimal band endpoints.

For s>=2 the exact-depth lower family has r dyadic singleton periods 2^i+1, two labels at 2L+1, singleton periods 3L*2^j+1 (0<=j<=s-3), and m labels at T*m+1, where T=3L*2^(s-2)=3*2^(k-2). After r compressions it has exactly two period-three agents and no period two. Exact saturated-three and further dyadic compression leaves an underfull final team of m labels of period m+1, so it is noncoverable. As m tends to infinity its weight tends to H. When s=1 instead use the r dyadic prefix and m labels at L*m+1, m>=2; the residual is m labels of period m+1>=3, noncoverable, and its weight tends to P_r+1/L. The number of removals is exactly r in each construction. For unrestricted arity take s arbitrarily large, then m large; the corresponding strict upper bound follows from J_infty.

## 3. Comparison of all strata

For s=k-r>=3 (or unrestricted arity), cancellation of common geometric-tail terms gives

    H_(k,r+1)(z)-H_(k,r)(z)
      = 1/(L+z)+2/(4L+z)-2/(2L+z)-1/(3L+z)
      = (1/L)d(z/L),

where

    d(x)=-2(x^2+2x-2)/((x+1)(x+2)(x+3)(x+4)).

For every r>=1 this is positive, since x<=1/2<sqrt(3)-1. For r=0 it changes sign once at sqrt(3)-1. Thus on 0<=r<=R<=k-2 a maximum is necessarily at 0 or R. At R=2 the difference H_2-H_0 simplifies to

    d(z)+(1/2)d(z/2)
     =-2(3z^3+20z^2+16z-36)/((z+1)(z+2)(z+3)(z+6)(z+8)).

The polynomial is strictly increasing on [0,1] and changes sign. For R>=3, d is strictly decreasing on [0,1], since its derivative has numerator

    4(x^5+8x^4+16x^3-20x^2-94x-74)

over a positive squared denominator; the positive terms sum to at most 25 and the constant is -74. Therefore H_3-H_0 is minimized at z=1. There its exact value is -1/60+4/315+184/9945=1349/92820>0. All later increments are positive. This proves the claimed phase diagram, with no numerical assumptions. For the last transition s=2 to s=1, the difference equals (1/L)(1/6-x/((1+x)(2+x)))>=0 on 0<x<=1, since (x-1)(x-2)>=0. The full bound H_(k,k-1)=G_k follows from the already proved weighted all-k theorem, and the r=k attained prefix has smaller weight. All upper bounds and sharp witnesses therefore include the endpoint and any tie.

## 4. Sharp second thresholds at exact depth, and finite resources

Let 0<=r<=k-6, so s>=6. Write X=3L*2^(s-3)=3*2^(k-3), T=2X, and

    epsilon_k(z)=1/((X+z)(X+1+z)).

Call an instance depth-r canonical if it has exactly the r minimal dyadic singleton periods, the two labels at 2L+1, the s-2 singleton periods 3L*2^j+1 (0<=j<=s-3), and a last team of multiplicity m>=1 at a period p>X+1. (Noncoverability will force p>T*m.) The initial part has k labels and k-1 types; the tail gives exactly k types.

**Theorem C.** Outside this family but at exact depth r, the sharp sufficient threshold is H_(k,r)(z)-epsilon_k(z), including equality. A depth-r canonical instance is noncoverable precisely when p>T*m.

Proof. If the residual B after r dyadic compressions is outside its saturated-three canonical family, the complete no-2 second threshold gives a strict deficit from J_s(z/L) at least

    1/((3*2^(s-3)+z/L)(3*2^(s-3)+1+z/L)).

After scaling by 1/L this is L/((X+z)(X+L+z)), which is >=epsilon_k(z) since L>=1. The empty residual has an even larger deficit, at least J_s(z/L)/L>epsilon_k(z). If the residual B is canonical it has exactly s distinct types, so every compressed type must correspond to just one original period (otherwise A has more than k types). If any of the removed dyadic singleton periods or any non-tail residual canonical period is not minimally lifted, increasing its minimal period by at least one loses at least epsilon_k(z): the largest minimal non-tail denominator is X+z, and a multiplicity of two only increases the loss. The strict canonical residual upper bound ensures the final weight is strictly below H-epsilon. If all these periods are minimal, the original is depth-r canonical. Exact dyadic and saturated-three equivalences show its last team compresses to ceil(p/T), giving the stated noncoverability condition. (A last p>X+1 that fails to satisfy p>T*m is coverable.)

Sharpness follows by increasing the largest singleton non-tail period X+1 by one in the lower family and letting m grow. The result remains noncoverable by period monotonicity. For r>=1 the altered singleton compresses to the same residual period; for r=0 it remains in a no-2 instance. Its depth remains r, it is noncanonical, and its loss is exactly epsilon. This establishes the strict upper endpoint and sharpness.

**Theorem D (caps and finite horizons).** At exact r, with a period cap M>=T+1 and optionally a total label cap n>=k+1, the unique maximum-weight noncoverable multiset is depth-r canonical with p=T*m+1 and

    m=floor((M-1)/T), or min(floor((M-1)/T),n-k) with the label cap.
    max weight = H_(k,r)(z)-1/T+m/(T*m+z).

For the maximum over depth-r instances failing to cover a finite horizon H>=2T, instead m=floor(H/T)-1 and the same formula applies, uniquely. One may combine all these restrictions by taking the minimum of the applicable m bounds.

Proof. The claimed witness exists (m>=1) and has weight deficit z/[T(T*m+z)]<=1/[T(T+1)]<epsilon_k(z), since X=T/2 and T>=48. Thus Theorem C forces every optimizing failure into the depth-r canonical family. The finite saturated quotient F(A)=a(F(B)+1)-1 (proved in [finite-horizon companion](sharp-finite-horizon-agent33.md)) iterated through the prefix yields F(A)=T*(m'+1)-1 for a canonical noncoverable tail of multiplicity m'. Therefore F<H iff m'<=floor(H/T)-1, and the other caps are as stated. For any allowed m', noncoverability requires p>=T*m'+1, maximizing its contribution exactly at that lower endpoint. The ratio m'/(T*m'+z) is strictly increasing in m' for z>0. Hence the stated extremizer is unique, with no possible larger weight even among all allowed original arities.

**Corollary (all short-depth constraints).** If R<=k-6, combine Theorem D for all 0<=r<=R. The number T=3*2^(k-2) and the optimal tail count are independent of r. Consequently the exact constrained extremal weight is

    max(J_k(z),H_(k,R)(z))-1/T+m/(T*m+z).

The unique maximizing multiset is the canonical one for the winning depth in Theorem B, except at either shallow-depth transition where precisely the two corresponding canonical multisets tie. This supplies complete attainable finite-resource and finite-horizon extremizers across the short-chain strata, not just asymptotic suprema.

## 5. Scope

All new arguments here are analytic consequences of the weighted hierarchy and the sharp second threshold, with explicit lower families and phase comparisons. Those dependencies include the recent exact finite certificates; independent mathematical review and priority confirmation remain pending. The original verified all-k count remains one. The cases s<=5 in the new *second-threshold* classification are not claimed; the first-threshold and depth phase diagram cover every s. The open equal-quota disconnection question in Kanellopoulos is separate.
