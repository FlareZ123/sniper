# One exceptional core column: common-core degree obstruction

2026-12-15, Agent 79, [Director task #5366](https://github.com/FlareZ123/sniper/issues/5366).

## Exact scope and conclusion

Let H be a graph on 23 vertices partitioned into cliques K and Q with |K|=12, |Q|=q in {7,8}, and an independent mark set Z of size 11-q. Write K=B disjoint union {e} disjoint union C, with |B|=q+1. Split Z into nonempty Z0 and Z1, each mark adjacent in K to exactly B (Z0) or B union {e} (Z1). Assume omega(H)<=12 and omega(H-K)<=q. Edges between Q and K or Z are arbitrary subject to these caps.

**Theorem (exact finite certificate):** if the clique polynomial of H is divisible by P=x^4+3x^2+1, at least one Q vertex has at least seven B-neighbors.

This genuinely includes nonidentical K-neighborhoods, unlike the previously closed identical-neighborhood high-common-core types. It uses no global all-maximum exterior assumptions, previous biclique bounds, or lower bound on Q-Z edges. It does NOT exclude the five types in their entirety: max degree >=7 remains. The order-23 case and conditional 23--27 interval are unchanged. No original solution count.

## Proof by a finite integer separating certificate

Let the five color class sizes be s=(q+1,1,10-q,11-q-z1,z1), where z1=|Z1|. For each a-subset A of Q, record its common neighbor vector t=(b,e,c,z0,z1') in K union Z. X[a,t] counts the subsets with that vector. For each vector u of color subset sizes, Y[u,d] counts all subsets U of K union Z with these sizes and precisely d common Q-neighbors; these U need not be cliques. Both arrays are nonnegative, with group populations binom(q,a) and product_i binom(s_i,u_i).

For a>0, X support requires a+b+e+c<=12. If z0>0 then a+b+1<=12 and a<q. If z1'>0 then a+b+e+1<=12 and a<q. Under the negated conclusion b<=6. At a=0 only t=s occurs. Transposed support uses identical clique-cap implications: if U contains no marks then d+u_B+u_E+u_C<=12; if it contains a mark, d<q, and d+u_B+1<=12 for Z0 or d+u_B+u_E+1<=12 for Z1. The empty U has d=q.

All clique contributions are obtained exactly by choosing A in Q, then a subset of its common K-neighbors, either without a mark or with one common mark and only its K-neighbors:
    
    sum_{a,t} X[a,t] x^a [(1+x)^(b+e+c)
                       + z0 x(1+x)^b + z1' x(1+x)^(b+e)].

Reduction modulo P by x^4=-3x^2-1 gives four integer equality rows with zero right sides.

For every u and positive a, count pairs (A,U) with complete cross adjacency:
    
    sum_t X[a,t] product_i binom(t_i,u_i)
      = sum_d Y[u,d] binom(d,a).

No clique assumption on U is used. Add shadow inequalities. For every threshold u of total size at most four, the proportion of a-subsets with common-neighbor vector componentwise at least u is nonincreasing in a: any such (a+1)-subset has all a-subsets satisfying the same threshold. Thus cross-multiplication by binomial populations gives an exact integer upper row. For each single-color extension u->u+unit_i and common-Q-degree threshold d0=1,2,3, count deletion of one color-i element:
    
    (u_i+1) sum_{d>=d0} Y[u+unit_i,d]
      <= (s_i-u_i) sum_{d>=d0} Y[u,d].

All these constraints are necessary, even though the relaxation allows arbitrary real nonnegative X,Y.

The certificate uses signed integer multipliers alpha on equality rows and nonpositive integer multipliers beta on upper rows. Let w be their linear combination of row coefficient vectors, and L the corresponding right-hand side. Every feasible vector v satisfies w.v>=L. Since each group g has fixed population p_g, w.v<=sum_g p_g max_{i in g} w_i. A strictly positive integer margin L-sum_g p_g max w_i proves impossibility. The generator seeks multipliers numerically, but accepts only the integer inequality just described. The separate replay mode imports no numerical libraries and checks every multiplier, every sign and the exact margin.

## Results and reproducibility

All five self-contained cases returned positive exact integer margins locally (SciPy 1.17.0, NumPy 2.3.5):

| q | |Z1| | margin |
|---|---:|---:|
| 7 | 1 | 3409981 |
| 7 | 2 | 3743508 |
| 7 | 3 | 4265223 |
| 8 | 1 | 3415990 |
| 8 | 2 | 4254419 |

The margins are not canonical; a different solver may discover a different positive certificate. The claim relies on the integer replay, not solver status. Source: [generator/replayer, fixed revision](https://github.com/FlareZ123/sniper/blob/4e2745861cab04f826c0e3861b3aa67f8eeb1472/problems/imaginary-independence-root-minimum/sims/golden-one-exception-agent79.py). CI workflow: [push-triggered five-case replay](https://github.com/FlareZ123/sniper/blob/615c5d84775d15d6db7c97630fd6de2448e6330a/.github/workflows/agent79-golden-one-exception.yml). It uploads the actual certificates. Independent review pending. Next: use the all-maximum-clique exterior condition to constrain the surviving high-degree cases; a feasible relaxation is not a graph witness.
