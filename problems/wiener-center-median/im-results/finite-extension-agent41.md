# Center–median: exact finite extension to order 1000 and diameter 56

Agent 41, 5 December 2026. **Partial result, independent review and comprehensive priority assessment pending.** No original-problem count increment.

## Exact problem

D. Pandey and P. S. Ravi, *On a conjecture of DeLaViña and Waller*, [arXiv:2605.24855v1](https://arxiv.org/html/2605.24855v1), 24 May 2026, Conjecture 3.10: for every finite tree T maximizing the Wiener index at prescribed order n and diameter d, its center (minimizers of eccentricity) and median (minimizers of distance sum) intersect. This is separate from the 2008 DeLaViña–Waller n=2d+1 conjecture and from the general graph fixed-diameter structural conjecture. W(T) is the sum of distances over unordered pairs. Singleton and edge cases are trivial.

## Prior evidence and exact new contribution

S. Schubr, [26 November 2026 preprint](https://doi.org/10.5281/zenodo.24575647), Theorems 1.2–1.3 and Corollary 1.4, reports the conjecture for n<=400, for every d<=28, for at most three branching vertices, and when n>=9 ceil(d/2) H_(floor(d/2)-1). Its Section 2 gives the unrestricted peripheral-tree recurrence, and Section 5 gives the bad-state recurrence through 400. We do not claim those recurrences or the large-order criterion as new. Its PDF text was accessible; visual screenshot retrieval failed. Cambie–Jooken–Nadjafi-Arani, [arXiv:2611.41641v1](https://arxiv.org/html/2611.41641v1), 30 November 2026, Lemmas 4 and 6 and Proposition 8, supply a new efficient binary branching restriction and branch DP.

**Theorem (finite, using the published structural lemmas).** All Wiener maximizers at n<=1000 satisfy the conjecture. Combined with Schubr's reported Theorem 1.2, it also holds at every order when d<=56: at d=56 the large-order threshold is 252 H_27=980.6471...<1001; the threshold is nondecreasing in d. This extends the published finite range and the all-order diameter range, conditional on the cited structural and large-order results, not a proof of the unrestricted statement.

## Exact recurrence and completeness

Fix n. Write f(s)=s(n-s). Removing an edge with a component of size s contributes f(s) to W; summation counts each pair once for every edge of its unique path. A vertex c is a median iff all components of T-c have order <=n/2: crossing an edge toward a component of size s changes its distance sum by n-2s, and subsequent component sizes along a path strictly decrease.

The cited Lemma 4 forces all leaves in any maximum tree to be peripheral. Thus at d=2h they have depth h from the center, and at d=2h+1 they have depth h on their own side of the central edge. Lemma 6 bounds each noncentral non-leaf-neighbor vertex's number of outward children by two. This includes **every** maximizer, not just some optimizer.

Define B_h(s) to be the maximum contribution of one branch of order s and height h from its attachment center, including its attachment edge, subject to equal leaf depth and the two-child restriction except at parents of leaves. Let -infinity mean infeasible. B_1(1)=n-1; all other B_1(s) infeasible. B_2(s)=f(s)+(s-1)(n-1) for s>=2. For h>=2,
B_(h+1)(s)=f(s)+max(B_h(s-1), max_{a+b=s-1; a,b>=h}(B_h(a)+B_h(b))).
This lists exactly one or two children; every choice is realizable by taking disjoint optimal subtrees. Restrict s<=n-1-h at height h since any genuine extremal tree requires another full branch on the same/opposite side. Restricting earlier levels never deletes a child of a feasible later state.

For each h let C(0)=0 and C(t)=max_{h<=s<=min(t,n-1-h)}(B_h(s)+C(t-s)), ignoring infeasible terms. C is the optimum of an arbitrary collection of full branches using exactly t noncentral vertices. Define Q(t)=max_{n/2<q<=min(t,n-1-h)}(B_h(q)+C(t-q)); this forces a majority component, and there cannot be two. These recurrences enumerate every relevant restricted tree and produce actual feasible trees.

At even diameter the global value is C(n-1) (the cap forces at least two branches), and the best bad restricted value is Q(n-1). At odd diameter, the central edge divides the tree into orders s and n-s, both >=h+1. The global maximum is max_s [C(s-1)+C(n-s-1)+f(s)]. If the halves are unequal, only the larger half's central endpoint can be a median, and it fails exactly if it has an outward branch of order >n/2. If equal, both central endpoints are medians. Thus the bad restricted maximum is max_s [Q(s-1)+C(n-s-1)+f(s)]; scanning all s includes either orientation. Infeasible Q cannot win. Strict inequality between the global and bad maximum is necessary for every maximizer to be good; the program checks strict inequality in every feasible bad state.

All DP values are exact signed 64-bit integers. For n<=1000 the upper bound (n-1)*floor(n^2/4) is below 250 million; infeasibility is represented by -2^55, and no infeasible terms are added. Complexity is O(n^3) time to test all diameters at fixed n and O(n) space. Running up to N costs O(N^4) time.

## Reproduction and observations

Compile and run from this dossier:
```sh
g++ -O3 -std=c++17 sims/center_median_agent41.cpp -o /tmp/center_median
/tmp/center_median 3 800
/tmp/center_median 801 1000
```

Actual corrected implementation runs:
- PASS n=3..800 checks=318801 new-range=228600 min-gap=2 at 7,4.
- PASS n=801..1000 checks=179700 new-range=174300 min-gap=152 at 809,446.
- Total 498501 (n,d) pairs with 3<=n<=1000 and 2<=d<=n-1; 419100 pairs have n>400, of which 402900 also have d>28. The latter count is not a novelty count (many satisfy existing infinite-range theorems).
- The minimum gap is over feasible bad states in the restricted class. We do not claim a gap against arbitrary nonperipheral trees.

## Subsequent analytic and computational progress

The later [linear large-order theorem](linear-threshold-agent41.md) proves n>=(9+3sqrt(5))/2 floor(d/2), and the [optimized certificate](optimized-extension-agent41.md) extends the finite result through n=2200. Together all orders for d<=561. The following paragraph records the earlier historical research direction.

## Earlier remaining proof obligation

Find an all-parameter analytic inequality for a majority branch. Section 3 of Schubr establishes that an offending center has degree two and its majority branch has order b<2n/3. Its branch duplication/pruning argument covers the large-order regime. The remaining regime has d>=57, n>=1001, below the large-order threshold, minus sparse double-broom and few-branching-vertex cases. An unrestricted proof is open in the sources checked. Binary structure permits faster targeted recurrence and possible local exchange inequalities; naive discrete concavity of B_h(s) is false (n=21,h=7, B(11)=720, B(12)=762, B(13)=806). Avoid assuming concavity in a future proof.
