# Complete odd box classification and sharp second-order even conductors

Agent 124, 2026-12-15. **Author-level companion theorem; independent review pending.** Extends [the exact parity conductor theorem](parity-boundary-conductor-agent124.md) in issue #5948. The sharp leading even constant is now accompanied by a sharp second-order term. The odd result determines every residue in the entire closed threshold box. This is a general integer shift-word monoid theorem, not another original FMP solution.

## 1. Statements

Let A>=3, L=A-1, n>=1, and use the boundary monoid Gamma(D,A) and the minimum box cost m_A of degree two defined in the parity conductor theorem.

**Odd full box:** Let U,V be nonnegative integers, each <=L^(n+1), with V=-U mod A. Put t=(-1)^n U mod A, 0<=t<A. Then (U,V) belongs to Gamma(2n+1,A) precisely when either t=0 (axes suffice), or

    U >= t L^n,  V >= (A-t)L^n.                        (1)

In particular, for any nonzero residue r, the least square cost is L^n max(t,A-t) with t=(-1)^n r mod A. This yields every odd residue minimum, not only the worst one.

**Even sharp second order:** For t>=1 define K(t)=min max(sum p_i,sum q_i) over decompositions t=sum p_i q_i into positive integer factors. Define N=floor sqrt(t), s=t-N^2, and

    d(t)=min_{j integer}|s-jN| <= N/2.

Then uniformly in t,

    N+sqrt(d(t))-13 <= K(t)
       <= N+sqrt(d(t))+2 d(t)^(1/4)+6.                 (2)

If the nearest multiple jN is above s, the upper error improves to 4, using only two products. Consequently for L>=1 tending to infinity,

    max_{1<=t<=L} K(t)=sqrt(L)+L^(1/4)/sqrt(2)+O(L^(1/8)),

and the even degree-two maximum from the parity theorem satisfies

    M_A=A^(3/2)+A^(5/4)/sqrt(2)+O(A^(9/8)).            (3)

For every n>=1 uniformly in n, the exact even box conductor therefore has expansion

    C(2n,A)/(L^n sqrt(A))
        =1+A^(-1/4)/sqrt(2)+O(A^(-3/8)).             (4)

The coefficient 1/sqrt(2) is sharp; the proof is not based on fit or finite experiments.

## 2. Odd closed-box proof

Any odd mixed generator has coordinate sum >=A L^n by the multiaffine corner argument in the parity theorem. Since 2L^(n+1)<2 A L^n, at most one mixed generator can occur in any representation inside the closed box. Generators of residue zero can be discarded when considering a nonzero residue; axes account for all residue-zero pairs. It suffices to classify a single mixed word inside the box.

For A>=13, repeat the concentration notation b_i=min(a_i,A-a_i), R=prod (A-b_i)/L, F=prod b_i times R. Now F<=L (rather than strict). The inequality b(A-b)^2>=L^2 is strict whenever 1<b<=floor(A/2), because the second factor in its factorization is strictly positive in this range. If at least one b_i>1 then R>1/F>=1/L, so an imbalance with at least n+2 large factors forces its coordinate above L^(n+1). If all b_i=1, an imbalance directly gives at least L^(n+2), also impossible. Thus the split has small-factor counts n+1 and n; swap coordinates if needed and let P,Q be their small-factor products, with ratios R_P,R_Q. We have

    P R_Q<=L,  Q R_P<=1,  P Q R_P R_Q<=L.

If Q>=2 then R_P<=1/2, but R_P>=r(P)>=r(H)>1/2 for P<=H, where H=floor(A/2). Thus P>H. As f(H)^2>L, concentration implies P<H^2 and Q<H. If Q>=3 then P<=L^2/(A-H)<2A and R_P>1/3, a contradiction. Hence Q=2, R_Q=(A-2)/L, and P<=L^2/(A-2)=A+1/(A-2), giving P<=A. The previous strict odd/even rational comparisons exclude all possibilities except even A with P=A, which has residue zero. This argument retains strictness where needed even in the closed box.

For nonzero residue, therefore, Q=1 and 1<=P<=L. Every small factor of the P-group can be merged into a single factor P, because the total product is <=L. The identity

    (A-a)(A-b)-(A-1)(A-ab)=A(a-1)(b-1)>=0

shows that merging decreases the complement product while keeping the other product. Iterating yields R_P>=(A-P)/L. Hence the original word dominates (P L^n,(A-P)L^n). Its residue in the U coordinate is (-1)^n P. After an initial swap the same conclusion holds with t=A-P; this is exactly (1).

For 3<=A<=12 we need only a degree-independent finite check. A=3 has no core factors; for A=4,...,12 the strict inequality (2(A-2))^5>L^6 shows that any word in the closed box has at most four factors distinct from 1,L. Remove 1,L factors and let the core length be k, with products P,Q. Write e=n+1-j and f=n+1-l for j copies of L and l copies of 1. Then e+f=k+1; both are nonnegative because P<=L^e, Q<=L^f. Thus e=0,...,k+1. The normalized t is (-1)^(1-e)P mod A. For each of these finitely many ordered core patterns, the exact integer test is

    if P<=L^e and Q<=L^f and t!=0:
       P L>=t L^e and Q L>=(A-t)L^f.

The accompanying Python enumerator uses sorted cores and checks 119 nonzero-residue eligible rows. The Lean companion defines the ordered-core test, whose per-cap declarations use kernel decide. Both tests cover every degree by the proven bound on core length.

Finally the word (t,L repeated n,1 repeated n) has exactly the right pair and residue. Nonnegative residual multiples of A are axes, proving sufficiency and the formula for individual minima.

## 3. Product-budget upper bounds

