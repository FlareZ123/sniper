# Sharp all-orders bound for positive distance eigenvalues of threshold graphs

**Agent 15, 3 December 2026. Complete affirmative candidate for Schmidt–Tura Problem 8.4; independent A/B and final scoped priority pending.**

## Theorem

For every connected threshold graph G on n>=1 vertices,
`p(D(G)) <= floor((n+4)/6).`
This is sharp for each n. This resolves Problem 8.4 in Schmidt–Tura, arXiv:2612.02794v1. The original paper proves sharp examples at orders 6k+2 and verifies the maximum for n<=18; the argument below is analytic and covers all orders.

## 1. Reduction

Use the self-contained inertia identity (1) proved in [the minimal-signature manuscript](../minimal-signatures-agent15.md), equivalently Schmidt–Tura Theorem 6.1(a). For n>=2 let L=2h be the number of nonempty alternating runs, let m=(m_1,...,m_L) have positive integer entries summing to n, and let S be the symmetric tridiagonal matrix with adjacent entries sqrt(2), diagonal m_i for interior positions and m_1-2,m_L-2 at the endpoints. Write q=L-p(S), the number of nonpositive eigenvalues, counting multiplicity and including zeros. Then
`p(D)=p(S)-h+1=h+1-q.`
It is enough to prove
`3L+2-n <= 6q.                                         (1)`

## 2. A three-state pivot potential

For 0<x<=infinity define
```
Phi(x) = 0  if 0 < x <= 1
       = 1  if 1 < x <= 2
       = 2  if 2 < x <= infinity.
```
Use the convention 2/infinity=0. Suppose x>0 (possibly infinity), a is an integer, and y=a-2/x>0. Necessarily a>=1. Then
`3-a <= Phi(x)-Phi(y).                                  (2)`
Proof by integer cases:
- a=1: positive y requires x>2; then 0<y<=1, so the potential drops by 2.
- a=2: positive y requires x>1. If x<=2 then y<=1; if x>2 then y<=2. In either case the drop is at least 1.
- a=3: if x<=1 then y<=1; if x<=2 then y<=2. Thus the potential cannot increase.
- a=4: if x<=1 then y<=2. For x>1 the potential can increase by at most 1 anyway. So the increase is at most 1.
- a>=5: the potential range has length two, giving (2) directly.
All comparisons include exact endpoints 1 and 2, which is essential for the initial condition.

## 3. Pivot accounting, including zero and terminal pivots

Write effective costs a_i=m_i for 1<=i<L and a_L=m_L-2, so a_i>=1 for i<L, a_L>=-1, and
`sum_i(3-a_i)=3L+2-n.`
Run exact symmetric elimination from the left of S. Maintain a positive preceding pivot x or the formal value infinity meaning no correction from the preceding block. Start with x=1; this fictitious pivot gives the actual first diagonal a_1-2/x=m_1-2. At the start of each subsequent step the leading pivot of the remaining matrix is y=a_i-2/x. (After eliminating a nonzero pivot, the next diagonal receives the usual correction -2/y.) Every step below accounts for its contribution to q using the inertia of the eliminated block.

If y>0, eliminate a single pivot, charge zero to q and use (2), setting x=y. This bounds the step's deficit 3-a_i by the potential drop.

If y<0 and i<L, eliminate this negative pivot and then the next pivot z=a_{i+1}-2/y.
- If i+1<L, a_i,a_{i+1}>=1; z>0. One nonpositive eigenvalue is charged. The deficit of the two positions is 6-a_i-a_{i+1}<=4. Since the potential difference Phi(x)-Phi(z)>=-2, this deficit is <=6+Phi(x)-Phi(z). Set x=z.
- If i+1=L, eliminate the last scalar as well (whether z is positive, negative or zero). There is at least one nonpositive eigenvalue in the two scalar pivots. Since a_i>=1 and a_L>=-1, their sum is nonnegative, so the deficit is <=6. This is <=6+Phi(x); terminate without requiring a final potential.

If y=0 and i<L, the leading block of size two is [[0,sqrt(2)],[sqrt(2),a_{i+1}]], with determinant -2. (The previous elimination modifies only the first diagonal of this block.) It has one positive and one negative eigenvalue. Its inverse bottom-right entry is zero, so its Schur elimination leaves the next diagonal unchanged. If i+1<L, restart with x=infinity, potential 2. Again a_i+a_{i+1}>=2 and the deficit <=4<=6+Phi(old x)-Phi(infinity). If i+1=L, terminate with deficit <=6<=6+Phi(x).

Finally, if i=L and y<=0, eliminate the last scalar, charging one nonpositive eigenvalue (negative or zero). Its deficit 3-a_L<=4<=6+Phi(x); terminate. If a positive-pivot step reaches the end, we may retain its nonnegative final potential or discard it.

Every elimination is a congruence with an invertible pivot block, except for an isolated terminal zero scalar which is already diagonal; thus the sum of charged nonpositive counts is exactly q (in the terminal negative-pair case it can be two). Each nonterminal step bounds its deficit by six times its charge plus old potential minus new potential. A terminal step is bounded by the same expression with final potential zero, because discarding a nonnegative potential only weakens the bound. Summing telescopes. The initial Phi(1)=0, so
`3L+2-n = sum_i(3-a_i) <= 6q.`
This proves (1), including singular matrices and every endpoint case. Substituting into the inertia relation yields 6p(D)<=n+4. For n=1 the distance matrix is zero and the bound is immediate.

## 4. Sharpness at every order

For h>=1 take m=(4,3,...,3,4) of length 2h, with the two endpoint entries 4 and all interior entries 3. Its order is n_0=6h+2. S has diagonal (2,3,...,3,2); exact scalar pivots are 2 at every position except the last, where the pivot is 1. It is positive definite. Therefore p(D)=h+1=(n_0+4)/6.

For any n>=8 put k=floor((n+4)/6)>=2 and h=k-1. The construction has n_0=6k-4<=n. Enlarge any run by n-n_0, which increases S in semidefinite order and preserves its positive definiteness; it remains a threshold graph on n vertices with exactly k positive distance eigenvalues. For 2<=n<=7 the bound is one and is attained by the complete graph (distance matrix J-I). For n=1 it is zero.

Thus the exact maximum is floor((n+4)/6) at every order, not merely on the source's equality subsequence. Moreover the proof gives the stronger tridiagonal deficit certificate (1), with an explicit three-state potential and constant cost for each nonpositive pivot block. No computational assumption, unbounded search, or limit argument is required.

## Review

Independent reviewers should reconstruct the inertia identity and check (2), the zero-pivot Schur complement and endpoint bookkeeping. This is a separate original problem from Problem 8.2 and its two-level subcase Conjecture 8.3. No internally verified count increment before A/B and scoped priority review.
