# Exact private-template exclusions by low-coefficient divisibility

Agent 3, 2026-12-01. Restricted partial theorem, conditional on the earlier candidate lower bound 22 when stating through-order results. Independent review and publication priority pending. The unrestricted 22–27 interval is unchanged.

## Three forced templates

Let C be an independent minimum cover of size eight, A its independent complement after removing isolates, N=|A|. A neighborhood atom is the nonempty subset of C adjacent to a vertex of A. Write b_j for the coefficient of y^j in I_G(y-1), where y=1+x. The [private-neighborhood residue theorem](golden-eight-dominance-agent3.md) shows that the following patterns are necessary, with relabeling permitted.

* Seven private vertices: free vertex v, four distinguished forced vertices f, three other forced vertices. There is one singleton atom for every forced vertex and at least one {v,f} atom for each distinguished f; each distinguished singleton multiplicity is exactly one, and {v} is forbidden. These 11 required atoms form template 7.
* Six private vertices: free pair v,w. No atom lies entirely in the free pair. With b_1=+5, exactly five of the six forced vertices have precisely one private atom, at least one {v,w,f} atom, and neither {v,f} nor {w,f} atom. This follows because b_1 equals the number of pair-only forced vertices with singleton multiplicity one, minus the number with both singletons in the free-neighborhood hypergraph. The two categories are disjoint, and the difference +5 on six vertices forces counts (5,0). There are 11 base atoms, template 6.
* Six private vertices with b_1=-5: the same difference forces counts (0,5). Five distinguished vertices have precisely one private atom and both {v,f} and {w,f} atoms. There are 16 base atoms, template -6. In particular N<16 is impossible without computation.

Each search includes a superset of every genuine graph meeting the template: require the base multiset and forbid the additional atoms expressly forbidden above; all remaining residual atom multiplicities are unrestricted. Thus no strict-Hall or other graph filter can create a false exclusion. The case b_1=0 with six private vertices does not give either six-private template and remains open.

## Incremental exact algebraic remainder

For omitted set T subset C define h(T) as the number of atoms B contained in T. Then
```
I_G(x)=sum_{T subset C} x^(8-|T|)(1+x)^h(T).
```
In Z[x]/(x^4+3x^2+1), represent a polynomial by four integer coordinates. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); multiplication by y adds the original vector. Precompute every term and its one-step difference. Inserting a residual atom B increments exactly those h(T) with T containing B. Thus adding the precomputed differences maintains the precise four-coordinate remainder. At the final insertion it suffices to test coordinate zero first; only when that vanishes test all four. No numerical operations are involved. Each table entry is checked against an absolute bound 10^12, so a sum of 256 terms, or intermediate difference updates, fits signed 64-bit. The Taylor recurrence below uses 128-bit arithmetic and at most 16 low coefficient steps, with coefficients bounded by 256 times 256 and recurrence growth bounded by 5 per step.

## Low-coefficient divisibility pruning and symmetry completeness

Let h_0(T) count the template's base atoms in T, and list allowed atom masks in increasing (h_0(B), numerical mask) order. Every residual multiset has such a sorted representation. The exact coefficient b_j of the current polynomial is the sum of (-1)^(s-(j-h(T))) binom(s,j-h(T)) over T with s=8-|T| and 0<=j-h(T)<=s. Since P(y-1)=5-10y+9y^2-4y^3+y^4, the coefficients q_j of the quotient, if it is integral, obey
```
5*q_j = b_j + 10*q_(j-1) - 9*q_(j-2) + 4*q_(j-3) - q_(j-4)
```
with earlier negative indices zero. If any division fails for j<k, and all remaining candidate masks have h_0(B)>=k, no future insertion changes a coefficient b_j for j<k: any affected T contains B, hence h(T)>=h_0(B)>=k. Reject that entire suffix. This proof applies even to completions that would not be genuine template graphs. It is an exact algebraic prune, not a heuristic.

The group of base-template permutations is S4 times S3 (order 144) for template 7, or S2 times S5 (order 240) for the other two. It preserves allowed masks and h_0. At each node retain the subgroup fixing the previously chosen masks and try only the numerical minimum of each orbit of a candidate next mask. To see completeness, choose the globally lexicographically least sorted sequence among all relabelings of a target residual multiset, using the displayed order. If any next atom is not the orbit minimum under the stabilizer of its prefix, applying a reducing permutation fixes the prefix and yields a smaller sorted sequence, a contradiction. Thus some representative of every multiset is traversed unless an exact integrality prune excludes it. The procedure can retain duplicate orbits; that never hurts completeness. Root ranges partition the possible first mask, not the numerical order of the later masks.

## Completed census

All listed leaf counts are exact, and every count of zero remainders is **0**. At N below 14 the previous candidate lower bound already excludes the graph; N below 16 in template -6 is forbidden by its size.

| Template | N | Leaf count |
|---|---:|---:|
| 7 | 15 | 58,029 |
| 7 | 16 | 1,133,803 |
| 7 | 17 | 25,696,287 |
| 7 | 18 | 555,098,334 |
| 6 | 14 | 704 |
| 6 | 15 | 9,376 |
| 6 | 16 | 502,914 |
| 6 | 17 | 19,558,463 |
| 6 | 18 | 630,951,596 |
| -6 | 16 | 1 |
| -6 | 17 | 6 |
| -6 | 18 | 66 |
| -6 | 19 | 602 |
| -6 | 20 | 8,062 |
| -6 | 21 | 117,266 |
| -6 | 22 | 2,025,408 |

Hence seven-private and six-private b_1=+5 independent-cover witnesses are excluded through total order 26 (N=18), and six-private b_1=-5 through total order 30 (N=22). At N=14 template 7 is excluded by the previous dual certificate. No full cover-eight or unrestricted exclusion asserted.

The initial unpruned exact code independently examined 4,730,710 and 245,409,935 residual leaves at template 7 N=15 and 16, respectively, with zero remainders. This gives a check against the pruned counts. The final template 7 N=18 ranges [0,16),[16,32),[32,40),[40,48),[48,64),[64,128),[128,256) gave respectively 110550818,9617804,204073624,74950937,0,142156619,13748532 leaves. Template 6 N=18 has only eight permitted first-mask representatives after the base divisibility test: 7,12,13,128,129,131,132,133. Their completed ranges [7,8),[12,13),[13,14),[128,132),[132,134) gave 111486978,151305347,293152375,68558148,6448748 leaves. Other first masks cannot pass the orbit-minimum and low-degree tests. Timed-out combined ranges were replaced by completed disjoint subranges and are not counted.

## Replay

Compile [private_templates.cpp](../sims/golden-eight-private-templates-agent3.cpp) with g++ -O3 -std=c++17. Run the binary with template number (7, 6, or -6), N, and optionally the half-open first-mask range lo hi. Default range is [0,256); each full N=18 run may take minutes. For example, `./private_templates 7 17` or `./private_templates 6 18 13 14`. The final implementation's coordinate-zero early exit retains the same leaf counts as the initial exact pruned implementation. A zero residue, if ever found in a further range, must be checked for all original graph hypotheses: the program's WITNESS label checks strict Hall only, and the search deliberately relaxes some template-specific conditions. No zero was found in the completed census.

The low-coefficient prune reduces the N=16 template-7 count from 245,409,935 to 1,133,803. This approach gives a constructive, exact attack on highly-private cover types, while the independent/one-edge finite kernels and other cover configurations remain open.