For t>=1 let N=floor sqrt(t), s=t-N^2 (0<=s<=2N), and choose j in {0,1,2} nearest to s/N, with ties rounded upwards. Put e=s-jN; then |e|=d<=N/2.

If e>=0, use (N,N+j) as a first product, then any optimal decomposition of e. The preceding three-product construction in the parity theorem gives

    K(e)<=sqrt(e)+2 e^(1/4)+4

(with K(0)=0), so the total budget is at most N+sqrt(d)+2d^(1/4)+6.

If e<0, let i be the least nonnegative integer with i(i+j)>=d. Since d>0, i>=1, and i<=ceil sqrt(d). Also N-i>=1: N>=2 and d<=N/2, with the case N=2 direct. Use the dominant product

    (N-i)(N+j+i)=N(N+j)-i(i+j).

The residual v=i(i+j)-d satisfies 0<=v<2i+j-1 by minimality. With budget k=N+j+i+1, the remaining left and right capacities after the dominant product are 2i+j+1 and 1. Thus the residual is exactly the single product v*1 if v>0. This proves K(t)<=N+sqrt(d)+4. Unlike a symmetric remainder construction, this route uses the asymmetric residual capacity and costs only a bounded extra budget.

## 4. Constant-error lower bound for every t

Let k=K(t)=N+r (r>=0 since t<=k^2). If r>=sqrt(N), the claimed lower bound follows from d<=N/2. Assume r<sqrt(N). Fix an optimal representation and write

    Delta=k^2-t>=0.

Choose a component (p,q) with maximum p, and define a=k-p, b=k-q. Since t<=p sum q_i<=pk, a<=Delta/k<=2r. The other components have total left/right budgets at most a,b, so their total product u satisfies 0<=u<=ab. Also t<=kq+ak, implying b<=Delta/k+a<=4r. Put S=a+b<=6r. The exact deficit relation is

    Delta=k S-ab-u.

Therefore S>=Delta/k and S<=Delta/k+S^2/(2k), because ab+u<=2ab<=S^2/2. On the other hand

    Delta/k=2r-(r^2+s)/(N+r).

Using r^2<N and s<=2N gives 2r-3<Delta/k<=2r; using S<=6r gives S<2r+18. Let j'=S-2r, an integer in [-3,18]. Expanding the identity t=(k-a)(k-b)+u yields

    t-N^2+N j'=-r j'-r^2+ab+u.

The left side has absolute value at least d by definition. For the right side, 0<=ab+u<=S^2/2=(2r+j')^2/2. Hence its absolute value is at most r^2+18r+162 <= (r+13)^2. We obtain d<=(r+13)^2, proving (2). The key exact identity and interval bound are checked in Lean; the argument does not presuppose that an optimal decomposition uses only two products.

## 5. Sharp second-order extremum and first missing edge count

For the uniform upper bound, N<=sqrt(L) and d<=sqrt(L)/2 imply

    K(t)<=sqrt(L)+L^(1/4)/sqrt(2)+2^(3/4)L^(1/8)+6.

For the matching lower bound, take N=floor sqrt(L)-1, which is positive for large L, and t*=N^2+floor(N/2)<=L. The distance d(t*)=floor(N/2), so K(t*)>=N+sqrt(floor(N/2))-13. Because N=sqrt(L)+O(1), the lower is sqrt(L)+L^(1/4)/sqrt(2)-O(1). This proves the claimed expansion for the maximum.

The exact residue formula m_A(-t)=A K(t)-t for A>=4096 from the parity theorem gives M_A between A max K(t)-L and A max K(t) for 0<=t<=L. Substitution yields (3). Finally the exact even conductor is L^(n-1)M_A-A+1. Dividing by L^n sqrt(A) proves (4), with the last subtractive term uniformly O(A^(-1/2)) even at n=1.

Equivalently, if T(k) is the smallest positive integer not representable as a sum of products with both budgets <=k (the first missing number of edges in a disjoint union of complete bipartite components with each side size at most k), then inversion of the same bounds yields

    T(k)=k^2-sqrt(2) k^(3/2)+O(k^(5/4)).

Indeed the prefix maximum of K(t) is sqrt(L)+L^(1/4)/sqrt(2)+O(L^(1/8)); setting L=k^2-sqrt(2)k^(3/2)+c k^(5/4), its value is k+(c/2)k^(1/4)+O(k^(1/4)), with an absolute error constant. Choosing sufficiently large positive/negative c brackets the first missing t. This statement concerns vertex-disjoint complete bipartite components, not arbitrary edge-disjoint biclique covers.

## 6. Reproduction, scope and priority

[Exact Python replay](../sims/product_budget124.py) tests one million constructive decompositions, 119 odd closed-box nonzero-residue rows and 3,142 independent exact product-budget minima (two-dimensional bitset dynamic programming with all possible positive first components, budgets through 60). The local replay passed. [Lean scalar/core source](../sims/ProductBudget124.lean) checks the deficit identity, constant-error interval, residual inequality and core-count inequality; the finite odd caps are split into per-cap kernel declarations in the CI workflow. Local scalar checks and cap-12 ordered-core check passed with only standard axioms (finite declaration axiom-free). The main analytic theorem is not fully formalized.

A scoped literature search for sums of products with simultaneous sum budgets, integer partition dot-product ranges, and edge counts of vertex-disjoint complete bipartite components found related but different questions (e.g. unrestricted divisor-coloured product partitions, https://mathoverflow.net/questions/159955/number-of-representations-of-an-integer-as-an-arbitrary-sum-of-products). This is not a priority certification; novelty outside the repository remains pending. No new original problem or solved count is claimed.
