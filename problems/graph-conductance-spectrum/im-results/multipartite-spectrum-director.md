# Complete multipartite conductance above five ninths

**Director, 2026-12-11. Author-level complete restricted theorem for Bassan–Simon–Skerman–Spiro Question 1.1** ([source](https://arxiv.org/abs/2612.13221)); not a solution of unrestricted Q1.1 and no additional original count.

## Theorem

For connected complete multipartite simple graphs with at least two vertices, the possible conductances strictly greater than 5/9 are exactly the union of

    P = {5/9 + 2g/(9(D+9t)) : t=0,1,2,...,
         (g,D)=(1,5),(2,1),(3,6),(4,11),(5,16)}

and the six values 3/4, 5/7, 11/17, 19/31, 29/49, 41/71. The last four values are outside P; these are not claimed to be newly discovered attainable values (the source already mentions 11/17). The novelty under investigation is completeness for the entire multipartite class. The same proof gives a useful arbitrary-graph join exclusion.

## 1. Exact cut formula and half-part rounding

Let the positive part sizes be p_i, sum n, maximum z, and k=n-z. Put m=(n²−sum p_i²)/2. Selecting x_i vertices of each part gives s=sum x_i, volume v=sum (n−p_i)x_i, twice internal edges s²−sum x_i², and crossing count c=v−s²+sum x_i². The cut denominator is min(v,2m−v).

Choose x_i=p_i/2+epsilon_i, where epsilon_i=0 for even p_i and ±1/2 for odd p_i. Choose signs greedily so that the next signed term (n−p_i)epsilon_i opposes the running sum. Inductively its absolute value is at most the largest term magnitude; thus t=|v−m|≤(n−1)/2. With o odd parts, expanding the exact cut formula gives c=m/2+sum epsilon_i²−(sum epsilon_i)²≤m/2+o/4. Therefore

    m >= (9/2)o + 5(n−1)  =>  9c <= 5(m−t).

The displayed hypothesis also ensures a proper nonempty cut (m>t). Since sum p_i²≤zn, m≥nk/2; k≥19 implies this hypothesis using o≤n. Hence h>5/9 forces k≤18.

If z≤12 and n≥23, the integer inequality p_i²≤(z+1)p_i−z follows from (p_i−1)(p_i−z)≤0. In particular 2m≥n(n−z−1)+zo (the number of parts is at least o). Subtracting 9o+10(n−1) gives n(n−z−11)+(z−9)o+10. For 9≤z≤12 this is positive, and for z≤9 use o≤n to obtain at least n(n−20)+10>0. Thus h>5/9 with z≤12 forces n≤22.

## 2. Arbitrary join exclusion, not just multipartite graphs

Let G be the join of any simple k-vertex graph H with an independent z-set, where 4≤k≤18 and z≥13. Put M=e(H), m=kz+M, x=floor(k/2), y=k−x. Choose uniformly an x-subset X of H, and write v_H(X) for its sum of H-degrees. To achieve volume m, take the fractional tail count

    q*=(yz+M−v_H(X))/k.

This lies in [0,z]: M−v_H(X)=e(H\X)−e(X), between −binom(x,2) and binom(y,2), while 13y≥binom(x,2) and 13x≥binom(y,2) on the stated range. Randomly round q* to the adjacent integers with its mean unchanged. If its fractional part is delta, E|v−m|=2k delta(1−delta)≤k/2, including integral q*. Each cut is proper since 0<x<k. Its crossing count is xz+(k−2x)q+c_H(X).

Every edge of H crosses X with probability 2xy/(k(k−1)); E[v_H(X)]=2xM/k. Consequently for even k, E[c]=m/2+M/(2(k−1)); for odd k, E[c]=m/2+z/(2k)+(1/(2k)+1/k²)M. To show E[c]+(5/9)E|v−m|≤5m/9, it suffices respectively that

    (kz+M)(k−1) >= 9M+5k(k−1),
    (kz+M)k² >= 9zk+(9k+18)M+5k³.

For each integer k=4,...,18 and M=0,...,binom(k,2), the inequalities at z=13, as well as both q* feasibility bounds, are checked by the Lean certificate. Their differences increase with z, with positive coefficients k(k−1) and k(k²−9). Thus some rounded cut has 9c≤5(m−|v−m|), proving h≤5/9.

A multipartite graph is such a join with its largest part as the independent set. Combining Sections 1–2, a high-conductance graph either has k≤3 or satisfies n≤22, z≤12, 4≤k≤18.

## 3. Infinite small-hub cases

For k=1 the graph is a star, h=1. For k=2 the hub graph is independent or an edge (M=0 or 1). One hub and the nearest integer to z/2 tails give c=z+M and denominator 2z+M−(z mod 2); this yields h≤5/9 for z≥9. The small cases are in the certificate.

For k=3 the hub graph is independent, a two-edge path, or a triangle (M=0,2,3). Assume z≥max(1,M). Complement any cut to have at most one hub; zero-hub cuts have ratio 1. For one hub of residual degree d and q tails,

    v=z+d+3q, c=z+d+q,
    q0=floor((2z+M−d)/3), r=(2z+M−d) mod 3.

Here q0 is feasible and v(q0)=m−r. Before q0, c/v is nonincreasing (cross multiplication). For q=q0+s, s≥1, the ratio comparison with c0/D0 at q0, D0=m−r, has cross-product difference c0(4s−2r)+s(D0−c0)≥0. Denominators are positive for every one-hub cut. Thus its minimum is

    5/9 + 2(r−M+3d)/(9(m−r)).

For independent hubs the respective (u,r) pairs at z mod3=0,1,2 are (0,0),(2,2),(1,1). For path endpoints they are (2,1),(1,0),(3,2), and for the center (4,0),(6,2),(5,1). Endpoint ratios are smaller by direct cross multiplication (m≥8). For triangle hubs the pairs are (4,1),(3,0),(5,2). These give only the progressions P when strictly above 5/9; for instance path residue zero has D=3z+1=10+9t, path residue one D=3z+2=14+9t, and triangle residue one D=3z=15+9t. All five progression starts and increments are attained by independent hubs at z=2+3t and 1+3t, path hubs at z=2+3t, and triangle hubs at z=3+3t and 5+3t. All remaining small cases z≤9 with k=2,3 are checked by the finite certificate (which also includes non-largest designated tail parts, harmlessly). The six sporadic values have witnesses K5 and K_(2j+1) minus one edge for j=2,...,6 respectively.

## 4. Finite certificate

For n=2,...,22 generate all nonincreasing positive integer partitions with largest part ≤12 and k in [4,18]. Recursion chooses p between 1 and min(remaining,previous part), decreasing remaining by p; initial fuel n suffices. For each partition, first test the actual half-part cut with alternating signs on odd parts. If it is not a proper cut of ratio ≤5/9, enumerate x_i in [0,p_i]. In each consecutive run of equal p_i, keep nondecreasing x_i only: permuting equal-size parts is an automorphism and preserves the exact cut counts. Evaluate the formula in Section 1 with integer arithmetic; discard denominator zero and take the minimum by cross multiplication. A minimum starts at 1, an upper bound always attained by a singleton, so initialization cannot underestimate. Reduce the ratio by gcd. For a/b>5/9 and delta=9a−5b, membership in P is equivalent to existence of (g,D) with 2gb divisible by delta and quotient ≥D congruent D modulo 9. The certificate checks every nonexcluded partition has ratio ≤5/9, or in P, or one of the six explicit values. This is exhaustive for the finite branch. Independent Python enumeration counted 4,079 partitions, 177 not excluded by the half-part cut, and 72 strictly high cases among them; these counts are diagnostics, not premises.

[Lean certificate](../sims/ConductanceMultipartiteDirector.lean): all 24 named declarations (large-part arithmetic, witnesses, small hubs, orders 2–22) independently kernel-checked locally using Lean 4.36.0-rc2 with Std, in batches; each axiom report empty. The proof uses decide, not native_decide or sorry. Aggregate diagnostic count checks were not required and are not included. Graph semantics, greedy discrepancy and expectation calculations are prose, not fully Lean formalized.

## 5. Scope and next obligation

The source explicitly asks the unrestricted possible-value question (Q1.1). Its already known 11/17 example is credited, and the five progressions follow the repository's earlier [three-hub classification](near-three-hub-spectrum-agent33.md). Scoped search did not identify this exact multipartite classification; original full-PDF screenshot retrieval was unavailable, but indexed primary text supplied the question and example. Independent mathematical and priority review remain pending. The theorem does not show that arbitrary graphs have only these progressions and exceptions: the non-multipartite, non-small-cover, non-3-degenerate residual remains. Investigate near-complete graphs (complement maximum degree at most two) or structural cut bounds reducing this residual. No new original problem count.
