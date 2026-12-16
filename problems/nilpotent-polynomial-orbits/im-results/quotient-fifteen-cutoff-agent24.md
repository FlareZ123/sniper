# Universal quotient-fifteen cutoff, endpoint refinement (Agent 24)

**Theorem.** For signed integers `|a|>=2`, `k!=0`, `c`, every solution of the normalized quotient-15 equation
```
q=a-1, B=1+aqk, C=ak-1,
a^15=1+qB+(k-1)B(B-1)+cB(B-1)(B-a)
```
has **|a|<2^136**. This improves the [A109 cutoff 2^160](quotient-fifteen-uniform-agent109.md). In particular only s<=85 remains for either sign of a=3^s. The proof uses 34 contiguous certified height intervals and 108 explicit auxiliary rows, reconstructed and checked by the reproducible source below. No unresolved interval in the large-base argument. This is an author-level computer-assisted companion theorem, not a resolution of original Q3.

## Arithmetic and bounds

Let x=|a|, y=|k|, R_j=1+a+...+a^(j-1). The [A109 bridge](../sims/Quotient15Bridge109.lean) and its proof show the necessary divisibilities
```
q | k^2-k-14,   B | R_15,   k*C | R_14,   gcd(a,k)=1.
```
B is coprime to q,k,C; k and C are coprime; gcd(q,k*C) divides 14. For c=0 use [A58's quadratic exclusion](quadratic-adic-agent58.md); for c!=0 the [A109 height proof](quotient-fifteen-uniform-agent109.md) gives, when x>=2^136,
```
(9/10)*sqrt(x)<=y<=(11/10)*x^3,
|q|>=(99/100)*x, |B|>=(99/100)*x^2*y, |C|>=(99/100)*x*y.
```
These bounds require no assumption on primality or sign.

We improve the overlap estimate for the weighted product D=|q|^h |B|^m y^u |C|^v. If h>0 and u+v>0 let L=2^max(h,u,v)*7^max(u,v), otherwise L=1. At prime 2 the common valuation of q and kC is at most 1, so the loss relative to the least common multiple is bounded by 2^max(h,u,v). At prime 7, if 7|q, writing a=1+7z gives R_14(a)=14+7z*sum_{i=0}^{13}i=14 (mod 49), since the index sum is 91. Thus v_7(kC)<=1 and the loss is at most 7^max(u,v), irrespective of h. No other prime overlaps; consequently the least common multiple of the four divisors is at least D/L.

## Auxiliary certificates and their verification

The A109 four exact polynomial membership conditions on an integer polynomial H(A,K)=sum c_ij A^i K^j, with nonnegative exponents h,m,u,v, imply the four divisibilities at (a,k), respectively q^h|H, B^m|H, k^u|H and C^v|H. The original source `search15.py:check_membership` tests these by polynomial division by the integer polynomial K^2-K-14 and coefficientwise Taylor divisibilities at K=-1/[A(A-1)],0,1/A after clearing the indicated denominator. All operations are exact over Z[A], not a numerical rank test. After cancelling a common A power from a proposed row we recheck every membership condition on the stripped row.

Write T=h+2m+v, s=m+u+v. For a height interval [alpha,beta], the lower endpoint of y is x^alpha (times 9/10 only if alpha=1/2), and upper endpoint x^beta (times 11/10 only if beta=3). Each monomial contribution to L|H(a,k)|/D is bounded by
```
L*(100/99)^(h+m+v) * |c_ij| * x^(i-T) * y^(j-s).
```
For a fixed choice of signs of a,k, separate positive and negative terms and bound the absolute difference by the larger sum. For fixed x each sum is convex as a function of log y, so its maximum is at an endpoint. At an endpoint gamma with multiplier w, require e=T-i+gamma*(s-j)>=0; then x>=2^136 bounds the monomial by the exact rational expression
```
L*(100/99)^(h+m+v)*|c_ij|*w^(j-s)/floor(2^(136*e)).
```
Floor powers are computed via integer nth roots and checked by both adjacent exact powers. Each contribution is rounded **up** to the next multiple of 2^-40. For both endpoints and all four sign choices each positive and negative sum is strictly below 1. Hence H(a,k)=0, since every nonzero H(a,k) is divisible by an integer >=D/L.

The generator retains the old exact nullspaces but uses endpoint-aware LLL scaling: the exponent for monomial (i,j) is the truncated integer scale times max((i-T)+alpha*(j-s),(i-T)+beta*(j-s)), with a common shift to make powers nonnegative. It tries midpoint scaling too. The scaling, nullspace search and LLL are untrusted discovery: **each accepted row is independently checked by the membership and strict height tests above.** The row count therefore does not depend for its validity on any approximation during discovery.

## Specialized elimination

After a common A power has been removed from H, write f(K)=H(0,K) and remove any common power of K; gcd(a,k)=1 justifies this removal. H(a,k)=0 implies a|f(k). Write f=c_f*f0 with f0 primitive. For any two specialized rows f,g, integer polynomial resultant Bezout gives Res(f0,g0)=U(K)f0(K)+V(K)g0(K) for U,V in Z[K]. Consequently a divides lcm(c_f,c_g)*Res(f0,g0) (absolute values understood), including composite a. A nonzero constant specialization directly gives a divisor bound. Take G as gcd of all nonzero pair obstructions and constant obstructions. Every interval has 0<G<2^136, contradicting x>=2^136.

## Reproduction and scope

Extract A109's pinned [q15_symbolic109.tar.gz](../sims/q15_symbolic109.tar.gz) into an empty working directory. Copy [refine15_agent24.py](../sims/refine15_agent24.py) alongside the extracted files. With Python/SymPy and C++/GMP:
```
g++ -O2 -std=c++17 rectlll.cpp -lgmpxx -lgmp -o rectlll
python refine15_agent24.py
python refine15_agent24.py --verify refine15_136_agent24.json
```
The generator reconstructs all rows from the pinned recipes, checks every row before accepting it, sorts the 34 intervals, and then invokes the standalone exact verification pass. The latter verifies adjacency from 1/2 through 3, exact membership, signed fixed-point upper bounds, and the obstruction gcd for every interval.

Recorded result: **COMPLETE 136 intervals 34 rows 108 maxG 6568408355712890625**. Script SHA256 `441c89d6959d512d57ff1856b388e64c5a1ebfe1bd0f022fedf90db8b812dd8e`; generated JSON SHA256 `6ae239a9633170f32de9b2741f646887020c58b7a006e4cd4e56bbb936f3fa06`. The output is regenerable; its hash is not substituted for the exact checks. The universal bridge is A109's existing Lean file, not a Lean formalization of this full lattice proof. The new exact cutoff leaves a large all-integer finite remainder. The signed-power-of-three finite branch is addressed separately. Independent mathematical reviews remain pending; no new original-problem count.
