# At least three fixed non-adjacent shapes are necessary

**Status:** Rigorous partial theorem, author-checked 2026-12-13. Independent review and external priority pending. The unrestricted Weiss problem is NOT solved.

**Theorem.** No perfect matching of all integer denominators at least 4 into harmonic triples can use only adjacent-product triples (m,m+1,m(m+1)) together with arbitrary positive integer dilations of at most two fixed primitive harmonic triples.

The argument combines the [pointwise cutoff law](cutoff-boundary-agent54.md) with a stronger finite dual, a sharper output-capacity estimate, an overlap penalty, and an exact finite contradiction.

## 1. Stronger finite dual

Let w be the finite integer-valued table W in [check_two_shapes.py](../sims/check_two_shapes.py), divided by 10^7, and zero off its support. The exact rational checker verifies

    w(c)+w(a)+w(b) <= D(T) = (-1)^c/c+(-1)^a/a+(-1)^b/b

for all 208 harmonic edges with 4 <= c <= 50, via the complete divisor parametrization a=c+d, b=c+c^2/d, 1 <= d < c, d divides c^2. For c>50 all weights are nonpositive and D(T)>=0, so no additional edge check is needed. The weights sum to 2312667/10^7. For any perfect matching, summation over the finite weight support and nonnegativity elsewhere give

    P = sum_T D(T) >= 0.2312667.

Write D=5/6-log 2 and delta=0.2312667-D=0.0910805472266... . By the cutoff law, B(x) -> P-D >= delta. Consequently

    liminf_(X->infty) (1/log X) sum_(odd minima c<=X) h(c/b)/c >= delta,

where h(t)=-t log t-(1-t)log(1-t), and adjacent-product odd minima contribute o(1) to the normalized sum. This also improves the preceding natural-density lower bound for non-adjacent odd minima to delta/2>0.04554, and the interval bound for b<=64c in (X/64,X] to (delta-(2+log 64)/128)/2>0.02148.

## 2. Capacity bound for a primitive shape

Every edge is k(uv,u(u+v),v(u+v)) for coprime integers 1<=u<v; an odd minimum requires u,v,k all odd. Fix one such primitive shape, with its selected odd minima S. Its even outputs are contained in

    A={(u+v)r : r odd and (u divides r or v divides r)}.

The logarithmic density of A is C(u,v)=(u+v-1)/(2uv(u+v)), by inclusion-exclusion and harmonic sums over odd multiples. As every selected edge contributes 1/c=1/a+1/b, the harmonic mass of S up to X is no greater than the harmonic mass of A up to X plus B(X)=O(1). Thus the entropy contribution from this shape to the normalized sum has limsup at most

    E(u,v) = C(u,v) h(u/(u+v)).

For u=1, v odd >=3, E(1,v)=h(1/(v+1))/(2(v+1)) decreases in v because both factors decrease (h increases on (0,1/2)). For u>=3 the case uv=15 is (3,5), and E<=7 log 2/240. All other coprime odd pairs with u>=3 have uv>=21, hence E<=log 2/42. Put E_p=E(1,p). Numerically E_3=0.07029189..., E_5=0.03754676..., E_7=0.02354813..., E_9=0.01625414... . All comparisons here are rigorously certified with rational log bounds in the checker (not floating point).

In particular, E_3+max(E_9,7 log 2/240,log 2/42)<delta, and 2 E_5<delta. Thus any allowed pair of shapes must be (1,3) together with either (1,5) or (1,7). Shapes with even uv contribute nothing to the odd-minimum entropy sum.

## 3. Valuation overlap excludes (1,3) plus (1,7)

Let p be an odd prime. The selected odd minima S_p of shape (1,p) are odd multiples of p, and c and pc cannot both belong to S_p, since their triples share the output (p+1)c. Let C_p={odd c : the p-adic valuation of c is odd}. Its logarithmic density is 1/(2(p+1)), by summing the geometric series of exact valuation densities.

For a set A let W_X(A)=sum_(c in A, c<=X) 1/c. Any extra c in S_p minus C_p has positive even p-adic valuation, and maps injectively to the missing canonical minimum c/p in C_p minus S_p. Its weight is 1/p of that missing weight, and c<=X implies c/p<=X. Thus, writing M_p=W_X(C_p minus S_p),

    W_X(C_p)-W_X(S_p) >= (1-1/p) M_p.

For distinct odd primes p,q, S_p and S_q are disjoint. Hence M_p+M_q>=W_X(C_p intersect C_q); this intersection has logarithmic density 1/(2(p+1)(q+1)) by the product of the exact valuation series. Set h_p=h(1/(p+1)). The limsup total entropy contribution is therefore at most

    E_p+E_q - min(h_p(1-1/p),h_q(1-1/q))/(2(p+1)(q+1)).

For p=3,q=7 this is 0.08879399921... < delta. The rational checker certifies the strict inequality. Only the pair (1,3),(1,5) remains.

## 4. Finite forced-edge contradiction

Allow every adjacent-product triple and every dilation of (3,4,12) and (5,6,30), even when its minimum is even. To cover the prefix 4..43, each incident edge has minimum <=43; thus the exact candidate list is the union of adjacent edges m=4..43, triples (3k,4k,12k) for k=2..14, and (5k,6k,30k) for k=1..8. There are 60 distinct edges. At each row below, the required vertex is not yet covered and exactly one incident edge remains disjoint from all preceding choices.

| Required | Forced edge |
|---:|:---|
| 4 | (4,5,20) |
| 19 | (18,19,342) |
| 17 | (16,17,272) |
| 15 | (14,15,210) |
| 13 | (12,13,156) |
| 11 | (10,11,110) |
| 9 | (8,9,72) |
| 6 | (6,7,42) |
| 41 | (40,41,1640) |
| 39 | (38,39,1482) |
| 37 | (36,37,1332) |
| 35 | (34,35,1190) |
| 43 | (43,44,1892) |
| 33 | (32,33,1056) |
| 31 | (30,31,930) |
| 29 | (28,29,812) |
| 21 | (21,22,462) |
| 23 | (23,24,552) |
| 25 | (25,26,650) |

The remaining required vertex 27 has only three incident permitted edges: (26,27,702), (27,28,756), (27,36,108). They are blocked by occupied vertices 26, 28, 36 respectively. Contradiction. The checker enumerates all incidences and validates each forced step without numerical optimization or a SAT solver. The Lean certificate [TwoShape54.lean](../sims/TwoShape54.lean) encodes the corresponding 41 exact linear incidence constraints with variables in lexicographic edge order and proves their inconsistency; tested locally in Lean 4.36.0-rc2 with axioms [propext, Quot.sound] only. The Python verifier also checks the edge enumeration and the transcendental inequalities with exact fractions, using the atanh series for log n and its geometric tail bound.

This completes the restricted theorem. It does not exclude partitions using three or more fixed primitive shapes or finitely many exceptional shapes outside a two-shape family. In particular no claim of a positive-density third shape is made. The question of unrestricted existence remains open.
