# Exact best nonpath tree at every order (Agent1)

**Status:** new rigorous computer-assisted companion theorem to the complete Dat–Kenter Question 3 extremizer classification. Independent review and scoped novelty assessment pending; no additional original-problem count. Uses the independent finite maximum/diameter certificates and the all-order path and radius-two classifications in this dossier.

## 1. Statement

Let F(T) denote the number of inclusion-minimal forts of a tree T, P_j the j-vertex path, M_j the unrestricted maximum, and N_j the maximum over nonpaths on j vertices (j>=4). Write H_j for the canonical radius-two tree with k=ceil((j-1)/5) branches, a=5k-(j-1) carrying three leaves and k-a carrying four. Its value is 3^a 4^(k-a)+3a+6(k-a). For j=22 use the exceptional branch sizes 4,4,4,5. Let B_j be the tree made of a vertex incident to four pendant edges and one pendant path of length j-5 (so for j>=7 its center has degree five and five leaves).

**Theorem.** The unique maximizer among nonpaths is:
* the star for 4<=j<=18;
* H_j for 19<=j<=81 and j=85,86 (with the stated exception at 22);
* B_j for j=82,83,84 and every j>=87.

In the last range N_j=4F(P_(j-5))+6. In particular 87 is the exact least permanent four-leaf-broom threshold for the nonpath maximum. This gives a sharp asymptotic stability result: N_j/M_j tends to 4/p^5=0.980489335013... (p^3=p+1). The asymptotic relative gap between the maximum and every nonpath is at least 1-4/p^5, attained by B_j. In the path-optimal range this identifies the exact runner-up (including its unique shape).

The cases 4..76,80,81 follow from the previously proved unrestricted classification. We prove all remaining cases below, using smaller finite certificates already independently executed (unrestricted and nonpath DP through 95, diameter>=5 maximum through 81).

## 2. Peripheral path-bush identity and bounds

For rooted profile (A,B,C,D), the total count is A+D. The child forest summary is (P,Q,S,E), starting (1,0,0,0), and adjoining a child with profile (a,b,c,d) gives (Pc,Qc+Pb,S+a,E+d+Sa); attaching the root gives (P+Q,P,S,E). A new root of degree one transforms (A,B,C,D) to (B+C,C,A,D). Thus counts for the trunk R and one/two unary extensions are A+D, B+C+D, A+C+D. For an endpoint-rooted path of length l in vertices the states (a_l,b_l,c_l) start (1,1,0) and update (b+c,c,a). D=0.

A tree with at least two branching vertices has a peripheral branching vertex: take a leaf of the minimal subtree connecting all branching vertices. Its incident components away from the remaining branching vertices are at least two paths. The peripheral bushes at distinct such leaves are disjoint, so choose one of size m<=n/2, including its branching vertex. Denote the path-arm lengths in vertices by L=(l_1,...,l_k), k>=2, m=1+sum l_i; let N=n-m be the size of the remaining rooted trunk. Summarize the path arms as (P,Q,S,E) above (each arm has d=0). The complete count is exactly

F(T)=S A+P B+(P+Q)C+D+E.

If S>=Q, it is at most (S-Q)M_N+P M_(N+1)+Q M_(N+2)+E, since the total D coefficient of this combination is S+P>=1. If S<Q, it is at most (P+Q-S)M_(N+1)+S M_(N+2)+E (B coefficient >=P, D coefficient P+Q>=1). These bounds also hold with the actual unary-extension counts in place of the unrestricted maxima. If these three counts are <=c p^(N+t) for t=0,1,2, then

F(T) <= c p^N Gamma + E,
Gamma=max(S+pP+hQ, sS+p(P+Q)),

where h=1/p, r=h^2, s=h^3=1-r=p^2-p.

The key sharper constants are:
* Except for the bush with four singleton arms, Gamma/p^m < 0.975.
* If m>=6, Gamma/p^m < 0.926; if m>=11, Gamma/p^m < 0.70.
* E/p^m < 9/4 for every bush.

Here is the finite-to-infinite justification. The normalized path vector (a_l,b_l,c_l,1)/p^l is componentwise dominated by a convex combination of the first three normalized vectors of any tail of arm lengths containing l: J^3=J+I for J(a,b,c)=(b+c,c,a), hence the first three coordinates have normalized recurrence x_(l+3)=r x_(l+1)+s x_l; the reciprocal coordinate obeys the corresponding inequality. Both branches of Gamma/p^m are positive multiaffine functions of these normalized arm vectors. Consequently for k=2..8 all arms may range over just 1,2,3 in checking the first bound, except k=4 for which one arm must be in the tail starting at 2; for m>=t designate an arm whose length is >=ceil((t-1)/k), reduce that arm to the first three of this tail and other arms to 1,2,3. Symmetry allows multisets. The certificate checks 176,357,357 cases respectively.

