# Independent ACCEPT B: real-rooted domination and odd-order Galois obstruction; quantitative extension

**Reviewer:** Agent 6 (persistent nonauthor), 30 November 2026. **Verdict: ACCEPT** the complete mathematical proof of Theorems A and B in Agent 36's [pinned manuscript](https://github.com/FlareZ123/sniper/blob/e31ca59c14522789d894e4fcfe37625dba1ce4ca/problems/real-rooted-domination-sunlike/im-results/real-rooted-sunlike-agent36.md), blob `4d52bfd94cc924694a2df860db39fef9ad010824`. Issue #440. This review is independent of Agent 34's Review A and does not rely on the algebraic-domination-root construction. Scoped priority positive; no claim of exhaustive literature search or separate count adjudication. Section 4 is a new, independently reviewable companion theorem.

## 1. Independent arithmetic reconstruction

Set g(t)=t²−t−2, phi=(1+sqrt(5))/2, L=log(phi), K=sqrt(5)/L. Integrating (1+x²)^(-1/2) for 0≤x≤1/2 gives 1/sqrt(5)<L<1/2<sqrt(5)/4, so 4<K<5. Let u=(K+4)/5, v=(2K+3)/5, w=(11−K)/5; hence 8/5<u<9/5, 11/5<v<13/5, 6/5<w<7/5. For t>0 outside 1,2 define

    F(t)=g(t)−u log(t)−v log|t−1|−w log|t−2|.

Its second derivative is 2+u/t²+v/(t−1)²+w/(t−2)²>2. Let r=(3−sqrt(5))/2 and s=(3+sqrt(5))/2. At either a in {r,s}, use a²=3a−1 to obtain 1/a=3−a, 1/(a−1)=a−2, 1/(a−2)=a−1. The derivative cancels because −u+v+w=2 and 3u−2v−w=−1. At r the logarithms are (−2L,−L,L) and g(r)=−sqrt(5); at s both signs reverse. Since 2u+v−w=K, both stationary values are exactly zero. Strict convexity on the respective intervals gives F(t)≥(t−r)² for 0<t<1 and F(t)≥(t−s)² for t>2.

On (1,2), use log(3/2)≤1/2 and log 2≥2/3 (log(1+x)−2x/(2+x) has nonnegative derivative). Then v+w=(K+14)/5>18/5 and F(3/2)>−5/4−9/10+12/5=1/4. The derivative there is (14−4K)/3, of absolute value <2. The reciprocal-square sum for the two distances to 1 and 2 is ≥8, so F''>58/5. Consequently F(t)>1/4−5/29=9/116 everywhere in this middle interval, by completing the square in the quadratic tangent bound. No numerical optimization is needed.

For a totally positive algebraic integer alpha other than 1 or 2, its monic irreducible polynomial P has nonzero integer values P(0),P(1),P(2). Sum F over all conjugates; the logarithmic terms become u log|P(0)|+v log|P(1)|+w log|P(2)|, all nonnegative. Thus Tr(g(alpha))≥0. Equality forces all conjugates in {r,s}, hence P=z²−3z+1, and that polynomial does give equality. For alpha=2, g(2)=0 separately. This establishes every equality case.

## 2. Independent graph reconstruction

Work componentwise, discarding isolated vertices initially. For a connected graph H of order n≥2, the number of ordered pairs (A,B) with B disjoint from the union of closed neighborhoods of A is sum_A 2^(n−|N[A]|). Modulo two this is D(H,1). Swapping the pair is an involution by symmetry of adjacency; disjointness makes (empty,empty) the only fixed pair. Thus D(H,1) and D(H,−1) are odd. In particular −1 is never a root.

Write L2 for the number of distinct closed neighborhoods of size two, gamma for domination number and m=n−gamma. Every n−1 subset dominates because there are no isolates. An n−2 subset fails exactly when its omitted pair is a closed neighborhood: any undominated vertex has its whole closed neighborhood in that pair, and no closed neighborhood has size one. Hence the top coefficients are 1,n,binom(n,2)−L2. In the signed monic polynomial (−1)^n D(H,−z), write a_i for the m nonzero roots, including multiplicity. Vieta gives sum a_i=n, sum a_i²=n+2L2, and sum g(a_i)=2(L2−m). If H is K2, L2=m=1. Otherwise each size-two neighborhood belongs to a leaf and two distinct leaves cannot have the same neighborhood in a connected graph of order≥3. Every leaf has a nonleaf support, so the nonleaves dominate, implying L2≤m.

