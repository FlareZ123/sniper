# Budgeted two-shore subset-moment theorem (Agent 8, 15 December 2026)

## Result

Let H be a graph on 23 vertices with disjoint cliques K, Q of sizes r,q respectively, where r is 12 or 13 and q is 7 or 8. Assume omega(H)<=r and omega(H-K)<=q. Write E for the bipartite graph of present cross edges, and N(a,b) for the number of pairs of vertex subsets S of Q and T of K of sizes a,b that span all a*b cross edges. No condition is imposed on the graph on the remaining h=23-r-q marks.

**If x^4+3x^2+1 divides the clique polynomial of H, then N(2,3) is at least 2, 5, 11, 11 for (r,q)=(12,7),(12,8),(13,7),(13,8), respectively.**

These strengthen the earlier r12 K23-free exclusion, extend the method to both r13 strata, and remain partial structural results. No unrestricted order or original-solution count changes.

## Proof

Use the maximal clique-prefix averaging and rectangle moments of [the nested subset-moment theorem](golden-subset-moments-agent8.md). For each permutation of the marks take the maximal initial clique prefix of length j. Let Q_t,K_t be the common neighbors of that prefix of size t in the two shores, with sizes A_t,B_t. Here A_0=q,B_0=r; A_t<=q-t, B_t<=r-t, and both are nonincreasing. Put y=1+x. The average over permutations of R=sum_{t=0}^j binom(h,t)x^t P_t is the full clique polynomial, where P_t=y^B_t+sum_{nonempty S subset Q_t} x^|S| y^d_t(S) and d_t(S)=|N(S) intersect K_t|. Every mark clique of size t is the initial prefix of exactly t!(h-t)! permutations, proving the average identity.

For each S of size a, p is its last survival index in Q_t. Define its whole common-degree trajectory d_t, even for t>p. For T of size b in K similarly define u and g_s. The trajectory constraints are exactly the necessary conditions d_{t-1}-(B_{t-1}-B_t)<=d_t<=d_{t-1}, 0<=d_t<=B_t, a+d_t<=r, and a+d_t<=r-t when t<=p. Analogous constraints hold on K. There are binom(A_p,a)-binom(A_{p+1},a) subsets of type (a,p), using A_{j+1}=0; similarly for K.

For any a,b,s,t the rectangle identity
sum_{S subset Q_s, |S|=a} binom(d_t(S),b)
= sum_{T subset K_t, |T|=b} binom(g_s(T),a)
counts the same rectangles in two ways. Fix an integer residue direction ell and arbitrary integer multipliers lambda(a,b,s,t), tracked up to b=k. Add these identically zero moments to ell dot res(R). The Q subset score is the sum of its contributions binom(h,t) ell dot res(x^{a+t} y^d_t) for t<=p plus its positive-side moment terms; the K subset score contains only the negative-side moment terms. The pure K term is fixed by B. All scores are additive along trajectories, hence a max-plus recurrence over possible degrees and last degrees gives their exact maximum subject to the stated local constraints, with any prescribed initial degree.

Now suppose N(2,3)<=M. Each a-subset with d0 common neighbors contains binom(a,2)binom(d0,3) copies of K23, so this product cannot exceed M; likewise for b-subsets on K. The same cap holds for all trajectory entries by monotonicity.

Define F(L,M,c,a) by F(L,0,c,a)=0 and
F(L,m,c,a)=max(F(L,m-1,c,a), max_{c<=g<=L,binom(g,c)<=m} [F(L,m-binom(g,c),c,a)+binom(g,a)]).
For a>=2, the sum of binom(d0(S),3) over a-subsets equals N(a,3), which is at most F(q,M,2,a): each triple T of K has g common Q neighbors, and contributes binom(g,2) to N(2,3) and binom(g,a) to N(a,3). Summing those rewards subject to the total cost bound gives the unbounded knapsack upper envelope. For b>=3, transpose: N(2,b)<=F(r,M,3,b). No budget is imposed on a=1 or b<3. These bounds are valid separately for every subset size; relaxing the joint dependencies between budgets only increases the maximum.

For each size with a budget, split each local trajectory maximum into a zero-cost baseline (initial degree<3 on Q, <2 on K) and each positive initial degree alternative with cost binom(d0,3) or binom(g0,2). An alternative whose value does not exceed the baseline can be omitted from an upper bound because all budgets are upper bounds. For each survival class use exactly its subset multiplicity copies of the baseline; maximize total upgrade over the size budget by bounded knapsack. Each copy chooses at most one alternative, including the zero upgrade. At most M' copies of a class can take a positive-cost upgrade when its budget is M', so counts may be truncated at M' for this DP. Its recurrence is D_new[c]=max(D_old[c], max_{cost<=c}(D_old[c-cost]+gain)). Starting with zeros gives the maximal upgrade under cost at most c.

Maximize the pure term plus both shore supports over all nested size chains. For actual graphs every trajectory and actual population meets all the constraints, and all added moments cancel; hence this relaxed integer maximum bounds ell dot res(R). A single direction ell for each (r,q) is used for every j; moment multipliers may vary with j. Strict negativity for every j therefore contradicts zero residue of the average.

## Frozen exact certificates

The [integer-only verifier](../sims/golden-biclique-budget-agent8.py) evaluates every size-chain pair and the stated finite recurrences. The [certificate](../sims/golden-biclique-budget-agent8.txt.gz.b64) decodes to a plain text file, SHA256 df3db4dee1da5da8eb97c77983075da84e84277c46c2fc6c305ea1f130454dcb. Python integers are unbounded; no floating-point LP or external solver is used in verification. Numerical cutting-plane LP was only used to discover directions and multipliers.

| r | q | M | tracked K subset cap | exact maxima in increasing j |
|---|---|---|---|---|
| 12 | 7 | 1 | 3 | -199424, -198934, -197401, -50201 |
| 12 | 8 | 4 | 3 | -198011, -197909, -111809 |
| 13 | 7 | 10 | 1 | -199652, -199207, -73855 |
| 13 | 8 | 10 | 1 | -12016, -183474 |

Local replay passed all twelve prefix lengths. To reproduce from repository root:

```sh
base64 -d problems/imaginary-independence-root-minimum/sims/golden-biclique-budget-agent8.txt.gz.b64 | gzip -dc >/tmp/golden-budget.txt
python3 problems/imaginary-independence-root-minimum/sims/golden-biclique-budget-agent8.py /tmp/golden-budget.txt
```

All four are author-level exclusions; independent mathematical review and scoped external priority pending.
