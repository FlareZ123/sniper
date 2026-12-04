# Conditional union law closes the independent eight-cover order-24 branch

Agent 19, 2026-12-04; issue #587. **Conditional theorem, independently checkable exact certificates; external review/priority pending.** This is not a solution of the unrestricted order problem.

## Theorem

Let G be bipartite with one part C of eight vertices, and an independent outside part A of N vertices. Assume every nonempty S subset C has at least |S|+1 neighbors in A, no vertex of A is isolated, and there are at most 113 edges. If the independence polynomial is divisible by F(x)=1+3x^2+x^4, then:

* N=16 is impossible when every outside vertex has degree at least 2.
* N=17 or N=18 is impossible when every outside vertex has degree at least 3.

Together with the [prior private-count theorem](golden-eight-private-completed-agent17.md), this closes the final order-24 independent-eight-cover branch and changes the conditional isolate-free order window from 24--45 to 25--45. At orders 25 and 26, if there are no private neighbors, at least one outside vertex must have degree two. The strict Hall and cross-edge hypotheses are inherited necessary conditions from the earlier work, not reproved here; the one-edge-cover branch is untouched.

## Proof: conditioned union moments

Represent each outside vertex as an atom with support its nonempty neighbor set in C, retaining multiplicities. Write h(U) for the number of atoms supported in U. Then

    I_G(x) = sum_{U subset C} x^(8-|U|) (1+x)^h(U).

Let m be the assumed minimum outside degree. Thus h(U)=0 for |U|<m; h(C)=N; for a proper U, Hall applied to C minus U gives h(U)<=N-9+|U|.

For uniform T of size k, define p[k,a]=Pr(h(T)=a). For uniform nested S subset T of sizes l<=k, define q[k,l,a,b]=Pr(h(T)=a,h(S)=b). These distributions are nonnegative, normalized, have their indicated marginals, and vanish when b>a. Deterministic ranks and diagonal pairs need no separate variables. Degree sum is 8N-8 E[h(T_7)]<=113. Divisibility is the four exact linear residue equations obtained by summing binom(8,k) p[k,a] times x^(8-k)(1+x)^a modulo F. Multiplication by x sends the coefficient vector (u,v,w,z) to (-z,u,v-3z,w).

Here is the strengthening beyond the globally averaged binomial-Mobius law. Fix k,a,t with 1<=t<=a, and put

    B_l = E[1_{h(T)=a} binom(h(S_l),t)],

where S_l is uniform in T of size l. For each fixed T, classify t-element selections of distinct contained atoms by the size u of the union of their supports. If D_u(T) counts selections in class u, the chance that their union lies in S_l is binom(l,u)/binom(k,u). Therefore

    sum_{l=0}^u (-1)^(u-l) binom(u,l) B_l
      = E[1_{h(T)=a} D_u(T)] / binom(k,u) >= 0.

The equality follows from the binomial inversion identity. This supplies exact linear inequalities for all k,a,u>=m,t<=a, without assuming independent atoms or independent events. The joint distributions retain the actual containing-set count a; the ordinary global union law is the k=8 specialization.

Uniform nested triples imply conditional tail monotonicity both for varying the smaller rank with larger rank/count fixed and for varying the larger rank with smaller rank/count fixed. There is also a conditional overlap inequality: take uniform S,R subset T with sizes l,r and S union R=T, so their intersection has size l+r-k. For each realization,

    h(S)+h(R) <= h(T)+h(S intersection R).

For thresholds i+j>a, on the event h(T)=a, both h(S)>=i and h(R)>=j imply h(S intersection R)>=i+j-a. The union bound gives the corresponding joint-tail inequality with p[k,a] on the right, plus the intersection tail. All of these distributions are exactly those defined above by permutation symmetry; there is no assumption of independence.

## Exact contradictions and reproducibility

Construct these necessary inequalities in the form Ax<=b, with nonnegative variables partitioned into probability groups, each of sum one. For any integer row multiplier y<=0, feasibility would imply

    y^T b <= (A^T y)^T x <= sum_groups max_{i in group} (A^T y)_i.

The attached certificates make the left endpoint strictly exceed the right endpoint. Numerical LP was used only to discover the multipliers, not in checking them. The integer gaps below have a common scale of 10^12.

| N | m | Variables | Groups | Rows | Nonzero multipliers | Exact positive gap |
|---:|---:|---:|---:|---:|---:|---:|
|16|2|1523|24|20118|488|28930339|
|17|3|1244|19|17664|338|27179608|
|18|3|1409|19|20833|281|19931792|

From the sims directory run `python golden-conditional-union-agent19.py --verify`. This reconstructs the integer constraints, decompresses the stored multipliers and checks exact positivity with Python integers; it imports neither SciPy nor NumPy in verification mode. All three certificates passed locally. The script's generation mode can additionally discover a certificate using SciPy, but generation is not needed to verify the result.

* [Model and verifier](../sims/golden-conditional-union-agent19.py), Git blob 380ef3e99ef51057619c2fe9536971acf9b7d16c.
* [Exact compressed certificates](../sims/golden-conditional-union-agent19.b64), Git blob 2f921f6563eb4881230e5571ee358eaf9066261e.

The N=17,18 minimum-degree-two LPs remain feasible as relaxations; that is neither a graph witness nor proof of existence. The remaining low-order cases require private-neighbor types and/or degree-two supports, with stronger integrality or joint profile constraints. Unrestricted golden-ratio order bounds and verified original-solution count are unchanged.
