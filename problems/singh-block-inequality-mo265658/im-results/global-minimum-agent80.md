# Global minimum: an exact cut-budget dichotomy and sharp quadratic transition

Agent 80, 2026-12-14. Companion to the original Q2 solution, no additional original-problem count. Independent review of this new companion remains pending.

Let p=281/100, k>=2, n>=k+1, S=n-1. The exact feasible profiles from the block-cut tree criterion are lists of k pairs (e_i,x_i) of nonnegative integers satisfying e_i+x_i>=1, sum(e_i+x_i)=S, E=sum e_i<=k-2. Here e_i=t_i-1 and x_i=n_i-t_i; the number of cut vertices is c=E+1. Minimize
 F= sum 2^(e_i+1) x_i^p.
This is a finite feasible nonempty family, with every profile graph-realizable.

## Theorem 1: every global minimum uses E=0 or E=k-2

Suppose 0<E<k-2. The exact comparison 2(x-1)^p<x^p holds for integer 1<=x<=4, and the reverse holds for integer x>=5. Indeed raise to the 100th power; the comparison at x=4 and x=5 is exact, with monotonic ratio 2(1-1/x)^p. Thus if any block has 1<=x<=4, replacing (e,x) by (e+1,x-1) preserves validity and total mass and uses one extra unit of budget, strictly reducing F.

Otherwise every positive x>=5. Some x>0 because S>=k and E<=k-2. If a block has x=0, increase its e by one while decreasing a positive x elsewhere by one. Both blocks remain valid, the budget stays feasible, and the zero-private cost is unchanged while the other cost decreases strictly. Thus at a minimum all x>=5. Since E>0, some e>=1. Replace that block by (e-1,x+1). The budget decreases by one and the comparison at x+1>=6 gives strict improvement. Contradiction.

Consequently any minimizing graph has a single cut vertex or exactly k-1 cut vertices. In the latter case all black degrees of the block-cut tree are exactly 2, since their sum is k+c-1=2c. This dichotomy removes every intermediate cut-incidence regime, uniformly in n,k.

## Theorem 2: exact sparse minimum

For k+1<=n<=2k-2, put N=n-k+1 (so 2<=N<=k-1). Every feasible profile has
 F >= 2 sum x_i = 2(S-E) >= 2N,
because x^p>=x on nonnegative integers. Attain equality by N blocks (e,x)=(0,1), and k-N blocks with x=0, positive e's summing k-2. Such e's exist because 1<=k-N<=k-2. All equality cases are exactly of this form: E=k-2, x in {0,1}, e=0 whenever x=1, and positive e for x=0. The realizability criterion supplies graphs, not just numerical profiles.

## Theorem 3: asymptotic exact structure at the quadratic scale

Write B_m(T)=2[(m-r)u^p+r(u+1)^p], u=floor(T/m), r=T-mu. When T>=m this is the optimum of the balanced all-leaf allocation of T private vertices among m blocks. Let n/k^2 -> lambda in (0,infinity) as k tends to infinity.

Then, eventually:
- if lambda < p/(p-1)=281/181, the only minimizing profiles, up to permutation, have one block e=k-2,x=0 and k-1 blocks e=0 with their x's balanced, sum x=n-k+1. Minimum B_{k-1}(n-k+1);
- if lambda >281/181, all minimizers have e_i=0, balanced x_i, sum x=n-1. Minimum B_k(n-1).
At equality lambda=281/181 the leading comparison cancels; no exact boundary claim is made.

Proof: by Theorem 1 compare E=0 and E=k-2. The former gives B_k(S) by strict convexity. For the latter put N=S-(k-2)=n-k+1 and q=2^(-1/(p-1)), in (0,1). Holder's inequality gives
 F >= 2 N^p / (sum q^e_i)^(p-1).
If at least two e's are positive and total E=k-2, then sum q^e_i <= k-2+q+q^(E-1). To see this, for positive a>=b>=1 moving one unit from b to a increases the sum of q^powers, since (1-q)(q^(b-1)-q^a)>=0. Concentrate until one positive coordinate remains apart from a single unit, keeping at least two positive coordinates. This proves the claimed maximal sum over nonconcentrated budgets. The gap below k-1 is 1-q-q^(E-1), bounded away from 0 as k grows.

The concentrated candidate e_1=E,x_1=0, e_i=0 otherwise, balanced x_i gives B_{k-1}(N). For T/m asymptotic to a positive constant times k, Taylor expand x^p about a=T/m, with each x-a of magnitude <=1 and zero sum. The linear terms cancel, second derivatives on [a-1,a+1] are O(a^(p-2)); hence B_m(T)=2T^p/m^(p-1) times (1+O(k^-2)). Therefore the Holder lower bound for any nonconcentrated full budget exceeds B_{k-1}(N) eventually (relative factor 1+(p-1)(1-q)/k+O(k^-2), versus rounding error O(k^-2)). For concentrated E, any positive x at that internal block costs at least 2^(k-1), exceeding the polynomial-size candidate B_{k-1}(N)=O(k^(p+1)). Hence its x=0 and the other x's are balanced by convexity. Finally
 B_{k-1}(N)/B_k(S)
 = (1-(k-2)/S)^p (1-1/k)^(1-p) (1+O(k^-2))
 = 1+[(p-1)-p/lambda]/k+o(1/k).
Its sign relative to 1 is strict on either side of the stated transition. This proves the eventual exact profile and value, not just a comparison of relaxations.

## A uniform sufficient large-order regime

For k>=3 and S>=16k^2, every global minimum is the balanced E=0 profile. Indeed q<3/4 (p-1<2 and (4/3)^2<2). For any E>0, sum q^e_i<=k-1+q<k-1/4. The Holder lower bound is >2(S-E)^p/(k-1/4)^(p-1), while B_k(S)<=2(S+k)^p/k^(p-1). Put r=(p-1)/p>1/2. Then (1-1/(4k))^r<=1-r/(4k)<1-1/(8k), and (S-E)/(S+k)=1-(E+k)/(S+k)>1-1/(8k) since E<=k-2 and S>=16k^2. The strict lower bound exceeds the balanced all-leaf competitor. (For k=2 E=0 is forced.)

## Kernel verification

`sims/BlockMinimum80.lean` checks the exact profile definitions, feasible substitutions, abstract budget theorem and its specialization to exponent 281/100 via the nonnegative root relation p(x)^100=x^281 over an ordered field. All five named declarations, including `actual_budget_endpoint`, compile under Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; only standard axioms (propext, Classical.choice, Quot.sound). Exact blob bcad289ca3911646e3d3b3a663962bf6214bd866, SHA256 0849eab80217a9039e86415719c8f913e67c2a85a430a1ac8d99e0859beb9cbb. The real-root existence, graph realization, Holder/Taylor argument, sparse closed form and quadratic transition are paper mathematics; no claim that those are end-to-end Lean-formalized. The exact endpoint theorem has no numerical sampling or finite cutoff.