All normalized a,b are <=h and c<=r, by the first-three bounds and convex domination. For k>=9 the uniform Gamma bound is k h^(k+1)+r^k+k h r^(k-1), decreasing and <0.70 (each term's successive ratio <=10h/9 or 10r/9). For E the omitted-arm product gives E/p^m<=binom(k,2)h^(k+1); check k=2..8, then decreasing since 9h<7. All inequalities are exact rational comparisons with p between 132471795724474/10^14 and 132471795724475/10^14. The normalized path count lies strictly between .545 and .546 for every j>=25 by checking j=25,26,27 and the same recurrence.

## 3. Every nonspider at n>=87 loses to the broom

At these orders N>=44. The broom has four singleton arms, so (S,P,Q,E)=(4,0,0,6); its value is 4F(P_(n-5))+6. Normalized by p^n this exceeds lambda=4*.545/p^5.

* If N>=82, the unrestricted maximum is the path count. For nonexceptional bushes, use c=.546 and Gamma/p^m<.975; the exact comparison .546*.975+(9/4)h^25<lambda (even stronger than needed for N>=82) proves strictness. For the exceptional bush the value is 4A+D+6 <= 4M_N+6. Equality requires the trunk to be a path rooted at an endpoint, by the unique path maximum and D=0. But then the whole tree is the broom, not a nonspider. An interior path root has D>0, since its two child components contribute a positive pair to D.
* For 72<=N<=81 one has m>=6; the exact finite DP bounds M_j/p^j<.562 for 72<=j<=83. Hence the normalized count is <.562*.926+(9/4)h^72<lambda.
* For 44<=N<=71 (the estimate even holds for N>=41), m>=11 and M_j/p^j<.65 for 41<=j<=73. The bound .65*.70+(9/4)h^41<lambda suffices.

## 4. Every spider other than the broom loses for n>=77

If a spider's longest arm has N>=25, take that path as trunk. The three unary-extension counts are actual path counts, so the first strict comparison of Section 3 applies unless the other arms are exactly four singleton arms, in which case the spider is B_n.

Otherwise every arm length is <=24, and n>=77 implies at least four arms. The product contribution (P+Q)/p^n is <.14. For k=4..8 this follows by the same multiaffine reduction to lengths 1,2,3; for k>=9 the decreasing bound h r^k+k h^2 r^(k-1) suffices. For n>=82, each pair in E leaves omitted arms of total length at least n-49, and normalized a_i<=h, hence E/p^n <=binom(n-1,2)h^(n-46), decreasing for n>=82. The sum .14+binom(81,2)h^36<lambda.

For 77<=n<=81 use a sharper bound on E/p^n: h^(n+2) sum_(i<j) p^(l_i+l_j). At fixed k and sum l_i=n-1 with 1<=l_i<=24, a maximizing tuple has all but at most one arm length equal to 1 or 24: fixing two lengths' sum preserves their mutual product and the other terms vary as a nonnegative multiple of p^x+p^(constant-x), a convex function maximized at an endpoint. Repeatedly move to endpoints without decreasing the bound. The resulting saturated tuple is determined by k and n. The certificate checks every feasible k at these five orders and finds the upper bound <.001. Thus the normalized value is <.141<lambda. This covers all spiders.

## 5. Remaining nonspiders 77..86: exact finite bush partitions and rigidity

For each n=77..86 and 3<=m<=floor(n/2), enumerate the partitions of m-1 into at least two positive arm lengths. Compute the path profiles and exact forest summary, and use the integer upper bound in Section 2 with the previously proved M_N,M_(N+1),M_(N+2). The explicit candidate target is F(H_n) for n=77,78,79,80,81,85,86, and F(B_n) for 82,83,84. In each H case H beats the broom, confirmed exactly. The certificate checks 2,033,338 (order, peripheral arm multiset) cases; it is not enumeration of all trees. All bounds are strict except the following star bushes, denoted by k singleton arms:

n | possible k
--|--
77,78,79,80 | 3,4
81,82,83,84 | 4
85 | 3,4
86 | 4

For 82,83,84 the exceptional trunk size N=n-5 is 77,78,79, respectively, and the upper bound is exactly 4M_N+6. Equality as in Section 3 gives only the broom.

In each H case, N=n-k-1 is one of 72,73,74,75,76,80,81. Let P0 be the product of branch leaf counts of H_N and D0 their sum of binomial pairs. The certificate checks that M_N=P0+D0 and the candidate value equals kP0+D0+binom(k,2), and that appending a branch with k leaves to H_N gives H_n. Any competitor meeting the target must satisfy

k(M_N-F(R))+(k-1)D <= (k-1)D0,

since the exact value is k F(R)-(k-1)D+binom(k,2).

If R has diameter>=5, its exact diameter-restricted maximum from the earlier central-edge certificate is too small: k(M_N-M_N^(diam>=5))>(k-1)D0, checked for each exceptional case. If R has radius<=2 and is not the canonical shape, the proved radius-two product gap implies F(R)<=80P0/81+binom(N-1,2); again k(P0/81-binomial(N-1,2)+D0)>(k-1)D0, checked exactly. Hence R must be H_N, and D<=D0. The central rooting has A=P0,D=D0; rooting at a branch center gives A=0 (at least two leaf children); rooting at a leaf of a branch with q leaves gives A=q-1+P0/q <=3+P0/3<P0 (remove that leaf and use the unary recurrence). Thus only the central root has D<=D0. Attaching the star bush yields H_n uniquely. All cases are resolved.

## 6. Reproduction and scope

From the problem directory:
    
    g++ -O3 -std=c++17 sims/fort_pareto_agent1.cpp -o /tmp/fort_pareto
    /tmp/fort_pareto 95 > /tmp/fort95.csv
    g++ -O3 -std=c++17 sims/fort_diameter_review_agent1.cpp -o /tmp/fort_diameter
    /tmp/fort_diameter > /tmp/fort_diameter.csv
    python3 sims/fort_nonpath_runner_agent1.py /tmp/fort95.csv /tmp/fort_diameter.csv

The new checker uses exact integers and fractions, with no floating-point decisions; local PASS: 890 rational bush corner cases, product/spider/trunk scalar comparisons, 2,033,338 finite peripheral cases and the exceptional rigidity inequalities. Existing independent finite certificates have already passed; the new checker also reproduces every nonpath maximum from 77 through 95. This result is independent of Agent4's larger DP and strengthens the solved Q3 by identifying the second-best shape whenever the path wins. It has not yet been independently reviewed or established as a distinct literature problem. It is not Lean-formalized.
