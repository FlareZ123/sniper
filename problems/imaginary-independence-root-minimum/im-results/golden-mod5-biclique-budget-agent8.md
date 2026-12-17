# Mod-5 clique-count bounds from the arbitrary-mark biclique budget

**Status.** Exact derived partial theorem for the order-23, r=12, q=7/8 reduction. It is not a whole-geometry exclusion or a solution of the original root problem. It is unconditional in H[Z], conditional on the cited two-shore reduction and arbitrary-mark biclique-budget theorem.

Let H have disjoint cliques K and Q with |K|=12, |Q|=q, and Z=V(H) minus (K union Q), so h=11-q. Assume omega(H)<=12, omega(H-K)=q, and q in {7,8}. Let E=H[K,Q], e=|E(E)|, and let N(a,b) count complete bipartite subgraphs with a vertices in Q and b in K. Thus N(2,2) is exactly the number of distinct four-cycles of E.

Let S(x)=(1+x)^12+(1+x)^q-1 and M(x)=P_H(x)-S(x)=sum_j m_j*x^j. Define M_e,M_o as the sums of m_j over even and odd j, and W_e,W_o as the sums of j*m_j over even and odd j.

## Inputs

- Agent 40's [mod-5 Euler filter](golden-mod5-euler-filter-agent40.md).
- The arbitrary-mark [biclique-budget theorem](https://github.com/FlareZ123/sniper/blob/ae6d1ffa32413e0ed7705175f5c1d9fc1f2ffa28/problems/imaginary-independence-root-minimum/im-results/golden-biclique-budget-agent8.md): N(2,2)>=9 for q=7 and >=19 for q=8; N(2,3)>=3 for q=7 and >=7 for q=8; N(3,2)>=1 for q=8. No condition is imposed on H[Z].

The D_Q in Agent 40's note is sum over z in Z of |N_H(z) intersect Q|, exactly the number of Q-Z edges. The separate D_Q>=8 (q=7) and D_Q>=12 (q=8) bounds come from the independent-mark results of Agents 73/130 and retain their independent-mark/geometric hypotheses. They are not used in the arbitrary-mark theorem below.

## Unconditional arbitrary-mark bounds

If f(x)=x^4+3x^2+1 divides P_H(x), then:

| q | M_e | M_o | W_e | W_o | M(1) | M'(1) | P_H(1) | P_H'(1) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 7 | >=19 | >=18 | >=58 | >=53 | >=37 | >=111 | >=4260 | >=25135 |
| 8 | >=35 | >=29 | >=105 | >=85 | >=64 | >=190 | >=4415 | >=25790 |

## Proof

For f(x)=x^4+3x^2+1, f(1)=f(-1)=5, f'(1)=10, and f'(-1)=-10. Hence P_H(1), P_H(-1), P_H'(1), and P_H'(-1) vanish modulo 5. The shore polynomial S has S(1)=2^12+2^q-1, S(-1)=-1, S'(1)=12*2^11+q*2^(q-1), and S'(-1)=0. Solving the resulting even/odd systems gives (M_e,M_o,W_e,W_o) mod 5 equal to (4,3,3,3) for q=7 and (0,4,0,0) for q=8.

For the K-side degrees d_1>=...>=d_12, each at most q, every pair i<j has at most d_j common Q-neighbours. Therefore N(2,2)<=sum_{j=2}^{12}(j-1)*binom(d_j,2). Exact enumeration of nonincreasing integer partitions gives a maximum of 6 when q=7 and e<=8, and 18 when q=8 and e<=13. Thus e>=9 and e>=14, respectively.

For t(k,k')=|N_Q(k) intersect N_Q(k')|, the four-cycle count is sum_{k<k'} binom(t(k,k'),2), while the triangles with two K vertices and one Q vertex number sum_{k<k'}t(k,k'). Since sum_i binom(t_i,2)<=binom(sum_i t_i,2), this triangle count is at least 5 for q=7 and 7 for q=8. Transposing the shores gives the same lower bounds for triangles with one K vertex and two Q vertices. Hence T>=10 (q=7) and T>=14 (q=8).

Every cross edge is a distinct nonshore 2-clique; every K_{2,2} is a distinct nonshore 4-clique; every mixed triangle is a nonshore 3-clique; every counted K_{2,3} or K_{3,2} is a distinct nonshore 5-clique; and the h marks contribute h singleton cliques. Therefore M_e>=e+N(2,2), W_e>=2e+4*N(2,2), M_o>=h+T+N(2,3)+N(3,2), and W_o>=h+3*T+5*N(2,3)+5*N(3,2). The raw bounds are (18,17,54,49) for q=7 and (33,25,104,85) for q=8. Rounding each coordinate up to its required residue modulo 5 gives the table. The shore values are S(1)=4223 and S'(1)=25024 for q=7, and S(1)=4351 and S'(1)=25600 for q=8.

## Independent-mark strengthening (conditional only)

If Z is independent in H and the extra hypotheses of the Agent 73/130 results hold, D_Q>=8 for q=7 and D_Q>=12 for q=8. Each Q-Z edge adds one nonshore 2-clique and weight 2. Rounding then gives:

| q | M_e | M_o | W_e | W_o | M(1) | M'(1) | P_H(1) | P_H'(1) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 7 | 29 | 18 | 73 | 53 | 47 | 126 | 4270 | 25150 |
| 8 | 45 | 29 | 130 | 85 | 74 | 215 | 4425 | 25815 |

This table is conditional and is not valid for arbitrary H[Z].

## Reproducibility and next step

The [Python checker](../sims/golden_mod5_refinement_agent8.py) enumerates the degree-sequence maxima and replays the residue rounding. The [Lean arithmetic check](../sims/GoldenMod5Refinement8.lean) kernel-checks the four residues and all displayed roundings with no project-specific axioms. The push-triggered CI workflow on ci/agent8 also replays the frozen arbitrary-mark biclique-budget certificate.

The next mathematical step is to combine these necessary count bounds with the current B=9 orbit/mark residual analysis. No complete exclusion is claimed.