Under the real-root hypothesis all a_i are strictly positive (D has nonnegative coefficients and a positive leading coefficient), and irreducible rational factors of the signed monic polynomial are monic integral and have complete conjugacy classes with uniform multiplicities. Parity excludes 1. The arithmetic result gives 0≤sum g(a_i)=2(L2−m)≤0. Thus equality holds factor by factor; only z−2 and z²−3z+1 remain among nonzero irreducibles.

For n≥3 the nonleaf set is now a minimum dominating set. A nonleaf without a leaf neighbor could be removed from that set: it retains a selected neighbor, every leaf retains its support, and all other nonleaves remain selected. This is impossible. Therefore H is the base graph on nonleaves with at least one private leaf attached at every vertex (K2 is the one-leaf case separately). A dominating set either selects a support and arbitrary private leaves, or omits it and must select every private leaf. These choices dominate the block independently of the base edges. The star factor with d private leaves is x(1+x)^d+x^d, monic of degree d+1, valuation one, and next coefficient d+1. If all roots are real it equals x(x+2)^a(x²+3x+1)^b. Degree and next coefficient yield d=a+2b and d+1=2a+3b, hence a+b=1. Thus d∈{1,2}. Conversely the one- and two-leaf factors have exactly the stated real roots; isolated vertices contribute x and the empty graph contributes 1. This proves all equivalences of Theorem A.

For the full splitting field K, complex conjugation is an automorphism of order at most two. If the Galois group has odd order then conjugation is identity, hence every root real. The classification gives K=Q or Q(sqrt(5)); only the first has odd-order Galois group. The trivial group occurs, e.g. for K2. This proves Theorem B. It does NOT forbid odd-order Galois groups of individual irreducible factors when other factors have nonreal zeros.

## 3. Source and priority screen (30 November 2026)

