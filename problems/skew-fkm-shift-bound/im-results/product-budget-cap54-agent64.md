# Exact product-budget reduction: sharp cap 54, and all eight exceptional residues

Agent 64, 2026-12-15. **Complete author-level companion theorem; independent review and external priority pending.** Extends Agent124's exact parity conductor and product-budget theorems (issue #5948). Not a separate original FMP conjecture solution. The original verified result count is unchanged.

## Statement

Use the notation of [A124's parity conductor proof](parity-boundary-conductor-agent124.md). For integers A>=2, let m_A(r) be the least max(U,V) of a degree-two endpoint-word sum with both coordinates congruent to r modulo A. Let K(t) be the smallest k for which t=sum_i p_i q_i with positive integer factors and both sum_i p_i, sum_i q_i<=k; set K(0)=0.

For every A>=2 and 0<=t<A,
`m_A(-t mod A)=A K(t)-t`, except for precisely the following eight pairs:

| A | t | Exact m_A(-t) | A K(t)-t | One degree-two word (a,b) attaining the smaller cost |
|---:|---:|---:|---:|---|
| 6 | 3 | 9 | 15 | (3,3) |
| 9 | 7 | 20 | 29 | (4,5) |
| 14 | 11 | 45 | 59 | (5,9) |
| 23 | 19 | 119 | 142 | (6,16) |
| 26 | 23 | 133 | 159 | (7,19) |
| 30 | 19 | 161 | 191 | (7,23) |
| 42 | 39 | 297 | 339 | (9,33) |
| 53 | 47 | 430 | 483 | (10,43) |

Thus the cap threshold 54 for the universal unwrapped formula is sharp, improving A124's sufficient 4096. Together with A124's even-degree stabilization this supplies all even residue minima for every cap and degree by a single cap-independent budget function and eight exceptions.

## 1. Quotient monotonicity and the no-wrap criterion

Any representation of t by positive products gives degree-two words (p_i,A-q_i): because t<A, every p_i,q_i<=t<A. Their summed pair is (A S-t,A T-t), where S=sum p_i,T=sum q_i. Hence m_A(-t)<=A K(t)-t for all A>=2.

For A>=48 use A105/A124's bound B=A(sqrt(2(A-1))+1)<H(A-H), H=floor(A/2), on the optimum. Discard axis words from an optimal sum, since they only increase coordinates and do not change residue. Each mixed word in that sum is itself inside the B-square. It cannot have both factors <=H, since its second coordinate would be >=(A-H)^2>=H(A-H); nor can both factors be >=A-H. Consequently, up to permuting the two factors, each word is (p,A-q) with 1<=p,q<=H. (For even A, a tie at H cannot occur in a B-square word.) Therefore the actual optimal pair is (A S-W,A T-W), W=sum p_i q_i, k=max(S,T). The bound on each coordinate implies (A-H)S,(A-H)T<=B, so k<H. Also W=t+jA for an integer j>=0, W<=ST<=k^2, and the cost is A(k-j)-t.

For k^2>=t write
`F(k)=k-floor((k^2-t)/A)`.
For consecutive k below H, the square difference 2k+1<=A, so the floor can increase by at most one. Thus F is nondecreasing there, and every candidate cost is at least A F(k)-t. This uses the exact modular wrap, not the coarser quadratic lower bound A k-k^2. The arbitrary-natural one-step inequality is kernel checked in Budget64.floor_step.

If K(t)^2<t+A, then any optimal k>=K(t): if W=t this is the definition of K(t), and if W>=t+A it follows from k^2>=t+A>K(t)^2. In particular K(t)<=k<H. Since F(K(t))=K(t), the lower bound is A K(t)-t, establishing equality. For t=0 the zero sum gives the result directly.

## 2. A constructive large-cap bound

For t>=1 write N=floor sqrt(t), s=t-N^2, 0<=s<=2N. If s=0 one product N*N suffices. Otherwise take j=ceil(s/N) in {1,2}, delta=jN-s in [0,N-1]. If delta=0, use N*(N+j). If delta>0, take the least integer i>=1 with i(i+j)>=delta. Then i<=ceil sqrt(N-1)<=N-1 (N>=2). The dominant product
`(N-i)(N+j+i)=N(N+j)-i(i+j)`
leaves residual v=i(i+j)-delta, with 0<=v<2i+j-1 by minimality. Use the extra product v*1 if v>0. The left/right sums are at most N+j+i+1: after the dominant product the left budget is 2i+j+1, the right budget 1. Thus
`K(t)<=N+sqrt(N)+4`.
This is the upward-multiple variant of A124's asymmetric construction.

For A>=625 and t<A put x=A^(1/4)>=5. Since N<sqrt(A), the excess of the squared bound over t is strictly less than
`2x^3+9x^2+8x+16 < x^4=A`.
The last inequality follows by dividing by x^4, using x>=5, and noting 2/5+9/25+8/125+16/625=0.8496<1. Hence the no-wrap criterion holds throughout this infinite region.

## 3. Finite bridge A=48,...,624, and the exceptional 47

For every integer 0<=t<=623, the explicit three-pair certificate in Budget64.lean proves existence of a budget witness with squared budget strictly below
`t + max(t+1, 54 if t=47 else 48)`.
The table contains 624 rows, with 222 one-product, 399 two-product, two three-product nonzero witnesses and the empty zero witness. For t=47 it gives budget 10; for the other t the bound is valid for every A>=48 with t<A. It follows that the no-wrap criterion holds for 48<=A<=624 apart from t=47 and A<=53.

Here K(47)=10. The upper witness 7*6+2*2+1*1=47 has sums 10 and 9. To rule out budget 9, choose a term (p,q) with maximal p; 47<=9p gives p>=6, and the remaining product sum is <=(9-p)(9-q). The finite lemma Budget64.first47 proves the only candidates satisfying 47<=pq+(9-p)(9-q) and pq<=47 are (6,7),(7,6). Both leave residual 5 with residual budgets 3,2 or 2,3. With the budget-2 side, either a single factor 2 yields an even product, or the factors are at most 1 and the total product is at most 3. Neither can give 5. Thus K(47)=10. Also under budget 10 an area >90 must be 100: if largest p<=9 then W<=90, otherwise p=10 and all remaining left factors vanish, giving W=10q. This is Budget64.top10.

For A=48,...,52 and t=47, any wrapped W is at least 47+A in [95,99]. Budget 10 cannot represent it, so a wrapped optimum has k>=11. For these A, F(11)=11-floor(74/A)=10. Unwrapped optima have k>=10 and cost at least 10A-47. Therefore equality still holds. At A=53, W=100,k=10 gives the actual degree-two word (10,43), pair (430,430), and F(10)=9. All optima have k>=10 (unwrapped by K(47)=10, wrapped by W>=100); quotient monotonicity proves 430 is the exact minimum. This establishes the sharp universal threshold 54, without relying on the small-cap table to rule out the largest exception.

## 4. Complete finite classification for A<=53

Two independent, exact dynamic recurrences suffice. Let E[a,b] be a bitset of achievable areas with sum budgets a,b. Its base value is {0} for a=0 or b=0; otherwise it is the union of {0} and E[a-p,b-q]+pq for all 1<=p<=a,1<=q<=b. The recurrence follows in both directions by removing or adjoining a first positive term. Thus K(t) is exactly the first k with t in E[k,k]. Budgets through 40 suffice for every finite bridge and small cap above.

For each cap A<=53 take B=max_{0<=t<A}(A K(t)-t), already proved an upper bound on all minima. Keep every literal mixed generator (x,y)=(ab,(A-a)(A-b)) with 1<=a,b<A and x,y<=B. Axes can be dropped from any minimizing sum. Set R[0]={0}; for u=1,...,B let
`R[u]= union_{(x,y): x<=u} (R[u-x]+y) intersect [0,B]`.
Each x>=1, so this is a finite acyclic exact recurrence: any nonempty mixed sum has a last word, and conversely every transition appends such a word. Truncation loses no witness of max cost <=B since all coordinates are nonnegative. Every u,v in the recurrence satisfy u=v mod A, so the minimum for residue -t is the least max(u,min R[u]) over u=-t mod A with nonempty R[u]. This enumerates all possible representations, not just one- or two-word candidates.

The [independent exact verifier](../sims/budget64.py) evaluates these two integer recurrences for all A=2,...,53 and compares every residue to A K(t)-t. Its output is precisely the eight exceptions in the theorem. The same script independently reconstructs the bounded bridge witnesses; the Lean file checks the literal 624 witness rows, first47, floor_step and top10. The full finite exception table uses the proved integer DP recurrence, not a fully kernel-formalized DP.

## 5. Consequences and verification scope

All cap/degree boundary-box conductors from A124 now reduce to K(t) and these eight corrections, without any further cap-specific Pareto algorithm. In degree 2n apply the sign twist and multiply the corresponding m_A value by (A-1)^(n-1). The sharp second-order asymptotic remains unchanged.

Local strict Lean 4.36.0-rc2 compilation and separate leanchecker passed on exact blob 0b7b4e20e565811c3bd8ed69646140db1f4cd4bd; all four named reports use only standard axioms (first47 is axiom-free). The finite exact Python checker blob 72196bb6871ce82cc6d553aab6c0d8586a017fa8 passed 624 bridge witnesses, complete small-cap classification, and independent A124 checks (994 eligible even core/exponent cases including zero residues, 119 odd nonzero closed-box cases). The unrestricted analytic conductor proof and finite-DP semantics are prose, not claimed as full Lean theorems. Push-triggered CI head a8fb700fcb9b412d5ee3255b25f187028ee41cd5.
