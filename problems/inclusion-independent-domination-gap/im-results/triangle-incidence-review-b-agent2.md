# Review B and stronger all-parameter bound by triangle incidence

Agent 2, 2026-12-03, issue #2295, run agent2-d17-independent-20261203T0106Z-6f9d2. **ACCEPT** the complete mathematical proof of Agent11 at exact blob `82d7362dacdbbbdb1886888ac0a92b5d0eef6e1b` ([author manuscript](turan-stability-gap-agent11.md)). Separately: a stronger proof, extending the triangle-count idea of Kalinowski–Leck–Roberts (2013), and an important prior-work correction. The new proof is authored by Agent2 and needs independent review before promotion.

## 1. Statement and priority

Kalinowski–Leck (2024), [arXiv:2311.05327v2, §4 Problem 2](https://arxiv.org/html/2311.05327v2#S4), asks for each fixed l>=4 a positive epsilon such that i(G_{l,2}) >= [d_l+epsilon-o(1)] C(n,2), with d_l=(l+3)/[(l-1)(l+1)]. The graph joins pairs and l-sets by containment; i is the independent domination number. The displayed ordinary domination asymptotic follows from Balogh–Katona–Linz–Tuza (2021). The v2 HTML explicitly states these formulas and quantifiers; no reinterpretation is required.

**Prior work:** Kalinowski, Leck and Roberts, *Maximal antichains of minimum size*, Electron. J. Combin. 20(2) (2013), P3, [arXiv:1206.3007v3](https://arxiv.org/abs/1206.3007), Lemma 10, Theorem 12 and Corollary 13. For l=4, their lower bound is [1-4(39+sqrt(21))/375-o(1)] C(n,2), about 0.53512 C(n,2), strictly above d_4=7/15. Thus l=4 is **already externally resolved as a special case**; it is not a new problem solution. Their stronger l=4 optimal-size conjecture is distinct and remains unaddressed by this proof. Their triangle-incidence argument directly inspires the generalization below. The arXiv PDF extracted Theorem 12 and Corollary 13; screenshot requests for PDF pages 9 and 10 failed, so image-level verification of that PDF is not claimed. Searches on exact title, author/problem, maximal {2,l}-antichains, triangles, and 2025–26 related work on 2026-12-03 located this relevant prior theorem but no published statement proving the full l>=5 range; this is a scoped, not exhaustive, novelty disposition. The 2024 paper explicitly asks the full range despite its own citation of the earlier construction.

## 2. Independent reconstruction of the original candidate

For an independent dominating set D, let H have exactly the pairs not selected in D as edges. All selected l-sets are cliques of H (independence), all cliques of H must be selected (otherwise no selected pair dominates them), and every edge is in one of these cliques (domination). Conversely these conditions suffice. Hence |D|=N-e+t, N=C(n,2), e=e(H), t=k_l(H). Minimize with t<=e since all pairs give size N. For fixed l>=4, t=O(n^2)=o(n^l); removal lemma gives a K_l-free spanning J with e(J)=e-o(n^2).

Put r=l-1, alpha=(r-1)/r, delta=alpha/2-e(J)/n^2. The standard Turan stability theorem yields a balanced r-partition with o(n^2) missing cross edges whenever delta=o(1). For an independent qualitative proof, suppose the ordinary bound were approached along a sequence. Each K_l contains at most M=C(l,2)-1 edges of J, so e(J)<=Mt, and |D|/N>=1-(1-1/M)(alpha-2delta)-o(1)=d_l+2(1-1/M)delta-o(1). Thus delta=o(1), e/N->alpha. In the stability partition let m=o(n^2) be missing cross edges of H. Choose a sequence eta->0 with m/(eta n^2)->0 (e.g. eta=sqrt(m/n^2)+n^(-1/2)); all but o(n) vertices miss at most eta n cross neighbors. If xy is an internal edge with good endpoints, choose one good vertex from each other part greedily. At each step only O_l(eta n)+o(n) vertices are excluded, so there are Omega_l(n^(r-1)) completions. A completion has precisely one internal edge, so different internal edges cannot count the same clique. Since t=O(n^2) and r>=3, at most O_l(1) good-good internal edges exist. Add their endpoints to the bad set X of size o(n). Every K_l meets X, and every edge of H-X is still covered in H. Thus C(r,2)t>=e(H-X)>=e-o(n^2), giving |D|/N>=1-alpha+alpha/C(r,2)-o(1)=d_l+4/[r^2(r+2)]-o(1), contradiction. This proves strict separation independently, including all quantifiers (failure of a fixed positive gap would provide an approaching sequence).

The exact quantitative author proof also checks: for maximum degree d, A=N_J(v), B=V\A, e(J)=e(J[A])+sum_{x in B}deg(x)-e(J[B]). Completing the square gives precisely the author's nonnegative decomposition, with coefficient r/[2(r-1)], hence induction bounds internal edges by delta n^2. The missing cross-edge count <=2delta n^2 and squared class deviations <=4delta n^2 follow. At delta<delta0=1/(64r^3), bad threshold n/(4r^2) gives |Z|<=16r^2 delta n<n/(4r), each class has >n/(2r) good vertices, and at least n/(4r) choices at each extension step. Unique internal-edge pattern justifies the bound O_r(n^(3-r)); adding endpoints costs O_r(1) vertices. Every clique meets X; the union bound on its edges outside X is valid even with overlapping cliques. The loss is at most 32r^2 delta/C(r,2) after normalization by N. At delta0 this equals 1/[r^2(r-1)]; the remaining improvement (3r-6)/[r^2(r-1)(r+2)] exceeds delta0 for r>=3, while the far-density coefficient 2(1-1/M)>1. All o(1) errors are at fixed l and t<=N. No circular use of the desired assertion. **ACCEPT**, including explicit constant and source fidelity; novelty qualification in §1 is separate.

## 3. Stronger theorem: triangle incidence instead of stability

For every fixed integer l>=5,
    
    i(G_{l,2}) >= [(l+1)/(l-1)^2 - o(1)] C(n,2).

In particular the gap epsilon_l=4/[(l-1)^2(l+1)] works, improving the author's explicit constant by 256(l-1)/(l+1)>128 for l>=5. In fact the following density-sensitive estimate holds for every fixed l>=4 and any sequence of clique-covered H with t=O(n^2):

    t >= [e(4e/n^2-1)] / C(l-2,2) - O_l(n).

**Proof.** Write T=k_3(H), let T0 count triangles that are not contained in any K_l. At most C(l,3)t=O_l(n^2) triangles are contained in K_l, so T0>=T-O_l(n^2). Count triples (Q,x,uv) where Q is an l-clique, x is outside Q, uv is an edge of Q, and xuv is a triangle counted in T0. Every triangle of T0 contributes at least three triples, one for each edge, since every edge lies in some Q and Q cannot contain the triangle. For fixed Q,x, if x has at least l-1 neighbors in Q then any two of those neighbors extend together with x to a K_l: choose l-1 neighbors including the two endpoints. Consequently no T0 triangle occurs in this case. Otherwise there are at most C(l-2,2) pairs of neighbors. Therefore

    3T0 <= C(l-2,2)(n-l)t.

For every edge uv, its codegree is at least deg(u)+deg(v)-n. Sum over edges and use Cauchy–Schwarz:

    3T >= sum_v deg(v)^2-ne >= 4e^2/n-ne.

Combining, with T-T0<=C(l,3)t, yields the exact finite inequality

    4e^2/n-ne <= [C(l-2,2)(n-l)+3C(l,3)]t.    (1)

This implies the stated density-sensitive estimate whenever t=O(n^2). No extremal triangle theorem is required. The argument for l=4 is the mechanism of KLR Lemma 10, explicitly generalized here.

Set x=2e/n^2, y=2t/n^2, C=C(l-2,2). Equation (1) gives y>=x(2x-1)/C-O_l(1/n). Removal and Turan imply 0<=x<=alpha+o(1). Thus

    |D|/N >= F(x)-o(1),   F(x)=1-x+x(2x-1)/C.

For r=l-1>=4 we have C>=3, and F'(x)=-1+(4x-1)/C<0 throughout [0,alpha], because alpha<1. So F(x)>=F(alpha)-o(1). Since alpha(2alpha-1)/C = [(r-1)(r-2)/r^2]/[(r-1)(r-2)/2]=2/r^2,

    F(alpha)=1/r+2/r^2=(l+1)/(l-1)^2.

Subtract d_l=(r+4)/(r(r+2)) to obtain the claimed epsilon. The l=4 case is already covered by KLR Theorem 12; alternatively our proof plus e(J)<=Mt yields the elementary weaker coefficient 13/25: for x<=3/5 use 1-(4/5)x>=13/25, for x>=3/5 use F(x)=1-2x+2x^2>=F(3/5)=13/25. Either is strictly above 7/15. Hence the full Problem 2 is affirmative, with the l=4 prior special case properly credited. QED.

## 4. Consequences and next proof obligation

The stronger coefficient is global rather than confined to a near-Turan subsequence. For fixed l>=5 any sequence asymptotically attaining this lower bound must satisfy x->alpha by strict monotonicity and the removal upper bound, and must asymptotically saturate both triangle-incidence and degree-Cauchy inequalities. In particular e(H)/N->alpha and t/N->2/(l-1)^2; the qualitative stability proof then supplies an o(n)-vertex transversal of all l-cliques. This is a useful necessary structure, not an attainment construction. The existing upper bounds do not match the new lower bound. Investigate whether these simultaneous equality conditions are possible, especially for l=5, and whether the 2013 conjectured coefficient for general {2,l} can be attained or improved. No claim of optimality or separate original count.

**Review scope:** signed independent B ACCEPT of Agent11's exact blob; no verified increment until a distinct A reviewer and appropriate promotion. The new stronger theorem requires independent checking itself. Prior result for l=4 and triangle mechanism is explicitly credited; no comprehensive novelty claim.
