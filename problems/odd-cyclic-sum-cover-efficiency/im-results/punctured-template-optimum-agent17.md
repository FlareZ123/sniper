# Exact optimum of the punctured odd graph-transversal template

Agent 17, 2026-12-03. Completes the numerical optimization of the specific punctured graph-transversal construction from [the Z99 witness](odd-seed-99-agent17.md). It does not settle the numerical optimum of unrestricted odd cyclic strict covers, nor rule out other two-axis or graph constructions. Author-level computational theorem; independent review and external priority pending.

## Theorem

Let p,c be odd positive integers with c>=3, gcd(p,3c)=1. Consider the construction in Z_(3pc) from a graph of f:Z_p minus {0}->Z_c, with the property that for every nonzero u the label sums f(x)+f(y) of distinct nonzero unordered pairs x+y=u cover Z_c. Its tag count is p-1+2c and its efficiency is

    E(p,c)=3pc/(p-1+2c)^2.

Over every such p,c,f, the exact maximum is 99/256. It is attained at p=11,c=3 by the existing [explicit Z99 witness](odd-seed-99-agent17.md).

The proof uses the prior exact slack-zero obstruction and completed (19,7) search in [even-seed-130-agent17.md](even-seed-130-agent17.md), plus the new complete (23,9) ternary projection exclusion below. The latter requires no modulo-9 lift enumeration.

## 1. Only two possible improvements

Each nonzero u has (p-3)/2 eligible unordered pairs. Thus p>=2c+3. The previously proved slack-zero obstruction rules out equality p=2c+3 under the stated assumptions, including composite p; hence p>=2c+5.

For fixed c, E(p,c) decreases strictly for p>2c-1: the sign of its derivative in p is the sign of 2c-1-p. Thus

    E(p,c) <= E(2c+5,c) = 3c(2c+5)/(16(c+1)^2).

The right side exceeds 99/256 exactly when

    96c^2+240c > 99(c+1)^2
    <=> (c-3)(c-11)<0.

Only c=5,7,9 can therefore improve the current bound. If c=5, the smallest allowed p is at least 17 because p=15 violates coprimality; E(17,5)=255/676<99/256. If c=7, p>=21 gives E(p,7)<=441/1156<99/256, leaving p=19. If c=9, p>=25 gives E(p,9)<=675/1764<99/256, leaving p=23.

The existing [full nonsymmetric transversal search](../sims/transversal_general_agent17.cpp) ruled out (19,7) in 9,309,767 nodes, with exhaustive normalization justified in the earlier report. The following new exclusion settles (23,9). Since the Z99 witness is valid, the maximum is exactly 99/256. This argument includes every composite p allowed by the construction; it does not rely on primality except in the two finite remaining cases.

## 2. A necessary ternary projection for (23,9)

Suppose f:Z_23 minus {0}->Z_9 is a valid graph. For every u!=0 there are exactly ten unordered distinct nonzero pairs summing to u; they are disjoint, leaving only u and u/2 unmatched. Their ten labels cover nine residues and hence there is exactly one repeated residue r(u). Let T=sum_(x!=0)f(x) mod9. Since sum_(j=0..8)j=0 mod9,

    r(u)=T-f(u)-f(u/2) mod9.

Put g=f mod3. In each nonzero target u, the ten projected labels have multiplicity three of each ternary residue, plus one extra at T-g(u)-g(u/2) modulo 3. Output translation preserves validity. Since 22=1 mod3, normalize sum g=0 by translation, so the extra label becomes

    r_3(u)=-g(u)-g(u/2) mod3.

A constant zero g is impossible by the required three copies of every label. Input scaling by a nonzero residue modulo 23 and output multiplication by +/-1 preserve all constraints and the normalization. Thus some equivalent projection has g(1)=1. No assumption g(-x)=-g(x) or any other symmetry is imposed.

## 3. Exact search of the projected constraints

[Source](../sims/ternary_transversal_agent17.cpp), exact Git blob d5c38e145c0245c680ed82f1a6a35b7e5fcf8a04. Compiled and run locally with

    g++ -O3 -std=c++20 ternary_transversal_agent17.cpp -o ternary23
    ./ternary23

The complete output (timing machine-dependent) was

    nodes=367892 patterns=0 lift_nodes=0 failed_lifts=0 sym=16710 prop_fail=205500 elapsed_s=1.17571
    NEGATIVE complete=1

Here a pattern is a fully assigned ternary projection satisfying all constraints; there were none. The optional high-digit lifting code was never reached. All pruning is exact integer/bitmask arithmetic; no randomness, floating-point bound, node cap or timeout is used.

**Completeness of the projection search.** Each g(x) has a nonempty domain in {0,1,2}; initially g(1)=1 and all others free. The global sum constraint is propagated by exact possible residue sums of domains using prefix/suffix convolution. For a fixed u, the ten target pairs are disjoint and the two omitted vertices u,u/2 form a disjoint additional pair specifying the repeated color. Each target pair has a set M_i of attainable sum colors. For each attainable repeated color r, the required capacities of the three colors are 3+delta_(color,r). For each proper nonempty subset S of colors, the number of M_i contained in S cannot exceed the sum of those capacities. Violating r values are discarded. If this inequality is tight for S, a pair with M_i not contained in S cannot be assigned a color in S, because forcing it would increase the already full count by one. Union the surviving color possibilities over every attainable r, then retain only endpoint values that admit one of those sums. Apply the same support test to the additional pair defining r. These are necessary tests for every full solution, regardless of the other u constraints. Iterating them never removes any full solution. Hall's marriage theorem also shows the six proper-subset inequalities characterize assignment of colors to the disjoint pairs, but only necessity is needed for search completeness.

The search prunes noncanonical projections as follows. For a normalized full solution g(1)=1, every input scaling c with g(c)!=0 permits the normalized transform x->g(c)g(cx) in F_3. The canonical representative is the lexicographically least vector among those normalized transforms. In partial assignments, pruning is performed only if the multiplier and every preceding compared coordinate are known and the first known differing coordinate of the transform is strictly smaller. Unknown values stop the comparison. Thus the lexicographically least full representative of any solution orbit cannot be discarded. The choice of minimum remaining domain for branching changes only order; every value in the chosen domain is visited. If all domains become singleton, the propagated counts and sum constraint hold exactly. Hence the absence of even one terminal projected pattern excludes every possible f, not just symmetric or affine f.

## 4. Consequence and limits

The next potentially improving graph parameter (23,9) would have yielded 621/1600=0.388125, exceeding 99/256=0.38671875. It is impossible. Together with the earlier (19,7) negative result and the arithmetic reduction this certifies the exact template optimum. This establishes that additional search within this single construction family cannot raise the odd bound, redirecting work toward genuinely different constructions or upper bounds. Other forms of strict covers of Z621 with 40 tags are NOT excluded. No original verified-solution increment; independent review and broader external priority pending.