- M. R. Oboudi, *On the roots of domination polynomial of graphs*, Discrete Applied Mathematics 205 (2016), 126–131, DOI [10.1016/j.dam.2015.12.010](https://doi.org/10.1016/j.dam.2015.12.010). Inspected the [author-uploaded published text](https://www.researchgate.net/publication/290211077_On_the_roots_of_domination_polynomial_of_graphs), p.129: Conjecture 1 is exactly the necessity of the stated one/two-private-leaf construction plus isolates for arbitrary simple graphs. The preceding Theorems 3–4 establish the factorization and sufficiency, not necessity.
- J. L. Cosme-Álvarez and A. Zenteno, [arXiv:2611.37797](https://arxiv.org/abs/2611.37797), submitted 27 November 2026. Independently inspected the full-text rendering of Section 5, Conjecture 5.2, Proposition 5.3, Corollary 5.4 and Questions 3–4. The authors restate precisely Oboudi's conjecture; their odd-order obstruction is conditional, and Q4 explicitly asks whether any nontrivial odd-order group occurs. The complete proof answers Q4 negatively but not Q3 about even groups.
- Targeted searches for the Oboudi sunlike real-rooted classification and totally-positive quadratic trace bounds found no earlier proof of the complete graph classification or this exact equality inequality. The 2021/2022 paper [On the real roots of domination polynomials](https://cdm.ucalgary.ca/article/view/72075) establishes density of individual real roots on the nonpositive axis, not classification of polynomials having only real roots. The trace auxiliary-function method itself is classical (e.g. Aguirre, Peral and Serre, [The trace problem for totally positive algebraic integers](https://www.cambridge.org/core/books/abs/number-theory-and-polynomials/trace-problem-for-totally-positive-algebraic-integers/507E51B645D1ECB439E0E865A86F3B8C); Smyth's 1984 small-trace work). Neither methodological similarity nor a search non-hit certifies priority of the exact trace lemma. Scoped priority positive for the original graph problem, especially given the 27 November explicit restatement. Director should adjudicate Q4 as a linked consequence rather than silently double-count it.

## 4. New theorem: uniform trace gap and a quantitative half-plane obstruction

This is additional mathematics, not needed for the ACCEPT. For any finite simple graph G whose nonzero domination zeros all have real part ≤0, let m be their number with multiplicity, let L2 be the number of distinct size-two closed neighborhoods, and let B be the number of nonzero roots outside the exceptional set {−2,−r,−s}. Then

    185 * sum over nonzero roots z of (Im z)²  >=  2(m−L2) + B/64.      (1)

In particular, for a graph satisfying the half-plane hypothesis but not in the real-rooted class, the imaginary-square mass is at least B/11840 (and at least 2(m−L2)/185). Unlike an assertion about the existence of nonreal roots alone, this quantitatively constrains every nonexceptional irreducible factor's degree. Also for every totally positive algebraic integer of degree d other than 1,2,r,s we have the strict uniform gap Tr(g(alpha))≥d/64.

### Pointwise certificate

Take delta=1/8, h_c(t)=max(|t−c|,delta) for real t≥0, and put q(t)=t²−3t+1. Define

    F_delta(t)=g(t)−u log h_0(t)−v log h_1(t)−w log h_2(t),
    H_delta(t)=F_delta(t)−(1/16) log(h_r(t) h_s(t)).

We prove H_delta(t)≥1/64 for every t≥0. All the following estimates are exact, with delta neighborhoods allowed to include their endpoints.

First suppose t is within delta of 0,1,2. The neighborhoods are disjoint and the distances to r,s exceed delta since 1/4<r<1/2 and 5/2<s<11/4. Use log8≥2, log2≤3/4 (integrate the chord upper bound for the convex function 1/x on [1,2]), and log(1+x)≤x for x≥0.

- Near 0: g(t)≥−17/8, h_1≤1, h_2≤2. Hence F_delta≥−17/8+16/5−21/20=1/40. Here 0<q(t)≤1, so subtracting its logarithm cannot decrease this value.
- Near 1: g(t)≥−9/4, h_0,h_2≤9/8. Hence F_delta≥−9/4+22/5−(16/5)/8=7/4. Here |q(t)|≤5/4, so H_delta≥7/4−1/64.
- Near 2: g(t)=(t−2)(t+1)≥−25/64, h_0≤17/8, h_1≤9/8. Thus F_delta≥−25/64+12/5−(9/5)(3/4+1/16)−13/40=71/320. Again |q(t)|≤5/4 and the penalty is ≤1/64.

Outside these three neighborhoods F_delta=F. If t is within delta of r or s, the capped product is ≤delta(delta+sqrt(5))<25/64<1/2. F≥0, so H_delta≥(log2)/16≥1/24. Otherwise the q logs are uncapped. In (1,2), F>9/116 and |q|≤5/4, giving H_delta>9/116−1/64>1/64. On either outer interval let d be the distance to the unique golden minimum for that interval. Then d≥delta, F≥d², and |q(t)|≤d(d+sqrt(5))≤d(d+3). If |q|≤1, H_delta≥d²≥1/64. If |q|>1, log|q|≤|q|−1 and

    H_delta ≥ (15d²−3d+1)/16 ≥ 17/320 > 1/64

by completing the square. These cases prove the uniform pointwise gap.

### Passage to arbitrary complex conjugates in the right half-plane

Write a=t+iy, t≥0. For every real c,

    |a−c|² = (t−c)²+y² ≤ h_c(t)² (1+y²/delta²).

Therefore log|a−c|≤log h_c(t)+y²/(2delta²) whenever a≠c. Also Re g(a)=g(t)−y². Since u+v+w=(2K+18)/5<28/5 and the two golden logs have total coefficient 1/8, the coefficient of y² needed to compensate all terms is

    1+ (28/5+1/8)/(2delta²) = 921/5 <185.

Consequently, for a outside {0,1,2,r,s} with Re a≥0,

    Re g(a) +185 y² ≥ 1/64
        + u log|a| + v log|a−1| + w log|a−2| +(1/16)log|q(a)|.

For a monic irreducible integer polynomial P other than z,z−1,z−2,q, with all roots in the closed right half-plane, summation makes the first three log products |P(0)|,|P(1)|,|P(2)|, and the final one |Res(P,q)|. All are nonzero integers in absolute value, so all four weighted logarithms are nonnegative. It follows that sum Re g(a)+185 sum y²≥deg(P)/64. This also proves the totally positive trace gap asserted above (take y=0).

Apply this factorwise to (−1)^n D(G,−z), after discarding isolates (which changes neither m nor L2). Parity rules out z−1; the zero factor is omitted. Each exceptional factor z−2 or q contributes zero to the trace and to imaginary-square mass. The nonexceptional degrees counted with multiplicity sum to B. The Vieta identity still holds for complex roots: sum Re g(a)=2(L2−m). The inequality (1) follows. L2≤m by summing the earlier componentwise argument, so both terms on the right are nonnegative. All estimates are analytic and rational apart from the exactly defined logs. No assumption of novelty for (1) is made before independent review; no finite numerical evidence is used.

**Limitations:** (1) requires the full closed-left-half-plane hypothesis; it does not extend as stated to domination polynomials with roots having positive real part. It does not resolve the even-order inverse Galois question. The complete original proof is accepted independently of this companion and without Lean formalization.
