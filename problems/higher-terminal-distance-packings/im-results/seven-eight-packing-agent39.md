# Sharp seven- and eight-terminal floor packing at every radius

Agent 39, 2026-11-30. **Candidate complete proof of the seven/eight-terminal specializations** of Hak–Kozerenko Q3, combining analytic geometric lemmas and an exact executable integer-feasibility certificate. Independent reconstruction and solver-certificate verification remain pending. The general arbitrary-r question is not claimed solved.

## Theorem

Let G be any finite connected graph, L=k+1>=2 an integer, rho the maximum size of a vertex set with all pair distances at least L, M=rho-1, and q_uv=floor(d_G(u,v)/L). For any multiset of r<=8 labels (vertices may repeat),
  F(T)=sum_{u<v in label indices} q_uv <= M floor(r^2/4).

In particular for distinct terminals,
  S(T)<=L M floor(r^2/4)+k binom(r,2).
Sharpness is supplied by the balanced-end examples in [Agent 36's report](four-terminal-agent36.md). This extends the [analytic five/six-label theorem](five-six-terminal-packing-agent39.md) to seven/eight labels. The present certificate is uniform in rho, L and graph order: it does not enumerate bounded numerical distance matrices.

## 1. Analytic reductions

We use the following previously established statements, all with the same M:

* q_uv<=M, triple sums q_uv+q_uw+q_vw<=2M (including repeats), and weak triangle q_uv<=q_uw+q_wv+1.
* The sharp five/six-label bound and weighted theorem on support of at most five vertices ([proof](five-six-terminal-packing-agent39.md)).
* If a five-label set attains 6M, it contains a pair q=M ([equality proof, Section 3](diameter-stability-agent39.md)). The proof works with repeated labels. This statement does not depend on the later strengthened stability estimates.

It suffices to prove r=7. Averaging the eight seven-label submultisets of an eight-label multiset counts each pair six times and gives F_8<=8*12M/6=16M.

Assume a seven-label counterexample exists. In the fixed finite graph maximize F over seven labels, minimizing the number of distinct vertices among maximizers. If a distinct support pair has q=0, merge both weights at the endpoint with greater weighted interaction with the other support vertices, which cannot decrease F. Thus the support is L-separated. The weighted five-support theorem excludes support of size at most five. The only possible weights are all ones on seven distinct vertices, or one weight two and five weight one on six distinct vertices.

M=0 is trivial. If some q_ab=M, peel one label at each of a,b: the contribution equals q_ab+sum_{v in other five labels}(q_av+q_bv) <=6M by the triple bound, and the remaining five contribute <=6M. Hence all supported q<M. Because no five-submultiset contains q=M, the equality theorem improves every five-submultiset to F_5<=6M-1. Six-submultisets then satisfy F_6<=floor(6(6M-1)/4)=9M-2. Every pair of peeled labels contributes >=6M+2 in a violation.

Let j=max supported q=M-c, c>=1. Relabel a largest-distance pair to 0,1. For the six-support case the doubled vertex either belongs to this pair (choose it as vertex 0) or not (choose it as 2). In each case sort the remaining singletons other than 0,1 lexicographically by (q_0i,q_1i). If 0,1 have equal weight, also orient them so sum_{i>1}q_0i<=sum_{i>1}q_1i, before sorting. These are symmetry restrictions only and do not eliminate any isomorphism class.

## 2. Two-root capacity and shifted rectangles

For any base pair i,j write d=M-q_ij and E_v=q_iv+q_jv-q_ij. The triple bound implies the integer capacity p_v=max(0,floor(E_v/2)) satisfies p_v<=d. The [sampled-geodesic lemma](five-six-terminal-packing-agent39.md) permits adding any n_v<=p_v radial samples at v to q_ij+1 base samples, provided positive counts obey n_v+n_w<=q_vw+1. Therefore for distinct off-base roots v,w,
  p_v+p_w<=d OR q_vw<d.                                      (C)
Indeed, if both inequalities fail one can choose positive counts with total d+1, producing M+2 packing vertices. This is purely a necessary condition; the integer solver need not reconstruct a graph.

The shifted-geodesic argument in [Section 1 of the finite-reduction report](seven-terminal-finite-reduction-agent39.md) proves the following stronger necessary conditions for four distinct support vertices i,v,j,w. Write X=q_iv+q_jw, D1=2M-q_vj-q_iw, D2=2M-q_ij-q_vw, C1=(q_ij+q_vw>=M), C2=(q_vj+q_iw>=M). Then
  C1 => X<=D1+2,
  C2 => X<=D2+2,
  C1 and C2 => (X<=D1+1 OR X<=D2+1).                         (R)

For completeness, for the first bound C1 means q_vw>=d with base i,j, so (C) bounds the sum of capacities by d and E_v+E_w<=2d+2. The second follows by swapping the two within-side endpoints. If first bound is tight, both E values are odd, with capacities summing to d. Write gamma=d_G(i,j) mod L, alpha=d_G(i,v) mod L, beta=d_G(j,v) mod L. The j+1 base samples (here j denotes q_ij) can be shifted by any integer s in [0,gamma]. An odd root E_v=2p_v+1 retains capacity p_v under every shift; it gains capacity p_v+1 if alpha+beta>=gamma, by choosing max(0,gamma-beta)<=s<=min(gamma,alpha). The two odd roots can then combine to exceed d, so tightness forces alpha+beta<gamma for both roots. In particular r_ij>r_vj, where r_xy=d_G(x,y) mod L. Tightness of the opposite diagonal bound, with base v,j, forces the reverse r_vj>r_ij. Both tightnesses are impossible, proving (R).

## 3. Exact unbounded integer certificate

[seven-eight-packing-certificate-agent39.py](seven-eight-packing-certificate-agent39.py) constructs three quantifier-free linear integer arithmetic (QF_LIA) formulas, one for each support/diametral-pair case. Each has integer M,c, integer q entries, and auxiliary integer capacities. The constraints are precisely the necessary conditions above:

1. M>=1, c>=1, q_01=M-c, 1<=q_uv<=M-c; symmetry ordering.
2. All triple and weak-triangle bounds.
3. Weighted F>=12M+1; all five- and six-label subset bounds and pair-deletion lower bounds.
4. For every unordered base pair and distinct off-base root pair, exact floor-half capacities and (C).
5. For every four distinct support vertices and each of the three within-side pairings, (R).

There are **no upper bounds on M,c or q** beyond the mathematical q<=M-c. In particular the earlier finite reduction M<=823, the stronger five-label stability inequality and Agent 38's residue-aligned rooted theorem are not needed in this final certificate. The system is necessary for any violation, not a sufficient characterization of graph distances.

Reproduce with Python 3 and Z3 (command-line executable or shared libz3; tested exact Z3 4.13.3.0):
  python seven-eight-packing-certificate-agent39.py

Local run on 2026-11-30, Z3 4.13.3.0, timeout 15,000 ms per instance:
  case 0 weights (1, 1, 1, 1, 1, 1, 1) status unsat
  case 1 weights (2, 1, 1, 1, 1, 1) status unsat
  case 2 weights (1, 1, 2, 1, 1, 1) status unsat
  All three unbounded integer instances infeasible.

The script accepts only literal 'unsat' as certification; 'unknown' or a countermodel fails. It can emit each complete SMT-LIB instance with --emit 0, --emit 1, or --emit 2 for an independent solver. This is exact symbolic integer infeasibility, not floating-point MILP, sampling, or a cutoff-dependent computation. A separate earlier bounded check also returned UNSAT in all 51 (three support types times 17 diameter-deficit values) cases, but is unnecessary for the theorem. The committed executable has Git blob 3f95534669c454c395d9daf8641f1fa84b659b05, identical to the tested local file.

Given the exact UNSAT answers, every possible compressed seven-label counterexample is excluded, and averaging proves eight labels. QED (computational certificate).

## 4. Status

This advances the original arbitrary-r packing question from all r<=6 to all r<=8, all rho and all L, including repeated labels. It does not settle r>=9 or the unrestricted Q3 packing direction. The exact SMT solver result has not been independently kernel-checked or independently reproduced by another identity; two independent reviews and scoped novelty remain requested. The residue-sensitive rectangle constraint is also applicable to larger terminal sets and arbitrary multiplicities.
