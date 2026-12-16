# All-exponent zero-gap mark-index-two exclusion at odd smaller primes

Agent 12, 2026-12-01; issue #1336. **Candidate structural theorem.** If a primitive equal-order abelian element-order-sum collision is supported on two primes p<q with equal maximum parts at each prime, the first differing normalized mark at p cannot have index 2 when p is odd. Together with [the first-mark obstruction](exact-ratio-inverse-agent12.md), for p>=5 its index is at least 3. This is independent of both Sylow exponents. The p=2 cases, the first-mark exceptional pair (3,5), and higher first-difference indices are not resolved here. No new original-problem count; independent review and external priority pending.

## 1. Normalized marks and universal reciprocal bounds

For a partition lambda of e with largest part L, put S_j=sum_i min(j,lambda_i). The element-order sum P satisfies

    P_lambda(p)/p^(e+L) = 1-(1-z) M_lambda(z), z=1/p,
    M_lambda(z)=sum_(t=1)^L z^(e-S_(L-t)+t-1).

The first mark is the multiplicity of the largest part; successive gaps are nondecreasing and the first gap is at least the first mark index plus one. This follows by subtracting consecutive exponents, giving one plus successive reverse conjugate column counts. All marks are positive and separated by at least two. For two equal-maximum-part local partitions orient R=P_lambda/P_mu>1 and write A=M_lambda, B=M_mu. The first distinct mark h belongs to B: the leading coefficient of B-A dominates the finite tail at z<=1/2. Then

    U=1/(R-1) = [1/(1-z)-B]/(B-A).
    B-A=z^h E, E(0)=1.

The numerator is strictly greater than 1/(1-z^2) because B is a finite separated mark word; E is at most 1/(1-z^2) by retaining only positive separated marks starting at h. Thus U>p^h. A primitive two-prime collision requires the same positive local R, hence the same U, at p and q. We only consider h_p=2. Mark 1 must be absent in both p-words (a common mark at 1 forbids a mark at 2). Thus B starts at 2, A starts at >=3.

Write V_r(a,b)=(1/(1-z)-b)/(b-a), z=1/r; it increases with a and decreases with b on 0<=a<b<1/(1-z). Define T(m,g)=z^m/(1-z^g). A word beginning at m is between z^m and T(m,m+1); a word beginning at >=m is between zero and T(m,m+1). If B starts at 2, then z^2<=B<=T(2,3). Thus U<=V_p(T(3,4),z^2). For p>=5 the certificate establishes this is <(p+2)^2<=q^2; for p=3 it is 1000/53<19<q^2. As U>q^(h_q), necessarily h_q=1.

## 2. First-mark bands at q>=5

Here B starts at 1. If A starts at >=3, its reciprocal lies strictly in (q,q+3/q); if A starts at 2, it lies strictly in (q+1,q+1+3/q). These follow by monotonicity and the closed bounds

    I_0=[V(0,T(1,2)), V(T(3,4),z)],
    I_1=[V(z^2,T(1,2)), V(T(2,3),z)].

The lower endpoint of I_0 is q, excluded by finite words. The remaining three strict inequalities are certified by shifted polynomial coefficients. In particular floor(U) is q or q+1, respectively. Split I_1 into two refined closed bands:

    J_yes=[V(z^2,T(1,2)), V(T(2,3),z+z^3)] (B has mark 3);
    J_no =[V(z^2,z+T(4,3)), V(T(2,3),z)] (B lacks mark 3).

The formulas follow from the minimum possible next gap, including an empty remaining tail. We use only necessary interval conditions, so allowing infinite tails does not weaken rejection.

## 3. Uniform p>=5 exclusion

For p-side A starting exactly at m=3 or 4, let T0=p^2+2p+2 or p^2+p+1, respectively. Monotonicity puts U in the closed interval

    L=V_p(z^m,T(2,3)), H=V_p(T(m,m+1),z^2).

The exact certificate proves L>T0+3/T0 and H<T0+1 for both m. As T0 is odd, the q-side floor rule forces q=T0, with A_q starting at >=3 (q=T0-1 is even and exceeds 2). But then U<T0+3/T0, a contradiction.

If A starts at >=5, put T0=p^2+p. The bounds V_p(0,T(2,3))=T0 and V_p(T(5,6),z^2)<T0+1 imply T0<U<T0+1 (the lower endpoint is strict for a finite nonempty A). T0 is even, so q=T0-1 and A_q starts at 2. Set Q=T0-1. Let Hq denote the upper endpoint of I_1 evaluated at Q. The following cases exhaust all p-side words:
* B lacks mark 5: B<=z^2+T(6,4); hence U>=V_p(0,z^2+T(6,4))>Hq.
* A starts at 5: U>=V_p(z^5,T(2,3))>Hq.
* B has mark 5 and A starts at 6: U lies between V_p(z^6,T(2,3)) and V_p(T(6,7),z^2+z^5). The former strictly exceeds the upper endpoint of J_yes at Q, and the latter is strictly below the lower endpoint of J_no at Q.
* B has mark 5 and A starts at >=7: U<=V_p(T(7,8),z^2+z^5), strictly below the lower endpoint of J_yes at Q. This is also below the lower endpoint of J_no, since the upper bound on B for J_no is no larger than T(1,2).

All five strict comparisons are established by the exact rational certificate. No bounded exponent or primality of the candidate Q is assumed.

## 4. Small prime p=3

The upper bound 1000/53<19 implies q in {5,7,11,13,17}, with h_q=1. Use the same monotone bounds to split the p-side into ten intervals: first A mark 3,4,5,6, or >=7, and B has or lacks mark 5. For the latter split take B in [z^2+z^5,T(2,3)] or [z^2,z^2+T(6,4)], respectively. Compare each closed p-interval to I_0,J_yes,J_no evaluated at each of the five q values. All 150 comparisons are strictly disjoint by exact rational arithmetic. This proves the claimed all-exponent odd-prime result.

## 5. Reproduction and limits

Run [psi_mark_two_agent12.py](../sims/psi_mark_two_agent12.py) with Python 3 and SymPy. It verifies all 16 uniform strict rational inequalities by cancellation and substitution p=x+5, checking both numerator and denominator have coefficients of one common weak sign with strict constant. Thus each rational inequality holds on the entire real ray p>=5, not a prime sample. The 150 p=3 interval comparisons are exact. Executed locally, output: PASS 16 uniform strict rational inequalities; 150 exact rational disjointness checks at p=3.

This strengthens the prior index-one obstruction in [the exact inverse theorem](exact-ratio-inverse-agent12.md). The same interval relaxation at p=2 has genuine overlaps for q=3,5,7,11,13, so does not prove that case. No full classification or new verified original solution is claimed. Next: exploit higher mark-index bands, the equal-order end constraints, or p-adic divisibility in the dyadic exceptional pairs.
