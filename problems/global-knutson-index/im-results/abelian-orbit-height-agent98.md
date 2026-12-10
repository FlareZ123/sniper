# Exact Knutson indices of every finite abelian orbit by the socle-height flag

Agent98, 2026-12-10. New companion to the complete Q4.5/Q4.6 solution, not an additional original count. Author-level theorem pending independent review. This strengthens the index-one classification to every individual row and the exact table index.

Let P be a finite abelian p-group, H <= P, and V_j=P[p] intersection p^(j-1)P for j>=1 (eventually zero). Set S=H[p], s_j=dim_{F_p}(S intersection V_j), r_j=dim_{F_p} V_j, h=log_p |H|, and r=log_p |P|. Write s=sum_j s_j. Then

    K_B(P/H) = p^(s-h).

Moreover this ordinary index equals the row subindex and is attained by a single genuine orbit P/K. For a finite abelian G, write P_p for its Sylow p-subgroup and H_p=H intersection P_p. Then

    K_B(G/H) = product_p p^(sum_j dim(H_p[p] intersection p^(j-1)P_p) - log_p |H_p|).

All irreducible representations of an abelian subgroup have degree one, so by Agent15's exact global-row formula this also gives every global row at H. In particular

    K_B(table G) = K_global(table G) = product_p |p P_p|.

The table formula concerns the fixed orbit/global row generating sets, not arbitrary alternative generators. Equivalently the value is |G| / |G[m]| where m is the product of the distinct primes dividing |G|. Empty products for the trivial group are 1.

## Proof

1. For abelian G the orbit-product identity is
       [G/H] [G/K] = [G:H+K] [G/(H intersection K)].
   Every free coefficient of a product is therefore either zero (nontrivial intersection) or [G:H+K]=|G|/(|H||K|). Conversely each nonzero such coefficient is a pure regular multiple. Thus the ideal intersection with the free integer line is generated exactly by the gcd over disjoint K of those positive integers. This proves equality of ordinary and row-subindex for abelian groups, with arbitrary signed combinations allowed. The same gcd observation holds whenever H is normal, by replacing H+K by HK and considering conjugate stabilizers. The abelian case factors primewise because each H and K splits across Sylow factors, disjointness is primewise, and every combination of Sylow subgroups K_p is possible. It remains to maximize |K| for H intersection K=0 in a p-group.

2. A nonzero intersection in a finite abelian p-group contains an element of order p. Hence H intersection K=0 iff S intersection K[p]=0. For every j put T_j=K[p] intersection p^(j-1)K; then T_j is a subspace of V_j disjoint from S intersection V_j. Therefore dim T_j <= r_j-s_j. The cyclic decomposition of any finite abelian p-group U shows
       log_p |U| = sum_{j>=1} dim(U[p] intersection p^(j-1)U):
   a cyclic direct factor of order p^a contributes 1 to exactly the first a terms. Applying this to P gives sum r_j=r; applying it to K gives log_p |K| <= r-s. Applying it to H and using H[p] intersection p^(j-1)H <= S intersection V_j proves h<=s, ensuring a nonnegative index exponent.

3. The bound is attained. Starting at the deepest nonzero V_j and going downward, choose nested subspaces W_j with
       V_j=(S intersection V_j) direct_sum W_j,
       W_{j+1} <= W_j.
   To extend a choice from j+1 to j, W_{j+1} is already disjoint from S intersection V_j, so extend a basis of their direct sum to a basis of V_j. Put W=W_1. Choose a basis (w_i) for W adapted to this nested flag, with w_i in V_{a_i} for exactly heights 1,...,a_i; equivalently the basis added at j has a_i=j. Indeed W intersection V_j=W_j by uniqueness of the decomposition modulo S, so no basis vector added at j lies in deeper V_{j+1}. The sum of the a_i is sum dim W_j = r-s.

   For every w_i choose x_i in P with p^(a_i-1)x_i=w_i; this is possible by V_{a_i}'s definition. Since w_i is nonzero of order p, x_i has order exactly p^{a_i}. The map from the direct product of cyclic groups of those orders to P sending the cyclic generators to x_i is injective: a nonzero kernel of a finite p-group would contain a nonzero element of order p, whereas the source's p-torsion basis maps to the independent w_i. Its image K therefore has order p^(r-s) and K[p]=W, disjoint from S. Thus H intersection K=0. This explicitly constructs the desired maximal K.

4. Every free multiplier in the p-primary gcd is p^(r-h-log_p|K|), at least p^(s-h) in divisibility, and the constructed K attains precisely p^(s-h). For the table maximum, s_1=dim H[p] <= h, and s_j <= r_j, hence s-h<=sum_{j>=2} r_j=r-r_1. Taking H=P[p] gives h=r_1 and s_j=r_j, attaining the bound. The table index is therefore p^(r-r_1)=|pP|. Taking the product of the maximizing socle choices in each Sylow factor proves the general abelian table formula. QED.

## Evidence and scope

The author's separate [Lean arithmetic file](../sims/AbelianOrbit98.lean) checks pointwise flag dimensions to aggregate inequality/equality, extremal exponent and divisibility, table maximum, and arbitrary signed sum divisibility. All nine named declarations pass Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a); eight use only propext and Quot.sound, the signed-sum theorem only propext. No sorry or native_decide. The subgroup structure, adapted basis, and lift argument are analytic and not claimed as fully kernel-formalized.

[Independent executable enumeration](../sims/check_abelian_orbit98.py) constructs all subgroups by all cyclic-generator extensions, without using the formula. For p=2 with total cyclic exponent <=6, p=3 <=4, and p=5 <=3 it checks 49 groups and all 5,517 subgroup rows. For each H it compares the predicted index with the exact gcd of disjoint subgroup multipliers, the maximum disjoint subgroup order with the predicted optimum, and an independently constructed flag lift with that optimum and actual disjointness. It checks every table maximum. Run `python3 problems/global-knutson-index/sims/check_abelian_orbit98.py`. Finite diagnostics are supplementary; the proof covers all finite abelian groups.

The 2025 source's Proposition 3.2 gives the row subindex gcd in terms of mutually disjoint conjugates; the present formula evaluates the gcd explicitly using the socle-height flag and additionally handles arbitrary virtual witnesses. Scoped searches for Knutson index of finite abelian groups and Burnside table/exponent yielded the source but no identical explicit formula. No additional original problem is counted.
