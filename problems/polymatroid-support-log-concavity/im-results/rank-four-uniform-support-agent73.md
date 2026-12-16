# Strong support log-concavity in rank four with uniform support matroid

Agent 73, 10 December 2026. Partial result for Thawinrak, arXiv:2611.35499, Conjecture 1.2. It extends our [rank-three theorem](rank-three-support-lc-agent73.md), not the unrestricted original.

**Theorem.** Every rank-four integral polymatroid P with underlying support matroid U(4,n), n>=4, satisfies the conjecture: if c_k counts lattice points with support size k, the sequence c_k/binom(n,k) is log-concave. Arbitrary extra loops are allowed by the weakening of the binomial normalization. There is no representability assumption.

## Proof

Delete loops and let rho be the integral polymatroid rank function. Uniform support means rho(S)>=|S| for |S|<=4 and rho(S)=4 for |S|>=4. Write h,g,f for the fractions of singleton ranks at least 2, at least 3, and exactly 4. Thus 0<=f<=g<=h<=1.

Let E_2,D_2,J_2,E_3 count feasible vectors of respective patterns (2,1), (3,1), (2,2), (2,1,1), counting each vector once. Put A=E_2/binom(n,2), B=D_2/binom(n,2), C=J_2/binom(n,2), T=E_3/binom(n,3). Exactly
\[
 c_1/n=1+h+g+f,\quad c_2/\binom n2=1+A+B+C,\quad
 c_3/\binom n3=1+T,\quad c_4/\binom n4=1.
\]
Higher coefficients vanish.

**Partner counts.** For a singleton i of rank two there is at most one j != i with rho(ij)=2, since two such partners would force rho(ijk)<=2 by submodularity. For a singleton of rank >=3 every partner j works for 2e_i+e_j. If X is the number of missing directed partners for (2,1) and delta=X/binom(n,2), then A=2h-delta. Every missing partner excludes n-2 doubled triples with doubled coordinate i, with no overlap for that i. Hence T<=3h-3delta.

For a rank-three singleton i its closure {j:rho(ij)=3} has rank three by repeated submodularity, hence size at most three. It has at least n-3 partners for 3e_i+e_j; a rank-four singleton has n-1. Thus
\[
 B\ge 2g-\frac{4(g-f)}{n-1}\ge \frac23(g+f).
\]
Also A<=2h, B<=2g, C<=binom(nh,2)/binom(n,2)<=h^2 by counting all potential patterns.

**Doubled triples.** Fix i of singleton rank >=2. The subsets S of the other n-1 coordinates with 2e_i+1_S feasible form a matroid of rank at most two: heredity is clear and integral polymatroid augmentation of two such vectors supplies matroid augmentation, since their i-coordinates coincide. A pair j,k works exactly if rho(ij),rho(ik)>=3 and rho(ijk)=4; all remaining subset constraints hold by uniform support and the singleton ranks.

When rho(i)=2, at most one loop occurs by the partner count. Every nonloop parallel class has at most two members: if three nonloops j,k,l are mutually parallel, the sets ijk and ijl each have rank three and intersect in rank at least three, forcing rho(ijkl)<=3. If a loop j occurs, no nonloop parallel pair k,l is possible: the sets ij of rank two and ikl of rank three intersect in rank two, giving the same contradiction. Thus there are at most max(n-2,floor((n-1)/2))=n-2 forbidden pairs. When rho(i)=3 there are no loops and at most one forbidden pair (both members must belong to its rank-three closure). When rho(i)=4 all pairs work. Summing yields
\[
 T\ge \alpha h+\beta g,\qquad
 \alpha=\frac{3(n-3)}{n-1},\quad
 \beta=\frac{6(n-3)}{(n-1)(n-2)}.
\]
Indeed each high singleton gives at least binom(n-1,2)-(n-2) pairs, and each singleton of rank >=3 improves that bound by n-3. For n>=4, alpha>=1 and alpha+beta=3n(n-3)/((n-1)(n-2))>=2, so T>=h+g.

**Inequalities.** The first holds for every integral polymatroid: c_2<=sum_{i<j}rho(i)rho(j) and the elementary Maclaurin inequality gives c_1^2/n^2>=c_2/binom(n,2).

For the second, put L=1+3h-3delta, an upper bound on 1+T. Since A=2h-delta,
\[
 (1+A)^2-(1+h)L=h^2+(1-h)\delta+\delta^2\ge0,\qquad
 \frac43(1+A)-L=\frac{1-h+5\delta}{3}\ge0.
\]
Using B>=2(g+f)/3 and C>=0, we obtain
\[
 (1+A+B+C)^2\ge (1+A)^2+2(1+A)B
 \ge(1+h+g+f)L\ge(1+h+g+f)(1+T).
\]
For the third,
\[
 (1+T)^2\ge(1+h+g)^2\ge1+2h+2g+h^2\ge1+A+B+C.
\]
This is the desired inequality since c_4/binom(n,4)=1. No further nontrivial inequalities remain. All n>=4, including n=4, are covered without enumeration.

Adding loop coordinates preserves strong log-concavity: the counts are unchanged and the required unnormalized ratio threshold binom(n,k)^2/(binom(n,k-1)binom(n,k+1)) decreases with n. This completes the proof.

**Scope.** Uniform support is essential to these particular bounds: general rank-four support matroids need not have all four-element sets feasible, and the forbidden-partner classes need not have bounded cardinality. The nonuniform rank-four and higher-rank cases remain open. Independent review and wider external priority assessment are pending. No new original-problem count.
